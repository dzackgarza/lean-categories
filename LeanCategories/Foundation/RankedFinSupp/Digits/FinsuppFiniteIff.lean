module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The finitely supported functions are finitely many exactly in three cases: no index, one value, or
finitely many of both.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The finitely supported functions are finitely many exactly in three cases: no index, one value,
or finitely many of both. -/
theorem finsupp_finite_iff (I E : Type) [Zero E] :
    Finite (I →₀ E) ↔ IsEmpty I ∨ Subsingleton E ∨ (Finite I ∧ Finite E) := by
  classical
  constructor
  · intro h
    let _ : Finite (I →₀ E) := h
    by_cases hI : IsEmpty I
    · exact Or.inl hI
    · right
      by_cases hE : Subsingleton E
      · exact Or.inl hE
      · right
        obtain ⟨i⟩ := not_isEmpty_iff.mp hI
        obtain ⟨e, he⟩ := (nontrivial_iff_exists_ne (0 : E)).mp
          (not_subsingleton_iff_nontrivial.mp hE)
        constructor
        · exact Finite.of_injective (fun j : I => Finsupp.single j e)
            (Finsupp.single_left_injective he)
        · exact Finite.of_injective (fun x : E => Finsupp.single i x)
            (Finsupp.single_injective i)
  · rintro (hI | hE | ⟨hI, hE⟩)
    · let _ : IsEmpty I := hI
      infer_instance
    · let _ : Subsingleton E := hE
      infer_instance
    · let _ : Finite I := hI
      let _ : Finite E := hE
      exact Finite.of_injective (fun f : I →₀ E => (f : I → E)) DFunLike.coe_injective

end LeanCategories.Foundation
