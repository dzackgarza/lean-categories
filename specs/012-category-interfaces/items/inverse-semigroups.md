# inverse-semigroups: Inverse semigroups
objects: semigroups in which every x has exactly one x' with xx'x=x and x'xx'=x'; equivalently regular semigroups whose idempotents commute
morphisms: semigroup homomorphisms; they preserve x'
kind: both-none
paired-with: none
equality: as in 011; plus the natural partial order on elements
forgets-to: inverse-semigroups.forget-to-semigroups
parallel-routes: none

### inverse-semigroups.inverse-semigroup
kind: constructor
statement: A semigroup with the unique-inverse property; x↦x' is an involutive anti-automorphism.
as-functor: full replete subcategory of Semigrp; as algebras (S,·,') it is a variety, so closed under quotients, products and inverse subsemigroups.
why: finite S for the decision (computability).
origin: native
compute: finite S: every L-class and every R-class contains exactly one idempotent
engines: GAP: IsInverseSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semigrp.gd)
formal: new class
needs: 011.regular-elements
test: partial bijections of {1,2} (7 elements) are an inverse semigroup. not: all self-maps of {1,2} are.
from: ; GAP lib invsgp

### inverse-semigroups.forget-to-semigroups
kind: functor
statement: the full inclusion InvSg→Semigrp.
as-functor: fully faithful; creates limits.
why: none
origin: native
compute: all
engines: none
formal: new CategoryTheory.ObjectProperty.ι
needs: inverse-semigroups.inverse-semigroup
test: f(x')=f(x)' for a semigroup homomorphism of inverse semigroups. not: every subsemigroup of an inverse semigroup is inverse ((ℤ_{>0},+)⊂ℤ).
from: ; Howie, chapter 5

### inverse-semigroups.inverse
kind: method
statement: The map x↦x'; xx' and x'x are idempotents, (xy)'=y'x'.
as-functor: natural transformation U⇒U on InvSg, an isomorphism S→S^op.
why: none
origin: native
compute: partial permutations: invert the graph; finite S by search in a D-class
engines: GAP: Inverse (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd)
formal: mathlib PEquiv.symm, PEquiv.symm_trans_self (partial bijections only) ; new for an inverse semigroup
needs: inverse-semigroups.inverse-semigroup
test: the partial map 1↦2 has inverse 2↦1. not: x'x=xx' for every x.
from: ; Mathlib/Data/PEquiv.lean

### inverse-semigroups.natural-order
kind: method
statement: x≤y iff x=ey for some idempotent e, iff x=yf for some idempotent f; compatible with the product and with '. On idempotents it is 011.natural-idempotent-order and E(S) is a semilattice.
as-functor: functor InvSg→Poset over Set.
why: none
origin: native
compute: decidable equality: test x=xx'y
engines: GAP: NaturalPartialOrder (https://github.com/gap-system/gap/blob/v4.14.0/lib/invsgp.gd) ; GAP Semigroups: NaturalPartialOrder (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/inverse.gi)
formal: mathlib PEquiv.le_def, PEquiv.instSemilatticeInfOfDecidableEq (partial bijections only) ; new for an inverse semigroup
needs: inverse-semigroups.inverse 011.natural-idempotent-order
test: for partial bijections it is restriction. not: it is trivial for every inverse semigroup.
from: ; Mathlib/Data/PEquiv.lean

### inverse-semigroups.symmetric-inverse-monoid
kind: constructor
statement: I(X)= partial bijections of X under composition; |I({1..n})|=Σ_k C(n,k)²k!. Its units are Sym(X).
as-functor: functor from sets and injections by extension of the domain of definition.
why: finite X only for listing (computability).
origin: native
compute: finite X as partial permutations
engines: GAP: SymmetricInverseSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semipperm.gd) ; GAP: PartialPerm (https://github.com/gap-system/gap/blob/v4.14.0/lib/pperm.gd)
formal: mathlib PEquiv, PEquiv.trans, PEquiv.refl ; new for the monoid structure, the units and the cardinality
needs: inverse-semigroups.inverse-semigroup
test: |I({1,2,3})|=34. not: |I({1,2,3})|=27.
from: ; GAP lib pperm

### inverse-semigroups.vagner-preston
kind: theorem
statement: S→I(U(S)), x↦(y↦xy on x'S), is an injective homomorphism.
as-functor: natural for isomorphisms.
why: none
origin: native
compute: finite S: partial permutations of |S| points
engines: GAP: IsomorphismPartialPermSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semipperm.gd) ; GAP Semigroups: VagnerPrestonRepresentation (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/inverse.gd) ; GAP Semigroups: SmallerDegreePartialPermRepresentation (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/semigroups/semipperm.gd)
formal: new; group case Equiv.Perm.subgroupOfMulAction
needs: inverse-semigroups.symmetric-inverse-monoid inverse-semigroups.inverse
test: for a group it is Cayley's theorem. not: every semigroup embeds in some I(X) (left-zero on two elements).
from: ; Howie, Theorem 5.1.7

### inverse-semigroups.group-reflection
kind: universal
statement: The minimum group congruence x~y iff ex=ey for some idempotent e; for S nonempty S/~ is a group and every homomorphism from S to a group factors uniquely through it; the reflection of ∅ is the trivial group.
as-functor: left adjoint of the inclusion Grp→InvSg.
why: S nonempty: the quotient of ∅ is empty and not a group (truth).
origin: native
compute: finite S: act by the least idempotent; otherwise semi-decidable
engines: GAP Semigroups: MinimumGroupCongruence (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/congruences/conginv.gd)
formal: new
needs: inverse-semigroups.natural-order 010.quotient
test: the bicyclic monoid has reflection (ℤ,+). not: I(X) with |X|=2 has reflection Sym(X) (it has a zero, so the reflection is trivial).
from: ; Howie, section 5.9

### inverse-semigroups.munn-semigroup
kind: constructor
statement: T_E = isomorphisms between principal ideals of a semilattice E; S→T_{E(S)}, x↦(e↦xex' from {e≤x'x} to {e≤xx'}) has kernel the largest idempotent-separating congruence.
as-functor: Core functor on semilattices.
why: finite E for computation (computability).
origin: native
compute: finite E
engines: GAP Semigroups: MunnSemigroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/semigroups/semiex.gd)
formal: new
needs: inverse-semigroups.natural-order 011.bands-and-semilattices
test: for E a chain of n elements T_E has n elements. not: S→T_E is always injective.
from: ; GAP Semigroups

### inverse-semigroups.free-inverse-monoid
kind: functor
statement: FIM(X): pairs (A,g) with A a finite subtree of the Cayley graph of the free group F(X) containing 1 and g; (A,g)(B,h)=(A∪gB,gh). Unit x↦({1,x},x).
as-functor: left adjoint to InvMon→Set.
why: none
origin: native
compute: finite trees; decidable equality for every X with decidable equality
engines: GAP Semigroups: FreeInverseSemigroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/fp/freeinverse.gd)
formal: new
needs: inverse-semigroups.inverse 013.free-group
test: xx' and x'x are different idempotents. not: FIM({x}) is ℤ.
from: ; Munn trees

### inverse-semigroups.bicyclic-monoid
kind: constructor
statement: B=⟨p,q | pq=1⟩ on pairs (m,n)=q^m p^n in ℕ², with (m,n)(k,l)=(m+k-min(n,k), n+l-min(n,k)); an inverse simple monoid with (m,n)'=(n,m).
as-functor: represents pairs (a,b) in a monoid with ab=1.
why: none
origin: native
compute: arithmetic in ℕ
engines: none
formal: new
needs: inverse-semigroups.inverse-semigroup 012.monoid
test: qp≠1 in B although pq=1. not: B is Dedekind-finite.
from: ; Howie, section 1.6

### inverse-semigroups.inductive-groupoid
kind: comparison
statement: G(S): objects E(S), an arrow x: x'x→xx' for each x∈S, composition the product xy when x'x=yy', order the natural order. It is an inductive groupoid: a groupoid with compatible order and unique restrictions x|e for e≤x'x, whose objects form a meet-semilattice. Conversely S is recovered by xy=(x|e)∘(e|y) with e=x'x∧yy', where e|y is the restriction of y with target e (Ehresmann, Schein, Nambooripad).
as-functor: isomorphism of categories from InvSg to inductive groupoids with inductive functors (monotone functors preserving meets of objects).
why: none
origin: native
compute: decidable equality; finite S: list idempotents and restrictions
engines: none
formal: new CategoryTheory.Groupoid with an order on arrows
needs: inverse-semigroups.natural-order categories.groupoid 011.bands-and-semilattices
test: a group gives the one-object groupoid with trivial order. not: every monotone functor between inductive groupoids comes from a homomorphism (a monotone map of semilattices need not preserve meets).
from: ; Lawson, Inverse Semigroups, chapter 4

### inverse-semigroups.clifford
kind: comparison
statement: For S inverse are equivalent: idempotents are central; xx'=x'x for all x; S is a strong semilattice of groups, S=⊔_{e∈E}G_e with G_e the maximal subgroup at e, maps φ_{e,f}: G_e→G_f, x↦fx, for f≤e, and xy=φ_{e,ef}(x)φ_{f,ef}(y) for x∈G_e, y∈G_f.
as-functor: equivalence between Clifford semigroups and pairs (semilattice E, functor E^op→Grp), an arrow being h: E→E' with a natural transformation G→G'∘h; E is a poset as a category.
why: none
origin: native
compute: finite S: test xx'=x'x; the groups are the H-classes
engines: GAP Semigroups: IsCliffordSemigroup (https://github.com/semigroups/Semigroups/blob/8e27b5007452/gap/attributes/properties.gd)
formal: new
needs: inverse-semigroups.inverse inverse-semigroups.natural-order 011.green-lemma 011.bands-and-semilattices
test: every commutative inverse semigroup, such as (k,·) for a field k with groups k^× and 1. not: I(X) with |X|=2 is a Clifford semigroup.
from: ; Howie, section 4.2
