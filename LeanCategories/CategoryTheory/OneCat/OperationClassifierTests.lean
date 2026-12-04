/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.OperadicMatching
public import Mathlib.Algebra.Category.Semigrp.Basic
public import Mathlib.Tactic

@[expose] public section

/-!
# Tests: the operation classifier and the associahedral matching stages

The acceptance of feature 005 T003 (`specs/005-catalogue-foundation-and-release/tasks.md`,
FR-004), at its own revision:

* `Op_2(𝐒𝐞𝐭)` is equivalent to `MagmaCat` (`opTwoEquivMagmaCat`), by a functor with its
  multiplication, its faithfulness, its fullness and its essential surjectivity;
* the associativity extension classifier over `Op_2(𝐒𝐞𝐭)` — the arity-3 matching stage of the
  Stasheff presentation — is equivalent to `Semigrp` (`associativityEquivSemigrp`);
* the pentagon stage is inhabited (`pentagonWitness`), so the arity-4 instantiation of the
  matching hook is not an empty extension point.
-/

namespace LeanCategories.OperationClassifierTests

open CategoryTheory CategoryTheory.Limits
open LeanCategories.Foundation.Mathlib
open LeanCategories

universe u

/-! ## The multiplication and the magma that an object of `Op_2(Sets)` carries -/

/-- The carrier of an object of `Op_2(Sets)`, as a named type so that its multiplication can be an
instance. -/
abbrev OpTwoCarrier (x : operationObj 2 Sets.{u}) : Type u := opTwoCarrier x

/-- The multiplication that an object of `Op_2(Sets)` carries on its own carrier
(`Example 8.2`). -/
noncomputable instance (x : operationObj 2 Sets.{u}) : Mul (OpTwoCarrier x) :=
  ⟨fun a b => opTwoMul x (prodPair a b)⟩

/-- The multiplication of the carrier is the operation of the object. -/
theorem opTwoCarrier_mul {x : operationObj 2 Sets.{u}} (a b : OpTwoCarrier x) :
    a * b = opTwoMul x (prodPair a b) := rfl

/-- The magma that an object of `Op_2(Sets)` carries. -/
noncomputable def opTwoMagma (x : operationObj 2 Sets.{u}) : MagmaCat.{u} :=
  MagmaCat.of (OpTwoCarrier x)

/-- The base component of a morphism, applied (`baseApply`, at the named carrier). -/
noncomputable abbrev baseMap {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    OpTwoCarrier x → OpTwoCarrier y := fun a => baseApply f a

set_option backward.isDefEq.respectTransparency false in
/-- The base component of the identity is the identity. -/
theorem baseMap_id (x : operationObj 2 Sets.{u}) : baseMap (𝟙 x) = id := by
  funext a
  exact baseApply_id x a

set_option backward.isDefEq.respectTransparency false in
/-- The base component of a composite is the composite of the base components. -/
theorem baseMap_comp {x y z : operationObj 2 Sets.{u}} (f : x ⟶ y) (g : y ⟶ z) :
    baseMap (f ≫ g) = baseMap g ∘ baseMap f := by
  funext a
  exact baseApply_comp f g a

set_option backward.isDefEq.respectTransparency false in
/-- A morphism of `Op_2(Sets)` is a morphism of the magmas its objects carry (`Example 8.2`). -/
noncomputable def opTwoHom {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    opTwoMagma x ⟶ opTwoMagma y :=
  MagmaCat.ofHom
    { toFun := baseMap f
      map_mul' := fun a b => by
        rw [opTwoCarrier_mul, opTwoCarrier_mul, baseMap, opTwoMul_apply] }

set_option backward.isDefEq.respectTransparency false in
/-- The functor from `Op_2(𝐒𝐞𝐭)` to magmas: an object goes to the magma its operation defines, a
morphism to its base component. -/
noncomputable def opTwoToMagma : ↥(operationObj 2 Sets.{u}) ⥤ MagmaCat.{u} where
  obj := opTwoMagma
  map f := opTwoHom f
  map_id x := by
    ext a
    change baseMap (𝟙 x) a = a
    rw [baseMap_id]
    rfl
  map_comp f g := by
    ext a
    change baseMap (f ≫ g) a = baseMap g (baseMap f a)
    rw [baseMap_comp]
    rfl


set_option backward.isDefEq.respectTransparency false in
/-- Two morphisms of `Sets` between carriers agree when they agree at every element. -/
theorem opTwoCarrier_ext {x y : operationObj 2 Sets.{u}} {f g : opTwoCarrier x ⟶ opTwoCarrier y}
    (h : ∀ a, setsApply f a = setsApply g a) : f = g := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) f g ?_
  intro a
  exact h a

set_option backward.isDefEq.respectTransparency false in
/-- **A morphism of `Op_2(Sets)` is determined by its base component**: the 2-cell of the pullback
and the faithfulness of endpoint evaluation pin the arrow component down. -/
theorem opTwoHom_ext {x y : operationObj 2 Sets.{u}} {f g : x ⟶ y}
    (h : ∀ a, baseApply f a = baseApply g a) : f = g := by
  have hfst : f.fst = g.fst := by
    refine opTwoCarrier_ext ?_
    intro a
    simpa [setsApply, baseApply, opTwoBaseHom] using h a
  have hcomp : (endpointEval Sets.{u}).toFunctor.map f.snd =
      (endpointEval Sets.{u}).toFunctor.map g.snd := by
    have h1 : (arityFunctor ↥Sets.{u} 2).toCatHom.toFunctor.map f.fst ≫ y.iso.hom =
        x.iso.hom ≫ (endpointEval Sets.{u}).toFunctor.map f.snd := f.w
    have h2 : (arityFunctor ↥Sets.{u} 2).toCatHom.toFunctor.map g.fst ≫ y.iso.hom =
        x.iso.hom ≫ (endpointEval Sets.{u}).toFunctor.map g.snd := g.w
    have h3 : (arityFunctor ↥Sets.{u} 2).toCatHom.toFunctor.map f.fst =
        (arityFunctor ↥Sets.{u} 2).toCatHom.toFunctor.map g.fst := congrArg _ hfst
    rw [h3] at h1
    have h4 : x.iso.hom ≫ (endpointEval Sets.{u}).toFunctor.map f.snd =
        x.iso.hom ≫ (endpointEval Sets.{u}).toFunctor.map g.snd := h1.symm.trans h2
    have h5 := congrArg (fun t => x.iso.inv ≫ t) h4
    simpa only [Category.assoc, Iso.inv_hom_id_assoc, Category.id_comp] using h5
  have hleft : CategoryTheory.Arrow.Hom.left f.snd = CategoryTheory.Arrow.Hom.left g.snd :=
    congrArg (fun t => (CategoryTheory.Prod.fst (C := ↥Sets.{u}) (D := ↥Sets.{u})).map t) hcomp
  have hright : CategoryTheory.Arrow.Hom.right f.snd = CategoryTheory.Arrow.Hom.right g.snd :=
    congrArg (fun t => (CategoryTheory.Prod.snd (C := ↥Sets.{u}) (D := ↥Sets.{u})).map t) hcomp
  have hsnd : f.snd = g.snd := CategoryTheory.Arrow.hom_ext f.snd g.snd hleft hright
  exact CategoryTheory.Limits.CategoricalPullback.hom_ext hfst hsnd

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from `Op_2(𝐒𝐞𝐭)` to magmas is faithful**: a morphism of `Op_2(Sets)` is
determined by the function its base component induces. -/
theorem opTwoToMagma_faithful : opTwoToMagma.{u}.Faithful where
  map_injective {x y} f g h := by
    have hbase : ∀ a, baseApply f a = baseApply g a := by
      intro a
      have hm : (opTwoHom f).hom = (opTwoHom g).hom := congrArg MagmaCat.Hom.hom h
      have hm' := congrArg
        (fun t : OpTwoCarrier x →ₙ* OpTwoCarrier y => (⇑t : OpTwoCarrier x → OpTwoCarrier y)) hm
      simpa [opTwoHom, MagmaCat.hom_ofHom, MulHom.coe_mk, baseMap] using congrFun hm' a
    exact opTwoHom_ext hbase

set_option backward.isDefEq.respectTransparency false in
/-- The base map of a magma morphism, as a morphism of `Sets`. -/
noncomputable def magmaBaseHom {x y : operationObj 2 Sets.{u}}
    (φ : opTwoMagma x ⟶ opTwoMagma y) : opTwoCarrier x ⟶ opTwoCarrier y :=
  ↾(fun a => φ a)

set_option backward.isDefEq.respectTransparency false in
/-- The base map of a magma morphism, applied. -/
theorem magmaBaseHom_apply {x y : operationObj 2 Sets.{u}}
    (φ : opTwoMagma x ⟶ opTwoMagma y) (a : opTwoCarrier x) :
    setsApply (magmaBaseHom φ) a = φ a := rfl

set_option backward.isDefEq.respectTransparency false in
/-- **A magma morphism is multiplicative for the operations**: the naturality square of the
multiplication. -/
theorem magmaBaseHom_mul {x y : operationObj 2 Sets.{u}}
    (φ : opTwoMagma x ⟶ opTwoMagma y) :
    Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
        (magmaBaseHom φ) (magmaBaseHom φ) ≫ opTwoMul y =
      opTwoMul x ≫ magmaBaseHom φ := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) _ _ ?_
  intro p
  simp only [ConcreteCategory.comp_apply]
  rw [← prodPair_eta p]
  simp only [prod_map_apply, magmaBaseHom_apply]
  rw [← opTwoCarrier_mul, ← opTwoCarrier_mul, map_mul]

set_option backward.isDefEq.respectTransparency false in
/-- The arrow morphism that a magma morphism induces between the operations. -/
noncomputable def magmaArrowHom {x y : operationObj 2 Sets.{u}}
    (φ : opTwoMagma x ⟶ opTwoMagma y) : x.snd ⟶ y.snd :=
  CategoryTheory.Arrow.homMk
    ((opTwoMulIso x).inv ≫
      Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
        (magmaBaseHom φ) (magmaBaseHom φ) ≫ (opTwoMulIso y).hom)
    ((opTwoTargetIso x).inv ≫ magmaBaseHom φ ≫ (opTwoTargetIso y).hom)
    (by
      have h₁ : (opTwoMulIso y).hom ≫ CategoryTheory.Arrow.hom y.snd =
          opTwoMul y ≫ (opTwoTargetIso y).hom := by
        rw [opTwoMul]
        simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id]
      have h₂ : CategoryTheory.Arrow.hom x.snd ≫ (opTwoTargetIso x).inv =
          (opTwoMulIso x).inv ≫ opTwoMul x := by
        rw [opTwoMul]
        simp only [Category.assoc, Iso.inv_hom_id_assoc]
      calc ((opTwoMulIso x).inv ≫ Limits.prod.map (magmaBaseHom φ) (magmaBaseHom φ) ≫
            (opTwoMulIso y).hom) ≫ CategoryTheory.Arrow.hom y.snd
          = (opTwoMulIso x).inv ≫ (Limits.prod.map (magmaBaseHom φ) (magmaBaseHom φ) ≫
              ((opTwoMulIso y).hom ≫ CategoryTheory.Arrow.hom y.snd)) := by
            simp only [Category.assoc]
        _ = (opTwoMulIso x).inv ≫ (Limits.prod.map (magmaBaseHom φ) (magmaBaseHom φ) ≫
              (opTwoMul y ≫ (opTwoTargetIso y).hom)) := by rw [h₁]
        _ = (opTwoMulIso x).inv ≫ ((Limits.prod.map (magmaBaseHom φ) (magmaBaseHom φ) ≫
              opTwoMul y) ≫ (opTwoTargetIso y).hom) := by simp only [Category.assoc]
        _ = (opTwoMulIso x).inv ≫ ((opTwoMul x ≫ magmaBaseHom φ) ≫
              (opTwoTargetIso y).hom) := by rw [magmaBaseHom_mul]
        _ = CategoryTheory.Arrow.hom x.snd ≫ ((opTwoTargetIso x).inv ≫
              (magmaBaseHom φ ≫ (opTwoTargetIso y).hom)) := by
            rw [show (opTwoMulIso x).inv ≫ ((opTwoMul x ≫ magmaBaseHom φ) ≫
                  (opTwoTargetIso y).hom)
                = ((opTwoMulIso x).inv ≫ opTwoMul x) ≫ magmaBaseHom φ ≫
                    (opTwoTargetIso y).hom from by simp only [Category.assoc],
              ← h₂]
            simp only [Category.assoc])

set_option backward.isDefEq.respectTransparency false in
/-- The object of `Op_2(Sets)` that a magma morphism induces. -/
noncomputable def magmaOpTwoHom {x y : operationObj 2 Sets.{u}}
    (φ : opTwoMagma x ⟶ opTwoMagma y) : x ⟶ y where
  fst := magmaBaseHom φ
  snd := magmaArrowHom φ
  w := by
    refine Prod.ext ?_ ?_
    · change Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
          (magmaBaseHom φ) (magmaBaseHom φ) ≫ (opTwoMulIso y).hom =
        (opTwoMulIso x).hom ≫
          ((opTwoMulIso x).inv ≫
            Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
              (magmaBaseHom φ) (magmaBaseHom φ) ≫ (opTwoMulIso y).hom)
      simp only [Iso.hom_inv_id_assoc]
    · change magmaBaseHom φ ≫ (opTwoTargetIso y).hom =
        (opTwoTargetIso x).hom ≫ ((opTwoTargetIso x).inv ≫ magmaBaseHom φ ≫
          (opTwoTargetIso y).hom)
      simp only [Iso.hom_inv_id_assoc]

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from `Op_2(𝐒𝐞𝐭)` to magmas is full.** -/
theorem opTwoToMagma_full : opTwoToMagma.{u}.Full where
  map_surjective {x y} φ := ⟨magmaOpTwoHom φ, by
    refine MagmaCat.hom_ext ?_
    exact MulHom.ext (fun a => rfl)⟩

set_option backward.isDefEq.respectTransparency false in
/-- The multiplication map of a magma, as a morphism of `Sets`. -/
noncomputable def magmaMulMap (M : MagmaCat.{u}) :
    (Limits.prod (M : Type u) (M : Type u) : Type u) ⟶ (M : Type u) :=
  ↾(fun p => (Limits.prod.fst (X := (M : Type u)) (Y := (M : Type u)) p) *
    (Limits.prod.snd (X := (M : Type u)) (Y := (M : Type u)) p))

/-- The object of `Op_2(Sets)` that a magma defines. -/
noncomputable def opTwoOfMagma (M : MagmaCat.{u}) : operationObj 2 Sets.{u} :=
  ⟨(M : Type u), CategoryTheory.Arrow.mk (magmaMulMap M),
    Iso.refl ((Limits.prod (M : Type u) (M : Type u), (M : Type u)))⟩

set_option backward.isDefEq.respectTransparency false in
/-- The source comparison of the object attached to a magma is the identity. -/
theorem opTwoOfMagma_mulIso (M : MagmaCat.{u}) :
    (opTwoMulIso (opTwoOfMagma M)).hom = 𝟙 (Limits.prod (M : Type u) (M : Type u)) := by
  rw [opTwoMulIso]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- The target comparison of the object attached to a magma is the identity. -/
theorem opTwoOfMagma_targetIso (M : MagmaCat.{u}) :
    (opTwoTargetIso (opTwoOfMagma M)).inv = 𝟙 (M : Type u) := by
  rw [opTwoTargetIso]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- The multiplication of the object attached to a magma is the magma's own. -/
theorem opTwoOfMagma_mul (M : MagmaCat.{u}) (a b : OpTwoCarrier (opTwoOfMagma M)) :
    a * b = (show (M : Type u) from a) * (show (M : Type u) from b) := by
  rw [opTwoCarrier_mul, opTwoMul, opTwoOfMagma_mulIso, opTwoOfMagma_targetIso]
  have hsnd : CategoryTheory.Arrow.hom (opTwoOfMagma M).snd = magmaMulMap M := rfl
  rw [hsnd]
  have hid : (𝟙 (Limits.prod (M : Type u) (M : Type u)) ≫ magmaMulMap M) ≫ 𝟙 (M : Type u) =
      magmaMulMap M := by rw [Category.id_comp, Category.comp_id]
  rw [hid]
  simp only [magmaMulMap]
  change (Limits.prod.fst (X := (M : Type u)) (Y := (M : Type u)) (prodPair a b)) *
    (Limits.prod.snd (X := (M : Type u)) (Y := (M : Type u)) (prodPair a b)) =
      (show (M : Type u) from a) * (show (M : Type u) from b)
  rw [prodPair_fst, prodPair_snd]

/-- **The magma that `Op_2(Sets)` attaches to the object of a magma is that magma.** -/
noncomputable def opTwoOfMagmaIso (M : MagmaCat.{u}) :
    opTwoMagma (opTwoOfMagma M) ≅ M :=
  MulEquiv.toMagmaCatIso
    { toFun := id
      invFun := id
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_mul' := fun a b => opTwoOfMagma_mul M a b }

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from `Op_2(𝐒𝐞𝐭)` to magmas is essentially surjective.** -/
theorem opTwoToMagma_essSurj : opTwoToMagma.{u}.EssSurj where
  mem_essImage M := ⟨opTwoOfMagma M, ⟨opTwoOfMagmaIso M⟩⟩


instance : opTwoToMagma.{u}.Faithful := opTwoToMagma_faithful

instance : opTwoToMagma.{u}.Full := opTwoToMagma_full

instance : opTwoToMagma.{u}.EssSurj := opTwoToMagma_essSurj

instance : opTwoToMagma.{u}.IsEquivalence where

/-- **`Op_2(𝐒𝐞𝐭)` is equivalent to `MagmaCat`** (`Example 8.2`): the functor that takes an object
to the magma its operation defines is full, faithful and essentially surjective. -/
noncomputable def opTwoEquivMagmaCat : ↥(operationObj 2 Sets.{u}) ≌ MagmaCat.{u} :=
  opTwoToMagma.asEquivalence


/-! ## The associativity stage is the category of semigroups

An object of `associahedralAssociator.matchingObj` is an object of `Op_2(𝐒𝐞𝐭)` together with a
filler identifying the two composite sides of its square (`Example 11.1`). The two sides agree, so
the multiplication is associative, and the category is `Semigrp`. -/

set_option backward.isDefEq.respectTransparency false in
/-- The boundary inclusion sends both arrows of the boundary to the same arrow of the interval. -/
theorem collapseInclusion_map_left_eq_right :
    collapseInclusion.map WalkingParallelPairHom.left =
      collapseInclusion.map WalkingParallelPairHom.right := by
  change CategoryTheory.homOfLE _ = CategoryTheory.homOfLE _
  exact Subsingleton.elim _ _

set_option backward.isDefEq.respectTransparency false in
/-- The restriction of an interval diagram along the boundary inclusion sends both boundary arrows
to the same arrow. -/
theorem restrict_map_left_eq_right (S : diagramObj intervalCell Sets.{u}) :
    (associahedralAssociator.datum.restrict.toFunctor.obj S).map
        WalkingParallelPairHom.left =
      (associahedralAssociator.datum.restrict.toFunctor.obj S).map
        WalkingParallelPairHom.right := by
  exact congrArg (fun t => S.map t) collapseInclusion_map_left_eq_right

set_option backward.isDefEq.respectTransparency false in
/-- **The two composite sides of the associativity square agree**: the filler of the arity-3 cell
identifies them (`Example 11.1`). -/
theorem assocStage_sides (y : ↥(associahedralAssociator.matchingObj)) :
    assocLeft y.fst = assocRight y.fst := by
  have hL := (y.iso.hom).naturality WalkingParallelPairHom.left
  have hR := (y.iso.hom).naturality WalkingParallelPairHom.right
  have h1 : assocLeft y.fst ≫ (y.iso.hom).app WalkingParallelPair.one =
      (y.iso.hom).app WalkingParallelPair.zero ≫
        (associahedralAssociator.datum.restrict.toFunctor.obj y.snd).map
          WalkingParallelPairHom.left := by
    exact hL
  have h2 : assocRight y.fst ≫ (y.iso.hom).app WalkingParallelPair.one =
      (y.iso.hom).app WalkingParallelPair.zero ≫
        (associahedralAssociator.datum.restrict.toFunctor.obj y.snd).map
          WalkingParallelPairHom.right := by
    exact hR
  have hmap := restrict_map_left_eq_right y.snd
  have h1' : assocLeft y.fst ≫ (y.iso.hom).app WalkingParallelPair.one =
      (y.iso.hom).app WalkingParallelPair.zero ≫
        (associahedralAssociator.datum.restrict.toFunctor.obj y.snd).map
          WalkingParallelPairHom.right :=
    h1.trans (congrArg (fun t => (y.iso.hom).app WalkingParallelPair.zero ≫ t) hmap)
  exact (cancel_mono ((y.iso.hom).app WalkingParallelPair.one)).mp (h1'.trans h2.symm)


/-- The base projection of the associativity stage, as a functor to `Op_2(Sets)`. -/
noncomputable abbrev assocBase : ↥(associahedralAssociator.matchingObj) ⥤
    ↥(operationObj 2 Sets.{u}) :=
  (associativityDatum.baseProjection).toFunctor

set_option backward.isDefEq.respectTransparency false in
/-- The two composite sides agree when the multiplication is associative. -/
theorem assocLeft_eq_assocRight_of_mul_assoc (x : operationObj 2 Sets.{u})
    (h : ∀ a b c : OpTwoCarrier x, (a * b) * c = a * (b * c)) :
    assocLeft x = assocRight x := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) _ _ ?_
  intro p
  rw [prod_triple_eta p]
  simp only [assocLeft_apply, assocRight_apply]
  rw [← opTwoCarrier_mul, ← opTwoCarrier_mul, ← opTwoCarrier_mul, ← opTwoCarrier_mul, h]

set_option backward.isDefEq.respectTransparency false in
/-- The semigroup structure that an object of the associativity stage carries, on the carrier of
the object of `Op_2(Sets)` it lies over. -/
@[instance_reducible]
noncomputable def assocSemigroup (y : ↥(associahedralAssociator.matchingObj)) :
    Semigroup (opTwoCarrier (assocBase.obj y)) where
  mul := fun a b => opTwoMul (assocBase.obj y) (prodPair a b)
  mul_assoc a b c := by
    have h : assocLeft (assocBase.obj y) = assocRight (assocBase.obj y) := assocStage_sides y
    rw [opTwoCarrier_mul, opTwoCarrier_mul, opTwoCarrier_mul, opTwoCarrier_mul]
    rw [← assocLeft_apply (assocBase.obj y) a b c, ← assocRight_apply (assocBase.obj y) a b c, h]

/-- The semigroup structure of an object of the associativity stage, as an instance. -/
noncomputable instance assocSemigroupInstance (y : ↥(associahedralAssociator.matchingObj)) :
    Semigroup (opTwoCarrier (assocBase.obj y)) :=
  assocSemigroup y

/-- The base component of a morphism of the associativity stage, at the carrier. -/
noncomputable abbrev assocBaseApply {y z : ↥(associahedralAssociator.matchingObj)} (f : y ⟶ z)
    (a : opTwoCarrier (assocBase.obj y)) : opTwoCarrier (assocBase.obj z) :=
  baseApply (assocBase.map f) a

set_option backward.isDefEq.respectTransparency false in
/-- The base component of the identity of the associativity stage. -/
theorem assocBaseApply_id (y : ↥(associahedralAssociator.matchingObj))
    (a : opTwoCarrier (assocBase.obj y)) : assocBaseApply (𝟙 y) a = a := by
  rw [assocBaseApply, CategoryTheory.Functor.map_id]
  exact baseApply_id (assocBase.obj y) a

set_option backward.isDefEq.respectTransparency false in
/-- The base component of a composite of the associativity stage. -/
theorem assocBaseApply_comp {y z w : ↥(associahedralAssociator.matchingObj)} (f : y ⟶ z)
    (g : z ⟶ w) (a : opTwoCarrier (assocBase.obj y)) :
    assocBaseApply (f ≫ g) a = assocBaseApply g (assocBaseApply f a) := by
  rw [assocBaseApply, assocBaseApply, assocBaseApply, CategoryTheory.Functor.map_comp]
  exact baseApply_comp (assocBase.map f) (assocBase.map g) a

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the associativity stage to semigroups.** -/
noncomputable def assocToSemigrp :
    ↥(associahedralAssociator.matchingObj) ⥤ Semigrp.{u} where
  obj y := Semigrp.of (opTwoCarrier (assocBase.obj y))
  map {y z} f :=
    Semigrp.ofHom
      { toFun := fun a => assocBaseApply f a
        map_mul' := fun a b => opTwoMul_apply (assocBase.map f) a b }
  map_id y := by
    ext a
    exact assocBaseApply_id y a
  map_comp f g := by
    ext a
    exact assocBaseApply_comp f g a


set_option backward.isDefEq.respectTransparency false in
/-- The operation of the object attached to a magma is its multiplication map. -/
theorem opTwoOfMagma_mulMap (M : MagmaCat.{u}) :
    opTwoMul (opTwoOfMagma M) = magmaMulMap M := by
  rw [opTwoMul, opTwoOfMagma_mulIso, opTwoOfMagma_targetIso]
  have hcomp : (𝟙 (Limits.prod (M : Type u) (M : Type u)) ≫
      CategoryTheory.Arrow.hom (opTwoOfMagma M).snd) ≫ 𝟙 (M : Type u) =
      CategoryTheory.Arrow.hom (opTwoOfMagma M).snd := by
    rw [Category.assoc, Category.id_comp]
    exact Category.comp_id _
  rw [hcomp]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- The operation of the object attached to a magma, at an arbitrary element of its binary
product: it is the magma's own multiplication on the two projections. -/
theorem opTwoOfMagma_mul_apply (M : MagmaCat.{u}) (p : opTwoPair (opTwoOfMagma M)) :
    opTwoMul (opTwoOfMagma M) p =
      (Limits.prod.fst (X := (M : Type u)) (Y := (M : Type u)) p) *
        (Limits.prod.snd (X := (M : Type u)) (Y := (M : Type u)) p) := by
  rw [opTwoOfMagma_mulMap]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- **The transported multiplication is associative** when the magma's own is: the equation is
proved at the multiplication the object of `Op_2(Sets)` carries, by rewriting the operation to the
magma's multiplication on the two projections. -/
theorem opTwoOfMagma_mul_assoc (M : MagmaCat.{u})
    (hM : ∀ a b c : (M : Type u), (a * b) * c = a * (b * c))
    (a b c : OpTwoCarrier (opTwoOfMagma M)) : (a * b) * c = a * (b * c) := by
  change opTwoMul (opTwoOfMagma M)
      (prodPair (opTwoMul (opTwoOfMagma M) (prodPair a b)) c) =
    opTwoMul (opTwoOfMagma M) (prodPair a (opTwoMul (opTwoOfMagma M) (prodPair b c)))
  repeat rw [opTwoOfMagma_mul_apply]
  simp only [prodPair_fst, prodPair_snd]
  exact hM _ _ _

set_option backward.isDefEq.respectTransparency false in
/-- The interval diagram of a ternary-product arrow: the cell of the arity-3 stage built from an
associative multiplication. Its arrow is the left-hand composite. -/
noncomputable def intervalDiagram (x : operationObj 2 Sets.{u}) : Bool ⥤ Type u where
  obj b := match b with
    | false => opTwoTriple x
    | true => opTwoCarrier x
  map {a b} f := match a, b with
    | false, false => 𝟙 _
    | false, true => assocLeft x
    | true, true => 𝟙 _
    | true, false => absurd f.down.down (by decide)
  map_id := by rintro (_ | _) <;> simp
  map_comp := by
    rintro (_ | _) (_ | _) (_ | _) f g <;>
      first
        | rfl
        | (exfalso; exact absurd f.down.down (by decide))
        | (exfalso; exact absurd g.down.down (by decide))

/-- The interval diagram restricted along the boundary inclusion, as the composite it is. -/
noncomputable abbrev restrictIntervalDiagram (x : operationObj 2 Sets.{u}) :
    WalkingParallelPair ⥤ Type u :=
  collapseInclusion ⋙ intervalDiagram x

set_option backward.isDefEq.respectTransparency false in
/-- Restriction along the boundary inclusion is that composite, definitionally. -/
theorem restrictIntervalDiagram_eq (x : operationObj 2 Sets.{u}) :
    (associativityDatum.restrict.toFunctor.obj (intervalDiagram x)) =
      restrictIntervalDiagram x := rfl

set_option backward.isDefEq.respectTransparency false in
/-- **The filler of the arity-3 cell over an object whose multiplication is associative**: the
comparison between the two composite sides and the interval diagram, whose two naturality squares
are the composite sides themselves. -/
noncomputable def assocFillerIso (x : operationObj 2 Sets.{u})
    (h : assocLeft x = assocRight x) :
    associativityBuildFunctor.obj x ≅
      (associativityDatum.restrict.toFunctor.obj (intervalDiagram x)) :=
  NatIso.ofComponents
    (fun X => match X with
      | WalkingParallelPair.zero => Iso.refl _
      | WalkingParallelPair.one => Iso.refl _)
    (by
      rintro X Y (_ | _ | _)
      · change (Limits.parallelPair (assocLeft x) (assocRight x)).map
            WalkingParallelPairHom.left ≫ 𝟙 _ = 𝟙 _ ≫
          (collapseInclusion ⋙ intervalDiagram x).map WalkingParallelPairHom.left
        rfl
      · change (Limits.parallelPair (assocLeft x) (assocRight x)).map
            WalkingParallelPairHom.right ≫ 𝟙 _ = 𝟙 _ ≫
          (collapseInclusion ⋙ intervalDiagram x).map WalkingParallelPairHom.right
        rw [← h]
        rfl
      · simp)

set_option backward.isDefEq.respectTransparency false in
/-- The object of `Op_2(Sets)` that a semigroup defines. -/
noncomputable abbrev opTwoOfSemigroup (S : Semigrp.{u}) : operationObj 2 Sets.{u} :=
  opTwoOfMagma (MagmaCat.of (S : Type u))

set_option backward.isDefEq.respectTransparency false in
/-- The multiplication of the object attached to a semigroup is associative. -/
theorem opTwoOfSemigroup_mul_assoc (S : Semigrp.{u})
    (a b c : OpTwoCarrier (opTwoOfSemigroup S)) : (a * b) * c = a * (b * c) :=
  opTwoOfMagma_mul_assoc (MagmaCat.of (S : Type u))
    (fun a b c => mul_assoc a b c) a b c

set_option backward.isDefEq.respectTransparency false in
/-- The two composite sides of the object attached to a semigroup agree. -/
theorem opTwoOfSemigroup_sides (S : Semigrp.{u}) :
    assocLeft (opTwoOfSemigroup S) = assocRight (opTwoOfSemigroup S) :=
  assocLeft_eq_assocRight_of_mul_assoc _ (opTwoOfSemigroup_mul_assoc S)

set_option backward.isDefEq.respectTransparency false in
/-- The object of the associativity stage that a semigroup defines. -/
noncomputable def assocStageOfSemigroup (S : Semigrp.{u}) :
    ↥(associahedralAssociator.matchingObj) :=
  ⟨opTwoOfSemigroup S, intervalDiagram (opTwoOfSemigroup S),
    assocFillerIso (opTwoOfSemigroup S) (opTwoOfSemigroup_sides S)⟩

set_option backward.isDefEq.respectTransparency false in
/-- The operation of the object attached to a semigroup is the semigroup's multiplication. -/
theorem opTwoOfSemigroup_apply (S : Semigrp.{u})
    (a b : opTwoCarrier (opTwoOfSemigroup S)) :
    opTwoMul (opTwoOfSemigroup S) (prodPair a b) =
      (a : (S : Type u)) * (b : (S : Type u)) :=
  opTwoOfMagma_mul_apply (MagmaCat.of (S : Type u)) (prodPair a b)


set_option backward.isDefEq.respectTransparency false in
/-- The operation of the stage object of a semigroup, with the semigroup's multiplication named
explicitly by its instance: the transport that the carrier's own `Mul` spelling cannot express. -/
theorem assocStage_mul_apply (S : Semigrp.{u})
    (p : opTwoPair (assocBase.obj (assocStageOfSemigroup S))) :
    opTwoMul (assocBase.obj (assocStageOfSemigroup S)) p =
      @Mul.mul (S : Type u) (@Semigroup.toMul (S : Type u) S.str)
        (Limits.prod.fst (X := (S : Type u)) (Y := (S : Type u)) p)
        (Limits.prod.snd (X := (S : Type u)) (Y := (S : Type u)) p) :=
  opTwoOfMagma_mul_apply (MagmaCat.of (S : Type u)) p

set_option backward.isDefEq.respectTransparency false in
/-- The operation of the stage object of a semigroup at a pair. -/
theorem assocStage_mul (S : Semigrp.{u})
    (a b : opTwoCarrier (assocBase.obj (assocStageOfSemigroup S))) :
    opTwoMul (assocBase.obj (assocStageOfSemigroup S)) (prodPair a b) =
      @Mul.mul (S : Type u) (@Semigroup.toMul (S : Type u) S.str) a b := by
  rw [assocStage_mul_apply, prodPair_fst, prodPair_snd]

set_option backward.isDefEq.respectTransparency false in
/-- The stage object of a semigroup is that semigroup. -/
noncomputable def assocStageIso (S : Semigrp.{u}) :
    assocToSemigrp.obj (assocStageOfSemigroup S) ≅ Semigrp.of (S : Type u) :=
  MulEquiv.toSemigrpIso
    (X := opTwoCarrier (assocBase.obj (assocStageOfSemigroup S))) (Y := (S : Type u))
    { toFun := id
      invFun := id
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_mul' := fun a b => assocStage_mul S a b }

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the associativity stage to semigroups is essentially surjective.** -/
theorem assocToSemigrp_essSurj : assocToSemigrp.{u}.EssSurj where
  mem_essImage S := ⟨assocStageOfSemigroup S, ⟨assocStageIso S⟩⟩


set_option backward.isDefEq.respectTransparency false in
/-- Two morphisms of interval diagrams agree when their restrictions along the boundary inclusion
do: the boundary sees both vertices and the interval's only arrow. -/
theorem restrict_injective {S T : diagramObj intervalCell Sets.{u}} {φ ψ : S ⟶ T}
    (h : (associativityDatum.restrict).toFunctor.map φ =
      (associativityDatum.restrict).toFunctor.map ψ) : φ = ψ := by
  refine NatTrans.ext ?_
  funext X
  cases X with
  | false =>
      have hz := congrArg (fun t => NatTrans.app t WalkingParallelPair.zero) h
      change φ.app false = ψ.app false
      exact hz
  | true =>
      have ho := congrArg (fun t => NatTrans.app t WalkingParallelPair.one) h
      change φ.app true = ψ.app true
      exact ho


set_option backward.isDefEq.respectTransparency false in
/-- Two morphisms of the associativity stage agree on the base when they agree at every element:
the `Op_2(Sets)`-level extensionality, applied to the base components. -/
theorem assocBase_ext {y z : ↥(associahedralAssociator.matchingObj)} {f g : y ⟶ z}
    (h : ∀ a, assocBaseApply f a = assocBaseApply g a) : f.fst = g.fst :=
  opTwoHom_ext h

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the associativity stage to semigroups is faithful.** -/
theorem assocToSemigrp_faithful : assocToSemigrp.{u}.Faithful where
  map_injective {y z} f g h := by
    have hbase : ∀ a, assocBaseApply f a = assocBaseApply g a := by
      intro a
      have hm : (assocToSemigrp.map f).hom = (assocToSemigrp.map g).hom :=
        congrArg Semigrp.Hom.hom h
      have hm' := congrArg
        (fun t : opTwoCarrier (assocBase.obj y) →ₙ* opTwoCarrier (assocBase.obj z) =>
          (⇑t : opTwoCarrier (assocBase.obj y) → opTwoCarrier (assocBase.obj z))) hm
      simpa [assocToSemigrp, assocBaseApply] using congrFun hm' a
    have hfst : f.fst = g.fst := assocBase_ext hbase
    have hsnd : f.snd = g.snd := by
      have hcomp : (associativityDatum.restrict).toFunctor.map f.snd =
          (associativityDatum.restrict).toFunctor.map g.snd := by
        have h1 : (associativityDatum.build).toFunctor.map f.fst ≫ z.iso.hom =
            y.iso.hom ≫ (associativityDatum.restrict).toFunctor.map f.snd := f.w
        have h2 : (associativityDatum.build).toFunctor.map g.fst ≫ z.iso.hom =
            y.iso.hom ≫ (associativityDatum.restrict).toFunctor.map g.snd := g.w
        have h3 : (associativityDatum.build).toFunctor.map f.fst =
            (associativityDatum.build).toFunctor.map g.fst := congrArg _ hfst
        rw [h3] at h1
        have h4 : y.iso.hom ≫ (associativityDatum.restrict).toFunctor.map f.snd =
            y.iso.hom ≫ (associativityDatum.restrict).toFunctor.map g.snd := h1.symm.trans h2
        have h5 := congrArg (fun t => y.iso.inv ≫ t) h4
        simpa only [Category.assoc, Iso.inv_hom_id_assoc, Category.id_comp] using h5
      exact restrict_injective hcomp
    exact CategoricalPullback.hom_ext hfst hsnd



set_option backward.isDefEq.respectTransparency false in
/-- The restricted diagram's left arrow is the source diagram's arrow at the collapsed boundary
arrow: the boundary inclusion sends both its vertices to the interval's two vertices. -/
theorem mapsEqL {S : diagramObj intervalCell Sets.{u}} {f : (false : Bool) ⟶ (true : Bool)} :
    ((associativityDatum.{u}.restrict).toFunctor.obj S).map WalkingParallelPairHom.left
      = S.map f := by
  have h2 : Subsingleton (associativityDatum.{u}.inclusion.toFunctor.obj
      WalkingParallelPair.zero ⟶ associativityDatum.{u}.inclusion.toFunctor.obj
        WalkingParallelPair.one) :=
    inferInstanceAs (Subsingleton ((false : Bool) ⟶ (true : Bool)))
  have hf : (associativityDatum.{u}.inclusion.toFunctor.map WalkingParallelPairHom.left) = f :=
    @Subsingleton.elim _ h2 _ _
  change S.map (associativityDatum.{u}.inclusion.toFunctor.map WalkingParallelPairHom.left)
    = S.map f
  rw [hf]

set_option backward.isDefEq.respectTransparency false in
/-- **A morphism of restricted interval diagrams lifts** to a morphism of the diagrams: the
boundary sees both vertices of the interval, so a morphism of the restricted diagrams has both
components of a morphism of the diagrams. -/
noncomputable def intervalLift {S T : diagramObj intervalCell Sets.{u}}
    (ρ : (associativityDatum.{u}.restrict).toFunctor.obj S ⟶
      (associativityDatum.{u}.restrict).toFunctor.obj T) : S ⟶ T where
  app X := match X with
    | false => ρ.app WalkingParallelPair.zero
    | true => ρ.app WalkingParallelPair.one
  naturality {X Y} f := by
    cases X with
    | false =>
      cases Y with
      | false =>
        have h2 : Subsingleton ((false : Bool) ⟶ (false : Bool)) :=
          inferInstanceAs (Subsingleton (ULift (PLift ((false : Bool) ≤ false))))
        have hf : f = 𝟙 (false : Bool) := @Subsingleton.elim _ h2 _ _
        rw [hf, S.map_id, T.map_id, Category.id_comp, Category.comp_id]
      | true =>
        have hleft := ρ.naturality WalkingParallelPairHom.left
        rw [mapsEqL (S := S) (f := f), mapsEqL (S := T) (f := f)] at hleft
        exact hleft
    | true =>
      cases Y with
      | false =>
        have hle : (true : Bool) ≤ false := CategoryTheory.leOfHom f
        exact absurd hle (by decide)
      | true =>
        have h2 : Subsingleton ((true : Bool) ⟶ (true : Bool)) :=
          inferInstanceAs (Subsingleton (ULift (PLift ((true : Bool) ≤ true))))
        have hf : f = 𝟙 (true : Bool) := @Subsingleton.elim _ h2 _ _
        rw [hf, S.map_id, T.map_id, Category.id_comp, Category.comp_id]

set_option backward.isDefEq.respectTransparency false in
/-- The lift restricts back to the morphism it came from. -/
theorem restrict_intervalLift {S T : diagramObj intervalCell Sets.{u}}
    (ρ : (associativityDatum.{u}.restrict).toFunctor.obj S ⟶
      (associativityDatum.{u}.restrict).toFunctor.obj T) :
    (associativityDatum.{u}.restrict).toFunctor.map (intervalLift ρ) = ρ := by
  refine NatTrans.ext ?_
  funext X
  cases X with
  | zero => rfl
  | one => rfl

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the associativity stage to semigroups is full.** -/
theorem assocToSemigrp_full : assocToSemigrp.{u}.Full where
  map_surjective {y z} φ := by
    let Φ : opTwoMagma (assocBase.obj y) ⟶ opTwoMagma (assocBase.obj z) :=
      MagmaCat.ofHom { toFun := fun a => φ.hom a, map_mul' := fun a b => map_mul φ.hom a b }
    refine ⟨{ fst := magmaOpTwoHom Φ
              snd := intervalLift (y.iso.inv ≫
                (associativityDatum.{u}.build).toFunctor.map (magmaOpTwoHom Φ) ≫ z.iso.hom)
              w := ?_ }, ?_⟩
    · change (associativityDatum.{u}.build).toFunctor.map (magmaOpTwoHom Φ) ≫ z.iso.hom =
        y.iso.hom ≫ (associativityDatum.{u}.restrict).toFunctor.map
          (intervalLift (y.iso.inv ≫
            (associativityDatum.{u}.build).toFunctor.map (magmaOpTwoHom Φ) ≫ z.iso.hom))
      rw [restrict_intervalLift, Iso.hom_inv_id_assoc]
    · ext a
      rfl

instance : assocToSemigrp.{u}.Faithful := assocToSemigrp_faithful

instance : assocToSemigrp.{u}.Full := assocToSemigrp_full

instance : assocToSemigrp.{u}.EssSurj := assocToSemigrp_essSurj

instance : assocToSemigrp.{u}.IsEquivalence where

set_option backward.isDefEq.respectTransparency false in
/-- **The associativity extension classifier over `Op_2(𝐒𝐞𝐭)` is equivalent to `Semigrp`**
(`Example 11.1`): the filler of the arity-3 cell is associativity, and the stage is the category of
semigroups. -/
noncomputable def assocEquivSemigrp :
    ↥(associahedralAssociator.matchingObj) ≌ Semigrp.{u} :=
  assocToSemigrp.asEquivalence

end LeanCategories.OperationClassifierTests
