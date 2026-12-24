# congruence-uniform-lattices: Finite congruence-uniform lattices
objects: a finite lattice L in which j ↦ cg(j_*, j) is a bijection from join-irreducibles to join-irreducibles of Con(L) and dually for meet-irreducibles; equivalently (Day) L arises from one point by successive doublings of intervals. Also called bounded lattices in the sense of McKenzie; unrelated to having 0 and 1.
morphisms: lattice maps; full subcategory.
kind: both-none
paired-with: none
equality: as in order-lattices.
forgets-to: congruence-uniform-lattices.forget-to-semidistributive-lattices
parallel-routes: none

### congruence-uniform-lattices.is-congruence-uniform
kind: decision
statement: Whether a finite lattice is congruence-uniform, either by counting |J(L)| = |M(L)| = |J(Con L)| or by finding a sequence of interval doublings.
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: truth, the definition counts irreducibles; the infinite analogue is a different class.
origin: native
compute: from order-lattices.congruence-lattice.
engines: Sage: FiniteLatticePoset.is_congruence_uniform (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.congruenceUniform, CasCatalogue.ClassifierIdentity.ConstructibleByIntervalDoubling (the property by interval doublings) ; new for |J(L)| = |M(L)| = |J(Con L)| and the decision
needs: order-lattices.congruence-lattice order-lattices.join-irreducible
test: the pentagon. not: M₃.
from: m:orders:is_congruence_uniform cat:lattice_posets:LatticePosets.CongruenceUniform op:lattice_posets:LatticePosets.SubcategoryMethods.CongruenceUniform op:lattice_posets:LatticePosets.CongruenceUniform.ParentMethods.is_congruence_uniform

### congruence-uniform-lattices.forget-to-semidistributive-lattices
kind: functor
statement: Congruence-uniform lattices are semidistributive; the inclusion is full. The class is closed under sublattices, finite products and quotients, and contains every finite distributive lattice.
as-functor: fully faithful.
why: finite products: truth, the category contains only finite lattices.
origin: native
compute: immediate.
engines: none
formal: new (theorem between lean-categories CasCatalogue.ClassifierIdentity.congruenceUniform and CasCatalogue.ClassifierIdentity.semidistributive, and the closure properties)
needs: congruence-uniform-lattices.is-congruence-uniform semidistributive-lattices.is-semidistributive
test: Tamari lattices are in the image of the composite to lattices. not: every finite semidistributive lattice is congruence-uniform.
from: op:lattice_posets:LatticePosets.CongruenceUniform.extra_super_categories op:lattice_posets:DistributiveLattices.extra_super_categories; Day 1979

### congruence-uniform-lattices.edge-labelling
kind: map
statement: For each cover x ⋖ y, the unique join-irreducible j with cg(x,y) = cg(j_*, j) (brick colouring in representation theory). The labels of the lower covers of y are the canonical joinands of y.
as-functor: Core → edge-labelled Hasse diagrams.
why: none
origin: native
compute: from congruence-uniform-lattices.is-congruence-uniform.
engines: Sage develop, not in release 10.9: LatticePosets.CongruenceUniform.ParentMethods.brick_coloring (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html)
formal: new join-irreducible labelling of covers
needs: order-lattices.congruence congruence-uniform-lattices.is-congruence-uniform semidistributive-lattices.canonical-join-representation
test: in 2^n the cover S ⋖ S∪{i} has label {i}. not: parallel sides of the square in 2² have different labels.
from: op:lattice_posets:LatticePosets.CongruenceUniform.ParentMethods.brick_coloring

### congruence-uniform-lattices.core-label-order
kind: functor
statement: On the same set: x ⊑ y iff Ψ(x) ⊆ Ψ(y), where Ψ(x) is the set of labels of covers in the interval [x_↓, x], x_↓ the meet of x and its lower covers. A partial order in which 0 is least, generally not a lattice (shard intersection order for regions).
as-functor: Core(congruence-uniform) → Core(PartOrd), identity on elements.
why: none
origin: native
compute: finite L.
engines: Sage develop, not in release 10.9: LatticePosets.CongruenceUniform.ParentMethods.core_label_order (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lattice_posets.html)
formal: new core label order
needs: congruence-uniform-lattices.edge-labelling
test: of the Tamari lattice on 14 elements: noncrossing partitions of a 4-set. not: the core label order of the pentagon is the pentagon.
from: op:lattice_posets:LatticePosets.CongruenceUniform.ParentMethods.core_label_order

### congruence-uniform-lattices.doubling-class
kind: decision
statement: Whether a finite lattice arises from one point by doublings of convex sets of a stated type: intervals (congruence-uniform); lower or upper pseudo-intervals, i.e. convex sets with a unique minimal or a unique maximal element (lower or upper bounded); arbitrary convex sets (congruence normal).
as-functor: isomorphism-invariant truth value: functor Core(finite lattices) → Ω (Ω discrete); not functorial for other morphisms
why: finitely many steps: truth of the characterization.
origin: native
compute: finite L, by congruence computations.
engines: Sage: FiniteLatticePoset.is_constructible_by_doublings (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html)
formal: lean-categories CasCatalogue.ClassifierIdentity.DayDoubling, CasCatalogue.ClassifierIdentity.ConstructibleByIntervalDoubling (the interval case) ; new for pseudo-intervals and arbitrary convex sets
needs: finite-lattices.day-doubling
test: 2² by interval doublings. not: M₃ by convex doublings.
from: m:orders:is_constructible_by_doublings
