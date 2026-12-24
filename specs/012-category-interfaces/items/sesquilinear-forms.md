# sesquilinear-forms: Sesquilinear and hermitian forms over rings with involution
objects: (E,σ) a ring with involution (σ(ab) = σ(b)σ(a), σ² = 1), M a left E-module and h: M×M → E additive with h(ax,by) = a h(x,y) σ(b); ε-hermitian if h(y,x) = ε σ(h(x,y)), ε = ±1; values in a bimodule with involution are allowed
morphisms: E-linear f with h'(fx,fy) = h(x,y)
kind: both-none
paired-with: none; matrix version G with G = ε σ(G)ᵀ belongs to matrices-r over E
equality: as in 032
forgets-to: sesquilinear-forms.forget sesquilinear-forms.trace-form
parallel-routes: scalar restriction of M against carrier of the trace form: cell sesquilinear-forms.trace-carrier (identity)


### sesquilinear-forms.form
kind: constructor
statement: (M,h) as above; adjoint map M → M^∨ = Hom_E(M,E) made a left module through σ, y ↦ h(−,y). E commutative with σ = id gives 032 with W = E.
as-functor: Category of elements of M ↦ Sesq(M); restriction along linear maps is cartesian.
why: none
origin: native
compute: Values on generators.
engines: Hecke: hermitian_space (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: new ; mathlib LinearMap.IsAdjointPair (adjoint maps for maps M →ₗ M →ₛₗ[I] M₃ over commutative rings)
needs: 025.hom-module 032.form
test: On ℂ, h(x,y) = xȳ. not: h(x,y) = xy over ℂ is sesquilinear for conjugation.
from:  ; Mathlib LinearAlgebra/SesquilinearForm

### sesquilinear-forms.hermitian
kind: functor
statement: Full subcategories of hermitian (ε = 1), skew-hermitian (ε = −1) and even forms h = g+εσ(g)ᵀ. If λ ∈ E central with σ(λ) = −λ is invertible, h ↦ λh exchanges ε and −ε.
as-functor: Full inclusions; an equivalence for such λ.
why: σ(λ) = −λ: truth, none exists for σ = id, char ≠ 2
origin: native
compute: Compare values.
engines: Hecke: hermitian_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: mathlib LinearMap.IsSymm (I(B x y)=B y x over a commutative ring), Matrix.IsHermitian (Gram matrices) ; new for noncommutative E, skew-hermitian and even forms and the scaling by λ
needs: sesquilinear-forms.form
test: [[1,i],[−i,2]] is hermitian over ℤ[i]. not: [[i]] is.
from:  ; hermitian forms

### sesquilinear-forms.forget
kind: functor
statement: (M,h) ↦ M, a discrete fibration over left E-modules.
as-functor: Functor to modules over E (026 or 071).
why: none
origin: native
compute: Projection.
engines: none
formal: new (projection)
needs: sesquilinear-forms.form
test: (E,xσ(y)) ↦ E. not: full.
from:  ; category structure

### sesquilinear-forms.trace-form
kind: functor
statement: For R = E^σ-central commutative and an R-linear σ-invariant t: E → R (e.g. the reduced trace), b = t∘h is an R-bilinear form, symmetric for h hermitian; restriction U(M,h) ⊂ O(M,b).
as-functor: Functor sesquilinear-forms(E,σ) → BilinModule(R,R).
why: t∘σ = t: truth, otherwise b need not be symmetric
origin: native
compute: Trace matrix.
engines: Hecke: trace_lattice_with_isometry, restrict_scalars (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Lattices.jl)
formal: new (composition with the trace)
needs: sesquilinear-forms.hermitian 032.form
test: ℤ[ω], h = xȳ, t = Tr: A2. not: Tr of xȳ on ℤ[i] is unimodular (it is ⟨2,2⟩).
from:  ; hermitian lattices

### sesquilinear-forms.trace-carrier
kind: cell
statement: The R-module of the trace form is the restriction of scalars of M; identity comparison.
as-functor: Invertible 2-cell with identity components.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: sesquilinear-forms.trace-form sesquilinear-forms.forget
test: At (ℤ[ω],xȳ) it is id of ℤ². not: the ranks over E and R agree.
from:  ; category structure

### sesquilinear-forms.unitary-group
kind: constructor
statement: U(M,h) = Aut(M,h); functor of points on commutative R-algebras; contains σ-norm-one central elements of E; for E commutative and v with h(v,v) ∈ E^× quasi-reflections x ↦ x − h(x,v)(1−ω)h(v,v)⁻¹v for σ(ω)ω = 1.
as-functor: Functor Core → Groups.
why: E commutative, h(v,v) a unit: the formula divides by h(v,v) and is linear only when scalars commute
origin: native
compute: Finite for definite hermitian lattices over CM orders; generators by backtracking on the trace form with E-linearity.
engines: Hecke: automorphism_group_generators (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib Matrix.unitaryGroup
needs: sesquilinear-forms.hermitian sesquilinear-forms.trace-form
test: U(ℤ[i],xȳ) = {±1,±i}. not: U(M,h) = O(M,Tr h).
from:  ; hermitian lattices

### sesquilinear-forms.adjoint-involution
kind: method
statement: For perfect h, φ ↦ φ* on End_E(M) with h(φx,y) = h(x,φ*y), an involution restricting to σ on the centre; for E a division algebra with centre Z, finite over it, char ≠ 2, and M ≠ 0 finite-dimensional, every involution of End_E(M) with the restriction of σ on Z is the adjoint one of an ε-hermitian h; for fixed ε, h is unique up to a factor in (Z^σ)^×. If σ|_Z = id exactly one ε = ±1 occurs; if σ|_Z ≠ id one may take ε = 1.
as-functor: Functor from perfect ε-hermitian modules up to similitude to algebras with involution.
why: perfect: as 032.adjoint-endomorphism; division algebra: Skolem–Noether is used
origin: native
compute: For E commutative and h(x,y) = xᵀGσ(y): F* = σ(G⁻¹FᵀG).
engines: none
formal: mathlib LinearMap.IsAdjointPair
needs: sesquilinear-forms.hermitian 032.adjoint-endomorphism
test: For the standard form on ℂ^n φ* = conjugate transpose. not: * is E-linear for σ ≠ 1.
from:  ; algebras with involution

### sesquilinear-forms.hermitian-lattice
kind: constructor
statement: For E/K a quadratic étale algebra with involution, O_E-lattices in a nondegenerate hermitian E-space; pseudo-bases, scale, norm, volume, dual L^# = {x : h(L,x) ⊆ O_E}, Jordan decomposition at primes of K split, inert or ramified.
as-functor: Analogue of rational-lattices for (E,σ).
why: O_E Dedekind: truth, as rational-lattices.sum
origin: native
compute: Pseudo-Hermite form.
engines: Hecke: hermitian_lattice, jordan_decomposition (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: new (fractional ideals of O_E)
needs: sesquilinear-forms.hermitian rational-lattices.lattice
test: ℤ[i]·½ with xȳ has dual 2ℤ[i]. not: all O_E-lattices are free.
from:  ; Hecke hermitian lattices

### sesquilinear-forms.hermitian-genus
kind: method
statement: Local classification (Jacobowitz) at each prime of K, genus, class number, mass for definite lattices, representatives by neighbours; for dim ≥ 2 indefinite, classes = special genera.
as-functor: Function on π_0 to families of local symbols.
why: definite (mass): finiteness of U(L)
origin: native
compute: Hecke's algorithms for K a number field.
engines: Hecke: genus, genus_representatives, mass, hermitian_genera (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (.hermitian-lattice)
needs: sesquilinear-forms.hermitian-lattice lattice-genera.same-genus
test: The genus of ⟨1⟩ over ℤ[i] has one class. not: hermitian genera are determined by the genus of the trace form.
from:  ; Hecke hermitian lattices
