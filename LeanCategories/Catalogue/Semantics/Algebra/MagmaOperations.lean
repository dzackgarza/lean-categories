/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.CatalogueRegistration
public meta import LeanCategories.Catalogue.Registry.Semantic

@[expose] public section

/-!
# Operations at magmas and additive magmas

Reuse provenance: issue #193's published T004 search record. At pinned Mathlib
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, `MagmaCat` and `AddMagmaCat` are in
`Mathlib/Algebra/Category/Semigrp/Basic.lean`, and `Mul.mul` and `Add.add` retain
their distinct structures. `map_mul` and `map_add` supply naturality.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.MagmaOperations

universe u

/-- The complete binary operation of a magma. -/
def mul (M : MagmaCat.{u}) : (M × M : Type u) ⟶ (M : Type u) :=
  TypeCat.ofHom fun p => p.1 * p.2

/-- A magma homomorphism preserves the selected operation. -/
theorem mul_natural {M N : MagmaCat.{u}} (f : M ⟶ N) (a b : M) :
    f (mul M (a, b)) = mul N (f a, f b) :=
  map_mul f.hom a b

/-- The complete binary addition of an additive magma. -/
def add (M : AddMagmaCat.{u}) : (M × M : Type u) ⟶ (M : Type u) :=
  TypeCat.ofHom fun p => p.1 + p.2

/-- An additive magma homomorphism preserves the selected addition. -/
theorem add_natural {M N : AddMagmaCat.{u}} (f : M ⟶ N) (a b : M) :
    f (add M (a, b)) = add N (f a, f b) :=
  map_add f.hom a b

end CasCatalogue.Algebra.MagmaOperations

namespace CasCatalogue

normalized_registry .operation
  { id := ⟨"op.magmas.mul"⟩, category := CategoryId.magmas, name := "·", arity := 2
    declaration := `CasCatalogue.Algebra.MagmaOperations.mul }

normalized_registry .operation
  { id := ⟨"op.additive_magmas.add"⟩, category := CategoryId.additiveMagmas
    name := "+", arity := 2, declaration := `CasCatalogue.Algebra.MagmaOperations.add }

end CasCatalogue
