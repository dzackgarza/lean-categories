# 037-schemes-over-ring: Schemes over a base
objects: morphisms p: X → S with S a scheme, in particular S = Spec R
morphisms: morphisms f: X → Y with p_Y f = p_X
kind: both-none
paired-with: embedded-affine-schemes, embedded-projective-schemes (chosen closed immersion into 𝔸^n_S, ℙ^n_S)
equality: as in 036; S-isomorphism is finer than isomorphism of schemes
forgets-to: 037.forget-base
parallel-routes: base change after relative Spec against relative Spec after extension of scalars: cell 037.spec-base-change (canonical isomorphism Spec(S⊗_RA) ≅ Spec S×Spec A)


### 037.over
kind: constructor
statement: The slice category Schemes/S, with terminal object id_S and products ×_S. X(T) = Hom_S(T,X) for T → S.
as-functor: Slice functor S ↦ Schemes/S, pseudofunctorial through 037.base-change.
why: none
origin: native
compute: Structure maps as ring maps on charts.
engines: Sage: Scheme.base_scheme (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/scheme.html)
formal: mathlib CategoryTheory.Over
needs: 036.fibre-product
test: Sch/Spec ℤ = Sch. not: Hom_ℂ(X,Y) = Hom_ℤ(X,Y) for complex varieties.
from: api:037-A02 leaf:037-r02 cat:schemes:Schemes ; spec 007 FR-001 Sch/S

### 037.forget-base
kind: functor
statement: (X → S) ↦ X; left adjoint of X ↦ (X×S → S).
as-functor: Schemes/S → Schemes; preserves connected limits and colimits.
why: none
origin: native
compute: Projection.
engines: none
formal: mathlib CategoryTheory.Over.forget, CategoryTheory.Over.star, CategoryTheory.Over.forgetAdjStar
needs: 037.over
test: 𝔸¹_ℚ ↦ Spec ℚ[t]. not: it preserves products.
from: api:037-A02 leaf:037-r02

### 037.relative-spec
kind: functor
statement: For a commutative R-algebra A, Spec A → Spec R; for f: A → B, Spec B → Spec A over R. For a quasi-coherent O_S-algebra 𝒜: Spec_S 𝒜 → S.
as-functor: Contravariant fully faithful functor CommAlg_R → Schemes/Spec R.
why: none
origin: native
compute: As 036.spec.
engines: none
formal: mathlib AlgebraicGeometry.algSpec (affine base) ; lean-categories LeanCategories.AlgebraicGeometry.relativeSpec (quasi-coherent algebras), CategoryTheory.CommMon.relativeSpecToBase
needs: 036.spec 035.forget-to-commutative-rings
test: A = R[x]: 𝔸¹_R. not: defined on noncommutative algebras.
from: api:037-A02 leaf:037-r02

### 037.affine-morphism
kind: decision
statement: f: X → S is affine iff f⁻¹(U) is affine for every affine open U, equivalently for the members of one affine open cover of S; then X ≅ Spec_S f_*O_X over S. Closed immersions are the affine f with O_S → f_*O_X surjective.
as-functor: (Affine morphisms over S)^op is equivalent to quasi-coherent O_S-algebras by f ↦ f_*O_X, with inverse 037.relative-spec; the class is stable under composition and base change and local on S.
why: none
origin: native
compute: On an affine chart U: decide 036.is-affine for f⁻¹(U).
engines: none
formal: mathlib AlgebraicGeometry.IsAffineHom, AlgebraicGeometry.isAffineHom_of_forall_exists_isAffineOpen (one cover), AlgebraicGeometry.IsClosedImmersion ; lean-categories LeanCategories.AlgebraicGeometry.relativeSpecEquiv (X≅Spec_S f_*O_X)
needs: 037.relative-spec 036.is-affine
test: 𝔸¹∖0 → 𝔸¹ is affine, with algebra k[t,t⁻¹]. not: 𝔸²∖0 → 𝔸² is affine.
from: survey; Mathlib/AlgebraicGeometry/Morphisms/Affine.lean

### 037.affine-antiequivalence
kind: comparison
statement: 037.relative-spec and (X → Spec R) ↦ Γ(X) with its R-algebra structure are quasi-inverse between CommAlg_R^op and schemes affine over Spec R; unit and counit natural isomorphisms satisfy the triangle identities.
as-functor: Equivalence of categories.
why: none
origin: native
compute: Transport.
engines: none
formal: mathlib AlgebraicGeometry.algSpec.fullyFaithful, AlgebraicGeometry.essImage_algSpec (base Spec R) ; lean-categories LeanCategories.AlgebraicGeometry.relativeSpecEquiv (any base, quasi-coherent algebras)
needs: 037.relative-spec 036.spec-gamma
test: Aut_R(𝔸¹_R) = Aut_R(R[x])^op; for R a domain x ↦ ux+c. not: the same formula for R non-reduced (x ↦ x+εx²).
from: api:037-A03 leaf:037-r03

### 037.affine-space
kind: constructor
statement: 𝔸^I_R = Spec R[x_i : i ∈ I]: 𝔸^I_R(T) = Γ(T)^I for every set I; 𝔸^n is the finite case; ℙ^n_R(T) = {line bundle quotients O^{n+1} ↠ L}/≅.
as-functor: Representing objects; 𝔸 is functorial in I (contravariant) and compatible with base change.
why: no finiteness of I: 𝔸^I is a scheme for every I, of finite type iff I finite; ℙ^n: n finite as stated here
origin: native
compute: Coordinates.
engines: Oscar: affine_space, projective_space (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md); Sage: AffineSpace, ProjectiveSpace (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/all.html)
formal: mathlib AlgebraicGeometry.AffineSpace, AlgebraicGeometry.AffineSpace.homOverEquiv, AlgebraicGeometry.AffineSpace.SpecIso (any index type) ; new for the functor of points of ℙ^n
needs: 037.relative-spec 022.polynomial-ring
test: 𝔸²(𝔽_3) has 9 points; ℙ²(𝔽_2) has 7. not: ℙ^n(R) = (R^{n+1}∖0)/R^× for every ring R.
from: api:037-A01 leaf:037-r01 cap:schemes.affine-schemes

### 037.projective-space
kind: constructor
statement: For a scheme S and n≥0, ℙ^n_S=ℙ^n_ℤ×_ℤ S; for S=Spec R it is Proj R[x_0,…,x_n]. S-maps T→ℙ^n_S correspond to line bundles L on T with n+1 sections that generate L, up to isomorphism; O(1) with x_0,…,x_n is the universal pair. The n+1 open subschemes x_i≠0 are isomorphic to 𝔸^n_S and cover ℙ^n_S. ℙ^n_S→S is proper and smooth.
as-functor: compatible with base change along S'→S; for fixed S a surjection O^{n+1}→O^{m+1} gives a closed immersion ℙ^m→ℙ^n.
why: none; n+1 generating sections are the definition.
origin: derived 037.affine-space 036.proj 037.base-change
compute: T-points for T=Spec of a local ring: rows (a_0:…:a_n) with one invertible entry, up to units; products of rings componentwise
engines: Sage: ProjectiveSpace (https://github.com/sagemath/sage/blob/10.9/src/sage/schemes/projective/projective_space.py)
formal: new from AlgebraicGeometry.Proj, CategoryTheory.Limits.pullback, AlgebraicGeometry.Proj.affineOpenCoverOfIrrelevantLESpan (the charts), AlgebraicGeometry.Proj.instIsProperToSpecZeroOfFiniteTypeSubtypeMemOfNatNat (properness over the degree 0 part)
needs: 037.affine-space 036.proj 037.base-change 036.functor-of-points
test: |ℙ¹(ℤ/6)|=3·4=12. not: every R-point is given by a row (a_0,…,a_n) with (a_0,…,a_n)=R: the quotient ℤ[√−5]²→(2,1+√−5) is a point of ℙ¹ that is given by no such row.
from: ; lean-categories #262

### 037.polynomial-map
kind: map
statement: For a scheme S and n,m∈ℕ, Hom_S(𝔸^n_S,𝔸^m_S)=Γ(𝔸^n_S)^m, which is R[x_1,…,x_n]^m for S=Spec R. The map given by f=(f_1,…,f_m) sends a∈𝔸^n(T)=Γ(T)^n to (f_1(a),…,f_m(a)). Composition is substitution of polynomials.
as-functor: for S=Spec R an antiequivalence between the affine spaces 𝔸^n_R with these maps and the polynomial rings R[x_1,…,x_n] with R-algebra maps.
why: none
origin: derived 037.affine-space 037.hom-scheme 022.evaluation
compute: evaluation and substitution of polynomials
engines: Sage: AffineSpace, Hom (https://github.com/sagemath/sage/blob/10.9/src/sage/schemes/affine/affine_morphism.py)
formal: mathlib AlgebraicGeometry.AffineSpace.homOverEquiv, AlgebraicGeometry.AffineSpace.homOfVector
needs: 037.affine-space 022.evaluation 022.polynomial-ring
test: (3x²,y³−z²,x²+3y²+z²) sends (1,1,1) to (3,0,5) and (1,2,0) to (3,8,13). not: a map 𝔸¹→𝔸¹ over 𝔽_p is determined by its values on 𝔽_p (x^p and x).
from: ; lean-categories #262

### 037.base-change
kind: functor
statement: For S' → S: X ↦ X_{S'} = X×_SS', right adjoint to composition with S' → S; the cartesian square and its projections are part of the output.
as-functor: Schemes/S → Schemes/S', pseudofunctorial; preserves all limits.
why: none
origin: native
compute: Tensor of presentations.
engines: Sage: Scheme.base_extend (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/generic/scheme.html); Oscar: base_change (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/GeneralSchemes.md)
formal: mathlib CategoryTheory.Over.pullback, CategoryTheory.Over.mapPullbackAdj, CategoryTheory.Limits.pullback
needs: 037.over 036.fibre-product
test: (x²+1 = 0) over ℝ becomes two points over ℂ. not: base change preserves irreducibility.
from: api:037-A04 leaf:037-r04 ; spec 007 FR-001

### 037.spec-base-change
kind: cell
statement: For R → R' and an R-algebra A the canonical isomorphism Spec(R'⊗_RA) ≅ Spec A×_{Spec R}Spec R' over R', compatible with composites.
as-functor: Invertible natural transformation between two functors CommAlg_R^op → Schemes/Spec R'.
why: none
origin: native
compute: Identity on presentations.
engines: none
formal: mathlib AlgebraicGeometry.pullbackSpecIso
needs: 037.relative-spec 037.base-change
test: A = R[x]/(f): R'[x]/(f). not: the components are identities on arbitrary chosen pullbacks.
from: api:037-A04 leaf:037-r04

### 037.section
kind: method
statement: Sections of X → S: X(S) = Hom_S(S,X); for X = Spec A affine over R they are R-algebra maps A → R; for A = R[x]/(f_j) solutions of f_j = 0 in R.
as-functor: Functor X ↦ X(S), limit preserving; element-valued.
why: none
origin: native
compute: Solve or verify the equations.
engines: Sage: SchemeHomset_points (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/homset.html); Oscar: rational_point_coordinates (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineAlgebraicSet/Objects/Methods.jl)
formal: mathlib CategoryTheory.Over.mkIdTerminal (sections are the morphisms from the terminal object), AlgebraicGeometry.algSpec.fullyFaithful (affine case: algebra maps A→R)
needs: 037.over
test: x²−2 over ℤ[√2]: two sections. not: a section is the same as a point of |X|.
from: api:037-A05 leaf:037-r05

### 037.fibre
kind: method
statement: For s ∈ S: X_s = X×_SSpec κ(s), geometric fibre over an algebraic closure; |X_s| = p⁻¹(s). For A over R: A⊗_Rκ(𝔭).
as-functor: Functor Schemes/S → Schemes/κ(s), a case of 037.base-change.
why: none
origin: derived 037.base-change 036.point
compute: Reduce coefficients.
engines: Oscar: fiber (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Surfaces/EllipticSurface/EllipticSurface.jl)
formal: mathlib AlgebraicGeometry.Scheme.Hom.fiber, AlgebraicGeometry.Scheme.Hom.fiberHomeo ; new for the geometric fibre and the comparison with A⊗_Rκ(𝔭)
needs: 037.base-change 036.point
test: xy = t over k[t]: fibre at 0 is two crossing lines. not: all fibres of a flat family are reduced if one is.
from: api:037-A05 leaf:037-r05

### 037.finite-type
kind: decision
statement: Locally of finite type / finite presentation: locally R → A finitely generated / presented; finite type adds quasi-compact. Stable under composition and base change, local on source and target.
as-functor: Classes of morphisms; lfp iff h_X commutes with filtered colimits of rings.
why: the distinction finite type versus presentation: truth, Spec R/I with I not finitely generated is of finite type and not of finite presentation
origin: native
compute: By presentation.
engines: none
formal: mathlib AlgebraicGeometry.LocallyOfFiniteType, AlgebraicGeometry.LocallyOfFinitePresentation, AlgebraicGeometry.QuasiCompact
needs: 037.over
test: 𝔸^n_S. not: Spec ℚ → Spec ℤ is of finite type.
from:  ; spec 007 FR-001 finite presentation

### 037.separated
kind: decision
statement: X → S separated iff the diagonal Δ: X → X×_SX is a closed immersion; valuative criterion: at most one extension of Spec K → X over valuation rings (with quasi-separated).
as-functor: Class stable under composition and base change; if g∘f is separated so is f.
why: none
origin: native
compute: Closedness of the diagonal on affine charts.
engines: none
formal: mathlib AlgebraicGeometry.IsSeparated, AlgebraicGeometry.IsSeparated.eq_valuativeCriterion
needs: 036.fibre-product
test: Affine and projective morphisms are separated. not: the line with doubled origin is.
from:  ; spec 007 FR-001 separated, diagonal

### 037.proper
kind: decision
statement: Proper = separated, finite type, universally closed; valuative criterion with existence and uniqueness. Projective ⇒ proper; Chow's lemma; f_* of coherent is coherent over Noetherian S.
as-functor: Class stable under composition, base change; f: X → Y between S-schemes with X proper, Y separated is proper.
why: Noetherian (coherence): truth of the coherent formulation
origin: native
compute: Decide for toric and embedded projective schemes from the presentation.
engines: Oscar: is_proper (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/CoveredSchemes/Morphisms/MorphismFromRationalFunctions/Methods.jl)
formal: mathlib AlgebraicGeometry.IsProper, AlgebraicGeometry.IsProper.eq_valuativeCriterion ; new for projective ⇒ proper, Chow's lemma and coherence of f_*
needs: 037.separated 037.finite-type
test: ℙ^n_S → S. not: 𝔸¹_k → Spec k is proper.
from:  ; spec 007 FR-001 proper

### 037.finite
kind: decision
statement: f finite: affine, with A finite as an R-module locally; = proper and quasi-finite = proper and affine. Finite locally free of degree d when A is locally free of rank d.
as-functor: Class stable under composition, base change.
why: finiteness is the property itself: truth, integral morphisms like Spec ℤ̄ → Spec ℤ satisfy the rest
origin: native
compute: Integrality of generators.
engines: Oscar: is_finite (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyMap/AffineAlgebras.jl); Macaulay2: isModuleFinite (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/PushForward/html/index.html)
formal: mathlib AlgebraicGeometry.IsFinite
needs: 037.proper
test: Normalization of a curve. not: 𝔸¹∖0 → 𝔸¹ is finite.
from:  ; spec 007 FR-001 finite

### 037.flat
kind: decision
statement: f flat iff O_{X,x} is flat over O_{S,f(x)} for all x. For S integral Noetherian and X ⊂ ℙ^n_S: iff the Hilbert polynomial of X_s is constant. Flat and lfp ⇒ open.
as-functor: Class stable under composition, base change; flat locus open for lfp.
why: integral Noetherian S, projective X (criterion): truth, for S = Spec k[ε] every fibre has one Hilbert polynomial and Spec k → S is not flat
origin: native
compute: Tor_1 or local criterion; Gröbner bases with parameters.
engines: Oscar: is_flat (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/homological_algebra.md); Singular: flatteningStrat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib AlgebraicGeometry.Flat, AlgebraicGeometry.Flat.iff_flat_stalkMap, AlgebraicGeometry.UniversallyOpen.of_flat ; new for the criterion by Hilbert polynomials
needs: 037.over
test: xy = t over k[t] is flat. not: Bl_0𝔸² → 𝔸² is flat.
from:  ; spec 007 FR-001 flat

### 037.smooth
kind: decision
statement: f smooth of relative dimension n at x: lfp, flat and geometric fibre regular of dimension n; equivalently locally étale over 𝔸^n_S; equivalently Jacobian criterion; then Ω_{X/S} is locally free of rank n.
as-functor: Class stable under composition, base change; smooth locus open.
why: lfp: truth, formally smooth maps like k → k(t^{1/p^∞}) are excluded
origin: native
compute: Jacobian minors generate the unit ideal.
engines: Oscar: is_smooth (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/AffineSchemes/Objects/Properties.jl)
formal: mathlib AlgebraicGeometry.Smooth, AlgebraicGeometry.SmoothOfRelativeDimension, AlgebraicGeometry.Scheme.Hom.smoothLocus (defined by standard smooth algebras), AlgebraicGeometry.Smooth.of_smooth_fiberToSpecResidueField ; new for the equivalences with regular geometric fibres and étale over 𝔸^n_S
needs: 037.flat 037.finite-type quasicoherent-sheaves.differentials
test: y² = x³+x over ℤ[½]. not: Spec ℤ[i] → Spec ℤ is smooth at 2.
from:  ; spec 007 FR-001 smooth

### 037.etale
kind: decision
statement: Étale = smooth of relative dimension 0 = flat and unramified and lfp; unramified iff Ω_{X/S} = 0 (locally of finite type). Finite étale covers of connected S ↔ finite sets with continuous π_1^ét(S,s̄)-action.
as-functor: Classes stable under composition and base change; maps between étale S-schemes are étale.
why: connected S (Galois correspondence): truth, a degree is constant only there
origin: native
compute: Discriminant or Jacobian unit.
engines: none
formal: mathlib AlgebraicGeometry.Etale, AlgebraicGeometry.FormallyUnramified ; new for finite étale covers and π_1^ét, from CategoryTheory.PreGaloisCategory
needs: 037.smooth
test: Spec K_1 → Spec K for finite separable K_1/K. not: Spec 𝔽_p(t^{1/p}) → Spec 𝔽_p(t) is unramified.
from:  ; spec 007 FR-001 étale, unramified

### 037.stability
kind: theorem
statement: Each class P of 037.finite-type, 037.separated, 037.proper, 037.finite, 037.flat, 037.smooth, 037.etale, affine, closed immersion contains isomorphisms, is closed under composition and base change, and is local on the target; for fppf covers S' → S: X_{S'} ∈ P ⇒ X ∈ P.
as-functor: Each P defines a sub-pseudofunctor S ↦ P/S ⊂ Schemes/S.
why: fppf cover: truth of descent, a surjective map alone does not suffice
origin: native
compute: Nothing to compute; the item is a list of closure properties.
engines: none
formal: mathlib CategoryTheory.MorphismProperty.IsStableUnderBaseChange, CategoryTheory.MorphismProperty.IsMultiplicative, AlgebraicGeometry.IsZariskiLocalAtTarget (with one instance for each class), CategoryTheory.MorphismProperty.DescendsAlong (instances for isomorphisms, open immersions, universally closed, finite type and presentation, smooth, étale) ; new for descent of affine, finite, proper, flat and closed immersions
needs: 037.proper 037.finite 037.etale 037.base-change
test: Proper maps compose. not: projective (closed in ℙ^n_S) is fppf-local on the base.
from:  ; spec 007 FR-001 stability

### 037.cover-and-family
kind: decision
statement: Loci in Arr(Sch): Cover = {f finite and flat, locally of finite presentation}: f_*𝒪_X locally free, degree b ↦ rk (f_*𝒪_X)_b locally constant; Family = {f flat, proper, locally of finite presentation}: b ↦ χ(X_b,F_b) locally constant for F quasi-coherent, finitely presented and flat over the base.
as-functor: Full subcategories of Arr(Sch) closed under composition, base change and finite products; Cover = Family ∩ {finite fibres}.
why: proper: truth, 𝔸¹∖0 → 𝔸¹ is flat with χ(𝒪) of the fibres jumping from 1 to 0; flat: truth, the normalization of a node is finite with fibre degrees 1 and 2
origin: native
compute: Flatness by local criterion or Gröbner bases with constant Hilbert polynomial for projective f over an integral base.
engines: Oscar: is_flat (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/homological_algebra.md)
formal: mathlib AlgebraicGeometry.IsFinite, AlgebraicGeometry.Flat, AlgebraicGeometry.IsProper, AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank (the degree of a cover) ; new for the Euler characteristic of a family
needs: 037.finite 037.flat 037.proper 037.stability
test: Spec ℤ[i] → Spec ℤ: degree 2, ramified at 2. not: the normalization of a node is in Cover.
from:  ; spec 007 FR-004 covers and families as arrow loci

### 037.hom-scheme
kind: constructor
statement: Functors T ↦ Hom_T(X_T,Y_T), Isom, Aut and Weil restriction Res_{S'/S}(X')(T) = X'(T×_SS'). Weil restriction along finite locally free S' → S of a quasi-projective X' is representable; Res is right adjoint of base change.
as-functor: Right adjoints on functor categories; representability under hypotheses.
why: finite locally free: truth, Res along 𝔸¹ → pt of 𝔸¹ is infinite-dimensional
origin: native
compute: Expand coordinates in a basis of S'/S.
engines: Sage: AffineSpace_field.weil_restriction (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/affine_space.html)
formal: new (adjunction on presheaves)
needs: 037.base-change 037.affine-space
test: Res_{ℂ/ℝ}𝔾_m = {(x,y): x²+y² ≠ 0}. not: Res_{ℂ/ℝ}(X_ℂ) ≅ X.
from: cap:schemes.affine-schemes

### 037.group-scheme
kind: constructor
statement: Group objects G/S: multiplication, unit, inverse satisfying the axioms, equivalently a lift of h_G to groups; for S = Spec R affine, group schemes affine over S are anti-equivalent to commutative Hopf R-algebras. Actions G×X → X, equivariant maps, subgroup schemes, kernels.
as-functor: Category Grp(Schemes/S), base change compatible.
why: none
origin: native
compute: Hopf algebra identities.
engines: none
formal: mathlib CategoryTheory.Grp, CategoryTheory.GrpObj, AlgebraicGeometry.hopfSpec.fullyFaithful, AlgebraicGeometry.essImage_hopfSpec (commutative Hopf R-algebras and affine group schemes), CategoryTheory.Mod ; new for subgroup schemes and kernels
needs: 037.over 076.is-hopf
test: 𝔾_a, 𝔾_m, GL_n, μ_n; in characteristic p μ_p is nonreduced. not: a group structure on |G| suffices.
from:  ; spec 007 FR-007 group objects and actions

### 037.finite-quotient
kind: universal
statement: For a finite group G acting on X with every orbit in an affine open: X/G, locally Spec A^G, categorical and geometric quotient, X → X/G integral, finite for X of finite type over Noetherian S.
as-functor: Left adjoint of the trivial action functor on such X; commutes with flat base change.
why: orbits in affine opens: truth, Hironaka's threefold with an involution has no scheme quotient; flat: truth, invariants do not commute with reduction mod p | |G|
origin: native
compute: Invariant rings.
engines: Macaulay2: invariantRing (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/InvariantRing/html/index.html); Singular: invariant_ring (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/finvar.lib)
formal: new (gluing) ; mathlib Algebra.IsInvariant, Algebra.IsInvariant.isIntegral (A is integral over A^G)
needs: 037.group-scheme 036.glue
test: 𝔸²/±1 = V(xz−y²) over a field of characteristic ≠ 2. not: X → X/G is always étale.
from:  ; spec 007 finite quotients

### 037.frobenius
kind: map
statement: For S over 𝔽_p: absolute F_S, relative F_{X/S}: X → X^{(p)} = X×_{S,F}S; natural in X; for S = Spec 𝔽_q the q-Frobenius with X(𝔽_{q^r}) = fixed points of F^r on X(𝔽̄_q).
as-functor: Natural transformation from id to the twist functor on Schemes/S.
why: characteristic p: truth, x ↦ x^p is not additive otherwise
origin: native
compute: Raise coordinates to p-th powers.
engines: Sage: EllipticCurve_finite_field.frobenius_endomorphism (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_finite_field.html)
formal: mathlib frobenius (of a ring) ; new for schemes, the relative Frobenius and its fixed points
needs: 037.base-change
test: On 𝔸¹: x ↦ x^p. not: F_{X/S} is an isomorphism for X smooth of positive dimension.
from:  ; schemes over finite fields
