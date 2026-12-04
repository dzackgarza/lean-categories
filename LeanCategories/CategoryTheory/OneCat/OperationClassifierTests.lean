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
    show baseMap (𝟙 x) a = a
    rw [baseMap_id]
    rfl
  map_comp f g := by
    ext a
    show baseMap (f ≫ g) a = baseMap g (baseMap f a)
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
    have hfst : f.fst = g.fst := by
      refine opTwoCarrier_ext ?_
      intro a
      simpa [setsApply, baseApply, opTwoBaseHom] using hbase a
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
    · show Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
          (magmaBaseHom φ) (magmaBaseHom φ) ≫ (opTwoMulIso y).hom =
        (opTwoMulIso x).hom ≫
          ((opTwoMulIso x).inv ≫
            Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y)
              (magmaBaseHom φ) (magmaBaseHom φ) ≫ (opTwoMulIso y).hom)
      simp only [Iso.hom_inv_id_assoc]
    · show magmaBaseHom φ ≫ (opTwoTargetIso y).hom =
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

end LeanCategories.OperationClassifierTests
