# 036-schemes: Schemes
objects: locally ringed spaces (X,O_X) locally isomorphic to spectra of commutative rings; no base, finiteness, separatedness or equations are chosen
morphisms: morphisms of locally ringed spaces
kind: both-none
paired-with: embedded-affine-schemes and embedded-projective-schemes carry chosen equations; functors embedded-affine-schemes.forget-equations, embedded-projective-schemes.forget-equations
equality: of morphisms locally on affine opens (equality of ring maps); of closed subschemes as equality of ideal sheaves; isomorphism of schemes; equality is decidable for finitely presented affine data over a ring with Gröbner bases; no general algorithm for isomorphism is known
forgets-to: 036.underlying-space 036.global-sections 036.functor-of-points
parallel-routes: global sections of Spec against identity of rings: cell 036.spec-gamma (unit R → Γ(Spec R) invertible); underlying space of a fibre product against fibre product of spaces: two functors 036.underlying-space 036.fibre-product (the comparison is surjective, not invertible)


### 036.spec
kind: functor
statement: Spec: CommRing^op → Schemes; Spec R = prime ideals with Zariski topology and sheaf with O(D(f)) = R_f; φ: R → S gives Spec φ: Spec S → Spec R, 𝔮 ↦ φ⁻¹(𝔮). Fully faithful.
as-functor: Contravariant functor, right adjoint of Γ on Schemes^op; sends colimits of rings to limits.
why: none
origin: native
compute: Points by representatives of primes; for finitely generated algebras over fields or ℤ, ideals by Gröbner bases.
engines: Sage: Spec (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/all.html); Oscar: spec (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/AffineSchemes.md)
formal: mathlib AlgebraicGeometry.Scheme.Spec (the functor), AlgebraicGeometry.Spec.fullyFaithful
needs: 047.ideal 022.quotient
test: Spec(ℤ/6) ≅ Spec 𝔽_2 ⊔ Spec 𝔽_3. not: Spec is covariant.
from: api:036-A01 leaf:036-r01 cat:schemes:Schemes cap:schemes.generic-schemes

### 036.global-sections
kind: functor
statement: Γ: Schemes^op → CommRing, X ↦ O_X(X), f ↦ f^#.
as-functor: Functor Schemes^op → CommRing, right adjoint to Spec: CommRing → Schemes^op; equivalently Schemes → CommRing^op, left adjoint to Spec.
why: none
origin: native
compute: Affine cover: equalizer of rings of sections.
engines: none
formal: mathlib AlgebraicGeometry.Scheme.Γ
needs: 036.spec
test: Γ(ℙ¹_R) = R. not: Γ is faithful.
from: api:036-A02 leaf:036-r02

### 036.spec-gamma
kind: universal
statement: Hom_Sch(X,Spec R) ≅ Hom_Ring(R,Γ(X)), natural in X and R; the counit R → Γ(Spec R) is an isomorphism, the unit X → Spec Γ(X) is one iff X is affine.
as-functor: Adjunction; the invertible cell is id ≅ Γ∘Spec on commutative rings.
why: none
origin: native
compute: Transport of ring maps.
engines: none
formal: mathlib AlgebraicGeometry.ΓSpec.adjunction
needs: 036.spec 036.global-sections
test: Hom(X,Spec ℤ[t]) ≅ Γ(X). not: ℙ¹ → Spec Γ(ℙ¹) is an isomorphism.
from: api:036-A02 leaf:036-r02

### 036.is-affine
kind: decision
statement: X is affine iff X → Spec Γ(X) is an isomorphism; affine schemes form a full subcategory equivalent to CommRing^op. For X quasi-compact and separated: iff H^i(X,F) = 0 for all quasi-coherent F, i > 0 (Serre).
as-functor: Full subcategory closed under limits.
why: quasi-compact separated (Serre criterion): truth, an infinite disjoint union of points has vanishing cohomology and is not affine
origin: native
compute: Glued data: construct Spec Γ and compare on charts.
engines: none
formal: mathlib AlgebraicGeometry.IsAffine, AlgebraicGeometry.AffineScheme.equivCommRingCat ; new for Serre's criterion
needs: 036.spec-gamma
test: D(f) ⊂ Spec R is affine. not: 𝔸²∖{0} is affine.
from: api:036-A02 leaf:036-r02

### 036.quasi-compact
kind: decision
statement: X is quasi-compact iff it is a finite union of affine opens; quasi-separated iff the intersection of any two affine opens is quasi-compact. If X is both (qcqs) and f∈Γ(X), then Γ(X_f) = Γ(X)_f, where X_f is the open set on which f is invertible. A morphism is quasi-compact, resp. quasi-separated, iff preimages of affine opens are.
as-functor: Full subcategories of Schemes; the two classes of morphisms are stable under composition and base change.
why: both conditions for Γ(X_f) = Γ(X)_f: truth, for X = ⊔_n Spec ℤ and f = 2 the sections of X_f are ∏ℤ[1/2], and (2^{-n})_n is not in (∏ℤ)[1/2]
origin: native
compute: Quasi-compact by construction for finite covers; quasi-separated when each overlap of charts is a finite union of principal opens.
engines: none
formal: mathlib AlgebraicGeometry.QuasiCompact, AlgebraicGeometry.QuasiSeparated (morphisms), AlgebraicGeometry.quasiSeparatedSpace_iff_forall_affineOpens, AlgebraicGeometry.isLocalization_basicOpen_of_qcqs
needs: 036.is-affine 036.open-subscheme
test: 𝔸²∖{0} = D(x)∪D(y) is quasi-compact and not affine. not: two copies of Spec k[x_1,x_2,…] glued outside the origin are quasi-separated.
from: survey; Mathlib/AlgebraicGeometry/Morphisms/QuasiCompact.lean, Mathlib/AlgebraicGeometry/Morphisms/QuasiSeparated.lean

### 036.glue
kind: universal
statement: From schemes U_i, opens U_ij ⊂ U_i and isomorphisms φ_ij: U_ij → U_ji with U_ii = U_i, φ_ij(U_ij∩U_ik) = U_ji∩U_jk and φ_jk∘φ_ij = φ_ik on U_ij∩U_ik, the scheme X with open immersions U_i → X; maps X → Y are compatible families U_i → Y.
as-functor: Colimit of the diagram in Schemes, preserved by 036.underlying-space.
why: none
origin: native
compute: Finite covers with finitely presented rings; cocycle by ring equalities.
engines: Oscar: CoveredScheme (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/CoveredSchemes.md); Sage: GluedScheme (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/glue.html)
formal: mathlib AlgebraicGeometry.Scheme.GlueData
needs: 036.open-subscheme
test: Two copies of 𝔸¹ along t ↦ t⁻¹ give ℙ¹. not: every colimit of schemes along opens is separated (t ↦ t gives the doubled origin).
from: cap:schemes.generic-schemes

### 036.coproduct
kind: universal
statement: Any family of schemes (X_i)_{i∈I} has a coproduct ⊔X_i: the disjoint union of spaces with the sheaf restricting to O_{X_i} on X_i. The legs are open and closed immersions, ∅ is the empty coproduct, Γ(⊔X_i) = ∏Γ(X_i), and coproducts are disjoint and stable under base change. For finite I, ⊔Spec R_i = Spec ∏R_i.
as-functor: Left adjoint to the diagonal Schemes → Schemes^I; preserved by 036.underlying-space.
why: finite I for the last formula: truth, Spec of an infinite product of nonzero rings is quasi-compact while the infinite disjoint union of nonempty schemes is not
origin: derived 036.glue
compute: Finite I: list of charts; affine case the product ring.
engines: Oscar: disjoint_union (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/CoveredSchemes/Objects/Constructors.jl)
formal: mathlib AlgebraicGeometry.sigmaOpenCover, AlgebraicGeometry.disjoint_opensRange_sigmaι, AlgebraicGeometry.sigmaSpec, AlgebraicGeometry.instIsIsoSchemeSigmaSpecOfFinite (an isomorphism for finite I)
needs: 036.glue 036.spec
test: Spec k ⊔ Spec k = Spec(k×k). not: ⊔_{n∈ℕ} Spec k is affine.
from: survey; Mathlib/AlgebraicGeometry/Limits.lean

### 036.underlying-space
kind: functor
statement: X ↦ |X| ∈ Top, a locally spectral, sober space; f ↦ |f| continuous.
as-functor: Functor Schemes → Top (082); preserves open covers and coproducts, not products.
why: none
origin: native
compute: Constructible subsets by equations.
engines: none
formal: mathlib AlgebraicGeometry.Scheme.forgetToTop
needs: 036.spec
test: |Spec ℤ| = primes ∪ {(0)} with cofinite topology on closed points. not: |X×Y| = |X|×|Y|: Spec ℂ×_ℝ Spec ℂ has two points.
from: api:036-A02 leaf:036-r02

### 036.point
kind: method
statement: A point x ∈ |X| with local ring O_{X,x}, maximal ideal, residue field κ(x) and the canonical map Spec κ(x) → X; a K-point is a morphism Spec K → X, equivalently (x, κ(x) → K).
as-functor: Points functor X ↦ X(K); element-valued, contravariant in the test object.
why: K a field: a morphism from Spec K has one image point; for a ring R points of X(R) are families
origin: native
compute: Prime ideals; membership in opens and closed subsets by ideal membership.
engines: Sage: AffineScheme (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/spec.html); Oscar: ideal_sheaf (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/ToricIdealSheaves.md)
formal: mathlib AlgebraicGeometry.Scheme.residueField, AlgebraicGeometry.Scheme.fromSpecResidueField ; new for the description of field-valued points
needs: 036.spec
test: Spec ℤ at (5): κ = 𝔽_5. not: Spec ℤ has a point with residue field ℝ.
from: api:036-A02 leaf:036-r02 api:036-A03 leaf:036-r03

### 036.closed-points
kind: method
statement: The closed points of X; for X locally of finite type over a field or ℤ they are dense in every closed subset (Jacobson) and have finite residue extension (resp. finite residue field), and morphisms between such X preserve them.
as-functor: Functor on schemes locally of finite type over a field to sets.
why: locally of finite type: truth, for a discrete valuation ring V with fraction field K the closed point of Spec V is not dense and Spec K → Spec V sends a closed point to a nonclosed one
origin: native
compute: Maximal ideals; enumeration over finite fields by degree.
engines: none
formal: mathlib closedPoints, JacobsonSpace.closure_inter_closedPoints, AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace (density) ; new for the residue fields and the functor on closed points
needs: 036.point
test: Closed points of 𝔸¹_ℝ: ℝ ⊔ upper half plane. not: every morphism maps closed points to closed points.
from: api:036-A02 leaf:036-r02

### 036.functor-of-points
kind: functor
statement: X ↦ h_X = Hom(−,X): Schemes^op → Sets, fully faithful, already on affine test schemes; h_X is a sheaf for the Zariski (and fpqc) topology.
as-functor: Yoneda embedding Schemes → Sh(CommRing^op).
why: none
origin: native
compute: Solutions of equations in a test ring.
engines: none
formal: mathlib CategoryTheory.yoneda, CategoryTheory.Yoneda.fullyFaithful, AlgebraicGeometry.Scheme.subcanonical_zariskiTopology, AlgebraicGeometry.Scheme.instSubcanonicalFpqcTopology ; new for full faithfulness on affine test schemes
needs: 036.spec-gamma
test: h_{𝔾_m}(R) = R^×. not: every functor CommRing → Sets is some h_X (the constant functor {0,1} is no sheaf).
from: api:036-A02 leaf:036-r02

### 036.fibre-product
kind: universal
statement: X×_SY exists for all X → S ← Y; affine case Spec(A⊗_RB); projections and unique mediator. Terminal object Spec ℤ, so all finite limits exist. Compared with the derived fibre product: Tor_i^R(A,B) for i > 0.
as-functor: Limit functor; contravariant tensor pushout under Spec.
why: none for existence; finite: infinite products of nonempty non-affine schemes can fail to exist
origin: native
compute: Presentations: union of relations.
engines: Oscar: fiber_product (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/MorphismsOfAffineSchemes.md); Sage: AffineScheme.base_extend (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/scheme.html)
formal: mathlib AlgebraicGeometry.pullbackSpecIso, AlgebraicGeometry.specZIsTerminal, CategoryTheory.Limits.pullback (the general case, by the instance HasPullbacks of schemes) ; new for the comparison with the derived fibre product
needs: 036.spec 036.glue 035.pushout 022.quotient 035.free-commutative-algebra
test: {x=0}×_{𝔸²}{x²=y} = Spec k[y]/(y). not: the points of 𝔸²_k are the pairs of points of 𝔸¹_k (the generic points of curves are missing).
from: api:036-A04 leaf:036-r04

### 036.open-subscheme
kind: constructor
statement: For an open U ⊆ |X| the scheme (U,O_X|_U) with open immersion; maps T → X with image in U factor uniquely. Principal opens D(f) = Spec R_f for f ∈ R.
as-functor: Functor from opens of X to Schemes/X.
why: none
origin: native
compute: Finite union of principal opens; quasi-compact opens only.
engines: Oscar: hypersurface_complement (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/AffineSchemes.md); Sage: AlgebraicScheme_subscheme.complement (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/algebraic_scheme.html)
formal: mathlib AlgebraicGeometry.Scheme.Opens.toScheme, AlgebraicGeometry.Scheme.Opens.ι, AlgebraicGeometry.IsOpenImmersion.lift, AlgebraicGeometry.IsOpenImmersion.lift_uniq
needs: 036.spec
test: D(2) ⊂ Spec ℤ is Spec ℤ[½]. not: every open of an affine scheme is principal.
from: api:036-A03 leaf:036-r03

### 036.closed-subscheme
kind: constructor
statement: Closed subschemes Z ⊆ X ↔ quasi-coherent ideal sheaves I ⊆ O_X; on Spec R ↔ ideals I, Z = V(I) = Spec R/I. Order reversing; Z∩Z' ↔ I+I', scheme-theoretic union ↔ I∩I'; inverse image ↔ I·O_Y.
as-functor: Contravariant functor X ↦ Ideals(X) with pullback; f^{-1}(Z) = Y×_XZ.
why: none
origin: native
compute: Gröbner bases for finitely generated ideals over effective rings.
engines: Oscar: subscheme (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/AffineSchemes.md); Sage: AlgebraicScheme_subscheme (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/curve.html)
formal: mathlib AlgebraicGeometry.IsClosedImmersion.overEquivIdealSheafData, AlgebraicGeometry.Scheme.IdealSheafData, AlgebraicGeometry.Scheme.IdealSheafData.comap (inverse image)
needs: 036.spec 047.ideal
test: V(x²) ≠ V(x) in 𝔸¹. not: closed subsets of |X| correspond bijectively to closed subschemes.
from: api:036-A03 leaf:036-r03

### 036.scheme-image
kind: universal
statement: For f: Y → X the smallest closed subscheme through which f factors; for f quasi-compact its ideal is ker(O_X → f_*O_Y) and its formation is local on X; for Spec φ it is V(ker φ).
as-functor: Left adjoint to the inclusion of closed subschemes of X into Schemes/X.
why: quasi-compact (kernel formula): truth, for ⊔_n Spec k[x]/x^n → 𝔸¹ the image is 𝔸¹ but its restriction to x ≠ 0 is empty
origin: native
compute: Elimination.
engines: Macaulay2: ker (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib AlgebraicGeometry.Scheme.Hom.ker, AlgebraicGeometry.Scheme.Hom.image, AlgebraicGeometry.Scheme.Hom.imageι
needs: 036.closed-subscheme
test: Image of t ↦ (t²,t³): V(y²−x³). not: it equals the set-theoretic image for 𝔾_m → 𝔸¹.
from: api:036-A03 leaf:036-r03

### 036.reduced
kind: universal
statement: X_red → X, the closed subscheme of the nilradical, universal for maps from reduced schemes; X reduced iff all O_X(U) are. Same underlying space.
as-functor: Right adjoint of the inclusion of reduced schemes.
why: none
origin: native
compute: Radical computation over perfect or effective fields.
engines: Oscar: reduced_scheme (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Attributes.jl); Macaulay2: radical (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/MinimalPrimes/html/index.html)
formal: mathlib AlgebraicGeometry.IsReduced (the property), AlgebraicGeometry.Scheme.nilradical, AlgebraicGeometry.Scheme.IdealSheafData.subscheme ; new for the universal property of X_red
needs: 036.closed-subscheme
test: (Spec k[x]/x²)_red = Spec k. not: (X×Y)_red = X_red×Y_red over imperfect k.
from: api:036-A03 leaf:036-r03

### 036.components
kind: method
statement: Irreducible components of Spec R ↔ minimal primes; decompositions into two open closed parts ↔ idempotents of Γ(X); each irreducible closed subset has a unique generic point.
as-functor: Core(Schemes) → Sets; components of open subschemes are restrictions.
why: none
origin: native
compute: Minimal primes by Gröbner bases; connectedness by factorization of idempotents.
engines: Oscar: irreducible_components (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/AlgebraicSets/ProjectiveAlgebraicSet.md); Sage: AlgebraicScheme_subscheme.irreducible_components (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/algebraic_scheme.html); Macaulay2: decompose (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib irreducibleComponents, minimalPrimes.equivIrreducibleComponents, genericPoints.equiv, PrimeSpectrum.isIdempotentElemEquivClopens (affine case) ; new for the idempotents of Γ(X) in general
needs: 036.closed-subscheme
test: V(xy) has 2 components and is connected. not: it is irreducible.
from: api:036-A03 leaf:036-r03

### 036.dimension
kind: method
statement: dim X = supremum of lengths of chains of irreducible closed subsets, dim Spec R = Krull dim R; codim(Z,X); local dimension dim_xX = min over neighbourhoods. Values in ℕ∪{−∞,∞}.
as-functor: Function on Core(Schemes).
why: no finiteness in the definition: values may be infinite even for Noetherian R (Nagata)
origin: native
compute: Finite type over fields, ℤ: degree of Hilbert polynomials or independent sets modulo leading ideals.
engines: Oscar: dim (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/CoveredSchemes/Objects/Attributes.jl); Sage: AffineScheme.dimension (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/scheme.html); Macaulay2: dim (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib topologicalKrullDim, PrimeSpectrum.topologicalKrullDim_eq_ringKrullDim, Order.coheight ; new for codim(Z,X) and dim_xX
needs: 036.components
test: dim 𝔸^n_ℤ = n+1. not: dim(X×Y) = dim X + dim Y over Spec ℤ.
from: api:036-A04 leaf:036-r04

### 036.integral
kind: decision
statement: X integral iff nonempty, reduced and irreducible; then the generic local ring K(X) is a field, and K(X) = Frac(R) for each nonempty affine open Spec R.
as-functor: Full subcategory; K is contravariant for dominant morphisms.
why: reduced and irreducible: truth, k[ε] and k×k have no field of fractions; Spec 0 is excluded by nonempty
origin: native
compute: Primality test of the ideal.
engines: Oscar: is_integral (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Properties.jl); Macaulay2: isPrime (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib AlgebraicGeometry.IsIntegral, AlgebraicGeometry.Scheme.functionField, AlgebraicGeometry.functionField_isFractionRing_of_isAffineOpen
needs: 036.reduced 036.components 023.fraction-field
test: 𝔸^n over a domain is integral. not: products of integral k-schemes are integral: Spec ℂ×_ℝSpec ℂ.
from: api:036-A03 leaf:036-r03

### 036.noetherian
kind: decision
statement: Locally Noetherian: covered by spectra of Noetherian rings; Noetherian: also quasi-compact. Then |X| is Noetherian with finitely many components.
as-functor: Full subcategory closed under locally finite type morphisms, not under products.
why: this is the hypothesis itself: truth, needed for coherence theory; k[x_1,x_2,…] shows non-Noetherian schemes occur
origin: native
compute: Known by construction (Hilbert basis theorem).
engines: none
formal: mathlib AlgebraicGeometry.IsLocallyNoetherian, AlgebraicGeometry.IsNoetherian, AlgebraicGeometry.IsNoetherian.noetherianSpace
needs: 036.spec
test: Spec ℤ[x] is Noetherian. not: Spec(ℚ̄⊗_ℚℚ̄) is.
from: cap:schemes.generic-schemes

### 036.normal
kind: universal
statement: X normal iff all local rings are integrally closed domains; for X integral the normalization X^ν → X, universal for dominant maps from normal integral schemes, Spec of the integral closure. Finite if X is of finite type over a field or excellent.
as-functor: Right adjoint on integral schemes with dominant morphisms.
why: integral, dominant: truth, a nondominant map to the singular locus need not lift; excellent: truth, Nagata's examples of infinite normalization
origin: native
compute: Grauert–Remmert–de Jong.
engines: Oscar: normalization (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/affine_algebras.md); Macaulay2: integralClosure (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/IntegralClosure/html/index.html); Singular: normal (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/normal.lib)
formal: mathlib AlgebraicGeometry.Scheme.Hom.normalization, AlgebraicGeometry.Scheme.Hom.normalizationDesc (relative normalization of a morphism) ; new for normal schemes, X^ν from the generic point and finiteness
needs: 036.integral
test: Normalization of y² = x³ is 𝔸¹. not: normal implies regular (xy = z²).
from:  ; spec 007 varieties

### 036.regular
kind: decision
statement: x ∈ X locally Noetherian is regular iff dim_κ 𝔪/𝔪² = dim O_{X,x}; Zariski tangent space T_x = (𝔪/𝔪²)^*. Regular ⇒ normal, locally factorial.
as-functor: T_x is functorial for κ-rational points: morphisms induce linear maps after field extension.
why: locally Noetherian: truth, dimension theory (𝔪 = 𝔪² ≠ 0 occurs in non-Noetherian valuation rings)
origin: native
compute: Jacobian matrix rank over perfect fields.
engines: Oscar: singular_locus (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Attributes.jl)
formal: mathlib IsRegularLocalRing (of a local ring) ; new for schemes and the tangent space
needs: 036.dimension 036.point
test: y² = x³ is singular at 0 with dim T_0 = 2. not: regular equals smooth over imperfect fields.
from: api:036-A04 leaf:036-r04

### 036.proj
kind: constructor
statement: For an ℕ-graded ring S: Proj S = homogeneous primes not containing S_+, covered by D_+(f) = Spec (S_f)_0 for homogeneous f of positive degree, separated over Spec S_0; ℙ^n_R = Proj R[x_0..x_n].
as-functor: Contravariant only partially: φ: S → T gives a map on the open D_+(φ(S_+)); functorial for surjections.
why: none
origin: native
compute: Charts from generators of S_+.
engines: Oscar: proj (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/ProjectiveSchemes.md)
formal: mathlib AlgebraicGeometry.Proj, AlgebraicGeometry.Proj.basicOpen, AlgebraicGeometry.Proj.isSeparated, AlgebraicGeometry.Proj.map (when T_+ is contained in the ideal generated by φ(S_+))
needs: 036.glue 078.object
test: Proj k[x,y] = ℙ¹. not: Proj S ≅ Proj T implies S ≅ T (S and S^{(d)}).
from: cap:schemes.projective-schemes

### 036.blow-up
kind: universal
statement: For a closed Z = V(I) ⊂ X: Bl_ZX = Proj ⊕I^n → X, with exceptional divisor E = π⁻¹Z an effective Cartier divisor; universal: a map Y → X with inverse image of Z a Cartier divisor factors uniquely.
as-functor: Functor on pairs (X,Z) with maps for which the inverse image ideal is Z'; terminal object of the category of such Y.
why: none
origin: native
compute: Rees algebra by elimination.
engines: Oscar: blow_up (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/BlowupMorphisms.md); Macaulay2: reesAlgebra (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/ReesAlgebra/html/index.html)
formal: new (Proj of the Rees algebra: mathlib reesAlgebra, AlgebraicGeometry.Proj) ; the module LeanCategories/AlgebraicGeometry/RelativeProj/Basic of lean-categories has relative Proj, the module Schemes/PointBlowupData only bundled data at a point of a surface
needs: 036.proj 036.closed-subscheme divisors-line-bundles.cartier
test: Bl_0𝔸² has E ≅ ℙ¹, E² = −1. not: Bl_ZX → X is an isomorphism over Z when Z is not Cartier.
from:  ; spec 007 blowup universal property

### 036.etale-topology
kind: constructor
statement: Small Zariski, étale and fppf sites of X; sheaves, points, and the comparison morphisms of topoi; étale covers: jointly surjective families of étale maps.
as-functor: Pseudofunctor X ↦ Sh(X_τ) with adjoint f^* ⊣ f_*.
why: none
origin: native
compute: Finite covers by finitely presented étale algebras.
engines: none
formal: mathlib AlgebraicGeometry.Scheme.Etale, AlgebraicGeometry.Scheme.smallEtaleTopology, AlgebraicGeometry.Scheme.pointSmallEtale, AlgebraicGeometry.Scheme.zariskiTopology, AlgebraicGeometry.Scheme.fppfTopology (the last two on all schemes) ; new for the comparison morphisms of topoi
needs: 036.functor-of-points 037.etale
test: x ↦ x² on 𝔾_m over ℤ[½] is an étale cover. not: it splits Zariski-locally.
from:  ; spec 007 descent
