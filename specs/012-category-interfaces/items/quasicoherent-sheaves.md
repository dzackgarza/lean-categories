# quasicoherent-sheaves: Sheaves of modules on schemes
objects: pairs (X,F) with X a scheme and F a sheaf of O_X-modules; for fixed X the abelian category Mod(O_X) with full subcategories QCoh(X), Coh(X) (X locally Noetherian), Refl(X), Vect(X)
morphisms: O_X-linear maps over fixed X; over f: X → Y, maps G → f_*F
kind: existence
paired-with: presentations-r on affine X (presentation matrices), 078-graded-modules on Proj
equality: of sections, of morphisms, of subsheaves; isomorphism of sheaves is a separate relation
forgets-to: quasicoherent-sheaves.base-scheme quasicoherent-sheaves.to-abelian-sheaves
parallel-routes: pullback along f of an associated sheaf against extension of scalars: cell quasicoherent-sheaves.pullback-tilde


### quasicoherent-sheaves.module
kind: constructor
statement: A sheaf F with O_X(U)-module structures compatible with restriction; kernels, cokernels, sums, tensor F⊗G, internal Hom, all limits and colimits; stalks F_x.
as-functor: Abelian, closed symmetric monoidal category; X ↦ Mod(O_X) is a pseudofunctor for f^*.
why: none
origin: native
compute: Finitely presented case on affine charts by matrices.
engines: Macaulay2: sheaf (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html)
formal: mathlib AlgebraicGeometry.Scheme.Modules
needs: 036.open-subscheme
test: Hom(O_X,F) ≅ F. not: F ↦ F_x is faithful for a single point x.
from:  ; spec 007 coherent sheaves

### quasicoherent-sheaves.base-scheme
kind: functor
statement: (X,F) ↦ X, (f, G → f_*F) ↦ f; the fibre over X is Mod(O_X)^op when a morphism (X,F) → (Y,G) is a pair f: X → Y, G → f_*F.
as-functor: Fibration over Schemes with f^* as cartesian lifts.
why: none
origin: native
compute: Projection.
engines: none
formal: mathlib AlgebraicGeometry.Scheme.Modules.pseudofunctor (X ↦ Mod(O_X) with f^* ⊣ f_*, the data of the bifibration) ; new for the total category and its projection
needs: quasicoherent-sheaves.module
test: (ℙ¹,O(1)) ↦ ℙ¹. not: it is faithful.
from:  ; category structure

### quasicoherent-sheaves.to-abelian-sheaves
kind: functor
statement: (X,F) ↦ (|X|, F as a sheaf of abelian groups); exact, faithful.
as-functor: Functor preserving limits and colimits for fixed X.
why: none
origin: native
compute: Identity on sections.
engines: none
formal: mathlib SheafOfModules.toSheaf, AlgebraicGeometry.Scheme.Modules.toPresheaf (faithful, preserves limits) ; lean-categories LeanCategories/Algebra/Category/ModuleCat/Sheaf/Exactness.lean:115 (finite colimits)
needs: quasicoherent-sheaves.module
test: O_X ↦ O_X. not: it is full.
from:  ; category structure

### quasicoherent-sheaves.tilde
kind: functor
statement: For an R-module M: M̃ on Spec R, M̃(D(f)) = M_f; Γ(M̃) = M. M ↦ M̃ is exact, fully faithful, left adjoint to Γ, with essential image QCoh(Spec R).
as-functor: Equivalence Mod(R) ≅ QCoh(Spec R).
why: none
origin: native
compute: Identity on presentations.
engines: none
formal: mathlib AlgebraicGeometry.tilde, AlgebraicGeometry.tilde.adjunction, AlgebraicGeometry.tilde.fullyFaithfulFunctor, AlgebraicGeometry.essImage_tilde, AlgebraicGeometry.tildeEquiv
needs: quasicoherent-sheaves.module 025.forget-to-sets
test: (ℤ/2)~ is supported at (2). not: M ↦ M̃ into Mod(O_X) preserves infinite products.
from: api:036-A02 leaf:036-r02 ; spec 007

### quasicoherent-sheaves.quasi-coherent
kind: decision
statement: F is quasi-coherent iff locally M̃; QCoh(X) ⊂ Mod(O_X) is closed under kernels, cokernels, extensions, colimits, tensor. Coherent on locally Noetherian X: locally M̃ with M finitely generated.
as-functor: Full abelian subcategories; Grothendieck category.
why: locally Noetherian (coherent = finite type): truth, over k[x_1,x_2,…]-type rings kernels of maps between finitely generated modules need not be finitely generated
origin: native
compute: By construction.
engines: none
formal: mathlib SheafOfModules.IsQuasicoherent, AlgebraicGeometry.isQuasicoherent_iff_isIso_fromTildeΓ (affine X) ; lean-categories LeanCategories/AlgebraicGeometry/Modules/Localization.lean:297 (criterion on affine opens), LeanCategories/AlgebraicGeometry/Modules/Quasicoherent/Colimits.lean:109 (colimits), LeanCategories/AlgebraicGeometry/Modules/Tensor/Product.lean:87 (tensor), LeanCategories/Schemes/Coherent.lean:29 (CoherentModuleCat) ; new for kernels, extensions and the Grothendieck property
needs: quasicoherent-sheaves.tilde 036.noetherian
test: Ideal sheaves of closed subschemes are quasi-coherent. not: the extension by zero j_!O_U for U = D(x) ⊂ 𝔸¹ is quasi-coherent.
from:  ; spec 007 coherent

### quasicoherent-sheaves.pullback
kind: functor
statement: f^* ⊣ f_*: f^*G = O_X⊗f⁻¹G; f^* preserves QCoh, colimits, tensor; f_* preserves QCoh for f quasi-compact quasi-separated; projection formula f_*(F⊗f^*E) ≅ f_*F⊗E for E locally free of finite rank.
as-functor: Adjoint functors, pseudofunctorial.
why: quasi-compact quasi-separated: truth, an infinite disjoint union pushes O to a product, which does not commute with localization; finite rank: truth, infinite products
origin: native
compute: Substitution; restriction of scalars.
engines: Oscar: pushforward, pullback (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/IntersectionTheory/docs/src/AbstractVarietyMaps.md)
formal: mathlib AlgebraicGeometry.Scheme.Modules.pullback, AlgebraicGeometry.Scheme.Modules.pushforward, AlgebraicGeometry.Scheme.Modules.pullbackPushforwardAdjunction ; lean-categories LeanCategories/AlgebraicGeometry/Modules/Pullback/Basic.lean:682 (f^* preserves QCoh), LeanCategories/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/QuasiSeparated.lean:115 (f_* for qcqs f) ; new for the projection formula
needs: quasicoherent-sheaves.quasi-coherent
test: f^*O_Y = O_X. not: f^* is left exact for every f.
from:  ; spec 007

### quasicoherent-sheaves.pullback-tilde
kind: cell
statement: For φ: R → S: (Spec φ)^*M̃ ≅ (S⊗_RM)~ and (Spec φ)_*Ñ ≅ (N restricted to R)~, natural in M, N and compatible with composition.
as-functor: Invertible cells comparing 025.extension-of-scalars and quasicoherent-sheaves.pullback through quasicoherent-sheaves.tilde.
why: none
origin: native
compute: Identity on generators.
engines: none
formal: mathlib AlgebraicGeometry.tilde.adjunction ; new for the two cells (uniqueness of adjoints)
needs: quasicoherent-sheaves.pullback quasicoherent-sheaves.tilde 025.extension-of-scalars 025.restriction-of-scalars
test: Fibre at 𝔭: M⊗κ(𝔭). not: f^* = f⁻¹.
from: api:036-A04 leaf:036-r04

### quasicoherent-sheaves.cohomology
kind: functor
statement: H^i(X,F) right derived functors of Γ; long exact sequences; Čech cohomology of an affine cover for X separated, F quasi-coherent; H^i = 0 for i > dim (Noetherian); finite-dimensional for X proper over k, F coherent; χ(F) = Σ(−1)^ih^i.
as-functor: δ-functor Mod(O_X) → Mod(Γ(O_X)).
why: separated: truth, affine intersections; proper, coherent: truth, H⁰(𝔸¹,O) = k[x]; Noetherian: truth of Grothendieck's bound
origin: native
compute: Čech, or graded Ext/BGG on ℙ^n.
engines: Oscar: sheaf_cohomology (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/cohomCalg.md); Macaulay2: HH (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib CategoryTheory.Sheaf.H (abelian sheaves on any site), CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact ; lean-categories LeanCategories/AlgebraicGeometry/Modules/AffineGlobalSections.lean:89 (Γ exact on quasi-coherent sheaves over Spec R) ; new for Γ(O_X)-modules, Čech comparison, vanishing, finiteness and χ
needs: quasicoherent-sheaves.quasi-coherent
test: h¹(ℙ¹,O(−2)) = 1. not: H^i(X,F) = 0 for X affine, F arbitrary abelian sheaf.
from:  ; spec 007

### quasicoherent-sheaves.higher-direct-image
kind: functor
statement: R^if_*F, the sheafification of V ↦ H^i(f⁻¹V,F); coherent for f proper, F coherent, Y locally Noetherian; base change map g^*R^if_*F → R^if'_*g'^*F, isomorphism for g flat, f quasi-compact quasi-separated, F quasi-coherent; semicontinuity of h^i(X_y,F_y) for f proper, F coherent and flat over Y, Y locally Noetherian; Leray spectral sequence.
as-functor: Derived functors of f_*.
why: flat: truth, the nodal degeneration of h⁰; proper: truth, 𝔸¹ → Spec k; quasi-compact: truth, an infinite disjoint union has f_*O a product, which does not commute with flat base change
origin: native
compute: Relative Čech or BGG complexes.
engines: none
formal: new (sheafified cohomology; Mathlib derived functors)
needs: quasicoherent-sheaves.cohomology 037.proper 037.flat
test: Bl_0𝔸²: R¹f_*O = 0. not: h^i(X_y,F_y) is constant on Y.
from:  ; spec 007

### quasicoherent-sheaves.differentials
kind: functor
statement: Ω_{X/S} = Δ^*(I/I²), Hom(Ω_{X/S},F) = Der_S(O_X,F); exact sequences f^*Ω_{Y/S} → Ω_{X/S} → Ω_{X/Y} → 0 and I/I² → i^*Ω_X → Ω_Z → 0; Ω^p = Λ^p; tangent sheaf T = Hom(Ω,O).
as-functor: Functor on arrows X → S with values in sheaves; represents derivations.
why: none
origin: native
compute: Cokernel of the Jacobian matrix.
engines: Oscar: cotangent_sheaf, tangent_sheaf (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/Sheaves.md); Macaulay2: cotangentSheaf (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html)
formal: mathlib KaehlerDifferential, KaehlerDifferential.linearMapEquivDerivation, KaehlerDifferential.exact_mapBaseChange_map, KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange (rings) ; lean-categories LeanCategories/Schemes/RelativeDifferentialsData.lean:110 (Δ^*(I/I²) from given conormal data) ; new for the sheaf on schemes and T
needs: quasicoherent-sheaves.quasi-coherent
test: Ω_{ℙ¹} = O(−2). not: I/I² → i^*Ω_X is injective for every Z (Z = Spec k[x]/x² ⊂ 𝔸¹, char 2).
from:  ; spec 007

### quasicoherent-sheaves.locally-free
kind: decision
statement: F is locally free of rank n iff locally ≅ O^n; F is locally free of finite (locally constant) rank iff F is of finite presentation and flat; vector bundle V(F) = Spec Sym F^∨; det F = Λ^nF; extension, Schur functors; for F quasi-coherent of finite type the function x ↦ dim F⊗κ(x) is upper semicontinuous.
as-functor: Rigid symmetric monoidal subcategory; duals commute with pullback.
why: finitely presented: truth, over ∏𝔽_2 the module of a nonopen point is flat, finitely generated and not locally free
origin: native
compute: Fitting ideals.
engines: none
formal: mathlib SheafOfModules.IsLocallyFree, SheafOfModules.IsFinitePresentation, Module.Flat.projective_of_finitePresentation (rings) ; lean-categories LeanCategories/Algebra/Category/ModuleCat/Sheaf/LocallyFree.lean:297 (tensor), LeanCategories/Algebra/Category/ModuleCat/Sheaf/Dualizable.lean:104 (dual), LeanCategories/AlgebraicGeometry/Modules/Pullback/Basic.lean:701 (pullback) ; new for V(F), det, Schur functors and semicontinuity
needs: quasicoherent-sheaves.quasi-coherent 025.dual
test: T_{ℙ²} is locally free of rank 2. not: the ideal sheaf I_p of a point p on a regular surface is locally free.
from:  ; spec 007

### quasicoherent-sheaves.sheaf-hom-and-ext
kind: functor
statement: ℋom(F,G)(U) = Hom_{O_U}(F|_U,G|_U), right adjoint to −⊗F; ℰxt^i(F,−) its right derived functors; local-to-global spectral sequence H^p(X,ℰxt^q(F,G)) ⇒ Ext^{p+q}(F,G). F of finite presentation, G quasi-coherent: ℋom(F,G) quasi-coherent, on Spec R the sheaf Hom_R(M,N)~; X locally Noetherian, F coherent, G quasi-coherent: ℰxt^i(M̃,Ñ) = Ext^i_R(M,N)~.
as-functor: Mod(O_X)^op × Mod(O_X) → Mod(O_X), internal Hom of the closed monoidal category; E^∨⊗G ≅ ℋom(E,G) natural for E locally free of finite rank.
why: finite presentation: truth, ℋom(⊕_ℕ O,O) = ∏_ℕ O on Spec ℤ is not quasi-coherent
origin: native
compute: Hom and Ext of finitely presented modules on affine charts; truncated graded Ext on ℙ^n.
engines: Macaulay2: sheafHom, sheafExt (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html)
formal: lean-categories LeanCategories/AlgebraicGeometry/Modules/Tensor/Product.lean:82 (closed monoidal), LeanCategories/Algebra/Category/ModuleCat/Sheaf/InternalHom/Basic.lean:265 (sections over U), LeanCategories/AlgebraicGeometry/Modules/Dual.lean:73 (E^∨⊗G ≅ ℋom(E,G)) ; new for ℰxt, the spectral sequence and quasi-coherence of ℋom
needs: quasicoherent-sheaves.quasi-coherent quasicoherent-sheaves.cohomology 025.dual
test: ℰxt¹(O_p,O) ≅ O_p for a closed point p of a regular curve. not: Γ(X,ℰxt^i(F,G)) = Ext^i(F,G) for all X, F, G.
from:  ; Hartshorne III.6 ; Macaulay2 Varieties sheafHom, sheafExt

### quasicoherent-sheaves.support-and-annihilator
kind: constructor
statement: Supp F = {x: F_x ≠ 0}; for F quasi-coherent of finite type it is closed, the annihilator Ann F = ker(O_X → ℋom(F,F)) has V(Ann F) = Supp F as a set, and Supp f^*F = f^{−1}(Supp F). Ann F is quasi-coherent for such F and defines the scheme-theoretic support; F is the pushforward of a sheaf on it. X locally Noetherian, F coherent: associated points, finitely many on each quasi-compact open set.
as-functor: Supp turns extensions into unions; Ann F ⊆ Ann F'' for quotients F → F''.
why: finite type: truth, ⊕_p ℤ/p on Spec ℤ has as support the set of all closed points, which is not closed
origin: native
compute: Annihilator and Fitting ideals of a presentation on affine charts.
engines: Macaulay2: annihilator (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: mathlib Module.support, Module.support_eq_zeroLocus, Module.annihilator (modules over a ring) ; new for sheaves
needs: quasicoherent-sheaves.quasi-coherent 025.annihilator 025.support
test: Supp (R/I)~ = V(I). not: Supp F determines the scheme-theoretic support (O/𝔪 and O/𝔪²).
from:  ; Stacks 01B4, 056J ; Mathlib RingTheory/Support

### quasicoherent-sheaves.reflexive
kind: decision
statement: F coherent is reflexive iff F → F^∨∨ is an isomorphism. On a normal integral Noetherian X: iff torsion-free and S₂, iff torsion-free with F = j_*(F|_U) for every open U with codim(X∖U) ≥ 2; F^{[m]} = (F^{⊗m})^∨∨; rank one ones form a group under (F⊗G)^∨∨.
as-functor: On X integral and normal: reflexive hull F ↦ F^∨∨ is left adjoint to Refl ⊂ torsion-free coherent sheaves.
why: normal: truth, on the curve with local ring k[[t³,t⁴,t⁵]] the canonical module is torsion-free and S₂ but not reflexive; coherent: double dual of finitely generated modules; torsion-free in the j_* criterion: truth, on a normal curve U = X is the only such open set
origin: native
compute: Double dual by Ext.
engines: Macaulay2: reflexify (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/WeilDivisors/html/index.html)
formal: mathlib Module.Dual.eval, Module.IsReflexive (modules over a ring) ; new for sheaves and for S₂
needs: quasicoherent-sheaves.locally-free 036.normal
test: On xy = z²: (x,z) is reflexive, not invertible, with (x,z)^{[2]} ≅ O. not: F^{⊗m} is reflexive if F is.
from:  ; spec 007 reflexive sheaves, reflexive powers

### quasicoherent-sheaves.dualizing
kind: functor
statement: Normalized dualizing complex ω_X^• = f^!O for X → Spec k separated of finite type; ω_X = H^{−dim}(ω_X^•); RHom(Rf_*F,ω_Y^•) ≅ Rf_*RHom(F,ω_X^•) for f proper. For X equidimensional: Cohen–Macaulay iff ω^• is concentrated in one degree (−dim X); Gorenstein iff also ω invertible; X smooth of dimension n: ω = Ω^n; adjunction ω_D = ω_X(D)|_D for an effective Cartier D on Gorenstein X.
as-functor: Contravariant duality on D^b_coh.
why: proper: truth, H⁰(𝔸¹,O) is infinite-dimensional; separated of finite type: equidimensional: truth, a point disjoint from a line is Cohen–Macaulay with ω^• in two degrees; f^! is defined through a compactification
origin: native
compute: Ext over the ambient space: ω_X = Ext^c(O_X,ω_{ℙ^n}).
engines: Oscar: canonical_bundle (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/ToricLineBundles.md); Macaulay2: canonicalDivisor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/WeilDivisors/html/index.html)
formal: new (derived category in Mathlib, f^! not)
needs: quasicoherent-sheaves.cohomology quasicoherent-sheaves.differentials
test: ω_{ℙ^n} = O(−n−1); quartic surface ω = O. not: ω_X is invertible for every normal X.
from:  ; spec 007 dualizing sheaf, canonical sheaf

### quasicoherent-sheaves.serre-duality
kind: theorem
statement: X proper of pure dimension n over a field, Cohen–Macaulay, F locally free of finite rank: H^i(X,F) × H^{n−i}(X,F^∨⊗ω_X) → H^n(X,ω_X) → k is perfect.
as-functor: Natural isomorphism of δ-functors.
why: Cohen–Macaulay: truth, fails for two planes in ℙ⁴ meeting in one point; proper: truth, 𝔸¹
origin: derived quasicoherent-sheaves.dualizing quasicoherent-sheaves.cohomology
compute: Trace map by residues.
engines: none
formal: new (statement and proof through .dualizing)
needs: quasicoherent-sheaves.dualizing
test: h¹(C,O) = h⁰(C,ω). not: h^i(F) = h^{n−i}(F^∨).
from:  ; spec 007

### quasicoherent-sheaves.twist
kind: method
statement: On X = Proj S, S generated in degree 1: O(m) = S(m)~, F(m) = F⊗O(m), Γ_*(F) = ⊕H⁰(F(m)); M ↦ M̃ from graded modules, with M̃ = 0 iff M is torsion (S Noetherian, M finitely generated); equivalence of Coh(X) with finitely generated graded modules modulo torsion ones (S Noetherian).
as-functor: Exact functor with right adjoint Γ_*.
why: generated in degree 1: truth, O(1) is not invertible on ℙ(1,1,2); Noetherian: finite generation
origin: native
compute: Truncations and saturation.
engines: Macaulay2: sheaf (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html); Oscar: twist (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/ModulesOverMultivariateRings/module_operations.md)
formal: lean-categories LeanCategories/Schemes/ProjGradedModuleData.lean:111 (sections of M~ on Proj S as families of fractions) ; new for the sheaf, O(m), Γ_* and the equivalence
needs: quasicoherent-sheaves.quasi-coherent 036.proj 078.object
test: h⁰(ℙ^n,O(m)) = C(n+m,n) for m ≥ 0. not: M̃ ≅ Ñ implies M ≅ N.
from: cap:schemes.projective-schemes

### quasicoherent-sheaves.regularity
kind: method
statement: F coherent on ℙ^n_k: reg(F) = min m with H^i(F(m−i)) = 0 for i > 0; then F(m') is globally generated and has no higher cohomology for m' ≥ reg F; Serre vanishing.
as-functor: Invariant of (F,O(1)).
why: coherent on ℙ^n_k: truth; a sheaf with zero-dimensional support has regularity −∞
origin: native
compute: Free resolution of a truncated Γ_* or Tate resolution.
engines: Macaulay2: regularity (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: new (statement)
needs: quasicoherent-sheaves.twist quasicoherent-sheaves.cohomology
test: reg I_{twisted cubic} = 2. not: reg depends only on the Hilbert polynomial.
from:  ; Macaulay2 regularity

### quasicoherent-sheaves.quot-and-hilbert
kind: universal
statement: Quot and Hilbert functors: Quot_{F/X/S}^P(T) = T-flat quotients of F_T with Hilbert polynomial P, representable by a projective S-scheme for X projective over Noetherian S, F coherent; Hilb = Quot of O; flattening stratification of a coherent sheaf by locally closed subschemes.
as-functor: Representable functors compatible with base change.
why: projective, Noetherian, fixed P: truth of projectivity; Hironaka-type proper X give only algebraic spaces
origin: native
compute: Tangent space Hom(I/I²,O_Z); explicit equations in Grassmannians by Gotzmann number.
engines: Singular: flatteningStrat (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: new (representability is a theorem input)
needs: quasicoherent-sheaves.twist embedded-projective-schemes.hilbert-polynomial embedded-projective-schemes.grassmannian
test: Hilb^2(ℙ²) is smooth of dimension 4. not: Hilb^P(ℙ³) is always irreducible.
from:  ; spec 007 moduli
