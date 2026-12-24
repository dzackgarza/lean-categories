# binary-quadratic-forms: Integral binary quadratic forms
objects: triples (a,b,c) ∈ R³, the form ax²+bxy+cy², with R a commutative ring; the arithmetic items take R = ℤ and say so
morphisms: substitutions A ∈ Mat_2(R) with q∘A = p; the proper groupoid uses SL_2(R)
kind: chosen
paired-with: based-quadratic-modules (n = 2); functor binary-quadratic-forms.to-quadratic
equality: of coefficients; proper equivalence (SL_2) and wide equivalence (GL_2) are two different relations; all decidable over ℤ
forgets-to: binary-quadratic-forms.to-quadratic
parallel-routes: none


### binary-quadratic-forms.form
kind: constructor
statement: (a,b,c) ↦ q = ax²+bxy+cy² with discriminant D = b²−4ac, content gcd(a,b,c), primitive if the content is R. Over ℤ D ≡ 0,1 mod 4 and every such D occurs, by the principal form x²−(D/4)y² or x²+xy−((D−1)/4)y².
as-functor: Objects of the action groupoid of SL_2(R) on R³; D is invariant.
why: none
origin: native
compute: Arithmetic.
engines: Sage: BinaryQF, BinaryQF.principal, BinaryQF.discriminant (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: mathlib discrim (b²−4ac), QuadraticAlgebra.discr_emod_four_eq_zero_or_one, QuadraticAlgebra.discr_ediv_emod (every D ≡ 0,1 mod 4 occurs, stated for quadratic algebras) ; new for the forms and the content
needs: based-quadratic-modules.coefficients
test: (1,1,1) has D = −3. not: a form with D = 2 exists over ℤ.
from:  ; Sage BinaryQF

### binary-quadratic-forms.to-quadratic
kind: functor
statement: (a,b,c) ↦ the quadratic module (R²,q) with its basis; fully faithful onto rank 2, and its orientation-preserving version keeps the generator of Λ²R².
as-functor: binary forms → based-quadratic-modules(R) with n = 2.
why: none
origin: native
compute: Identity.
engines: Sage: BinaryQF.polynomial (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: new (coefficients in two variables)
needs: binary-quadratic-forms.form
test: (1,0,1) ↦ x²+y². not: SL_2-classes and isometry classes coincide: (2,1,3) and (2,−1,3) are GL_2- but not SL_2-equivalent.
from:  ; category structure

### binary-quadratic-forms.fundamental-discriminant
kind: decision
statement: D ∈ ℤ is a discriminant iff D ≡ 0,1 mod 4, and fundamental iff D ≡ 1 mod 4 is squarefree or D = 4m, m ≡ 2,3 mod 4 squarefree; the D ≠ 1 of this kind are the discriminants of quadratic fields. Every nonsquare discriminant is uniquely D = f²D_0 with D_0 fundamental; quaddisc(n) is that of ℚ(√n).
as-functor: Function ℤ → decision; D ↦ (D_0,f) is natural for the inclusion of orders of conductor f.
why: nonsquare: truth, D = 4 = 2²·1 corresponds to the split algebra ℚ×ℚ
origin: native
compute: Factorization of D.
engines: PARI: isfundamental, coredisc, quaddisc (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: mathlib Int.IsFundamentalDiscr, Int.isFundamentalDiscr_iff_squarefree, QuadraticAlgebra.Int.isIntegrallyClosed_iff ; new for D = f²D_0 and quaddisc
needs: binary-quadratic-forms.form
test: −4, 5, 8, −23 are fundamental. not: −12 is.
from: cap:quadratic.fundamental-discriminant

### binary-quadratic-forms.reduced
kind: decision
statement: For D < 0, a > 0: reduced iff |b| ≤ a ≤ c, with b ≥ 0 if |b| = a or a = c. For D > 0 nonsquare: reduced iff |√D − 2|a|| < b < √D. For each D finitely many reduced forms.
as-functor: Predicate on forms of discriminant D.
why: D nonsquare for D > 0: truth, square D gives rational isotropic lines and a different normal form (a,b,0), 0 ≤ a < b
origin: native
compute: Comparisons with ⌊√D⌋.
engines: Sage: BinaryQF.is_reduced, BinaryQF_reduced_representatives (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: new (inequalities)
needs: binary-quadratic-forms.form
test: (2,1,3) is reduced (D = −23). not: (3,1,2) is.
from:  ; Sage BinaryQF

### binary-quadratic-forms.reduce
kind: universal
statement: Every form of nonsquare D is SL_2(ℤ)-equivalent to a reduced one, with transformation matrix. For D < 0 definite the reduced form is unique; for D > 0 the reduced forms of a class form one cycle under the right-neighbour step.
as-functor: Section of π_0 for D < 0; for D > 0 a map to cycles.
why: as binary-quadratic-forms.reduced: uniqueness for D > 0 is false, (1,1,−1) and (−1,1,1) lie in one cycle
origin: native
compute: Gauss reduction, O(log) steps.
engines: Sage: BinaryQF.reduced_form, BinaryQF.cycle (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html); PARI: qfbred, qfbredsl2 (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Hecke: reduce_binary_form (https://github.com/thofma/Hecke.jl/blob/master/src/HypellCrv/HypellCrv.jl)
formal: new (descent on |b|)
needs: binary-quadratic-forms.reduced
test: (3,7,5) (D = −11) reduces to (1,1,3). not: distinct reduced forms with D > 0 are inequivalent.
from: m:forms:reduced_binary_form m:forms:reduced_binary_form1

### binary-quadratic-forms.equivalent
kind: decision
statement: Given p,q of the same nonsquare discriminant decide SL_2(ℤ)- and GL_2(ℤ)-equivalence and return a matrix; the full set of matrices is a coset of the automorph group.
as-functor: Equality in π_0 of the groupoids.
why: none
origin: derived binary-quadratic-forms.reduce based-quadratic-modules.equivalent
compute: Compare reduced forms or cycles.
engines: Sage: BinaryQF.is_equivalent (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: new (.reduce)
needs: binary-quadratic-forms.reduce
test: (2,1,3) ~ (2,−1,3) under GL_2. not: they are SL_2-equivalent.
from:  ; Sage BinaryQF

### binary-quadratic-forms.automorphs
kind: constructor
statement: Aut^+(q) = {A ∈ SL_2(ℤ): q∘A = q} for q primitive of nonsquare D ≅ solutions of t²−Du² = 4 by A = [[(t−bu)/2,−cu],[au,(t+bu)/2]]. For D < 0 of order 6,4,2 (D = −3,−4, else); for D > 0 ≅ {±1}×ℤ.
as-functor: Isotropy groups of the action groupoid; ≅ norm-one units of the order O_D.
why: nonsquare: truth, for D square the group is {±1}
origin: native
compute: Pell equation by the cycle length.
engines: PARI: quadunitnorm (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: mathlib Pell.existsUnique_pos_generator, Pell.IsFundamental.eq_zpow_or_neg_zpow (solutions of x²−dy²=1, d>0), QuadraticAlgebra.Int.isUnit_iff_eq_one_or_neg_one (D<−4) ; new for Aut^+(q) and the equation t²−Du²=4
needs: binary-quadratic-forms.reduce
test: |Aut^+(x²+xy+y²)| = 6. not: Aut^+(x²−2y²) is finite.
from:  ; Gauss theory

### binary-quadratic-forms.composition
kind: functor
statement: For primitive forms of the same D, the class of q_1*q_2 with q_1(x)q_2(y) = q_3(B(x,y)) for the Gauss bilinear map B; C(D) = {primitive proper classes, positive if D < 0} is a finite abelian group, identity the principal class, inverse (a,−b,c).
as-functor: Group structure on π_0 of the proper groupoid; for O_{D'} ⊂ O_D of index f a surjection C(D') → C(D).
why: primitive, same D: truth, imprimitive classes have no inverse
origin: native
compute: Dirichlet composition, NUCOMP.
engines: PARI: qfbcomp, qfbpow, nucomp, nupow (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: new (group law through .to-ideals)
needs: binary-quadratic-forms.equivalent binary-quadratic-forms.to-ideals
test: C(−23) ≅ ℤ/3, generated by (2,1,3). not: composition is defined on GL_2-classes.
from:  ; Gauss composition

### binary-quadratic-forms.to-ideals
kind: comparison
statement: (a,b,c) ↦ the oriented invertible ideal aℤ+((−b+√D)/2)ℤ of O_D = ℤ[(D+√D)/2]; gives C(D) ≅ Pic^+(O_D) (narrow; equal to Pic for D < 0). Norm form: α ↦ N(α)/N(𝔞) inverts it.
as-functor: Equivalence of groupoids between oriented primitive forms and invertible oriented O_D-modules of rank one.
why: primitive: truth, imprimitive forms correspond to non-invertible modules
origin: native
compute: Basis computation.
engines: Sage: BinaryQF.form_class (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: new (Bhargava's formulation)
needs: binary-quadratic-forms.form 047.ideal
test: (2,1,3) ↦ a prime above 2 in ℚ(√−23). not: Pic^+ = Pic for D = 12 (orders 2 and 1).
from:  ; Gauss composition

### binary-quadratic-forms.class-number
kind: method
statement: h(D) = |C(D)|; for D < 0 the number of reduced primitive positive forms; h(f²D_0) = h(D_0) f ∏_{p|f}(1−(D_0/p)/p)/[O^1:O_f^1], D_0 fundamental, O^1 and O_f^1 the units of norm 1 of the orders of discriminant D_0 and f²D_0; Hurwitz numbers H(N) weight classes by 1/|Aut^+/±1|.
as-functor: Cardinality of binary-quadratic-forms.composition.
why: norm 1: h counts proper classes (narrow class group); for D = 45, f = 3: 4/[O^1:O_3^1] = 4/2 = 2, whereas the index of the full unit groups is 4
origin: derived binary-quadratic-forms.composition 005.cardinality
compute: Enumeration; baby-step giant-step; analytic class number formula.
engines: PARI: qfbclassno, qfbhclassno, quadclassunit (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: new (finiteness of reduced forms)
needs: binary-quadratic-forms.composition binary-quadratic-forms.reduced
test: h(−23) = 3, h(−163) = 1. not: h(−20) = 1.
from: cap:quadratic.class-number

### binary-quadratic-forms.genera
kind: method
statement: C(D)/C(D)² ≅ (ℤ/2)^{μ−1}, with μ the number of assigned characters of D; two forms are in one genus iff they represent the same values in (ℤ/D)^×; ambiguous classes = C(D)[2].
as-functor: Genus characters: homomorphisms C(D) → {±1}.
why: none
origin: native
compute: Evaluate characters at a represented value prime to 2D.
engines: Sage: TernaryQF.xi (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html)
formal: new (Gauss genus theory)
needs: binary-quadratic-forms.composition lattice-genera.same-genus
test: D = −20: x²+5y² and 2x²+2xy+3y² are in two genera. not: classes in one genus are equivalent: D = −23 has one genus and 3 classes.
from:  ; Gauss genus theory

### binary-quadratic-forms.solve
kind: method
statement: For n ≠ 0 and D nonsquare the set {(x,y) ∈ ℤ² : q(x,y) = n} is a finite union of orbits of Aut^+(q); a primitive solution with b' (b'² ≡ D mod 4n) corresponds to (n,b',c') ~ q.
as-functor: Set of points of the fibre q⁻¹(n) with Aut^+-action.
why: n ≠ 0: truth, xy = 0 has infinitely many solutions and Aut^+ = ±1; D nonsquare: excludes the degenerate and split forms, solved by factoring
origin: native
compute: Square roots of D mod 4n, equivalence with (n,b',c'); Cornacchia for x²+dy².
engines: PARI: qfbsolve, qfbcornacchia (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Sage: BinaryQF.solve_integer (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: new (.equivalent)
needs: binary-quadratic-forms.equivalent binary-quadratic-forms.automorphs
test: x²+y² = 13 has 8 solutions. not: x²+5y² = 3 is solvable.
from:  ; Sage BinaryQF

### binary-quadratic-forms.cm-point
kind: method
statement: For D < 0, a > 0, τ_q = (−b+√D)/(2a) in the upper half plane; τ_{q∘A} = A⁻¹τ_q; bijection of positive primitive forms with quadratic irrationalities of discriminant D.
as-functor: SL_2(ℤ)-equivariant map to the upper half plane.
why: D < 0: truth, for D > 0 the roots are real
origin: native
compute: Exact in ℚ(√D).
engines: Sage: BinaryQF.complex_point (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/binary_qf.html)
formal: mathlib UpperHalfPlane (the target) ; new for the map and the bijection
needs: binary-quadratic-forms.form
test: (1,1,1) ↦ (−1+√−3)/2. not: τ_q determines q without a condition on the content: (1,1,1) and (2,2,2) have the same τ.
from:  ; Sage BinaryQF
