# modular-symbols: Modular symbols
objects: Triples (Γ,k,R) with weight k ≥ 2; the module of Γ-coinvariants of Sym^{k−2}(R²) ⊗ Δ_0, Δ_0 the degree zero divisors on P^1(Q), with torsion removed when stated; sign ±1 quotients.
morphisms: Maps induced by inclusions of groups, matrices of GL_2(Q), base change R → R'.
kind: chosen
paired-with: Manin symbols give a presentation depending on cosets
equality: Equality in the coinvariant module.
forgets-to: hecke-modules.hecke-module
parallel-routes: relative homology H_1(X(Γ),cusps;Z) for weight 2 and torsion free Γ

### modular-symbols.modular-symbols
kind: constructor
statement: Symbols P⊗{α,β} with {α,β}+{β,γ}+{γ,α} = 0, {α,α} = 0 and γ-invariance; space for given group, weight, character, sign; boundary map to cusps, cuspidal and Eisenstein parts.
as-functor: Functor in (Γ,R); right exact coinvariants.
why: finite presentation by Manin's trick from finite index
origin: native
compute: Manin symbols modulo S and T relations
engines: Sage: sage.modular.modsym.modsym ModularSymbols (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modsym), sage.modular.modsym.ambient ModularSymbolsAmbient, sage.modular.modsym.ambient ModularSymbolsAmbient.{modular_symbol, boundary_map, cuspidal_submodule, boundary_space}, sage.modular.modsym.modular_symbols ModularSymbol, sage.modular.modsym.boundary BoundarySpace
formal: new
needs: arithmetic-subgroups.cusps 025.quotient
test: for weight 2 and Γ_0(11) the dimension over Q is 3; not: {0,∞} is a cuspidal symbol for Γ_0(11).
from: cap:modsym.modular-symbols; Sage names of the same operation: modular.modsym.* *

### modular-symbols.manin-symbols
kind: comparison
statement: Isomorphism with R[Γ\SL_2(Z)]⊗Sym^{k−2} modulo x+xS, x+xU+xU², x−x(−I) and torsion, with S = [0,−1;1,0] and U = [0,−1;1,−1] of order 3; P^1(Z/N) as index set for Γ_0(N) with normalization, lists for Γ_1 and Γ_H and over number fields; unimodular paths by continued fractions.
as-functor: Natural isomorphism for each set of coset representatives.
why: finite coset space
origin: native
compute: normalize (c:d), sparse two-term then three-term elimination
engines: Sage: sage.modular.modsym.p1list {P1List, p1_normalize, lift_to_sl2z} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modsym), sage.modular.modsym.manin_symbol ManinSymbol, sage.modular.modsym.manin_symbol_list ManinSymbolList, sage.modular.modsym.relation_matrix compute_presentation, sage.modular.modsym.ambient ModularSymbolsAmbient.{manin_symbols, manin_basis, manin_gens_to_basis}, sage.modular.modsym.p1list_nf P1NFList
formal: new
needs: modular-symbols.modular-symbols
test: |P^1(Z/p)| = p+1; not: Manin symbols (c:d) are linearly independent.
from: cap:modsym.modular-symbols

### modular-symbols.hecke-action
kind: method
statement: T_p by Heilbronn matrices on Manin symbols or coset sums on paths, star involution, sign decomposition, degeneracy maps; compatibility with the pairing.
as-functor: Hecke module structure.
why: residue characteristic conditions: sign splitting needs 2 invertible
origin: native
compute: Cremona's or Merel's families of matrices
engines: Sage: sage.modular.modsym.heilbronn {HeilbronnCremona, HeilbronnMerel} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modsym), sage.modular.modsym.hecke_operator HeckeOperator, sage.modular.modsym.space ModularSymbolsSpace.{star_involution, sign_submodule, plus_submodule, minus_submodule}, sage.modular.modsym.apply Apply
formal: new
needs: modular-symbols.manin-symbols hecke-modules.hecke-module
test: dimension of the cuspidal part is twice dim S_k over a field of characteristic 0; not: the star involution acts as a scalar on the cuspidal part when S_k ≠ 0.
from: cap:modsym.modular-symbols

### modular-symbols.pairing-with-forms
kind: comparison
statement: Eichler–Shimura: S_k(Γ) ⊕ conj S_k(Γ) ≅ Hom(cuspidal symbols, C) by integration, q-eigenforms from dual eigenvectors, period mapping, rational and integral structures, congruence number.
as-functor: Natural Hecke equivariant isomorphism.
why: k ≥ 2 and characteristic 0 coefficients
origin: native
compute: integration of q-expansions; coefficient extraction by linear functionals
engines: Sage: sage.modular.modsym.space ModularSymbolsSpace.{q_eigenform, q_expansion_basis, integral_period_mapping, rational_period_mapping, congruence_number, integral_structure, q_eigenform_character} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modsym)
formal: new
needs: modular-symbols.hecke-action modular-forms.space-of-forms
test: the cuspidal space for Γ_0(11) of weight 2 has dimension 2; not: the plus and minus parts have the same integral period lattice up to scaling in general.
from: cap:modsym.modular-symbols

### modular-symbols.simple-factors
kind: method
statement: Decomposition into Hecke simple factors with multiplicities, abelian variety quotients in weight 2, intersection numbers, modular degree data, winding element with character twists.
as-functor: Canonical isotypic decomposition over Q.
why: finite dimension over a field
origin: native
compute: decomposition by characteristic polynomials
engines: Sage: sage.modular.modsym.space ModularSymbolsSpace.{simple_factors, intersection_number, abelian_variety, star_decomposition, multiplicity} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/modsym), sage.modular.modsym.ambient ModularSymbolsAmbient.{factorization, twisted_winding_element}
formal: new
needs: modular-symbols.hecke-action hecke-modules.submodules-and-decomposition
test: for sign +1 and Γ_0(23) the cuspidal part of weight 2 is a simple Hecke module over Q of dimension 2; not: it stays simple over Q(√5).
from: cap:modsym.modular-symbols

### modular-symbols.overconvergent-symbols
kind: constructor
statement: Hom_Γ(Δ_0, D) for a module D of p-adic distributions or symmetric powers: values on a fundamental domain, Hecke operators, specialization D_k → Sym^k, p-stabilization, lifting of eigensymbols of small slope (Stevens).
as-functor: Functor in D; specialization is Hecke equivariant.
why: finite generation of Δ_0 over Γ; slope less than k+1 for uniqueness of the lift
origin: native
compute: iterate U_p to converge
engines: Sage: sage.modular.pollack_stevens.space PollackStevensModularSymbolspace (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/pollack_stevens), sage.modular.pollack_stevens.modsym PSModularSymbolElement, sage.modular.pollack_stevens.distributions {OverconvergentDistributions_class, Symk_class}, sage.modular.pollack_stevens.manin_map ManinMap, sage.modular.pollack_stevens.fund_domain ManinRelations, sage.modular.pollack_stevens.modsym PSModularSymbolElement_symk.{p_stabilize, p_stabilize_and_lift}
formal: new
needs: modular-symbols.manin-symbols
test: specialization of distributions sends μ to its first k+1 moments; not: every eigensymbol of critical slope has a unique lift.
from: cap:modsym.overconvergent-modular-symbols; Sage names of the same operation: modular.pollack_stevens.* *

### modular-symbols.padic-l-functions
kind: method
statement: p-adic L-series of an ordinary or small slope overconvergent eigensymbol as the distribution Φ({0,∞}) on Z_p^×, power series in T by the Mahler/Amice transform, interpolation factor, quadratic twists.
as-functor: Mellin transform of the value; equivariant for twisting.
why: p-adic convergence needs finite slope and growth bound
origin: native
compute: moments of the overconvergent lift
engines: Sage: sage.modular.pollack_stevens.padic_lseries pAdicLseries (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/pollack_stevens), sage.modular.pollack_stevens.padic_lseries pAdicLseries.{series, interpolation_factor}, sage.modular.pollack_stevens.modsym PSModularSymbolElement_dist.padic_lseries
formal: mathlib AbstractMeasure.amiceTransformEquiv (integral measures on the p-adic integers are power series over them, the Amice transform) ; new (the transform for distributions of an overconvergent eigensymbol, interpolation factors and twists)
needs: modular-symbols.overconvergent-symbols
test: at the trivial character it interpolates L(E,1)/Ω times (1−1/α)² for good ordinary p; not: that factor is non-zero in the split multiplicative case, where it is 1−1/α with α = 1.
from: cap:modsym.overconvergent-modular-symbols

### modular-symbols.distribution-modules
kind: constructor
statement: p prime, L/ℚ_p finite with ring O, k ≥ 0. D_k = continuous L-dual of the power series converging on the closed unit disc; μ ∈ D_k is determined by its bounded moments μ(x^j), j ≥ 0. Σ_0(p) = {γ = (a b; c d) ∈ M_2(ℤ_p) : p ∤ a, p | c, det γ ≠ 0} acts on the right: (μ|γ)(f) = μ((a+cx)^k f((b+dx)/(a+cx))). D_k° = {moments in O}; Fil^M = {μ ∈ D_k° : μ(x^j) ∈ p^{M−j}O for j < M} is stable and D_k°/Fil^M is finite, with coordinates the moments j < M modulo p^{M−j}. Specialization D_k → Sym^k, the first k+1 moments, is equivariant. Difference equation: for μ ∈ D_k, μ = ν|Δ with Δ = (1 1; 0 1)−1 has a solution ν in D_k^† ⊇ D_k, the dual of the series that converge on some disc of radius > 1, iff μ(1) = 0.
as-functor: k ↦ D_k with its Σ_0(p)-action; right modules over the monoid algebra of Σ_0(p), functor in L.
why: p | c and p ∤ a: then a+cx is a unit on the disc and the action is defined; the solution ν can have moments of size about j, so it is in general only in D_k^†; the finite quotients replace truncation of all moments to one precision, which is not stable under the action
origin: native
compute: D_k°/Fil^M: matrices of size M over ℤ/p^M; ν from Bernoulli numbers, with loss of precision about log_p M
engines: Sage: OverconvergentDistributions, Dist_vector.solve_difference_equation, Sigma0 (https://github.com/sagemath/sage/blob/10.9/src/sage/modular/pollack_stevens/dist.pyx)
formal: new
needs: modular-symbols.modular-symbols complete-discretely-valued-fields.precision-models 012.monoid
test: evaluation at 0, δ_0, has moments (1,0,0,…) and is not of the form ν|Δ; δ_1−δ_0 = δ_0|Δ for k = 0. not: Fil^M is the set of μ with all moments in p^M O.
from: m:tail-misc:pollack_stevens_distributions
