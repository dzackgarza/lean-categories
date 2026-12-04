module

public import LeanCategories.ForMathlib.AlgebraDeRhamLemmas
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex

@[expose] public noncomputable section

namespace LeanCategories.Homological

open CategoryTheory

universe u

variable (k : Type u) [CommRing k]
variable (R : Type u) [CommRing R] [Algebra k R]

abbrev DeRhamDegree (n : ℕ) : Type u :=
  Algebra.DeRham.Form k R n

def deRhamPureForm {n : ℕ} (r₀ : R) (a : Fin n → R) :
    DeRhamDegree k R n :=
  Algebra.DeRham.mk k R n r₀ a

def deRhamDifferentialPure {n : ℕ} (r₀ : R) (a : Fin n → R) :
    DeRhamDegree k R (n + 1) :=
  Algebra.DeRham.mk k R (n + 1) 1 (Fin.cons r₀ a)

@[simp]
theorem deRhamDifferential_pure {n : ℕ} (r₀ : R) (a : Fin n → R) :
    Algebra.DeRham.differential k R n (deRhamPureForm k R r₀ a) =
      deRhamDifferentialPure k R r₀ a :=
  Algebra.DeRham.differential_mk k R n r₀ a

noncomputable def algebraicDeRhamComplex : CochainComplex (ModuleCat k) ℕ :=
  CochainComplex.of
    (fun n => ModuleCat.of k (DeRhamDegree k R n))
    (fun n => ModuleCat.ofHom (Algebra.DeRham.differential k R n))
    (fun n => by
      apply ModuleCat.hom_ext
      change (Algebra.DeRham.differential k R (n + 1)).comp
          (Algebra.DeRham.differential k R n) = 0
      ext x
      exact congrArg Subtype.val (Algebra.DeRham.differential_squared k R n x))

@[simp]
theorem algebraicDeRhamComplex_X (n : ℕ) :
    (algebraicDeRhamComplex k R).X n = ModuleCat.of k (DeRhamDegree k R n) := rfl

@[simp]
theorem algebraicDeRhamComplex_d (n : ℕ) :
    (algebraicDeRhamComplex k R).d n (n + 1) =
      ModuleCat.ofHom (Algebra.DeRham.differential k R n) := by
  simp [algebraicDeRhamComplex]

theorem algebraicDeRhamComplex_d_pure {n : ℕ} (r₀ : R) (a : Fin n → R) :
    (algebraicDeRhamComplex k R).d n (n + 1) (deRhamPureForm k R r₀ a) =
      deRhamDifferentialPure k R r₀ a := by
  rw [algebraicDeRhamComplex_d]
  exact deRhamDifferential_pure k R r₀ a

noncomputable def algebraicDeRhamComplexMap {S : Type u} [CommRing S] [Algebra k S]
    (f : R →ₐ[k] S) : algebraicDeRhamComplex k R ⟶ algebraicDeRhamComplex k S :=
  CochainComplex.ofHom
    (fun n => ModuleCat.ofHom (Algebra.DeRham.map k f n))
    (fun n => by
      simp only [algebraicDeRhamComplex, CochainComplex.of_d]
      apply ModuleCat.hom_ext
      simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom]
      ext x
      exact congrArg Subtype.val (Algebra.DeRham.map_differential k f n x))

noncomputable def algebraicDeRhamCohomology (n : ℕ) : ModuleCat k :=
  (HomologicalComplex.homologyFunctor (ModuleCat k) (ComplexShape.up ℕ) n).obj
    (algebraicDeRhamComplex k R)

end LeanCategories.Homological
