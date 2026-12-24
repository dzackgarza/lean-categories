# unital-magmas: Unital magmas
objects: a magma M with an element e satisfying ex=x=xe for all x; e is unique, so the unit is determined by the magma but preserved only by definition
morphisms: homomorphisms f with f(e)=e
kind: both-none
paired-with: none
equality: as in 010; the unit adds nothing to equality of objects over the same magma
forgets-to: unital-magmas.forget-to-magmas unital-magmas.forget-to-pointed-sets
parallel-routes: to sets through magmas and through pointed sets: cell unital-magmas.carrier-cell (identity components)

### unital-magmas.unital-magma
kind: constructor
statement: From (X,m) and e∈X with ex=x=xe, the object (X,m,e). If e' is another left unit or right unit then e'=e.
as-functor: object part; on isomorphisms transports the unit.
why: none
origin: native
compute: finite magma: search for e
engines: GAP: MagmaWithOneByMultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd)
formal: mathlib MulOneClass
needs: 010.magma
test: (ℤ,·,1) is one. not: (ℤ,·,0) is one.
from: cat:magmas:Magmas.Unital cat:additive_magmas:AdditiveMagmas.AdditiveUnital

### unital-magmas.one
kind: method
statement: The element e of M, a map 1→U(M).
as-functor: natural transformation from the constant functor at the point to U; equivalently the lift of U to pointed sets unital-magmas.forget-to-pointed-sets.
why: none
origin: native
compute: all
engines: GAP: One, Identity (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: one (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: identity (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py)
formal: mathlib one_mul, mul_one, MonoidHom.map_one
needs: unital-magmas.unital-magma 062.point
test: one(M₂(ℤ),·)= identity matrix. not: a magma homomorphism between unital magmas preserves e (0: (ℤ,·)→(ℤ,·)).
from: op:magmas:Magmas.Unital.ParentMethods.one op:magmas:Magmas.Unital.CartesianProducts.ParentMethods.one op:magmas:Magmas.Unital.ParentMethods.is_empty m:groups:one m:groups:identity op:additive_magmas:AdditiveMagmas.AdditiveUnital.ParentMethods.is_empty

### unital-magmas.forget-to-magmas
kind: functor
statement: UMag→Mag, (M,e)↦M. Faithful, injective on objects, not full; it has the left adjoint unital-magmas.adjoin-unit.
as-functor: a functor creating limits and filtered colimits.
why: none
origin: native
compute: all
engines: none
formal: mathlib MonoidHom.toMulHom (on morphisms), MagmaCat ; new for the category of unital magmas and the functor
needs: unital-magmas.unital-magma 010.magma
test: the zero map (ℤ,·)→(ℤ,·) is a magma homomorphism. not: it is a morphism of UMag.
from: cat:magmas:Magmas.Unital

### unital-magmas.forget-to-pointed-sets
kind: functor
statement: (M,e)↦(U(M),e).
as-functor: UMag→Set_*; the unit law makes M a non-associative monoid in Set.
why: none
origin: native
compute: all
engines: none
formal: new lift of the forgetful functor to pointed sets
needs: unital-magmas.one 062.point
test: a morphism sends 1 to 1. not: the functor is full.
from: ; element-valued operations

### unital-magmas.carrier-cell
kind: cell
statement: The invertible 2-cell between U∘unital-magmas.forget-to-magmas and (forget the point)∘unital-magmas.forget-to-pointed-sets; components are identities of U(M).
as-functor: natural isomorphism of functors UMag→Set.
why: none
origin: derived unital-magmas.forget-to-magmas 010.forget-to-sets
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: unital-magmas.forget-to-magmas unital-magmas.forget-to-pointed-sets
test: both routes send (ℤ,·,1) to ℤ. not: the constant map at 1 is an admissible cell (not invertible).
from: ; requirement on invertible 2-cells

### unital-magmas.adjoin-unit
kind: functor
statement: M^1=U(M)⊔{1} with 1x=x=x1, always adding a new unit even if M has one; unit η: M→M^1 the inclusion; Hom_UMag(M^1,N)≅Hom_Mag(M,N) for unital N.
as-functor: Mag→UMag left adjoint to unital-magmas.forget-to-magmas; restricts to semigroups→monoids (012.adjoin-unit).
why: none
origin: native
compute: all
engines: none
formal: mathlib WithOne, WithOne.coeMulHom, WithOne.lift ; new for the adjunction as functors
needs: unital-magmas.forget-to-magmas
test: |M^1|=|M|+1. not: M^1≅M when M is already unital and finite.
from: ; Mathlib/Algebra/Group/WithOne/Basic.lean

### unital-magmas.free-unital-magma
kind: functor
statement: F_UMag(S)=F_Mag(S)⊔{1}: the binary trees with leaves in S together with the empty tree 1. For N∈UMag, Hom_UMag(F_UMag(S),N)≅Map(S,U(N)). F_UMag(∅)={1}.
as-functor: Set→UMag left adjoint to the underlying set.
why: none
origin: derived 010.free-magma unital-magmas.adjoin-unit
compute: S with decidable equality; equality is structural
engines: GAP: FreeMagmaWithOne (https://github.com/gap-system/gap/blob/v4.14.0/lib/mgmfree.gi)
formal: mathlib WithOne, FreeMagma
needs: 010.free-magma unital-magmas.adjoin-unit
test: for S={x} there are 1+1+1+2=5 elements with at most 3 leaves. not: (xx)x=x(xx).
from: ; GAP reference manual ch. 36 (free magmas-with-one)

### unital-magmas.is-one
kind: decision
statement: The proposition x=e on U(M).
as-functor: the kernel pair fibre over the point e; preserved by morphisms, reflected by injective ones.
why: decidable equality of U(M) (computability): in a finitely presented group x=1 is the word problem.
origin: derived unital-magmas.forget-to-pointed-sets 001.equalizer
compute: whenever equality with e is decidable
engines: GAP: IsOne (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: is_one (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/misc_gps/argument_groups.py)
formal: new Decidable instance of equality
needs: unital-magmas.one
test: 7·8=56=1 in ℤ/11: is-one holds. not: is-one(7·8) in ℤ/10.
from: op:monoids:Monoids.ElementMethods.is_one m:groups:is_one

### unital-magmas.unital-submagma
kind: constructor
statement: A submagma S⊆M (010.submagma) with e∈S, with its operation and inclusion S→M in UMag. The intersection of unital submagmas is one, so each subset T generates one: the submagma generated by T∪{e}; the least one is {e}. The image of a morphism and the preimage of a unital submagma are unital submagmas.
as-functor: subobjects in UMag; preimage is a functor UMag^op→Posets.
why: e∈S (truth): {0}⊆(ℤ,·) is a submagma with its own unit 0 and is no unital submagma.
origin: derived 010.submagma unital-magmas.one
compute: finite M: closure under the table
engines: GAP: SubmagmaWithOne (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd)
formal: mathlib Submonoid (defined over MulOneClass), Submonoid.closure
needs: 010.submagma unital-magmas.one
test: the unital submagma of (ℤ,·) generated by 2 is {1,2,4,8,…}. not: every submagma of a unital magma contains the unit.
from: ; standard (unital form of 010.submagma), GAP reference manual ch. 35, Mathlib Submonoid

### unital-magmas.congruence-quotient
kind: universal
statement: For a congruence ~ (010.congruence) on the magma of M, M/~ is unital with unit [e] and M→M/~ is universal in UMag among morphisms f with x~y⇒f(x)=f(y). Every morphism factors as M→M/ker f≅im f⊆N, ker f={(x,y): f(x)=f(y)}. The class of e does not determine ~.
as-functor: coequalizer of the two projections ~⇉M in UMag, created by unital-magmas.forget-to-magmas.
why: none
origin: derived unital-magmas.forget-to-magmas 010.quotient 010.kernel-congruence
compute: as 010.quotient
engines: none
formal: mathlib Con.mulOneClass
needs: 010.quotient 010.kernel-congruence unital-magmas.one unital-magmas.unital-submagma
test: (ℕ,max)/~ with 0 alone and all n>0 identified is ({0,1},max). not: a congruence is determined by the class of e.
from: ; standard (unital form of 010.quotient), Mathlib GroupTheory/Congruence/Defs

### unital-magmas.limits
kind: theorem
statement: unital-magmas.forget-to-magmas creates limits; the product has unit (e_i). The trivial magma 1 is terminal and initial, so UMag has zero morphisms, and the kernel of f is {x : f(x)=e}, whose triviality does not imply that f is injective.
as-functor: limits as right adjoints over Mag.
why: none
origin: derived unital-magmas.forget-to-magmas 010.limit
compute: as 010.limit
engines: none
formal: mathlib Prod.instMulOneClass, Pi.mulOneClass, MonoidHom.mker ; new for the limits as a theorem on categories
needs: 010.limit unital-magmas.one
test: the kernel of ℤ/4→ℤ/2 (addition) is {0,2}. not: trivial kernel implies injective ((ℕ,max)→({0,1},max), 0↦0, n>0↦1).
from: cat:magmas:Magmas.Unital.CartesianProducts cat:additive_magmas:AdditiveMagmas.AdditiveUnital.CartesianProducts op:additive_magmas:AdditiveMagmas.AdditiveUnital.CartesianProducts.ParentMethods.zero

### unital-magmas.colimits
kind: theorem
statement: UMag has all small colimits: the coequalizer of a parallel pair is the quotient by the generated congruence, and ∐M_i is the quotient of the coproduct in Mag by e_i~e_j, e_i·t~t~t·e_i. Its elements are e and the binary trees with leaves in ⊔(M_i∖{e_i}) in which no two leaves of one M_i are siblings; the maps M_i→∐M_i are injective.
as-functor: left adjoint to the diagonal; unital-magmas.adjoin-unit preserves colimits, unital-magmas.forget-to-magmas preserves filtered ones and coequalizers but not coproducts.
why: none
origin: derived 010.coproduct unital-magmas.congruence-quotient
compute: coproducts of M_i with decidable equality: reduce trees by e·t→t, t·e→t, x·y→xy for siblings from one M_i; coequalizers of finite magmas by closure
engines: none
formal: mathlib Con.mulOneClass, Con.lift (quotients by a congruence) ; new for coproducts of unital magmas
needs: 010.coproduct unital-magmas.congruence-quotient unital-magmas.adjoin-unit
test: the coproduct of (ℤ/2,+) with itself has the two distinct elements (ab)a and a(ba). not: the coproduct of two finite unital magmas is finite.
from: ; standard (varieties of algebras are cocomplete)

### unital-magmas.inverses
kind: method
statement: A left inverse of x is y with yx=e, a right inverse is z with xz=e. Without associativity they need not agree or be unique. M is an invertible unital magma (Sage "Inverse") if every x has both.
as-functor: relation natural under morphisms: f(y) is a left inverse of f(x). The predicate cuts out a full subcategory of UMag closed under products and quotients.
why: finite M for the search (computability).
origin: native
compute: finite M: search in the table
engines: GAP: Inverse (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; GAP: MagmaWithInversesByMultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd)
formal: mathlib IsUnit (associative case; the one-sided relation without associativity is new)
needs: unital-magmas.one
test: in ℤ/9 under multiplication 2 has inverse 5. not: every x with a left inverse has a right one (one-sided shift on sequences).
from: cat:magmas:Magmas.Unital.Inverse cat:additive_magmas:AdditiveMagmas.AdditiveUnital.AdditiveInverse cat:magmas:Magmas.Unital.Inverse.CartesianProducts cat:additive_magmas:AdditiveMagmas.AdditiveUnital.AdditiveInverse.CartesianProducts op:magmas:Magmas.Unital.SubcategoryMethods.Inverse op:additive_magmas:AdditiveMagmas.AdditiveUnital.SubcategoryMethods.AdditiveInverse

### unital-magmas.eckmann-hilton
kind: theorem
statement: If a set X has two unital operations ·,∗ with (a·b)∗(c·d)=(a∗c)·(b∗d), then the units agree, ·=∗, and the operation is commutative and associative. Hence unital magma objects in UMag are commutative monoids.
as-functor: equivalence between unital magma objects of UMag and commutative monoids.
why: none
origin: native
compute: finite X: check the interchange law
engines: none
formal: mathlib EckmannHilton.one, EckmannHilton.mul, EckmannHilton.mul_comm, EckmannHilton.mul_assoc, EckmannHilton.commMonoid ; new for the equivalence of categories
needs: unital-magmas.unital-magma 010.medial-hom-structure
test: horizontal and vertical composition on π₂ agree, so π₂ is abelian. not: interchange without units forces commutativity (left-zero operation with itself).
from: ; Mathlib/GroupTheory/EckmannHilton.lean
