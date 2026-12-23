/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Spectrum.Prime.FreeLocus

@[expose] public section

open CategoryTheory
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

universe u

variable (R : Type u) [CommRing R]
variable (W : Type u) [AddCommGroup W] [Module R W]

/-- Finite projective lattices form the finite-carrier full subcategory of `LatticeCat`. -/
def isFiniteProjectiveLattice : ObjectProperty (LatticeCat R W) :=
  fun L ↦ Module.Finite R L.obj.carrier

/-- Free lattices form a full subcategory of the general lattice category. -/
def isFreeLattice : ObjectProperty (LatticeCat R W) :=
  fun L ↦ Module.Free R L.obj.carrier

/-- The category of free `W`-valued `R`-lattices. -/
abbrev FreeLatticeCat :=
  (isFreeLattice R W).FullSubcategory

/-- The category of finite projective `W`-valued `R`-lattices. -/
abbrev FiniteProjectiveLatticeCat :=
  (isFiniteProjectiveLattice R W).FullSubcategory

/-- Finite free lattices form a full subcategory of the general lattice category. -/
def isFiniteFreeLattice : ObjectProperty (LatticeCat R W) :=
  fun L ↦ Module.Finite R L.obj.carrier ∧ Module.Free R L.obj.carrier

/-- The category of finite free `W`-valued `R`-lattices. -/
abbrev FiniteFreeLatticeCat :=
  (isFiniteFreeLattice R W).FullSubcategory

/-- Forget the free-carrier condition. -/
def freeToLattice : FreeLatticeCat R W ⥤ LatticeCat R W :=
  (isFreeLattice R W).ι

/-- Forget the finite-free condition. -/
def finiteFreeToLattice : FiniteFreeLatticeCat R W ⥤ LatticeCat R W :=
  (isFiniteFreeLattice R W).ι

/-- Forget the finite-projective condition. -/
def finiteProjectiveToLattice : FiniteProjectiveLatticeCat R W ⥤ LatticeCat R W :=
  (isFiniteProjectiveLattice R W).ι

namespace FiniteProjectiveLatticeCat

variable {R W}

/-- The rank of a finite projective lattice at each prime of its coefficient ring. -/
noncomputable def localRank (L : FiniteProjectiveLatticeCat R W) :
    PrimeSpectrum R → ℕ :=
  Module.rankAtStalk L.obj.obj.carrier

/-- The local rank of a finite projective lattice is locally constant. -/
theorem localRank_isLocallyConstant (L : FiniteProjectiveLatticeCat R W) :
    IsLocallyConstant L.localRank := by
  letI : Module.Finite R L.obj.obj.carrier := L.property
  letI : Module.Projective R L.obj.obj.carrier := L.obj.property.1
  letI : Module.FinitePresentation R L.obj.obj.carrier :=
    Module.finitePresentation_of_projective R L.obj.obj.carrier
  exact Module.isLocallyConstant_rankAtStalk

/-- A finite projective module over a principal ideal domain is free. -/
theorem carrier_free [IsDomain R] [IsPrincipalIdealRing R]
    (L : FiniteProjectiveLatticeCat R W) : Module.Free R L.obj.obj.carrier := by
  letI : Module.Projective R L.obj.obj.carrier := L.obj.property.1
  letI : Module.Finite R L.obj.obj.carrier := L.property
  infer_instance

/-- The intrinsic rank of a finite projective lattice over a principal ideal domain. -/
noncomputable def rank [IsDomain R] [IsPrincipalIdealRing R]
    (L : FiniteProjectiveLatticeCat R W) : ℕ :=
  Module.finrank R L.obj.obj.carrier

/-- Over a principal ideal domain, local rank is the constant intrinsic rank. -/
theorem localRank_eq_rank [IsDomain R] [IsPrincipalIdealRing R]
    (L : FiniteProjectiveLatticeCat R W) :
    L.localRank = Function.const (PrimeSpectrum R) L.rank := by
  letI : Module.Finite R L.obj.obj.carrier := L.property
  letI : Module.Projective R L.obj.obj.carrier := L.obj.property.1
  letI : Module.Free R L.obj.obj.carrier := L.carrier_free
  ext p
  simp [localRank, rank]

/-- Every finite basis computes the intrinsic lattice rank. -/
theorem rank_eq_card_basis [IsDomain R] [IsPrincipalIdealRing R]
    (L : FiniteProjectiveLatticeCat R W)
    {I : Type*} [Fintype I]
    (b : Module.Basis I R L.obj.obj.carrier) :
    L.rank = Fintype.card I := by
  letI : Module.Finite R L.obj.obj.carrier := L.property
  exact Module.finrank_eq_card_basis b

/-- The pairing is additive on a finite sum in its left argument. -/
theorem pairing_sum_left (L : FiniteProjectiveLatticeCat ℤ ℤ) {ι : Type*} (s : Finset ι)
    (f : ι → L.obj.obj.carrier) (y : L.obj.obj.carrier) :
    L.obj.obj.pairing (∑ i ∈ s, f i) y = ∑ i ∈ s, L.obj.obj.pairing (f i) y := by
  simp only [← BilinModuleCat.bilinMap_apply, map_sum, LinearMap.sum_apply]

/-- The pairing is additive on a finite sum in its right argument. -/
theorem pairing_sum_right (L : FiniteProjectiveLatticeCat ℤ ℤ) {ι : Type*} (s : Finset ι)
    (f : ι → L.obj.obj.carrier) (y : L.obj.obj.carrier) :
    L.obj.obj.pairing y (∑ i ∈ s, f i) = ∑ i ∈ s, L.obj.obj.pairing y (f i) := by
  simp only [← BilinModuleCat.bilinMap_apply, map_sum]

/-- The self-pairing of a finite sum expands as the double sum of the pairings of its terms. -/
theorem pairing_sum_sum (L : FiniteProjectiveLatticeCat ℤ ℤ) {ι : Type*} (S : Finset ι)
    (f : ι → L.obj.obj.carrier) :
    L.obj.obj.pairing (∑ y ∈ S, f y) (∑ z ∈ S, f z) =
      ∑ y ∈ S, ∑ z ∈ S, L.obj.obj.pairing (f y) (f z) := by
  rw [pairing_sum_left]
  exact Finset.sum_congr rfl fun y _ => pairing_sum_right L S f (f y)


end FiniteProjectiveLatticeCat

/-- Forget a finite projective lattice to its carrier module. -/
def finiteProjectiveForget :
    FiniteProjectiveLatticeCat R W ⥤ ModuleCat R :=
  (isFiniteProjectiveLattice R W).ι ⋙
    (isLattice R W).ι ⋙
      LeanCategories.Modules.Bilinear.Valued.forget R W

/-- Isomorphic finite projective lattices have equal intrinsic rank. -/
theorem finiteProjective_rank_eq_of_iso [IsDomain R]
    [IsPrincipalIdealRing R]
    {L M : FiniteProjectiveLatticeCat R W} (e : L ≅ M) :
    L.rank = M.rank := by
  exact ((finiteProjectiveForget R W).mapIso e).toLinearEquiv.finrank_eq

/-- Forget that a finite free lattice has a free carrier. -/
def finiteFreeToFiniteProjective :
    FiniteFreeLatticeCat R W ⥤ FiniteProjectiveLatticeCat R W where
  obj L := ⟨L.obj, L.property.1⟩
  map f := ObjectProperty.homMk f.hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- Forget projectivity while retaining finiteness and symmetry. -/
def finiteProjectiveToFiniteForm :
    FiniteProjectiveLatticeCat R W ⥤ FiniteFormCat R W where
  obj L := ⟨L.obj.obj, L.property, L.obj.property.2⟩
  map f := ObjectProperty.homMk f.hom.hom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- Over a principal ideal domain, every finite projective lattice is finite free. -/
def finiteProjectiveToFiniteFree [IsDomain R] [IsPrincipalIdealRing R] :
    FiniteProjectiveLatticeCat R W ⥤ FiniteFreeLatticeCat R W where
  obj L := ⟨L.obj, L.property, L.carrier_free⟩
  map f := ObjectProperty.homMk f.hom
  map_id _ := rfl
  map_comp _ _ := rfl

variable (L : FiniteProjectiveLatticeCat ℤ ℤ)

/-- The carrier of a finite projective lattice over `ℤ` is a free `ℤ`-module: the fact that
makes the basis datum of the matrix presentations below well defined. -/
noncomputable instance latticeCarrierFree : Module.Free ℤ L.obj.obj.carrier :=
  L.carrier_free

/-- The carrier of a finite projective lattice over `ℤ` is finite. -/
instance latticeCarrierFinite : Module.Finite ℤ L.obj.obj.carrier :=
  L.property

end LeanCategories.Lattices.Valued
