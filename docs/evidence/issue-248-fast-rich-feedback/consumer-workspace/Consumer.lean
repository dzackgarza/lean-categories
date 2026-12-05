import LeanCategories.Catalogue.Semantics.Foundation.Cardinality

/-!
A consumer package outside the library. It sees the changed declaration only through the
public import and its exported names, exactly as a downstream consumer does after re-pinning.
-/

open CasCatalogue.Foundation.Cardinality

#check @CardinalLiteral.denote_finite
#check @CardinalLiteral.denote_inj

-- Positive: the finite literal denotes the numeral through the registered functor.
example : (CardinalLiteral.finite 3).denote = ⟨(3 : Cardinal)⟩ :=
  CardinalLiteral.denote_finite 3

-- Separating: distinct finite literals remain distinct after the interface change.
example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.finite 4).denote := by
  intro h
  have h34 : (3 : ℕ) = 4 := by injection (CardinalLiteral.denote_inj).mp h
  exact absurd h34 (by decide)

-- Separating: a finite literal is not `ℵ₀`.
example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.aleph0).denote := by
  intro h
  exact absurd ((CardinalLiteral.denote_inj).mp h) (by decide)
