/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

def SelectedOrderType.Index : SelectedOrderType → Type
  | .finite n => Fin n
  | .omega    => ℕ

/-- The order of `Fin n` or of `ℕ`, by cases on the shape; `RankingData` needs it. -/
instance (s : SelectedOrderType) : LinearOrder s.Index :=
  match s with
  | .finite n => inferInstanceAs (LinearOrder (Fin n))
  | .omega    => inferInstanceAs (LinearOrder ℕ)

def SelectedOrderType.Index.val : {s : SelectedOrderType} → s.Index → ℕ := fun {s} i => match s, i
    with
  | .finite _, i => Fin.val i
  | .omega, i => i

/-- An enumerated set: carrier, order type of the positions, and the bijection. -/
structure RankedSet where
  carrier : Type
  shape   : SelectedOrderType
  ranking : RankingData carrier shape.Index

/-- The initial segment of positions of `E`. -/
abbrev RankedSet.Index (E : RankedSet) : Type := E.shape.Index

/-- The element at an index. -/
def RankedSet.nthAt (E : RankedSet) (i : E.Index) : E.carrier := E.ranking.unrank i

/-- `k` is a position of `E`: `k < n` for shape `finite n`, always for shape `omega`. -/
def RankedSet.realized (E : RankedSet) (k : ℕ) : Prop := match E.shape with
  | .finite n => k < n
  | .omega => True

instance (E : RankedSet) (k : ℕ) : Decidable (E.realized k) := match E with
  | ⟨_, .finite n, _⟩ => inferInstanceAs (Decidable (k < n))
  | ⟨_, .omega, _⟩ => isTrue trivial

/-- The element at position `k`. -/
def RankedSet.nth (E : RankedSet) (k : ℕ) (h : E.realized k) : E.carrier := match E, h with
  | ⟨_, .finite _, r⟩, h => r.unrank ⟨k, h⟩
  | ⟨_, .omega, r⟩, _ => r.unrank k

/-- The rank of `x`. -/
def RankedSet.indexOf (E : RankedSet) (x : E.carrier) : ℕ := (E.ranking.rank x).val

/-- The encoding of a ranking, by cases on the shape. -/
@[instance_reducible]
def RankedSet.encodableOf {X : Type} : (s : SelectedOrderType) → RankingData X s.Index → Encodable X
  | .finite n, r => RankingData.toEncodableFin (n := n) r
  | .omega, r => RankingData.toEncodableNat r

/-- The same carrier with the encoding of the ranking. -/
def RankedSet.toEnumerated (E : RankedSet) : EnumeratedSetCat.{0} :=
  @EnumeratedSetCat.mk E.carrier (encodableOf E.shape E.ranking)

/-- Morphisms of ranked sets are all functions: the category structure induced by
`RankedSet.toEnumerated`. -/
instance : Category RankedSet := inferInstanceAs (Category (InducedCategory EnumeratedSetCat.{0}
    RankedSet.toEnumerated))

def RankedSet.enumeratedFunctor : RankedSet ⥤ EnumeratedSetCat.{0} := inducedFunctor
    RankedSet.toEnumerated

/-- `Fin n` with the increasing ranking: the element `i` has rank `i`. -/
abbrev rankedFinStd (n : ℕ) : RankedSet := ⟨Fin n, .finite n, ⟨Equiv.refl (Fin n)⟩⟩

/-- The integers in the order 0, −1, 1, −2, 2, −3, …. -/
def intRanking : RankingData ℤ ℕ := ⟨Equiv.intEquivNat⟩

abbrev rankedIntegers : RankedSet := ⟨ℤ, .omega, intRanking⟩

end LeanCategories.Foundation
