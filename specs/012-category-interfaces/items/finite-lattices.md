# finite-lattices: Finite lattices
objects: a lattice whose underlying set is finite; when nonempty it is bounded and complete. Infinite lattices are excluded because the entries below count elements or remove them one at a time.
morphisms: lattice maps; full subcategory of order-lattices.
kind: existence
paired-with: none
equality: as in order-lattices; all decidable from tables.
forgets-to: finite-lattices.forget-to-lattices
parallel-routes: none

### finite-lattices.is-finite
kind: decision
statement: Whether the underlying set of a lattice is finite; the constructor of the category. The elements are not given an order of enumeration by this property.
as-functor: isomorphism-invariant truth value: functor Core(Lat) → Ω (Ω discrete); not functorial for other morphisms
why: the hypothesis itself.
origin: native
compute: presentation dependent; decided for tables.
engines: none
formal: mathlib FinBddDistLat (for the distributive case)
needs: order-lattices.lattice 005.cardinality
test: divisors of n for n ≥ 1. not: (ℕ_{>0},∣).
from: cat:finite_lattice_posets:FiniteLatticePosets

### finite-lattices.forget-to-lattices
kind: functor
statement: Full inclusion of finite lattices in Lat; preserves finite limits only.
as-functor: fully faithful.
why: finite limits: truth, an infinite power of a two-element lattice is infinite.
origin: native
compute: immediate.
engines: none
formal: lean-categories CasCatalogue.ClassifierIdentity.FinBddLat, CasCatalogue.ClassifierIdentity.FinBddLat.toBddLat (finite bounded lattices with bounded maps); new for all lattice maps and the empty lattice
needs: finite-lattices.is-finite
test: 2² × 2² is finite. not: infinite products of finite lattices are finite.
from: ; mathematics

### finite-lattices.irreducibles-poset
kind: functor
statement: Irr(L): the subposet of elements that are join- or meet-irreducible; L ≅ 008.dedekind-macneille of Irr(L), and Irr(L) is the smallest subposet with that property. Variants: the subposet of join-irreducibles J(L) and of meet-irreducibles M(L).
as-functor: Core(finite lattices) → Core(finite posets).
why: finiteness: truth, [0,1] ⊂ ℝ has every element but 0 join-irreducible and none completely so.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePosets.ParentMethods.irreducibles_poset, join_irreducibles_poset, meet_irreducibles_poset (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_lattice_posets.html)
formal: mathlib SupIrred, InfIrred, DedekindCut (the completion of any poset); new the isomorphism of L with the completion of Irr(L)
needs: order-lattices.join-irreducible 008.dedekind-macneille 008.subposet
test: for divisors of 12: {2,3,4,6}. not: J(M₃) ∪ M(M₃) is all of M₃.
from: op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.irreducibles_poset op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.join_irreducibles_poset op:finite_lattice_posets:FiniteLatticePosets.ParentMethods.meet_irreducibles_poset

### finite-lattices.is-locally-distributive
kind: decision
statement: Join-distributive: for every x the interval from x to the join of its upper covers is distributive (then Boolean). Meet-distributive: L^op is join-distributive. Both together are equivalent to distributivity, and so is either one together with modularity.
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: covers must exist above each x ≠ 1.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.is_join_distributive, is_meet_distributive (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new locally distributive lattices
needs: distributive-lattices.is-distributive 008.covers
test: Boolean lattices. not: M₃ is join-distributive.
from: m:orders:is_join_distributive m:orders:is_meet_distributive

### finite-lattices.day-doubling
kind: constructor
statement: For a convex subset C ⊆ L: L[C] = (L∖C) ∪ (C×{0,1}) with x ≤ y as in L between images, except that for x, y ∈ C one needs also (x,i) ≤ (y,j) ⇒ i ≤ j. L[C] is a lattice and the projection L[C] → L is a lattice map.
as-functor: functor on Core of pairs (L,C); valid for convex C in any lattice.
why: none
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.day_doubling (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) (its documentation states x ≤ y ⇒ (x,1) ≤ (y,0), which fails in the output for x, y ∈ C)
formal: lean-categories CasCatalogue.ClassifierIdentity.DayDoubling (the ordered set for a subset), CasCatalogue.ClassifierIdentity.DayDoubling.bundle (the lattice, for an interval [a,b]); new for convex subsets that are not intervals and the projection to L
needs: order-lattices.lattice 008.interval
test: doubling one point of the 1-chain gives the 2-chain. not: |L[C]| = 2|L| for every C.
from: m:orders:day_doubling

### finite-lattices.adjunct
kind: constructor
statement: For a < b in L with b not covering a, and a lattice K: the set L ⊔ K with the orders of L and K, x < k iff x ≤ a and k < y iff b ≤ y (x, y ∈ L, k ∈ K). A lattice when K is. Finite dismantlable lattices are exactly iterated adjuncts of chains.
as-functor: functor on Core of triples (L; a,b) and K.
why: b not covering a is needed only to keep the covers of L; the finite case is used in the characterization: truth.
origin: native
compute: finite.
engines: Sage: FiniteLatticePoset.adjunct (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new adjunct of lattices
needs: order-lattices.lattice
test: adding one point to 0<x<1 between 0 and 1 gives 2². not: M₃ needs a K with 3 elements.
from: m:orders:adjunct

### finite-lattices.is-dismantlable
kind: decision
statement: Whether L can be reduced to ∅ by removing doubly irreducible elements one at a time, each stage a sublattice (0 and 1 count as removable when irreducible on the other side). Interval dismantlable: repeatedly splitting into a principal filter and a principal ideal down to points. Sublattice dismantlable: the same with splittings into two nonempty sublattices.
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: finitely many removals.
origin: native
compute: finite: dismantling is greedy; order does not matter for the first notion.
engines: Sage: FiniteLatticePoset.is_dismantlable, is_interval_dismantlable, is_sublattice_dismantlable (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new dismantlable lattices
needs: order-lattices.join-irreducible order-lattices.sublattice
test: M₃ is dismantlable and 2³ is interval dismantlable. not: 2³ is dismantlable.
from: m:orders:is_dismantlable m:orders:is_interval_dismantlable m:orders:is_sublattice_dismantlable

### finite-lattices.breadth
kind: map
statement: The largest n such that some n elements have a join different from the join of every proper subfamily; equivalently for meets. L of breadth ≥ n contains 2^n as subposet.
as-functor: isomorphism-invariant value: functor Core(finite lattices) → ℕ (a discrete category); not functorial for other morphisms
why: finiteness ensures a finite value; for infinite L the value lies in ℕ ∪ {∞}: totality.
origin: native
compute: finite L: search over antichains.
engines: Sage: FiniteLatticePoset.breadth (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new breadth of a lattice
needs: join-semilattices.join 008.is-antichain
test: breadth(2^n) = n. not: breadth(M₃) = 3.
from: m:orders:breadth

### finite-lattices.maximal-sublattices
kind: map
statement: The maximal elements among sublattices S ⊊ L; their intersection is the Frattini sublattice Φ(L), the set of elements that can be removed from every generating set. If there are no proper maximal ones, Φ(L) = L.
as-functor: Core(finite lattices) → Sets.
why: finiteness: truth, an infinite lattice may have proper sublattices contained in no maximal one.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.maximal_sublattices, frattini_sublattice (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new Frattini sublattice
needs: order-lattices.sublattices-lattice
test: Φ(divisors of 12) = {1,12}. not: Φ(3-chain) contains the middle element.
from: m:orders:maximal_sublattices m:orders:frattini_sublattice

### finite-lattices.is-planar
kind: decision
statement: Whether the Hasse diagram of L can be drawn in the plane without crossings with x strictly below y whenever x < y. By Platt's theorem: iff the undirected Hasse diagram with an extra edge joining 0 and 1 is a planar graph. Finite planar lattices have order dimension ≤ 2 and conversely.
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: the graph criterion is stated for finite lattices.
origin: native
compute: linear-time planarity test.
engines: Sage: FiniteLatticePoset.is_planar (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: new planar lattices
needs: finite-posets.hasse-diagram
test: M₃ is planar. not: 2³ is planar.
from: m:orders:is_planar

### finite-lattices.is-extremal
kind: decision
statement: Whether |J(L)| = |M(L)| = the number of covers in a longest chain of L. Trim: extremal and with a maximal chain of left modular elements. A finite distributive lattice is trim; trim implies extremal.
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: counting.
origin: native
compute: finite L.
engines: Sage: FiniteLatticePoset.is_extremal, is_left_modular (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html) ; Sage: FiniteLatticePoset.is_trim (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.IsExtremal, CasCatalogue.ClassifierIdentity.IsTrim, CasCatalogue.ClassifierIdentity.IsLeftModular (for nonempty L); new that finite distributive lattices are trim
needs: order-lattices.join-irreducible order-lattices.is-modular-element 008.height-of-element
test: the pentagon is trim. not: M₃ is extremal.
from: m:orders:is_extremal m:orders:is_trim m:orders:is_left_modular cat:lattice_posets:LatticePosets.Extremal cat:lattice_posets:LatticePosets.Trim op:lattice_posets:LatticePosets.SubcategoryMethods.Extremal op:lattice_posets:LatticePosets.SubcategoryMethods.Trim op:lattice_posets:LatticePosets.Extremal.ParentMethods.is_extremal op:lattice_posets:LatticePosets.Trim.ParentMethods.is_trim op:lattice_posets:LatticePosets.Trim.extra_super_categories
