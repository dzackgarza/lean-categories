import LeanCategories.Catalogue.Semantics.Foundation.Cardinality

open CasCatalogue.Foundation.Cardinality

#check @CardinalLiteral.denote_finite
#check @CardinalLiteral.denote_inj

example : (CardinalLiteral.finite 3).denote = ⟨(3 : Cardinal)⟩ :=
  CardinalLiteral.denote_finite 3

example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.finite 4).denote := by
  intro h
  have h34 : (3 : ℕ) = 4 := by injection (CardinalLiteral.denote_inj).mp h
  exact absurd h34 (by decide)

example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.aleph0).denote := by
  intro h
  exact absurd ((CardinalLiteral.denote_inj).mp h) (by decide)
