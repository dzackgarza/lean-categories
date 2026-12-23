/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NumberSystems
public import Mathlib.Order.Category.BoolAlg
public import Mathlib.Order.Category.LinOrd
public import Mathlib.Order.Category.PartOrd
public import Mathlib.Order.SymmDiff
public import Mathlib.Data.Set.Basic
public import Mathlib.Data.Set.Image
public import Mathlib.Order.BooleanAlgebra.Set
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Foundation.Catalogue

@[expose] public section

/-!
# Power sets, truth values and orders (SPEC.md, "Finite sets", "Set comprehensions")

* `Ω = Prop`, the truth values of `Sets` (its subobject classifier), with `⊤ : 1 → Ω`.
* Equality `= : X × X → Ω`, the characteristic map of the diagonal `X ↪ X × X`.
* `𝒫(X) = Set X`, the power object of `X` (Mac Lane–Moerdijk, *Sheaves in Geometry and Logic*,
  IV.1): membership `X × 𝒫 X → Ω`, the transpose of a predicate `X → Ω` (the subset it
  classifies), the extent of a subset (the set of its members), `∅`, singletons, the terminal maps
  `X → 1`, global images `(X → Y) ↦ f(X) ∈ 𝒫 Y`, and the full direct-image action
  `f : X → Y ↦ (A ↦ f '' A) : 𝒫 X → 𝒫 Y`. The latter composes with any generalized
  subset `S → 𝒫 X`, retaining the stage `S`. It is refined by the Boolean algebra `𝒫(X)` in
  `BooleanAlgebras` (Mathlib `BoolAlg`), whose operations are `∪ ∩ \ △` and whose order `⊆` lands
  in `Ω`.
* `PartialOrders` (Mathlib `PartOrd`) has partial orders and monotone maps, with a faithful
  underlying-set functor. `LinearOrders` (Mathlib `LinOrd`) maps to it by forgetting totality;
  the resulting route to `Sets` is compared with the existing direct route.
  Linear orders refine `ℕ, ℤ, ℚ, ℝ`, with the relations `≤` and `<` into `Ω`.

The families take their sets as types, ascribed to `Sets` at their boundary, so that the instances
of `Set X` and of the orders are found.

The direct-image interface reuses `Set.image` and `Set.image_comp` from Mathlib
`Data/Set/Image.lean` at `db584cd6d46c92f209a44c0f1c829460d327499d`
(Apache-2.0, Lean 4.33.0). A 2026-10-24 public formalization-corpus search for
`Set.image` preceded inspection of that pinned definition and its existing
functor use in `Data/Set/Functor.lean`.
-/

open CategoryTheory

namespace CasCatalogue

namespace CategoryId
def booleanAlgebras : CategoryId := ⟨"cat.boolean_algebras"⟩
def linearOrders : CategoryId := ⟨"cat.linear_orders"⟩
def partialOrders : CategoryId := ⟨"cat.partial_orders"⟩
end CategoryId

namespace FunctorId
def booleanAlgebrasForget : FunctorId := ⟨"fun.boolean_algebras.forget"⟩
def linearOrdersForget : FunctorId := ⟨"fun.linear_orders.forget"⟩
def partialOrdersForget : FunctorId := ⟨"fun.partial_orders.forget"⟩
def linearOrdersToPartialOrders : FunctorId := ⟨"fun.linear_orders.to_partial_orders"⟩
def setsPowerSet : FunctorId := ⟨"fun.sets.power_set"⟩
end FunctorId

namespace NaturalTransformationId
def linearOrdersCarrierComparison : NaturalTransformationId :=
  ⟨"cmp.linear_orders.carrier"⟩
end NaturalTransformationId

namespace Foundation.PowerSets

open CasCatalogue.Foundation.Objects CasCatalogue.Algebra.NamedRings
open CasCatalogue.Algebra.NumberSystems

universe u

/-- The category of sets. -/
abbrev SetsCat := LeanCategories.Foundation.Mathlib.Sets

def BooleanAlgebrasExpr : CategoryExpr := .atom CategoryId.booleanAlgebras
def LinearOrdersExpr : CategoryExpr := .atom CategoryId.linearOrders
def PartialOrdersExpr : CategoryExpr := .atom CategoryId.partialOrders

/-- Boolean algebras. -/
def BooleanAlgebras : LeanCategories.ObjCat.{u + 1, u} := Cat.of BoolAlg.{u}

/-- Linear orders. -/
def LinearOrders : LeanCategories.ObjCat.{u + 1, u} := Cat.of LinOrd.{u}

/-- Partial orders and monotone maps, not the thin incidence category of one order. -/
def PartialOrders : LeanCategories.ObjCat.{u + 1, u} := Cat.of PartOrd.{u}

noncomputable def booleanAlgebrasRealization :
    CategoryRealization BooleanAlgebrasExpr BooleanAlgebras.{u} := {}
noncomputable def linearOrdersRealization :
    CategoryRealization LinearOrdersExpr LinearOrders.{u} := {}
noncomputable def partialOrdersRealization :
    CategoryRealization PartialOrdersExpr PartialOrders.{u} := {}

/-- The underlying set of a Boolean algebra. -/
def booleanAlgebrasForget : BooleanAlgebras.{u} ⟶ SetsCat.{u} := (forget BoolAlg.{u}).toCatHom
/-- The underlying set of a linear order. -/
def linearOrdersForget : LinearOrders.{u} ⟶ SetsCat.{u} := (forget LinOrd.{u}).toCatHom

/-- The faithful underlying-set functor of partial orders. -/
def partialOrdersForget : PartialOrders.{u} ⟶ SetsCat.{u} :=
  (forget PartOrd.{u}).toCatHom

instance partialOrdersForget_faithful : partialOrdersForget.{u}.toFunctor.Faithful :=
  ⟨by
    intro X Y f g h
    apply PartOrd.ext
    intro x
    exact CategoryTheory.congr_fun h x⟩

/-- Forget totality through Mathlib's lattice and partial-order functors. -/
def linearOrdersToPartialOrders : LinOrd.{u} ⥤ PartOrd.{u} :=
  forget₂ LinOrd Lat ⋙ forget₂ Lat PartOrd

def linearOrdersToPartialOrdersHom : LinearOrders.{u} ⟶ PartialOrders.{u} :=
  linearOrdersToPartialOrders.toCatHom

/-- The direct and the partial-order routes retain the same underlying set and function. -/
def linearOrdersCarrierComparison :
    linearOrdersToPartialOrders.{u} ⋙ forget PartOrd.{u} ≅ forget LinOrd.{u} :=
  NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)

def BooleanAlgebrasForgetExpr : FunctorExpr BooleanAlgebrasExpr Foundation.Sets :=
  .atomic FunctorId.booleanAlgebrasForget
def LinearOrdersForgetExpr : FunctorExpr LinearOrdersExpr Foundation.Sets :=
  .atomic FunctorId.linearOrdersForget
def PartialOrdersForgetExpr : FunctorExpr PartialOrdersExpr Foundation.Sets :=
  .atomic FunctorId.partialOrdersForget
def LinearOrdersToPartialOrdersExpr : FunctorExpr LinearOrdersExpr PartialOrdersExpr :=
  .atomic FunctorId.linearOrdersToPartialOrders

noncomputable def booleanAlgebrasForgetRealization :
    FunctorRealization BooleanAlgebrasForgetExpr BooleanAlgebras.{u} SetsCat.{u}
      booleanAlgebrasForget.toFunctor :=
  { sourceRealization := booleanAlgebrasRealization
    targetRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization }
noncomputable def linearOrdersForgetRealization :
    FunctorRealization LinearOrdersForgetExpr LinearOrders.{u} SetsCat.{u}
      linearOrdersForget.toFunctor :=
  { sourceRealization := linearOrdersRealization
    targetRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization }
noncomputable def partialOrdersForgetRealization :
    FunctorRealization PartialOrdersForgetExpr PartialOrders.{u} SetsCat.{u}
      partialOrdersForget.toFunctor :=
  { sourceRealization := partialOrdersRealization
    targetRealization := CasCatalogue.Foundation.CatalogueRegistration.setsRealization }
noncomputable def linearOrdersToPartialOrdersRealization :
    FunctorRealization LinearOrdersToPartialOrdersExpr LinearOrders.{u} PartialOrders.{u}
      linearOrdersToPartialOrdersHom.toFunctor :=
  { sourceRealization := linearOrdersRealization
    targetRealization := partialOrdersRealization }

/-- `Ω`, the truth values. -/
abbrev omega : SetsCat.{0} := Prop

/-- `⊤ : 1 → Ω`. -/
def truth : fin 1 ⟶ omega := TypeCat.ofHom fun _ => True

/-- The unique point of the selected terminal source of global elements. -/
def point : fin 1 := 0

/-- `𝒫(X)`. -/
abbrev powerSet (X : Type) : SetsCat.{0} := Set X

/-- Membership `X × 𝒫 X → Ω`. -/
def member (X : Type) : (X × powerSet X : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 ∈ p.2

/-- Equality `X × X → Ω`, the characteristic map of the diagonal. -/
def equality (X : Type) : (X × X : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 = p.2

/-- The subset a predicate `X → Ω` classifies, as an element of `𝒫 X`. -/
def transpose (X : Type) (P : (X : SetsCat.{0}) ⟶ omega) : fin 1 ⟶ powerSet X :=
  TypeCat.ofHom fun _ => {x | ConcreteCategory.hom (C := Type) P x}

/-- The members of a subset `A ∈ 𝒫 X`, as a set. -/
abbrev extent (X : Type) (A : fin 1 ⟶ powerSet X) : SetsCat.{0} :=
  {x : X // x ∈ ConcreteCategory.hom (C := Type) A 0}

/-- The selected inclusion of the actual extent into its ambient set. -/
def extentInclusion (X : Type) (A : fin 1 ⟶ powerSet X) : extent X A ⟶ (X : SetsCat.{0}) :=
  TypeCat.ofHom Subtype.val

theorem extentInclusion_mono (X : Type) (A : fin 1 ⟶ powerSet X) :
    Mono (extentInclusion X A) :=
  (CategoryTheory.mono_iff_injective _).2 Subtype.val_injective

/-- `∅ ∈ 𝒫 X`. -/
def empty (X : Type) : fin 1 ⟶ powerSet X := TypeCat.ofHom fun _ => ∅

/-- `x ↦ {x}`, `X → 𝒫 X`. -/
def singleton (X : Type) : (X : SetsCat.{0}) ⟶ powerSet X := TypeCat.ofHom fun x => {x}

/-- The terminal map `X → 1`. -/
def terminal (X : Type) : (X : SetsCat.{0}) ⟶ fin 1 := TypeCat.ofHom fun _ => 0

/-- The image `f(X) ∈ 𝒫 Y` of `f : X → Y`. -/
def image (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) : fin 1 ⟶ powerSet Y :=
  TypeCat.ofHom fun _ => Set.range (ConcreteCategory.hom (C := Type) f)

/-- Direct image of every subset under the whole supplied function. This is
Mathlib's `Set.image`, whose defining condition is
`y ∈ f '' A ↔ ∃ x, x ∈ A ∧ f x = y`; it requires no finiteness or injectivity. -/
def directImage (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    powerSet X ⟶ powerSet Y :=
  TypeCat.ofHom fun A => (ConcreteCategory.hom (C := Type) f) '' A

/-- The actual factor through the selected image extent. -/
def imageFactor (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    (X : SetsCat.{0}) ⟶ extent Y (image X Y f) :=
  TypeCat.ofHom (Set.rangeFactorization (ConcreteCategory.hom (C := Type) f))

theorem imageFactor_comp (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    imageFactor X Y f ≫ extentInclusion Y (image X Y f) = f := by
  apply ConcreteCategory.hom_ext
  intro x
  rfl

theorem image_eq_directImage_univ (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    image X Y f point = directImage X Y f Set.univ :=
  (Set.image_univ (f := ConcreteCategory.hom (C := Type) f)).symm

/-- The contravariant preimage of subsets under a map. -/
def inverseImage (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    powerSet Y ⟶ powerSet X :=
  TypeCat.ofHom fun B => (ConcreteCategory.hom (C := Type) f) ⁻¹' B

theorem directImage_le_iff (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0}))
    (A : powerSet X) (B : powerSet Y) :
    directImage X Y f A ⊆ B ↔ A ⊆ inverseImage X Y f B :=
  Set.image_subset_iff

/-- Classification of a predicate at an arbitrary stage. -/
def transposeAtMap (S X : Type) (p : (S × X : SetsCat.{0}) ⟶ omega) :
    (S : SetsCat.{0}) ⟶ powerSet X :=
  TypeCat.ofHom fun s => {x | p (s, x)}

/-- Evaluation of a family of subsets at the stage and element. -/
def untransposeAtMap (S X : Type) (q : (S : SetsCat.{0}) ⟶ powerSet X) :
    (S × X : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun sx => sx.2 ∈ q sx.1

def transposeAt (S X : Type) :
    ((S × X : SetsCat.{0}) ⟶ omega) ≃ ((S : SetsCat.{0}) ⟶ powerSet X) where
  toFun := transposeAtMap S X
  invFun := untransposeAtMap S X
  left_inv p := by
    apply ConcreteCategory.hom_ext
    rintro ⟨s, x⟩
    rfl
  right_inv q := by
    apply ConcreteCategory.hom_ext
    intro s
    rfl

theorem untranspose_transposeAt (S X : Type) (p : (S × X : SetsCat.{0}) ⟶ omega) :
    untransposeAtMap S X (transposeAtMap S X p) = p := (transposeAt S X).left_inv p

theorem transpose_untransposeAt (S X : Type) (q : (S : SetsCat.{0}) ⟶ powerSet X) :
    transposeAtMap S X (untransposeAtMap S X q) = q := (transposeAt S X).right_inv q

theorem transposeAt_terminal (X : Type) (p : (X : SetsCat.{0}) ⟶ omega) :
    transposeAtMap (fin 1) X (TypeCat.ofHom fun sx => p sx.2) = transpose X p := rfl

theorem transposeAt_stage (S' S X : Type) (g : (S' : SetsCat.{0}) ⟶ (S : SetsCat.{0}))
    (p : (S × X : SetsCat.{0}) ⟶ omega) :
    transposeAtMap S' X (TypeCat.ofHom fun sx => p (g sx.1, sx.2)) =
      g ≫ transposeAtMap S X p := rfl

theorem transposeAt_preimage (S X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0}))
    (q : (S × Y : SetsCat.{0}) ⟶ omega) :
    transposeAtMap S X (TypeCat.ofHom fun sx => q (sx.1, f sx.2)) =
      transposeAtMap S Y q ≫ inverseImage X Y f := rfl

theorem member_preimage (X Y : Type) (f : (X : SetsCat.{0}) ⟶ (Y : SetsCat.{0})) :
    (TypeCat.ofHom (fun xb : X × powerSet Y => (xb.1, inverseImage X Y f xb.2))) ≫ member X =
      (TypeCat.ofHom (fun xb : X × powerSet Y => (f xb.1, xb.2))) ≫ member Y := rfl

/-- The image family retains its entire original stage and defining relation. -/
theorem directImage_at_stage (S X Y : Type) (A : (S : Type) ⟶ powerSet X)
    (f : (X : Type) ⟶ (Y : Type)) (s : S) (y : Y) :
    y ∈ (A ≫ directImage X Y f) s ↔ ∃ x, x ∈ A s ∧ f x = y := Iff.rfl

/-- Composition of direct images is the direct image of the whole composite. -/
theorem directImage_comp (X Y Z : Type)
    (f : (X : Type) ⟶ (Y : Type)) (g : (Y : Type) ⟶ (Z : Type)) :
    directImage X Z (f ≫ g) = directImage X Y f ≫ directImage Y Z g := by
  apply ConcreteCategory.hom_ext
  intro A
  exact Set.image_comp (ConcreteCategory.hom (C := Type) g)
    (ConcreteCategory.hom (C := Type) f) A

/-- The covariant power-set endofunctor `𝒫 : Sets ⥤ Sets`: `𝒫(X) = Set X` on objects and
`A ↦ f '' A` on maps. Its action is the already registered `directImage`, and its laws are its
two component laws — Mathlib's `Set.image_id` and `directImage_comp`. It is the target of the
natural inclusion `𝒫_fin ⟶ 𝒫` of `CasCatalogue.Foundation.FiniteSubsets`.

Registered as a construction functor and not a `structural` one: a subset of `X` is not an
element of `X`, so nothing is inherited along it (CC-UNIFORM), and it is not a resolution edge
(lean-categories#95). -/
noncomputable def powerSetFunctor : SetsCat.{0} ⥤ SetsCat.{0} where
  obj X := powerSet X
  map f := directImage _ _ f
  map_id X := by
    apply ConcreteCategory.hom_ext
    intro A
    exact Set.image_id A
  map_comp f g := directImage_comp _ _ _ f g

/-- `𝒫(X)` as a Boolean algebra. -/
abbrev boolPowerSet (X : Type) : BooleanAlgebras.{0} := BoolAlg.of (Set X)

/-- The underlying set of the Boolean algebra `𝒫(X)` is `𝒫(X)`. -/
def boolPowerSetIdentification (X : Type) : (powerSet X : SetsCat.{0}) ≅ powerSet X := Iso.refl _

/-- A Boolean algebra as a `BoolAlg`, and its underlying type. -/
abbrev asBool (B : BooleanAlgebras.{0}) : BoolAlg.{0} := B
abbrev boolCarrier (B : BooleanAlgebras.{0}) : Type := asBool B

/-- `∪`, the join. -/
def union (B : BooleanAlgebras.{0}) :
    (boolCarrier B × boolCarrier B : SetsCat.{0}) ⟶ (boolCarrier B : SetsCat.{0}) :=
  TypeCat.ofHom fun p => p.1 ⊔ p.2
/-- `∩`, the meet. -/
def inter (B : BooleanAlgebras.{0}) :
    (boolCarrier B × boolCarrier B : SetsCat.{0}) ⟶ (boolCarrier B : SetsCat.{0}) :=
  TypeCat.ofHom fun p => p.1 ⊓ p.2
/-- `\`, the difference. -/
def diff (B : BooleanAlgebras.{0}) :
    (boolCarrier B × boolCarrier B : SetsCat.{0}) ⟶ (boolCarrier B : SetsCat.{0}) :=
  TypeCat.ofHom fun p => p.1 \ p.2
/-- `△`, the symmetric difference. -/
def symmDiff (B : BooleanAlgebras.{0}) :
    (boolCarrier B × boolCarrier B : SetsCat.{0}) ⟶ (boolCarrier B : SetsCat.{0}) :=
  TypeCat.ofHom fun p => _root_.symmDiff p.1 p.2
/-- `⊆`, the order, into `Ω`. -/
def subset (B : BooleanAlgebras.{0}) : (boolCarrier B × boolCarrier B : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 ≤ p.2

/-- A linear order as a `LinOrd`, and its underlying type. -/
abbrev asOrder (L : LinearOrders.{0}) : LinOrd.{0} := L
abbrev orderCarrier (L : LinearOrders.{0}) : Type := asOrder L
abbrev asPartialOrder (P : PartialOrders.{0}) : PartOrd.{0} := P
abbrev partialOrderCarrier (P : PartialOrders.{0}) : Type := asPartialOrder P

/-- The order relation of a partial order, into `Ω`. -/
def partialLe (P : PartialOrders.{0}) :
    (partialOrderCarrier P × partialOrderCarrier P : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 ≤ p.2

/-- `≤`, into `Ω`. -/
def le (L : LinearOrders.{0}) : (orderCarrier L × orderCarrier L : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 ≤ p.2
/-- The linear-order relation is the partial-order relation after forgetting totality. -/
theorem le_restriction (L : LinearOrders.{0}) :
    le L = partialLe (linearOrdersToPartialOrders.obj L) := rfl
/-- `<`, into `Ω`. -/
def lt (L : LinearOrders.{0}) : (orderCarrier L × orderCarrier L : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun p => p.1 < p.2

/-- `ℕ, ℤ, ℚ, ℝ` as linear orders, and their underlying sets. -/
abbrev orderNaturals : LinearOrders.{0} := LinOrd.of ℕ
abbrev orderIntegers : LinearOrders.{0} := LinOrd.of ℤ
abbrev orderRationals : LinearOrders.{0} := LinOrd.of ℚ
noncomputable abbrev orderReals : LinearOrders.{0} := LinOrd.of ℝ
def orderNaturalsIdentification : (naturals : SetsCat.{0}) ≅ naturals := Iso.refl _
def orderIntegersIdentification : (integers : SetsCat.{0}) ≅ integers := Iso.refl _
def orderRationalsIdentification : (rationals : SetsCat.{0}) ≅ rationals := Iso.refl _
def orderRealsIdentification : (reals : SetsCat.{0}) ≅ reals := Iso.refl _

end Foundation.PowerSets

open Foundation.PowerSets

normalized_registry .category
  { id := CategoryId.booleanAlgebras, name := "BooleanAlgebras"
    declaration := `CasCatalogue.Foundation.PowerSets.BooleanAlgebras
    expression := BooleanAlgebrasExpr
    realization := `CasCatalogue.Foundation.PowerSets.booleanAlgebrasRealization }

normalized_registry .category
  { id := CategoryId.linearOrders, name := "LinearOrders"
    declaration := `CasCatalogue.Foundation.PowerSets.LinearOrders
    expression := LinearOrdersExpr
    realization := `CasCatalogue.Foundation.PowerSets.linearOrdersRealization }

normalized_registry .category
  { id := CategoryId.partialOrders, name := "PartialOrders"
    declaration := `CasCatalogue.Foundation.PowerSets.PartialOrders
    expression := PartialOrdersExpr
    realization := `CasCatalogue.Foundation.PowerSets.partialOrdersRealization }

normalized_registry .functor
  { id := FunctorId.booleanAlgebrasForget, source := BooleanAlgebrasExpr, target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PowerSets.booleanAlgebrasForget
    realization := `CasCatalogue.Foundation.PowerSets.booleanAlgebrasForgetRealization
    expression := BooleanAlgebrasForgetExpr, structural := true }

normalized_registry .functor
  { id := FunctorId.linearOrdersForget, source := LinearOrdersExpr, target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PowerSets.linearOrdersForget
    realization := `CasCatalogue.Foundation.PowerSets.linearOrdersForgetRealization
    expression := LinearOrdersForgetExpr, structural := true }

normalized_registry .functor
  { id := FunctorId.partialOrdersForget, source := PartialOrdersExpr, target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PowerSets.partialOrdersForget
    realization := `CasCatalogue.Foundation.PowerSets.partialOrdersForgetRealization
    expression := PartialOrdersForgetExpr, structural := true }

normalized_registry .functor
  { id := FunctorId.linearOrdersToPartialOrders, source := LinearOrdersExpr
    target := PartialOrdersExpr
    declaration := `CasCatalogue.Foundation.PowerSets.linearOrdersToPartialOrdersHom
    realization := `CasCatalogue.Foundation.PowerSets.linearOrdersToPartialOrdersRealization
    expression := LinearOrdersToPartialOrdersExpr, structural := true }

def setsPowerSetExpr : FunctorExpr Foundation.Sets Foundation.Sets :=
  .atomic FunctorId.setsPowerSet

noncomputable def setsPowerSetRealization :
    FunctorRealization setsPowerSetExpr
      CasCatalogue.Foundation.PowerSets.SetsCat.{0}
      CasCatalogue.Foundation.PowerSets.SetsCat.{0}
      CasCatalogue.Foundation.PowerSets.powerSetFunctor :=
  { sourceRealization := Foundation.CatalogueRegistration.setsRealization
    targetRealization := Foundation.CatalogueRegistration.setsRealization }

normalized_registry .functor
  { id := FunctorId.setsPowerSet, source := Foundation.Sets, target := Foundation.Sets
    declaration := `CasCatalogue.Foundation.PowerSets.powerSetFunctor
    realization := `CasCatalogue.setsPowerSetRealization
    expression := setsPowerSetExpr }

normalized_registry .cell
  { id := NaturalTransformationId.linearOrdersCarrierComparison
    source := LinearOrdersExpr, target := Foundation.Sets
    left := #[.functor FunctorId.linearOrdersToPartialOrders,
      .functor FunctorId.partialOrdersForget]
    right := #[.functor FunctorId.linearOrdersForget]
    declaration := `CasCatalogue.Foundation.PowerSets.linearOrdersCarrierComparison
    invertible := true }

normalized_registry .object
  { id := ⟨"obj.sets.truth_values"⟩, category := CategoryId.sets, name := "Ω"
    declaration := `CasCatalogue.Foundation.PowerSets.omega }

normalized_registry .object
  { id := ⟨"obj.sets.power_set"⟩, category := CategoryId.sets, name := "𝒫"
    declaration := `CasCatalogue.Foundation.PowerSets.powerSet }

normalized_registry .object
  { id := ⟨"obj.boolean_algebras.power_set"⟩, category := CategoryId.booleanAlgebras, name := "𝒫"
    declaration := `CasCatalogue.Foundation.PowerSets.boolPowerSet
    refines := some
      { base := ⟨"obj.sets.power_set"⟩, route := #[.functor FunctorId.booleanAlgebrasForget]
        identification := `CasCatalogue.Foundation.PowerSets.boolPowerSetIdentification } }

normalized_registry .morphism
  { id := ⟨"mor.sets.member"⟩, category := CategoryId.sets, name := "member"
    declaration := `CasCatalogue.Foundation.PowerSets.member }

normalized_registry .morphism
  { id := ⟨"mor.sets.extent"⟩, category := CategoryId.sets, name := "extent"
    declaration := `CasCatalogue.Foundation.PowerSets.extentInclusion }

normalized_registry .morphism
  { id := ⟨"mor.sets.image"⟩, category := CategoryId.sets, name := "image"
    declaration := `CasCatalogue.Foundation.PowerSets.image }

normalized_registry .morphism
  { id := ⟨"mor.sets.inverse_image"⟩, category := CategoryId.sets, name := "inverse_image"
    declaration := `CasCatalogue.Foundation.PowerSets.inverseImage }

normalized_registry .morphism
  { id := ⟨"mor.sets.transpose_at"⟩, category := CategoryId.sets, name := "transpose_at"
    declaration := `CasCatalogue.Foundation.PowerSets.transposeAtMap }

normalized_registry .powerObject
  { id := ⟨"pow.sets"⟩, object := ⟨"obj.sets.power_set"⟩, omega := ⟨"obj.sets.truth_values"⟩
    truth := `CasCatalogue.Foundation.PowerSets.truth
    point := `CasCatalogue.Foundation.PowerSets.point
    member := ⟨"mor.sets.member"⟩
    transpose := `CasCatalogue.Foundation.PowerSets.transpose
    extent := ⟨"mor.sets.extent"⟩
    empty := `CasCatalogue.Foundation.PowerSets.empty
    singleton := `CasCatalogue.Foundation.PowerSets.singleton
    terminal := `CasCatalogue.Foundation.PowerSets.terminal
    image := ⟨"mor.sets.image"⟩
    inverseImage := ⟨"mor.sets.inverse_image"⟩
    transposeAt := ⟨"mor.sets.transpose_at"⟩
    directImage := `CasCatalogue.Foundation.PowerSets.directImage
    imagePreimageAdjunction := `CasCatalogue.Foundation.PowerSets.directImage_le_iff
    union := "∪" }

normalized_registry .morphism
  { id := ⟨"mor.sets.direct_image"⟩, category := CategoryId.sets, name := "direct_image"
    declaration := `CasCatalogue.Foundation.PowerSets.directImage }

normalized_registry .operation
  { id := ⟨"op.boolean_algebras.union"⟩, category := CategoryId.booleanAlgebras, name := "∪"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.union }
normalized_registry .operation
  { id := ⟨"op.boolean_algebras.inter"⟩, category := CategoryId.booleanAlgebras, name := "∩"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.inter }
normalized_registry .operation
  { id := ⟨"op.boolean_algebras.diff"⟩, category := CategoryId.booleanAlgebras, name := "\\"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.diff }
normalized_registry .operation
  { id := ⟨"op.boolean_algebras.symm_diff"⟩, category := CategoryId.booleanAlgebras, name := "△"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.symmDiff }
normalized_registry .operation
  { id := ⟨"op.boolean_algebras.subset"⟩, category := CategoryId.booleanAlgebras, name := "⊆"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.subset
    result := some ⟨"obj.sets.truth_values"⟩ }

normalized_registry .object
  { id := ⟨"obj.linear_orders.naturals"⟩, category := CategoryId.linearOrders, name := "ℕ"
    declaration := `CasCatalogue.Foundation.PowerSets.orderNaturals
    refines := some
      { base := ⟨"obj.sets.naturals"⟩, route := #[.functor FunctorId.linearOrdersForget]
        identification := `CasCatalogue.Foundation.PowerSets.orderNaturalsIdentification } }
normalized_registry .object
  { id := ⟨"obj.linear_orders.integers"⟩, category := CategoryId.linearOrders, name := "ℤ"
    declaration := `CasCatalogue.Foundation.PowerSets.orderIntegers
    refines := some
      { base := ⟨"obj.sets.integers"⟩, route := #[.functor FunctorId.linearOrdersForget]
        identification := `CasCatalogue.Foundation.PowerSets.orderIntegersIdentification } }
normalized_registry .object
  { id := ⟨"obj.linear_orders.rationals"⟩, category := CategoryId.linearOrders, name := "ℚ"
    declaration := `CasCatalogue.Foundation.PowerSets.orderRationals
    refines := some
      { base := ⟨"obj.sets.rationals"⟩, route := #[.functor FunctorId.linearOrdersForget]
        identification := `CasCatalogue.Foundation.PowerSets.orderRationalsIdentification } }
normalized_registry .object
  { id := ⟨"obj.linear_orders.reals"⟩, category := CategoryId.linearOrders, name := "ℝ"
    declaration := `CasCatalogue.Foundation.PowerSets.orderReals
    refines := some
      { base := ⟨"obj.sets.reals"⟩, route := #[.functor FunctorId.linearOrdersForget]
        identification := `CasCatalogue.Foundation.PowerSets.orderRealsIdentification } }

normalized_registry .operation
  { id := ⟨"op.partial_orders.le"⟩, category := CategoryId.partialOrders, name := "≤"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.partialLe
    result := some ⟨"obj.sets.truth_values"⟩ }
normalized_registry .operation
  { id := ⟨"op.linear_orders.le"⟩, category := CategoryId.linearOrders, name := "≤"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.le
    result := some ⟨"obj.sets.truth_values"⟩
    refines := some
      { base := ⟨"op.partial_orders.le"⟩
        route := #[.functor FunctorId.linearOrdersToPartialOrders]
        identification := `CasCatalogue.Foundation.PowerSets.le_restriction } }
normalized_registry .operation
  { id := ⟨"op.linear_orders.lt"⟩, category := CategoryId.linearOrders, name := "<"
    arity := 2, declaration := `CasCatalogue.Foundation.PowerSets.lt
    result := some ⟨"obj.sets.truth_values"⟩ }

normalized_registry .morphism
  { id := ⟨"mor.sets.equality"⟩, category := CategoryId.sets, name := "="
    declaration := `CasCatalogue.Foundation.PowerSets.equality }

end CasCatalogue
