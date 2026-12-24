module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# The existence of an enumeration and a chosen enumeration

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u v

open CategoryTheory

/-- An encoding chosen for every countable set. -/
noncomputable def countableToEnumerated : CountableSetCat.{u} ⥤ EnumeratedSetCat.{u} where
  obj X := @EnumeratedSetCat.mk X.obj (@Encodable.ofCountable X.obj X.property)
  map f := EnumeratedSetCat.homOfFun fun x => f.hom x

/-- Forgetting an encoding and then choosing one is isomorphic to the identity functor. Each
component is the identity function, and it does not preserve positions. -/
noncomputable def enumeratedToCountableCompIso :
    enumeratedToCountable.{u} ⋙ countableToEnumerated ≅ 𝟭 EnumeratedSetCat := NatIso.ofComponents
        fun E =>
    { hom := EnumeratedSetCat.homOfFun fun x => x
      inv := EnumeratedSetCat.homOfFun fun x => x }

/-- A finite ranked set as a finite set. -/
def RankedSet.toFintypeCat (E : RankedSet) {n : ℕ} (h : E.shape = .finite n) : FintypeCat.{0} :=
    match E, h with
  | ⟨X, _, r⟩, rfl => @FintypeCat.of X (Finite.of_equiv (Fin n) (r.rank : X ≃ Fin n).symm)

end LeanCategories.Foundation
