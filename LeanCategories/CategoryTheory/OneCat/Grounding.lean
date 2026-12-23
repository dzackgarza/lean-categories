/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.OperadicMatching
public import Mathlib.Algebra.Category.MonCat.Basic
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic

@[expose] public section

/-!
# The `E_1` grounding: `Alg_{E_1}(𝐒𝐞𝐭) ≃ 𝐌𝐨𝐧`

`FOUNDATIONS` `Def. 12.1` builds the algebraic tower from the operation classifier: a binary
operation is an object of `Op_2(𝐒𝐞𝐭)`, associativity is the corresponding property of that
operation (`Example 11.1`: "associativity is therefore a property of a chosen binary operation"),
and monoids are obtained by adding a nullary operation and imposing the two unit diagrams. This
file realizes that tower and proves the grounding identification of `Def. 12.1` with Mathlib's
`MonCat`, through `monTypeEquivalenceMon` for the object-level case (`Rem. 65.2` keeps the
`1`-morphism convention local to the grounding example).

The ingredient that the identification rests on is the source's own: over `𝐒𝐞𝐭` a filler is
*unique when it exists* (`Example 11.1`), so the classification stack of `Op_2`, the nullary
operation `Op_0` and the two unit diagrams carries the same data as the structure below, with the
comparisons recorded as data rather than as equations (`Conv. 64.2`, `M6`).

## Main declarations

* `e1Mul`, `IsAssociativeOp` — the carried operation and its associativity (`Example 11.1`);
* `associativeOps`, `elementOps`, `e1Stack` — the classification stack as `Classifier` values over
  `Op_2(𝐒𝐞𝐭)`, built from the `Classifier.ofProperty` and `Classifier.reindex` owners;
* `E1Alg` — the `E_1`-algebras: an operation, a chosen element, associativity and the two unit
  diagrams;
* `algE1EquivMonCat`, `algE1EquivMon` — the grounding equivalences, with both directions and both
  composites.
-/

namespace LeanCategories

open CategoryTheory CategoryTheory.Limits
open LeanCategories.Foundation.Mathlib

universe u

/-! ## The `E_1` conditions on the operation an object of `Op_2(𝐒𝐞𝐭)` carries -/

/-- The multiplication that an object of `Op_2(𝐒𝐞𝐭)` carries, at two elements (`Example 8.2`). -/
noncomputable abbrev e1Mul (x : operationObj 2 Sets.{u}) (a b : opTwoCarrier x) :
    opTwoCarrier x :=
  opTwoMul x (prodPair a b)

/-- Associativity of the carried operation (`Example 11.1`), as a property of the operation. -/
def IsAssociativeOp (x : operationObj 2 Sets.{u}) : Prop :=
  ∀ a b c : opTwoCarrier x, e1Mul x (e1Mul x a b) c = e1Mul x a (e1Mul x b c)

/-- **The associativity classifier** over `Op_2(𝐒𝐞𝐭)` (`Example 11.1`): the pullback of the filled
associativity square along the functor that builds the square from `(X, μ)` is the full
subcategory of associative operations, because over `𝐒𝐞𝐭` the filler is unique when it exists. -/
noncomputable def associativeOps : Classifier (operationObj 2 Sets.{u}) :=
  Classifier.ofProperty IsAssociativeOp

/-- **The nullary operation classifier** over `Op_2(𝐒𝐞𝐭)` (`Def. 12.1`: "adjoining a nullary
operation"): the arity-`0` operation classifier `Op_0(𝐒𝐞𝐭)` reindexed along the base
`(X, μ) ↦ X`. -/
noncomputable def elementOps : Classifier (operationObj 2 Sets.{u}) :=
  (Classifier.reindex (operationBase 2 Sets.{u}) (operationClassifier 0 Sets.{u})).asClassifier

/-- **The `E_1` classification stack**: the nullary operation classifier over the associativity
classifier, as a classifier over `associativeOps.total`. Its objects are an associative operation,
a chosen element and the comparison isomorphism of the pullback. -/
noncomputable def e1Stack : Classifier (associativeOps.total) :=
  (Classifier.reindex (associativeOps.forget) elementOps).asClassifier

/-! ## The `E_1`-algebras

The structure below is the fibre of `e1Stack` with its comparison data: the unit diagrams are the
two predicates that the element satisfies, which is what `Def. 12.1` imposes and what `Example
11.1` records as a property of the chosen operations. -/

/-- An `E_1`-algebra in `𝐒𝐞𝐭` (`Def. 12.1`): a binary operation, a chosen element, associativity
and the two unit diagrams. -/
structure E1Alg where
  /-- The operation the algebra carries, as an object of the operation classifier. -/
  op : operationObj 2 Sets.{u}
  /-- The element that the nullary operation names. -/
  one : opTwoCarrier op
  /-- Associativity of the operation (`Example 11.1`). -/
  assoc : IsAssociativeOp op
  /-- The left unit diagram. -/
  one_mul : ∀ a : opTwoCarrier op, e1Mul op one a = a
  /-- The right unit diagram. -/
  mul_one : ∀ a : opTwoCarrier op, e1Mul op a one = a

namespace E1Alg

/-- A morphism of `E_1`-algebras: a morphism of the operation classifier that preserves the
multiplication (`opTwoMul_apply`) and the chosen element. -/
@[ext]
structure Hom (A B : E1Alg.{u}) where
  /-- The underlying morphism of `Op_2(𝐒𝐞𝐭)`. -/
  hom : A.op ⟶ B.op
  /-- The element is preserved. -/
  map_one : baseApply hom A.one = B.one

noncomputable instance : Category E1Alg.{u} where
  Hom := Hom
  id A := { hom := 𝟙 A.op, map_one := baseApply_id A.op A.one }
  comp {A B C} f g :=
    { hom := f.hom ≫ g.hom
      map_one := by rw [baseApply_comp, f.map_one, g.map_one] }

/-- Two algebra morphisms with the same underlying operation morphism agree: the remaining field
is a proposition. -/
theorem Hom.eq_of_hom_eq {A B : E1Alg.{u}} {f g : Hom A B} (h : f.hom = g.hom) : f = g := by
  obtain ⟨fh, fm⟩ := f
  obtain ⟨gh, gm⟩ := g
  cases h
  rfl

/-- The monoid that an `E_1`-algebra carries on its own carrier (`Def. 12.1`). -/
@[instance_reducible]
noncomputable def monoid (A : E1Alg.{u}) : Monoid (opTwoCarrier A.op) where
  mul := e1Mul A.op
  one := A.one
  mul_assoc := A.assoc
  one_mul := A.one_mul
  mul_one := A.mul_one

/-- The monoid structure as an instance, so that the functor below is a functor to `MonCat`. -/
noncomputable instance (A : E1Alg.{u}) : Monoid (opTwoCarrier A.op) := monoid A

/-- **The functor from the `E_1`-algebras to monoids**: an algebra goes to its own carrier with the
monoid structure it carries, and a morphism to its base component. -/
noncomputable def toMonCat : E1Alg.{u} ⥤ MonCat.{u} where
  obj A := MonCat.of (opTwoCarrier A.op)
  map {_A _B} f :=
    MonCat.ofHom
      { toFun := baseApply f.hom
        map_one' := f.map_one
        map_mul' := fun a b => opTwoMul_apply f.hom a b }
  map_id A := by
    ext a
    exact baseApply_id A.op a
  map_comp f g := by
    ext a
    exact baseApply_comp f.hom g.hom a

end E1Alg

/-! ## The operation classifier agrees with the multiplication

The lemmas below are the comparisons that make `opTwoMul` a multiplication: a morphism of
`Op_2(𝐒𝐞𝐭)` is determined by its base component, and a function that is multiplicative for the
carried operations underlies a morphism. -/

set_option backward.isDefEq.respectTransparency false in
/-- Two morphisms of `Sets` between carriers agree when they agree at every element. -/
theorem opTwoCarrier_ext {x y : operationObj 2 Sets.{u}} {f g : opTwoCarrier x ⟶ opTwoCarrier y}
    (h : ∀ a, setsApply f a = setsApply g a) : f = g := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) f g ?_
  intro a
  exact h a

set_option backward.isDefEq.respectTransparency false in
/-- **A morphism of `Op_2(𝐒𝐞𝐭)` is determined by its base component**: the 2-cell of the pullback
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

/-- A function that is multiplicative for the carried operations is a morphism of the base after
the product: the naturality square of the multiplication, elementwise. -/
theorem opTwoMul_nat_of_fun {x y : operationObj 2 Sets.{u}} (φ : opTwoCarrier x → opTwoCarrier y)
    (hφ : ∀ a b, φ (opTwoMul x (prodPair a b)) = opTwoMul y (prodPair (φ a) (φ b))) :
    Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) (↾φ) (↾φ) ≫ opTwoMul y =
      opTwoMul x ≫ (↾φ) := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) _ _ ?_
  intro p
  simp only [ConcreteCategory.comp_apply]
  rw [← prodPair_eta p]
  simp only [prod_map_apply]
  exact (hφ _ _).symm

/-- The arrow morphism that a multiplicative function induces between the operations the two
objects of `Op_2(𝐒𝐞𝐭)` carry. -/
noncomputable def opTwoArrowHomOfFun {x y : operationObj 2 Sets.{u}}
    (φ : opTwoCarrier x → opTwoCarrier y)
    (hφ : ∀ a b, φ (opTwoMul x (prodPair a b)) = opTwoMul y (prodPair (φ a) (φ b))) :
    x.snd ⟶ y.snd :=
  CategoryTheory.Arrow.homMk
    ((opTwoMulIso x).inv ≫
      Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) (↾φ) (↾φ) ≫
        (opTwoMulIso y).hom)
    ((opTwoTargetIso x).inv ≫ (↾φ) ≫ (opTwoTargetIso y).hom)
    (by
      have h₁ : (opTwoMulIso y).hom ≫ CategoryTheory.Arrow.hom y.snd =
          opTwoMul y ≫ (opTwoTargetIso y).hom := by
        rw [opTwoMul]
        simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id]
      have h₂ : CategoryTheory.Arrow.hom x.snd ≫ (opTwoTargetIso x).inv =
          (opTwoMulIso x).inv ≫ opTwoMul x := by
        rw [opTwoMul]
        simp only [Category.assoc, Iso.inv_hom_id_assoc]
      calc ((opTwoMulIso x).inv ≫ Limits.prod.map (↾φ) (↾φ) ≫ (opTwoMulIso y).hom) ≫
            CategoryTheory.Arrow.hom y.snd
          = (opTwoMulIso x).inv ≫ (Limits.prod.map (↾φ) (↾φ) ≫
              ((opTwoMulIso y).hom ≫ CategoryTheory.Arrow.hom y.snd)) := by
            simp only [Category.assoc]
        _ = (opTwoMulIso x).inv ≫ (Limits.prod.map (↾φ) (↾φ) ≫
              (opTwoMul y ≫ (opTwoTargetIso y).hom)) := by rw [h₁]
        _ = (opTwoMulIso x).inv ≫ ((Limits.prod.map (↾φ) (↾φ) ≫ opTwoMul y) ≫
              (opTwoTargetIso y).hom) := by simp only [Category.assoc]
        _ = (opTwoMulIso x).inv ≫ ((opTwoMul x ≫ (↾φ)) ≫ (opTwoTargetIso y).hom) := by
            rw [opTwoMul_nat_of_fun φ hφ]
        _ = CategoryTheory.Arrow.hom x.snd ≫ ((opTwoTargetIso x).inv ≫
              ((↾φ) ≫ (opTwoTargetIso y).hom)) := by
            rw [show (opTwoMulIso x).inv ≫ ((opTwoMul x ≫ (↾φ)) ≫ (opTwoTargetIso y).hom)
                = ((opTwoMulIso x).inv ≫ opTwoMul x) ≫ (↾φ) ≫
                    (opTwoTargetIso y).hom from by simp only [Category.assoc],
              ← h₂]
            simp only [Category.assoc])

set_option backward.isDefEq.respectTransparency false in
/-- **A multiplicative function underlies a morphism of `Op_2(𝐒𝐞𝐭)`** (`Example 8.2`): the base
component is the function and the arrow component is `opTwoArrowHomOfFun`. -/
noncomputable def opTwoHomOfFun {x y : operationObj 2 Sets.{u}}
    (φ : opTwoCarrier x → opTwoCarrier y)
    (hφ : ∀ a b, φ (opTwoMul x (prodPair a b)) = opTwoMul y (prodPair (φ a) (φ b))) :
    x ⟶ y where
  fst := ↾φ
  snd := opTwoArrowHomOfFun φ hφ
  w := by
    refine Prod.ext ?_ ?_
    · change Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) (↾φ) (↾φ) ≫
          (opTwoMulIso y).hom =
        (opTwoMulIso x).hom ≫
          ((opTwoMulIso x).inv ≫
            Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) (↾φ) (↾φ) ≫
              (opTwoMulIso y).hom)
      simp only [Iso.hom_inv_id_assoc]
    · change (↾φ) ≫ (opTwoTargetIso y).hom =
        (opTwoTargetIso x).hom ≫ ((opTwoTargetIso x).inv ≫ (↾φ) ≫ (opTwoTargetIso y).hom)
      simp only [Iso.hom_inv_id_assoc]

/-! ## The grounding equivalences -/

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the `E_1`-algebras to monoids is faithful**: an algebra morphism is
determined by its base component, which is `opTwoHom_ext`. -/
theorem e1ToMonCat_faithful : E1Alg.toMonCat.{u}.Faithful where
  map_injective {A B} f g h := by
    have hbase : ∀ a, baseApply f.hom a = baseApply g.hom a := by
      intro a
      have hh : (E1Alg.toMonCat.map f).hom = (E1Alg.toMonCat.map g).hom :=
        congrArg MonCat.Hom.hom h
      have hm := congrFun (congrArg
        (fun t : (opTwoCarrier A.op →* opTwoCarrier B.op) => (⇑t)) hh) a
      simpa [E1Alg.toMonCat] using hm
    exact E1Alg.Hom.eq_of_hom_eq (opTwoHom_ext hbase)

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the `E_1`-algebras to monoids is full**: a monoid homomorphism is
multiplicative for the carried operations and preserves the chosen element, so it underlies a
morphism of the operation classifier (`opTwoHomOfFun`). -/
theorem e1ToMonCat_full : E1Alg.toMonCat.{u}.Full where
  map_surjective {A B} ψ :=
    ⟨{ hom := opTwoHomOfFun (fun a => ConcreteCategory.hom ψ a)
          (fun a b => map_mul (ConcreteCategory.hom ψ) a b)
       map_one := map_one (ConcreteCategory.hom ψ) },
     by
       refine MonCat.hom_ext ?_
       exact MonoidHom.ext fun a => rfl⟩

/-- The multiplication of a type, as a morphism of `Sets` on its binary product. -/
noncomputable def mulMap (X : Type u) [Mul X] : (Limits.prod X X : Type u) ⟶ X :=
  ↾(fun p => (Limits.prod.fst (X := X) (Y := X) p) * (Limits.prod.snd (X := X) (Y := X) p))

/-- The object of `Op_2(𝐒𝐞𝐭)` that a multiplication defines (`Example 8.2`). -/
noncomputable abbrev opTwoOfMul (X : Type u) [Mul X] : operationObj 2 Sets.{u} :=
  ⟨X, CategoryTheory.Arrow.mk (mulMap X), Iso.refl ((Limits.prod X X, X))⟩

set_option backward.isDefEq.respectTransparency false in
/-- The operation that the object attached to a multiplication carries is that multiplication. -/
theorem opTwoOfMul_mul (X : Type u) [Mul X] (a b : opTwoCarrier (opTwoOfMul X)) :
    e1Mul (opTwoOfMul X) a b = (show X from a) * (show X from b) := by
  have hIso : (opTwoMulIso (opTwoOfMul X)).hom = 𝟙 (Limits.prod X X) := by
    rw [opTwoMulIso]
    rfl
  have hTgt : (opTwoTargetIso (opTwoOfMul X)).inv = 𝟙 X := by
    rw [opTwoTargetIso]
    rfl
  have hpt : ∀ p : (Limits.prod X X : Type u),
      opTwoMul (opTwoOfMul X) p =
        (Limits.prod.fst (X := X) (Y := X) p) * (Limits.prod.snd (X := X) (Y := X) p) := by
    intro p
    rw [opTwoMul, hIso, hTgt]
    rfl
  change opTwoMul (opTwoOfMul X) (prodPair a b) = (show X from a) * (show X from b)
  have hmul : opTwoMul (opTwoOfMul X) = mulMap X := by
    rw [opTwoMul, hIso, hTgt]
    rfl
  rw [hmul]
  change (Limits.prod.fst (X := X) (Y := X) (prodPair a b)) *
    (Limits.prod.snd (X := X) (Y := X) (prodPair a b)) = (show X from a) * (show X from b)
  rw [prodPair_fst, prodPair_snd]

/-- The `E_1`-algebra that a monoid carries (`Def. 12.1`). -/
noncomputable def e1AlgOfMonoid (M : MonCat.{u}) : E1Alg.{u} where
  op := opTwoOfMul (M : Type u)
  one := (show (M : Type u) from (1 : M))
  assoc a b c := by
    rw [opTwoOfMul_mul, opTwoOfMul_mul, opTwoOfMul_mul, opTwoOfMul_mul, mul_assoc]
  one_mul a := by rw [opTwoOfMul_mul, one_mul]
  mul_one a := by rw [opTwoOfMul_mul, mul_one]

set_option backward.isDefEq.respectTransparency false in
/-- **The functor from the `E_1`-algebras to monoids is essentially surjective**: every monoid is
the carrier of an `E_1`-algebra, by `e1AlgOfMonoid`. -/
theorem e1ToMonCat_essSurj : E1Alg.toMonCat.{u}.EssSurj where
  mem_essImage M :=
    ⟨e1AlgOfMonoid M, ⟨MulEquiv.toMonCatIso
      { toFun := id
        invFun := id
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        map_mul' := fun a b => opTwoOfMul_mul (M : Type u) a b }⟩⟩

instance : E1Alg.toMonCat.{u}.Faithful := e1ToMonCat_faithful

instance : E1Alg.toMonCat.{u}.Full := e1ToMonCat_full

instance : E1Alg.toMonCat.{u}.EssSurj := e1ToMonCat_essSurj

instance : E1Alg.toMonCat.{u}.IsEquivalence where

/-- **`Alg_{E_1}(𝐒𝐞𝐭) ≌ 𝐌𝐨𝐧`** (`Def. 12.1`, FR-005): the `E_1`-algebras in `𝐒𝐞𝐭` are the
monoids, by a functor that is full, faithful and essentially surjective with its inverse. -/
noncomputable def algE1EquivMonCat : E1Alg.{u} ≌ MonCat.{u} :=
  E1Alg.toMonCat.asEquivalence

/-- **`Alg_{E_1}(𝐒𝐞𝐭) ≃ 𝐌𝐨𝐧` through `monTypeEquivalenceMon`** (`Rem. 65.2`): the composite of
`algE1EquivMonCat` with Mathlib's equivalence between internal monoid objects in `Type` and bundled
monoids. The object-level case of the grounding is this equivalence; no `1`-morphism convention is
fixed globally by it. -/
noncomputable def algE1EquivMon : E1Alg.{u} ≌ Mon (Type u) :=
  algE1EquivMonCat.trans monTypeEquivalenceMon.symm

/-! ## The two-operation pullback over `𝐒𝐞𝐭`, and rings as its refinement

`Def. 12.3` asks for a set with two binary operations as the pullback of two magma structures over
`𝐒𝐞𝐭`, and a ring as its iterated refinement: the additive leg and the multiplicative leg are
genuine parallel functors whose agreement of underlying sets is coherence data (`Rem. 12.4`). -/

/-- The base of the magma classifier: `𝐌𝐚𝐠 ⟶ 𝐒𝐞𝐭`. -/
noncomputable def magmaForget : Magmas.{u} ⟶ Sets.{u} :=
  (forget MagmaCat.{u}).toCatHom

/-- **The two-operation category** (`Def. 12.3`): the categorical pullback over `𝐒𝐞𝐭` of the magma
classifier along itself. An object is a set with a magma structure and a second binary operation on
the same carrier; the two operations are related only by the pullback's comparison isomorphism,
never by an equation. -/
noncomputable def twoOperations : Classifier Magmas.{u} :=
  relativeOperationClassifier 2 Sets.{u} magmaForget

/-- The underlying-set functor of the two-operation category: the composite of the two layers'
forgetful functors. -/
noncomputable def twoOperationsForget : twoOperations.total ⟶ Sets.{u} :=
  twoOperations.forget ≫ magmaForget

/-- An object of `Op_2(𝐒𝐞𝐭)` from a binary operation written as a function. -/
noncomputable abbrev opTwoOfFun (X : Type u) (f : X → X → X) : operationObj 2 Sets.{u} :=
  ⟨X, CategoryTheory.Arrow.mk
      (↾(fun p => f (Limits.prod.fst (X := X) (Y := X) p)
        (Limits.prod.snd (X := X) (Y := X) p))),
    Iso.refl ((Limits.prod X X, X))⟩

set_option backward.isDefEq.respectTransparency false in
/-- The operation that the object attached to a function carries is that function. -/
theorem opTwoOfFun_apply (X : Type u) (f : X → X → X) (a b : opTwoCarrier (opTwoOfFun X f)) :
    e1Mul (opTwoOfFun X f) a b = f (show X from a) (show X from b) := by
  have hpt : ∀ p : (Limits.prod X X : Type u),
      opTwoMul (opTwoOfFun X f) p =
        f (Limits.prod.fst (X := X) (Y := X) p) (Limits.prod.snd (X := X) (Y := X) p) := by
    intro p
    rw [opTwoMul]
    rfl
  change opTwoMul (opTwoOfFun X f) (prodPair a b) = _
  rw [hpt, prodPair_fst, prodPair_snd]

/-- The additive operation of a ring, as an object of `Op_2(𝐒𝐞𝐭)`. -/
noncomputable abbrev opTwoOfAdd (R : RingCat.{u}) : operationObj 2 Sets.{u} :=
  opTwoOfFun (R : Type u) (fun a b => a + b)

/-- **A ring as a point of the two-operation category** (`Def. 12.3`): the multiplicative operation
is the base magma and the additive operation the second one, on one carrier. -/
noncomputable def ringTwoOperations (R : RingCat.{u}) : ↥twoOperations.total :=
  ⟨MagmaCat.of R, opTwoOfAdd R, Iso.refl ((R : Type u))⟩

/-- The base of a ring's point is its multiplicative magma (`Rem. 12.4`'s `U_×` leg). -/
theorem ringTwoOperations_base (R : RingCat.{u}) :
    twoOperations.forgetFunctor.obj (ringTwoOperations R) = MagmaCat.of R := rfl

/-- The underlying set of the point is the ring's own carrier: the two legs agree on sets. -/
theorem ringTwoOperations_carrier (R : RingCat.{u}) :
    (twoOperationsForget.toFunctor.obj (ringTwoOperations R) : Type u) = (R : Type u) := rfl

/-- The second operation of a ring's point is its addition, not its multiplication: the refinement
carries two structurally different operations on one carrier (`Rem. 12.4`). -/
theorem ringTwoOperations_second (R : RingCat.{u}) :
    (operationMorphism 2 Sets.{u} (ringTwoOperations R).snd) =
      (↾(fun p : (Limits.prod (R : Type u) (R : Type u) : Type u) =>
        (Limits.prod.fst (X := (R : Type u)) (Y := (R : Type u)) p) +
          (Limits.prod.snd (X := (R : Type u)) (Y := (R : Type u)) p))) := rfl

set_option backward.isDefEq.respectTransparency false in
/-- A ring homomorphism as a morphism of the multiplicative magmas. -/
noncomputable def ringHomToMagma {R S : RingCat.{u}} (φ : R ⟶ S) :
    MagmaCat.of (R : Type u) ⟶ MagmaCat.of (S : Type u) :=
  MagmaCat.ofHom
    { toFun := fun a => ConcreteCategory.hom φ a
      map_mul' := map_mul (ConcreteCategory.hom φ) }

/-- `ringHomToMagma` sends identities to identities. -/
theorem ringHomToMagma_id (R : RingCat.{u}) :
    ringHomToMagma (𝟙 R) = 𝟙 (MagmaCat.of (R : Type u)) :=
  MagmaCat.hom_ext (MulHom.ext fun _ => rfl)

/-- `ringHomToMagma` sends composites to composites. -/
theorem ringHomToMagma_comp {R S T : RingCat.{u}} (f : R ⟶ S) (g : S ⟶ T) :
    ringHomToMagma (f ≫ g) = ringHomToMagma f ≫ ringHomToMagma g :=
  MagmaCat.hom_ext (MulHom.ext fun _ => rfl)

/-- The multiplicative magma of a ring, as the base leg `U_×` of `Def. 12.3`. -/
noncomputable def ringForgetToMagma : RingCat.{u} ⥤ MagmaCat.{u} where
  obj R := MagmaCat.of (R : Type u)
  map {_R _S} φ := ringHomToMagma φ
  map_id R := ringHomToMagma_id R
  map_comp f g := ringHomToMagma_comp f g

/-- **The functor from rings to the two-operation category** (`Def. 12.3`, `Rem. 12.4`): a ring goes
to its multiplicative magma carrying the additive operation, and a ring homomorphism to the pair of
its multiplicative and additive actions under the pullback's comparison. -/
noncomputable def ringToTwoOperations : RingCat.{u} ⥤ ↥twoOperations.total where
  obj R := ringTwoOperations R
  map {_R _S} φ :=
    { fst := ringHomToMagma φ
      snd := opTwoHomOfFun (x := opTwoOfAdd _R) (y := opTwoOfAdd _S)
        (fun a => ConcreteCategory.hom φ a)
        (fun a b => by
          have hR : opTwoMul (opTwoOfAdd _R) (prodPair a b) =
              (show (_R : Type u) from a) + (show (_R : Type u) from b) :=
            opTwoOfFun_apply (_R : Type u) (fun x y => x + y) a b
          have hS : opTwoMul (opTwoOfAdd _S)
              (prodPair ((ConcreteCategory.hom φ) a) ((ConcreteCategory.hom φ) b)) =
              (show (_S : Type u) from (ConcreteCategory.hom φ) a) +
                (show (_S : Type u) from (ConcreteCategory.hom φ) b) :=
            opTwoOfFun_apply (_S : Type u) (fun x y => x + y) _ _
          rw [hR, hS, map_add]) }
  map_id R :=
    CategoryTheory.Limits.CategoricalPullback.hom_ext (ringHomToMagma_id R)
      (opTwoHom_ext (fun _ => rfl))
  map_comp f g :=
    CategoryTheory.Limits.CategoricalPullback.hom_ext (ringHomToMagma_comp f g)
      (opTwoHom_ext (fun _ => rfl))

/-- The base leg of the refinement: forgetting the second operation from a ring's point recovers
its multiplicative magma. -/
theorem ringToTwoOperations_base_obj (R : RingCat.{u}) :
    twoOperations.forgetFunctor.obj (ringToTwoOperations.obj R) = MagmaCat.of (R : Type u) := rfl

/-- The second leg of the refinement: the additive operation of the point is the one the functor
puts on the carrier. -/
theorem ringToTwoOperations_second_leg (R : RingCat.{u}) :
    (ringToTwoOperations.obj R).snd = opTwoOfAdd R := rfl

/-- **The iterated-refinement triangle** (`Rem. 12.4`), at objects: the base leg of a ring's
refinement is the ring's multiplicative magma (`U_×`). -/
theorem ringRefinementTriangle_obj (R : RingCat.{u}) :
    twoOperations.forgetFunctor.obj (ringToTwoOperations.obj R) = ringForgetToMagma.obj R := rfl

/-- **The iterated-refinement triangle** at every morphism: the two leg composites agree on ring
homomorphisms, so the base leg is the multiplicative one and not a third construction. -/
theorem ringRefinementTriangle_map {R S : RingCat.{u}} (φ : R ⟶ S) :
    twoOperations.forgetFunctor.map (ringToTwoOperations.map φ) = ringForgetToMagma.map φ := rfl

/-- **The carrier agreement of `Rem. 12.4`**, exactly: both legs of a ring's refinement have the
ring itself as underlying set. -/
theorem ringRefinement_carrier (R : RingCat.{u}) :
    (twoOperationsForget.toFunctor.obj (ringToTwoOperations.obj R) : Type u) = (R : Type u) := rfl

/-- The carrier agreement at every ring homomorphism: the composite of the refinement with the
two-operation forgetful functor is the ring's own underlying-set functor on arrows. -/
theorem ringRefinementCarrier_map {R S : RingCat.{u}} (φ : R ⟶ S) :
    twoOperationsForget.toFunctor.map (ringToTwoOperations.map φ) =
      (forget RingCat.{u}).map φ := by
  refine ConcreteCategory.hom_ext (C := Type u) (CC := fun X => X) _ _ ?_
  intro a
  rfl

end LeanCategories
