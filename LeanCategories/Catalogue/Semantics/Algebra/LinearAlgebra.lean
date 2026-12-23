module

public import LeanCategories.Catalogue.Semantics.Algebra.Fields
public import LeanCategories.Catalogue.Semantics.Algebra.Polynomials
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.Tactic.FinCases
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import LeanCategories.CategoryTheory.OneCat.KernelFunctor
public import Mathlib.Algebra.Category.ModuleCat.Subobject
public import LeanCategories.Catalogue.Semantics.Modules.Operations
public meta import LeanCategories.Catalogue.Registry.Semantic
public meta import LeanCategories.Catalogue.Semantics.Foundation.Evidence
public meta import LeanCategories.Catalogue.Semantics.Algebra.Polynomials

@[expose] public section


open CategoryTheory

namespace CasCatalogue.Algebra.LinearAlgebra

open CasCatalogue.Foundation.PowerSets CasCatalogue.Algebra.Polynomials

abbrev vectors (X : Type) (n : ℕ) : SetsCat.{0} := Fin n → X

def vectorArity (_ : Type) (n : ℕ) : ℕ := n

def vectorComponent (X : Type) (n : ℕ) (i : Fin n) : vectors X n ⟶ (X : SetsCat.{0}) :=
  TypeCat.ofHom fun vector => vector i

def vectorModule (R : RingCat.{0}) (n : ℕ) : ModuleCat.{0} R :=
  ModuleCat.of R (Fin n → R)

def vectorModuleIdentification (R : RingCat.{0}) (n : ℕ) :
    (forget (ModuleCat.{0} R)).obj (vectorModule R n) ≅ vectors R n := Iso.refl _

theorem vectorModule_smul_apply (R : RingCat.{0}) (n : ℕ)
    (r : R) (v : vectorModule R n) (i : Fin n) : (r • v) i = r * v i := rfl

def empty (X : Type) : CasCatalogue.Foundation.Objects.fin 1 ⟶ vectors X 0 :=
  TypeCat.ofHom fun _ => ![]

def cons (X : Type) (n : ℕ) : (X × vectors X n : SetsCat.{0}) ⟶ vectors X (n + 1) :=
  TypeCat.ofHom fun p => Matrix.vecCons p.1 p.2

abbrev asAddMonoid (A : LeanCategories.Algebra.AdditiveMonoids.{0}) : AddMonCat.{0} := A

def additiveVectors (A : LeanCategories.Algebra.AdditiveMonoids.{0}) (n : ℕ) : AddMonCat.{0} :=
  AddMonCat.of (Fin n → asAddMonoid A)

def additiveVectorsIdentification (A : LeanCategories.Algebra.AdditiveMonoids.{0}) (n : ℕ) :
    (forget AddMonCat).obj (additiveVectors A n) ≅ vectors (asAddMonoid A) n := Iso.refl _

def zero (A : LeanCategories.Algebra.AdditiveMonoids.{0}) (n : ℕ) :
    CasCatalogue.Foundation.Objects.fin 1 ⟶ vectors (asAddMonoid A) n :=
  TypeCat.ofHom fun _ => 0

abbrev matrices (n : ℕ) (K : CommRingCat.{0}) : SetsCat.{0} := Matrix (Fin n) (Fin n) K

def matrixRing (n : ℕ) (K : CommRingCat.{0}) : RingCat.{0} :=
  RingCat.of (Matrix (Fin n) (Fin n) K)

def matrixRingIdentification (n : ℕ) (K : CommRingCat.{0}) :
    (forget RingCat).obj (matrixRing n K) ≅ matrices n K := Iso.refl _

theorem matrixRing_mul_apply (n : ℕ) (K : CommRingCat.{0})
    (A B : matrixRing n K) (i j : Fin n) :
    (A * B) i j = ∑ k, A i k * B k j := Matrix.mul_apply

example :
    let A : matrixRing 2 (CommRingCat.of (ZMod 2)) := !![0, 1; 0, 0]
    let B : matrixRing 2 (CommRingCat.of (ZMod 2)) := !![0, 0; 1, 0]
    A * B ≠ B * A := by
  dsimp only
  intro h
  have h₀ := congrArg (fun M : Matrix (Fin 2) (Fin 2) (ZMod 2) => M 0 0) h
  change ((!![0, 1; 0, 0] * !![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2))) 0 0 =
    ((!![0, 0; 1, 0] * !![0, 1; 0, 0] : Matrix (Fin 2) (Fin 2) (ZMod 2))) 0 0 at h₀
  change (1 : ZMod 2) = 0 at h₀
  exact one_ne_zero h₀

def rows (n : ℕ) (K : CommRingCat.{0}) : vectors (vectors K n) n ⟶ matrices n K :=
  TypeCat.ofHom fun r => Matrix.of r

def apply (n : ℕ) (K : CommRingCat.{0}) :
    (matrices n K × vectors K n : SetsCat.{0}) ⟶ vectors K n :=
  TypeCat.ofHom fun p => p.1.mulVec p.2

def matrixLinearMap (n : ℕ) (K : CommRingCat.{0}) (M : matrices n K) :
    vectorModule (RingCat.of K) n ⟶ vectorModule (RingCat.of K) n :=
  ModuleCat.ofHom M.mulVecLin

theorem matrixLinearMap_apply (n : ℕ) (K : CommRingCat.{0}) (M : matrices n K)
    (v : vectors K n) : (matrixLinearMap n K M).hom v = M.mulVec v := rfl

def det (n : ℕ) (K : CommRingCat.{0}) : matrices n K ⟶ (K : SetsCat.{0}) :=
  TypeCat.ofHom fun M => M.det

def trace (n : ℕ) (K : CommRingCat.{0}) : matrices n K ⟶ (K : SetsCat.{0}) :=
  TypeCat.ofHom fun M => M.trace

noncomputable def rank (n : ℕ) (K : CommRingCat.{0}) [Nontrivial K] :
    matrices n K ⟶ CasCatalogue.Foundation.Objects.naturals :=
  TypeCat.ofHom fun M => M.rank

theorem rank_matrixLinearMap (n : ℕ) (K : CommRingCat.{0}) [Nontrivial K]
    (M : matrices n K) :
    rank n K M = Module.finrank K (LinearMap.range (matrixLinearMap n K M).hom) := by
  symm
  exact Matrix.finrank_range_mulVecLin (A := M)

theorem rank_le_size (n : ℕ) (K : CommRingCat.{0}) [Nontrivial K] (M : matrices n K) :
    rank n K M ≤ n := by
  exact M.rank_le_card_height.trans_eq (Fintype.card_fin n)

theorem rank_cardinal_image (n : ℕ) (K : CommRingCat.{0}) [Nontrivial K]
    (M : matrices n K) :
    (rank n K M : Cardinal) = Module.rank K (LinearMap.range (matrixLinearMap n K M).hom) := by
  rw [rank_matrixLinearMap]
  exact (LinearMap.range M.mulVecLin).finrank_eq_rank

theorem rank_zero (n : ℕ) (K : CommRingCat.{0}) [Nontrivial K] :
    rank n K (0 : matrices n K) = 0 := Matrix.rank_zero

example : Matrix.rank (0 : Matrix (Fin 0) (Fin 0) (ZMod 1)) = 1 :=
  Matrix.rank_subsingleton _

noncomputable def charpoly (n : ℕ) (K : CommRingCat.{0}) : matrices n K ⟶ polynomials K :=
  TypeCat.ofHom fun M => M.charpoly

abbrev monics (n : ℕ) (K : CommRingCat.{0}) : SetsCat.{0} :=
  {p : Polynomial K // p.Monic ∧ p.natDegree = n}

def monicsInclusion (n : ℕ) (K : CommRingCat.{0}) : monics n K ⟶ polynomials K :=
  TypeCat.ofHom Subtype.val

def admitMonic (n : ℕ) (K : CommRingCat.{0}) (p : Polynomial K)
    (h : p.Monic ∧ p.natDegree = n) : CasCatalogue.Foundation.Objects.fin 1 ⟶ monics n K :=
  TypeCat.ofHom fun _ => ⟨p, h⟩

open Lean Elab Tactic in
meta def monicByDegree : TacticM Unit := do
  evalTactic (← `(tactic| refine ⟨?_, ?_⟩))
  let [monic, degree] ← getGoals | throwError "not a conjunction `Monic p ∧ natDegree p = n`"
  setGoals [monic]
  evalTactic (← `(tactic| monicity!))
  CasCatalogue.Algebra.Polynomials.closeCoefficientGoals
  setGoals [degree]
  evalTactic (← `(tactic| compute_degree!))
  CasCatalogue.Algebra.Polynomials.closeCoefficientGoals

theorem monicOfDegree_map {R S : Type*} [Semiring R] [Semiring S] (f : R →+* S)
    {p : Polynomial R} {n : ℕ} (hp : p.Monic ∧ p.natDegree = n) (h : (0 : S) ≠ 1) :
    (p.map f).Monic ∧ (p.map f).natDegree = n :=
  haveI := nontrivial_of_ne _ _ h
  ⟨hp.1.map f, (hp.1.natDegree_map f).trans hp.2⟩

open Lean Elab Tactic in
meta partial def monicEvidence : TacticM Unit :=
  CasCatalogue.Evidence.establish "Monicₙ(K)" do
    CasCatalogue.Algebra.Units.readCatalogue
    monicCases
where
  monicCases : TacticM Unit :=
    CasCatalogue.Evidence.closeByFirst
      m!"the polynomial is not established to be monic of the degree"
      [monicOfMap, monicByDegree,
       do CasCatalogue.Algebra.Polynomials.normalizePolynomial; monicByDegree]
  monicOfMap : TacticM Unit := do
    let target := (← instantiateMVars (← getMainTarget)).consumeMData
    unless target.isAppOfArity ``And 2 && (target.getArg! 0).isAppOfArity ``Polynomial.Monic 3 &&
        ((target.getArg! 0).getArg! 2).isAppOfArity ``Polynomial.map 6 do
      throwError "not the image of a polynomial along a ring map"
    evalTactic (← `(tactic|
      refine CasCatalogue.Algebra.LinearAlgebra.monicOfDegree_map _ ?_ ?_))
    for goal in ← getGoals do
      setGoals [goal]
      if (← instantiateMVars (← goal.getType)).consumeMData.isAppOf ``And then
        monicCases
      else
        CasCatalogue.Algebra.Polynomials.closeCoefficientGoals

def companion (n : ℕ) (K : CommRingCat.{0}) : monics n K ⟶ matrices n K :=
  TypeCat.ofHom fun p => Matrix.of fun i j =>
    if j.val + 1 = n then -p.1.coeff i.val else if i.val = j.val + 1 then 1 else 0

theorem companion_two (K : CommRingCat.{0}) (p : monics 2 K) :
    companion 2 K p = !![0, -p.1.coeff 0; 1, -p.1.coeff 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

theorem companion_two_det (K : CommRingCat.{0}) (p : monics 2 K) :
    (companion 2 K ≫ det 2 K) p = p.1.coeff 0 := by
  change (companion 2 K p).det = _
  rw [companion_two]
  simp [Matrix.det_fin_two]

theorem companion_two_trace (K : CommRingCat.{0}) (p : monics 2 K) :
    (companion 2 K ≫ trace 2 K) p = -p.1.coeff 1 := by
  change (companion 2 K p).trace = _
  rw [companion_two]
  simp [Matrix.trace, Fin.sum_univ_two]

theorem companion_two_charpoly (K : CommRingCat.{0}) [Nontrivial K] (p : monics 2 K) :
    (companion 2 K ≫ charpoly 2 K) p = p.1 := by
  change (companion 2 K p).charpoly = _
  rw [Matrix.charpoly_fin_two]
  have hd := companion_two_det K p
  have ht := companion_two_trace K p
  change (companion 2 K p).det = p.1.coeff 0 at hd
  change (companion 2 K p).trace = -p.1.coeff 1 at ht
  rw [hd, ht, p.2.1.as_sum, p.2.2]
  simp [Finset.sum_range_succ]
  ring

def ker (n : ℕ) (K : CommRingCat.{0}) : matrices n K ⟶ powerSet (Fin n → K) :=
  TypeCat.ofHom fun M => {v | M.mulVec v = 0}

def span (K : LeanCategories.Algebra.FieldCat.{0}) (n : ℕ) :
    powerSet (Fin n → Fields.ring K) ⟶ powerSet (Fin n → Fields.ring K) :=
  TypeCat.ofHom fun S => (Submodule.span (Fields.ring K) S : Set (Fin n → Fields.ring K))

def submoduleSubobject {R : Type*} [Ring R] (M : ModuleCat R) (N : Submodule R M) :
    (LeanCategories.isMonoArrow (ModuleCat R)).FullSubcategory :=
  ⟨Arrow.mk (ModuleCat.ofHom N.subtype), by
    exact (ModuleCat.mono_iff_injective _).2 N.subtype_injective⟩

def generatedSubobject {R : Type*} [Ring R] (M : ModuleCat R) (S : Set M) :
    (LeanCategories.isMonoArrow (ModuleCat R)).FullSubcategory :=
  submoduleSubobject M (Submodule.span R S)

def spanSubobject (K : LeanCategories.Algebra.FieldCat.{0}) (n : ℕ)
    (S : Set (Fin n → Fields.ring K)) :
    (LeanCategories.isMonoArrow (ModuleCat (Fields.ring K))).FullSubcategory :=
  generatedSubobject (ModuleCat.of (Fields.ring K) (Fin n → Fields.ring K)) S

theorem generatedSubobject_range {R : Type*} [Ring R] (M : ModuleCat R) (S : Set M) :
    LinearMap.range (generatedSubobject M S).obj.hom.hom = Submodule.span R S :=
  Submodule.range_subtype _

theorem generatedSubobject_le_iff {R : Type*} [Ring R] (M : ModuleCat R)
    (S : Set M) (N : Submodule R M) :
    LinearMap.range (generatedSubobject M S).obj.hom.hom ≤ N ↔ S ⊆ N := by
  change LinearMap.range (Submodule.span R S).subtype ≤ N ↔ S ⊆ N
  rw [Submodule.range_subtype]
  exact Submodule.span_le

theorem spanSubobject_range (K : LeanCategories.Algebra.FieldCat.{0}) (n : ℕ)
    (S : Set (Fin n → Fields.ring K)) :
    Set.range (spanSubobject K n S).obj.hom = (span K n).hom S := by
  exact congrArg (fun N : Submodule (Fields.ring K) (Fin n → Fields.ring K) =>
    (N : Set (Fin n → Fields.ring K)))
      (generatedSubobject_range (ModuleCat.of (Fields.ring K) (Fin n → Fields.ring K)) S)

def moduleSpan (R : RingCat.{0}) (M : ModuleCat.{0} R) (S : Set M) :
    (LeanCategories.isMonoArrow (ModuleCat.{0} R)).FullSubcategory :=
  generatedSubobject M S

def subobjectModule (R : RingCat.{0})
    (A : (LeanCategories.isMonoArrow (ModuleCat.{0} R)).FullSubcategory) : ModuleCat.{0} R :=
  A.obj.left

def subobjectAmbient (R : RingCat.{0})
    (A : (LeanCategories.isMonoArrow (ModuleCat.{0} R)).FullSubcategory) : ModuleCat.{0} R :=
  A.obj.right

def subobjectInclusion (R : RingCat.{0})
    (A : (LeanCategories.isMonoArrow (ModuleCat.{0} R)).FullSubcategory) :
    subobjectModule R A ⟶ subobjectAmbient R A := A.obj.hom

theorem subobjectInclusion_mono (R : RingCat.{0})
    (A : (LeanCategories.isMonoArrow (ModuleCat.{0} R)).FullSubcategory) :
    Mono (subobjectInclusion R A) := A.property

noncomputable def dim (K : LeanCategories.Algebra.FieldCat.{0}) (n : ℕ) :
    powerSet (Fin n → Fields.ring K) ⟶ CasCatalogue.Foundation.Objects.naturals :=
  letI := Fields.fieldStructure K
  TypeCat.ofHom fun S => Module.finrank (Fields.ring K) (Submodule.span (Fields.ring K) S)

end CasCatalogue.Algebra.LinearAlgebra

namespace CasCatalogue

normalized_registry .object
  { id := ⟨"obj.sets.vectors"⟩, category := CategoryId.sets, name := "Vec"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.vectors
    components := some
      { arity := `CasCatalogue.Algebra.LinearAlgebra.vectorArity
        projection := `CasCatalogue.Algebra.LinearAlgebra.vectorComponent } }

normalized_registry .morphism
  { id := ⟨"mor.sets.vector_component"⟩, category := CategoryId.sets, name := "component"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.vectorComponent }

normalized_registry .object
  { id := ⟨"obj.modules.vectors"⟩, category := CategoryId.modulesR, name := "Vec"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.vectorModule
    refines := some
      { base := ⟨"obj.sets.vectors"⟩
        route := #[.functor FunctorId.modulesFibreInclusion,
          .functor FunctorId.modulesAdditiveGroup,
          .functor FunctorId.additiveGroupsToGroups,
          .functor FunctorId.groupsMonoid,
          .functor FunctorId.monoidsSemigroup,
          .classifierForget ClassifierId.magmasAssociative,
          .classifierForget ClassifierId.setsBinaryOperation]
        identification := `CasCatalogue.Algebra.LinearAlgebra.vectorModuleIdentification } }

normalized_registry .object
  { id := ⟨"obj.additive_monoids.vectors"⟩, category := CategoryId.additiveMonoids, name := "Vec"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.additiveVectors
    refines := some
      { base := ⟨"obj.sets.vectors"⟩, route := #[.functor FunctorId.additiveMonoidsUnderlying]
        identification := `CasCatalogue.Algebra.LinearAlgebra.additiveVectorsIdentification } }

normalized_registry .morphism
  { id := ⟨"mor.sets.vectors_zero"⟩, category := CategoryId.sets, name := "0"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.zero }

normalized_registry .object
  { id := ⟨"obj.sets.monics"⟩, category := CategoryId.sets, name := "Monic"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.monics
    inclusion := some `CasCatalogue.Algebra.LinearAlgebra.monicsInclusion
    admission := some `CasCatalogue.Algebra.LinearAlgebra.admitMonic
    evidence := some `CasCatalogue.Algebra.LinearAlgebra.monicEvidence }

normalized_registry .object
  { id := ⟨"obj.sets.matrices"⟩, category := CategoryId.sets, name := "Mat"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.matrices
    application := some `CasCatalogue.Algebra.LinearAlgebra.apply }

normalized_registry .object
  { id := ⟨"obj.rings.matrices"⟩, category := CategoryId.rings, name := "Mat"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.matrixRing
    refines := some
      { base := ⟨"obj.sets.matrices"⟩, route := ringsToSets
        identification := `CasCatalogue.Algebra.LinearAlgebra.matrixRingIdentification } }

normalized_registry .morphism
  { id := ⟨"mor.sets.tuple_empty"⟩, category := CategoryId.sets, name := "()"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.empty }

normalized_registry .morphism
  { id := ⟨"mor.sets.tuple_cons"⟩, category := CategoryId.sets, name := "cons"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.cons }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_rows"⟩, category := CategoryId.sets, name := "rows"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.rows }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_det"⟩, category := CategoryId.sets, name := "det"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.det }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_trace"⟩, category := CategoryId.sets, name := "trace"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.trace }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_rank"⟩, category := CategoryId.sets, name := "rank"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.rank }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_charpoly"⟩, category := CategoryId.sets, name := "charpoly"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.charpoly }

normalized_registry .morphism
  { id := ⟨"mor.modules.matrix_linear_map"⟩, category := CategoryId.modulesR
    name := "matrix_linear_map", declaration := `CasCatalogue.Algebra.LinearAlgebra.matrixLinearMap }

normalized_registry .morphism
  { id := ⟨"mor.sets.companion_matrix"⟩, category := CategoryId.sets, name := "companion_matrix"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.companion }

normalized_registry .morphism
  { id := ⟨"mor.sets.matrix_ker"⟩, category := CategoryId.sets, name := "ker"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.ker }

normalized_registry .morphism
  { id := ⟨"mor.sets.span"⟩, category := CategoryId.sets, name := "span"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.span }

normalized_registry .morphism
  { id := ⟨"mor.sets.span_dim"⟩, category := CategoryId.sets, name := "dim"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.dim }

normalized_registry .object
  { id := ⟨"obj.subobjects_modules.span"⟩, category := CategoryId.subobjectsModules, name := "span"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.moduleSpan }

normalized_registry .object
  { id := ⟨"obj.modules.subobject_domain"⟩, category := CategoryId.modulesR, name := "domain"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.subobjectModule }

normalized_registry .object
  { id := ⟨"obj.modules.subobject_ambient"⟩, category := CategoryId.modulesR, name := "ambient"
    declaration := `CasCatalogue.Algebra.LinearAlgebra.subobjectAmbient }

normalized_registry .inclusion
  { id := ⟨"incl.modules.chosen_subobject"⟩, category := CategoryId.modulesR
    sub := ⟨"obj.modules.subobject_domain"⟩, super := ⟨"obj.modules.subobject_ambient"⟩
    parameterization := .dependent
    declaration := `CasCatalogue.Algebra.LinearAlgebra.subobjectInclusion
    mono := `CasCatalogue.Algebra.LinearAlgebra.subobjectInclusion_mono }

end CasCatalogue
