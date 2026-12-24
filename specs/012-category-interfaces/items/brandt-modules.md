# brandt-modules: Brandt modules and supersingular modules
objects: Triples (B,𝒪,R) with B a definite quaternion algebra over Q ramified at N, 𝒪 an Eichler order of level M; the free R-module on right ideal classes of 𝒪.
morphisms: Hecke correspondences, degeneracy maps in M, base change of R.
kind: chosen
paired-with: representatives of ideal classes
equality: Equality in the free module on the class set.
forgets-to: hecke-modules.hecke-module
parallel-routes: supersingular elliptic curves mod p with level structure by Deuring's equivalence

### brandt-modules.brandt-module
kind: constructor
statement: Free module on right ideal classes, class number, representatives of ideals, left orders, monodromy weights w_i = |𝒪_i^×|/2, monodromy pairing ⟨e_i,e_j⟩ = w_iδ_{ij}.
as-functor: Functor in R and in Eichler level.
why: class number is finite because B is definite and arithmetic; mass formula Σ1/w_i = (p−1)/12 for level 1
origin: native
compute: neighbour method
engines: Sage: sage.modular.quatalg.brandt {BrandtModule, class_number} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/quatalg), sage.modular.quatalg.brandt BrandtModule_class.{right_ideals, order_of_level_N, maximal_order, monodromy_weights, quaternion_algebra}, sage.modular.quatalg.brandt BrandtModuleElement.monodromy_pairing
formal: new
needs: quaternion-algebras.ideals-and-classes 025.free
test: for N = 11 the class number is 2; not: the class number equals the number of conjugacy types of maximal orders for every prime N (N = 37: 3 and 2).
from: cap:modfrm.brandt-modules; Sage names of the same operation: modular.quatalg.brandt *

### brandt-modules.brandt-matrices
kind: method
statement: B(n)_{ij} = number of x ∈ I_j^{−1}I_i with N(x) = n·N(I_i)/N(I_j), divided by the number of units of the order of the second index, theta series as generating function Σ B(n)q^n of weight 2, Eisenstein vector, Hecke relations.
as-functor: Hecke action commuting for all n prime to disc; symmetric for the monodromy pairing.
why: positive definite forms represent each n finitely often
origin: native
compute: short vector enumeration
engines: Sage: sage.modular.quatalg.brandt BrandtModule_class.{hecke_matrix, brandt_series, cyclic_submodules, eisenstein_subspace} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/quatalg)
formal: new
needs: brandt-modules.brandt-module hecke-modules.hecke-module
test: T_ℓ sends each ideal class to a sum of ℓ+1 classes for ℓ ∤ NM; not: B(n) is symmetric in the standard basis.
from: cap:modfrm.brandt-modules

### brandt-modules.supersingular
kind: comparison
statement: Supersingular j-invariants in F_{p²}, module on them, T_ℓ by modular polynomials Φ_ℓ or isogenies, count ⌊p/12⌋ + ε; isomorphic to the Brandt module and to the character group of the torus of J_0(p) at p.
as-functor: Deuring: supersingular curves over F̄_p with isogenies ≃ invertible modules over 𝒪.
why: p finite prime; finitely many supersingular j
origin: native
compute: graph search over ℓ-isogenies from one curve
engines: Sage: sage.modular.ssmod.ssmod {SupersingularModule, supersingular_j, dimension_supersingular_module, Phi_polys} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/ssmod), sage.modular.ssmod.ssmod SupersingularModule.{hecke_matrix, supersingular_points}
formal: new
needs: brandt-modules.brandt-module elliptic-curves.isogeny
test: for p = 11 there are two supersingular j, 0 and 1728; not: all supersingular j lie in F_p.
from: cap:modfrm.brandt-modules; Sage names of the same operation: modular.ssmod.ssmod *

### brandt-modules.jacquet-langlands
kind: theorem
statement: The cuspidal part of the Brandt module of (N prime, M) is Hecke isomorphic over Q to the N-new part of S_2(Γ_0(NM)), with Eisenstein part a line for M = 1.
as-functor: Equivariant isomorphism, unique up to automorphisms commuting with T.
why: finite dimensional semisimple modules over Q
origin: native
compute: compare systems of eigenvalues
engines: none
formal: new
needs: brandt-modules.brandt-matrices modular-forms.newforms
test: N = 37 gives cuspidal dimension 2; not: the isomorphism holds integrally in general.
from: none
