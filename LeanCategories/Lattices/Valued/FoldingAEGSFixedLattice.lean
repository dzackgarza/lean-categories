module

public import LeanCategories.Lattices.Valued.FoldingAEGSWalls

/-!
# The AEGS fixed lattice, integral coordinates, and induced Gram form

This is the focused edit target for the fixed-coordinate proofs. Its stable imports
come from the already elaborated quotient and folded-wall modules, not from the general
chamber development or from `LeanCategories.All`.
-/


@[expose] public section

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued
open LeanCategories.Algebra

namespace LeanCategories.Lattices.Valued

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
