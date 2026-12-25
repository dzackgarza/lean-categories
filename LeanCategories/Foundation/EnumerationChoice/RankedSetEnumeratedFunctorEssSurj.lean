module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The statement `RankedSet.enumeratedFunctor_essSurj`.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- Every enumerated object of level 0 is isomorphic to a ranked set. -/
theorem RankedSet.enumeratedFunctor_essSurj : RankedSet.enumeratedFunctor.EssSurj := by
  refine ⟨fun E => ?_⟩
  by_cases h : Finite E.carrier
  · let fintype : Fintype E.carrier := Fintype.ofFinite E.carrier
    let n := Fintype.card E.carrier
    let e : E.carrier ≃ Fin n := Fintype.equivFin E.carrier
    let X : RankedSet := ⟨E.carrier, .finite n, ⟨e⟩⟩
    exact ⟨X, ⟨InducedCategory.isoMk (Iso.refl E.carrier)⟩⟩
  · have inf : Infinite E.carrier := not_finite_iff_infinite.mp h
    let denum : Denumerable E.carrier := Denumerable.ofEncodableOfInfinite E.carrier
    let e : E.carrier ≃ ℕ := Denumerable.eqv E.carrier
    let X : RankedSet := ⟨E.carrier, .omega, ⟨e⟩⟩
    exact ⟨X, ⟨InducedCategory.isoMk (Iso.refl E.carrier)⟩⟩

end LeanCategories.Foundation
