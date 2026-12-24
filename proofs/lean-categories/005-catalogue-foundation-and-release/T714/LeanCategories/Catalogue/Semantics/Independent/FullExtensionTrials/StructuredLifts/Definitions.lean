/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Hom.Basic

@[expose] public section

/-!
# Lifts of a homomorphism through a homomorphism of abelian groups

For `q : E → B` and `h : X → B` a lift is a homomorphism `k : X → E` with `q ∘ k = h`. A
homomorphism from `X` to the kernel of `q` acts on the lifts by addition, and two lifts have a
difference with values in the kernel. The two operations are inverse to each other.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.StructuredLifts

/-- The homomorphisms `k : X → E` with `q ∘ k = h`. -/
def Lift {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X] [AddCommGroup E] [AddCommGroup B]
    (q : E →+ B) (h : X →+ B) : Type (max u v) :=
  {k : X →+ E // q.comp k = h}

/-- The lift `x ↦ t x + k x` for a homomorphism `t` from `X` to the kernel of `q`. -/
def translate {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (t : X →+ q.ker)
    (k : Lift q h) : Lift q h :=
  ⟨q.ker.subtype.comp t + k.val, by --P
    ext x
    have h1 : q (t x : E) = 0 := (t x).property
    have h2 : q (k.val x) = h x := DFunLike.congr_fun k.property x
    simp [h1, h2]
  --E
  ⟩

/-- The difference `x ↦ k x - l x` of two lifts, with values in the kernel of `q`. -/
def difference {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (k l : Lift q h) : X →+ q.ker :=
  (k.val - l.val).codRestrict q.ker (by --P
    intro x
    have h1 : q (k.val x) = h x := DFunLike.congr_fun k.property x
    have h2 : q (l.val x) = h x := DFunLike.congr_fun l.property x
    simp [AddMonoidHom.mem_ker, h1, h2]
  --E
  )

/-- The homomorphism 0 acts as the identity. -/
theorem translate_zero {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (k : Lift q h) :
    translate (0 : X →+ q.ker) k = k := by --P
  apply Subtype.ext
  ext x
  simp [translate]
--E

/-- The sum acts as the composite. -/
theorem translate_add {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (s t : X →+ q.ker) (k : Lift q h) :
    translate (s + t) k = translate s (translate t k) := by --P
  apply Subtype.ext
  ext x
  simp [translate, add_assoc]
--E

/-- The difference of `k` and `l` sends `l` to `k`. -/
theorem translate_difference {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (k l : Lift q h) :
    translate (difference k l) l = k := by --P
  apply Subtype.ext
  ext x
  simp [translate, difference]
--E

/-- The difference of `t + k` and `k` is `t`. -/
theorem difference_translate {X : Type u} {E : Type v} {B : Type w} [AddCommGroup X]
    [AddCommGroup E] [AddCommGroup B] {q : E →+ B} {h : X →+ B} (t : X →+ q.ker) (k : Lift q h) :
    difference (translate t k) k = t := by --P
  ext x
  simp [translate, difference]
--E

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
