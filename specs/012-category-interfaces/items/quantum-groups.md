# quantum-groups: Quantized enveloping algebras
objects: For a symmetrizable Cartan matrix with chosen symmetrized form (α_i|α_j), a commutative ring R and q ∈ R^× (generic: R = Q(q)): the Hopf R-algebra U_q(g) on E_i, F_i, K_μ (μ in a chosen lattice between Q and P) with K_μE_iK_μ^-1 = q^{(μ|α_i)}E_i, [E_i,F_j] = δ_ij(K_i-K_i^-1)/(q_i-q_i^-1), and q-Serre relations; q_i = q^{(α_i|α_i)/2} with q_i-q_i^-1 ∈ R^×.
morphisms: Hopf algebra homomorphisms (algebra homomorphisms where stated); base change along ring maps preserving q.
kind: chosen
paired-with: none
equality: Coordinates in a PBW basis for finite type; for general type, equality is decided weight by weight with the bilinear form.
forgets-to: quantum-groups.forget-to-hopf-algebras
parallel-routes: none

### quantum-groups.forget-to-hopf-algebras
kind: functor
statement: Coproduct ΔE_i = E_i⊗1+K_i⊗E_i, ΔF_i = F_i⊗K_i^-1+1⊗F_i, K group-like (one of several conventions; the convention is part of the object). Neither commutative nor cocommutative.
as-functor: Functor to Hopf algebras.
why: none
origin: native
compute: direct on generators
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap {QuantumGroup, QuantumGroupHomset, QuantumGroupMorphism} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html); GAP QuaGroup: QuantizedUEA (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gd), UseTwistedHopfStructure (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/tensor.gd), ComultiplicationMap, AntipodeMap, CounitMap
formal: new
needs: 075.free-algebra cartan-types.generalized-cartan-matrix
test: S(E_i) = -K_i^-1E_i; not: Δ is cocommutative.
from: cap:algebras.quantum-group cap:algebras.quantum-group-modules cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap QuantumGroup*

### quantum-groups.generators-and-triangular
kind: method
statement: Generators E_i, F_i, K_i; U = U^-⊗U^0⊗U^+ as modules. For q generic, or in finite type with the [m]_{q_i} occurring in the q-Serre relations invertible, U_q^- ("lower half") is free with weight spaces of Kostant dimension. Where [n]_{q_i}! is invertible: quantized divided powers E_i^{(n)} = E_i^n/[n]_{q_i}!.
as-functor: Natural in the datum.
why: invertibility: at a primitive 3rd root of unity [3]_q = 0, so E_i^3 has no divided power inside U_q
origin: native
compute: PBW monomials
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroup.{E, F, K, K_inverse, E_simple, F_simple, lower_half, q} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html), sage.algebras.quantum_groups.quantum_group_gap {LowerHalfQuantumGroup, projection_lower_half}; GAP QuaGroup: PBWElements (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gd), PrincipalMonomial
formal: new
needs: quantum-groups.forget-to-hopf-algebras
test: E_i and F_j commute for i ≠ j; not: E_1 and E_2 commute in type A_2.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap LowerHalfQuantumGroup*

### quantum-groups.pbw-basis
kind: constructor
statement: Finite type: for a reduced word of w_0 the root vectors E_β = T_{i_1}…T_{i_{k-1}}(E_{i_k}) and the ordered monomials in them form a basis of U^+ (q generic); the word is chosen data. Commutation relations between root vectors by Levendorskii-Soibelman.
as-functor: Family of bases indexed by the reduced words of w_0; with divided powers, the bases of two words span the same Z[q^-1]-lattice and agree modulo q^-1 up to a bijection.
why: finite type: finitely many positive roots
origin: native
compute: finite type
engines: GAP QuaGroup: QuantizedUEA (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gd), PBWElements (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gd), LongestWeylWord (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/roots.gd); Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroup.E (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html)
formal: new
needs: quantum-groups.generators-and-triangular coxeter-systems.reduced-words
test: for A_2 E_{12} = E_1E_2 - q^{∓1}E_2E_1; not: E_β does not depend on the word for non-simple β.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations

### quantum-groups.braid-group-action
kind: map
statement: Lusztig automorphisms T_i of the algebra U_q(g) satisfying braid relations; also on integrable modules; T_w for w ∈ W by reduced words.
as-functor: Action of the braid group by algebra (not coalgebra) automorphisms.
why: [m]_{q_i}! invertible for m ≤ -a_ij: T_i(E_j) contains the divided powers E_i^{(m)}
origin: native
compute: on generators
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroup.Element.braid_group_action (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html); GAP QuaGroup: AutomorphismTalpha (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/isom.gd)
formal: new
needs: quantum-groups.forget-to-hopf-algebras coxeter-systems.braid-group
test: T_i(K_μ) = K_{s_iμ}; not: T_i² = id.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations

### quantum-groups.involutions
kind: map
statement: bar (q ↦ q^-1, fixing E_i, F_i, K ↦ K^-1; semilinear), ω (E_i ↔ F_i, K ↦ K^-1; coalgebra anti-automorphism), τ (algebra anti-automorphism fixing E_i, F_i, K ↦ K^-1).
as-functor: Each is an involution, natural for diagram automorphisms.
why: bar: needs a ring automorphism of R with q ↦ q^-1, as for R = Q(q); it does not exist for R = Q, q = 2
origin: native
compute: on generators
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroup.Element.{bar, omega, tau} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html); GAP QuaGroup: BarAutomorphism (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/isom.gd), AutomorphismOmega, AntiAutomorphismTau, DiagramAutomorphism
formal: new
needs: quantum-groups.forget-to-hopf-algebras
test: bar(qE_1) = q^-1E_1; not: ω is an algebra anti-automorphism.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations

### quantum-groups.canonical-basis
kind: method
statement: Generic q. Finite type: the unique bar-invariant basis of U_q^- congruent to a PBW basis (divided powers) modulo q^-1 (or q) times its Z[q^-1]-span; symmetrizable type: the same with the crystal lattice of U_q^- in place of the PBW span; indexed by B(∞); acts on a highest weight vector giving bases of V(λ) and zeros.
as-functor: Independent of the reduced word; functorial for diagram automorphisms.
why: finite type for the PBW description: only there does w_0 give a PBW basis; generic q: bar and the lattice at q = ∞ live over Q(q)
origin: native
compute: finite type, one weight at a time
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap LowerHalfQuantumGroup.canonical_basis_elements (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html); GAP QuaGroup: CanonicalBasis (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gi), Strings (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gd), StringMonomial
formal: new
needs: quantum-groups.pbw-basis quantum-groups.involutions highest-weight-crystals.infinity-crystal
test: for A_1 it is F^{(n)}; not: every PBW monomial is canonical in type A_2.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations

### quantum-groups.r-matrix
kind: map
statement: On the tensor product of integrable modules of finite type the isomorphism R: V⊗W → W⊗V from the quasi-R-matrix and weights; natural, satisfies the hexagon axioms; braids the category of type 1 finite-dimensional modules when q has enough roots (order of P/Q).
as-functor: Braiding natural transformation.
why: finite type: the quasi-R-matrix acts by finite sums
origin: native
compute: finite-dimensional modules
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroupModule.R_matrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html); GAP QuaGroup: RMatrix (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/rmat.gd)
formal: new
needs: quantum-group-representations.tensor-product
test: for V = 2-dim of sl_2 eigenvalues are proportional to q and -q^-1; not: R² = 1.
from: cap:algebras.quantum-group-modules cap:algebras.quantum-groups-and-representations

### quantum-groups.q-numbers
kind: method
statement: [n]_q = (q^n-q^-n)/(q-q^-1) = q^{n-1}+…+q^{1-n}, factorial and Gaussian binomials in Z[q^{±1}]; the unbalanced version satisfies (v^n-1)/(v-1) = q^{n-1}[n]_q for v = q².
as-functor: Ring homomorphism evaluation in q: elements of Z[q^±1].
why: none
origin: native
compute: exact
engines: Sage: sage.algebras.quantum_groups.q_numbers {q_int, q_factorial, q_binomial} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/q_numbers.html); GAP QuaGroup: GaussNumber (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/basic.gd), GaussianFactorial, GaussianBinomial
formal: new
needs: 022.polynomial-ring
test: [2] = q+q^-1; not: [4 choose 2] = [6].
from: cap:algebras.q-numbers cap:algebras.quantum-groups-and-representations

### quantum-groups.q-onsager
kind: constructor
statement: The q-Onsager algebra O_q: generators A_0, A_1 with the q-Dolan-Grady relations, PBW basis of root vectors B; its alternating central extension: generators W_{-k}, W_{k+1}, G_{k+1}, G~_{k+1} (k ≥ 0) with PBW basis, isomorphic to O_q ⊗ Q(q)[z_1,z_2,…] (Terwilliger); † and Lusztig-type automorphism σ.
as-functor: Object in R,q; O_q (not its central extension) is a coideal subalgebra of U_q(sl_2^).
why: none
origin: native
compute: PBW reduction
engines: Sage: sage.algebras.quantum_groups.ace_quantum_onsager ACEQuantumOnsagerAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/ace_quantum_onsager.html), sage.algebras.quantum_groups.ace_quantum_onsager ACEQuantumOnsagerAlgebra.{dagger, sigma, quantum_onsager_pbw_generator}
formal: new
needs: 075.free-algebra lie-algebras.onsager
test: † is an involution; not: A_0 and A_1 commute.
from: cap:algebras.ace-quantum-onsager cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.ace_quantum_onsager *

### quantum-groups.fock-space
kind: constructor
statement: Level ℓ Fock space for U_q(sl^_e) with multicharge: basis of ℓ-partitions |λ>, f_i|λ> = Σ q^{N_i(λ,μ)}|μ> over μ/λ an i-box; highest weight submodule from the empty partition; canonical basis G(μ) = Σ d_{λμ}(q)|λ> with d_{μμ} = 1 and d ∈ qN[q] for λ ≠ μ, for the highest weight submodule by the LLT algorithm; approximation basis A. Truncated version by number of rows.
as-functor: Integrable module; one object for each multicharge.
why: none
origin: native
compute: one weight space
engines: Sage: sage.algebras.quantum_groups.fock_space {FockSpace, FockSpaceTruncated} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/fock_space.html), sage.algebras.quantum_groups.fock_space FockSpace.{F, A, G}
formal: new
needs: integer-partitions.partition quantum-groups.involutions
test: e = 2: G(2) = |2>+q|1,1>; not: d_{λμ}(q) is always 0 or 1.
from: cap:algebras.fock-space cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.fock_space *

### quantum-groups.homomorphisms
kind: constructor
statement: Algebra homomorphisms U_q(g) → A given by images of E_i, F_i, K_i satisfying the relations; characters are K_i ↦ ±1 for sl_2-triples; automorphism from torus and diagrams.
as-functor: Universal property of the presentation.
why: none
origin: native
compute: check relations in A
engines: GAP QuaGroup: QEAHomomorphism (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/isom.gd), QEAAutomorphism, QEAAntiAutomorphism; Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroupMorphism.im_gens (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html)
formal: new
needs: quantum-groups.forget-to-hopf-algebras
test: E_i ↦ c_iE_i, F_i ↦ c_i^-1F_i is an automorphism; not: E_i ↦ F_i, F_i ↦ E_i, K_i ↦ K_i is one.
from: cap:algebras.quantum-group cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap QuantumGroupMorphism*

### quantum-groups.specialization
kind: functor
statement: Lusztig's integral form over Z[q^±1] with divided powers, specialized at any q ∈ R^×, roots of unity included; at q = 1 modulo K_i-1 it gives the hyperalgebra, U(g) in characteristic 0.
as-functor: Base change along Z[q^±1] → R.
why: none
origin: native
compute: direct
engines: GAP QuaGroup: QuantizedUEA (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gd)
formal: lean-categories LeanCategories/Algebra/KostantIntegralFormData.lean:45 (kostantIntegralFormData, the subring of U(g) generated by divided powers, the form at q = 1) ; new for Lusztig's form over ℤ[q^{±1}], its specializations and the comparison at q = 1
needs: quantum-groups.pbw-basis 025.extension-of-scalars
test: dim of weight spaces of U^- is unchanged; not: at a primitive 3rd root of unity E_1³ ≠ 0 in the integral form.
from: none
