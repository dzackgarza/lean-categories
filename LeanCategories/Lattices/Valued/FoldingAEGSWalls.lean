module

public import LeanCategories.Lattices.Valued.FoldingAEGSCuspQuotientBase
public import LeanCategories.Lattices.Valued.E10RootData
public import LeanCategories.Lattices.Valued.FoldingReflectiveRoots

/-! # The complete AEGS Figure 7 folded walls and fixed root set -/


@[expose] public section

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued
open LeanCategories.Algebra

namespace LeanCategories.Lattices.Valued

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



end LeanCategories.Lattices.Valued
