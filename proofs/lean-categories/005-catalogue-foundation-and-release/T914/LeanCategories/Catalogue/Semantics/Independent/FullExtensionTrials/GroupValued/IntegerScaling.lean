/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Commutator
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Functoriality
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
# The Heisenberg group of the product of ℤ

For the product `ℤ × ℤ → ℤ` the maps `f = g = 2` and `h = 4` satisfy `h (a * b) = f a * g b`, and
the maps `f = g = h = 2` do not. The image of a commutator under the first morphism is the
commutator of the images: `(0, 0, 1)` goes to `(0, 0, 4)`.
-/

open scoped commutatorElement

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The Heisenberg group of the product of ℤ. -/
abbrev HeisenbergInt : Type := Heisenberg (AddMonoidHom.mul : ℤ →+ ℤ →+ ℤ)

/-- The homomorphism `(a, b, c) ↦ (2 a, 2 b, 4 c)`. -/
def scaling : HeisenbergInt →* HeisenbergInt :=
  Heisenberg.map (AddMonoidHom.mulLeft 2) (AddMonoidHom.mulLeft 2) (AddMonoidHom.mulLeft 4) (by
    intro a b
    change 4 * (a * b) = 2 * a * (2 * b)
    ring
  )

/-- The maps `f = g = h = 2` do not satisfy the condition. -/
theorem double_refused :
    ¬ ∀ a b : ℤ, (AddMonoidHom.mulLeft 2 : ℤ →+ ℤ) ((AddMonoidHom.mul : ℤ →+ ℤ →+ ℤ) a b) =
      (AddMonoidHom.mul : ℤ →+ ℤ →+ ℤ) ((AddMonoidHom.mulLeft 2 : ℤ →+ ℤ) a)
        ((AddMonoidHom.mulLeft 2 : ℤ →+ ℤ) b) := by
  intro h
  exact absurd (h 1 1) (by decide)

/-- The map `(a, b, c) ↦ (2 a, 2 b, 2 c)` does not respect the product of the Heisenberg group. -/
theorem double_not_multiplicative :
    ¬ ∀ x y : HeisenbergInt,
      (⟨2 * (x * y).left, 2 * (x * y).right, 2 * (x * y).value⟩ : HeisenbergInt) =
        ⟨2 * x.left, 2 * x.right, 2 * x.value⟩ * ⟨2 * y.left, 2 * y.right, 2 * y.value⟩ := by
  intro h
  have h1 := congrArg Heisenberg.value (h ⟨1, 0, 0⟩ ⟨0, 1, 0⟩)
  exact absurd h1 (by decide)

/-- The commutator of `(a, b, c)` and `(a', b', c')` goes to `(0, 0, 4 (a b' - a' b))`. -/
theorem scaling_commutator (x y : HeisenbergInt) :
    scaling ⁅x, y⁆ = ⟨0, 0, 4 * (x.left * y.right - y.left * x.right)⟩ := by
  rw [Heisenberg.commutator_eq]
  rfl

/-- The image of the commutator is the commutator of the images. For `(1, 0, 0)` and `(0, 1, 0)` it
is `(0, 0, 4)`. -/
theorem commutator_scaling :
    ⁅scaling ⟨1, 0, 0⟩, scaling ⟨0, 1, 0⟩⁆ = (⟨0, 0, 4⟩ : HeisenbergInt) := by
  rw [← map_commutatorElement, scaling_commutator]
  rfl

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
