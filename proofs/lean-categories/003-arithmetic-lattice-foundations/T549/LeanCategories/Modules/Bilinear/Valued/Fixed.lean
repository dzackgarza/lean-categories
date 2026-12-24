/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.Algebra.Exact.Basic
public import Mathlib.Algebra.Module.Projective
public import Mathlib.CategoryTheory.Elements
public import Mathlib.CategoryTheory.Grothendieck
public import Mathlib.CategoryTheory.Limits.Shapes.Kernels
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.LinearAlgebra.Quotient.Bilinear
public import Mathlib.LinearAlgebra.TensorProduct.Map
public import Mathlib.Data.Real.Basic

@[expose] public section

open CategoryTheory
open CategoryTheory.Limits
open Opposite

namespace ModuleCat

universe v

/-- Integer scalars on a `ModuleCat ℤ` carrier elaborate through `SubNegMonoid.toZSMul`, the
action of the carrier's additive group. Instance search for `Module ℤ` on the same carrier
returns the object's own field `ModuleCat.isModule`, which shadows `AddCommGroup.toIntModule`.
The two actions are equal, since `Module ℤ M` is a subsingleton, but they are not definitionally
equal, so no `Module`-level lemma (`map_smul`, `smul_add`, `add_smul`, `smul_zero`, ...) fires on
a `zsmul` term. This is the simp normal form that moves a `zsmul` onto the module action. -/
@[simp]
theorem zsmul_eq_smul {M : ModuleCat.{v} ℤ} (n : ℤ) (x : M) :
    n • x = @HSMul.hSMul ℤ M M (@instHSMul ℤ M M.isModule.toSMul) n x :=
  (Int.cast_smul_eq_zsmul ℤ n x).symm

end ModuleCat

namespace LeanCategories.Modules.Bilinear.Valued

universe u

variable (R : Type u) [CommRing R]
variable (W : Type u) [AddCommGroup W] [Module R W]

/-- The contravariant functor of `W`-valued bilinear forms on `R`-modules. -/
def bilinearForms : (ModuleCat.{u} R)ᵒᵖ ⥤ Type u where
  obj M := TensorProduct R ((M.unop : ModuleCat R) : Type u)
    ((M.unop : ModuleCat R) : Type u) →ₗ[R] W
  map f := ↾fun b ↦ b.comp (TensorProduct.map f.unop.hom f.unop.hom)
  map_id M := by
    ext b x
    simp
  map_comp f g := by
    ext b x
    simp [TensorProduct.map_map]

/-- The category of `W`-valued bilinear forms on `R`-modules. -/
abbrev BilinModuleCat := (bilinearForms R W).Elementsᵒᵖ

namespace BilinModuleCat

variable {R W}

/-- Make a bilinear-module object from a bilinear map. -/
def ofBilinMap {M : Type u} [AddCommGroup M] [Module R M]
    (B : LinearMap.BilinMap R M W) : BilinModuleCat R W :=
  op (Functor.elementsMk _ (op (ModuleCat.of R M))
    ((TensorProduct.lift.equiv (.id R) M M W) B))

/-- The underlying `R`-module. -/
def carrierObj (L : BilinModuleCat R W) : ModuleCat R :=
  (unop L).1.unop

abbrev carrier (L : BilinModuleCat R W) := L.carrierObj

/-- The general `ℤ`-action instance: for every commutative ring `R`, every `R`-module `M`
(first tensor factor) and every additive group `V` with any `Module ℤ V` instance (second
tensor factor), the `ℤ`-scalars move across the tensor product `M ⊗[R] V`.

Mathlib's `TensorProduct.CompatibleSMul.int` is stated for the canonical
`AddCommGroup.toIntModule` action, and `Module ℤ V` is a subsingleton
(`AddCommMonoid.subsingletonIntModule`), so any `Module ℤ V` instance is equal to the
canonical one by `Subsingleton.elim`; the instance follows by transport along that
equality. This is the general form of the `ℝ` instance of #123 below: a consumer of this
library gets the class for every `Module ℤ V` instance, not only for the bundled
`ModuleCat.isModule` action on a `BilinModuleCat ℤ V` carrier. -/
instance intAction {R : Type u} [CommRing R] {M V : Type u}
    [AddCommGroup M] [Module R M] [AddCommGroup V] [Module R V] [inst : Module ℤ V] :
    TensorProduct.CompatibleSMul R ℤ M V := by
  have h : inst = AddCommGroup.toIntModule V := Subsingleton.elim _ _
  rw [h]
  exact TensorProduct.CompatibleSMul.int

/-- The carrier of a `ℤ`-valued bilinear module carries one `ℤ`-action across the base change
`ℝ ⊗[ℤ] L.obj.carrier`: Mathlib's `TensorProduct.CompatibleSMul ℤ ℤ ℝ`, for the bundled
`ModuleCat.isModule` action (#123). The bundled action and the canonical
`AddCommGroup.toIntModule` agree on every scalar — Mathlib's `int_smul_eq_zsmul`
(`Mathlib/Algebra/Module/NatInt.lean:182`) and `AddCommMonoid.subsingletonIntModule`
(line 195 — and the same fact again, in the form the transport below uses) — and the
`TensorProduct.CompatibleSMul R ℤ V N` instance above is stated for every `Module ℤ V`
instance, so the `ℝ` instance of #123 is its `ℤ`-`ℝ`-carrier specialization: the first factor
is `ℝ`, the second the carrier with its bundled action. -/
instance {V : Type} [AddCommGroup V] [Module ℤ V] (L : BilinModuleCat ℤ V) :
    TensorProduct.CompatibleSMul ℤ ℤ ℝ ↥(L.carrierObj) :=
  intAction (R := ℤ) (M := ℝ) (V := ↥(L.carrierObj)) (inst := ModuleCat.isModule L.carrierObj)

/-- The tensor-hom form of a bilinear module. -/
def form (L : BilinModuleCat R W) :
    TensorProduct R (L.carrier : Type u) (L.carrier : Type u) →ₗ[R] W :=
  (unop L).2

/-- The value of the form on a pair. -/
def pairing (L : BilinModuleCat R W) (x y : L.carrier) : W :=
  L.form (x ⊗ₜ[R] y)

@[simp]
theorem ofBilinMap_pairing {M : Type u} [AddCommGroup M] [Module R M]
    (B : LinearMap.BilinMap R M W) (x y : M) :
    (ofBilinMap B).pairing x y = B x y :=
  rfl

@[simp]
theorem pairing_zero_left (L : BilinModuleCat R W) (y : L.carrier) :
    L.pairing 0 y = 0 := by
  simp [pairing]

@[simp]
theorem pairing_zero_right (L : BilinModuleCat R W) (x : L.carrier) :
    L.pairing x 0 = 0 := by
  simp [pairing]

@[simp]
theorem pairing_add_left (L : BilinModuleCat R W) (x y z : L.carrier) :
    L.pairing (x + y) z = L.pairing x z + L.pairing y z := by
  simp [pairing, TensorProduct.add_tmul]

@[simp]
theorem pairing_add_right (L : BilinModuleCat R W) (x y z : L.carrier) :
    L.pairing x (y + z) = L.pairing x y + L.pairing x z := by
  simp [pairing, TensorProduct.tmul_add]

@[simp]
theorem pairing_smul_left (L : BilinModuleCat R W) (r : R) (x y : L.carrier) :
    L.pairing (r • x) y = r • L.pairing x y := by
  rw [pairing, TensorProduct.smul_tmul, TensorProduct.tmul_smul, map_smul]
  rfl

@[simp]
theorem pairing_smul_right (L : BilinModuleCat R W) (r : R) (x y : L.carrier) :
    L.pairing x (r • y) = r • L.pairing x y := by
  rw [pairing, TensorProduct.tmul_smul, map_smul]
  rfl

/-- The pairing is homogeneous on the left for the integer action of the carrier group.
Integer scalars on a carrier elaborate through `zsmul`, not through the `R`-action, so
`pairing_smul_left` does not fire on them. -/
@[simp]
theorem pairing_zsmul_left (L : BilinModuleCat R W) (n : ℤ) (x y : L.carrier) :
    L.pairing (n • x) y = n • L.pairing x y := by
  rw [← Int.cast_smul_eq_zsmul R n x, pairing_smul_left, Int.cast_smul_eq_zsmul]

/-- The pairing is homogeneous on the right for the integer action of the carrier group.
Integer scalars on a carrier elaborate through `zsmul`, not through the `R`-action, so
`pairing_smul_right` does not fire on them. -/
@[simp]
theorem pairing_zsmul_right (L : BilinModuleCat R W) (n : ℤ) (x y : L.carrier) :
    L.pairing x (n • y) = n • L.pairing x y := by
  rw [← Int.cast_smul_eq_zsmul R n y, pairing_smul_right, Int.cast_smul_eq_zsmul]

/-- The underlying linear map of a morphism. -/
def underlyingMap {L M : BilinModuleCat R W} (f : L ⟶ M) :
    L.carrier →ₗ[R] M.carrier :=
  f.unop.hom.unop.hom

/-- Morphisms preserve the bilinear form. -/
theorem map_pairing {L M : BilinModuleCat R W} (f : L ⟶ M)
    (x y : L.carrier) :
    M.pairing (underlyingMap f x) (underlyingMap f y) = L.pairing x y := by
  have h := f.unop.map_val
  exact LinearMap.congr_fun h (x ⊗ₜ[R] y)

@[simp]
theorem underlyingMap_id (L : BilinModuleCat R W) : underlyingMap (𝟙 L) = LinearMap.id :=
  rfl

@[simp]
theorem underlyingMap_comp {L M N : BilinModuleCat R W} (f : L ⟶ M) (g : M ⟶ N) :
    underlyingMap (f ≫ g) = (underlyingMap g).comp (underlyingMap f) :=
  rfl

/-- Build a formed-module morphism from a form-preserving linear map. -/
def homMk {L M : BilinModuleCat R W} (f : L.carrier →ₗ[R] M.carrier)
    (h : ∀ x y, M.pairing (f x) (f y) = L.pairing x y) : L ⟶ M := by
  refine Quiver.Hom.op (Functor.Elements.homMk
    (op (ModuleCat.ofHom f)) ?_)
  dsimp [bilinearForms]
  apply LinearMap.ext
  intro z
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => exact h x y
  | add x y hx hy => simp [hx, hy]

@[simp]
theorem underlyingMap_homMk {L M : BilinModuleCat R W}
    (f : L.carrier →ₗ[R] M.carrier)
    (h : ∀ x y, M.pairing (f x) (f y) = L.pairing x y) :
    underlyingMap (homMk f h) = f :=
  rfl

/-- Build a fixed-value formed-module isomorphism from a form-preserving linear equivalence. -/
def isoMk {L M : BilinModuleCat R W} (f : L.carrier ≃ₗ[R] M.carrier)
    (h : ∀ x y, M.pairing (f x) (f y) = L.pairing x y) : L ≅ M where
  hom := homMk f.toLinearMap h
  inv := homMk f.symm.toLinearMap fun x y ↦ by
    simpa using (h (f.symm x) (f.symm y)).symm
  hom_inv_id := by
    apply Quiver.Hom.unop_inj
    apply Functor.Elements.hom_ext
    apply Quiver.Hom.unop_inj
    apply ModuleCat.hom_ext
    ext x
    exact f.symm_apply_apply x
  inv_hom_id := by
    apply Quiver.Hom.unop_inj
    apply Functor.Elements.hom_ext
    apply Quiver.Hom.unop_inj
    apply ModuleCat.hom_ext
    ext x
    exact f.apply_symm_apply x

/-- A formed-module morphism with bijective underlying map is an isomorphism: its inverse
linear map preserves the form. -/
theorem isIso_of_bijective {L M : BilinModuleCat R W} (f : L ⟶ M)
    (hf : Function.Bijective (underlyingMap f)) : IsIso f := by
  have h : (isoMk (LinearEquiv.ofBijective (underlyingMap f) hf) (map_pairing f)).hom = f := by
    apply Quiver.Hom.unop_inj
    apply Functor.Elements.hom_ext
    apply Quiver.Hom.unop_inj
    apply ModuleCat.hom_ext
    rfl
  rw [← h]
  infer_instance

/-- The carrier equivalence underlying a fixed-value formed-module isomorphism. -/
def linearEquivOfIso {L M : BilinModuleCat R W} (e : L ≅ M) :
    L.carrier ≃ₗ[R] M.carrier where
  toFun := underlyingMap e.hom
  invFun := underlyingMap e.inv
  map_add' := map_add (underlyingMap e.hom)
  map_smul' := map_smul (underlyingMap e.hom)
  left_inv x := by
    have h := congrArg (fun f : L ⟶ L ↦ underlyingMap f x) e.hom_inv_id
    exact h
  right_inv x := by
    have h := congrArg (fun f : M ⟶ M ↦ underlyingMap f x) e.inv_hom_id
    exact h

@[simp]
theorem linearEquivOfIso_apply {L M : BilinModuleCat R W} (e : L ≅ M)
    (x : L.carrier) :
    linearEquivOfIso e x = underlyingMap e.hom x :=
  rfl

theorem linearEquivOfIso_pairing {L M : BilinModuleCat R W} (e : L ≅ M)
    (x y : L.carrier) :
    M.pairing (linearEquivOfIso e x) (linearEquivOfIso e y) = L.pairing x y :=
  map_pairing e.hom x y

/-- Symmetry of the form. -/
def IsSymmetric (L : BilinModuleCat R W) : Prop :=
  ∀ x y, L.pairing x y = L.pairing y x

/-- Skew-symmetry of the form. -/
def IsSkewSymmetric (L : BilinModuleCat R W) : Prop :=
  ∀ x y, L.pairing x y = -L.pairing y x

/-- Alternation of the form. -/
def IsAlternating (L : BilinModuleCat R W) : Prop :=
  ∀ x, L.pairing x x = 0

/-- Every alternating bilinear form is skew-symmetric. -/
theorem isSkewSymmetric_of_isAlternating (L : BilinModuleCat R W)
    (hL : L.IsAlternating) : L.IsSkewSymmetric := by
  intro x y
  apply eq_neg_of_add_eq_zero_left
  calc
    L.pairing x y + L.pairing y x = L.pairing (x + y) (x + y) := by
      rw [BilinModuleCat.pairing_add_left, BilinModuleCat.pairing_add_right,
        BilinModuleCat.pairing_add_right, hL x, hL y]
      simp
    _ = 0 := hL (x + y)

/-- The module adjoint `L → Hom_R(L,W)`. No formed structure on the codomain is implied. -/
def adjoint (L : BilinModuleCat R W) :
    L.carrier →ₗ[R] (L.carrier →ₗ[R] W) :=
  (TensorProduct.lift.equiv (.id R) L.carrier L.carrier W).symm L.form

abbrev bilinMap (L : BilinModuleCat R W) := L.adjoint

/-- The right correlation map `y ↦ (x ↦ b(x,y))`. -/
def rightAdjoint (L : BilinModuleCat R W) :
    L.carrier →ₗ[R] (L.carrier →ₗ[R] W) :=
  L.bilinMap.flip

@[simp]
theorem bilinMap_apply (L : BilinModuleCat R W) (x y : L.carrier) :
    L.bilinMap x y = L.pairing x y :=
  rfl

/-- The value of the left adjoint. It is not a `simp` lemma, because `bilinMap_apply` already
proves it by `simp`. -/
theorem adjoint_apply (L : BilinModuleCat R W) (x y : L.carrier) :
    L.adjoint x y = L.pairing x y := by --[
  exact rfl
--]

/-- The value of the right adjoint. -/
@[simp]
theorem rightAdjoint_apply (L : BilinModuleCat R W) (x y : L.carrier) :
    L.rightAdjoint y x = L.pairing x y := by --[
  exact rfl
--]

/-- Restrict a formed module to a submodule. -/
def restrict (L : BilinModuleCat R W) (P : Submodule R L.carrier) :
    BilinModuleCat R W :=
  ofBilinMap (LinearMap.domRestrict₁₂ L.bilinMap P P)

@[simp]
theorem restrict_pairing (L : BilinModuleCat R W) (P : Submodule R L.carrier)
    (x y : P) :
    (L.restrict P).pairing x y = L.pairing x y :=
  rfl

/-- The inclusion of a restricted formed module. -/
def restrictInclusion (L : BilinModuleCat R W) (P : Submodule R L.carrier) :
    L.restrict P ⟶ L :=
  homMk P.subtype fun _ _ ↦ rfl

@[simp]
theorem underlyingMap_restrictInclusion
    (L : BilinModuleCat R W) (P : Submodule R L.carrier) :
    underlyingMap (L.restrictInclusion P) = P.subtype :=
  rfl

/-- The left radical is the kernel of `x ↦ b(x,-)`. -/
def leftRadical (L : BilinModuleCat R W) : Submodule R L.carrier :=
  L.bilinMap.ker

/-- The right radical is the kernel of `y ↦ b(-,y)`. -/
def rightRadical (L : BilinModuleCat R W) : Submodule R L.carrier :=
  L.bilinMap.flip.ker

/-- The module of `W`-valued linear maps. It has no canonical induced form. -/
abbrev valueDual (L : BilinModuleCat R W) := L.carrier →ₗ[R] W

/-- The cokernel of the adjoint map. -/
abbrev defect (L : BilinModuleCat R W) :=
  L.valueDual ⧸ LinearMap.range L.adjoint

def leftRadicalInclusion (L : BilinModuleCat R W) :
    L.leftRadical →ₗ[R] L.carrier :=
  L.leftRadical.subtype

def rightRadicalInclusion (L : BilinModuleCat R W) :
    L.rightRadical →ₗ[R] L.carrier :=
  L.rightRadical.subtype

def defectProjection (L : BilinModuleCat R W) :
    L.valueDual →ₗ[R] L.defect :=
  Submodule.mkQ (LinearMap.range L.adjoint)

theorem exact_leftRadical_adjoint (L : BilinModuleCat R W) :
    Function.Exact L.leftRadicalInclusion L.adjoint :=
  LinearMap.exact_subtype_ker_map L.adjoint

theorem exact_rightRadical_rightAdjoint (L : BilinModuleCat R W) :
    Function.Exact L.rightRadicalInclusion L.rightAdjoint :=
  LinearMap.exact_subtype_ker_map L.rightAdjoint

theorem exact_adjoint_defect (L : BilinModuleCat R W) :
    Function.Exact L.adjoint L.defectProjection :=
  LinearMap.exact_map_mkQ_range L.adjoint

theorem leftRadicalInclusion_injective (L : BilinModuleCat R W) :
    Function.Injective L.leftRadicalInclusion :=
  Subtype.val_injective

theorem rightRadicalInclusion_injective (L : BilinModuleCat R W) :
    Function.Injective L.rightRadicalInclusion :=
  Subtype.val_injective

theorem defectProjection_surjective (L : BilinModuleCat R W) :
    Function.Surjective L.defectProjection :=
  Submodule.mkQ_surjective _

/-- A form is left-nondegenerate when `b(x,-) = 0` implies `x = 0`. -/
def IsLeftNondegenerate (L : BilinModuleCat R W) : Prop :=
  L.bilinMap.SeparatingLeft

/-- A form is right-nondegenerate when `b(-,y) = 0` implies `y = 0`. -/
def IsRightNondegenerate (L : BilinModuleCat R W) : Prop :=
  L.bilinMap.SeparatingRight

/-- A form is nondegenerate when it is both left- and right-nondegenerate. -/
def IsNondegenerate (L : BilinModuleCat R W) : Prop :=
  L.bilinMap.Nondegenerate

theorem isLeftNondegenerate_iff_leftRadical_eq_bot (L : BilinModuleCat R W) :
    L.IsLeftNondegenerate ↔ L.leftRadical = ⊥ :=
  LinearMap.separatingLeft_iff_ker_eq_bot

theorem isRightNondegenerate_iff_rightRadical_eq_bot (L : BilinModuleCat R W) :
    L.IsRightNondegenerate ↔ L.rightRadical = ⊥ :=
  LinearMap.separatingRight_iff_flip_ker_eq_bot

theorem isLeftNondegenerate_iff_adjoint_injective (L : BilinModuleCat R W) :
    L.IsLeftNondegenerate ↔ Function.Injective L.adjoint := by
  rw [isLeftNondegenerate_iff_leftRadical_eq_bot]
  exact LinearMap.ker_eq_bot

theorem isRightNondegenerate_iff_rightAdjoint_injective (L : BilinModuleCat R W) :
    L.IsRightNondegenerate ↔ Function.Injective L.rightAdjoint := by
  rw [isRightNondegenerate_iff_rightRadical_eq_bot]
  exact LinearMap.ker_eq_bot

theorem isNondegenerate_iff_radicals_eq_bot (L : BilinModuleCat R W) :
    L.IsNondegenerate ↔ L.leftRadical = ⊥ ∧ L.rightRadical = ⊥ := by
  exact and_congr L.isLeftNondegenerate_iff_leftRadical_eq_bot
    L.isRightNondegenerate_iff_rightRadical_eq_bot

/-- The two adjoints of a symmetric form are equal. -/
theorem rightAdjoint_eq_adjoint_of_isSymmetric (L : BilinModuleCat R W) (hL : L.IsSymmetric) :
    L.rightAdjoint = L.adjoint := by --[
  ext x y
  exact hL y x
--]

/-- The two radicals of a symmetric form are equal. -/
theorem leftRadical_eq_rightRadical_of_isSymmetric (L : BilinModuleCat R W)
    (hL : L.IsSymmetric) : L.leftRadical = L.rightRadical := by --[
  exact congrArg LinearMap.ker (L.rightAdjoint_eq_adjoint_of_isSymmetric hL).symm
--]

/-- For a symmetric form left and right separation are the same condition. -/
theorem isLeftNondegenerate_iff_isRightNondegenerate_of_isSymmetric (L : BilinModuleCat R W)
    (hL : L.IsSymmetric) : L.IsLeftNondegenerate ↔ L.IsRightNondegenerate := by --[
  rw [isLeftNondegenerate_iff_leftRadical_eq_bot, isRightNondegenerate_iff_rightRadical_eq_bot,
    L.leftRadical_eq_rightRadical_of_isSymmetric hL]
--]

/-- For a symmetric form, left separation is equivalent to nondegeneracy. -/
theorem isNondegenerate_iff_adjoint_injective_of_isSymmetric
    (L : BilinModuleCat R W) (hL : L.IsSymmetric) :
    L.IsNondegenerate ↔ Function.Injective L.adjoint := by
  constructor
  · intro h
    exact L.isLeftNondegenerate_iff_adjoint_injective.mp h.1
  · intro h
    have hleft : L.IsLeftNondegenerate :=
      L.isLeftNondegenerate_iff_adjoint_injective.mpr h
    refine ⟨hleft, L.isRightNondegenerate_iff_rightAdjoint_injective.mpr ?_⟩
    intro y z hyz
    apply h
    apply LinearMap.ext
    intro x
    have hxy := DFunLike.congr_fun hyz x
    change L.pairing x y = L.pairing x z at hxy
    change L.pairing y x = L.pairing z x
    simpa only [hL y x, hL z x] using hxy

/-- The left correlation map is an isomorphism. -/
def IsLeftPerfect (L : BilinModuleCat R W) : Prop :=
  Function.Bijective L.adjoint

/-- The right correlation map is an isomorphism. -/
def IsRightPerfect (L : BilinModuleCat R W) : Prop :=
  Function.Bijective L.rightAdjoint

/-- A pairing is perfect when both correlation maps are isomorphisms. -/
def IsPerfect (L : BilinModuleCat R W) : Prop :=
  L.IsLeftPerfect ∧ L.IsRightPerfect

/-- For a symmetric form, one correlation isomorphism implies perfectness. -/
theorem isPerfect_iff_adjoint_bijective_of_isSymmetric
    (L : BilinModuleCat R W) (hL : L.IsSymmetric) :
    L.IsPerfect ↔ Function.Bijective L.adjoint := by
  have hright : L.rightAdjoint = L.adjoint := by
    ext x y
    exact hL y x
  rw [IsPerfect, IsLeftPerfect, IsRightPerfect, hright]
  simp

/-- A perfect form is nondegenerate. -/
theorem isNondegenerate_of_isPerfect (L : BilinModuleCat R W)
    (hL : L.IsPerfect) : L.IsNondegenerate :=
  ⟨L.isLeftNondegenerate_iff_adjoint_injective.mpr hL.1.1,
    L.isRightNondegenerate_iff_rightAdjoint_injective.mpr hL.2.1⟩

end BilinModuleCat

/-- The forgetful functor to `R`-modules. -/
def forget : BilinModuleCat R W ⥤ ModuleCat R where
  obj := BilinModuleCat.carrierObj
  map := fun f ↦ ModuleCat.ofHom (BilinModuleCat.underlyingMap f)
  map_id _ := rfl
  map_comp _ _ := rfl

/-- Symmetric objects in the fixed-value bilinear-module category. -/
def isSymmetricBilinModule : ObjectProperty (BilinModuleCat R W) :=
  fun L ↦ L.IsSymmetric

/-- Fixed-value symmetric bilinear modules. -/
abbrev SymBilinModuleCat := (isSymmetricBilinModule R W).FullSubcategory

/-- Skew-symmetric objects in the fixed-value bilinear-module category. -/
def isSkewSymmetricBilinModule : ObjectProperty (BilinModuleCat R W) :=
  fun L ↦ L.IsSkewSymmetric

/-- Fixed-value skew-symmetric bilinear modules. -/
abbrev SkewBilinModuleCat := (isSkewSymmetricBilinModule R W).FullSubcategory

/-- Alternating objects in the fixed-value bilinear-module category. -/
def isAlternatingBilinModule : ObjectProperty (BilinModuleCat R W) :=
  fun L ↦ L.IsAlternating

/-- Fixed-value alternating bilinear modules. -/
abbrev AltBilinModuleCat := (isAlternatingBilinModule R W).FullSubcategory

/-- Symmetric forms with zero radical. -/
def isRadicalFreeSymBilinModule : ObjectProperty (BilinModuleCat R W) :=
  fun L ↦ L.IsSymmetric ∧ L.IsNondegenerate

/-- Fixed-value radical-free symmetric bilinear modules. -/
abbrev RadicalFreeSymBilinModuleCat :=
  (isRadicalFreeSymBilinModule R W).FullSubcategory

/-- Symmetric forms whose adjoint map is bijective. -/
def isPerfectSymBilinModule : ObjectProperty (BilinModuleCat R W) :=
  fun L ↦ L.IsSymmetric ∧ L.IsPerfect

/-- Fixed-value perfect symmetric bilinear modules. -/
abbrev PerfectSymBilinModuleCat :=
  (isPerfectSymBilinModule R W).FullSubcategory

/-- The inclusion from alternating forms to skew-symmetric forms. -/
def alternatingToSkew : AltBilinModuleCat R W ⥤ SkewBilinModuleCat R W where
  obj L := ⟨L.obj, L.obj.isSkewSymmetric_of_isAlternating L.property⟩
  map f := ObjectProperty.homMk f.hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- The inclusion from radical-free symmetric forms to symmetric forms. -/
def radicalFreeToSymmetric :
    RadicalFreeSymBilinModuleCat R W ⥤ SymBilinModuleCat R W where
  obj L := ⟨L.obj, L.property.1⟩
  map f := ObjectProperty.homMk f.hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- The inclusion from perfect symmetric forms to radical-free symmetric forms. -/
def perfectToRadicalFree :
    PerfectSymBilinModuleCat R W ⥤ RadicalFreeSymBilinModuleCat R W where
  obj L := ⟨L.obj, ⟨L.property.1,
    L.obj.isNondegenerate_of_isPerfect L.property.2⟩⟩
  map f := ObjectProperty.homMk f.hom
  map_id _ := rfl
  map_comp _ _ := rfl

end LeanCategories.Modules.Bilinear.Valued
