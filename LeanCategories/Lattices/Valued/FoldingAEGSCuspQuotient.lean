module

public import LeanCategories.Lattices.Valued.FoldingAEGSExample
public import LeanCategories.Lattices.Valued.IsotropicReductionBaseChange
public import LeanCategories.Lattices.Valued.FoldingNegativeFourRoots
public import LeanCategories.Algebra.CoxeterGraphData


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


def aegsTenOfNine (i : Fin 9) : Fin 10 := ![2, 1, 3, 4, 5, 6, 7, 8, 0] i

def aegsLeftHalf (x : Fin 2 ⊕ Fin 8 → ℤ) : TdbarIndex → ℤ :=
  Sum.elim (fun a => x (Sum.inl a))
    (fun j => Sum.elim (fun k => x (Sum.inr k)) (fun _ => 0) j)

def aegsOppositeRoot (x : Fin 2 ⊕ Fin 8 → ℤ) : TdbarIndex → ℤ :=
  Sum.elim (fun a => x (Sum.inl a))
    (fun j => Sum.elim (fun _ => 0) (fun k => -x (Sum.inr k)) j)

def aegsLeftRoot (i : Fin 9) : TdbarIndex → ℤ := aegsLeftHalf (e10Root (aegsTenOfNine i))

def aegsRightRoot (i : Fin 9) : TdbarIndex → ℤ :=
  aegsOppositeRoot (e10Root (aegsTenOfNine i.rev))

def aegsCentralRoot : TdbarIndex → ℤ := aegsLeftHalf (e10Root 9)

abbrev AegsAmbientIndex : Type := Fin 9 ⊕ (Fin 1 ⊕ Fin 9)

noncomputable def aegsAmbientRoot (i : AegsAmbientIndex) :
    tdpBarFiniteLattice.obj.obj.carrier :=
  tdpBarClass (match i with
    | Sum.inl j => aegsLeftRoot j
    | Sum.inr (Sum.inl _) => aegsCentralRoot
    | Sum.inr (Sum.inr j) => aegsRightRoot j)

noncomputable def aegsAlphaTen : tdpBarFiniteLattice.obj.obj.carrier :=
  aegsAmbientRoot (Sum.inr (Sum.inl 0))

noncomputable def aegsAlphaNinePlusEleven : tdpBarFiniteLattice.obj.obj.carrier :=
  aegsAmbientRoot (Sum.inl 8) + aegsAmbientRoot (Sum.inr (Sum.inr 0))

theorem aegsBarInvolution_left (i : Fin 9) :
    tdpBarInvolutionF.1 (aegsAmbientRoot (Sum.inl i)) =
      aegsAmbientRoot (Sum.inr (Sum.inr i.rev)) := by
  change (show tdpBarFiniteLattice.obj.obj.carrier from
      tdpBarInvolutionF.1 (tdpBarClass (aegsLeftRoot i))) = tdpBarClass (aegsRightRoot i.rev)
  rw [tdpBarInvolution_classF]
  congr 1
  show tdpBarSwap (aegsLeftHalf (e10Root (aegsTenOfNine i))) =
    aegsOppositeRoot (e10Root (aegsTenOfNine i.rev.rev))
  rw [Fin.rev_rev]
  funext c
  rcases c with a | (j | j) <;> rfl

theorem aegsBarInvolution_right (i : Fin 9) :
    tdpBarInvolutionF.1 (aegsAmbientRoot (Sum.inr (Sum.inr i))) =
      aegsAmbientRoot (Sum.inl i.rev) := by
  have hJ : tdpBarInvolutionF.1 (aegsAmbientRoot (Sum.inl i.rev))
      = aegsAmbientRoot (Sum.inr (Sum.inr i)) := by
    rw [aegsBarInvolution_left i.rev, Fin.rev_rev]
  rw [← hJ]
  exact tdpBarInvolutionF_apply_apply _

theorem aegsCentralRoot_inr_inl (j : Fin 8) : aegsCentralRoot (Sum.inr (Sum.inl j)) = 0 := by
  fin_cases j <;> rfl

theorem aegsCentralRoot_inr_inr (j : Fin 8) : aegsCentralRoot (Sum.inr (Sum.inr j)) = 0 := rfl

theorem aegsBarInvolution_alphaTen : tdpBarInvolutionF.1 aegsAlphaTen = aegsAlphaTen := by
  change (show tdpBarFiniteLattice.obj.obj.carrier from
      tdpBarInvolutionF.1 (tdpBarClass aegsCentralRoot)) = tdpBarClass aegsCentralRoot
  rw [tdpBarInvolution_classF]
  congr 1
  funext c
  rcases c with a | (j | j)
  · rfl
  · rw [show tdpBarSwap aegsCentralRoot (Sum.inr (Sum.inl j))
        = -aegsCentralRoot (Sum.inr (Sum.inr j)) from rfl,
      aegsCentralRoot_inr_inr, aegsCentralRoot_inr_inl]; rfl
  · rw [show tdpBarSwap aegsCentralRoot (Sum.inr (Sum.inr j))
        = -aegsCentralRoot (Sum.inr (Sum.inl j)) from rfl,
      aegsCentralRoot_inr_inl, aegsCentralRoot_inr_inr]; rfl


noncomputable def aegsHalfGram : Matrix (Fin 2 ⊕ Fin 8) (Fin 2 ⊕ Fin 8) ℤ :=
  Matrix.fromBlocks hyperbolicPlaneGramMatrix 0 0 e8GramMatrix

theorem aegsHalfGram_inl_inl (a b : Fin 2) :
    aegsHalfGram (Sum.inl a) (Sum.inl b) = hyperbolicPlaneGramMatrix a b := by
  rw [aegsHalfGram, Matrix.fromBlocks_apply₁₁]

theorem aegsHalfGram_inl_inr (a : Fin 2) (b : Fin 8) :
    aegsHalfGram (Sum.inl a) (Sum.inr b) = 0 := by
  rw [aegsHalfGram, Matrix.fromBlocks_apply₁₂]; rfl

theorem aegsHalfGram_inr_inl (a : Fin 8) (b : Fin 2) :
    aegsHalfGram (Sum.inr a) (Sum.inl b) = 0 := by
  rw [aegsHalfGram, Matrix.fromBlocks_apply₂₁]; rfl

theorem aegsHalfGram_inr_inr (a b : Fin 8) :
    aegsHalfGram (Sum.inr a) (Sum.inr b) = e8GramMatrix a b := by
  rw [aegsHalfGram, Matrix.fromBlocks_apply₂₂]

set_option maxHeartbeats 2000000 in
theorem aegsHalfRoot_pairing (i j : Fin 10) :
    Matrix.toBilin' aegsHalfGram (e10Root i) (e10Root j) = -e10Cartan i j := by
  rw [Matrix.toBilin'_apply]
  simp only [Fintype.sum_sum_type, e10Root, e10RootE, e10RootF, e10RootW, e10Cartan,
    Sum.elim_inl, Sum.elim_inr, aegsHalfGram_inl_inl, aegsHalfGram_inl_inr,
    aegsHalfGram_inr_inl, aegsHalfGram_inr_inr, hyperbolicPlaneGramMatrix, e8GramMatrix_eq,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.of_apply, mul_zero,
    zero_mul, Fin.sum_univ_succ]
  fin_cases i <;> fin_cases j <;> norm_num [Fin.sum_univ_succ]

def aegsUPairing (x y : Fin 2 ⊕ Fin 8 → ℤ) : ℤ :=
  Matrix.toBilin' hyperbolicPlaneGramMatrix (fun a => x (Sum.inl a)) (fun a => y (Sum.inl a))

@[simp] theorem toBilin'_zero_fun_left {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ) (y : n → ℤ) : Matrix.toBilin' M (fun _ => (0 : ℤ)) y = 0 := by
  simp [Matrix.toBilin'_apply]

@[simp] theorem toBilin'_zero_fun_right {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ) (x : n → ℤ) : Matrix.toBilin' M x (fun _ => (0 : ℤ)) = 0 := by
  simp [Matrix.toBilin'_apply]

@[simp] theorem toBilin'_neg_fun_neg_fun {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ) (x y : n → ℤ) :
    Matrix.toBilin' M (fun i => -x i) (fun i => -y i) = Matrix.toBilin' M x y := by
  simp only [Matrix.toBilin'_apply]
  refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
  ring

theorem toBilin'_add_fun_left {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ) (x y z : n → ℤ) :
    Matrix.toBilin' M (x + y) z = Matrix.toBilin' M x z + Matrix.toBilin' M y z := by
  simp only [Matrix.toBilin'_apply, Pi.add_apply, add_mul, Finset.sum_add_distrib]

@[simp] theorem toBilin'_add_fun_right {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℤ) (x y z : n → ℤ) :
    Matrix.toBilin' M x (y + z) = Matrix.toBilin' M x y + Matrix.toBilin' M x z :=
  map_add (Matrix.toBilin' M x) y z ▸ rfl

theorem aegsLeftHalf_pairing (x y : Fin 2 ⊕ Fin 8 → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsLeftHalf x) (aegsLeftHalf y) =
      Matrix.toBilin' aegsHalfGram x y := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun b => x (Sum.inr b)) (fun _ => 0)))
      (Sum.elim (fun a => y (Sum.inl a))
        (Sum.elim (fun b => y (Sum.inr b)) (fun _ => 0))) =
    Matrix.toBilin' aegsHalfGram
      (Sum.elim (fun a => x (Sum.inl a)) (fun b => x (Sum.inr b)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun b => y (Sum.inr b)))
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram, toBilin'_fromBlocks_elim,
    aegsHalfGram, toBilin'_fromBlocks_elim]
  simp

theorem aegsOppositeRoot_pairing (x y : Fin 2 ⊕ Fin 8 → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsOppositeRoot x) (aegsOppositeRoot y) =
      Matrix.toBilin' aegsHalfGram x y := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun _ => 0) (fun b => -x (Sum.inr b))))
      (Sum.elim (fun a => y (Sum.inl a))
        (Sum.elim (fun _ => 0) (fun b => -y (Sum.inr b)))) =
    Matrix.toBilin' aegsHalfGram
      (Sum.elim (fun a => x (Sum.inl a)) (fun b => x (Sum.inr b)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun b => y (Sum.inr b)))
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram, toBilin'_fromBlocks_elim,
    aegsHalfGram, toBilin'_fromBlocks_elim]
  simp

theorem aegsLeftHalf_oppositeRoot_pairing (x y : Fin 2 ⊕ Fin 8 → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsLeftHalf x) (aegsOppositeRoot y) = aegsUPairing x y := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun b => x (Sum.inr b)) (fun _ => 0)))
      (Sum.elim (fun a => y (Sum.inl a))
        (Sum.elim (fun _ => 0) (fun b => -y (Sum.inr b)))) =
    aegsUPairing (Sum.elim (fun a => x (Sum.inl a)) (fun b => x (Sum.inr b)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun b => y (Sum.inr b)))
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram, toBilin'_fromBlocks_elim]
  simp [aegsUPairing]

theorem aegsOppositeRoot_leftHalf_pairing (x y : Fin 2 ⊕ Fin 8 → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsOppositeRoot x) (aegsLeftHalf y) = aegsUPairing x y := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun _ => 0) (fun b => -x (Sum.inr b))))
      (Sum.elim (fun a => y (Sum.inl a))
        (Sum.elim (fun b => y (Sum.inr b)) (fun _ => 0))) =
    aegsUPairing (Sum.elim (fun a => x (Sum.inl a)) (fun b => x (Sum.inr b)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun b => y (Sum.inr b)))
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram, toBilin'_fromBlocks_elim]
  simp [aegsUPairing]

theorem aegsLeftRoot_pairing_left (i j : Fin 9) :
    Matrix.toBilin' tdpBarGram (aegsLeftRoot i) (aegsLeftRoot j) =
      -e10Cartan (aegsTenOfNine i) (aegsTenOfNine j) := by
  unfold aegsLeftRoot
  rw [aegsLeftHalf_pairing, aegsHalfRoot_pairing]

theorem aegsRightRoot_pairing_right (i j : Fin 9) :
    Matrix.toBilin' tdpBarGram (aegsRightRoot i) (aegsRightRoot j) =
      -e10Cartan (aegsTenOfNine i.rev) (aegsTenOfNine j.rev) := by
  unfold aegsRightRoot
  rw [aegsOppositeRoot_pairing, aegsHalfRoot_pairing]

theorem aegsLeftRoot_pairing_right (i j : Fin 9) :
    Matrix.toBilin' tdpBarGram (aegsLeftRoot i) (aegsRightRoot j) =
      aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine j.rev)) := by
  unfold aegsLeftRoot aegsRightRoot
  rw [aegsLeftHalf_oppositeRoot_pairing]

theorem aegsRightRoot_pairing_left (i j : Fin 9) :
    Matrix.toBilin' tdpBarGram (aegsRightRoot i) (aegsLeftRoot j) =
      aegsUPairing (e10Root (aegsTenOfNine i.rev)) (e10Root (aegsTenOfNine j)) := by
  unfold aegsRightRoot aegsLeftRoot
  rw [aegsOppositeRoot_leftHalf_pairing]

theorem tdpBarClass_pairing_comm (x y : TdbarIndex → ℤ) :
    tdpBarFiniteLattice.obj.obj.pairing (tdpBarClass x) (tdpBarClass y)
      = tdpBarFiniteLattice.obj.obj.pairing (tdpBarClass y) (tdpBarClass x) :=
  tdpBarLattice.property.2 _ _

theorem aegsUPairing_comm (x y : Fin 2 ⊕ Fin 8 → ℤ) :
    aegsUPairing x y = aegsUPairing y x := by
  have h := tdpBarClass_pairing_comm (aegsLeftHalf x) (aegsOppositeRoot y)
  rw [tdpBarClass_pairing, tdpBarClass_pairing, aegsLeftHalf_oppositeRoot_pairing,
    aegsOppositeRoot_leftHalf_pairing] at h
  exact h

theorem e10Cartan_self (k : Fin 10) : e10Cartan k k = 2 := by
  fin_cases k <;> rfl

theorem aegsUPairing_self (i : Fin 9) :
    aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine i)) = 0 := by
  fin_cases i <;>
    decide

theorem aegsLeft_ne_involution_left (i : Fin 9) :
    tdpBarInvolutionF.1 (aegsAmbientRoot (Sum.inl i)) ≠ aegsAmbientRoot (Sum.inl i) := by
  intro h
  rw [aegsBarInvolution_left i] at h
  have hp : tdpBarFiniteLattice.obj.obj.pairing (aegsAmbientRoot (Sum.inl i))
        (aegsAmbientRoot (Sum.inr (Sum.inr i.rev)))
      = tdpBarFiniteLattice.obj.obj.pairing (aegsAmbientRoot (Sum.inl i))
        (aegsAmbientRoot (Sum.inl i)) :=
    congrArg (fun z => tdpBarFiniteLattice.obj.obj.pairing
      (aegsAmbientRoot (Sum.inl i)) z) h
  have hL : tdpBarFiniteLattice.obj.obj.pairing (aegsAmbientRoot (Sum.inl i))
        (aegsAmbientRoot (Sum.inr (Sum.inr i.rev)))
      = aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine i)) := by
    rw [show aegsAmbientRoot (Sum.inl i) = tdpBarClass (aegsLeftRoot i) from rfl,
      show aegsAmbientRoot (Sum.inr (Sum.inr i.rev)) = tdpBarClass (aegsRightRoot i.rev) from rfl,
      tdpBarClass_pairing, aegsLeftRoot_pairing_right, Fin.rev_rev]
  have hR : tdpBarFiniteLattice.obj.obj.pairing (aegsAmbientRoot (Sum.inl i))
        (aegsAmbientRoot (Sum.inl i)) = -2 := by
    rw [show aegsAmbientRoot (Sum.inl i) = tdpBarClass (aegsLeftRoot i) from rfl,
      tdpBarClass_pairing, aegsLeftRoot_pairing_left, e10Cartan_self]
  rw [hL, aegsUPairing_self, hR] at hp
  norm_num at hp


abbrev AegsFoldedIndex : Type := Fin 9 ⊕ Fin 1

def aegsFoldedCoordinates (i : AegsFoldedIndex) : TdbarIndex → ℤ :=
  match i with
  | Sum.inl j => aegsLeftRoot j + aegsRightRoot j.rev
  | Sum.inr _ => aegsCentralRoot

noncomputable def aegsFoldedRoot (i : AegsFoldedIndex) :
    tdpBarFiniteLattice.obj.obj.carrier :=
  tdpBarClass (aegsFoldedCoordinates i)

theorem foldedVector_aegsBarInvolution_left (i : Fin 9) :
    foldedVector (L := tdpBarFiniteLattice) tdpBarInvolutionF
      (aegsAmbientRoot (Sum.inl i)) = aegsFoldedRoot (Sum.inl i) := by
  rw [foldedVector_of_not_fixed tdpBarInvolutionF (aegsLeft_ne_involution_left i),
    aegsBarInvolution_left]
  rw [show aegsFoldedRoot (Sum.inl i) = tdpBarClass (aegsLeftRoot i + aegsRightRoot i.rev)
    from by rw [aegsFoldedRoot, show aegsFoldedCoordinates (Sum.inl i)
      = aegsLeftRoot i + aegsRightRoot i.rev from rfl]]
  rw [show aegsAmbientRoot (Sum.inl i) = tdpBarClass (aegsLeftRoot i) from rfl,
    show aegsAmbientRoot (Sum.inr (Sum.inr i.rev)) = tdpBarClass (aegsRightRoot i.rev) from rfl,
    ← tdpBarClass_add]

theorem foldedVector_aegsBarInvolution_central :
    foldedVector (L := tdpBarFiniteLattice) tdpBarInvolutionF aegsAlphaTen =
      aegsFoldedRoot (Sum.inr 0) := by
  rw [foldedVector_of_fixed tdpBarInvolutionF aegsBarInvolution_alphaTen]
  rfl

theorem foldedVector_aegsBarInvolution_right (i : Fin 9) :
    foldedVector (L := tdpBarFiniteLattice) tdpBarInvolutionF
      (aegsAmbientRoot (Sum.inr (Sum.inr i))) = aegsFoldedRoot (Sum.inl i.rev) := by
  have hJ : tdpBarInvolutionF.1 (aegsAmbientRoot (Sum.inl i.rev))
      = aegsAmbientRoot (Sum.inr (Sum.inr i)) := by
    rw [aegsBarInvolution_left i.rev, Fin.rev_rev]
  rw [← hJ, foldedVector_invariant tdpBarInvolutionF tdpBarInvolutionF_mul_self,
    foldedVector_aegsBarInvolution_left]

theorem aegsFoldedRoot_eight : aegsFoldedRoot (Sum.inl 8) = aegsAlphaNinePlusEleven :=
  (tdpBarClass_add _ _).symm

theorem aegsFoldedCoordinates_pairing_black (i j : Fin 9) :
    Matrix.toBilin' tdpBarGram (aegsFoldedCoordinates (Sum.inl i))
      (aegsFoldedCoordinates (Sum.inl j)) =
      2 * (-e10Cartan (aegsTenOfNine i) (aegsTenOfNine j) +
        aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine j))) := by
  show Matrix.toBilin' tdpBarGram (aegsLeftRoot i + aegsRightRoot i.rev)
      (aegsLeftRoot j + aegsRightRoot j.rev) = _
  simp only [toBilin'_add_fun_right, toBilin'_add_fun_left]
  rw [aegsLeftRoot_pairing_left]
  rw [show Matrix.toBilin' tdpBarGram (aegsLeftRoot i) (aegsRightRoot j.rev)
      = aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine j)) from by
    rw [aegsLeftRoot_pairing_right]; simp [Fin.rev_rev]]
  rw [show Matrix.toBilin' tdpBarGram (aegsRightRoot i.rev) (aegsLeftRoot j)
      = aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine j)) from by
    rw [aegsRightRoot_pairing_left]; simp [Fin.rev_rev]]
  rw [show Matrix.toBilin' tdpBarGram (aegsRightRoot i.rev) (aegsRightRoot j.rev)
      = -e10Cartan (aegsTenOfNine i) (aegsTenOfNine j) from by
    rw [aegsRightRoot_pairing_right]; simp [Fin.rev_rev]]
  ring

def aegsEdgeCoeff (i j : Fin 9) : ℤ :=
  -e10Cartan (aegsTenOfNine i) (aegsTenOfNine j) +
    aegsUPairing (e10Root (aegsTenOfNine i)) (e10Root (aegsTenOfNine j))

def aegsCentralCoeff (i : Fin 9) : ℤ :=
  -e10Cartan 9 (aegsTenOfNine i) + aegsUPairing (e10Root 9) (e10Root (aegsTenOfNine i))

theorem aegsEdgeCoeff_self (i : Fin 9) : aegsEdgeCoeff i i = -2 := by
  rw [aegsEdgeCoeff, aegsUPairing_self, e10Cartan_self]
  norm_num

@[simp] theorem aegsFoldedRoot_pairing_black (i j : Fin 9) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inl i)) (aegsFoldedRoot (Sum.inl j))
      = 2 * aegsEdgeCoeff i j := by
  rw [show aegsFoldedRoot (Sum.inl i) = tdpBarClass (aegsFoldedCoordinates (Sum.inl i)) from rfl,
    show aegsFoldedRoot (Sum.inl j) = tdpBarClass (aegsFoldedCoordinates (Sum.inl j)) from rfl,
    tdpBarClass_pairing]
  exact aegsFoldedCoordinates_pairing_black i j

@[simp] theorem aegsFoldedRoot_pairing_central_right (i : Fin 9) (v : Fin 1) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inr v))
      (aegsFoldedRoot (Sum.inl i)) = aegsCentralCoeff i := by
  rw [show aegsFoldedRoot (Sum.inr v) = tdpBarClass aegsCentralRoot from rfl,
    show aegsFoldedRoot (Sum.inl i) = tdpBarClass (aegsFoldedCoordinates (Sum.inl i)) from rfl,
    tdpBarClass_pairing]
  show Matrix.toBilin' tdpBarGram aegsCentralRoot (aegsLeftRoot i + aegsRightRoot i.rev)
    = aegsCentralCoeff i
  rw [toBilin'_add_fun_right,
    show Matrix.toBilin' tdpBarGram aegsCentralRoot (aegsLeftRoot i)
      = -e10Cartan 9 (aegsTenOfNine i) from by
    rw [aegsCentralRoot, aegsLeftRoot, aegsLeftHalf_pairing, aegsHalfRoot_pairing],
    show Matrix.toBilin' tdpBarGram aegsCentralRoot (aegsRightRoot i.rev)
      = aegsUPairing (e10Root 9) (e10Root (aegsTenOfNine i)) from by
    rw [aegsCentralRoot, aegsRightRoot, aegsLeftHalf_oppositeRoot_pairing]; simp [Fin.rev_rev]]
  rw [aegsCentralCoeff]

theorem aegsFoldedRoot_pairing_central (i : Fin 9) (v : Fin 1) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inl i))
      (aegsFoldedRoot (Sum.inr v)) = aegsCentralCoeff i := by
  rw [aegsCentralCoeff]
  exact (tdpBarLattice.property.2 _ _).trans (aegsFoldedRoot_pairing_central_right i v)

@[simp] theorem aegsFoldedRoot_pairing_central_central (v w : Fin 1) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inr v))
      (aegsFoldedRoot (Sum.inr w)) = -2 := by
  rw [show aegsFoldedRoot (Sum.inr v) = tdpBarClass aegsCentralRoot from rfl,
    show aegsFoldedRoot (Sum.inr w) = tdpBarClass aegsCentralRoot from rfl,
    tdpBarClass_pairing]
  show Matrix.toBilin' tdpBarGram aegsCentralRoot aegsCentralRoot = -2
  rw [aegsCentralRoot, aegsLeftHalf_pairing, aegsHalfRoot_pairing, e10Cartan_self]

theorem aegsFoldedRoot_pairing (i j : AegsFoldedIndex) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot i) (aegsFoldedRoot j) =
      match i, j with
      | Sum.inl a, Sum.inl b => 2 * aegsEdgeCoeff a b
      | Sum.inl a, Sum.inr _ => aegsCentralCoeff a
      | Sum.inr _, Sum.inl b => aegsCentralCoeff b
      | Sum.inr _, Sum.inr _ => -2 := by
  rcases i with a | u <;> rcases j with b | v
  · exact aegsFoldedRoot_pairing_black a b
  · exact aegsFoldedRoot_pairing_central a v
  · exact aegsFoldedRoot_pairing_central_right b u
  · exact aegsFoldedRoot_pairing_central_central u v

theorem aegsFoldedRoot_negSquare (i : AegsFoldedIndex) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot i) (aegsFoldedRoot i) < 0 := by
  rcases i with a | u
  · rw [aegsFoldedRoot_pairing_black, aegsEdgeCoeff_self]
    norm_num
  · rw [aegsFoldedRoot_pairing_central_central]
    norm_num

theorem aegsAlphaTen_square : tdpBarFiniteLattice.obj.obj.pairing aegsAlphaTen aegsAlphaTen
    = -2 := by
  rw [show aegsAlphaTen = aegsFoldedRoot (Sum.inr (0 : Fin 1)) from rfl,
    aegsFoldedRoot_pairing_central_central]

theorem aegsAlphaTen_pairing_alphaNinePlusEleven :
    tdpBarFiniteLattice.obj.obj.pairing aegsAlphaTen (aegsFoldedRoot (Sum.inl 8)) = 2 := by
  rw [show aegsAlphaTen = aegsFoldedRoot (Sum.inr (0 : Fin 1)) from rfl,
    aegsFoldedRoot_pairing_central_right]
  norm_num [aegsCentralCoeff, aegsUPairing, aegsTenOfNine, e10Root, e10RootE, e10RootF,
    e10Cartan, hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

noncomputable def aegsFigure7Diagram : CoxeterDiagram AegsFoldedIndex :=
  coxeterDiagramOfRoots (L := tdpBarFiniteLattice) aegsFoldedRoot aegsFoldedRoot_negSquare

theorem aegsFigure7Diagram_edges (i j : AegsFoldedIndex) :
    aegsFigure7Diagram.edges i j =
      match i, j with
      | Sum.inl a, Sum.inl b => ((aegsEdgeCoeff a b : ℚ)) ^ 2 / 4
      | Sum.inl a, Sum.inr _ => ((aegsCentralCoeff a : ℚ)) ^ 2 / 8
      | Sum.inr _, Sum.inl b => ((aegsCentralCoeff b : ℚ)) ^ 2 / 8
      | Sum.inr _, Sum.inr _ => 1 := by
  have hblack : ∀ c : Fin 9,
      ((tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inl c))
        (aegsFoldedRoot (Sum.inl c)) : ℤ) : ℚ) = -4 := by
    intro c
    rw [aegsFoldedRoot_pairing_black, aegsEdgeCoeff_self]
    norm_num
  have hwhite : ∀ v : Fin 1, ((tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inr v))
      (aegsFoldedRoot (Sum.inr v)) : ℤ) : ℚ) = -2 := by
    intro v
    rw [aegsFoldedRoot_pairing_central_central]
    norm_num
  rw [aegsFigure7Diagram, coxeterDiagramOfRoots_edges]
  rcases i with a | u <;> rcases j with b | v
  · simp only [coxeterDiagramOfRootsEdges, aegsFoldedRoot_pairing_black]
    rw [aegsEdgeCoeff_self a, aegsEdgeCoeff_self b]
    push_cast
    ring
  · simp only [coxeterDiagramOfRootsEdges, aegsFoldedRoot_pairing_central]
    rw [hblack a, hwhite v]
    ring
  · simp only [coxeterDiagramOfRootsEdges, aegsFoldedRoot_pairing_central_right]
    rw [hwhite u, hblack b]
    ring
  · simp only [coxeterDiagramOfRootsEdges, aegsFoldedRoot_pairing_central_central]
    norm_num


abbrev TdpBarFixed : Type := ↥(involutionFixedSubmodule (L := tdpBarFiniteLattice) tdpBarInvolutionF)

theorem tdpBarFixed_free : Module.Free ℤ TdpBarFixed := by
  haveI hfin : Module.Finite ℤ tdpBarFiniteLattice.obj.obj.carrier := tdpBar_finite
  haveI hF : Module.Finite ℤ TdpBarFixed :=
    Module.Finite.of_injective (Submodule.subtype _) Subtype.val_injective
  haveI hT : Module.IsTorsionFree ℤ TdpBarFixed := by
    refine ⟨fun r hr => ?_⟩
    intro x y hxy
    apply Subtype.ext
    have h : r • (x : tdpBarFiniteLattice.obj.obj.carrier)
        = r • ((show TdpBarFixed from y).1) := by
      simpa using congrArg Subtype.val hxy
    exact Module.IsTorsionFree.isSMulRegular hr h
  exact Module.free_of_finite_type_torsion_free'

instance tdpBarFixedProjective :
    Module.Projective ℤ ↥(involutionFixedSubmodule (L := tdpBarFiniteLattice) tdpBarInvolutionF) := by
  haveI : Module.Free ℤ TdpBarFixed := tdpBarFixed_free
  infer_instance

noncomputable def aegsFoldedRootFixed (i : AegsFoldedIndex) : TdpBarFixed :=
  ⟨aegsFoldedRoot i, by
    rw [mem_involutionFixedSubmodule_iff]
    rcases i with j | u
    · rw [← foldedVector_aegsBarInvolution_left j]
      exact (mem_involutionFixedSubmodule_iff tdpBarInvolutionF).mp
        (foldedVector_mem_fixed tdpBarInvolutionF tdpBarInvolutionF_mul_self _)
    · exact aegsBarInvolution_alphaTen⟩


noncomputable def tdpBarFixedLattice : FiniteProjectiveLatticeCat ℤ ℤ :=
  invariantFixedLattice (L := tdpBarFiniteLattice) tdpBarInvolutionF

noncomputable def aegsFoldedRootInFixed (i : Fin 9) : TdpBarFixed :=
  ⟨aegsFoldedRoot (Sum.inl i), by
    rw [mem_involutionFixedSubmodule_iff]
    rw [← foldedVector_aegsBarInvolution_left i]
    exact (mem_involutionFixedSubmodule_iff tdpBarInvolutionF).mp
      (foldedVector_mem_fixed tdpBarInvolutionF tdpBarInvolutionF_mul_self _)⟩

theorem aegsFoldedRootFixed_square_black (j : Fin 9) :
    tdpBarFixedLattice.obj.obj.pairing (aegsFoldedRootFixed (Sum.inl j))
      (aegsFoldedRootFixed (Sum.inl j)) = -4 := by
  show (invariantFixedLattice (L := tdpBarFiniteLattice) tdpBarInvolutionF).obj.obj.pairing
    (show TdpBarFixed from aegsFoldedRootFixed (Sum.inl j))
    (show TdpBarFixed from aegsFoldedRootFixed (Sum.inl j)) = -4
  rw [invariantFixedLattice_pairing]
  change tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inl j))
    (aegsFoldedRoot (Sum.inl j)) = -4
  rw [aegsFoldedRoot_pairing_black, aegsEdgeCoeff_self]
  norm_num

theorem aegsFoldedRootFixed_square_central (u : Fin 1) :
    tdpBarFixedLattice.obj.obj.pairing (aegsFoldedRootFixed (Sum.inr u))
      (aegsFoldedRootFixed (Sum.inr u)) = -2 := by
  show (invariantFixedLattice (L := tdpBarFiniteLattice) tdpBarInvolutionF).obj.obj.pairing
    (show TdpBarFixed from aegsFoldedRootFixed (Sum.inr u))
    (show TdpBarFixed from aegsFoldedRootFixed (Sum.inr u)) = -2
  rw [invariantFixedLattice_pairing]
  change tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot (Sum.inr u))
    (aegsFoldedRoot (Sum.inr u)) = -2
  rw [aegsFoldedRoot_pairing_central_central]


def aegsRelationCoordinates : TdbarIndex → ℤ :=
  Sum.elim (fun a => ![1, 0] a) (fun _ => 0)

noncomputable def aegsRelationVector : tdpBarFiniteLattice.obj.obj.carrier :=
  tdpBarClass aegsRelationCoordinates

set_option maxHeartbeats 4000000 in
theorem aegsRelationCoordinates_eq_left :
    aegsRelationCoordinates =
      3 • aegsLeftRoot 0 + 2 • aegsLeftRoot 1 + 4 • aegsLeftRoot 2 +
        6 • aegsLeftRoot 3 + 5 • aegsLeftRoot 4 + 4 • aegsLeftRoot 5 +
        3 • aegsLeftRoot 6 + 2 • aegsLeftRoot 7 + aegsLeftRoot 8 := by
  decide

set_option maxHeartbeats 4000000 in
theorem aegsRelationCoordinates_eq_right :
    aegsRelationCoordinates =
      aegsRightRoot 0 + 2 • aegsRightRoot 1 + 3 • aegsRightRoot 2 +
        4 • aegsRightRoot 3 + 5 • aegsRightRoot 4 + 6 • aegsRightRoot 5 +
        4 • aegsRightRoot 6 + 2 • aegsRightRoot 7 + 3 • aegsRightRoot 8 := by
  decide

theorem aegsRelationVector_isotropic :
    tdpBarFiniteLattice.obj.obj.pairing aegsRelationVector aegsRelationVector = 0 := by
  rw [aegsRelationVector, tdpBarClass_pairing]
  show Matrix.toBilin' tdpBarGram aegsRelationCoordinates aegsRelationCoordinates = 0
  rw [aegsRelationCoordinates, tdpBarGram, toBilin'_fromBlocks_elim]
  norm_num [hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

theorem aegsRelationVector_fixed :
    tdpBarInvolutionF.1 aegsRelationVector = aegsRelationVector := by
  change (show tdpBarFiniteLattice.obj.obj.carrier from
    tdpBarInvolutionF.1 (tdpBarClass aegsRelationCoordinates)) =
      tdpBarClass aegsRelationCoordinates
  refine (tdpBarInvolution_classF aegsRelationCoordinates).trans ?_
  congr 1
  funext c
  rcases c with a | (j | j)
  · fin_cases a <;> rfl
  · rfl
  · rfl

theorem tdpBarSwap_eq_of_mem_fixed {x : TdbarIndex → ℤ}
    (hx : tdpBarInvolutionF.1 (tdpBarClass x) = tdpBarClass x) : tdpBarSwap x = x := by
  apply tdpCuspClass_injective
  rw [← tdpBarInvolution_cuspClass]
  exact hx

theorem tdpBarFixed_coordinate_swap (x : TdpBarFixed) :
    tdpBarSwap (tdpCuspClassEquiv.symm x.1) = tdpCuspClassEquiv.symm x.1 := by
  apply tdpBarSwap_eq_of_mem_fixed
  change tdpBarInvolutionF.1 (tdpCuspClassEquiv (tdpCuspClassEquiv.symm
    (show TdpBarCarrier from x.1))) =
    tdpCuspClassEquiv (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1))
  rw [tdpCuspClassEquiv.apply_symm_apply]
  exact (mem_involutionFixedSubmodule_iff tdpBarInvolutionF).mp x.2

theorem aegsFixed_second_eq_neg_first {x : TdbarIndex → ℤ}
    (hx : tdpBarSwap x = x) (j : Fin 8) :
    x (Sum.inr (Sum.inr j)) = -x (Sum.inr (Sum.inl j)) := by
  have hj := congrFun hx (Sum.inr (Sum.inr j))
  change -x (Sum.inr (Sum.inl j)) = x (Sum.inr (Sum.inr j)) at hj
  exact hj.symm

theorem aegsLeftHalf_pairing_any (x : Fin 2 ⊕ Fin 8 → ℤ) (y : TdbarIndex → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsLeftHalf x) y =
      Matrix.toBilin' hyperbolicPlaneGramMatrix
          (fun a => x (Sum.inl a)) (fun a => y (Sum.inl a)) +
        Matrix.toBilin' e8GramMatrix
          (fun j => x (Sum.inr j)) (fun j => y (Sum.inr (Sum.inl j))) := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun b => x (Sum.inr b)) (fun _ => 0)))
      (Sum.elim (fun a => y (Sum.inl a)) (fun j => y (Sum.inr j))) = _
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram]
  simp [Matrix.toBilin'_apply, Fintype.sum_sum_type]

theorem aegsOppositeRoot_pairing_any (x : Fin 2 ⊕ Fin 8 → ℤ) (y : TdbarIndex → ℤ) :
    Matrix.toBilin' tdpBarGram (aegsOppositeRoot x) y =
      Matrix.toBilin' hyperbolicPlaneGramMatrix
          (fun a => x (Sum.inl a)) (fun a => y (Sum.inl a)) +
        Matrix.toBilin' e8GramMatrix
          (fun j => -x (Sum.inr j)) (fun j => y (Sum.inr (Sum.inr j))) := by
  rw [sum_elim_eta x, sum_elim_eta y]
  show Matrix.toBilin' tdpBarGram
      (Sum.elim (fun a => x (Sum.inl a))
        (Sum.elim (fun _ => 0) (fun b => -x (Sum.inr b))))
      (Sum.elim (fun a => y (Sum.inl a)) (fun j => y (Sum.inr j))) = _
  rw [tdpBarGram, toBilin'_fromBlocks_elim, tdpE8Gram]
  simp [Matrix.toBilin'_apply, Fintype.sum_sum_type]

theorem aegsFoldedCoordinates_pairing_fixed_left (i : Fin 9) {x : TdbarIndex → ℤ}
    (hx : tdpBarSwap x = x) :
    Matrix.toBilin' tdpBarGram (aegsFoldedCoordinates (Sum.inl i)) x =
      2 * (Matrix.toBilin' hyperbolicPlaneGramMatrix
          (fun a => e10Root (aegsTenOfNine i) (Sum.inl a)) (fun a => x (Sum.inl a)) +
        Matrix.toBilin' e8GramMatrix
          (fun j => e10Root (aegsTenOfNine i) (Sum.inr j))
          (fun j => x (Sum.inr (Sum.inl j)))) := by
  show Matrix.toBilin' tdpBarGram (aegsLeftRoot i + aegsRightRoot i.rev) x = _
  rw [toBilin'_add_fun_left, aegsLeftRoot, aegsRightRoot, Fin.rev_rev,
    aegsLeftHalf_pairing_any, aegsOppositeRoot_pairing_any]
  have hright : (fun j => x (Sum.inr (Sum.inr j))) =
      -(fun j => x (Sum.inr (Sum.inl j))) := by
    funext j
    exact aegsFixed_second_eq_neg_first hx j
  have hneg : (-(fun j => x (Sum.inr (Sum.inl j)))) =
      (fun j => -x (Sum.inr (Sum.inl j))) := rfl
  rw [hright, hneg, toBilin'_neg_fun_neg_fun]
  ring

theorem aegsFoldedRootFixed_black_even_pairing (i : Fin 9) (x : TdpBarFixed) :
    (2 : ℤ) ∣ tdpBarFixedLattice.obj.obj.pairing (aegsFoldedRootFixed (Sum.inl i)) x := by
  change (2 : ℤ) ∣ tdpBarFiniteLattice.obj.obj.pairing
    (aegsFoldedRoot (Sum.inl i)) (x : tdpBarFiniteLattice.obj.obj.carrier)
  have hxrep : (x : tdpBarFiniteLattice.obj.obj.carrier) =
      tdpBarClass (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1)) :=
    (tdpCuspClassEquiv.apply_symm_apply (show TdpBarCarrier from x.1)).symm
  rw [show aegsFoldedRoot (Sum.inl i) = tdpBarClass (aegsFoldedCoordinates (Sum.inl i)) from rfl,
    hxrep, tdpBarClass_pairing]
  refine ⟨Matrix.toBilin' hyperbolicPlaneGramMatrix
      (fun a => e10Root (aegsTenOfNine i) (Sum.inl a))
      (fun a => tdpCuspClassEquiv.symm x.1 (Sum.inl a)) +
    Matrix.toBilin' e8GramMatrix
      (fun j => e10Root (aegsTenOfNine i) (Sum.inr j))
      (fun j => tdpCuspClassEquiv.symm x.1 (Sum.inr (Sum.inl j))), ?_⟩
  exact aegsFoldedCoordinates_pairing_fixed_left i (tdpBarFixed_coordinate_swap x)

theorem aegsFoldedRootFixed_black_reflective (i : Fin 9) :
    IsReflectiveRoot tdpBarFixedLattice.obj (aegsFoldedRootFixed (Sum.inl i)) := by
  refine (isReflectiveRoot_iff_two_dvd_pairing (L := tdpBarFixedLattice)
    (aegsFoldedRootFixed_square_black i)).mpr ?_
  intro x
  exact aegsFoldedRootFixed_black_even_pairing i x

theorem aegsFoldedRootFixed_central_reflective (u : Fin 1) :
    IsReflectiveRoot tdpBarFixedLattice.obj (aegsFoldedRootFixed (Sum.inr u)) :=
  isReflectiveRoot_of_pairing_self_eq_neg_two (aegsFoldedRootFixed_square_central u)

theorem aegsFoldedRootSet_eq_range :
    foldedRootSet tdpBarInvolutionF (Set.range aegsAmbientRoot) =
      Set.range aegsFoldedRootFixed := by
  ext v
  constructor
  · intro hv
    have himg := ((mem_foldedRootSet_iff tdpBarInvolutionF (Set.range aegsAmbientRoot) v).mp hv).1
    rw [foldedRootImage_range] at himg
    obtain ⟨i, hi⟩ := himg
    rcases i with j | (u | j)
    · exact ⟨Sum.inl j, Subtype.ext ((foldedVector_aegsBarInvolution_left j).symm.trans hi)⟩
    · exact ⟨Sum.inr 0, Subtype.ext (foldedVector_aegsBarInvolution_central.symm.trans hi)⟩
    · exact ⟨Sum.inl j.rev,
        Subtype.ext ((foldedVector_aegsBarInvolution_right j).symm.trans hi)⟩
  · rintro ⟨i, rfl⟩
    refine (mem_foldedRootSet_iff tdpBarInvolutionF (Set.range aegsAmbientRoot) _).mpr ⟨?_,
      aegsFoldedRoot_negSquare i, ?_⟩
    · rw [foldedRootImage_range]
      rcases i with j | u
      · exact ⟨Sum.inl j, foldedVector_aegsBarInvolution_left j⟩
      · exact ⟨Sum.inr (Sum.inl 0), foldedVector_aegsBarInvolution_central⟩
    · intro x
      change tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot i) (aegsFoldedRoot i) ∣
        2 * tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot i)
          (x : tdpBarFiniteLattice.obj.obj.carrier)
      rcases i with j | u
      · exact (aegsFoldedRootFixed_black_reflective j).dvd_two_mul x
      · exact (aegsFoldedRootFixed_central_reflective u).dvd_two_mul x


abbrev AegsFixedIndex : Type := Fin 10

open Matrix
open scoped BigOperators

def aegsFixedFold (i : Fin 8) : Fin 9 := ![1, 0, 2, 3, 4, 5, 6, 7] i

def aegsFixedGeneratorCoordinates (i : AegsFixedIndex) : TdbarIndex → ℤ :=
  ![aegsCentralRoot, aegsRelationCoordinates,
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 0)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 1)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 2)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 3)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 4)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 5)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 6)),
    aegsFoldedCoordinates (Sum.inl (aegsFixedFold 7))] i

noncomputable def aegsRelationVectorFixed : TdpBarFixed :=
  ⟨aegsRelationVector,
    (mem_involutionFixedSubmodule_iff tdpBarInvolutionF).mpr aegsRelationVector_fixed⟩

noncomputable def aegsFixedGenerator (i : AegsFixedIndex) : TdpBarFixed :=
  ![aegsFoldedRootFixed (Sum.inr 0), aegsRelationVectorFixed,
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 0)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 1)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 2)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 3)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 4)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 5)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 6)),
    aegsFoldedRootFixed (Sum.inl (aegsFixedFold 7))] i

def aegsFixedGram : Matrix AegsFixedIndex AegsFixedIndex ℤ := ![
  ![-2, 1, 0, 0, 0, 0, 0, 0, 0, 0],
  ![1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  ![0, 0, -4, 0, 2, 0, 0, 0, 0, 0],
  ![0, 0, 0, -4, 0, 2, 0, 0, 0, 0],
  ![0, 0, 2, 0, -4, 2, 0, 0, 0, 0],
  ![0, 0, 0, 2, 2, -4, 2, 0, 0, 0],
  ![0, 0, 0, 0, 0, 2, -4, 2, 0, 0],
  ![0, 0, 0, 0, 0, 0, 2, -4, 2, 0],
  ![0, 0, 0, 0, 0, 0, 0, 2, -4, 2],
  ![0, 0, 0, 0, 0, 0, 0, 0, 2, -4]]

def aegsFixedHalfLinearMap : (TdbarIndex → ℤ) →ₗ[ℤ] (Fin 2 ⊕ Fin 8 → ℤ) where
  toFun x := Sum.elim (fun a => x (Sum.inl a)) (fun j => x (Sum.inr (Sum.inl j)))
  map_add' _ _ := by
    funext c
    rcases c with a | j <;> rfl
  map_smul' _ _ := by
    funext c
    rcases c with a | j <;> rfl

def aegsFixedGeneratorSimpleMatrix : Matrix (Fin 10) AegsFixedIndex ℤ := ![
  ![0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
  ![0, 2, 1, 0, 0, 0, 0, 0, 0, 0],
  ![0, 3, 0, 1, 0, 0, 0, 0, 0, 0],
  ![0, 4, 0, 0, 1, 0, 0, 0, 0, 0],
  ![0, 6, 0, 0, 0, 1, 0, 0, 0, 0],
  ![0, 5, 0, 0, 0, 0, 1, 0, 0, 0],
  ![0, 4, 0, 0, 0, 0, 0, 1, 0, 0],
  ![0, 3, 0, 0, 0, 0, 0, 0, 1, 0],
  ![0, 2, 0, 0, 0, 0, 0, 0, 0, 1],
  ![1, 0, 0, 0, 0, 0, 0, 0, 0, 0]]

def aegsFixedGeneratorCoordinateMatrix : Matrix AegsFixedIndex (Fin 10) ℤ := ![
  ![0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  ![1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  ![-2, 1, 0, 0, 0, 0, 0, 0, 0, 0],
  ![-3, 0, 1, 0, 0, 0, 0, 0, 0, 0],
  ![-4, 0, 0, 1, 0, 0, 0, 0, 0, 0],
  ![-6, 0, 0, 0, 1, 0, 0, 0, 0, 0],
  ![-5, 0, 0, 0, 0, 1, 0, 0, 0, 0],
  ![-4, 0, 0, 0, 0, 0, 1, 0, 0, 0],
  ![-3, 0, 0, 0, 0, 0, 0, 1, 0, 0],
  ![-2, 0, 0, 0, 0, 0, 0, 0, 1, 0]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem aegsFixedGeneratorSimpleMatrix_mul_coordinateMatrix :
    aegsFixedGeneratorSimpleMatrix * aegsFixedGeneratorCoordinateMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [aegsFixedGeneratorSimpleMatrix, aegsFixedGeneratorCoordinateMatrix,
      Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply, Matrix.cons_val',
      Matrix.cons_val_zero] <;>
    decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem aegsFixedGeneratorCoordinateMatrix_mul_simpleMatrix :
    aegsFixedGeneratorCoordinateMatrix * aegsFixedGeneratorSimpleMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [aegsFixedGeneratorSimpleMatrix, aegsFixedGeneratorCoordinateMatrix,
      Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply, Matrix.cons_val',
      Matrix.cons_val_zero] <;>
    decide

def aegsFixedCoordinateRawLinearMap : (TdbarIndex → ℤ) →ₗ[ℤ] (AegsFixedIndex → ℤ) :=
  (Matrix.mulVecLin aegsFixedGeneratorCoordinateMatrix).comp
    ((Matrix.mulVecLin e10RootMatrixInverse).comp aegsFixedHalfLinearMap)

set_option maxHeartbeats 4000000 in
theorem aegsFixedGenerator_simpleCoordinates (i : AegsFixedIndex) :
    e10RootCoord (aegsFixedHalfLinearMap (aegsFixedGeneratorCoordinates i)) =
      aegsFixedGeneratorSimpleMatrix *ᵥ Pi.single i 1 := by
  fin_cases i <;> funext k <;> fin_cases k <;>
    norm_num [aegsFixedGeneratorCoordinates, aegsFixedFold, aegsFixedHalfLinearMap,
      aegsCentralRoot, aegsLeftRoot, aegsRightRoot, aegsFoldedCoordinates,
      aegsLeftHalf, aegsOppositeRoot, aegsRelationCoordinates, e10RootCoord,
      e10RootMatrixInverse, e10Root, e10RootE, e10RootF, e10RootW, aegsTenOfNine,
      aegsFixedGeneratorSimpleMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_succ,
      Matrix.mulVec_single, Matrix.mulVec_single_one, Matrix.col_apply, Pi.single_apply] <;>
    decide

theorem aegsFixedGeneratorCoordinates_coordinateRaw (i : AegsFixedIndex) :
    aegsFixedCoordinateRawLinearMap (aegsFixedGeneratorCoordinates i) = Pi.single i 1 := by
  simp only [aegsFixedCoordinateRawLinearMap, LinearMap.comp_apply, Matrix.mulVecLin_apply]
  change aegsFixedGeneratorCoordinateMatrix *ᵥ
    e10RootCoord (aegsFixedHalfLinearMap (aegsFixedGeneratorCoordinates i)) = _
  rw [aegsFixedGenerator_simpleCoordinates, Matrix.mulVec_mulVec,
    aegsFixedGeneratorCoordinateMatrix_mul_simpleMatrix, Matrix.one_mulVec]

theorem aegsFixedGeneratorCoordinates_coordinateRaw_combination (a : AegsFixedIndex → ℤ) :
    aegsFixedCoordinateRawLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i) = a := by
  rw [map_sum]
  simp only [map_smul, aegsFixedGeneratorCoordinates_coordinateRaw]
  funext j
  simp [Pi.single_apply]

theorem aegsE10RootMatrix_mulVec_rootCoord (x : Fin 2 ⊕ Fin 8 → ℤ) :
    e10RootMatrix *ᵥ e10RootCoord x = x := by
  rw [e10RootCoord, Matrix.mulVec_mulVec, e10RootMatrix_mul_inverse, Matrix.one_mulVec]

theorem aegsFixedGeneratorCoordinates_half_combination (a : AegsFixedIndex → ℤ) :
    aegsFixedHalfLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i) =
      e10RootMatrix *ᵥ (aegsFixedGeneratorSimpleMatrix *ᵥ a) := by
  have hcoord : e10RootCoord
      (aegsFixedHalfLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i)) =
        aegsFixedGeneratorSimpleMatrix *ᵥ a := by
    change e10RootMatrixInverse *ᵥ
      (aegsFixedHalfLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i)) = _
    rw [map_sum]
    simp only [map_smul]
    rw [Matrix.mulVec_sum]
    simp only [Matrix.mulVec_smul]
    rw [Matrix.mulVec_eq_sum]
    apply Finset.sum_congr rfl
    intro i _
    change a i • e10RootCoord (aegsFixedHalfLinearMap (aegsFixedGeneratorCoordinates i)) =
      MulOpposite.op (a i) • aegsFixedGeneratorSimpleMatrixᵀ i
    rw [aegsFixedGenerator_simpleCoordinates, Matrix.mulVec_single_one,
      IsCentralScalar.op_smul_eq_smul]
    exact congrArg (a i • ·) (congrFun (Matrix.col_def _) i)
  rw [← aegsE10RootMatrix_mulVec_rootCoord
    (aegsFixedHalfLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i)), hcoord]

set_option maxHeartbeats 4000000 in
theorem aegsFixedGeneratorCoordinates_right (i : AegsFixedIndex) (j : Fin 8) :
    aegsFixedGeneratorCoordinates i (Sum.inr (Sum.inr j)) =
      -aegsFixedGeneratorCoordinates i (Sum.inr (Sum.inl j)) := by
  fin_cases i <;> fin_cases j <;>
    norm_num [aegsFixedGeneratorCoordinates, aegsFixedFold, aegsCentralRoot,
      aegsLeftRoot, aegsRightRoot, aegsFoldedCoordinates, aegsLeftHalf,
      aegsOppositeRoot, aegsRelationCoordinates, e10Root, e10RootE, e10RootF, e10RootW,
      aegsTenOfNine, Fin.sum_univ_succ]

theorem aegsFixedGeneratorCoordinates_combination (x : TdbarIndex → ℤ)
    (hx : tdpBarSwap x = x) :
    ∑ i, aegsFixedCoordinateRawLinearMap x i • aegsFixedGeneratorCoordinates i = x := by
  have hhalf : aegsFixedHalfLinearMap
      (∑ i, aegsFixedCoordinateRawLinearMap x i • aegsFixedGeneratorCoordinates i) =
        aegsFixedHalfLinearMap x := by
    rw [aegsFixedGeneratorCoordinates_half_combination]
    simp only [aegsFixedCoordinateRawLinearMap, LinearMap.comp_apply, Matrix.mulVecLin_apply]
    change e10RootMatrix *ᵥ (aegsFixedGeneratorSimpleMatrix *ᵥ
      (aegsFixedGeneratorCoordinateMatrix *ᵥ e10RootCoord (aegsFixedHalfLinearMap x))) = _
    simp only [Matrix.mulVec_mulVec, aegsFixedGeneratorSimpleMatrix_mul_coordinateMatrix,
      Matrix.one_mulVec, aegsE10RootMatrix_mulVec_rootCoord]
  have hanti : ∀ j : Fin 8,
      (∑ i, aegsFixedCoordinateRawLinearMap x i • aegsFixedGeneratorCoordinates i)
          (Sum.inr (Sum.inr j)) =
        -(∑ i, aegsFixedCoordinateRawLinearMap x i • aegsFixedGeneratorCoordinates i)
          (Sum.inr (Sum.inl j)) := by
    intro j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [aegsFixedGeneratorCoordinates_right]
    ring
  funext c
  rcases c with a | (j | j)
  · simpa [aegsFixedHalfLinearMap] using congrFun hhalf (Sum.inl a)
  · simpa [aegsFixedHalfLinearMap] using congrFun hhalf (Sum.inr j)
  · calc
      _ = -(∑ i, aegsFixedCoordinateRawLinearMap x i • aegsFixedGeneratorCoordinates i)
          (Sum.inr (Sum.inl j)) := hanti j
      _ = -x (Sum.inr (Sum.inl j)) := congrArg Neg.neg
        (by simpa [aegsFixedHalfLinearMap] using congrFun hhalf (Sum.inr j))
      _ = x (Sum.inr (Sum.inr j)) := (aegsFixed_second_eq_neg_first hx j).symm

noncomputable def tdpBarClassLinearMap :
    (TdbarIndex → ℤ) →ₗ[ℤ] tdpBarFiniteLattice.obj.obj.carrier where
  toFun := tdpBarClass
  map_add' x y := (tdpBarClass_add x y).symm
  map_smul' a x := by
    have hsrc : tdpCuspElem (a • x) = a • tdpCuspElem x := by
      funext c
      rcases c with (u | v) | j
      · change a * x (Sum.inl u) = a * x (Sum.inl u)
        rfl
      · change (0 : ℤ) = a • (0 : ℤ)
        exact (smul_zero a).symm
      · change a * x (Sum.inr j) = a * x (Sum.inr j)
        rfl
    have hsub : (⟨tdpCuspElem (a • x), tdpCuspElem_mem_perp (a • x)⟩ :
        ↥tdpCuspReductionData.perp) =
        a • (⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩ : ↥tdpCuspReductionData.perp) := by
      apply Subtype.ext
      exact hsrc
    change tdpBarClass (a • x) = a • tdpBarClass x
    change Submodule.Quotient.mk (p := tdpCuspReductionData.kernel)
      ⟨tdpCuspElem (a • x), tdpCuspElem_mem_perp (a • x)⟩ =
        a • Submodule.Quotient.mk ⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩
    rw [hsub]
    exact Submodule.Quotient.mk_smul (R := ℤ) (M := ↥tdpCuspReductionData.perp)
      (S := ℤ) tdpCuspReductionData.kernel a ⟨tdpCuspElem x, tdpCuspElem_mem_perp x⟩

@[simp] theorem tdpBarClassLinearMap_apply (x : TdbarIndex → ℤ) :
    tdpBarClassLinearMap x = tdpBarClass x := rfl

theorem aegsFixedGenerator_val (i : AegsFixedIndex) :
    (aegsFixedGenerator i).1 = tdpBarClass (aegsFixedGeneratorCoordinates i) := by
  fin_cases i <;> rfl

theorem aegsFixedGenerator_expansion (x : TdpBarFixed) :
    ∑ i, aegsFixedCoordinateRawLinearMap (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1)) i •
      aegsFixedGenerator i = x := by
  apply Subtype.ext
  change (∑ i, aegsFixedCoordinateRawLinearMap (tdpCuspClassEquiv.symm
    (show TdpBarCarrier from x.1)) i • (aegsFixedGenerator i).1) = show TdpBarCarrier from x.1
  calc
    _ = ∑ i, aegsFixedCoordinateRawLinearMap (tdpCuspClassEquiv.symm
        (show TdpBarCarrier from x.1)) i • tdpBarClass (aegsFixedGeneratorCoordinates i) := by
      simp_rw [aegsFixedGenerator_val]
    _ = tdpBarClass (∑ i, aegsFixedCoordinateRawLinearMap
        (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1)) i •
          aegsFixedGeneratorCoordinates i) := by
      conv_rhs => rw [← tdpBarClassLinearMap_apply, map_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [map_smul, tdpBarClassLinearMap_apply]
    _ = tdpBarClass (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1)) := by
      rw [aegsFixedGeneratorCoordinates_combination _ (tdpBarFixed_coordinate_swap x)]
    _ = show TdpBarCarrier from x.1 :=
      (tdpCuspClassEquiv_apply _).symm.trans
        (tdpCuspClassEquiv.apply_symm_apply (show TdpBarCarrier from x.1))

theorem aegsFixedGenerator_surjective :
    Function.Surjective (Fintype.linearCombination ℤ aegsFixedGenerator) := by
  intro x
  exact ⟨aegsFixedCoordinateRawLinearMap (tdpCuspClassEquiv.symm (show TdpBarCarrier from x.1)),
    aegsFixedGenerator_expansion x⟩

theorem aegsFixedGenerator_span : Submodule.span ℤ (Set.range aegsFixedGenerator) = ⊤ :=
  (span_range_eq_top_iff_surjective_fintypeLinearCombination ℤ aegsFixedGenerator).mpr
    aegsFixedGenerator_surjective

theorem aegsFixedGenerator_injective :
    Function.Injective (Fintype.linearCombination ℤ aegsFixedGenerator) := by
  intro a b hab
  have hval : tdpBarClassLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i) =
      tdpBarClassLinearMap (∑ i, b i • aegsFixedGeneratorCoordinates i) := by
    have h := congrArg Subtype.val hab
    change (∑ i, a i • (aegsFixedGenerator i).1) =
      (∑ i, b i • (aegsFixedGenerator i).1) at h
    simp_rw [aegsFixedGenerator_val] at h
    change tdpBarClassLinearMap (∑ i, a i • aegsFixedGeneratorCoordinates i) =
      tdpBarClassLinearMap (∑ i, b i • aegsFixedGeneratorCoordinates i)
    calc
      _ = ∑ i, a i • tdpBarClass (aegsFixedGeneratorCoordinates i) := by
        rw [map_sum]
        exact Finset.sum_congr rfl fun i _ => by
          rw [map_smul, tdpBarClassLinearMap_apply]
      _ = ∑ i, b i • tdpBarClass (aegsFixedGeneratorCoordinates i) := h
      _ = tdpBarClassLinearMap (∑ i, b i • aegsFixedGeneratorCoordinates i) := by
        rw [map_sum]
        exact Finset.sum_congr rfl fun i _ => by
          rw [map_smul, tdpBarClassLinearMap_apply]
  have hclass : tdpBarClass (∑ i, a i • aegsFixedGeneratorCoordinates i) =
      tdpBarClass (∑ i, b i • aegsFixedGeneratorCoordinates i) :=
    (tdpBarClassLinearMap_apply _).symm.trans
      (hval.trans (tdpBarClassLinearMap_apply _))
  have hraw : (∑ i, a i • aegsFixedGeneratorCoordinates i) =
      (∑ i, b i • aegsFixedGeneratorCoordinates i) := tdpCuspClass_injective hclass
  have hc := congrArg aegsFixedCoordinateRawLinearMap hraw
  simpa only [aegsFixedGeneratorCoordinates_coordinateRaw_combination] using hc

theorem aegsFixedGenerator_bijective :
    Function.Bijective (Fintype.linearCombination ℤ aegsFixedGenerator) :=
  ⟨aegsFixedGenerator_injective, aegsFixedGenerator_surjective⟩

noncomputable def aegsFixedGeneratorLinearEquiv : (AegsFixedIndex → ℤ) ≃ₗ[ℤ] TdpBarFixed :=
  LinearEquiv.ofBijective (Fintype.linearCombination ℤ aegsFixedGenerator)
    aegsFixedGenerator_bijective

noncomputable def aegsFixedCoordinateLinearEquiv : TdpBarFixed ≃ₗ[ℤ] (AegsFixedIndex → ℤ) :=
  aegsFixedGeneratorLinearEquiv.symm

set_option maxHeartbeats 4000000 in
theorem aegsFixedGeneratorCoordinates_pairing (i j : AegsFixedIndex) :
    Matrix.toBilin' tdpBarGram (aegsFixedGeneratorCoordinates i)
      (aegsFixedGeneratorCoordinates j) = aegsFixedGram i j := by
  rw [sum_elim_eta (aegsFixedGeneratorCoordinates i),
    sum_elim_eta (aegsFixedGeneratorCoordinates j),
    sum_elim_eta (fun k => aegsFixedGeneratorCoordinates i (Sum.inr k)),
    sum_elim_eta (fun k => aegsFixedGeneratorCoordinates j (Sum.inr k))]
  simp only [tdpBarGram, tdpE8Gram, toBilin'_fromBlocks_elim]
  fin_cases i <;> fin_cases j <;>
    norm_num [aegsFixedGeneratorCoordinates, aegsFixedFold, aegsFixedGram,
      aegsCentralRoot, aegsLeftRoot, aegsRightRoot, aegsFoldedCoordinates,
      aegsLeftHalf, aegsOppositeRoot, aegsRelationCoordinates, e10Root, e10RootE,
      e10RootF, e10RootW, aegsTenOfNine, hyperbolicPlaneGramMatrix,
      e8GramMatrix_eq, Matrix.toBilin'_apply, Fin.sum_univ_succ, Fintype.sum_sum_type] <;>
    decide

theorem aegsFixedGenerator_pairing (i j : AegsFixedIndex) :
    tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i) (aegsFixedGenerator j) =
      aegsFixedGram i j := by
  change (invariantFixedLattice (L := tdpBarFiniteLattice) tdpBarInvolutionF).obj.obj.pairing
    (show TdpBarFixed from aegsFixedGenerator i)
    (show TdpBarFixed from aegsFixedGenerator j) = _
  rw [invariantFixedLattice_pairing]
  change tdpBarFiniteLattice.obj.obj.pairing (aegsFixedGenerator i).1
    (aegsFixedGenerator j).1 = _
  rw [aegsFixedGenerator_val, aegsFixedGenerator_val, tdpBarClass_pairing,
    aegsFixedGeneratorCoordinates_pairing]

theorem aegsFixedGenerator_combination_pairing (a b : AegsFixedIndex → ℤ) :
    tdpBarFixedLattice.obj.obj.pairing
      (Fintype.linearCombination ℤ aegsFixedGenerator a)
      (Fintype.linearCombination ℤ aegsFixedGenerator b) =
        Matrix.toBilin' aegsFixedGram a b := by
  have h1 : ∀ y : TdpBarFixed, tdpBarFixedLattice.obj.obj.pairing
      (show TdpBarFixed from Fintype.linearCombination ℤ aegsFixedGenerator a) y =
        ∑ i, a i * tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i) y := by
    intro y
    rw [Fintype.linearCombination_apply]
    have hs : ∀ s : Finset AegsFixedIndex,
        tdpBarFixedLattice.obj.obj.pairing (∑ i ∈ s, a i • aegsFixedGenerator i) y =
          ∑ i ∈ s, a i * tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i) y := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        exact (congrArg (fun z : TdpBarFixed => tdpBarFixedLattice.obj.obj.pairing z y)
          Finset.sum_empty).trans (BilinModuleCat.pairing_zero_left _ _)
      | @insert i s hi ih =>
        calc
          _ = tdpBarFixedLattice.obj.obj.pairing (a i • aegsFixedGenerator i) y +
              tdpBarFixedLattice.obj.obj.pairing (∑ i ∈ s, a i • aegsFixedGenerator i) y :=
            (congrArg (fun z : TdpBarFixed => tdpBarFixedLattice.obj.obj.pairing z y)
              (Finset.sum_insert hi)).trans (BilinModuleCat.pairing_add_left _ _ _ _)
          _ = _ := by
            rw [BilinModuleCat.pairing_smul_left, ih, smul_eq_mul]
    exact hs Finset.univ
  have h2 : ∀ i : AegsFixedIndex, tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i)
      (show TdpBarFixed from Fintype.linearCombination ℤ aegsFixedGenerator b) =
        ∑ j, b j * tdpBarFixedLattice.obj.obj.pairing
          (aegsFixedGenerator i) (aegsFixedGenerator j) := by
    intro i
    rw [Fintype.linearCombination_apply]
    have hs : ∀ s : Finset AegsFixedIndex,
        tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i)
            (∑ j ∈ s, b j • aegsFixedGenerator j) =
          ∑ j ∈ s, b j * tdpBarFixedLattice.obj.obj.pairing
            (aegsFixedGenerator i) (aegsFixedGenerator j) := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        exact (congrArg (fun z : TdpBarFixed =>
          tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i) z) Finset.sum_empty).trans
            (BilinModuleCat.pairing_zero_right _ _)
      | @insert j s hj ih =>
        calc
          _ = tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i)
                (b j • aegsFixedGenerator j) +
              tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i)
                (∑ j ∈ s, b j • aegsFixedGenerator j) :=
            (congrArg (fun z : TdpBarFixed =>
              tdpBarFixedLattice.obj.obj.pairing (aegsFixedGenerator i) z)
                (Finset.sum_insert hj)).trans (BilinModuleCat.pairing_add_right _ _ _ _)
          _ = _ := by
            rw [BilinModuleCat.pairing_smul_right, ih, smul_eq_mul]
    exact hs Finset.univ
  rw [h1]
  simp_rw [h2, aegsFixedGenerator_pairing]
  rw [Matrix.toBilin'_apply]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem aegsFixedCoordinateLinearEquiv_pairing (x y : TdpBarFixed) :
    tdpBarFixedLattice.obj.obj.pairing x y =
      Matrix.toBilin' aegsFixedGram
        (aegsFixedCoordinateLinearEquiv x) (aegsFixedCoordinateLinearEquiv y) := by
  have hx : Fintype.linearCombination ℤ aegsFixedGenerator
      (aegsFixedCoordinateLinearEquiv x) = x :=
    aegsFixedGeneratorLinearEquiv.apply_symm_apply x
  have hy : Fintype.linearCombination ℤ aegsFixedGenerator
      (aegsFixedCoordinateLinearEquiv y) = y :=
    aegsFixedGeneratorLinearEquiv.apply_symm_apply y
  conv_lhs => rw [← hx, ← hy]
  exact aegsFixedGenerator_combination_pairing _ _

end LeanCategories.Lattices.Valued
