# retracts-sets: Sets with a chosen retraction
objects: (X,Q,r:X→Q,l:Q→X) with r∘l=id_Q. Then l is injective, r surjective and e=l∘r is idempotent.
morphisms: pairs (a:X→Y, c:Q→P) with r'∘a=c∘r and a∘l=l'∘c; equivalently maps a with a∘e=e'∘a, and then c=r'∘a∘l.
kind: chosen
paired-with: 073-quotients-sets (existence of a section only), by retracts-sets.to-quotient; the choice in the other direction is retracts-sets.choose-section
equality: equality of the pairs (r,l) on a fixed (X,Q); on X alone equality of the idempotents e. Decidable for finite X with decidable equality.
forgets-to: retracts-sets.to-quotient, retracts-sets.to-subobject, retracts-sets.to-idempotent, retracts-sets.to-subquotient
parallel-routes: retracts→Sets with value Q through 073.codomain∘to-quotient, 006.domain∘to-subobject and subquotients: `cell retracts-sets.subquotient-triangle` (identity components)

### retracts-sets.retract
kind: constructor
statement: From r:X→Q and l:Q→X with r∘l=id. The composite of two retracts (r'r, l l') is a retract. Lift l(q)∈X of q∈Q and retract r(x)∈Q of x∈X.
as-functor: retracts X⇄Q are the morphisms of the category of retractions; every functor of sets preserves them.
why: finiteness for the check r∘l=id by running; otherwise it is proved (computability).
origin: native
compute: total by application of the given maps.
engines: Sage: lift retract (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib CategoryTheory.Retract, CategoryTheory.Retract.trans, CategoryTheory.SplitMono, CategoryTheory.SplitEpi
needs: 001.map 001.compose
test: X=ℤ, Q=[5], r the remainder and l the inclusion. not: l∘r=id_X.
from: op:sets_cat:Sets.Subquotients.ElementMethods.lift op:sets_cat:Sets.Subquotients.ParentMethods.retract ; survey 1.9

### retracts-sets.to-idempotent
kind: comparison
statement: (X,Q,r,l)↦(X,e=lr) is an equivalence with the category of sets with an idempotent map (maps a with ae=e'a); inverse (X,e)↦(X,im e,e,inclusion).
as-functor: this is the statement that idempotents split in Sets and that the splitting is unique up to unique isomorphism.
why: none
origin: native
compute: im e={x : e(x)=x}, membership by one equality test.
engines: none
formal: mathlib CategoryTheory.Idempotents.Karoubi, CategoryTheory.IsIdempotentComplete, IsIdempotentElem (the notions) ; new for the equivalence of retracts and idempotents
needs: retracts-sets.retract categories.idempotent-completion
test: the number of idempotent maps on [3] is 10. not: every map e:X→X splits.
from: none ; survey 1.9, Mathlib.CategoryTheory.Idempotents.Basic

### retracts-sets.to-quotient
kind: functor
statement: (X,Q,r,l)↦(r:X→Q)∈073, (a,c)↦(a,c); faithful, not full; every fibre over r is the set of sections ∏_{q}r^{-1}(q).
as-functor: forgets l; essentially surjective iff choice holds.
why: choice for essential surjectivity (truth).
origin: native
compute: identity on data.
engines: none
formal: new
needs: retracts-sets.retract 073.from-surjection
test: over [3]→[2], 0,1↦0,2↦1 there are 2 objects. not: it is full (a map of quotients need not respect the sections).
from: none ; survey 1.9

### retracts-sets.to-subobject
kind: functor
statement: (X,Q,r,l)↦(l:Q→X)∈006; faithful. A subset A⊆X underlies a retract iff A≠∅ or X=∅.
as-functor: functor on all morphisms.
why: A≠∅: ∅⊂1 has no map 1→∅.
origin: native
compute: from a point a_0∈A and decidable membership: r=id on A and a_0 outside.
engines: none
formal: mathlib CategoryTheory.IsSplitMono (the notion) ; new for the criterion A≠∅ or X=∅
needs: retracts-sets.retract 006.from-mono
test: {0,1}⊆[3] underlies exactly 2 retracts. not: ∅⊆[1] underlies one.
from: none ; survey 1.9

### retracts-sets.to-subquotient
kind: functor
statement: (X,Q,r,l)↦(X=X→Q)∈subquotients; the image l(Q) meets each class once.
as-functor: composite of retracts-sets.to-quotient and subquotients-sets.from-quotient.
why: none
origin: derived retracts-sets.to-quotient subquotients-sets.from-quotient
compute: identity on data.
engines: none
formal: new CategoryTheory.IsSplitEpi with subquotients-sets.presentation
needs: retracts-sets.to-quotient subquotients-sets.from-quotient
test: the remainder retract of ℤ gives ℤ/5. not: every subquotient is in the image up to isomorphism (S=∅, X=1).
from: none ; survey 1.9

### retracts-sets.subquotient-triangle
kind: cell
statement: The functors (X,Q,r,l)↦Q through 073.codomain, through 006.domain and through subquotients-sets.stage-and-quotient are equal: identity components.
as-functor: identities of functors retracts-sets→Sets.
why: none
origin: derived retracts-sets.to-quotient 073.codomain subquotients-sets.stage-and-quotient
compute: identity.
engines: none
formal: new equality of functors by definition
needs: retracts-sets.to-quotient retracts-sets.to-subobject retracts-sets.to-subquotient
test: all three give [5] for the remainder retract. not: all three give the ambient set X.
from: none ; survey 1.9

### retracts-sets.choose-section
kind: theorem
statement: For a surjection q:X→Q a section l gives an object of retracts-sets over it. Two sections differ by a family of points in the fibres. There is no functor 073→retracts-sets splitting to-quotient.
as-functor: not functorial: for q:[2]→1 the swap of [2] fixes q and no section.
why: choice for general Q (truth); computable with an enumeration of X and decidable equality in Q (computability).
origin: native
compute: enumerated X: l(t)= the first x with q(x)=t; terminates because q is surjective.
engines: none
formal: mathlib Function.surjInv
needs: 073.section retracts-sets.to-quotient 046.find-first
test: for [3]→[2], 0,1↦0, 2↦1 the least section is 0↦0,1↦2. not: the least section is preserved by every map of quotients.
from: none ; survey 1.9
