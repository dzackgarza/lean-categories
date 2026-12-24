# generated-ideals: Ideals with a chosen generating family
objects: pairs (S, a:S→U(R)) for a fixed ring R, S any set (finite when stated); the ideal is I_a={finite sums Σr_s a_s}. A list, a repeated entry and a zero entry are allowed
morphisms: (S,a)→(T,b): a matrix (r_{st}), finitely supported in t for each s, with a_s=Σ_t r_{st}b_t; that is, an R-linear map R^(S)→R^(T) over R. Identity and matrix product
kind: chosen
paired-with: 047-ideals-r; functor generated-ideals.forget-generators
equality: objects: equal index sets and equal families; two generating families of the same ideal are isomorphic only when invertible matrices relate them, e.g. (2) and (4,6) over ℤ give the same ideal and are not isomorphic here
forgets-to: generated-ideals.forget-generators generated-ideals.free-cover-map
parallel-routes: to modules by the ideal or by the image of the free cover: cell generated-ideals.cover-ideal-comparison (isomorphism I≅R^(S)/ker). To sets by S or by I_a: two functors, never identified.

### generated-ideals.from-family
kind: constructor
statement: For any map a:S→U(R) the object (S,a). Finite S of size n gives an ideal with n chosen generators; a principal ideal has S a point; the empty family gives 0. Generators of I_aS' for φ:R→S' are φ∘a.
as-functor: Points correspond to Hom_Set(S,U(R)); covariant in R by φ_*, contravariant in S by a↦a∘u.
why: none
origin: native
compute: a finite list of elements, or a rule s↦a_s on an enumerated set S
engines: Sage: ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/rings.py) ; AbstractAlgebra: ideal (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Ideal.jl) ; Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: ideal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.span ; Set.range
needs: 001.map 047.ideal
test: (2,0,4) in ℤ has 3 generators and ideal 2ℤ; not: (S,a) is determined by the ideal I_a.
from: api:047-A03 leaf:047-r03 m:rings:gens m:rings:ngens m:rings:gen m:rings:generators m:rings:Ideal_1poly_field

### generated-ideals.forget-generators
kind: functor
statement: (S,a)↦I_a; a morphism (r_{st}) gives I_a⊆I_b. Every ideal is in the image (take S=I). Full: I_a⊆I_b lifts to a matrix by choosing coefficients. Not faithful when b has a non-zero relation.
as-functor: Functor to 047, essentially surjective and full, not faithful. A section on objects is a choice; the family S=I is one, natural in I.
why: full needs a choice of coefficients for each s∈S: finite choice for finite S, the axiom of choice for infinite S without an algorithm
origin: native
compute: containment of I_a in I_b by generated-ideals.lift
engines: none
formal: new (Ideal.span_le packaged as a functor)
needs: generated-ideals.from-family 047.generated-by
test: (4,6) and (2) map to the same ideal; not: the functor reflects isomorphisms.
from: api:047-A04 leaf:047-r05

### generated-ideals.free-cover-map
kind: functor
statement: q_a:R^(S)→I_a, e_s↦a_s, surjective; i∘q_a:R^(S)→R has value a_s at e_s, so a is recovered from q_a. A morphism is exactly a map of free modules over R.
as-functor: Fully faithful functor to the category of modules R^(S) over R (slice over the left module R); its object is the pullback of free covers along I↦I as a module.
why: none
origin: native
compute: the row matrix (a_s) for finite S
engines: Macaulay2: gens (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; Singular: ideal (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Finsupp.linearCombination, Finsupp.range_linearCombination, Finsupp.linearCombination_single
needs: generated-ideals.from-family 052.free-cover 047.to-modules
test: For (2,3) over ℤ, q(x,y)=2x+3y and q(−1,1)=1; not: q_a is injective for (2,3).
from: api:047-A05 leaf:047-r06

### generated-ideals.cover-ideal-comparison
kind: cell
statement: The ideal I_a and the quotient R^(S)/ker(q_a) are isomorphic R-modules by the map induced by q_a.
as-functor: Invertible 2-cell from (S,a)↦R^(S)/ker q_a to the composite of forget-generators with 047→025; component q̄_a, natural in morphisms of families.
why: none
origin: native
compute: presentation of I_a as a module from its syzygies
engines: Macaulay2: image (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib LinearMap.quotKerEquivRange with Finsupp.range_linearCombination (the range is I_a)
needs: generated-ideals.free-cover-map generated-ideals.syzygies generated-ideals.forget-generators
test: (x,y)⊂k[x,y] ≅ R²/R(y,−x); not: the ideal (x,y) is a free module.
from: api:047-A05 leaf:047-r06

### generated-ideals.lift
kind: map
statement: For b∈I_a: a family (r_s), finite support, with b=Σr_sa_s. The set of all such families is the fibre q_a^{-1}(b), a torsor under ker q_a. For a list of b's the answer is a matrix, i.e. a morphism of this category.
as-functor: A section of q_a on sets; an R-linear section exists iff I_a is projective.
why: linear section: (x,y)⊂k[x,y] is not projective
origin: derived generated-ideals.free-cover-map 047.membership
compute: over a Euclidean domain by the extended Euclidean algorithm; polynomial rings by Gröbner bases with transformation matrix; exponential degrees occur in general
engines: Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; AbstractAlgebra: gcdx (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; Macaulay2: quotientRemainder (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: lift (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.mem_span_range_iff_exists_fun, Finsupp.mem_span_range_iff_exists_finsupp (existence of the family for one element) ; new for the torsor and the matrix
needs: generated-ideals.free-cover-map 047.membership
test: 2=(−1)·4+1·6 and also 2=2·4+(−1)·6; not: the coefficients of 2 in (4,6) are unique.
from: api:047-A11 leaf:047-r11 m:rings:RingExtensionWithGen

### generated-ideals.syzygies
kind: functor
statement: Syz(a)=ker(q_a)={(r_s) finite support: Σr_sa_s=0}, a submodule of R^(S). For pairs a_s,a_t in a commutative ring the Koszul syzygies a_te_s−a_se_t lie in it.
as-functor: Functor to R-modules by restriction of matrices; exact sequence 0→Syz(a)→R^(S)→I_a→0.
why: finitely generated for finite S when R is Noetherian (coherent suffices): in R=k[x,y_1,y_2,…]/(xy_i), Syz(x)=(y_1,y_2,…)
origin: native
compute: Schreyer's algorithm from a Gröbner basis; kernels of integer matrices over ℤ
engines: Sage: syzygy_module (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: syzygy_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl) ; Macaulay2: syz (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: syz (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib LinearMap.ker of Finsupp.linearCombination ; lean-categories LeanCategories/ForMathlib/KoszulComplexPort.lean (d∘d=0 of the Koszul complex, which in lowest degree gives the Koszul syzygies)
needs: generated-ideals.free-cover-map 025.kernel
test: Syz(x,y) over k[x,y] is generated by (y,−x); not: Syz(x²,xy)=((xy,−x²)) (it is generated by (y,−x)).
from: api:047-A11 leaf:047-r11 m:rings:syzygy_module ; survey 4.3

### generated-ideals.free-resolution
kind: constructor
statement: An exact sequence …→R^(S_2)→R^(S_1)→R^(S)→R→R/I→0 with chosen bases. For graded I with homogeneous generators the free modules carry shifts R(−d) and the maps have degree 0. A minimal graded resolution over a field-based graded ring is unique up to isomorphism and gives the graded Betti numbers β_{ij}.
as-functor: A choice for each (S,a); functorial up to chain homotopy. The minimal one is a functor to resolutions modulo non-canonical isomorphism.
why: Noetherian for finite ranks; R=k[x_1..x_n] for length ≤n (Hilbert): over k[x]/(x²) the resolution of (x) is infinite
origin: native
compute: iterate syzygies; minimise by cancelling unit entries
engines: Sage: free_resolution, graded_free_resolution (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; Oscar: free_resolution (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeResolutions.jl) ; Macaulay2: resolution, betti (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: res, mres, betti (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib CategoryTheory.ProjectiveResolution (projective, without chosen bases or grading) ; new for free resolutions with bases, graded shifts, minimality and Betti numbers
needs: generated-ideals.syzygies
test: (x,y)⊂k[x,y] has resolution 0→R(−2)→R(−1)²→R; not: every ideal of k[x,y] has a resolution of length 0.
from: m:rings:free_resolution m:rings:graded_free_resolution

### generated-ideals.koszul-and-regular-sequences
kind: constructor
statement: For a list a_1..a_n in commutative R: a is regular if a_i is a nonzerodivisor on R/(a_1..a_{i−1}) for all i and R/(a)≠0. The Koszul complex K(a)=⊗(R→^{a_i}R) is Λ^•R^n; it resolves R/(a) when a is regular.
as-functor: K is a functor of (S,a) for finite ordered S; for R Noetherian, M finitely generated and IM≠M all maximal M-regular sequences in I have one length depth_I(M).
why: Noetherian and I⊆rad for the converse and for independence of order: in k[x,y,z], x,y(1−x),z(1−x) is regular while y(1−x),z(1−x),x is not
origin: native
compute: colon ideals (a_1..a_{i−1}):a_i ; Koszul homology
engines: Oscar: is_regular_sequence, koszul_complex (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Macaulay2: koszul, codim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: is_regs (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib RingTheory.Sequence.IsRegular, koszulComplex ; new for the resolution
needs: generated-ideals.from-family 047.colon
test: x,y in k[x,y] is regular; not: x²,xy in k[x,y] is regular.
from: Mathlib RingTheory/Regular/RegularSequence ; Macaulay2 koszul

### generated-ideals.sum-product-generators
kind: map
statement: (S,a)+(T,b)=(S⊔T,[a,b]) with ideal I_a+I_b; (S,a)·(T,b)=(S×T,a_sb_t) with ideal I_aI_b (R commutative); (S,a)^n=(S^n, products). The unit family (*,1) is neutral for the product up to S×*≅S.
as-functor: Two monoidal structures; forget-generators is strong monoidal to (Ideal,+) and (Ideal,·).
why: commutative: for left ideals of a noncommutative ring the products a_sb_t need not generate I_aI_b
origin: native
compute: concatenation and pairwise multiplication
engines: Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; Singular: mult (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Ideal.span_union, Ideal.span_mul_span, Submodule.span_pow (for ideals, with sets of generators in place of families)
needs: generated-ideals.from-family 001.coproduct 001.product 047.sum 047.product
test: (x,y)·(x,y)=(x²,xy,yx,y²) has 4 generators; not: it equals (x,y)² with 3 generators as an object here.
from: api:047-A13 leaf:047-r13 api:047-A04 leaf:047-r05

### generated-ideals.base-change-of-generators
kind: functor
statement: For φ:R→R', (S,a)↦(S,φ∘a), a matrix ↦ its image; I_{φa}=I_aR'.
as-functor: Functor over ideal extension: forget-generators commutes with it strictly. φ↦φ_* is functorial. The map R'⊗I_a→I_{φa} is surjective, not always injective.
why: injectivity needs φ flat: R=k[x], R'=k, I=(x): k⊗I≅k→0
origin: native
compute: apply φ to each generator
engines: Oscar: base_change (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Morphisms/Methods.jl) ; Macaulay2: substitute (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/)
formal: mathlib Ideal.map_span
needs: generated-ideals.from-family 047.extension-contraction
test: (6,x) extends to (0,x)=(x) over F3[x]; not: contraction of ideals sends generators to generators.
from: api:047-A14 leaf:047-r14

### generated-ideals.principal-generator
kind: constructor
statement: R commutative, a a finite family whose ideal I_a is principal: a d with (d)=I_a, a gcd of the family. d is unique up to units when R is a domain. For ℤ the generator is taken ≥0; for K[x] monic or 0; in general no choice is canonical.
as-functor: Section of the map R→Ideal(R) over principal ideals. For ℤ it is a monoid isomorphism from ideals to (ℕ,·). No section is natural for ring automorphisms: in ℤ[i], conjugation sends (1+i) to itself and 1+i to −i(1+i).
why: finite: computability (a principal ideal has generators d for any family); principal: truth, (x,y)⊂k[x,y] has gcd 1 and is not (1)
origin: native
compute: Euclidean algorithm; number field orders by class group and S-unit methods
engines: Sage: gens_reduced (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py), gen (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/fraction_field.py) ; AbstractAlgebra: gcd (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl) ; Hecke: is_principal (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl) ; PARI: bnfisprincipal (https://pari.math.u-bordeaux.fr/dochtml/html-stable/)
formal: mathlib Submodule.IsPrincipal.generator (a chosen generator of any principal submodule), IsBezout.gcd (two elements only), Ideal.span_singleton_eq_span_singleton (uniqueness up to units in a domain)
needs: generated-ideals.from-family 047.is-principal
test: (4,6,10)=(2) in ℤ with nonnegative generator 2; not: (2,x)⊂ℤ[x] has a principal generator.
from: api:047-A07 leaf:047-r08 m:rings:gens_reduced m:rings:canonical_associate

### generated-ideals.bezout-relation
kind: map
statement: For finite (a_s) with principal ideal (d): coefficients u_s with Σu_sa_s=d and c_s with a_s=c_sd. These are two mutually related morphisms (S,a)⇄(*,d). If d=0 then all a_s=0 and u is arbitrary.
as-functor: Isomorphism of ideals lifted to morphisms of families; u is a choice in a torsor under Syz(a).
why: none
origin: derived generated-ideals.lift generated-ideals.principal-generator
compute: extended Euclid over Euclidean domains; normal forms of u of least size for ℤ
engines: Sage: xgcd (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element.pyx) ; AbstractAlgebra: gcdx (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/algorithms/GenericFunctions.jl) ; PARI: bezout, matsolvemod (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; GAP: Gcdex (https://docs.gap-system.org/doc/ref/chap0.html)
formal: mathlib Int.gcd_eq_gcd_ab ; IsBezout.gcd_eq_sum
needs: generated-ideals.lift generated-ideals.principal-generator
test: 2=−1·4+1·6; not: a family with Σu_sa_s=d for some d has ideal (d) (take 4=1·4+0·6).
from: api:047-A11 leaf:047-r11 api:047-A07 leaf:047-r08

### generated-ideals.change-of-generators
kind: comparison
statement: (S,a) and (T,b) have the same ideal iff there are matrices P,Q with a=Pb, b=Qa. PQ−1 has rows in Syz(a). For local R and minimal finite families P is invertible.
as-functor: The fibre of forget-generators over I is connected; it is a groupoid on minimal families in the local case.
why: local and minimal: over ℤ, (2) and (4,6); also (1) and (2,3) are both irredundant of different sizes
origin: derived generated-ideals.lift
compute: two matrices by generated-ideals.lift
engines: Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/morphism.pyx) ; Macaulay2: quotientRemainder (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: lift (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib LinearEquiv.exists_of_length_eq_spanRank (over a local ring two minimal lists of generators of an ideal differ by an invertible linear map) ; new for the matrices P and Q of two families in general, entrywise from Ideal.mem_span_range_iff_exists_fun
needs: generated-ideals.lift generated-ideals.forget-generators
test: (x,y) and (x+y,y) differ by an invertible matrix; not: all irredundant generating sets of ℤ have one element ((2,3) generates it).
from: api:047-A04 api:047-A15 leaf:047-r15

### generated-ideals.minimal-generators
kind: decision
statement: a is irredundant if no a_s lies in the ideal of the others. μ(I) is the least cardinality of a generating family. For I finitely generated in a local ring (R,m), or homogeneous in R=⊕_{n≥0}R_n with R_0=R/m a field and homogeneous generating families, μ(I)=dim_{R/m}I/mI and every irredundant family has μ(I) members.
as-functor: μ is a map from ideals to cardinals, with μ(I+J)≤μ(I)+μ(J); not monotone in I.
why: local or graded: truth, ℤ=(1)=(2,3); finitely generated: truth, a valuation ring with value group ℚ has m=mm≠0
origin: native
compute: linear algebra modulo m; removal of redundant generators by membership tests
engines: Oscar: minimal_generating_set (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyQuo.jl) ; Macaulay2: mingens, trim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: minbase (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Submodule.spanRank, Submodule.spanFinrank (least cardinality), IsLocalRing.spanFinrank_eq_finrank_quotient (local case) ; new for the graded case and for irredundant families
needs: generated-ideals.from-family 047.membership 047.product
test: μ((x,y)^2)=3 in k[x,y]_{(x,y)}; not: J⊆I implies μ(J)≤μ(I).
from: m:rings:basis ; Oscar minimal_generating_set

### generated-ideals.interreduction
kind: map
statement: For a in a polynomial ring with a chosen monomial order, a family with the same ideal in which no term of any member is divisible by the leading monomial of another; leading coefficients 1 over a field. It depends on the order of the list unless a is a Gröbner basis.
as-functor: A map on families over the identity of ideals; not a functor and not a normal form of the ideal.
why: field for leading coefficient 1: 2x∈ℤ[x] cannot be made monic; over ℤ a leading term is compared with its coefficient
origin: derived groebner-ideals.normal-form
compute: repeated division
engines: Sage: interreduced_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/multi_polynomial_ideal.py) ; Oscar: normal_form (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/ModuleGens.jl) ; Singular: interred (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm) ; SymPy: reduced (https://github.com/sympy/sympy/blob/master/sympy/polys/numberfields/modules.py)
formal: lean-categories LeanCategories/Algebra/Polynomial.lean (reduction of the members of a minimal Gröbner basis by each other, without the proof that the result is reduced) ; new for arbitrary finite families
needs: groebner-ideals.normal-form generated-ideals.from-family
test: (x+y,x) reduces to (x,y); not: interreduced families of the same ideal are equal (e.g. (xy−1,y²−1) and its reduced basis (x−y,y²−1)).
from: m:rings:interreduced_basis

### generated-ideals.determinantal-ideals
kind: constructor
statement: For an m×n matrix A over commutative R, I_k(A) is generated by the k×k minors, indexed by pairs of k-subsets; I_0=R, I_k=0 for k>min(m,n); I_{k+1}⊆I_k; I_k(PAQ)=I_k(A) for invertible P,Q.
as-functor: Constructor on matrices. Reading the m rows as relations on n generators, M=coker(R^m→R^n, v↦vA), I_{n−k}(A)=Fitt_k(M) depends only on M.
why: none
origin: native
compute: minors; for R Euclidean from the Smith form
engines: AbstractAlgebra: minors (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Matrix.jl) ; Oscar: fitting_ideal (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Macaulay2: minors, fittingIdeal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: minor (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib MvPolynomial.determinantalIdeal (minors of the generic matrix), Matrix.aeval_mvPolynomialMinor (evaluation at a matrix gives its minors) ; new for the ideal of minors of a matrix over R (Ideal.span of the minors, or the image of the generic ideal), I_{k+1}⊆I_k and invariance under P, Q
needs: generated-ideals.from-family matrices-r.matrix
test: I_1(diag(2,6))=(2), I_2=(12); not: I_k(A) determines A.
from: Macaulay2 minors ; Oscar fitting_ideal

### generated-ideals.named-families
kind: constructor
statement: For n≥1 in k[x_0..x_{n−1}]: cyclic n-roots: e_d=Σ_i x_i x_{i+1}⋯x_{i+d−1} (indices mod n) for d<n and x_0⋯x_{n−1}−1; Katsura: x_0+2Σ_{i≥1}x_i−1 and Σ_{l=−(n−1)}^{n−1}x_{|l|}x_{|m−l|}−x_m for 0≤m≤n−2, with x_j=0 for j≥n; field ideal over F_q: x_i^q−x_i.
as-functor: Points of the category of finite families over k[x_0..x_{n−1}]; the field ideal is the kernel of k[x]→Map(k^n,k) for k=F_q.
why: finite k: for infinite k the kernel is 0
origin: native
compute: write down the polynomials
engines: Sage: Cyclic, Katsura, FieldIdeal (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/ideal.py) ; AbstractAlgebra: ideal (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Ideal.jl) ; Singular: cyclic, katsura (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: new
needs: generated-ideals.from-family 022.polynomial-ring
test: The field ideal of F2[x] is (x²+x) with quotient F2×F2; not: cyclic 4-roots has finitely many solutions over ℂ.
from: m:rings:Cyclic m:rings:Katsura m:rings:FieldIdeal
