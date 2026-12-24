# species: Combinatorial species
objects: Functors F from finite sets and bijections to finite sets (or to weighted sets, or modules): Joyal species; virtual species as differences; multisort versions on several sets.
morphisms: Natural transformations; isomorphisms of species.
kind: existence
paired-with: a specification by an equation is chosen data
equality: Isomorphism of species: molecular decomposition degree by degree; generating series are weaker invariants.
forgets-to: species.generating-series
parallel-routes: none

### species.species-functor
kind: constructor
statement: Structures F[U], transport F[σ], isomorphism types, automorphism groups; basic species: 0, 1, X, sets E, linear orders L, cycles C, permutations S, subsets, partitions, characteristic of size n, graphs.
as-functor: An object of the functor category [B, FinSet].
why: none
origin: native
compute: finite U
engines: Sage: sage.combinat.species.species GenericCombinatorialSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/species.html), sage.combinat.species.set_species SetSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/set_species.html), sage.combinat.species.linear_order_species LinearOrderSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/linear_order_species.html), sage.combinat.species.cycle_species CycleSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/cycle_species.html), sage.combinat.species.permutation_species PermutationSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/permutation_species.html), sage.combinat.species.subset_species SubsetSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/subset_species.html), sage.combinat.species.partition_species PartitionSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/partition_species.html), sage.combinat.species.characteristic_species {CharacteristicSpecies, EmptySetSpecies, SingletonSpecies} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/characteristic_species.html), sage.combinat.species.empty_species EmptySpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/empty_species.html), sage.combinat.species.library SimpleGraphSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/library.html)
formal: mathlib CategoryTheory.Core, FintypeCat (the functor category of species is built from them) ; new the notion of species and the basic species
needs: 001.map
test: L and S have the same number of structures; not: L ≅ S.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.species.* *

### species.algebra-of-species
kind: functor
statement: Sum, product (F·G)[U] = ⊔F[U_1]×G[U_2], composition F∘G (G[∅] = ∅), derivative F'[U] = F[U+*], pointing, functorial composition, Cartesian product, restriction to sizes.
as-functor: Functors of species; (·,+) symmetric bimonoidal; composition monoidal.
why: G[∅] = ∅ for composition: finiteness
origin: native
compute: direct
engines: Sage: sage.combinat.species.sum_species SumSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/sum_species.html), sage.combinat.species.product_species ProductSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/product_species.html), sage.combinat.species.composition_species CompositionSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/composition_species.html), sage.combinat.species.functorial_composition_species FunctorialCompositionSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/functorial_composition_species.html)
formal: new
needs: species.species-functor
test: S = E·Der; not: F∘G ≅ G∘F.
from: cap:combinatorics.enumeration-and-structures

### species.generating-series
kind: functor
statement: Exponential Σ|F[n]|x^n/n!, type series Σ|F[n]/S_n|x^n, cycle index Z_F ∈ Sym^: ring maps for +, ·; plethysm for ∘; count by cycle type; logarithm and exponential species.
as-functor: Semiring homomorphisms from isomorphism classes.
why: none
origin: native
compute: degreewise
engines: Sage: sage.combinat.species.generating_series {CycleIndexSeries, ExponentialGeneratingSeries, OrdinaryGeneratingSeries} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/generating_series.html), sage.combinat.species.generating_series CycleIndexSeries.{isotype_generating_series, generating_series, derivative, pointing}, sage.combinat.species.species GenericCombinatorialSpecies.{generating_series, isotype_generating_series, cycle_index_series} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/species.html)
formal: new
needs: species.algebra-of-species symmetric-functions.plethysm
test: Z_E = Σh_n; not: the type series of F·G is determined by the exponential series.
from: cap:combinatorics.enumeration-and-structures

### species.recursive
kind: universal
statement: Implicit species Y = H(X,Y) with H(0,0) = 0, ∂H/∂Y(0,0) = 0: unique solution up to unique isomorphism (Joyal); systems; algebraic equation systems for series; Newton iteration.
as-functor: Fixed points; natural in H.
why: contracting condition
origin: native
compute: iteration by degree
engines: Sage: sage.combinat.species.recursive_species CombinatorialSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/recursive_species.html), sage.combinat.species.recursive_species CombinatorialSpecies.define, sage.combinat.species.species GenericCombinatorialSpecies.algebraic_equation_system (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/species.html), sage.combinat.species.library BinaryTreeSpecies (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/library.html)
formal: new
needs: species.algebra-of-species
test: A = X·E(A): rooted trees; not: Y = Y has a unique solution.
from: cap:combinatorics.enumeration-and-structures

### species.isomorphism-types
kind: method
statement: Representatives of orbits F[n]/S_n, canonical labelling, automorphism group of a structure; molecular and atomic decomposition. The type generating series is Z_F(x,x²,x³,…), the cycle index evaluated at powers.
as-functor: Coinvariants functor.
why: none
origin: native
compute: partition backtracking
engines: Sage: sage.combinat.species.structure {GenericSpeciesStructure, IsotypesWrapper} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/structure.html), sage.combinat.species.structure GenericSpeciesStructure.is_isomorphic, sage.combinat.species.species GenericCombinatorialSpecies.isotypes (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/species/species.html)
formal: new
needs: species.species-functor permutations.group-action
test: 11 graphs on 4 points; not: 4 graphs on 4 points.
from: cap:combinatorics.enumeration-and-structures

### species.linear-species
kind: constructor
statement: Functors to R-modules: tensor species, Hopf monoids, S-modules, operads as monoids for composition. Over a field of characteristic 0 with finite-dimensional values they form a semisimple category.
as-functor: Linearization functor from set species; characters give Sym.
why: semisimplicity needs characteristic 0; the definition works over every commutative ring
origin: native
compute: degreewise
engines: none
formal: new
needs: species.algebra-of-species 025.tensor
test: E_+ as an operad is Com; not: linearization is injective on isomorphism classes over Q.
from: none

### species.multisort-molecular
kind: method
statement: k-sort species: functors from k-tuples of finite sets with bijections to finite sets with bijections. Molecular: F ≠ 0 with one isomorphism type of structures. Molecular species up to isomorphism ↔ pairs of n ∈ ℕ^k and a conjugacy class of subgroups H ≤ S_n = S_{n_1}×…×S_{n_k}: F_H = Hom((n_1,…,n_k),−)/H; H is the automorphism group of a structure and n the grade. F_H·F_{H'} = F_{H×H'}. Atomic: molecular, not the unit, and not a product of two molecular species different from the unit. Every molecular species is a product of atomic species in exactly one way up to order (Yeh). Derivative in sort i: ∂_iF_H = ⊕F_{Stab_H(x)}, one term for each orbit of H on the points x of sort i.
as-functor: Bijection from isomorphism classes of transitive S_n-sets to conjugacy classes of subgroups, compatible with products; ∂_i is restriction along adding a point of sort i.
why: finite sets of points: over infinite sets of points the factorization into finitely many atoms fails; one isomorphism type means a transitive action
origin: native
compute: H given by generators: orbits of H on points and centralizer or block computations split off factors; conjugacy of subgroups for equality; list for each n from the subgroup classes of S_n
engines: Sage: MolecularSpecies, AtomicSpecies (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/species.py); GAP: ConjugacyClassesSubgroups (https://docs.gap-system.org/doc/ref/chap39.html)
formal: new
needs: species.isomorphism-types species.algebra-of-species 074.classification permutation-groups.permutation-isomorphism
test: one sort: 11 molecular species of grade 4, 6 of them atomic. not: 4 of them atomic.
from: m:tail-misc:molecular_species

### species.polynomial-ring
kind: constructor
statement: R a commutative ring, k ≥ 0: P_R = free R-module on the k-sort molecular species with F_H·F_{H'} = F_{H×H'}, a ring graded by ℕ^k, isomorphic to the polynomial ring R[atomic species]. For R = ℤ, k = 1 its completion by grade is the ring of virtual species, the group completion of species with finite values under +. Structure: ∂_i (derivations), Cartesian product F×G (bilinear, from the double cosets of S_n), composition F∘G for G without constant term, cycle index Z: P_ℚ → ℚ[p_{i,m}] (ring map). Tilde: F̃[U] = {(s,a) : s ∈ F[U], a ∈ Aut(s)}, F̃_H = ΣF_{C_H(h)} over the classes of h in H; additive and multiplicative.
as-functor: R ↦ P_R is P_ℤ⊗−, natural in R; species with finite support embed as the elements with coefficients in ℕ.
why: commutative R: composition needs λ-operations, given for ℤ by binomial coefficients of virtual species; finite sums only, the infinite ones live in the completion
origin: native
compute: finite sums with subgroups given by generators: products of groups, double cosets, centralizers; factorization in the polynomial ring over a factorial R with factorization of polynomials
engines: Sage: PolynomialSpecies, PolynomialSpeciesElement.{derivative, hadamard_product, factor, tilde} (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/species.py)
formal: mathlib MvPolynomial (the polynomial ring only) ; new the ring of molecular species and its isomorphism and the operations
needs: species.multisort-molecular species.generating-series 022.polynomial-ring 013.is-conjugate
test: the tilde species of E_3 is E_3+X·E_2+C_3. not: the cycle index is injective on P_ℚ (two Klein four-groups in S_6 that are not conjugate give equal cycle indices).
from: m:tail-misc:polynomial_species
