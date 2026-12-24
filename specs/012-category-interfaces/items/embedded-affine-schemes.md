# embedded-affine-schemes: Affine schemes with chosen equations
objects: (R,n,I) with R a commutative ring, x_1..x_n chosen coordinates and I ⊂ R[x_1..x_n] an ideal with a chosen finite generating family (f_1..f_m) where I is finitely generated; X = V(I) ⊂ 𝔸^n_R
morphisms: R-morphisms of the schemes X → Y; each is given by polynomials g_1..g_m modulo I(X) mapping I(Y) into I(X)
kind: chosen
paired-with: 037-schemes-over-ring; functor embedded-affine-schemes.forget-equations
equality: of presentations; of closed subschemes of 𝔸^n (same ideal, decided by Gröbner bases); of morphisms modulo I; isomorphism is not decidable by a known general algorithm
forgets-to: embedded-affine-schemes.forget-equations embedded-affine-schemes.coordinate-ring
parallel-routes: forget-equations against Spec of coordinate-ring: cell embedded-affine-schemes.coordinate-comparison (identity of Spec R[x]/I)


### embedded-affine-schemes.subscheme
kind: constructor
statement: (f_1..f_m) ↦ X = V(f_1..f_m) = Spec R[x]/(f) with closed immersion into 𝔸^n_R.
as-functor: Functor from ideals of R[x] (reverse inclusion) to closed subschemes.
why: finitely many equations: computability; an arbitrary ideal gives a closed subscheme all the same
origin: native
compute: Immediate.
engines: Sage: AffineSpace_generic.subscheme (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/affine_space.html); Oscar: subscheme (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/AffineSchemes.md); Macaulay2: ideal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib AlgebraicGeometry.IsClosedImmersion.spec_of_quotient_mk, AlgebraicGeometry.AffineSpace.SpecIso (𝔸^n over Spec R is the spectrum of the polynomial ring)
needs: 036.closed-subscheme 037.affine-space
test: V(x²+y²−1) ⊂ 𝔸²_ℚ. not: ideals with the same rational zeros are equal ((x²+1) and (1)).
from: api:036-A03 leaf:036-r03 cap:schemes.affine-schemes

### embedded-affine-schemes.forget-equations
kind: functor
statement: (R,n,I) ↦ (V(I) → Spec R), fully faithful, with image the affine R-schemes of finite type.
as-functor: embedded-affine-schemes(R) → Schemes/Spec R.
why: none
origin: native
compute: Identity on data.
engines: none
formal: lean-categories LeanCategories.AlgebraicGeometry.relativeSpec (algebras ↦ schemes affine over the base) ; new for presented algebras and for the image
needs: embedded-affine-schemes.subscheme 037.relative-spec
test: V(y) ⊂ 𝔸² and 𝔸¹ have isomorphic images. not: they are equal presentations.
from:  ; category structure

### embedded-affine-schemes.coordinate-ring
kind: functor
statement: X ↦ R[x]/I with generators x̄_i; contravariant.
as-functor: embedded-affine-schemes(R)^op → commutative R-algebras with chosen generators → CommAlg_R.
why: none
origin: native
compute: Normal forms.
engines: Sage: ToricVariety_field.coordinate_ring (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html); Oscar: coordinate_ring (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/FTheoryTools/docs/src/family_of_spaces.md)
formal: mathlib Ideal.Quotient.mk (the ring and its generators) ; new for the contravariant functor
needs: embedded-affine-schemes.subscheme 022.quotient
test: For V(xy−1): R[x,x⁻¹]. not: it is a domain for V(xy).
from: api:036-A03 leaf:036-r03

### embedded-affine-schemes.coordinate-comparison
kind: cell
statement: embedded-affine-schemes.forget-equations = 037.relative-spec∘embedded-affine-schemes.coordinate-ring with identity components.
as-functor: Invertible 2-cell.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: embedded-affine-schemes.forget-equations embedded-affine-schemes.coordinate-ring
test: On V(xy−1) the identity. not: it needs a choice of Gröbner basis.
from:  ; category structure

### embedded-affine-schemes.morphism
kind: method
statement: (g_1..g_m) ∈ R[x]^m with f(g) ∈ I(X) for all f ∈ I(Y); equality modulo I(X); composition by substitution; automorphisms by inverse polynomials.
as-functor: Hom-functor.
why: none
origin: native
compute: Gröbner membership.
engines: Sage: SchemeMorphism_polynomial_affine_space (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/affine_space.html); Oscar: morphism (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/MorphismsOfAffineSchemes.md)
formal: mathlib MvPolynomial.aeval, Ideal.quotientMapₐ, AlgebraicGeometry.AffineSpace.homOverEquiv (maps to 𝔸^n are tuples of functions) ; new for the hom sets of embedded schemes
needs: embedded-affine-schemes.coordinate-ring
test: t ↦ (t²,t³) into V(y²−x³). not: t ↦ (t,t) maps there.
from: api:036-A02 leaf:036-r02 cap:schemes.affine-schemes

### embedded-affine-schemes.points
kind: method
statement: X(A) = {a ∈ A^n : f_j(a) = 0} for an R-algebra A; finite enumeration for A finite; bounded height for A a number field; zero-dimensional X over a field: all geometric points by triangular sets with multiplicities.
as-functor: Functor A ↦ X(A).
why: A finite, height bound, or dim 0: termination
origin: native
compute: Search; Gröbner basis to lex order.
engines: Sage: AffineSpace_generic.rational_points, AffineSpace_field.points_of_bounded_height (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/affine_space.html); Oscar: rational_points (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineVariety/Objects/Methods.jl); Macaulay2: decompose (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib MvPolynomial.zeroLocus (points in a field extension of the base field) ; new for an algebra A over a ring and for the enumerations
needs: embedded-affine-schemes.subscheme 037.section
test: x²+y² = 1 has 8 points over 𝔽_7 and 4 over 𝔽_5. not: V(x²+1)(ℚ) is nonempty.
from: cap:schemes.affine-schemes

### embedded-affine-schemes.intersect
kind: functor
statement: For ideals I,J of R[x_1..x_n]: intersection V(I+J); scheme-theoretic union V(I∩J), the least closed subscheme containing both; V(IJ) has the same support but may be larger; closure of the complement V(I)∖V(J) is V(I:J^∞) for J finitely generated; inverse image under a morphism.
as-functor: Operations on the lattice of closed subschemes of 𝔸^n.
why: J finitely generated: truth, V(J) must have quasi-compact complement for the saturation to give the closure
origin: derived 036.closed-subscheme 047.ideal
compute: Gröbner bases, elimination.
engines: Sage: AlgebraicScheme_subscheme.intersection, AlgebraicScheme_subscheme.union, AlgebraicScheme_subscheme.complement (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/algebraic_scheme.html); Macaulay2: saturate (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Saturation/html/index.html)
formal: mathlib PrimeSpectrum.zeroLocus_sup, PrimeSpectrum.zeroLocus_inf, PrimeSpectrum.zeroLocus_mul, Submodule.colon ; new for the closure of the complement and for the inverse image
needs: embedded-affine-schemes.subscheme 047.ideal
test: V(xy) minus V(x) has closure V(y). not: V(I)∩V(J) = V(I∩J).
from: cap:schemes.generic-schemes

### embedded-affine-schemes.image-closure
kind: universal
statement: For φ: X → Y the ideal ker(O(Y) → O(X)) and its V; projection to coordinates is elimination; the constructible image set (Chevalley).
as-functor: 036.scheme-image on presentations.
why: finite presentation (constructible image): truth, Chevalley's theorem
origin: derived 036.scheme-image
compute: Elimination orders; constructible sets by recursion.
engines: Macaulay2: ker, image (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html); Sage: AffineCurve_field.projection (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html)
formal: mathlib RingHom.ker, PrimeSpectrum.closure_range_comap, PrimeSpectrum.isConstructible_range_comap (Chevalley, finite presentation)
needs: embedded-affine-schemes.morphism 036.scheme-image
test: (s,t) ↦ (s,st): image {x≠0}∪{(0,0)}. not: the image is always closed.
from: cap:schemes.affine-schemes

### embedded-affine-schemes.jacobian
kind: method
statement: Jacobian matrix (∂f_j/∂x_i) mod I; Ω_{X/R} = its cokernel (transposed); singular locus for X equidimensional of dimension d over a field: ideal I + (n−d)-minors (Fitting ideal Fitt_d Ω).
as-functor: Compatible with base change; Fitting ideals of Ω are independent of the presentation.
why: equidimensional over a field: truth, components of lower dimension are wrongly declared singular; perfect field: smooth = regular
origin: native
compute: Minors.
engines: Sage: AlgebraicScheme_subscheme.Jacobian_matrix, AlgebraicScheme_subscheme.Jacobian (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/algebraic_scheme.html); Oscar: singular_locus (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Attributes.jl); Macaulay2: jacobian, singularLocus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib Algebra.PreSubmersivePresentation.jacobiMatrix (square part) ; new for the full matrix and the singular locus
needs: quasicoherent-sheaves.differentials embedded-affine-schemes.subscheme
test: y² = x³: singular ideal (x²,y) (char ≠ 2,3). not: V(x²) is smooth.
from: cap:schemes.affine-schemes

### embedded-affine-schemes.tangent-cone
kind: method
statement: At a point p ∈ X(k): tangent space ker of the Jacobian at p; tangent cone Spec gr_𝔪O_{X,p}, given by initial forms; multiplicity e(O_{X,p}); Milnor and Tjurina numbers for isolated hypersurface singularities.
as-functor: Functor on pointed schemes.
why: isolated (μ, τ finite): truth, V(x²) ⊂ 𝔸² has infinite τ
origin: native
compute: Standard bases for local orders (Mora).
engines: Sage: AffinePlaneCurvePoint_field.multiplicity (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/point.html); Oscar: tangent_space (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/RationalPointsAffine.md); Singular: tangentcone, milnor (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/sing.lib); Macaulay2: tangentCone (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/TangentCone/html/index.html)
formal: mathlib IsLocalRing.CotangentSpace ; lean-categories Ideal.IAdicAssociatedGraded (⊕𝔪^n/𝔪^{n+1}) ; new for the Jacobian, the initial forms, the multiplicity and the Milnor and Tjurina numbers
needs: embedded-affine-schemes.jacobian
test: y² = x³ at 0 (char 0): cone y² = 0, multiplicity 2, μ = 2. not: tangent cone = tangent space at 0.
from: cap:schemes.affine-schemes

### embedded-affine-schemes.decomposition
kind: method
statement: Primary decomposition of I (R a field or ℤ), minimal primes, components with multiplicity O_{X,η}-length, degree, and absolute (geometric) decomposition.
as-functor: Isomorphism invariant on isolated components; embedded primary components are not unique.
why: Noetherian: truth, existence of primary decomposition
origin: native
compute: Gianni–Trager–Zacharias; factorization.
engines: Sage: AlgebraicScheme_subscheme.irreducible_components (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/algebraic_scheme.html); Macaulay2: primaryDecomposition (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/PrimaryDecomposition/html/index.html); Singular: primdecGTZ (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/primdec.lib)
formal: mathlib Submodule.isLasker, Submodule.IsMinimalPrimaryDecomposition, Ideal.minimalPrimes, AlgebraicGeometry.GeometricallyIrreducible ; new for lengths, degree and the geometric decomposition
needs: 036.components
test: (x²,xy) = (x)∩(x²,y). not: that is the only irredundant one.
from: cap:schemes.affine-schemes

### embedded-affine-schemes.projective-closure
kind: universal
statement: X̄ ⊂ ℙ^n: homogenization of I (saturated in x_0), with X = X̄∩{x_0 ≠ 0}; the points at infinity X̄∩{x_0 = 0}.
as-functor: Left adjoint of X̄ ↦ X̄∩D_+(x_0) between closed subschemes of ℙ^n and 𝔸^n (inclusion orders); not functorial for morphisms of X.
why: none
origin: native
compute: Homogenize a degree Gröbner basis.
engines: Sage: AffineCurve.projective_closure, AffineSpace_generic.projective_embedding (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html); Oscar: projective_closure (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Curves/AffinePlaneCurves.md); Macaulay2: homogenize (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib Polynomial.homogenize (one-variable model)
needs: embedded-affine-schemes.subscheme embedded-projective-schemes.subscheme
test: y = x² has closure yz = x² in ℙ². not: homogenizing given generators always gives the closure (fails for (y−x²,z−x³), the twisted cubic).
from: cap:schemes.affine-schemes
