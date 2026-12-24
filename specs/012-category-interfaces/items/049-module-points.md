# 049-module-points: Modules with a chosen element
objects: triples (R,M,x), M in Mod_R and x in U(M). No condition on x. The fibre over R is Mod_R with a point, isomorphic to the coslice R\Mod_R.
morphisms: (R,M,x)->(S,N,y): (q,f) of 026 with f(x)=y.
kind: chosen
paired-with: 026-modules-total (forget x), which has no choice; x is data and not a property
equality: x=x' in one M is 025.element-equality. (M,x) and (N,y) are isomorphic iff some isomorphism carries x to y, which is weaker than equality when N=M (1 and -1 in Z) and stronger than M isomorphic to N.
forgets-to: 049.projection (to 026), 049.forget-to-pointed-sets
parallel-routes: Points -> 026 -> Sets and Points -> pointed sets -> Sets: `cell 049.forget-cell`. The point x against the point 0 of 025.forget-to-pointed-sets: `two functors 049.forget-to-pointed-sets 049.zero-point`.

### 049.point
kind: constructor
statement: From M and x in U(M) the object (R,M,x); equivalently from 1->U(R,M).
as-functor: Objects of the category of elements of U:TotalModules->Sets.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.elementsMk
needs: 026.object 026.forget-to-sets
test: (Z,Z/6,2). not: (Z,Z/6,2) and (Z,Z/6,3) are isomorphic.
from: api:049-A01 leaf:049-r01 ; Mathlib, the declaration under formal

### 049.morphism
kind: decision
statement: Given (q,f) decide f(x)=y; then it is a map of points.
as-functor: Hom((R,M,x),(S,N,y)) is the fibre over y of Hom((R,M),(S,N))->U(N), (q,f)|->f(x).
why: none
origin: derived 025.element-equality 026.semilinear-map
compute: as equality in N.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.homMk
needs: 025.element-equality 026.semilinear-map 049.point
test: 2:Z->Z is a map (Z,1)->(Z,2). not: it is a map (Z,1)->(Z,1).
from: api:049-A02 leaf:049-r02 ; Mathlib, the declaration under formal

### 049.projection
kind: functor
statement: (R,M,x)|->(R,M). A discrete opfibration: for (q,f) from (R,M) and x there is exactly one lift, ending at f(x).
as-functor: Elements(U)->TotalModules, faithful, conservative.
why: none
origin: native
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 049.point 049.morphism
test: The fibre over (R,M) is the set U(M). not: it is a discrete fibration (y need not have a preimage).
from: api:049-A01 leaf:049-r01 api:049-A04 leaf:049-r04 ; Mathlib, the declaration under formal

### 049.forget-to-pointed-sets
kind: functor
statement: (R,M,x)|->(U(M),x).
as-functor: Elements(U)->pointed sets (062).
why: none
origin: derived 062.point 026.forget-to-sets
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.toStructuredArrow
needs: 062.point 026.forget-to-sets 049.point
test: (Z,1)|->(U(Z),1). not: its value has base point 0.
from: ; Mathlib, the declaration under formal

### 049.zero-point
kind: functor
statement: (R,M)|->(R,M,0), a section of 049.projection, since f(0)=0. Its composite to pointed sets is the TotalModules form of 025.forget-to-pointed-sets.
as-functor: TotalModules->Elements(U), full and faithful.
why: none
origin: derived 025.zero
compute: total.
engines: none
formal: mathlib LinearMap.map_zero
needs: 025.zero 049.projection 025.forget-to-pointed-sets
test: Every (q,f) is a map (M,0)->(N,0). not: (R,M)|->(R,M,x) is a section for a rule choosing x≠0 in each M.
from: ; Mathlib, the declaration under formal

### 049.forget-cell
kind: cell
statement: U after 049.projection equals the underlying set after 049.forget-to-pointed-sets.
as-functor: Invertible 2-cell with identity components, functors Elements(U)->Sets.
why: none
origin: derived 049.projection 049.forget-to-pointed-sets
compute: total.
engines: none
formal: mathlib CategoryTheory.Functor.Elements.π
needs: 049.projection 049.forget-to-pointed-sets
test: Both give U(M). not: both remember x.
from: ; Mathlib, the declaration under formal

### 049.classifying-map
kind: comparison
statement: x in U(M) corresponds to x~:R->M, r|->rx, with x=x~(1). f(x)=y iff f x~=y~ (over q: f x~=y~ q).
as-functor: Isomorphism of the fibre over R with the coslice R\Mod_R; (R,R,1) is initial in the fibre and (Z,Z,1) in the whole category.
why: none
origin: derived 025.represented-by-regular
compute: total.
engines: none
formal: mathlib LinearMap.toSpanSingleton
needs: 025.represented-by-regular 026.regular-section 049.point
test: 2 in Z/6 gives Z->Z/6 with image of order 3. not: x~ is injective.
from: api:049-A02 leaf:049-r02 ; Mathlib, the declaration under formal

### 049.fibre-operations
kind: method
statement: In U(M): zero, x+y, -x, rx, sum r_ix_i, as maps U(M)^n->U(M); in terms of classifying maps, addition in Hom(R,M) and precomposition with right multiplication by r.
as-functor: Natural transformations U^n->U on Mod_R; they are not functors of points of the category in one variable, since (M,x),(M,y)|->(M,x+y) is defined on the fibre product over M.
why: none
origin: derived 025.addition 025.scalar-action 025.linear-combination
compute: total.
engines: none
formal: mathlib Finsupp.linearCombination
needs: 025.addition 025.scalar-action 025.linear-combination 049.classifying-map
test: (rx)~(s)=srx. not: x+y is defined for x in M, y in N.
from: api:049-A03 leaf:049-r03 ; Mathlib, the declaration under formal

### 049.fibre-equality
kind: decision
statement: x=y in M iff x~=y~ iff x-y=0.
as-functor: As 025.element-equality.
why: none
origin: derived 025.element-equality 049.classifying-map
compute: as 025.element-equality.
engines: none
formal: mathlib LinearMap.toSpanSingleton_injective
needs: 025.element-equality 049.classifying-map
test: 1=7 in Z/6. not: it can be decided from an isomorphism of (M,x) with (M,y).
from: api:049-A03 leaf:049-r03 ; Mathlib, the declaration under formal

### 049.image-of-point
kind: method
statement: f_*(M,x)=(N,f(x)), for inclusions and projections in particular.
as-functor: Opcartesian lift along 049.projection; functorial, (gf)_*=g_*f_*.
why: none
origin: derived 025.apply
compute: total.
engines: none
formal: mathlib LinearMap.comp_toSpanSingleton
needs: 025.apply 049.projection
test: Z->Z/6 sends 8 to 2. not: f(x)≠0 if x≠0.
from: api:049-A05 leaf:049-r05 ; Mathlib, the declaration under formal

### 049.lift-point
kind: method
statement: For f:M->N and y in N, the set of x with f(x)=y, i.e. the points of M over (N,y); empty or a torsor under ker f. Choosing one is data.
as-functor: 025.solution-fibre on points.
why: none
origin: derived 025.solution-fibre 025.choose-solution
compute: as 025.solve-or-refute.
engines: none
formal: mathlib Set.mem_preimage
needs: 025.solution-fibre 025.choose-solution 025.solve-or-refute
test: Lifts of 2 along Z->Z/6: 2+6Z. not: a lift is a map of points in the opposite direction.
from: api:049-A05 leaf:049-r05 ; Mathlib, the declaration under formal

### 049.annihilator-of-point
kind: functor
statement: (M,x)|->Ann(x) and (M,x)|->Rx=R/Ann(x).
as-functor: Fibre over R ->left ideals ordered by inclusion, and ->cyclic modules with generator (085): Rx->Ry for f(x)=y; coreflection of the fibre onto pointed cyclic modules.
why: none
origin: derived 025.point-annihilator 028.cyclic-submodule
compute: as 025.point-annihilator.
engines: none
formal: mathlib Ideal.quotTorsionOfEquivSpanSingleton
needs: 025.point-annihilator 028.cyclic-submodule 049.point
test: (Z/6,2): Ann=3Z. not: Ann(x)=Ann(y) implies an automorphism carries x to y.
from: ; Mathlib, the declaration under formal

### 049.orbit-of-point
kind: decision
statement: Decide whether some automorphism of M carries x to y. For M free of finite rank over a PID: iff x and y have the same content ideal {phi(x): phi in M^*}.
as-functor: Components of the core of the fibre over (R,M).
why: Free over a PID (truth): in Z/2+Z/8 the elements (1,2) and (0,2) have equal order; orbits there need more invariants (Ulm sequences).
origin: native
compute: finite M: orbits of Aut(M).
engines: none
formal: new from 030.aut and 025.dual
needs: 030.aut 025.dual 049.point
test: (2,4) and (0,2) in Z^2 are in one orbit. not: (1,0) and (2,0) are.
from: ; standard theory

### 049.limits
kind: comparison
statement: Elements(U) has all small limits: lim (M_j,x_j)=(lim M_j,(x_j)). The fibre over R has coproducts (M,x)+(N,y)=((M+N)/R(x,-y), x=y), a pushout under R.
as-functor: 049.projection creates limits since U preserves them.
why: none
origin: derived 026.limits 025.pushout
compute: as the constituents.
engines: none
formal: mathlib CategoryTheory.Functor.Elements (the category), CategoryTheory.Functor.Elements.instHasLimitsOfShape, CategoryTheory.Functor.Elements.instCreatesLimitsOfShapeπ (limits in the category of elements of a limit-preserving functor) ; new for limits of 026 and the coproducts of a fibre
needs: 026.limits 025.pushout 049.projection
test: (Z,1)+(Z,1)=(Z,1) in the fibre over Z. not: the coproduct is (M+N,(x,y)).
from: ; standard theory

