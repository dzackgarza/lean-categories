# 070-division-rings: Division rings (skew fields)
objects: rings D with 1≠0 in which every nonzero element has a two-sided inverse
morphisms: unital ring morphisms; all are injective
kind: existence
paired-with: none
equality: isomorphism of rings; for finite-dimensional D over a computable centre through structure constants
forgets-to: 070.to-rings 070.nonzero-group
parallel-routes: to groups by (D,+) and D^×: two functors without a 2-cell. D and D^op have the same additive group (identity) and D^×≅(D^op)^× by inversion, a cell different from the identity.

### 070.hom
kind: constructor
statement: Hom(D,E): unital ring morphisms; φ(d^{-1})=φ(d)^{-1}; ker φ=0, since a two-sided ideal containing a unit is D.
as-functor: Full subcategory of Rings.
why: unital: the zero map D→E is excluded
origin: native
compute: for finite-dimensional D, images of generators satisfying the relations
engines: none
formal: mathlib RingHom.injective ; map_inv₀
needs: 070.is-division-ring 020.hom
test: ℂ→ℍ, i↦u for any u with u²=−1; not: Hom(ℍ,ℂ) is non-empty.
from: api:070-A02 leaf:070-r02 cat:division_rings:DivisionRings

### 070.is-division-ring
kind: decision
statement: D≠0 and D^×=D∖{0}; equivalently 0 and D are the only left ideals. A one-sided inverse for every nonzero element suffices.
as-functor: Full subcategory of Rings, closed under filtered colimits and opposite.
why: left ideals: Mat_2(k) has only two two-sided ideals and zero-divisors
origin: native
compute: finite-dimensional algebras over ℚ or F_q: Wedderburn decomposition and local invariants
engines: Sage: is_field (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; Hecke: is_split (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl) ; GAP: IsDivisionRing (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib DivisionRing ; isUnit_iff_ne_zero
needs: 020.units
test: ℍ and (−1,−1)_ℚ are division rings, (1,1)_ℚ≅Mat_2(ℚ) is not; not: Mat_2(ℚ) is a division ring because it is simple.
from: api:070-A01 leaf:070-r01 cat:division_rings:DivisionRings op:division_rings:DivisionRings.extra_super_categories op:rings:Rings.SubcategoryMethods.Division

### 070.to-rings
kind: functor
statement: The inclusion into Rings; full and faithful. No left adjoint: its value at ℤ would be an initial division ring, embedded in both F2 and F3.
as-functor: Fully faithful functor DivRings→Rings; its image lies in the domains, since division rings have no zero-divisors.
why: none
origin: native
compute: nothing to compute
engines: none
formal: mathlib DivisionRing.toRing
needs: 070.is-division-ring
test: The image is closed under D↦D^op; not: under products.
from: api:070-A01 leaf:070-r01

### 070.nonzero-group
kind: functor
statement: D^×=D∖{0}, a group under multiplication; abelian iff D is a field.
as-functor: Functor to groups, restriction of the unit group functor.
why: none
origin: derived 020.units
compute: extended Euclid is not available; inverse by the reduced norm or linear algebra over the centre
engines: Hecke: inv (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgMatElem.jl) ; GAP: Units (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Units.mk0 ; Units.val_inv_eq_inv_val
needs: 020.units 070.is-division-ring
test: In ℍ, (1+i)^{-1}=(1−i)/2; not: ij=ji in ℍ^×.
from: api:070-A01 leaf:070-r01

### 070.left-and-right-quotients
kind: map
statement: For b≠0: a/b=ab^{-1}, the unique x with xb=a; b∖a=b^{-1}a, the unique y with by=a. They agree iff b^{-1} commutes with a.
as-functor: Two maps D×D^×→D; exchanged by D↔D^op; natural in D.
why: b≠0; they differ in noncommutative D
origin: native
compute: one inversion and one product
engines: GAP: LeftQuotient (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: divexact_left, divexact_right (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl)
formal: mathlib div_mul_cancel₀ ; inv_mul_cancel₀
needs: 070.nonzero-group
test: In ℍ: i/j=−k and j∖i=k; not: the two quotients agree in ℍ.
from: api:070-A01 leaf:070-r01 api:070-A02 leaf:070-r02

### 070.center
kind: constructor
statement: Z(D) is a field; D is a Z(D)-algebra. The centralizer of any subset of D is a division subring.
as-functor: Functor on isomorphisms and on surjections (only isomorphisms here), not on all morphisms.
why: ℂ→ℍ does not map Z(ℂ) to Z(ℍ)
origin: derived 020.centralizer
compute: linear algebra for finite-dimensional D
engines: GAP: Center (https://docs.gap-system.org/doc/ref/chap0.html) ; Hecke: center (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib Subring.center
needs: 020.centralizer 070.is-division-ring
test: Z(ℍ)=ℝ; not: a maximal subfield of ℍ is its centre.
from: api:070-A01 leaf:070-r01 ; Mathlib Algebra/Ring/Subring/Centralizer

### 070.finite-is-commutative
kind: theorem
statement: Every finite division ring is a field (Wedderburn). So the finite objects are the F_q.
as-functor: The full subcategories of finite division rings and finite fields coincide.
why: finite: ℍ. Every finite domain is a division ring, hence a field; ℤ is an infinite domain that is not
origin: native
compute: nothing to compute
engines: none
formal: mathlib littleWedderburn ; Finite.isDomain_to_isField
needs: 070.center 023.is-field
test: A ring with 9 elements without zero-divisors is F_9; not: every division ring of characteristic p is commutative.
from: op:division_rings:DivisionRings.Finite_extra_super_categories

### 070.linear-algebra-over
kind: theorem
statement: Every left D-module is free, any two bases have the same cardinality, every submodule has a complement; Mat_n(D) is simple Artinian. Conversely a ring over which every left module is free is a division ring or 0.
as-functor: dim: iso classes of left D-modules → cardinals is a bijection.
why: a basis of an infinitely generated module uses choice; left and right ranks of a matrix over D: use column right rank = row left rank
origin: native
compute: Gaussian elimination with left row operations
engines: GAP: TriangulizedMat (https://docs.gap-system.org/doc/ref/chap0.html) ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl)
formal: mathlib Module.Free.of_divisionRing ; Module.finrank
needs: 070.is-division-ring 025.free 054.basis
test: ℍ² has dimension 2 over ℍ and 8 over ℝ; not: A and its transpose have equal left row rank over ℍ (A=[[1,j],[i,k]] has 1, since (i,k)=i(1,j), and its transpose has 2).
from: Mathlib LinearAlgebra/Dimension/DivisionRing

### 070.quaternion-algebra
kind: constructor
statement: For a field F, char≠2, a,b∈F^×: (a,b)_F with basis 1,i,j,ij, i²=a, j²=b, ji=−ij. Norm N(x+yi+zj+wij)=x²−ay²−bz²+abw². It is a division ring iff N has no nontrivial zero, iff ax²+by²=z² has only the zero solution; otherwise it is Mat_2(F).
as-functor: Constructor F^×/F^{×2}×F^×/F^{×2}→iso classes of 4-dimensional central simple algebras; compatible with field extension.
why: char≠2: in characteristic 2 use i²+i=a
origin: native
compute: over ℚ: Hilbert symbols at finitely many primes
engines: Hecke: quaternion_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl) ; GAP: QuaternionAlgebra (https://docs.gap-system.org/doc/ref/chap0.html) ; PARI: alginit (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib QuaternionAlgebra ; Quaternion.instDivisionRing
needs: 070.is-division-ring 023.square-classes 020.presented-ring
test: (−1,−1)_ℝ=ℍ; (−1,−1)_{ℚ_3}≅Mat_2; not: (−1,−1)_ℚ≅(−1,−3)_ℚ.
from: Sage QuaternionAlgebra ; Hecke quaternion_algebra

### 070.ore-skew-fields
kind: constructor
statement: For a left and right Ore domain R, the localisation at all nonzero elements is a division ring containing R; e.g. K(x;σ,δ) from skew polynomials with σ an automorphism, and the Weyl division ring. Left Noetherian domains are left Ore.
as-functor: Left adjoint to division rings→(Ore domains, injective morphisms).
why: Ore: the free algebra k⟨x,y⟩ has no such localisation, though it embeds in a universal skew field
origin: derived 020.ore-localization
compute: left fractions with common multiples from left gcds
engines: Sage: OreFunctionField (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/ore_function_field.py) ; AbstractAlgebra: fraction_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl)
formal: mathlib nonempty_oreSet_of_strongRankCondition (Noetherian domains are Ore, by StrongRankCondition.of_isNoetherian), OreLocalization.instDivisionRingNonZeroDivisors ; new for the adjunction and K(x;σ,δ)
needs: 020.ore-localization 020.skew-polynomial-ring 070.is-division-ring
test: ℂ(x;conj) is a division ring of infinite dimension over ℂ; not: it is commutative.
from: Sage OreFunctionField ; Mathlib RingTheory/OreLocalization
