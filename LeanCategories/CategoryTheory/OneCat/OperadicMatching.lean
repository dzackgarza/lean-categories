/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.DiagramExtension
public import LeanCategories.Foundation.Mathlib
public import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
public import Mathlib.CategoryTheory.Limits.Types.Products

@[expose] public section

/-!
# Operadic matching and the associahedral presentation

The operadic matching hook of `FOUNDATIONS` Definition 10.2 and the named cofibrant presentation
that instantiates it (research D4, `Rem. 10.4`, `Rem. 65.3`).

* `CofibrantOperadModel` names the operad model. The matching tower is a presentation of one
  model, and `Rem. 10.4` requires it to be named: two cofibrant models of `A_∞` give equivalent
  algebra categories but not identical cell presentations. The only model named here is the
  Stasheff associahedral one; every further model enters with the cells that realize it.
* `GeneratingCell` is one generating cell of the tower: its arity, the shape of the cell and the
  shape of its boundary, with the boundary inclusion.
* `OperadicMatchingHook` is the stage construction. A stage is a named model, an arity, and a
  **boundary-extension datum** whose boundary the lower operations build; the stage's matching
  object is the total of the diagram-extension classifier of that datum, and the matching
  conditions are its fillers (`Def. 10.2`: "the next stage is obtained by the homotopy pullback
  selecting fillers extending this prescribed boundary"). The cell is *derived* from the datum, so
  the hook cannot carry a presentation that its datum does not instantiate.
* The arity-3 cell — associativity and its square (`Example 11.1`) — is instantiated over
  `Op_2(Sets)` in `associahedralAssociator`, and the arity-4 cell — the pentagon — over the
  associativity stage's own total in `associahedralPentagon`. Both use the `0`-truncated
  presentation of `Remark 9.3`: the two composite sides of the coherence are the boundary
  (`WalkingParallelPair`) and the filler is the equifier identifying them.

The arithmetic of the set-level instantaneous data is the product calculus of `Limits.prod` in
`Type u` (`prodPair`, `prod_lift_apply`, `prod_map_apply`, `prodAssoc_apply`): the operations of
an object of `Op_2(Sets)` are morphisms `X ⨯ X ⟶ X`, and the composites are built from them by
`Limits.prod.map`.
-/

namespace LeanCategories

open CategoryTheory CategoryTheory.Limits
open LeanCategories.Foundation.Mathlib

universe u

/-! ## The presentation and the hook -/

/-- The cofibrant operad models that a cellular matching presentation may name (`Rem. 10.4`,
`Rem. 65.3`). Naming the model is data: the cells of the tower are the cells of the named model. -/
inductive CofibrantOperadModel : Type where
  /-- Stasheff's associahedra, the cofibrant `A_∞` model (research D4). -/
  | stasheffAssociahedra

/-- A generating cell of a cellular presentation (`Def. 10.2`): its arity, the shape of the cell,
the shape of its boundary, and the boundary inclusion. -/
structure GeneratingCell : Type 1 where
  /-- The arity of the operations the cell acts on. -/
  arity : ℕ
  /-- The shape of the cell. -/
  cell : ObjCat.{0, 0}
  /-- The shape of the cell's boundary. -/
  boundary : ObjCat.{0, 0}
  /-- The boundary inclusion `∂K ⟶ K`. -/
  inclusion : boundary ⟶ cell

/-- **The operadic matching hook** (`Def. 10.2`) at one stage: a named cofibrant model, the arity
of the generating cell, and the boundary-extension datum whose boundary the operations of lower
arity build. -/
structure OperadicMatchingHook (E : ObjCat.{u + 1, u}) where
  /-- The named cofibrant model of the presentation (`Rem. 10.4`). -/
  presentation : CofibrantOperadModel
  /-- The arity of the generating cell this stage attaches. -/
  arity : ℕ
  /-- The boundary-extension datum built from the lower operations. -/
  datum : BoundaryExtensionDatum E

namespace OperadicMatchingHook

variable {E : ObjCat.{u + 1, u}} (H : OperadicMatchingHook E)

/-- The generating cell that a hook's datum instantiates. It is derived from the datum, so no
hook can claim a cell whose boundary inclusion its datum does not carry. -/
noncomputable def cell : GeneratingCell where
  arity := H.arity
  cell := H.datum.shape
  boundary := H.datum.boundary
  inclusion := H.datum.inclusion

/-- The arity of the hook's cell. -/
theorem cell_arity : H.cell.arity = H.arity := rfl

/-- The **matching-object stage** of `Def. 10.2`: the classifier of fillers of the cell's boundary
over the base of lower operations. -/
noncomputable def matchingClassifier : Classifier H.datum.base :=
  H.datum.classifier

/-- The matching object `M_r`: the total of the stage. -/
noncomputable abbrev matchingObj : ObjCat.{u + 1, u} :=
  H.datum.total

/-- The matching conditions at an object of the base are the fillers of the cell's boundary
(`Def. 10.2`): a `K`-diagram and the actual identification of its boundary with the prescribed
one. Nothing about the stage is propositional. -/
noncomputable def matchingConditions (b : H.datum.base) : Type (u + 1) :=
  Filler H.datum b

end OperadicMatchingHook

/-! ## The set-level shapes and product calculus -/

/-- The boundary shape of the `0`-truncated coherence cells: the two composite sides of the
coherence, as two parallel arrows (`Remark 9.3`). -/
abbrev parallelBoundary : ObjCat.{0, 0} := Cat.of WalkingParallelPair

/-- The cell shape of the `0`-truncated coherence cells: the filler identifying the two sides, as
the arrow of the interval (the poset `Bool`, `Remark 9.3`). -/
abbrev intervalCell : ObjCat.{0, 0} := Cat.of Bool

/-- The boundary inclusion of the interval: both parallel arrows of the boundary become the unique
arrow of the cell, so that the extension data is an identification of the two sides. -/
def collapseInclusion : WalkingParallelPair ⥤ Bool where
  obj x := match x with
    | .zero => false
    | .one => true
  map {x y} f := match x, y, f with
    | _, _, .left => homOfLE (by decide : false ≤ true)
    | _, _, .right => homOfLE (by decide : false ≤ true)
    | _, _, .id _ => 𝟙 _
  map_id := by rintro (_ | _) <;> rfl
  map_comp := by
    rintro (_ | _) (_ | _) (_ | _) f g <;> cases f <;> cases g <;>
      first | rfl

/-- The boundary inclusion as a morphism of the ambient model. -/
noncomputable def collapse : parallelBoundary ⟶ intervalCell := collapseInclusion.toCatHom

/-- The canonical element of the binary product in `Type u`. -/
noncomputable def prodPair {X Y : Type u} (x : X) (y : Y) : (Limits.prod X Y : Type u) :=
  (Types.binaryProductIso X Y).inv (x, y)

/-- The first projection of `prodPair`. -/
theorem prodPair_fst {X Y : Type u} (x : X) (y : Y) :
    (Limits.prod.fst (X := X) (Y := Y)) (prodPair x y) = x := by
  simp [prodPair]

/-- The second projection of `prodPair`. -/
theorem prodPair_snd {X Y : Type u} (x : X) (y : Y) :
    (Limits.prod.snd (X := X) (Y := Y)) (prodPair x y) = y := by
  simp [prodPair]

/-- Every element of a type-level binary product is the pairing of its two projections: the
product of `Type u` is the categorical product of `Limits.prod`, not a product-shaped name. -/
theorem prodPair_eta {X Y : Type u} (p : (Limits.prod X Y : Type u)) :
    prodPair ((Limits.prod.fst (X := X) (Y := Y)) p)
      ((Limits.prod.snd (X := X) (Y := Y)) p) = p := by
  refine (Types.binaryProductIso X Y).toEquiv.injective ?_
  simp only [Iso.toEquiv_apply, prodPair, Iso.inv_hom_id_apply]
  exact Prod.ext (by simp) (by simp)

/-- The universal map of the type-level product, elementwise. -/
theorem prod_lift_apply {X Y Z : Type u} (f : X ⟶ Y) (g : X ⟶ Z) (x : X) :
    (Limits.prod.lift f g : X ⟶ Limits.prod Y Z) x = prodPair (f x) (g x) := by
  rw [← prodPair_eta (Limits.prod.lift f g x)]
  congr 1
  · rw [← ConcreteCategory.comp_apply, Limits.prod.lift_fst]
  · rw [← ConcreteCategory.comp_apply, Limits.prod.lift_snd]

/-- The product map, elementwise. -/
theorem prod_map_apply {X Y Z W : Type u} (f : X ⟶ Y) (g : Z ⟶ W) (x : X) (z : Z) :
    (Limits.prod.map f g : Limits.prod X Z ⟶ Limits.prod Y W) (prodPair x z) =
      prodPair (f x) (g z) := by
  rw [← prodPair_eta ((Limits.prod.map f g : Limits.prod X Z ⟶ Limits.prod Y W) (prodPair x z))]
  congr 1
  · rw [← ConcreteCategory.comp_apply, Limits.prod.map_fst, ConcreteCategory.comp_apply,
      prodPair_fst]
  · rw [← ConcreteCategory.comp_apply, Limits.prod.map_snd, ConcreteCategory.comp_apply,
      prodPair_snd]

/-- The associator of the type-level product, `(X ⨯ Y) ⨯ Z ⟶ X ⨯ (Y ⨯ Z)`. -/
noncomputable def prodAssoc (X Y Z : Type u) :
    (Limits.prod (Limits.prod X Y) Z : Type u) ⟶ (Limits.prod X (Limits.prod Y Z) : Type u) :=
  Limits.prod.lift
    (Limits.prod.fst (X := Limits.prod X Y) (Y := Z) ≫ Limits.prod.fst (X := X) (Y := Y))
    (Limits.prod.lift
      (Limits.prod.fst (X := Limits.prod X Y) (Y := Z) ≫ Limits.prod.snd (X := X) (Y := Y))
      (Limits.prod.snd (X := Limits.prod X Y) (Y := Z)))

/-- The associator's value on a triple, elementwise. -/
theorem prodAssoc_apply (X Y Z : Type u) (x : X) (y : Y) (z : Z) :
    prodAssoc X Y Z (prodPair (prodPair x y) z) = prodPair x (prodPair y z) := by
  rw [prodAssoc, prod_lift_apply]
  congr 1
  · rw [ConcreteCategory.comp_apply, prodPair_fst, prodPair_fst]
  · rw [prod_lift_apply]
    congr 1
    · rw [ConcreteCategory.comp_apply, prodPair_fst, prodPair_snd]
    · rw [prodPair_snd]

/-- A natural transformation of two parallel-pair diagrams, from its two components and the two
squares they form with the two arrows (`Fun(WalkingParallelPair, C)` is the category of parallel
pairs). -/
noncomputable def parallelNatTrans {A B A' B' : Type u} {f g : A ⟶ B} {f' g' : A' ⟶ B'}
    (α : A ⟶ A') (β : B ⟶ B') (h₁ : α ≫ f' = f ≫ β) (h₂ : α ≫ g' = g ≫ β) :
    Limits.parallelPair f g ⟶ Limits.parallelPair f' g' where
  app X := match X with
    | .zero => α
    | .one => β
  naturality {X Y} h := by
    cases h with
    | left => simpa using h₁.symm
    | right => simpa using h₂.symm
    | id X => cases X <;> simp

/-! ## The finite products of `Sets`

`Sets` is `Type u` written as the bundle, and the instances Mathlib gives `Type u` are what make
its objects into operations: a binary product in the ambient object of the operation classifier,
and a terminal object for the `0`-ary arity. -/

/-- The binary products of `Sets` are the type-level binary products. -/
instance : HasBinaryProducts ↥Sets.{u} := inferInstanceAs (HasBinaryProducts (Type u))

/-- The terminal object of `Sets` is the type-level terminal object. -/
instance : HasTerminal ↥Sets.{u} := inferInstanceAs (HasTerminal (Type u))

/-! ## The multiplication of an object of `Op_2(Sets)` -/

/-- The carrier of an object of `Op_2(Sets)`, as a type: `Sets` is `Type u`, and writing the
carrier at that type is what puts the type-level product instances in scope. -/
abbrev opTwoCarrier (x : operationObj 2 Sets.{u}) : Type u := x.fst

/-- The source comparison of an object of `Op_2(Sets)`: `X ⨯ X ≅ a.left`. -/
noncomputable def opTwoMulIso (x : operationObj 2 Sets.{u}) :
    (Limits.prod (opTwoCarrier x) (opTwoCarrier x)) ≅ CategoryTheory.Arrow.left x.snd :=
  (CategoryTheory.Prod.fst (C := ↥Sets.{u}) (D := ↥Sets.{u})).mapIso x.iso

/-- The target comparison of an object of `Op_2(Sets)`: `X ≅ a.right`. -/
noncomputable def opTwoTargetIso (x : operationObj 2 Sets.{u}) :
    x.fst ≅ CategoryTheory.Arrow.right x.snd :=
  (CategoryTheory.Prod.snd (C := ↥Sets.{u}) (D := ↥Sets.{u})).mapIso x.iso

/-- The binary operation that an object of `Op_2(Sets)` carries on its own carrier: the arrow
`X ⨯ X ⟶ X` of `Example 8.2`. -/
noncomputable def opTwoMul (x : operationObj 2 Sets.{u}) :
    (Limits.prod (opTwoCarrier x) (opTwoCarrier x)) ⟶ opTwoCarrier x :=
  ((opTwoMulIso x).hom ≫ CategoryTheory.Arrow.hom x.snd) ≫ (opTwoTargetIso x).inv

/-- The first component of the arity functor `γ_2` on a morphism is the product map. -/
theorem arityFunctor_fst_map {X Y : Type u} (f : X ⟶ Y) :
    (CategoryTheory.Prod.fst (C := Type u) (D := Type u)).map
        ((arityFunctor (Type u) 2).map f) = Limits.prod.map f f := rfl

/-- The second component of the arity functor `γ_2` on a morphism is the morphism itself. -/
theorem arityFunctor_snd_map {X Y : Type u} (f : X ⟶ Y) :
    (CategoryTheory.Prod.snd (C := Type u) (D := Type u)).map
        ((arityFunctor (Type u) 2).map f) = f := rfl

/-- The first component of endpoint evaluation on a morphism of arrows is its source map. -/
theorem endpointEval_fst_map {a a' : CategoryTheory.Arrow (Type u)} (g : a ⟶ a') :
    (CategoryTheory.Prod.fst (C := Type u) (D := Type u)).map
        ((endpointEval Sets.{u}).toFunctor.map g) = CategoryTheory.Arrow.Hom.left g := rfl

/-- The second component of endpoint evaluation on a morphism of arrows is its target map. -/
theorem endpointEval_snd_map {a a' : CategoryTheory.Arrow (Type u)} (g : a ⟶ a') :
    (CategoryTheory.Prod.snd (C := Type u) (D := Type u)).map
        ((endpointEval Sets.{u}).toFunctor.map g) = CategoryTheory.Arrow.Hom.right g := rfl

/-- The operation of `Op_2(Sets)` is natural: a morphism of `Op_2(Sets)` is multiplicative for the
operations that its objects carry (`Example 8.2`: a morphism `f` of magmas satisfies
`f ∘ μ = ν ∘ (f × f)`). -/
theorem opTwoMul_natural {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    opTwoMul x ≫ f.fst =
      Limits.prod.map (W := opTwoCarrier x) (X := opTwoCarrier x)
        (Y := opTwoCarrier y) (Z := opTwoCarrier y) f.fst f.fst ≫ opTwoMul y := by
  have h₁ := congrArg (CategoryTheory.Prod.fst (C := ↥Sets.{u}) (D := ↥Sets.{u})).map f.w
  have h₂ := congrArg (CategoryTheory.Prod.snd (C := ↥Sets.{u}) (D := ↥Sets.{u})).map f.w
  simp only [Functor.map_comp] at h₁ h₂
  have key₁ : Limits.prod.map (W := opTwoCarrier x) (X := opTwoCarrier x)
      (Y := opTwoCarrier y) (Z := opTwoCarrier y) f.fst f.fst ≫ (opTwoMulIso y).hom =
      (opTwoMulIso x).hom ≫ CategoryTheory.Arrow.Hom.left f.snd := h₁
  have key₂ : f.fst ≫ (opTwoTargetIso y).hom =
      (opTwoTargetIso x).hom ≫ CategoryTheory.Arrow.Hom.right f.snd := h₂
  have step₁ : (opTwoTargetIso x).inv ≫ f.fst =
      CategoryTheory.Arrow.Hom.right f.snd ≫ (opTwoTargetIso y).inv := by
    calc (opTwoTargetIso x).inv ≫ f.fst
        = (opTwoTargetIso x).inv ≫ (f.fst ≫ (opTwoTargetIso y).hom) ≫ (opTwoTargetIso y).inv := by
            simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id]
      _ = (opTwoTargetIso x).inv ≫
            ((opTwoTargetIso x).hom ≫ CategoryTheory.Arrow.Hom.right f.snd) ≫
              (opTwoTargetIso y).inv := by rw [key₂]
      _ = CategoryTheory.Arrow.Hom.right f.snd ≫ (opTwoTargetIso y).inv := by
            simp only [Category.assoc, Iso.inv_hom_id_assoc]
  have hw : CategoryTheory.Arrow.hom x.snd ≫
        (CategoryTheory.Arrow.Hom.right f.snd ≫ (opTwoTargetIso y).inv) =
      CategoryTheory.Arrow.Hom.left f.snd ≫
        (CategoryTheory.Arrow.hom y.snd ≫ (opTwoTargetIso y).inv) := by
    rw [← Category.assoc, ← Category.assoc]
    exact congrArg (fun z => z ≫ (opTwoTargetIso y).inv)
      (CategoryTheory.Arrow.Hom.w f.snd).symm
  calc opTwoMul x ≫ f.fst
      = (opTwoMulIso x).hom ≫
          (CategoryTheory.Arrow.hom x.snd ≫ ((opTwoTargetIso x).inv ≫ f.fst)) := by
          rw [opTwoMul]; simp only [Category.assoc]
    _ = (opTwoMulIso x).hom ≫ (CategoryTheory.Arrow.hom x.snd ≫
          (CategoryTheory.Arrow.Hom.right f.snd ≫ (opTwoTargetIso y).inv)) := by rw [step₁]
    _ = (opTwoMulIso x).hom ≫ (CategoryTheory.Arrow.Hom.left f.snd ≫
          (CategoryTheory.Arrow.hom y.snd ≫ (opTwoTargetIso y).inv)) := by rw [hw]
    _ = (Limits.prod.map (W := opTwoCarrier x) (X := opTwoCarrier x) (Y := opTwoCarrier y)
          (Z := opTwoCarrier y) f.fst f.fst ≫ (opTwoMulIso y).hom) ≫
          (CategoryTheory.Arrow.hom y.snd ≫ (opTwoTargetIso y).inv) := by
          rw [← Category.assoc, ← key₁]
    _ = Limits.prod.map (W := opTwoCarrier x) (X := opTwoCarrier x)
          (Y := opTwoCarrier y) (Z := opTwoCarrier y) f.fst f.fst ≫ opTwoMul y := by
          rw [opTwoMul]; simp only [Category.assoc]


/-! ## The associativity stage over `Op_2(Sets)`

The two composite sides of `Example 11.1`, their naturality, and the stage that the arity-3 cell of
the Stasheff presentation attaches (`Def. 10.2`). -/


/-- Apply a morphism of `Sets` at an element. `Sets` is `Type u` written as the bundle, and the
concrete-category instance on `Type u` needs its carrier family named explicitly. -/
noncomputable abbrev setsApply {X Y : Type u} (f : X ⟶ Y) (x : X) : Y :=
  ConcreteCategory.hom (C := Type u) (CC := fun X => X) f x

/-- `setsApply` composes. -/
theorem setsApply_comp {X Y Z : Type u} (f : X ⟶ Y) (g : Y ⟶ Z) (x : X) :
    setsApply (f ≫ g) x = setsApply g (setsApply f x) :=
  ConcreteCategory.comp_apply f g x

/-- The binary product of a carrier. -/
abbrev opTwoPair (x : operationObj 2 Sets.{u}) : Type u :=
  (Limits.prod (opTwoCarrier x) (opTwoCarrier x) : Type u)

/-- The ternary product of a carrier, the source of the associativity composites. -/
abbrev opTwoTriple (x : operationObj 2 Sets.{u}) : Type u :=
  (Limits.prod (opTwoPair x) (opTwoCarrier x) : Type u)

/-- The base component of a morphism of `Op_2(Sets)`, at the carrier. -/
noncomputable abbrev opTwoBaseHom {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    opTwoCarrier x ⟶ opTwoCarrier y := f.fst

/-- The base component of a morphism of `Op_2(Sets)` applied at an element. -/
noncomputable abbrev baseApply {x y : operationObj 2 Sets.{u}} (f : x ⟶ y)
    (a : opTwoCarrier x) : opTwoCarrier y :=
  setsApply (X := opTwoCarrier x) (Y := opTwoCarrier y) (opTwoBaseHom f) a

/-- The operation of `Op_2(Sets)` is natural, elementwise: a morphism of `Op_2(Sets)` is
multiplicative for the operations its objects carry (`Example 8.2`). -/
theorem opTwoMul_apply {x y : operationObj 2 Sets.{u}} (f : x ⟶ y)
    (a b : opTwoCarrier x) :
    baseApply f (opTwoMul x (prodPair a b)) =
      opTwoMul y (prodPair (baseApply f a) (baseApply f b)) := by
  have h := congrArg
    (fun t => setsApply (X := opTwoPair x) (Y := opTwoCarrier y) t (prodPair a b))
    (opTwoMul_natural f)
  simpa [setsApply, baseApply, setsApply_comp, prod_map_apply] using h

/-- The left-hand composite `(a * b) * c` of an object of `Op_2(Sets)`. -/
noncomputable def assocLeft (x : operationObj 2 Sets.{u}) : opTwoTriple x ⟶ opTwoCarrier x :=
  Limits.prod.map (opTwoMul x) (𝟙 (opTwoCarrier x)) ≫ opTwoMul x

/-- The right-hand composite `a * (b * c)` of an object of `Op_2(Sets)`. -/
noncomputable def assocRight (x : operationObj 2 Sets.{u}) : opTwoTriple x ⟶ opTwoCarrier x :=
  prodAssoc (opTwoCarrier x) (opTwoCarrier x) (opTwoCarrier x) ≫
    Limits.prod.map (𝟙 (opTwoCarrier x)) (opTwoMul x) ≫ opTwoMul x

theorem prod_triple_eta {X : Type u} (p : (Limits.prod (Limits.prod X X) X : Type u)) :
    p = prodPair
      (prodPair
        (Limits.prod.fst (X := X) (Y := X)
          (Limits.prod.fst (X := Limits.prod X X) (Y := X) p))
        (Limits.prod.snd (X := X) (Y := X)
          (Limits.prod.fst (X := Limits.prod X X) (Y := X) p)))
      (Limits.prod.snd (X := Limits.prod X X) (Y := X) p) := by
  conv_lhs =>
    rw [← prodPair_eta p]
    rw [← prodPair_eta (Limits.prod.fst (X := Limits.prod X X) (Y := X) p)]

theorem assocLeft_apply (x : operationObj 2 Sets.{u}) (a b c : opTwoCarrier x) :
    setsApply (assocLeft x) (prodPair (prodPair a b) c) =
      opTwoMul x (prodPair (opTwoMul x (prodPair a b)) c) := by
  simp only [assocLeft, setsApply, ConcreteCategory.comp_apply, ConcreteCategory.id_apply,
    prod_map_apply]

theorem assocRight_apply (x : operationObj 2 Sets.{u}) (a b c : opTwoCarrier x) :
    setsApply (assocRight x) (prodPair (prodPair a b) c) =
      opTwoMul x (prodPair a (opTwoMul x (prodPair b c))) := by
  simp only [assocRight, setsApply, ConcreteCategory.comp_apply, ConcreteCategory.id_apply,
    prod_map_apply, prodAssoc_apply]

theorem assocLeft_natural {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    assocLeft x ≫ f.fst =
      Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
        (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst ≫
        assocLeft y := by
  refine ConcreteCategory.hom_ext _ _ ?_
  intro p
  change setsApply (assocLeft x ≫ f.fst) p =
    setsApply (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
      (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst ≫
      assocLeft y) p
  rw [setsApply_comp, setsApply_comp, prod_triple_eta p]
  simp only [prod_map_apply, assocLeft_apply, opTwoMul_apply]

theorem assocRight_natural {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    assocRight x ≫ f.fst =
      Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
        (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst ≫
        assocRight y := by
  refine ConcreteCategory.hom_ext _ _ ?_
  intro p
  change setsApply (assocRight x ≫ f.fst) p =
    setsApply (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
      (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst ≫
      assocRight y) p
  rw [setsApply_comp, setsApply_comp, prod_triple_eta p]
  simp only [prod_map_apply, assocRight_apply, opTwoMul_apply]


/-- The identity product map. -/
theorem prod_map_id {X Y : Type u} :
    Limits.prod.map (𝟙 X) (𝟙 Y) = 𝟙 (Limits.prod X Y : Type u) := by
  refine Limits.prod.hom_ext ?_ ?_
  · simp
  · simp

/-- The zero-component of the comparison that a morphism of `Op_2(Sets)` induces between the
ternary products: `(f × f) × f`. -/
noncomputable def assocComponent {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    opTwoTriple x ⟶ opTwoTriple y :=
  Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
    (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst

set_option backward.isDefEq.respectTransparency false in
/-- The binary component of the identity morphism is the identity. -/
theorem baseComponent_id (x : operationObj 2 Sets.{u}) :
    opTwoBaseHom (𝟙 x) = 𝟙 (opTwoCarrier x) :=
  CategoryTheory.Limits.CategoricalPullback.id_fst x

set_option backward.isDefEq.respectTransparency false in
/-- The binary component of a composite is the composite of the components. -/
theorem baseComponent_comp {x y z : operationObj 2 Sets.{u}} (f : x ⟶ y) (g : y ⟶ z) :
    opTwoBaseHom (f ≫ g) = opTwoBaseHom f ≫ opTwoBaseHom g :=
  CategoryTheory.Limits.CategoricalPullback.comp_fst f g

set_option backward.isDefEq.respectTransparency false in
/-- The base component applied at an element, for the identity. -/
theorem baseApply_id (x : operationObj 2 Sets.{u}) (a : opTwoCarrier x) :
    baseApply (𝟙 x) a = a := by
  rw [baseApply, baseComponent_id]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- The base component applied at an element, for a composite. -/
theorem baseApply_comp {x y z : operationObj 2 Sets.{u}} (f : x ⟶ y) (g : y ⟶ z)
    (a : opTwoCarrier x) : baseApply (f ≫ g) a = baseApply g (baseApply f a) := by
  rw [baseApply, baseApply, baseApply, baseComponent_comp, setsApply_comp]


set_option backward.isDefEq.respectTransparency false in
/-- The comparison of the identity morphism is the identity. The `respectTransparency` setting is
the one Mathlib itself uses for `Type`-level products (`Limits/Types/Products.lean`): a term of
`↥(operationObj 2 Sets)` is a term of the pullback only at default transparency. -/
theorem assocComponent_id (x : operationObj 2 Sets.{u}) :
    assocComponent (𝟙 x) = 𝟙 (opTwoTriple x) := by
  rw [assocComponent, CategoryTheory.Limits.CategoricalPullback.id_fst,
    prod_map_id, prod_map_id]

set_option backward.isDefEq.respectTransparency false in
/-- The comparison of a composite is the composite of the comparisons. -/
theorem assocComponent_comp {x y z : operationObj 2 Sets.{u}} (f : x ⟶ y) (g : y ⟶ z) :
    assocComponent (f ≫ g) = assocComponent f ≫ assocComponent g := by
  rw [assocComponent, assocComponent, assocComponent,
    CategoryTheory.Limits.CategoricalPullback.comp_fst]
  rw [← prod_map_comp_map, ← prod_map_comp_map]

/-- The associativity boundary of an object of `Op_2(Sets)` as a parallel pair of diagrams: the two
composite sides of `Example 11.1` in the `0`-truncated presentation of `Remark 9.3`. -/
noncomputable def associativityBuildFunctor :
    ↥(operationObj 2 Sets.{u}) ⥤ (WalkingParallelPair ⥤ Type u) where
  obj x := Limits.parallelPair (assocLeft x) (assocRight x)
  map {x y} f := parallelNatTrans (assocComponent f) f.fst
    (assocLeft_natural f).symm (assocRight_natural f).symm
  map_id x := by
    refine NatTrans.ext ?_
    funext X
    cases X with
    | zero => simp only [parallelNatTrans, assocComponent_id, NatTrans.id_app,
        Limits.parallelPair_obj_zero]
    | one => simp only [parallelNatTrans, baseComponent_id, NatTrans.id_app,
        Limits.parallelPair_obj_one]
  map_comp f g := by
    refine NatTrans.ext ?_
    funext X
    cases X with
    | zero => simp only [parallelNatTrans, assocComponent_comp, NatTrans.comp_app]
    | one => simp only [parallelNatTrans, baseComponent_comp, NatTrans.comp_app]

/-- **The boundary-extension datum of the associativity cell** (`Example 11.1`): the base is
`Op_2(Sets)`, the boundary is the pair of composite sides, and the cell is the interval whose
arrow is the filler. -/
noncomputable def associativityDatum : BoundaryExtensionDatum Sets.{u} where
  boundary := parallelBoundary
  shape := intervalCell
  inclusion := collapse
  base := operationObj 2 Sets.{u}
  build := associativityBuildFunctor.toCatHom

/-- **The arity-3 stage of the Stasheff presentation over `Sets`**: associativity and its square
(`Example 11.1`), as the matching hook of `Def. 10.2` over the named cofibrant model. -/
noncomputable def associahedralAssociator : OperadicMatchingHook Sets.{u} where
  presentation := CofibrantOperadModel.stasheffAssociahedra
  arity := 3
  datum := associativityDatum


/-! ## The pentagon stage over the associativity stage

The arity-4 cell of the Stasheff presentation: the two outer paths of the five parenthesizations of
a four-fold product, over the associativity stage's own total (`Def. 10.2`: "the lower operations
determine a boundary"). The two sides are the `0`-truncated pentagon of `Remark 9.3`: the boundary
is the pair, the cell is the interval. -/

/-- The associator of the type-level product, elementwise (Mathlib's `Limits.prod.associator`). -/
theorem prodAssociator_apply (X Y Z : Type u) (x : X) (y : Y) (z : Z) :
    (Limits.prod.associator X Y Z).hom (prodPair (prodPair x y) z) =
      prodPair x (prodPair y z) := by
  rw [Limits.prod.associator, prod_lift_apply]
  congr 1
  · rw [ConcreteCategory.comp_apply, prodPair_fst, prodPair_fst]
  · rw [prod_lift_apply]
    congr 1
    · rw [ConcreteCategory.comp_apply, prodPair_fst, prodPair_snd]
    · rw [prodPair_snd]

/-- The four-fold product of a carrier, the source of the pentagon sides. -/
abbrev opTwoQuad (x : operationObj 2 Sets.{u}) : Type u :=
  (Limits.prod (opTwoTriple x) (opTwoCarrier x) : Type u)

/-- The left-hand outer path `((a * b) * c) * d` of the pentagon. -/
noncomputable def leftFour (x : operationObj 2 Sets.{u}) : opTwoQuad x ⟶ opTwoCarrier x :=
  Limits.prod.map (assocLeft x) (𝟙 (opTwoCarrier x)) ≫ opTwoMul x

/-- The right-hand outer path `a * (b * (c * d))` of the pentagon. -/
noncomputable def rightFour (x : operationObj 2 Sets.{u}) : opTwoQuad x ⟶ opTwoCarrier x :=
  (Limits.prod.associator (opTwoPair x) (opTwoCarrier x) (opTwoCarrier x)).hom ≫
    (Limits.prod.associator (opTwoCarrier x) (opTwoCarrier x) (opTwoPair x)).hom ≫
      Limits.prod.map (𝟙 (opTwoCarrier x))
        (Limits.prod.map (𝟙 (opTwoCarrier x)) (opTwoMul x)) ≫
        Limits.prod.map (𝟙 (opTwoCarrier x)) (opTwoMul x) ≫ opTwoMul x

/-- Every element of the four-fold product is the nested pairing of its four projections. -/
theorem prod_quad_eta {X : Type u}
    (p : (Limits.prod (Limits.prod (Limits.prod X X) X) X : Type u)) :
    p = prodPair
      (prodPair
        (prodPair
          (Limits.prod.fst (X := X) (Y := X)
            (Limits.prod.fst (X := Limits.prod X X) (Y := X)
              (Limits.prod.fst (X := Limits.prod (Limits.prod X X) X) (Y := X) p)))
          (Limits.prod.snd (X := X) (Y := X)
            (Limits.prod.fst (X := Limits.prod X X) (Y := X)
              (Limits.prod.fst (X := Limits.prod (Limits.prod X X) X) (Y := X) p))))
        (Limits.prod.snd (X := Limits.prod X X) (Y := X)
          (Limits.prod.fst (X := Limits.prod (Limits.prod X X) X) (Y := X) p)))
      (Limits.prod.snd (X := Limits.prod (Limits.prod X X) X) (Y := X) p) := by
  conv_lhs =>
    rw [← prodPair_eta p]
    rw [← prodPair_eta (Limits.prod.fst (X := Limits.prod (Limits.prod X X) X) (Y := X) p)]
    rw [← prodPair_eta (Limits.prod.fst (X := Limits.prod X X) (Y := X)
      (Limits.prod.fst (X := Limits.prod (Limits.prod X X) X) (Y := X) p))]

theorem leftFour_apply (x : operationObj 2 Sets.{u}) (a b c d : opTwoCarrier x) :
    setsApply (leftFour x) (prodPair (prodPair (prodPair a b) c) d) =
      opTwoMul x (prodPair (opTwoMul x (prodPair (opTwoMul x (prodPair a b)) c)) d) := by
  simp only [leftFour, setsApply, ConcreteCategory.comp_apply, ConcreteCategory.id_apply,
    prod_map_apply, assocLeft_apply]

theorem rightFour_apply (x : operationObj 2 Sets.{u}) (a b c d : opTwoCarrier x) :
    setsApply (rightFour x) (prodPair (prodPair (prodPair a b) c) d) =
      opTwoMul x (prodPair a (opTwoMul x (prodPair b (opTwoMul x (prodPair c d))))) := by
  simp only [rightFour, setsApply, ConcreteCategory.comp_apply, ConcreteCategory.id_apply,
    prod_map_apply, prodAssociator_apply]

theorem leftFour_natural {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    leftFour x ≫ f.fst =
      Limits.prod.map (W := opTwoTriple x) (Y := opTwoTriple y)
        (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
          (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst)
        f.fst ≫ leftFour y := by
  refine ConcreteCategory.hom_ext _ _ ?_
  intro p
  change setsApply (leftFour x ≫ f.fst) p =
    setsApply (Limits.prod.map (W := opTwoTriple x) (Y := opTwoTriple y)
      (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
        (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst)
      f.fst ≫ leftFour y) p
  rw [setsApply_comp, setsApply_comp, prod_quad_eta p]
  simp only [prod_map_apply, leftFour_apply, opTwoMul_apply]

theorem rightFour_natural {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    rightFour x ≫ f.fst =
      Limits.prod.map (W := opTwoTriple x) (Y := opTwoTriple y)
        (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
          (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst)
        f.fst ≫ rightFour y := by
  refine ConcreteCategory.hom_ext _ _ ?_
  intro p
  change setsApply (rightFour x ≫ f.fst) p =
    setsApply (Limits.prod.map (W := opTwoTriple x) (Y := opTwoTriple y)
      (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
        (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst)
      f.fst ≫ rightFour y) p
  rw [setsApply_comp, setsApply_comp, prod_quad_eta p]
  simp only [prod_map_apply, rightFour_apply, opTwoMul_apply]

/-- The comparison that a morphism of `Op_2(Sets)` induces at the four-fold product. -/
noncomputable def quadComponent {x y : operationObj 2 Sets.{u}} (f : x ⟶ y) :
    opTwoQuad x ⟶ opTwoQuad y :=
  Limits.prod.map (W := opTwoTriple x) (Y := opTwoTriple y)
    (Limits.prod.map (W := opTwoPair x) (Y := opTwoPair y)
      (Limits.prod.map (W := opTwoCarrier x) (Y := opTwoCarrier y) f.fst f.fst) f.fst) f.fst

set_option backward.isDefEq.respectTransparency false in
/-- The comparison of the identity morphism at the four-fold product. -/
theorem quadComponent_id (x : operationObj 2 Sets.{u}) :
    quadComponent (𝟙 x) = 𝟙 (opTwoQuad x) := by
  rw [quadComponent, CategoryTheory.Limits.CategoricalPullback.id_fst,
    prod_map_id, prod_map_id, prod_map_id]

set_option backward.isDefEq.respectTransparency false in
/-- The comparison of a composite at the four-fold product. -/
theorem quadComponent_comp {x y z : operationObj 2 Sets.{u}} (f : x ⟶ y) (g : y ⟶ z) :
    quadComponent (f ≫ g) = quadComponent f ≫ quadComponent g := by
  rw [quadComponent, quadComponent, quadComponent,
    CategoryTheory.Limits.CategoricalPullback.comp_fst,
    ← prod_map_comp_map, ← prod_map_comp_map, ← prod_map_comp_map]

/-- The pentagon boundary of an object of `Op_2(Sets)` as a parallel pair of diagrams. -/
noncomputable def pentagonBuildFunctor :
    ↥(operationObj 2 Sets.{u}) ⥤ (WalkingParallelPair ⥤ Type u) where
  obj x := Limits.parallelPair (leftFour x) (rightFour x)
  map {x y} f := parallelNatTrans (quadComponent f) f.fst
    (leftFour_natural f).symm (rightFour_natural f).symm
  map_id x := by
    refine NatTrans.ext ?_
    funext X
    cases X with
    | zero => simp only [parallelNatTrans, quadComponent_id, NatTrans.id_app,
        Limits.parallelPair_obj_zero]
    | one => simp only [parallelNatTrans, baseComponent_id, NatTrans.id_app,
        Limits.parallelPair_obj_one]
  map_comp f g := by
    refine NatTrans.ext ?_
    funext X
    cases X with
    | zero => simp only [parallelNatTrans, quadComponent_comp, NatTrans.comp_app]
    | one => simp only [parallelNatTrans, baseComponent_comp, NatTrans.comp_app]

/-- **The boundary-extension datum of the pentagon cell**: the base is the associativity stage's
own total, so the pentagon's boundary is built from the lower (ternary) operations, and the cell is
the interval whose arrow is the filler. -/
noncomputable def pentagonDatum : BoundaryExtensionDatum Sets.{u} where
  boundary := parallelBoundary
  shape := intervalCell
  inclusion := collapse
  base := associahedralAssociator.matchingObj
  build := ((associativityDatum.baseProjection).toFunctor ⋙ pentagonBuildFunctor).toCatHom

/-- **The arity-4 stage of the Stasheff presentation over `Sets`**: the pentagon, as the matching
hook of `Def. 10.2` over the associativity stage's total. -/
noncomputable def associahedralPentagon : OperadicMatchingHook Sets.{u} where
  presentation := CofibrantOperadModel.stasheffAssociahedra
  arity := 4
  datum := pentagonDatum

end LeanCategories
