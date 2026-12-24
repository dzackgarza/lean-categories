# nonunital-rings: Rings without required unit
objects: (N,+,0,−,·) with (N,+) an abelian group and · associative and distributive on both sides. A two-sided unit may or may not exist.
morphisms: maps preserving + and · (hence 0 and −); if units exist they need not be preserved
kind: existence
paired-with: 020-rings (the unit as part of the object); functor 020.to-nonunital
equality: elements: as in the underlying set. Morphisms: on generators. Subobjects and ideals: mutual containment. Isomorphism: decidable for finite objects.
forgets-to: nonunital-rings.additive-group nonunital-rings.multiplicative-semigroup nonunital-rings.to-two-operations
parallel-routes: to semigroups or magmas: two functors nonunital-rings.additive-group nonunital-rings.multiplicative-semigroup. To sets: cell nonunital-rings.carrier-agreement (components identity maps).

### nonunital-rings.hom
kind: constructor
statement: A map f:N→N' with f(x+y)=f x+f y and f(xy)=f x f y; then f 0=0 and f(−x)=−f x.
as-functor: Hom-functor C^op×C→Set, with zero maps: C is pointed by the ring {0}.
why: none
origin: native
compute: check on additive generators and their products when the target has decidable equality
engines: GAP: IsRingHomomorphism, RingHomomorphismByImages (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NonUnitalRingHom
needs: 001.map
test: ℤ→ℤ×ℤ, n↦(n,0) is a morphism here; not: it is a morphism of rings.
from: cat:rngs:Rngs ; Mathlib Algebra/Ring/Hom/Defs

### nonunital-rings.additive-group
kind: functor
statement: (N,+,·)↦(N,+), f↦f.
as-functor: Faithful functor to 088 abelian groups; preserves limits, filtered colimits and cokernels of ideals.
why: none
origin: native
compute: computable whenever N is given
engines: GAP: AdditiveGroup (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib NonUnitalNonAssocRing.toAddCommGroup, NonUnitalRingHom.toAddMonoidHom (objects and maps) ; new as a functor
needs: nonunital-rings.hom
test: The additive group of 2ℤ/8ℤ is cyclic of order 4; not: the additive group determines the multiplication (2ℤ/8ℤ against ℤ/4).
from: the additive route

### nonunital-rings.multiplicative-semigroup
kind: functor
statement: (N,+,·)↦(N,·), f↦f.
as-functor: Faithful functor to 011 semigroups; a second functor besides nonunital-rings.additive-group, with no invertible cell between them over semigroups.
why: none
origin: native
compute: computable whenever N is given
engines: none
formal: mathlib NonUnitalRingHom.toMulHom (maps) ; new as a functor
needs: nonunital-rings.hom
test: In 2ℤ the operation sends (2,4) to 8; not: 2ℤ has a multiplicative identity.
from: the multiplicative route

### nonunital-rings.to-two-operations
kind: functor
statement: N ↦ (N,+,·).
as-functor: Full and faithful functor to 069, since additive groups have automatically preserved 0 and −.
why: none
origin: native
compute: computable whenever N is given
engines: none
formal: new (projection)
needs: nonunital-rings.hom 069.hom
test: Two-operation morphisms ℤ→ℤ are 0 and the identity; not: x↦2x is one.
from: both routes factor through it

### nonunital-rings.carrier-agreement
kind: cell
statement: Natural isomorphism with identity components between the underlying sets of the additive group and of the multiplicative semigroup.
as-functor: Invertible 2-cell between two functors to Set.
why: none
origin: derived nonunital-rings.to-two-operations 069.carrier-agreement
compute: identity map
engines: none
formal: new (reflexivity)
needs: nonunital-rings.to-two-operations 069.carrier-agreement
test: 2ℤ/8ℤ has 4 elements by both routes; not: the cell is a semigroup morphism (N,+)→(N,·) for N=ℤ.
from: restriction of the cell on 069

### nonunital-rings.has-unit
kind: decision
statement: Whether there is e∈N with ex=xe=x for all x; such e is unique when it exists.
as-functor: Predicate invariant under isomorphism; the unit element is preserved by surjective morphisms, not by all.
why: surjectivity: ℤ→ℤ×ℤ, n↦(n,0) sends the unit to a non-unit
origin: native
compute: finite N: search; additive group finitely generated: a linear system over ℤ
engines: GAP: One, MultiplicativeNeutralElement (https://docs.gap-system.org/doc/ref/chap0.html)
formal: new (∃ e, Std.LawfulIdentity (· * ·) e)
needs: nonunital-rings.hom
test: 2ℤ/6ℤ has the unit 4 (4·2=2, 4·4=4); not: 2ℤ/8ℤ has a unit.
from: separates existence of a unit from a ring

### nonunital-rings.unitization
kind: functor
statement: N^+ = ℤ⊕N with (m,x)(n,y)=(mn, my+nx+xy) and unit (1,0); every morphism N→R to (the nonunital ring of) a ring extends uniquely to a ring morphism N^+→R. More generally R⊕N for an R-algebra N over commutative R.
as-functor: Left adjoint of 020.to-nonunital; the augmentation N^+→ℤ identifies nonunital rings with rings augmented over ℤ, an equivalence of categories.
why: none
origin: native
compute: computable whenever N is
engines: none
formal: mathlib Unitization, Unitization.lift (over a commutative scalar ring; ℤ gives the first statement)
needs: nonunital-rings.hom 020.hom 020.to-nonunital
test: The unitization of the zero ring {0} is ℤ; not: the unitization of a ring R is R (for R=ℤ it is ≅ℤ×ℤ).
from: Mathlib Algebra/Algebra/Unitization

### nonunital-rings.limit
kind: universal
statement: Small limits are limits of sets with componentwise operations; includes the zero object, products, equalizers and pullbacks.
as-functor: Created by the functor to sets through nonunital-rings.to-two-operations.
why: none
origin: derived nonunital-rings.to-two-operations 069.limit
compute: componentwise for finite diagrams
engines: none
formal: mathlib Pi.nonUnitalRing, NonUnitalRingHom.prod, NonUnitalRingHom.eqLocus (products and equalizers) ; new as limits in a category
needs: nonunital-rings.to-two-operations 069.limit
test: The equalizer of the two projections of 2ℤ×2ℤ is ≅2ℤ; not: products are coproducts here (ℤ×ℤ has zero products (1,0)(0,1)=0 that a coproduct lacks).
from: created limits

### nonunital-rings.ideal
kind: constructor
statement: A two-sided ideal I◁N: an additive subgroup with NI⊆I and IN⊆I. It is a nonunital ring and its inclusion is a morphism; ideals are exactly the kernels of morphisms. The ideal generated by A is ℤA+NA+AN+NAN; the principal ideal is the case A={a}.
as-functor: Ideals of N form a complete lattice; f:N→N' gives preimage, right adjoint to the ideal generated by the image.
why: none
origin: native
compute: finite N or N finitely generated over ℤ with computable structure constants: saturation by Hermite forms
engines: GAP: TwoSidedIdealByGenerators, LeftIdealByGenerators, RightIdealByGenerators (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib TwoSidedIdeal
needs: nonunital-rings.hom
test: In 2ℤ the ideal generated by 4 is 4ℤ (contains 1·4 by addition); not: the ideal generated by 4 equals {4n: n∈2ℤ}.
from: op:rngs:Rngs.ParentMethods.principal_ideal op:rngs:Rngs.ParentMethods.zero_ideal op:rngs:Rngs.ParentMethods.ideal_monoid cat:rngs:Rngs.ParentMethods

### nonunital-rings.kernel
kind: universal
statement: ker f={x: f x=0} with its inclusion; it is the equalizer of f and 0, and an ideal. A morphism g with fg=0 factors uniquely through it.
as-functor: Kernel functor from arrows to nonunital rings.
why: none
origin: derived nonunital-rings.limit
compute: additive kernel of a map of finitely generated abelian groups; membership for computable f and decidable target
engines: none
formal: mathlib TwoSidedIdeal.ker
needs: nonunital-rings.limit nonunital-rings.ideal
test: The kernel of 2ℤ→ℤ/6 is 6ℤ; not: the kernel of ℤ→ℤ/6 contains 3.
from: normal monomorphisms are the ideals

### nonunital-rings.quotient
kind: universal
statement: For an ideal I, N/I with the projection universal among morphisms killing I; f induces N/ker f≅im f. The coequalizer of f,g is the quotient by the ideal generated by the f x−g x.
as-functor: Functor from pairs (N,I) with maps carrying I into I'; cokernel functor for ideals.
why: none
origin: native
compute: normal form modulo the additive subgroup I when N is a computable finitely generated group
engines: GAP: NaturalHomomorphismByIdeal (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib RingCon.Quotient, TwoSidedIdeal.ringCon, TwoSidedIdeal.span (the quotient ring and generated ideals) ; new for the universal property and N/ker f ≅ im f (RingCon.lift and RingCon.quotientKerEquivRange are for unital rings)
needs: nonunital-rings.ideal 069.quotient
test: 2ℤ/8ℤ has 4 elements and 2·2=4; not: 2ℤ/8ℤ≅ℤ/4 (the first has no unit).
from: first isomorphism theorem

### nonunital-rings.split-extension
kind: decision
statement: For an ideal I◁N the extension 0→I→N→N/I→0 splits when the projection has a section in this category; sections correspond to subrings C⊆N with C∩I=0 and C+I=N. An additive section need not exist, and an additive section need not be multiplicative.
as-functor: The set of sections is a presheaf-valued invariant of the arrow N→N/I, contravariant in isomorphisms of arrows; no choice of sections is functorial.
why: none
origin: native
compute: for finite N by search over lifts of generators
engines: none
formal: new (NonUnitalRingHom and exactness of additive groups)
needs: nonunital-rings.kernel nonunital-rings.quotient
test: ℤ×ℤ→ℤ (first projection) has the section n↦(n,0); not: ℤ→ℤ/2 has a section.
from: extension theory

### nonunital-rings.zero-multiplication
kind: functor
statement: An abelian group A with xy=0 is a nonunital ring Z(A); morphisms Z(A)→N are additive maps into N with image of zero square; N→Z(A) are additive maps killing N².
as-functor: Full and faithful functor from abelian groups; right adjoint of N↦N/N².
why: none
origin: native
compute: computable whenever A is
engines: none
formal: new (trivial product; TrivSqZeroExt is its unitization over a scalar ring)
needs: nonunital-rings.additive-group nonunital-rings.quotient
test: Z(ℤ/2) and ℤ/2 are different two-element objects; not: Z(ℤ/2) has a unit.
from: abelian objects of the category

### nonunital-rings.tensor-and-matrices
kind: functor
statement: For n∈ℕ, M_n(N) with matrix multiplication; for a set I, the finite matrices M_I(N) with finitely many nonzero entries, a nonunital ring without unit when I is infinite and N≠0.
as-functor: Functors C→C; M_I(N)=colim of M_J(N) over finite J⊆I.
why: finitely many nonzero entries (truth): needed for the product sums to be finite; column-finite would also do
origin: native
compute: computable from the operations of N
engines: none
formal: mathlib Matrix.instNonUnitalRing (finite index) ; new for the finite matrices over an infinite index set
needs: nonunital-rings.hom
test: E12·E21=E11 in M_2; not: M_ℕ(ℤ) with finite support has a unit.
from: Mathlib Data/Matrix/Mul

### nonunital-rings.jacobson-radical
kind: constructor
statement: J(N)={x: every element of the left ideal Nx+ℤx is left quasi-regular}, y quasi-regular if ∃z y+z+zy=0. It is a two-sided ideal, J(N)=N∩J(R) for N an ideal of a ring R, and J(N/J(N))=0.
as-functor: Functorial for surjective morphisms: f(J(N))⊆J(N').
why: surjectivity: the inclusion ℤ_(2)→ℚ sends the radical 2ℤ_(2) into a field with radical 0
origin: native
compute: finite N by search; finite-dimensional algebras by trace forms
engines: none
formal: mathlib IsQuasiregular, Ring.jacobson (quasi-regular elements; the radical of unital rings) ; new for the radical of a nonunital ring
needs: nonunital-rings.ideal 020.jacobson-radical
test: J(2ℤ/8ℤ)=2ℤ/8ℤ (nilpotent); not: J(2ℤ)=2ℤ.
from: ring theory without unit
