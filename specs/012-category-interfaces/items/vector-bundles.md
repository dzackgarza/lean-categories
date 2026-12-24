# vector-bundles: Vector bundles over spaces
objects: p: E → B continuous, B a space, each fibre E_b a finite-dimensional vector space over a topological field k ∈ {ℝ,ℂ} or a complete valued field, with an open cover U_i of B and fibrewise linear homeomorphisms E|_{U_i} ≅ U_i×k^{r_i}
morphisms: pairs (F: E → E', f: B → B') with p'F = fp and F linear on fibres
kind: existence
paired-with: bundles with chosen trivializing cocycle, vector-bundles.cocycle
equality: of subsets or cocycles; isomorphism over id_B; stable isomorphism is a third relation, vector-bundles.k-theory
forgets-to: vector-bundles.to-base
parallel-routes: C^r bundle to topological bundle and to its base: vector-bundles.regularity


### vector-bundles.bundle
kind: constructor
statement: Total space E with addition E×_BE → E, scaling k×E → E and local trivializations. Rank b ↦ dim E_b is locally constant. For a morphism over B the fibrewise kernel and image are subbundles, and the fibrewise cokernel a quotient bundle, iff its rank is locally constant.
as-functor: Over fixed B: additive monoidal category VB(B), not abelian.
why: constant rank: truth, for multiplication by t on the line bundle ℝ×ℝ → ℝ the fibrewise kernel jumps at 0 (the categorical kernel in VB(ℝ) is 0)
origin: native
compute: Cocycles over a finite cover.
engines: Sage: TopologicalVectorBundle, TopologicalVectorBundle.trivialization, TopologicalVectorBundle.fiber (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/vector_bundle.html); Sage: TopologicalManifold.vector_bundle (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html)
formal: mathlib VectorBundle ; new for kernels, images and cokernels of constant rank
needs: 082.topological-space 025.product
test: Möbius bundle on S¹: rank 1, nontrivial. not: every surjection with vector space fibres is locally trivial.
from: cat:vector_bundles:VectorBundles cap:manifolds.topological-manifolds

### vector-bundles.cocycle
kind: cell
statement: (U_i), g_{ij}: U_i∩U_j → GL_r(k) continuous, g_{ij}g_{jk} = g_{ik}, with e_j-coordinates v_i = g_{ij}v_j; bundle = ⊔U_i×k^r/~. Isomorphic over B on the same cover iff g'_{ij} = h_ig_{ij}h_j^{−1}. Classes: H¹(B,GL_r(𝒞)).
as-functor: Equivalence of rank r bundles trivialized on (U_i) with cocycles and coboundary morphisms.
why: none
origin: native
compute: Matrix products on overlaps.
engines: Sage: TransitionMap (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/trivialization.html); Sage: TopologicalVectorBundle.transition, TopologicalVectorBundle.transitions (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/vector_bundle.html)
formal: mathlib VectorBundleCore (bundle from a cocycle) ; new for the isomorphism criterion and H¹(B,GL_r)
needs: vector-bundles.bundle matrices-r.matrix
test: S¹ with two arcs, g = 1 and −1: Möbius. not: every family (g_{ij}) is a cocycle.
from: cap:manifolds.topological-manifolds

### vector-bundles.to-base
kind: functor
statement: (E → B) ↦ B.
as-functor: Grothendieck fibration, cartesian arrows = pullbacks f^*E = B'×_BE with fibre E_{f(b')}; f_0 ≃ f_1, B' paracompact ⇒ f_0^*E ≅ f_1^*E. Right adjoint and left adjoint: zero bundle.
why: paracompact: truth of homotopy invariance
origin: native
compute: Pull back the cocycle.
engines: Sage: TopologicalVectorBundle.base_space (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/vector_bundle.html)
formal: mathlib Bundle.Pullback, VectorBundle.pullback (cartesian lifts) ; new for the category of bundles and the functor
needs: vector-bundles.bundle 082.limit
test: Pullback of the Möbius bundle under z ↦ z² is trivial. not: f^* depends on f only through its image.
from:  ; category structure

### vector-bundles.regularity
kind: functor
statement: C^r bundles (r ∈ {1,…,∞,ω}, B a C^r manifold, g_{ij} of class C^r) ↦ topological bundles; holomorphic bundles over complex B ↦ smooth complex bundles.
as-functor: Faithful. Over ℝ or ℂ coefficients on a smooth manifold: essentially surjective and injective on isomorphism classes. From holomorphic: neither.
why: B paracompact manifold: truth
origin: native
compute: Forget differentiability of g_{ij}.
engines: Sage: DifferentiableVectorBundle (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vector_bundle.html); Sage: DifferentiableManifold.diff_degree (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: mathlib ContMDiffVectorBundle, VectorBundleCore.IsContMDiff
needs: vector-bundles.cocycle smooth-manifolds.atlas
test: Tangent bundle of a smooth manifold. not: degree 0 holomorphic line bundles on an elliptic curve are isomorphic because they are so topologically.
from: cat:vector_bundles:VectorBundles.Differentiable cat:vector_bundles:VectorBundles.Smooth op:vector_bundles:VectorBundles.SubcategoryMethods.Differentiable op:vector_bundles:VectorBundles.SubcategoryMethods.Smooth

### vector-bundles.sections
kind: functor
statement: Γ(B,E) = {s: ps = id_B}, a C(B)-module; local frames = bases of Γ(U,E); a section is components in frames with change by g_{ij}.
as-functor: Functor VB(B) → C(B)-modules, compatible with ⊕, ⊗, Hom. B compact Hausdorff: equivalence with finitely generated projective C(B)-modules (Swan); also for connected smooth manifolds with C^∞(B).
why: compact Hausdorff: truth for C(B); bounded number of trivializing opens suffices
origin: native
compute: Frames and component arrays.
engines: Sage: Section, TrivialSection (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/section.html); Sage: SectionModule, SectionFreeModule (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/section_module.html); Sage: LocalFrame (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/local_frame.html)
formal: mathlib ContMDiffSection, IsLocalFrameOn, contMDiffOn_baseSet_iff_localFrameCoeff (C^n sections, local frames and components)
needs: vector-bundles.bundle projective-modules-r.projective-module
test: Möbius: projective nonfree module over C(S¹). not: TS² has a nowhere zero section.
from: cap:manifolds.topological-manifolds

### vector-bundles.operations
kind: functor
statement: E⊕E', E⊗E', E^*, Hom(E,E'), Λ^pE, S^pE, det E = Λ^rE, E⊗_ℝℂ, realification, Ē; exact sequences split over paracompact B.
as-functor: Fibrewise extension of continuous functors of vector spaces; VB(B) is a rigid symmetric monoidal category; Pic = rank 1 bundles.
why: paracompact: truth of splitting, holomorphic Euler sequence does not split
origin: native
compute: Apply the functor to transition matrices.
engines: Sage: TensorBundle (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vector_bundle.html)
formal: mathlib VectorBundle.prod, Bundle.ContinuousLinearMap.vectorBundle, Bundle.ContinuousAlternatingMap.instVectorBundle (E⊕E', Hom(E,E'), alternating forms) ; new for tensor products, exterior and symmetric powers, complexification and splitting
needs: vector-bundles.cocycle 025.tensor 025.hom-module 059.exterior-symmetric-powers
test: Möbius⊗Möbius trivial. not: E ≅ E^* for complex line bundles.
from: cap:manifolds.differentiable-manifolds

### vector-bundles.is-trivial
kind: decision
statement: E ≅ B×k^r iff r sections independent at each point exist. Real E is orientable iff det E is trivial iff w_1(E) = 0. Contractible paracompact B: always trivial. E complex rank r over CW B of dimension ≤ 2r: stably trivial ⇒ trivial.
as-functor: Triviality is stable under pullback and ⊕; the converse for ⊕ fails.
why: CW complex with dim B ≤ 2r, k = ℂ: truth of cancellation; real bundles need dim B < r: TS²⊕ℝ is trivial and TS² is not
origin: native
compute: Characteristic classes obstruct; a frame certifies.
engines: Sage: TopologicalVectorBundle.is_manifestly_trivial, TopologicalVectorBundle.has_orientation, TopologicalVectorBundle.set_orientation (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/vector_bundle.html)
formal: new from IsLocalFrameOn (a frame on the whole base)
needs: vector-bundles.sections vector-bundles.characteristic-classes
test: TS³ trivial. not: vanishing characteristic classes imply triviality.
from: cap:manifolds.topological-manifolds

### vector-bundles.frame-bundle
kind: cell
statement: Fr(E) = ⊔Iso(k^r,E_b), a principal GL_r(k)-bundle; E = Fr(E)×_{GL_r}k^r. Reduction to H ⊂ GL_r: section of Fr(E)/H. Real metrics: H = O(r); orientation: SL_r or GL_r^+; almost complex: GL_n(ℂ); spin: lift to Spin(r), exists iff w_1 = w_2 = 0.
as-functor: Equivalence of groupoids of rank r bundles and principal GL_r-bundles.
why: paracompact: existence of a metric
origin: native
compute: Same cocycle.
engines: Sage: LocalFrame, CoFrame (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/local_frame.html)
formal: new from FiberBundleCore (bundles with structure cocycle)
needs: vector-bundles.cocycle lie-groups.lie-group
test: Reductions of TM to O(d) = Riemannian metrics. not: every oriented bundle has a spin structure (Tℂℙ²).
from: cap:manifolds.differentiable-manifolds

### vector-bundles.classification
kind: theorem
statement: B paracompact: rank r bundles over B up to isomorphism = [B,Gr_r(k^∞)], E = f^*γ_r; Gr_r(ℂ^∞) = BU(r), Gr_r(ℝ^∞) = BO(r). Over S^n, n ≥ 1: [S^{n−1},GL_r(k)] modulo π_0 by clutching.
as-functor: VB_r/iso is represented on the homotopy category by BGL_r.
why: paracompact: truth
origin: native
compute: Clutching functions; Plücker data of an embedding in a trivial bundle.
engines: none
formal: new from lean-categories LeanCategories.Topology.RealGrassmannian (the finite real Grassmannian as a topological space)
needs: vector-bundles.to-base 082.homotopy
test: Complex line bundles on S²: ℤ; real bundles on S¹: ranks with w_1. not: rank r real bundles on S⁴ are classified by one integer for r = 4.
from: cap:manifolds.topological-manifolds

### vector-bundles.characteristic-classes
kind: method
statement: c(E) ∈ H^{2*}(B;ℤ): natural, c(E⊕F) = c(E)c(F), c_1(𝒪(1)) = hyperplane class; w(E) ∈ H^*(B;𝔽_2); p_i(E) = (−1)^ic_{2i}(E⊗ℂ); Euler class e(E) ∈ H^r(B;ℤ) of oriented real E, e² = p_{r/2} for r even. Chern character ch, Todd td, L, Â by formal splitting.
as-functor: Natural transformations VB → H^*; ch: K⁰(B) → H^{ev}(B;ℚ) ring homomorphism.
why: oriented: Euler class; ℚ coefficients: ch, td, L, Â
origin: native
compute: Chern–Weil forms det(1+iF/2π) of a connection; splitting principle in Schubert calculus.
engines: Sage: CharacteristicCohomologyClassRing, ChernAlgorithm, PontryaginAlgorithm, EulerAlgorithm (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/characteristic_cohomology_class.html); Macaulay2: chern (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Schubert2/html/index.html)
formal: new (Chern classes)
needs: vector-bundles.operations vector-bundles.connection smooth-manifolds.de-rham divisors-line-bundles.chow-ring
test: c(Tℙ^n) = (1+h)^{n+1}. not: c_1 and c_2 vanish only for trivial bundles.
from: cap:manifolds.differentiable-manifolds

### vector-bundles.k-theory
kind: functor
statement: K⁰(B) = group completion of VB(B)/iso; KO⁰(B); reduced versions; stable classes E ~ E' iff E⊕k^a ≅ E'⊕k^b. Bott: K̃⁰(S²∧X) ≅ K̃⁰(X), KO has period 8. K⁰(B)⊗ℚ ≅ H^{ev}(B;ℚ) for finite CW B by ch.
as-functor: Contravariant functor to λ-rings on compact Hausdorff spaces, homotopy invariant.
why: compact Hausdorff: definition by bundles represents K-theory there
origin: native
compute: Atiyah–Hirzebruch spectral sequence.
engines: none
formal: new from Algebra.GrothendieckAddGroup (group completion)
needs: vector-bundles.operations 012.group-completion
test: K⁰(S²) = ℤ[H]/(H−1)². not: K⁰(B) determines bundles up to isomorphism.
from: cap:manifolds.topological-manifolds

### vector-bundles.metric
kind: constructor
statement: Fibrewise inner product (hermitian for k = ℂ) varying continuously; more generally a nondegenerate form of signature (p,q). Positive metrics form a nonempty convex set over paracompact B; hence E ≅ E^* real, Ē ≅ E^* complex. Orthonormal frames by Gram–Schmidt.
as-functor: Bundles with metric: faithful to VB, all positive metrics on E isometric; signature (p,q) ⇔ splitting E = E_+⊕E_− up to homotopy.
why: paracompact: existence
origin: native
compute: Gram matrices on frames.
engines: Sage: PseudoRiemannianMetric (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html)
formal: mathlib Bundle.RiemannianBundle, IsContinuousRiemannianBundle, Bundle.ContMDiffRiemannianMetric (positive definite metrics) ; new for indefinite and hermitian forms and existence over a paracompact base
needs: vector-bundles.operations smooth-manifolds.partition-of-unity
test: TS² from ℝ³. not: every bundle has a metric of signature (1,r−1) (TS²).
from: cap:manifolds.metrics-and-connections

### vector-bundles.connection
kind: constructor
statement: E smooth over B: ∇: Γ(E) → Γ(T^*B⊗E), ∇(fs) = df⊗s+f∇s; locally ∇ = d+A, A' = g^{−1}Ag+g^{−1}dg; curvature F = dA+A∧A ∈ Ω²(End E); Bianchi d_∇F = 0; parallel transport along curves.
as-functor: Connections on E: affine space over Ω¹(End E), nonempty; pull back; induced on ⊕, ⊗, duals.
why: smooth, paracompact B: existence
origin: native
compute: Matrix-valued forms on frames.
engines: Sage: BundleConnection, BundleConnection.connection_form, BundleConnection.curvature_form (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/bundle_connection.html)
formal: mathlib CovariantDerivative, CovariantDerivative.difference (connections and their difference as an End(E)-valued form) ; new for the local form d+A, curvature, Bianchi and parallel transport
needs: vector-bundles.regularity smooth-manifolds.differential-forms
test: Line bundle with A: F = dA. not: A is a globally defined End E-valued form on every bundle.
from: cap:manifolds.differentiable-manifolds

### vector-bundles.flat-connection
kind: cell
statement: ∇ flat iff F = 0. B connected: flat bundles of rank r ≃ local systems of k-vector spaces ≃ representations π_1(B,b) → GL(E_b) (holonomy); E = B̃×_{π_1}E_b. Holomorphic version: bundles with integrable holomorphic connection on complex B.
as-functor: Equivalence of tensor categories; pullback ↔ restriction.
why: connected: one base point suffices; F = 0: truth, otherwise parallel transport depends on the path
origin: native
compute: Integrate dY = −AY along generators; monodromy matrices.
engines: Sage: BundleConnection.curvature_form (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/bundle_connection.html)
formal: new (Riemann–Hilbert for flat bundles)
needs: vector-bundles.connection topological-manifolds.fundamental-group topological-manifolds.coverings 084.object
test: d−dz/(2z) on ℂ^×: holonomy −1. not: flat implies trivial.
from: cap:manifolds.differentiable-manifolds ; spec 008 FR-004 local systems and monodromy
