# coxeter-groups: Coxeter groups
objects: A group W that admits a Coxeter system: a generating set S of involutions for which W = <S | (st)^{m(s,t)} = 1>. The set S is not part of the object. Order-theoretic and length notions need a chosen S and are declared here for a pair (W,S), i.e. on objects of coxeter-systems, whenever the statement mentions S.
morphisms: Group homomorphisms.
kind: existence
paired-with: coxeter-systems; coxeter-systems.forget-generators
equality: Equality in W; for a presented system the word problem is solvable by Tits' theorem.
forgets-to: coxeter-groups.inclusion
parallel-routes: none

### coxeter-groups.inclusion
kind: functor
statement: Full inclusion into groups. The dihedral group of order 12 is a Coxeter group in two non-isomorphic ways, of types G2 and A1×A2, so S is not an invariant of W.
as-functor: Fully faithful functor Coxeter groups → 013-groups.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.coxeter_groups CoxeterGroups (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html)
formal: mathlib IsCoxeterGroup
needs: 013.forget-to-monoids
test: S_n is a Coxeter group; not: Z/3 is a Coxeter group.
from: cat:coxeter_groups:CoxeterGroups cat:finite_coxeter_groups:FiniteCoxeterGroups

### coxeter-groups.bruhat-order
kind: method
statement: For a Coxeter system (W,S) with reflections T = ∪ wSw^-1: u ≤ w when there is a chain u → ut → … with increasing lengths, t ∈ T; equivalently some (every) reduced word of w has a subword that is a reduced word of u. Covers u < w with ℓ(w) = ℓ(u)+1.
as-functor: Functor from Coxeter systems (inclusions of parabolic subgroups, isomorphisms) to graded posets; inversion is an automorphism.
why: finitely generated: computability only
origin: native
compute: decidable for every finitely generated system; lifting property along descents
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{bruhat_le, bruhat_lower_covers, bruhat_upper_covers, bruhat_lower_covers_reflections, bruhat_upper_covers_reflections, cover_reflections, lower_cover_reflections} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.{bruhat_graph, bruhat_interval, bruhat_interval_poset}, sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.bruhat_poset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ElementMethods.bruhat_upper_covers; Chevie.jl: bruhatless (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl); Macaulay2: strongBruhatOrder (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2)
formal: new from CoxeterSystem.IsReflection, CoxeterSystem.length ; the subword form from LeanCategories/ForMathlib/Coxeter/StrongExchange.lean:433 (strongExchange) in lean-categories
needs: coxeter-systems.length coxeter-systems.reflections 008.poset
test: in S_3 the Bruhat order has 6 elements and length ranks 1,2,2,1; not: s_1 < s_2 in S_3.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.bruhat_le op:coxeter_groups:CoxeterGroups.ElementMethods.bruhat_lower_covers op:coxeter_groups:CoxeterGroups.ElementMethods.bruhat_lower_covers_reflections op:coxeter_groups:CoxeterGroups.ElementMethods.bruhat_upper_covers op:coxeter_groups:CoxeterGroups.ElementMethods.bruhat_upper_covers_reflections op:coxeter_groups:CoxeterGroups.ElementMethods.cover_reflections op:coxeter_groups:CoxeterGroups.ElementMethods.lower_cover_reflections op:coxeter_groups:CoxeterGroups.ParentMethods.bruhat_graph op:coxeter_groups:CoxeterGroups.ParentMethods.bruhat_interval op:coxeter_groups:CoxeterGroups.ParentMethods.bruhat_interval_poset op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.bruhat_upper_covers op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.bruhat_poset

### coxeter-groups.weak-order
kind: method
statement: Right weak order: u ≤_R w when ℓ(w) = ℓ(u) + ℓ(u^-1w), covers w → ws. It is a meet semilattice, and a lattice exactly when W is finite; intervals [1,w] are finite, and u ≤_R w iff N(u) ⊆ N(w) for the sets N(w) of left inversions.
as-functor: Functor from Coxeter systems with isomorphisms to meet-semilattices; left weak order is its image under inversion.
why: finite: only for being a lattice, since without a longest element two generators of an infinite dihedral group have no upper bound
origin: native
compute: finitely generated systems; descents
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{weak_le, weak_covers, lower_covers, upper_covers, binary_factorizations} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.weak_order_ideal, sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.weak_poset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Macaulay2: weakBruhatOrder (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Permutations.m2)
formal: new from CoxeterSystem.length, CoxeterSystem.IsLeftInversion
needs: coxeter-systems.length coxeter-groups.bruhat-order
test: for S_3 the weak order is a hexagon; not: weak and Bruhat order coincide on S_3.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.binary_factorizations op:coxeter_groups:CoxeterGroups.ElementMethods.lower_covers op:coxeter_groups:CoxeterGroups.ElementMethods.upper_covers op:coxeter_groups:CoxeterGroups.ElementMethods.weak_covers op:coxeter_groups:CoxeterGroups.ElementMethods.weak_le op:coxeter_groups:CoxeterGroups.ParentMethods.weak_order_ideal op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.weak_poset

### coxeter-groups.sorting-and-cambrian
kind: method
statement: For a Coxeter element c = s_1…s_n the c-sorting word of w is the lexicographically first reduced subword of c^∞; w is c-sortable when the supports of successive blocks decrease. For finite W the c-sortable elements form a quotient lattice of the weak order, the Cambrian lattice, with Cat(W) elements; the m-version uses the Garside structure.
as-functor: Functor on triples (W,S,c) with isomorphisms to lattices.
why: finite: number of sortable elements and lattice property
origin: native
compute: finite W; test each element
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{coxeter_sorting_word, is_coxeter_sortable} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.{cambrian_lattice, m_cambrian_lattice} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html)
formal: new
needs: coxeter-groups.weak-order coxeter-systems.coxeter-elements
test: for A2 the Cambrian lattice is a pentagon; not: all 6 elements of S_3 are c-sortable.
from: op:coxeter_groups:CoxeterGroups.ElementMethods.coxeter_sorting_word op:coxeter_groups:CoxeterGroups.ElementMethods.is_coxeter_sortable op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.cambrian_lattice op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.m_cambrian_lattice

### coxeter-groups.shard-and-bhz-orders
kind: method
statement: On a finite W: the shard intersection order, a graded lattice whose relation is contained in the weak order, with rank the number of descents and minimum 1; and the Bergeron-Hohlweg-Zabrocki order u ≤ v ⟺ the parabolic component of v on the support S(u) equals u.
as-functor: Two functors from finite Coxeter systems with isomorphisms to posets.
why: finite: both are defined in the source for finite W; shards need finitely many hyperplanes
origin: native
compute: finite W; compute from covers and parabolic factorizations
engines: Sage: sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ParentMethods.{shard_poset, bhz_poset} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html)
formal: new
needs: coxeter-groups.weak-order coxeter-systems.parabolic-factorization
test: the shard order of S_3 has rank sizes 1,4,1; not: it equals the Bruhat order of S_3.
from: op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.bhz_poset op:finite_coxeter_groups:FiniteCoxeterGroups.ParentMethods.shard_poset

### coxeter-groups.absolute-order
kind: method
statement: With reflection length ℓ_T(w) = least k with w = t_1…t_k, t_i ∈ T: u ≤_T w when ℓ_T(w) = ℓ_T(u) + ℓ_T(u^-1w). For finite W, ℓ_T(w) = codim of the fixed space (Carter). Conjugation acts by automorphisms.
as-functor: Functor from pairs (W,T) with isomorphisms to graded posets.
why: finite: Carter's formula fails for affine groups, where translations have fixed space empty
origin: native
compute: finite W: rank of w-1 in the reflection representation
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ElementMethods.{absolute_le, absolute_length, absolute_covers, absolute_chain, absolute_chain_reflections, reflection_length} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.categories.finite_coxeter_groups FiniteCoxeterGroups.ElementMethods.absolute_length (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_coxeter_groups.html); Chevie.jl: reflection_length (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/PermRoot.jl)
formal: new
needs: coxeter-systems.reflections coxeter-systems.geometric-representation
test: the 3-cycle has reflection length 2; not: ℓ_T = ℓ on S_3 (the longest element has ℓ_T = 1).
from: op:coxeter_groups:CoxeterGroups.ElementMethods.absolute_chain op:coxeter_groups:CoxeterGroups.ElementMethods.absolute_chain_reflections op:coxeter_groups:CoxeterGroups.ElementMethods.absolute_covers op:coxeter_groups:CoxeterGroups.ElementMethods.absolute_le op:coxeter_groups:CoxeterGroups.ElementMethods.absolute_length op:coxeter_groups:CoxeterGroups.ElementMethods.reflection_length op:finite_coxeter_groups:FiniteCoxeterGroups.ElementMethods.absolute_length

### coxeter-groups.is-finite
kind: decision
statement: A finitely generated Coxeter group is finite exactly when the form B of its Coxeter matrix is positive definite; it is infinite and virtually abelian exactly when B is positive semidefinite and degenerate (each component finite or affine, the affine ones of corank 1), and otherwise contains a free group of rank 2.
as-functor: Invariant of the isomorphism class of (W,S).
why: finitely generated: an infinite product type such as A1^∞ has all finite parts positive definite but W is infinite
origin: native
compute: exact arithmetic in a real cyclotomic field, or diagram recognition
engines: Sage: sage.combinat.root_system.coxeter_matrix CoxeterMatrix.is_affine (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_matrix.html), sage.categories.coxeter_groups CoxeterGroups.ParentMethods.coxeter_type (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html); Oscar: is_finite (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/Brueckner.jl); Chevie.jl: coxeter_group (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: new from CoxeterMatrix, with lean-categories LeanCategories/Algebra/CoxeterPlaneData.lean:77 (coxeterGeometricGramMatrixData, the matrix of B)
needs: cartan-types.finite-type-classification coxeter-systems.geometric-representation
test: the (2,3,5) triangle group is finite of order 120; not: the (2,3,6) triangle group is finite.
from: cat:generalized_coxeter_groups:GeneralizedCoxeterGroups.Finite op:coxeter_groups:CoxeterGroups.ParentMethods.coxeter_type cap:combinatorics.enumeration-and-structures

### coxeter-groups.isomorphism
kind: decision
statement: Whether two finite Coxeter groups are isomorphic as groups is decided by their types with the relations I_2(2(2k+1)) ≅ A1 × I_2(2k+1) and B_{2k+1} ≅ A1 × D_{2k+1} (k ≥ 1, D_3 = A_3); for infinite finitely generated ones no general algorithm is stated here.
as-functor: Truth value on pairs of objects of this category; for coxeter-systems it is relabelling of matrices.
why: finite: the listed relations are complete only for finite W
origin: native
compute: types of components; cancellation of A1 factors
engines: Chevie.jl: coxeter_group (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/CoxGroups.jl)
formal: new
needs: coxeter-groups.is-finite
test: W(G2) ≅ W(A1×A2) as groups; not: they are isomorphic as Coxeter systems.
from: none

### coxeter-groups.lower-interval-polynomial
kind: map
statement: For w in a Coxeter group (W,S): F_w(t) = Σ_{x≤w}t^{ℓ(x)} ∈ ℕ[t], x ≤ w in the Bruhat order; degree ℓ(w), leading and constant coefficient 1, F_w = F_{w^{−1}}. For finite W, F_{w_0} is the growth polynomial of W. For a crystallographic W, F_w(q²) is the Poincaré polynomial of the Schubert variety X_w, and F_w is palindromic iff X_w is rationally smooth iff P_{x,w} = 1 for all x ≤ w (Carrell–Peterson); for every Coxeter group Σ_{x≤w}t^{ℓ(x)}P_{x,w}(t) is palindromic.
as-functor: Function on W invariant under inversion and under automorphisms of (W,S); rank generating function of the graded poset [1,w].
why: crystallographic for the variety only; the interval [1,w] is finite in every Coxeter group, also for infinite S
origin: native
compute: W with solvable word problem: list the subwords of a reduced word of w, or the recursion [1,ws] = [1,w] ∪ [1,w]s for ws > w
engines: Sage: CoxGroupElement.poincare_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/libs/coxeter3/coxeter.pyx)
formal: lean-categories LeanCategories/Combinatorics/CoxeterPoincare.lean:33 (coxeterPoincarePolynomialOn, Σt^{ℓ(x)} over a finite subset, and over all of a finite W) ; new for Bruhat intervals and for the theorems
needs: coxeter-groups.bruhat-order coxeter-systems.growth-series hecke-algebras.kazhdan-lusztig-basis
test: A_2, w = s_1s_2s_1: 1+2t+2t²+t³. not: F_w is palindromic for w = s_2s_1s_3s_2 in A_3, where it is 1+3t+5t²+4t³+t⁴.
from: m:tail-rep:lower_interval_polynomial
