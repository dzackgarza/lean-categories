# hyperplane-arrangements: Hyperplane arrangements
objects: (V,𝒜) with V an affine space of finite dimension over a field K and 𝒜 a finite set (or multiset with multiplicities) of affine hyperplanes; locally finite arrangements over ordered fields
morphisms: affine isomorphisms carrying 𝒜 to 𝒜'; more generally affine maps whose preimages of hyperplanes of 𝒜' are in 𝒜 or V
kind: both-none
paired-with: chosen ordered normals (vector configurations) in hyperplane-arrangements.from-normals
equality: of sets of hyperplanes; combinatorial (matroid) equivalence separate
forgets-to: hyperplane-arrangements.to-lattice
parallel-routes: none


### hyperplane-arrangements.from-normals
kind: constructor
statement: List of (a_i,b_i), a_i ≠ 0 ↦ {a_i·x = b_i}; central if all contain a point; essential if normals span; essentialization, cone (adding hyperplane at infinity), product, braid, Shi, Catalan, Linial, reflection, graphical arrangements.
as-functor: Functor from configurations modulo scaling.
why: finite: definition; affine arrangement of a Weyl group is locally finite
origin: native
compute: Normalize equations.
engines: Sage: HyperplaneArrangementElement, HyperplaneArrangementElement.essentialization, HyperplaneArrangementElement.cone, HyperplaneArrangementLibrary (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html); Macaulay2: arrangement, typeA (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/HyperplaneArrangements/html/index.html)
formal: new (affine subspaces)
needs: 025.forget-to-sets
test: Braid A_2: x=y, y=z, x=z. not: braid arrangement in K³ is essential.
from: cap:discrete-geometry.hyperplane-arrangements

### hyperplane-arrangements.to-lattice
kind: functor
statement: L(𝒜) = nonempty intersections by reverse inclusion with bottom V: geometric semilattice, geometric lattice iff 𝒜 is central; the matroid of the normals has L(𝒜) as its lattice of flats for central 𝒜, in general that of the cone c𝒜 is used; rank.
as-functor: Isomorphisms to poset isomorphisms.
why: none
origin: native
compute: Linear algebra closure.
engines: Sage: HyperplaneArrangementElement.intersection_poset, HyperplaneArrangementElement.matroid (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html); Macaulay2: flats (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/HyperplaneArrangements/html/index.html)
formal: new (finite poset of flats) ; mathlib Matroid.IsFlat (flats of a matroid, for the comparison)
needs: hyperplane-arrangements.from-normals 008.poset
test: A_2: Möbius of top = 2. not: L(𝒜) determines π_1 of the complement (Rybnikov).
from: cap:discrete-geometry.hyperplane-arrangements

### hyperplane-arrangements.characteristic-polynomial
kind: method
statement: χ(𝒜,t) = Σ_{X∈L}μ(V,X)t^{dim X}; χ(𝒜) = χ(𝒜∖H)−χ(𝒜^H); over 𝔽_q: χ(q) = |complement|; Poincaré polynomial of the complex complement π(𝒜,t) = (−t)^nχ(−1/t); Whitney numbers.
as-functor: Isomorphism invariant of L(𝒜).
why: none
origin: native
compute: Deletion–restriction, finite field counts.
engines: Sage: HyperplaneArrangementElement.characteristic_polynomial, HyperplaneArrangementElement.poincare_polynomial, HyperplaneArrangementElement.whitney_number (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html); Macaulay2: characteristicPolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/HyperplaneArrangements/html/index.html); Oscar: characteristic_polynomial (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md)
formal: new for χ and deletion–restriction ; mathlib IncidenceAlgebra.mu (Möbius function of a locally finite poset)
needs: hyperplane-arrangements.to-lattice
test: Braid A_{n−1}: t(t−1)⋯(t−n+1). not: χ factors over ℤ for every arrangement.
from: cap:discrete-geometry.hyperplane-arrangements

### hyperplane-arrangements.regions
kind: method
statement: K an ordered field: classes of points of V∖∪𝒜 with equal sign vector, open polyhedra, equal to the connected components for K = ℝ: (−1)^{dim V}χ(−1) of them, |χ(1)| relatively bounded; faces, sign vectors, face monoid (Tits product), poset of regions from a base region, distance, Varchenko matrix, simpliciality.
as-functor: Contravariant in 𝒜 ⊂ 𝒜' (coarsening); reflection arrangement: regions torsor of W.
why: ordered field: truth, ℂ complement is connected; finite: counts
origin: native
compute: Incremental sign vector enumeration by LP.
engines: Sage: HyperplaneArrangementElement.regions, HyperplaneArrangementElement.bounded_regions, HyperplaneArrangementElement.poset_of_regions, HyperplaneArrangementElement.face_product, HyperplaneArrangementElement.varchenko_matrix (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html)
formal: lean-categories LeanCategories/Analysis/Convex/SignCell.lean (cells of sign vectors of finitely many real affine forms: partition, convexity, closures as unions of cells) ; new for the count by χ (theorem of Zaslavsky), the face monoid, the poset of regions and the Varchenko matrix
needs: hyperplane-arrangements.characteristic-polynomial convex-polyhedra.from-inequalities
test: 3 generic lines: 7 regions, 1 bounded. not: number of regions depends on more than L(𝒜).
from: cap:discrete-geometry.hyperplane-arrangements

### hyperplane-arrangements.restriction
kind: method
statement: Deletion 𝒜∖H, restriction 𝒜^H = {H∩H' ≠ ∅ : H' ≠ H} in H, localization 𝒜_X = {H ⊇ X}, multiplicities on 𝒜^H; union, sub-arrangements, good reduction mod p (L unchanged).
as-functor: Restriction functorial for affine subspaces.
why: none
origin: native
compute: Substitute.
engines: Sage: HyperplaneArrangementElement.restriction, HyperplaneArrangementElement.deletion, HyperplaneArrangementElement.has_good_reduction (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html); Macaulay2: deletion, restriction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/HyperplaneArrangements/html/index.html)
formal: new (.from-normals)
needs: hyperplane-arrangements.to-lattice
test: A_2^H is one hyperplane of H, a point after essentialization. not: 𝒜_X is essential.
from: cap:discrete-geometry.hyperplane-arrangements

### hyperplane-arrangements.freeness
kind: decision
statement: Central 𝒜 with Q = ∏α_H: D(𝒜) = {θ ∈ Der S: θ(α_H) ∈ (α_H)} graded reflexive S-module; free with exponents d_i ⇒ χ(t) = ∏(t−d_i) (Terao); formality; supersolvable ⇒ free.
as-functor: Contravariant under isomorphism.
why: central: grading
origin: native
compute: Syzygies of the Jacobian ideal; Saito's criterion.
engines: Sage: HyperplaneArrangementElement.is_free, HyperplaneArrangementElement.derivation_module_basis, HyperplaneArrangementElement.is_formal (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/hyperplane_arrangement/arrangement.html); Macaulay2: der (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/HyperplaneArrangements/html/index.html)
formal: new (derivation modules)
needs: hyperplane-arrangements.characteristic-polynomial 078.object
test: Reflection arrangements are free. not: 4 generic planes in K³ are free.
from: cap:discrete-geometry.hyperplane-arrangements
