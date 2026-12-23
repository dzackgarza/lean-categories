module

public import LeanCategories.Lattices.Valued.FoldingEnriquesLattice
public import LeanCategories.Lattices.Valued.IsotropicReductionBaseChange
public import LeanCategories.Lattices.Valued.OrthogonalGroup

/-! # The AEGS isotropic quotient and induced involution -/


@[expose] public section

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued
open LeanCategories.Algebra

namespace LeanCategories.Lattices.Valued

theorem tdpU2Gram_det : tdpU2Gram.det = 4 := by
  have hu : hyperbolicPlaneGramMatrix.det = -1 := by
    rw [Matrix.det_fin_two]
    norm_num [hyperbolicPlaneGramMatrix, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one]
  rw [tdpU2Gram, Matrix.det_fromBlocks_zero₁₂, Matrix.det_smul, hu]
  norm_num [hu]

theorem tdpE8Gram_det : tdpE8Gram.det = 1 := by
  rw [tdpE8Gram, Matrix.det_fromBlocks_zero₁₂, e8GramMatrix_det]
  norm_num

theorem tdpBlockGram_det : tdpBlockGram.det = 4 := by
  rw [tdpBlockGram, Matrix.det_fromBlocks_zero₁₂, tdpU2Gram_det, tdpE8Gram_det]
  norm_num

theorem tdpLattice_gramMatrix :
    gramMatrix tdpLattice (Pi.basisFun ℤ TdpIndex) = tdpBlockGram :=
  LinearMap.BilinForm.toMatrix'_toBilin' tdpBlockGram

theorem tdp_isFractionFieldPerfect : IsFractionFieldPerfect ℤ tdpLattice := by
  letI : Module.Finite ℤ tdpLattice.obj.carrier :=
    inferInstanceAs (Module.Finite ℤ (TdpIndex → ℤ))
  rw [isFractionFieldPerfect_iff_determinant_ne_zero ℤ tdpLattice (Pi.basisFun ℤ TdpIndex)]
  simp only [determinant, tdpLattice_gramMatrix, tdpBlockGram_det]
  norm_num

theorem tdp_isNondegenerate : tdpLattice.obj.IsNondegenerate := by
  letI : Module.Finite ℤ tdpLattice.obj.carrier :=
    inferInstanceAs (Module.Finite ℤ (TdpIndex → ℤ))
  rw [tdpLattice.obj.isNondegenerate_iff_adjoint_injective_of_isSymmetric
    tdpLattice.property.2]
  exact adjoint_injective_of_fractionFieldPerfect ℤ tdpLattice tdp_isFractionFieldPerfect


set_option maxHeartbeats 800000 in
theorem isPrimitiveSubmodule_span_pi_single {ι : Type} [DecidableEq ι] (i : ι) :
    IsPrimitiveSubmodule (Submodule.span ℤ ({Pi.single i (1 : ℤ)} : Set (ι → ℤ))) := by
  rw [IsPrimitiveSubmodule, Module.isTorsionFree_iff_smul_eq_zero]
  intro a x hx
  induction x using Submodule.Quotient.induction_on with
  | _ x =>
    by_cases ha : a = 0
    · exact Or.inl ha
    · right
      rw [Submodule.Quotient.mk_eq_zero]
      have hax : a • x ∈ Submodule.span ℤ ({Pi.single i (1 : ℤ)} : Set (ι → ℤ)) := by
        rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_smul]
        exact hx
      rw [Submodule.mem_span_singleton] at hax ⊢
      obtain ⟨c, hc⟩ := hax
      refine ⟨x i, ?_⟩
      funext j
      by_cases hji : j = i
      · subst hji
        simp [Pi.single_eq_same]
      · have hj := congrFun hc j
        simp only [Pi.smul_apply, Pi.single_apply, hji, ↓reduceIte, smul_eq_mul, mul_zero] at hj
        have hxj : x j = 0 := (mul_eq_zero.mp hj.symm).resolve_left ha
        simp [hji, hxj]

noncomputable def tdpCuspVector : tdpLattice.obj.carrier :=
  Pi.single (Sum.inl (Sum.inr (0 : Fin 2))) (1 : ℤ)

theorem tdpCuspVector_isotropic : tdpLattice.obj.pairing tdpCuspVector tdpCuspVector = 0 := by
  change Matrix.toBilin' tdpBlockGram tdpCuspVector tdpCuspVector = 0
  rw [show tdpCuspVector = Pi.single (Sum.inl (Sum.inr (0 : Fin 2))) (1 : ℤ) from rfl,
    Matrix.toBilin'_single, tdpBlockGram_inl_inl, tdpU2Gram_inr_inr]
  norm_num [hyperbolicPlaneGramMatrix]

theorem tdpCuspLine_primitive :
    IsPrimitiveSubmodule (isotropicLine (L := tdpLattice) tdpCuspVector) :=
  isPrimitiveSubmodule_span_pi_single (Sum.inl (Sum.inr (0 : Fin 2)))

noncomputable def tdpCuspReductionData : IsotropicReductionData tdpLattice where
  submodule := isotropicLine (L := tdpLattice) tdpCuspVector
  isotropic := by
    intro x hx
    rw [BilinModuleCat.mem_orthogonalSubmodule_iff]
    intro y hy
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hx
    obtain ⟨b, rfl⟩ := Submodule.mem_span_singleton.mp hy
    rw [BilinModuleCat.pairing_smul_left, BilinModuleCat.pairing_smul_right,
      tdpCuspVector_isotropic, smul_zero, smul_zero]
  primitive := tdpCuspLine_primitive
  nondegenerate := tdp_isNondegenerate
  finite := by change Module.Finite ℤ (TdpIndex → ℤ); infer_instance

noncomputable def tdpBarBilin : BilinModuleCat ℤ ℤ :=
  tdpCuspReductionData.reduction tdpLattice.property.2

theorem tdpBar_free : Module.Free ℤ tdpBarBilin.carrier := by
  haveI hL : Module.Finite ℤ tdpLattice.obj.carrier := by
    change Module.Finite ℤ (TdpIndex → ℤ)
    infer_instance
  change Module.Free ℤ (↥(isotropicLinePerp (L := tdpLattice) tdpCuspVector) ⧸
    isotropicLineKernel (L := tdpLattice) tdpCuspVector)
  exact moduleFree_isotropicLineQuotient (L := tdpLattice) tdpCuspVector tdpCuspLine_primitive

theorem tdpBar_finite : Module.Finite ℤ tdpBarBilin.carrier := by
  haveI hL : Module.Finite ℤ tdpLattice.obj.carrier := by
    change Module.Finite ℤ (TdpIndex → ℤ)
    infer_instance
  change Module.Finite ℤ (↥(tdpCuspReductionData.perp) ⧸ tdpCuspReductionData.kernel)
  haveI hperp : Module.Finite ℤ ↥(tdpCuspReductionData.perp) :=
    Module.Finite.of_injective (Submodule.subtype _) Subtype.val_injective
  infer_instance

noncomputable def tdpBarLattice : IntegralLatticeCat ℤ := by
  haveI : Module.Free ℤ tdpBarBilin.carrier := tdpBar_free
  exact ⟨tdpBarBilin, Module.Projective.of_free,
    tdpCuspReductionData.reduction_isSymmetric tdpLattice.property.2⟩

noncomputable def tdpBarFiniteLattice : FiniteProjectiveLatticeCat ℤ ℤ :=
  ⟨tdpBarLattice, tdpBar_finite⟩


abbrev TdbarIndex : Type := Fin 2 ⊕ (Fin 8 ⊕ Fin 8)

abbrev TdpBarCarrier : Type := ↥tdpCuspReductionData.perp ⧸ tdpCuspReductionData.kernel

noncomputable def tdpBarGram : Matrix TdbarIndex TdbarIndex ℤ :=
  Matrix.fromBlocks hyperbolicPlaneGramMatrix 0 0 tdpE8Gram

theorem toBilin'_fromBlocks_elim {ι κ : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype κ] [DecidableEq κ] (A : Matrix ι ι ℤ) (B : Matrix κ κ ℤ)
    (x z : ι → ℤ) (w y : κ → ℤ) :
    Matrix.toBilin' (Matrix.fromBlocks A 0 0 B) (Sum.elim x w) (Sum.elim z y) =
      Matrix.toBilin' A x z + Matrix.toBilin' B w y := by
  simp [Matrix.toBilin'_apply, Fintype.sum_sum_type, Matrix.fromBlocks_apply₁₁,
    Matrix.fromBlocks_apply₁₂, Matrix.fromBlocks_apply₂₁, Matrix.fromBlocks_apply₂₂]

theorem sum_elim_eta {ι κ : Type*} (x : ι ⊕ κ → ℤ) :
    x = Sum.elim (fun a => x (Sum.inl a)) (fun b => x (Sum.inr b)) := by
  funext i; rcases i with a | b <;> rfl

def tdpCuspSource (x : TdbarIndex → ℤ) : TdpIndex → ℤ :=
  Sum.elim (fun c => Sum.elim (fun a => x (Sum.inl a)) (fun _ => 0) c) (fun j => x (Sum.inr j))

abbrev tdpCuspElem (x : TdbarIndex → ℤ) : tdpLattice.obj.carrier := tdpCuspSource x

@[simp] theorem tdpCuspSource_inl_inl (x : TdbarIndex → ℤ) (a : Fin 2) :
    tdpCuspSource x (Sum.inl (Sum.inl a)) = x (Sum.inl a) := rfl

@[simp] theorem tdpCuspSource_inl_inr (x : TdbarIndex → ℤ) (b : Fin 2) :
    tdpCuspSource x (Sum.inl (Sum.inr b)) = 0 := rfl

@[simp] theorem tdpCuspSource_inr (x : TdbarIndex → ℤ) (j : Fin 8 ⊕ Fin 8) :
    tdpCuspSource x (Sum.inr j) = x (Sum.inr j) := rfl

theorem tdpCuspVector_eq_elim :
    tdpCuspVector = Sum.elim (Sum.elim (fun _ => (0 : ℤ)) (Pi.single 0 (1 : ℤ)))
      (fun _ => 0) := by
  funext c
  rcases c with (a | b) | j
  · rfl
  · fin_cases b <;> rfl
  · rfl

theorem tdpCuspElem_pairing_cuspVector (x : TdbarIndex → ℤ) :
    tdpLattice.obj.pairing (tdpCuspElem x) tdpCuspVector = 0 := by
  change Matrix.toBilin' tdpBlockGram (tdpCuspSource x) tdpCuspVector = 0
  rw [tdpCuspVector_eq_elim]
  rw [show tdpCuspSource x =
    Sum.elim (Sum.elim (fun a => x (Sum.inl a)) (fun _ => 0)) (fun j => x (Sum.inr j)) from rfl]
  rw [tdpBlockGram, toBilin'_fromBlocks_elim, tdpU2Gram, toBilin'_fromBlocks_elim]
  simp [tdpE8Gram, hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply]

theorem tdpCuspElem_mem_perp (x : TdbarIndex → ℤ) :
    tdpCuspElem x ∈ tdpCuspReductionData.perp := by
  refine (BilinModuleCat.mem_orthogonalSubmodule_iff tdpLattice.obj _ _).mpr ?_
  intro p hp
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hp
  have hsm : tdpLattice.obj.bilinMap (a • tdpCuspVector)
      = a • tdpLattice.obj.bilinMap tdpCuspVector :=
    LinearMap.map_smul (tdpLattice.obj.adjoint) a tdpCuspVector
  have hzero : tdpLattice.obj.pairing tdpCuspVector (tdpCuspElem x) = 0 := by
    rw [show tdpLattice.obj.pairing tdpCuspVector (tdpCuspElem x)
      = tdpLattice.obj.pairing (tdpCuspElem x) tdpCuspVector from tdpLattice.property.2 _ _,
      tdpCuspElem_pairing_cuspVector]
  show (tdpLattice.obj.bilinMap (a • tdpCuspVector)) (tdpCuspElem x) = 0
  rw [hsm, LinearMap.smul_apply]
  show a • tdpLattice.obj.pairing tdpCuspVector (tdpCuspElem x) = 0
  rw [hzero, smul_zero]

theorem tdpCuspElem_pairing (x y : TdbarIndex → ℤ) :
    tdpLattice.obj.pairing (tdpCuspElem x) (tdpCuspElem y) =
      Matrix.toBilin' tdpBarGram x y := by
  have hx : x = Sum.elim (fun a => x (Sum.inl a)) (fun j => x (Sum.inr j)) := sum_elim_eta x
  have hy : y = Sum.elim (fun a => y (Sum.inl a)) (fun j => y (Sum.inr j)) := sum_elim_eta y
  rw [hx, hy]
  change Matrix.toBilin' tdpBlockGram
      (Sum.elim (Sum.elim (fun a => x (Sum.inl a)) (fun _ => 0))
        (fun j => x (Sum.inr (show Fin 8 ⊕ Fin 8 from j))))
      (Sum.elim (Sum.elim (fun a => y (Sum.inl a)) (fun _ => 0))
        (fun j => y (Sum.inr (show Fin 8 ⊕ Fin 8 from j)))) =
    Matrix.toBilin' tdpBarGram (Sum.elim (fun a => x (Sum.inl a)) (fun j => x (Sum.inr j)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun j => y (Sum.inr j)))
  rw [tdpBlockGram, toBilin'_fromBlocks_elim, tdpU2Gram, toBilin'_fromBlocks_elim,
    tdpBarGram, toBilin'_fromBlocks_elim]
  simp [tdpE8Gram, hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply]

noncomputable def tdpCuspClass (x : TdbarIndex → ℤ) : TdpBarCarrier :=
  Submodule.Quotient.mk ⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩

@[simp] theorem tdpCuspClass_pairing (x y : TdbarIndex → ℤ) :
    tdpBarBilin.pairing (tdpCuspClass x) (tdpCuspClass y) = Matrix.toBilin' tdpBarGram x y :=
  tdpCuspElem_pairing x y

theorem tdpCuspClass_add (x y : TdbarIndex → ℤ) :
    tdpCuspClass x + tdpCuspClass y = tdpCuspClass (x + y) := by
  have hsub : (⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩ : ↥tdpCuspReductionData.perp)
      + ⟨tdpCuspElem y, tdpCuspElem_mem_perp y⟩
      = ⟨tdpCuspElem (x + y), tdpCuspElem_mem_perp (x + y)⟩ := by
    apply Subtype.ext
    funext c
    rcases c with (a | b) | j <;> rfl
  show Submodule.Quotient.mk (p := tdpCuspReductionData.kernel) _ + Submodule.Quotient.mk _ =
    Submodule.Quotient.mk _
  rw [← Submodule.Quotient.mk_add, hsub]


def tdpCuspRetainedCoordinates (x : TdpIndex → ℤ) : TdbarIndex → ℤ :=
  Sum.elim (fun a => x (Sum.inl (Sum.inl a))) (fun j => x (Sum.inr j))

@[simp] theorem tdpCuspRetainedCoordinates_source (x : TdbarIndex → ℤ) :
    tdpCuspRetainedCoordinates (tdpCuspSource x) = x := by
  funext i
  rcases i with a | j <;> rfl

theorem tdpCuspSource_injective : Function.Injective tdpCuspSource := by
  intro x y hxy
  have h := congrArg tdpCuspRetainedCoordinates hxy
  simpa only [tdpCuspRetainedCoordinates_source] using h

theorem tdpCuspClass_injective : Function.Injective tdpCuspClass := by
  intro x y hxy
  apply tdpCuspSource_injective
  change (Submodule.Quotient.mk (p := tdpCuspReductionData.kernel)
    ⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩) = Submodule.Quotient.mk
      ⟨tdpCuspElem y, tdpCuspElem_mem_perp y⟩ at hxy
  rw [Submodule.Quotient.eq, IsotropicReductionData.mem_kernel_iff] at hxy
  change tdpCuspElem x - tdpCuspElem y ∈ isotropicLine (L := tdpLattice) tdpCuspVector at hxy
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hxy
  have hc := congrFun ha (Sum.inl (Sum.inr (0 : Fin 2)))
  have hleft : (a • tdpCuspVector) (Sum.inl (Sum.inr (0 : Fin 2))) = a := by
    change a * (1 : ℤ) = a
    exact mul_one a
  have hright : (tdpCuspSource x - tdpCuspSource y) (Sum.inl (Sum.inr (0 : Fin 2))) = 0 := by
    change (0 : ℤ) - 0 = 0
    exact sub_zero 0
  have ha0 : a = 0 := hleft.symm.trans (hc.trans hright)
  have hzero : (0 : ℤ) • tdpCuspVector = 0 := by
    funext c
    change 0 * tdpCuspVector c = 0
    exact zero_mul (tdpCuspVector c)
  rw [ha0] at ha
  have hd : tdpCuspSource x - tdpCuspSource y = (0 : ℤ) • tdpCuspVector := ha.symm
  exact sub_eq_zero.mp (hd.trans hzero)

theorem tdpCuspVector_pairing (x : TdpIndex → ℤ) :
    tdpLattice.obj.pairing tdpCuspVector x =
      2 * x (Sum.inl (Sum.inr (1 : Fin 2))) := by
  change Matrix.toBilin' tdpBlockGram tdpCuspVector x = _
  rw [tdpCuspVector_eq_elim, sum_elim_eta x, sum_elim_eta (fun a => x (Sum.inl a)),
    tdpBlockGram, toBilin'_fromBlocks_elim, tdpU2Gram, toBilin'_fromBlocks_elim]
  simp [hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

theorem tdpCusp_mem_perp_second_eq_zero (x : ↥tdpCuspReductionData.perp) :
    x.1 (Sum.inl (Sum.inr (1 : Fin 2))) = 0 := by
  have hx := (BilinModuleCat.mem_orthogonalSubmodule_iff tdpLattice.obj
    (isotropicLine (L := tdpLattice) tdpCuspVector) x.1).mp x.2
      tdpCuspVector (Submodule.mem_span_singleton_self _)
  change tdpLattice.obj.pairing tdpCuspVector x.1 = 0 at hx
  have hx2 : 2 * x.1 (Sum.inl (Sum.inr (1 : Fin 2))) = 0 :=
    (tdpCuspVector_pairing x.1).symm.trans hx
  exact (mul_eq_zero.mp hx2).resolve_left (by norm_num)

theorem tdpCuspClass_retainedCoordinates_mk (x : ↥tdpCuspReductionData.perp) :
    tdpCuspClass (tdpCuspRetainedCoordinates x.1) = Submodule.Quotient.mk x := by
  apply (Submodule.Quotient.eq tdpCuspReductionData.kernel).mpr
  rw [IsotropicReductionData.mem_kernel_iff]
  change tdpCuspElem (tdpCuspRetainedCoordinates x.1) - x.1 ∈
    isotropicLine (L := tdpLattice) tdpCuspVector
  apply Submodule.mem_span_singleton.mpr
  refine ⟨-x.1 (Sum.inl (Sum.inr (0 : Fin 2))), ?_⟩
  have hx0 := tdpCusp_mem_perp_second_eq_zero x
  funext c
  rcases c with (a | b) | j
  · change (-x.1 (Sum.inl (Sum.inr (0 : Fin 2)))) * (0 : ℤ) =
      x.1 (Sum.inl (Sum.inl a)) - x.1 (Sum.inl (Sum.inl a))
    simp
  · fin_cases b
    · change (-x.1 (Sum.inl (Sum.inr (0 : Fin 2)))) * (1 : ℤ) =
        0 - x.1 (Sum.inl (Sum.inr (0 : Fin 2)))
      simp
    · change (-x.1 (Sum.inl (Sum.inr (0 : Fin 2)))) * (0 : ℤ) =
        0 - x.1 (Sum.inl (Sum.inr (1 : Fin 2)))
      rw [hx0]
      simp
  · change (-x.1 (Sum.inl (Sum.inr (0 : Fin 2)))) * (0 : ℤ) =
      x.1 (Sum.inr j) - x.1 (Sum.inr j)
    simp

theorem tdpCuspClass_surjective : Function.Surjective tdpCuspClass := by
  intro q
  induction q using Submodule.Quotient.induction_on with
  | _ x => exact ⟨tdpCuspRetainedCoordinates x.1, tdpCuspClass_retainedCoordinates_mk x⟩

theorem tdpCuspClass_bijective : Function.Bijective tdpCuspClass :=
  ⟨tdpCuspClass_injective, tdpCuspClass_surjective⟩

noncomputable def tdpCuspClassEquiv : (TdbarIndex → ℤ) ≃ TdpBarCarrier :=
  Equiv.ofBijective tdpCuspClass tdpCuspClass_bijective

@[simp] theorem tdpCuspClassEquiv_apply (x : TdbarIndex → ℤ) :
    tdpCuspClassEquiv x = tdpCuspClass x := rfl

theorem tdpCuspClassEquiv_pairing (x y : TdbarIndex → ℤ) :
    tdpBarBilin.pairing (tdpCuspClassEquiv x) (tdpCuspClassEquiv y) =
      Matrix.toBilin' tdpBarGram x y :=
  tdpCuspClass_pairing x y


noncomputable def tdpBarClass (x : TdbarIndex → ℤ) : tdpBarFiniteLattice.obj.obj.carrier :=
  show tdpBarFiniteLattice.obj.obj.carrier from tdpCuspClass x

@[simp] theorem tdpBarClass_pairing (x y : TdbarIndex → ℤ) :
    tdpBarFiniteLattice.obj.obj.pairing (tdpBarClass x) (tdpBarClass y) =
      Matrix.toBilin' tdpBarGram x y :=
  tdpCuspClass_pairing x y

theorem tdpBarClass_add (x y : TdbarIndex → ℤ) :
    tdpBarClass x + tdpBarClass y = tdpBarClass (x + y) :=
  tdpCuspClass_add x y


def tdpBarSwap (x : TdbarIndex → ℤ) : TdbarIndex → ℤ :=
  Sum.elim (fun a => x (Sum.inl a))
    (Sum.elim (fun j => -x (Sum.inr (Sum.inr j))) (fun j => -x (Sum.inr (Sum.inl j))))

theorem tdpSwapSign_tdpCuspVector : tdpSwapSign tdpCuspVector = tdpCuspVector := by
  funext c
  rcases c with (a | a) | (j | j) <;> simp [tdpCuspVector, tdpSwapSign, Pi.single_apply]

noncomputable def tdpIsometryL : OrthogonalGroup tdpLattice :=
  ⟨tdpSwapSignEquiv, tdpSwapSign_pairing⟩

theorem tdpIsometryL_mul_self : tdpIsometryL * tdpIsometryL = 1 := by
  apply Subtype.ext
  ext x
  change tdpSwapSign (tdpSwapSign x) = x
  exact tdpSwapSign_involutive x

theorem tdpIsometry_mem_cuspStabilizer :
    tdpIsometryL ∈ tdpCuspReductionData.isotropicStabilizer := by
  refine (IsotropicReductionData.mem_isotropicStabilizer_iff tdpCuspReductionData tdpIsometryL).mpr ?_
  show (Submodule.span ℤ {tdpCuspVector}).map
      ((tdpIsometryL.1 : ↥tdpLattice.obj.carrier ≃ₗ[ℤ] ↥tdpLattice.obj.carrier) :
        ↥tdpLattice.obj.carrier →ₗ[ℤ] ↥tdpLattice.obj.carrier)
    = Submodule.span ℤ {tdpCuspVector}
  rw [Submodule.map_span]
  congr 1
  ext y
  simp only [Set.mem_image, Set.mem_singleton_iff]
  constructor
  · rintro ⟨z, rfl, hzy⟩
    rw [← hzy]
    exact tdpSwapSign_tdpCuspVector
  · rintro rfl
    exact ⟨tdpCuspVector, rfl, tdpSwapSign_tdpCuspVector⟩

noncomputable def tdpBarInvolution : BilinModuleCat.OrthogonalGroup tdpBarBilin :=
  tdpCuspReductionData.reductionIsometry tdpLattice.property.2
    ⟨tdpIsometryL, tdpIsometry_mem_cuspStabilizer⟩

noncomputable abbrev tdpBarInvolutionL : OrthogonalGroup tdpBarLattice := tdpBarInvolution

noncomputable abbrev tdpBarInvolutionF : OrthogonalGroup tdpBarFiniteLattice.obj := tdpBarInvolution

theorem tdpSwapSign_cuspElem (x : TdbarIndex → ℤ) :
    tdpSwapSign (tdpCuspElem x) = tdpCuspElem (tdpBarSwap x) := by
  funext c
  rcases c with (a | a) | (j | j) <;> rfl

@[simp] theorem tdpBarInvolution_cuspClass (x : TdbarIndex → ℤ) :
    tdpBarInvolution.1 (tdpCuspClass x) = tdpCuspClass (tdpBarSwap x) := by
  change tdpCuspReductionData.quotientEquiv tdpLattice.property.2
    tdpIsometry_mem_cuspStabilizer (Submodule.Quotient.mk ⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩)
    = _
  rw [IsotropicReductionData.quotientEquiv_mk]
  congr 2

@[simp] theorem tdpBarInvolution_classF (x : TdbarIndex → ℤ) :
    (show tdpBarFiniteLattice.obj.obj.carrier from tdpBarInvolutionF.1 (tdpBarClass x))
      = tdpBarClass (tdpBarSwap x) :=
  tdpBarInvolution_cuspClass x

theorem tdpBarInvolution_mul_self : tdpBarInvolution * tdpBarInvolution = 1 := by
  let g : tdpCuspReductionData.isotropicStabilizer :=
    ⟨tdpIsometryL, tdpIsometry_mem_cuspStabilizer⟩
  have hg : g * g = 1 := Subtype.ext tdpIsometryL_mul_self
  have h := congrArg (tdpCuspReductionData.reductionIsometry tdpLattice.property.2) hg
  show (tdpCuspReductionData.reductionIsometry tdpLattice.property.2 g)
      * (tdpCuspReductionData.reductionIsometry tdpLattice.property.2 g) = 1
  rw [← map_mul, hg, map_one]

theorem tdpBarInvolutionF_mul_self : tdpBarInvolutionF * tdpBarInvolutionF = 1 :=
  tdpBarInvolution_mul_self

theorem tdpBarInvolutionF_apply_apply (x : tdpBarFiniteLattice.obj.obj.carrier) :
    tdpBarInvolutionF.1 (tdpBarInvolutionF.1 x) = x := by
  have h : (tdpBarInvolutionF * tdpBarInvolutionF).1 x = x := by
    rw [tdpBarInvolutionF_mul_self]
    rfl
  exact h

theorem tdpBarInvolution_apply_apply (x : TdpBarCarrier) :
    tdpBarInvolution.1 (tdpBarInvolution.1 x) = x := by
  have h : (tdpBarInvolution * tdpBarInvolution).1 x = x := by
    rw [tdpBarInvolution_mul_self]
    rfl
  exact h



end LeanCategories.Lattices.Valued
