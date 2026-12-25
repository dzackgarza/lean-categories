module

public import LeanCategories.Foundation.EnumerationChoice.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The statement `descends_of_encoding_independent`.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- A quantity that takes the same value for all encodings of a set is a quantity of countable sets.
-/
theorem descends_of_encoding_independent {β : Type v} (Φ : EnumeratedSetCat.{u} → β)
    (h : ∀ (X : Type u) (e₁ e₂ : Encodable X),
      Φ (@EnumeratedSetCat.mk X e₁) = Φ (@EnumeratedSetCat.mk X e₂)) :
    ∃! Ψ : {X : Type u // Countable X} → β, ∀ E : EnumeratedSetCat.{u},
      Φ E = Ψ ⟨E.carrier, @Encodable.countable E.carrier E.enumeration⟩ := by
  refine ⟨fun X => Φ (@EnumeratedSetCat.mk X.1 (@Encodable.ofCountable X.1 X.2)), ?_, ?_⟩
  · intro E
    exact h E.carrier E.enumeration _
  · intro Ψ hΨ
    funext X
    rcases X with ⟨X, hX⟩
    exact (hΨ (@EnumeratedSetCat.mk X (@Encodable.ofCountable X hX))).symm

end LeanCategories.Foundation
