# affine-crystals: Crystals for affine types without highest weight
objects: Finite regular crystals for U_q'(g), g affine, weights in P/Zδ (chosen datum: affine Cartan type with node 0): in particular Kirillov-Reshetikhin crystals B^{r,s} and tensor products of them; and their affinizations with weights in P.
morphisms: Crystal morphisms for the affine index set; restriction to I∖{0} gives classical morphisms.
kind: existence
paired-with: none
equality: Finite sets; isomorphism of connected simple crystals is decided by matching one extremal element and searching the graph.
forgets-to: affine-crystals.forget-to-crystals affine-crystals.classical-restriction
parallel-routes: none

### affine-crystals.forget-to-crystals
kind: functor
statement: The underlying U_q'-crystal; closed under tensor products; not closed under duals of the same shape except by diagram automorphisms.
as-functor: Fully faithful monoidal functor.
why: none
origin: native
compute: none
engines: Sage: sage.categories.loop_crystals {LoopCrystals, RegularLoopCrystals, KirillovReshetikhinCrystals} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html)
formal: new
needs: crystals.forget-to-sets
test: a non-trivial B^{r,s} has no highest weight element for the full index set; not: weights lie in P with a δ component.
from: cat:loop_crystals:KirillovReshetikhinCrystals cat:loop_crystals:KirillovReshetikhinCrystals.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.ParentMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods cat:loop_crystals:LoopCrystals cat:loop_crystals:LoopCrystals.ParentMethods cat:loop_crystals:RegularLoopCrystals cat:loop_crystals:RegularLoopCrystals.ElementMethods; Sage names of the same operation: categories.loop_crystals *Methods categories.loop_crystals *TensorProducts

### affine-crystals.classical-restriction
kind: functor
statement: Restriction along I_0 = I∖{0}: a finite regular crystal of finite type, decomposed into B(λ)'s.
as-functor: Monoidal functor to regular crystals of the classical type.
why: removing one node of a connected affine diagram leaves a finite type, so the restriction is a finite union of highest weight crystals
origin: native
compute: finite
engines: Sage: sage.combinat.crystals.kirillov_reshetikhin KirillovReshetikhinGenericCrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/kirillov_reshetikhin.html), sage.combinat.crystals.affine AffineCrystalFromClassical (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/affine.html), sage.categories.loop_crystals RegularLoopCrystals.ElementMethods (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html)
formal: new
needs: affine-crystals.forget-to-crystals highest-weight-crystals.highest-weight-elements
test: B^{1,1} of A_n^(1) restricts to B(Λ_1); not: B^{r,s} is always classically connected.
from: cat:loop_crystals:RegularLoopCrystals.ElementMethods cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.affine *

### affine-crystals.from-promotion
kind: constructor
statement: A classical crystal B with a bijection pr of finite order inducing the diagram rotation or automorphism σ (pr∘f_i = f_{σ(i)}∘pr): defines f_0 = pr^{-1}∘f_{σ(0)}∘pr. In type A pr is Schützenberger promotion on rectangles.
as-functor: Functor from classical crystals with automorphism to affine crystals.
why: the relation pr∘f_i = f_{σ(i)}∘pr has to close up around the σ-orbit: pr^n must commute with the operators, which holds when pr has finite order n
origin: native
compute: finite
engines: Sage: sage.combinat.crystals.affine AffineCrystalFromClassicalAndPromotion (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/affine.html), sage.combinat.crystals.affine AffineCrystalFromClassicalAndPromotion.{automorphism, inverse_automorphism}, sage.combinat.crystals.kirillov_reshetikhin KirillovReshetikhinCrystalFromPromotion (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/kirillov_reshetikhin.html)
formal: new
needs: affine-crystals.classical-restriction
test: pr has order n on rectangular tableaux with entries ≤ n; not: pr has order n on every shape.
from: cap:combinatorics.enumeration-and-structures

### affine-crystals.kirillov-reshetikhin
kind: constructor
statement: B^{r,s}, r ∈ I_0, s ≥ 1: crystal basis of the KR module W^{r,s}(a) (exists for all non-exceptional types); classical decomposition by removing dominoes or boxes from the r×s rectangle, realized by promotion, by ± diagrams, by similarity or virtualization.
as-functor: Functor on nothing but isomorphisms: the object is determined by (type,r,s).
why: none
origin: native
compute: non-exceptional types and some exceptional nodes; others through LS paths for s = 1
engines: Sage: sage.combinat.crystals.kirillov_reshetikhin {KirillovReshetikhinCrystal, KashiwaraNakashimaTableaux, KR_type_A, KR_type_vertical, KR_type_spin, KR_type_box, KR_type_Bn, KR_type_C, KR_type_E6, KR_type_E7, PMDiagram, AmbientRetractMap, CrystalDiagramAutomorphism, KirillovReshetikhinCrystalFromLSPaths} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/kirillov_reshetikhin.html), sage.combinat.rigged_configurations.kr_tableaux KirillovReshetikhinTableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/kr_tableaux.html)
formal: new
needs: affine-crystals.from-promotion crystals.virtualization
test: for D_n^(1), B^{2,1} ≅ B(Λ_2)⊕B(0) classically; not: B^{2,1} is classically irreducible in type D_4^(1).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.kirillov_reshetikhin * combinat.rigged_configurations.kr_tableaux *

### affine-crystals.level-and-perfectness
kind: decision
statement: Level of b: <c,φ(b)>; B is perfect of level ℓ if min <c,ε(b)> = ℓ, B⊗B is connected, there is a weight with unique extremal element, and ε, φ are bijections from minimal elements to dominant weights of level ℓ.
as-functor: Property, invariant under isomorphism.
why: none
origin: native
compute: finite B
engines: Sage: sage.categories.loop_crystals KirillovReshetikhinCrystals.ParentMethods.{is_perfect, level, cardinality, maximal_vector, module_generator, classically_highest_weight_vectors} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html), sage.categories.loop_crystals KirillovReshetikhinCrystals.ParentMethods.{b_sharp, r, s, affinization, R_matrix, q_dimension}
formal: new
needs: affine-crystals.kirillov-reshetikhin
test: B^{r,s} of A_n^(1) is perfect of level s; not: B^{1,1} of C_n^(1) is perfect of level 1.
from: cat:loop_crystals:KirillovReshetikhinCrystals.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.ParentMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods op:loop_crystals:KirillovReshetikhinCrystals.ElementMethods.energy_function op:loop_crystals:KirillovReshetikhinCrystals.ElementMethods.lusztig_involution op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.R_matrix op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.affinization op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.b_sharp op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.cardinality op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.classical_decomposition op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.classically_highest_weight_vectors op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.is_perfect op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.level op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.local_energy_function op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.maximal_vector op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.module_generator op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.q_dimension op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.r op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.s op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.affine_grading op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.e_string_to_ground_state op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.energy_function op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.cardinality op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.classically_highest_weight_vectors op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.maximal_vector op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.one_dimensional_configuration_sum op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.extra_super_categories op:loop_crystals:KirillovReshetikhinCrystals.super_categories; Sage names of the same operation: categories.loop_crystals KirillovReshetikhinCrystals.*

### affine-crystals.combinatorial-r-matrix
kind: map
statement: For KR crystals B, B' the unique isomorphism R: B⊗B' → B'⊗B of affine crystals; satisfies the Yang-Baxter equation, together with the local energy H: B⊗B' → Z.
as-functor: Symmetric structure on the groupoid of tensor products of KR crystals (R_{B',B} inverse to R_{B,B'}); natural for isomorphisms.
why: B⊗B' connected: holds for KR crystals, gives uniqueness
origin: native
compute: walk in the connected graph
engines: Sage: sage.categories.loop_crystals KirillovReshetikhinCrystals.ParentMethods.R_matrix (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html)
formal: new
needs: affine-crystals.kirillov-reshetikhin crystals.crystal-morphism-from-generators
test: R_{B',B}∘R_{B,B'} = id; not: R(b⊗b') = b'⊗b in general.
from: op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.R_matrix

### affine-crystals.energy-function
kind: method
statement: Local energy H, constant on classical components, changing by ±1 under e_0 according to which factor moves in B⊗B' and in R(b⊗b'); global D on tensor products = Σ H after moving factors by R + Σ D_i. Normalized to 0 on a chosen element.
as-functor: Function on objects with normalization; D is additive for concatenation up to R.
why: none
origin: native
compute: finite walks
engines: Sage: sage.categories.loop_crystals LocalEnergyFunction (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html), sage.categories.loop_crystals KirillovReshetikhinCrystals.ParentMethods.local_energy_function, sage.categories.loop_crystals KirillovReshetikhinCrystals.ElementMethods.{energy_function, lusztig_involution}, sage.categories.loop_crystals KirillovReshetikhinCrystals.TensorProducts.ElementMethods.{energy_function, affine_grading, e_string_to_ground_state}
formal: new
needs: affine-crystals.combinatorial-r-matrix
test: H is constant under e_i for i ≠ 0; not: H is constant under e_0.
from: cat:loop_crystals:KirillovReshetikhinCrystals cat:loop_crystals:KirillovReshetikhinCrystals.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.ParentMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods cat:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods cat:loop_crystals:LocalEnergyFunction cat:loop_crystals:LoopCrystals cat:loop_crystals:LoopCrystals.ParentMethods cat:loop_crystals:RegularLoopCrystals cat:loop_crystals:RegularLoopCrystals.ElementMethods op:loop_crystals:KirillovReshetikhinCrystals.ElementMethods.energy_function op:loop_crystals:KirillovReshetikhinCrystals.ElementMethods.lusztig_involution op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.R_matrix op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.affinization op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.b_sharp op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.cardinality op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.classical_decomposition op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.classically_highest_weight_vectors op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.is_perfect op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.level op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.local_energy_function op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.maximal_vector op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.module_generator op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.q_dimension op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.r op:loop_crystals:KirillovReshetikhinCrystals.ParentMethods.s op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.affine_grading op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.e_string_to_ground_state op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ElementMethods.energy_function op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.cardinality op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.classically_highest_weight_vectors op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.maximal_vector op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.one_dimensional_configuration_sum op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.extra_super_categories op:loop_crystals:KirillovReshetikhinCrystals.super_categories op:loop_crystals:LoopCrystals.ParentMethods.digraph op:loop_crystals:LoopCrystals.ParentMethods.weight_lattice_realization op:loop_crystals:LoopCrystals.example op:loop_crystals:LoopCrystals.super_categories op:loop_crystals:RegularLoopCrystals.ElementMethods.classical_weight op:loop_crystals:RegularLoopCrystals.super_categories; Sage names of the same operation: categories.loop_crystals *

### affine-crystals.one-dimensional-sums
kind: method
statement: X(λ,B;q) = Σ q^{D(b)} over classically highest weight b of weight λ in B = ⊗B^{r_i,s_i}; full graded character Σ q^{D(b)}e^{wt b}, a t = 0 specialization of Macdonald polynomials when all s_i = 1 and the type is untwisted.
as-functor: Function on multisets of factors, independent of order.
why: none
origin: derived affine-crystals.energy-function highest-weight-crystals.highest-weight-elements
compute: finite
engines: Sage: sage.combinat.crystals.littelmann_path CrystalOfProjectedLevelZeroLSPaths.one_dimensional_configuration_sum (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/littelmann_path.html), sage.categories.loop_crystals KirillovReshetikhinCrystals.TensorProducts.ParentMethods.one_dimensional_configuration_sum (https://doc.sagemath.org/html/en/reference/categories/sage/categories/loop_crystals.html)
formal: new
needs: affine-crystals.energy-function
test: type A, all B^{1,1}: Kostka-Foulkes polynomials up to normalization; not: X depends on the order of the factors.
from: op:loop_crystals:KirillovReshetikhinCrystals.TensorProducts.ParentMethods.one_dimensional_configuration_sum cap:combinatorics.enumeration-and-structures

### affine-crystals.projected-level-zero-paths
kind: constructor
statement: LS paths of shape a level-zero dominant weight λ, projected modulo δ: isomorphic to ⊗(B^{r,1})^{⊗ m_r} (Naito-Sagaki); for untwisted types described by the quantum Bruhat graph, with energy.
as-functor: Isomorphism of affine crystals with a tensor product of column KR crystals.
why: none
origin: native
compute: quantum Bruhat graph paths
engines: Sage: sage.combinat.crystals.littelmann_path CrystalOfProjectedLevelZeroLSPaths (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/littelmann_path.html)
formal: new
needs: affine-crystals.kirillov-reshetikhin coxeter-groups.bruhat-order
test: for λ = Λ_1-Λ_0 in A_2^(1) there are 3 paths; not: the unprojected component is finite.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.littelmann_path CrystalOfProjectedLevelZeroLSPaths.*

### affine-crystals.affinization
kind: functor
statement: Aff(B) = {b(m) : m ∈ Z}, e_i raising m by δ_{i0}; weights in P with wt(b(m)) = wt(b)+mδ.
as-functor: Functor from U_q'-crystals to U_q-crystals.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.affinization AffinizationOfCrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/affinization.html)
formal: new
needs: affine-crystals.forget-to-crystals
test: it is infinite for non-empty B; not: Aff(B⊗B') ≅ Aff(B)⊗Aff(B').
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.affinization *

### affine-crystals.kyoto-path-model
kind: constructor
statement: For B perfect of level ℓ and λ dominant of level ℓ: B(λ) ≅ sequences …⊗b_2⊗b_1 in B that agree with the ground state path from some point on.
as-functor: Isomorphism B(λ) ≅ B(λ')⊗B iterated, λ' = ε of the minimal element with φ = λ.
why: perfect: otherwise the ground state path does not exist; finitely many factors differ
origin: native
compute: finite truncation
engines: Sage: sage.combinat.crystals.kyoto_path_model KyotoPathModel (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/kyoto_path_model.html)
formal: new
needs: affine-crystals.level-and-perfectness highest-weight-crystals.highest-weight-crystal
test: for A_1^(1), B^{1,1}: paths eventually alternating; not: arbitrary infinite sequences belong to B(Λ_0).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.kyoto_path_model *

### affine-crystals.soliton-cellular-automata
kind: constructor
statement: Affine type with KR crystals B^{r,s}, r ∈ I_0 fixed, u ∈ B^{r,1} and u_s ∈ B^{r,s} the maximal elements. States: p = …⊗p_1⊗p_0, p_i ∈ B^{r,1}, almost all p_i = u. Evolution T_s: the carrier u_s is moved through p by the combinatorial R-matrices, R(p⊗u_s) = u_s⊗T_s(p), well defined because R(u⊗u_s) = u_s⊗u and the carrier returns to u_s after finitely many vacuum factors. T_s T_t = T_t T_s by the Yang–Baxter equation; each T_s commutes with the classical operators that keep u. Carriers from another node a ∈ I_0 are allowed when they return to a fixed element. Periodic version: p in a finite tensor power and T_s(p) with R(p⊗v) = v⊗T_s(p) for a v ∈ B^{r,s}, where such v exists and the result does not depend on it.
as-functor: (States,T_s) is a dynamical system on a set with an action of the classical operators that keep u; natural for isomorphisms of affine Cartan data.
why: almost all factors u: otherwise the infinite product of R-matrices has no starting carrier
origin: native
compute: finite: one R-matrix for each factor from the first change until the carrier is u_s again
engines: Sage: SolitonCellularAutomata.evolve, PeriodicSolitonCellularAutomata.evolve (https://github.com/sagemath/sage/blob/10.9/src/sage/dynamics/cellular_automata/solitons.py)
formal: new
needs: affine-crystals.combinatorial-r-matrix affine-crystals.kirillov-reshetikhin dynamical-systems.system
test: type A_1^{(1)}, r = 1 (box-ball system): an isolated block of k balls moves min(k,s) places under T_s. not: T_1 = T_2 on all states.
from: m:tail-rep:soliton_cellular_automata
