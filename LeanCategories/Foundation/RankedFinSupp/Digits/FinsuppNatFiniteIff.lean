module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The finitely supported functions on ℕ are finitely many exactly when there is one value.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The finitely supported functions on ℕ are finitely many exactly when there is one value. -/
theorem finsupp_nat_finite_iff (E : Type) [Zero E] : Finite (ℕ →₀ E) ↔ Subsingleton E := by
  constructor
  · intro h
    by_contra hsub
    have hne : ∃ e : E, e ≠ 0 := by
      by_contra h0
      refine hsub ⟨fun a b => ?_⟩
      have ha : a = 0 := Classical.byContradiction fun ha => h0 ⟨a, ha⟩
      have hb : b = 0 := Classical.byContradiction fun hb => h0 ⟨b, hb⟩
      rw [ha, hb]
    obtain ⟨e, he⟩ := hne
    have := h
    exact (Finite.of_injective (β := ℕ →₀ E) (fun n => Finsupp.single n e)
      (Finsupp.single_left_injective he)).false
  · intro hsub
    have : Subsingleton (ℕ →₀ E) := ⟨fun f g => Finsupp.ext fun n => hsub.elim _ _⟩
    infer_instance

end LeanCategories.Foundation
