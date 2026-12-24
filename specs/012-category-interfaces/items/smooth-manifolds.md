# smooth-manifolds: Differentiable, smooth and analytic manifolds
objects: (M,𝒜) with M a manifold modelled on k^d and 𝒜 a maximal C^r-compatible atlas, r ∈ {1,2,…,∞,ω}, k ∈ {ℝ,ℂ} or a complete nontrivially valued field for r = ω; the categories Man^r are indexed by r
morphisms: C^r maps
kind: chosen
paired-with: topological manifolds admitting such a structure
equality: maximal atlases equal as sets; diffeomorphism is isomorphism; diffeomorphic structures may be unequal
forgets-to: smooth-manifolds.forget smooth-manifolds.regularity
parallel-routes: tangent bundle by charts or by derivations: smooth-manifolds.tangent-bundle


### smooth-manifolds.atlas
kind: constructor
statement: Charts φ_i with φ_jφ_i^{−1} of class C^r; each atlas lies in a unique maximal one. Equivalent: a sheaf of local k-algebras locally isomorphic to C^r functions on k^d. From immersive data: regular level sets, quotients, products.
as-functor: Objects of Man^r; r = 1: differentiable, ∞: smooth, ω: analytic.
why: second countable, Hausdorff: definition; needed for partitions of unity
origin: native
compute: Differentiate symbolic transition maps.
engines: Sage: DifferentiableManifold, DifferentiableManifold.diff_degree (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html); Sage: Manifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html); Sage: DiffChart (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/chart.html)
formal: mathlib IsManifold, contDiffGroupoid, StructureGroupoid.maximalAtlas, IsManifold.prod, MulAction.instChartedSpaceQuotient, ChartedSpace.locallyRingedSpace (charts, maximal atlas, products, quotients by free properly discontinuous actions, the sheaf of smooth functions) ; new (regular level sets, and the equivalence with the description by sheaves)
needs: topological-manifolds.atlas smooth-maps.map
test: ℝ with chart x³ is a different structure, diffeomorphic to the standard one. not: the identity between them is a diffeomorphism.
from: cat:manifolds:Manifolds.Differentiable cat:manifolds:Manifolds.Smooth cat:manifolds:Manifolds.Analytic op:manifolds:Manifolds.SubcategoryMethods.Differentiable op:manifolds:Manifolds.SubcategoryMethods.Smooth op:manifolds:Manifolds.SubcategoryMethods.Analytic cap:manifolds.differentiable-manifolds

### smooth-manifolds.forget
kind: functor
statement: (M,𝒜) ↦ M.
as-functor: Faithful to topological manifolds, not full, not essentially surjective in dimension 4 and above, not injective on isomorphism classes: 28 oriented structures on S⁷, uncountably many on ℝ⁴. For d ≤ 3 it is bijective on isomorphism classes.
why: none
origin: native
compute: Drop differentiability.
engines: Sage: DifferentiableManifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: mathlib ModelWithCorners.MfldCat, ModelWithCorners.MfldCat.hasForgetToTopCat (for a fixed model with corners)
needs: smooth-manifolds.atlas topological-manifolds.forget
test: Freedman's E_8 manifold is not in the image. not: homeomorphic smooth manifolds are diffeomorphic.
from:  ; category structure

### smooth-manifolds.regularity
kind: functor
statement: C^s structure ↦ C^r structure for s ≥ r: Man^ω → Man^∞ → Man^1.
as-functor: Faithful. For k = ℝ essentially surjective and injective on isomorphism classes: every C^1 structure contains a compatible C^∞ and C^ω structure, unique up to diffeomorphism (Whitney, Grauert, Morrey).
why: k = ℝ: truth, over ℂ a C^1 structure is already analytic
origin: native
compute: Enlarge the atlas.
engines: Sage: DifferentiableManifold.diff_degree (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: mathlib IsManifold.of_le
needs: smooth-manifolds.atlas
test: C^ω ℝ → C^∞ ℝ. not: full: a bump function is C^∞ and not C^ω.
from: cat:manifolds:Manifolds.Smooth

### smooth-manifolds.smooth-map
kind: method
statement: f: M → N is C^r iff ψ_jfφ_i^{−1} is C^r; differential df_x: T_xM → T_{f(x)}N, Jacobian in charts; rank; critical points; local diffeomorphism iff df_x is bijective for all x (r ≥ 1).
as-functor: Hom of Man^r; d is functorial: d(gf) = dg∘df.
why: second countable source: Sard, critical values of a C^r map have measure 0 for r ≥ max(1,dim M−dim N+1)
origin: native
compute: Symbolic Jacobian matrix.
engines: Sage: DiffMap, DiffMap.differential, DiffMap.jacobian_matrix, DiffMap.pullback, DiffMap.pushforward (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/diff_map.html)
formal: mathlib ContMDiffMap, mfderiv, IsLocalDiffeomorph ; new (the criterion by bijective differentials)
needs: smooth-manifolds.atlas smooth-manifolds.tangent-bundle
test: t ↦ (cos t,sin t): rank 1. not: a C^∞ homeomorphism is a diffeomorphism (x³).
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.function-algebra
kind: functor
statement: C^∞(M); M → N smooth ↔ ℝ-algebra homomorphisms C^∞(N) → C^∞(M) (Milnor's exercise); points ↔ homomorphisms to ℝ; derivations of C^∞(M) = vector fields.
as-functor: Fully faithful contravariant functor Man^∞ → commutative ℝ-algebras.
why: r = ∞, Hausdorff second countable: truth
origin: native
compute: Symbolic scalar fields.
engines: Sage: DiffScalarField, DiffScalarField.differential (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/scalarfield.html); Sage: DiffScalarFieldAlgebra (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/scalarfield_algebra.html)
formal: mathlib ContMDiffMap, ContMDiffMap.algebra ; new (maps, points and vector fields recovered from the algebra)
needs: smooth-manifolds.smooth-map 035.derivations
test: Evaluation at 0 on C^∞(ℝ). not: holds for holomorphic functions on compact complex manifolds.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.partition-of-unity
kind: theorem
statement: For an open cover (U_i) of M there are smooth ρ_i ≥ 0 with supp ρ_i ⊂ U_i, locally finite, Σρ_i = 1. Consequences: sheaves of C^∞-modules are acyclic; closed embedding M ⊂ ℝ^{2d+1} and embedding M ⊂ ℝ^{2d} for d ≥ 1 (Whitney); metrics exist.
as-functor: Property of Man^∞ for k = ℝ; fails for r = ω and over ℂ.
why: paracompact: truth; Whitney needs second countable and bounded dimension
origin: native
compute: Explicit bump functions in charts.
engines: none
formal: mathlib SmoothPartitionOfUnity, SmoothPartitionOfUnity.exists_isSubordinate, exists_embedding_euclidean_of_compact (partitions, and an embedding of a compact manifold in some Euclidean space) ; new (the dimension bounds of Whitney and acyclic sheaves of modules)
needs: smooth-manifolds.atlas
test: ℝ covered by (−∞,1), (−1,∞). not: analytic partitions of unity subordinate to a nontrivial cover exist.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.tangent-bundle
kind: functor
statement: T_xM = classes of curves through x = derivations of germs at x (r = ∞); TM = ⊔T_xM with charts (φ,dφ), a C^{r−1} vector bundle of rank d; T^*M dual; T^{(p,q)}M = TM^{⊗p}⊗T^*M^{⊗q}.
as-functor: T: Man^r → Man^{r−1}, preserves products; natural projection; T(f) = df.
why: r = ∞: derivation description, for finite r ≥ 1 the space of derivations of C^r germs is infinite-dimensional
origin: native
compute: Jacobians as transition functions.
engines: Sage: DifferentiableManifold.tangent_bundle, DifferentiableManifold.cotangent_bundle, DifferentiableManifold.tangent_space, DifferentiableManifold.tensor_bundle (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html); Sage: TangentSpace (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/tangent_space.html)
formal: mathlib TangentBundle, PointDerivation (the bundle, and derivations at a point) ; new (their identification, the cotangent and tensor bundles)
needs: smooth-manifolds.atlas vector-bundles.bundle
test: TS¹ ≅ S¹×ℝ. not: TS² is trivial.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.vector-fields
kind: method
statement: 𝔛(M) = sections of TM = Der C^∞(M); [X,Y]f = X(Yf)−Y(Xf), in coordinates (X^i∂_iY^j−Y^i∂_iX^j)∂_j. Compact M: every X is complete. Involutive subbundles D ⊂ TM are integrable (Frobenius).
as-functor: Lie algebra over ℝ and C^∞(M)-module (Lie–Rinehart); functor on local diffeomorphisms; f-related fields have f-related brackets.
why: compact support: sufficient for completeness, x²∂_x on ℝ is not complete
origin: native
compute: Symbolic components in frames.
engines: Sage: VectorField, VectorField.bracket (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vectorfield.html); Sage: DifferentiableManifold.vector_field (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: mathlib VectorField.mlieBracket
needs: smooth-manifolds.tangent-bundle lie-algebras.bracket
test: [∂_x, x∂_y] = ∂_y. not: the bracket is C^∞(M)-bilinear.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.flow
kind: method
statement: For X ∈ 𝔛(M): maximal integral curves γ' = X(γ), γ(0) = x, on an open interval I_x; flow Φ on the open set {(t,x): t ∈ I_x}; Φ_{s+t} = Φ_sΦ_t; complete iff I_x = ℝ for all x.
as-functor: Complete fields ↔ smooth actions of ℝ.
why: X of class C^1 or locally Lipschitz: uniqueness, y' = 3y^{2/3} has several solutions
origin: native
compute: Numerical integration with error control; symbolic for linear systems.
engines: Sage: IntegratedCurve, IntegratedCurve.solve, IntegratedCurve.solve_analytical (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/integrated_curve.html); Sage: DifferentiableCurve (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/curve.html)
formal: mathlib IsMIntegralCurve, exists_isMIntegralCurveAt_of_contMDiffAt_boundaryless, isMIntegralCurve_eq_of_contMDiff, exists_isMIntegralCurve_of_isMIntegralCurveOn ; new (maximal intervals and the flow)
needs: smooth-manifolds.vector-fields
test: −y∂_x+x∂_y: rotations. not: x²∂_x has a flow for all t.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.frames
kind: method
statement: Local frame: sections (e_a) of TM|_U forming a basis at each point; dual coframe (e^a); change e'_b = P^a_b e_a, coframe by P^{−1}; [e_a,e_b] = C^c_{ab}e_c. Coordinate frame ∂_i iff all C^c_{ab} = 0 (locally). Parallelizable: global frame exists ⟺ TM trivial.
as-functor: Frames on U form a torsor under C^∞(U,GL_d).
why: none
origin: native
compute: Matrix inversion over scalar fields; components transform by P.
engines: Sage: VectorFrame, VectorFrame.structure_coeff, VectorFrame.coframe, CoordFrame (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vectorframe.html); Sage: DifferentiableManifold.is_manifestly_parallelizable, DifferentiableManifold.change_of_frame (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: mathlib IsLocalFrameOn, IsLocalFrameOn.toBasisAt, VectorField.mlieBracket ; lean-categories LeanCategories/Topology/DualFrame.lean:43 (the dual coframe of a rough frame) ; new (the coordinate criterion by brackets and parallelizability)
needs: smooth-manifolds.tangent-bundle matrices-r.inverse
test: Polar frame (∂_r, r^{−1}∂_φ): C = −1/r for [e_r,e_φ]. not: every frame is a coordinate frame.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.tensor-fields
kind: method
statement: 𝒯^{p,q}(M) = sections of T^{(p,q)}M ≅ C^∞(M)-multilinear maps 𝔛(M)^q×Ω¹(M)^p → C^∞(M); tensor product, contraction, symmetrization with factor 1/q!, restriction, change of frame. Field of endomorphisms = (1,1).
as-functor: Covariant tensors pull back along all maps; (p,q) tensors along local diffeomorphisms. C^∞(M)-modules, finitely generated projective.
why: none
origin: native
compute: Component arrays with declared symmetries.
engines: Sage: TensorField, TensorField.contract, TensorField.symmetrize, TensorField.antisymmetrize, TensorField.up, TensorField.down (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/tensorfield.html); Sage: AutomorphismField (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/automorphismfield.html)
formal: mathlib TensorialAt, TensorialAt.mkHom, ContMDiffSection (an operation on sections that is linear over functions is given at each point by a linear map) ; new (tensor bundles of type (p,q) and their operations)
needs: smooth-manifolds.frames tensors-r.tensor-space
test: Trace of the identity (1,1) field = d. not: X ↦ [X,Y] is a tensor.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.lie-derivative
kind: method
statement: L_XT = d/dt|_0 Φ_t^*T; L_Xf = Xf, L_XY = [X,Y], derivation for ⊗, commutes with contractions and with d; L_{[X,Y]} = [L_X,L_Y].
as-functor: Representation of the Lie algebra 𝔛(M) on 𝒯^{p,q}(M).
why: none
origin: native
compute: Coordinate formula with first derivatives of components.
engines: Sage: TensorField.lie_derivative (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/tensorfield.html)
formal: mathlib VectorField.mlieBracket, VectorField.mlieBracket_smul_left (the case of vector fields) ; new (the derivative of a tensor field along a flow)
needs: smooth-manifolds.flow smooth-manifolds.tensor-fields
test: L_{∂_x}(x dy) = dy. not: L_{fX}T = f L_XT in general.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.differential-forms
kind: functor
statement: Ω^p(M) = sections of Λ^pT^*M; wedge; d the unique degree 1 derivation with d² = 0 extending f ↦ df; interior product ι_X; L_X = dι_X+ι_Xd; dω(X,Y) = Xω(Y)−Yω(X)−ω([X,Y]) for p = 1. Mixed forms: elements of ⊕Ω^p.
as-functor: Contravariant functor Man^∞ → commutative differential graded algebras: f^*d = df^*, f^*(α∧β) = f^*α∧f^*β.
why: none
origin: native
compute: Antisymmetric component arrays.
engines: Sage: DiffForm, DiffForm.exterior_derivative, DiffForm.wedge, DiffForm.interior_product (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/diff_form.html); Sage: MixedForm (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/mixed_form.html)
formal: mathlib extDeriv, extDeriv_extDeriv, extDeriv_apply_vectorField (forms on a normed space only) ; new (forms on manifolds, wedge of forms, interior product and the formula of Cartan)
needs: smooth-manifolds.tensor-fields dg-algebras.commutative
test: d(x dy) = dx∧dy. not: every closed form on ℝ²∖0 is exact.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.de-rham
kind: functor
statement: H^p_{dR}(M) = ker d/im d; integration over smooth simplices gives H^*_{dR}(M) ≅ H^*(M;ℝ) as rings. Poincaré lemma: 0 on star-shaped opens in degree > 0.
as-functor: Contravariant functor to graded commutative ℝ-algebras, homotopy invariant; natural isomorphism with singular cohomology.
why: finite good cover: finite-dimensionality, compact M suffices; ℝ²∖ℤ² has infinite-dimensional H¹
origin: native
compute: Čech–de Rham from a good cover, or a triangulation.
engines: Sage: DeRhamCohomologyRing, DeRhamCohomologyClass (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/de_rham_cohomology.html)
formal: lean-categories LeanCategories/Topology/DeRhamCohomologyData.lean:45 (cohomology of a supplied complex of forms) ; new (the complex of forms of a manifold, the comparison theorem and the lemma of Poincaré)
needs: smooth-manifolds.differential-forms simplicial-complexes.cohomology-ring
test: H¹(ℝ²∖0) spanned by (x dy−y dx)/(x²+y²). not: torsion of H^*(M;ℤ) is visible.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.integration
kind: method
statement: M oriented of dimension d: ∫_M: Ω^d_c(M) → ℝ; Stokes ∫_Mdω = ∫_{∂M}ω with outward normal first orientation. M connected: Ω^d_c/dΩ^{d−1}_c ≅ ℝ. Nonoriented M: densities.
as-functor: Natural for orientation preserving diffeomorphisms; f^* multiplies by deg f for proper f.
why: compact support: convergence; oriented: sign
origin: native
compute: Sum over charts with a partition of unity or a subdivision into cells.
engines: none
formal: new (integral of top forms)
needs: smooth-manifolds.differential-forms smooth-manifolds.partition-of-unity topological-manifolds.orientation topological-manifolds.with-boundary
test: ∮_{S¹}(x dy−y dx) = 2π. not: Stokes holds for noncompact support on (0,1).
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.multivector-fields
kind: method
statement: 𝔛^p(M) = sections of Λ^pTM; Schouten–Nijenhuis bracket [ , ]: 𝔛^p×𝔛^q → 𝔛^{p+q−1} extending the Lie bracket as graded derivations, [X,f] = Xf. Poisson structure: π ∈ 𝔛² with [π,π] = 0, {f,g} = π(df,dg).
as-functor: Gerstenhaber algebra; functor on local diffeomorphisms. Poisson manifolds with Poisson maps form a category.
why: none
origin: native
compute: Component formula with first derivatives.
engines: Sage: MultivectorField, MultivectorField.bracket (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/multivectorfield.html); Sage: PoissonTensorField, PoissonTensorField.poisson_bracket (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/poisson_tensor.html)
formal: new (Schouten bracket)
needs: smooth-manifolds.vector-fields smooth-manifolds.differential-forms
test: On 𝔤^*: linear Poisson bracket. not: every bivector field on ℝ³ is Poisson.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.symplectic-form
kind: constructor
statement: (M,ω), ω ∈ Ω², dω = 0, nondegenerate at every point; dim M = 2n; locally Σdp_i∧dq_i (Darboux). Convention here: ι_{X_f}ω = df, {f,g} = ω(X_f,X_g); under the opposite convention ι_{X_f}ω = −df the field X_f changes sign and {f,g} does not. ω^{−1} is a Poisson tensor.
as-functor: Category with symplectomorphisms; faithful to Man^∞ and to Poisson manifolds on local diffeomorphisms.
why: compact M: [ω]^n ≠ 0, so S⁴ has none
origin: native
compute: Invert the component matrix.
engines: Sage: SymplecticForm, SymplecticForm.hamiltonian_vector_field, SymplecticForm.flat, SymplecticForm.sharp (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/symplectic_form.html)
formal: new (closed nondegenerate 2-form)
needs: smooth-manifolds.multivector-fields symplectic-modules.form
test: T^*M with d of the Liouville form. not: every even-dimensional closed orientable manifold is symplectic.
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.submanifolds
kind: decision
statement: f: M → N immersion: df_x injective; submersion: df_x surjective; embedding: immersion and homeomorphism onto the image. y regular value ⇒ f^{−1}(y) submanifold of dimension dim M−dim N with tangent space ker df_x. f transverse to Z ⊂ N ⇒ f^{−1}(Z) submanifold of codimension codim Z.
as-functor: Immersions, submersions and embeddings are closed under composition; submersions are stable under pullback; transverse pullbacks exist in Man.
why: constant rank or transversality: truth, x² = y² has a singular point
origin: native
compute: Rank of a symbolic Jacobian; Gröbner bases for polynomial maps.
engines: Sage: DifferentiableSubmanifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/differentiable_submanifold.html); Sage: DiffMap.jacobian_matrix (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/diff_map.html)
formal: mathlib Manifold.IsImmersion, Manifold.IsImmersion.mfderiv_injective, Manifold.IsSubmersion, Manifold.IsSmoothEmbedding ; new (regular values and transversal preimages)
needs: smooth-manifolds.smooth-map topological-manifolds.submanifold
test: |x|² = 1 in ℝ^{n+1}. not: an injective immersion is an embedding (figure six).
from: cap:manifolds.differentiable-manifolds

### smooth-manifolds.quotient
kind: constructor
statement: G Lie group acting smoothly, freely and properly on M: M/G has a unique smooth structure with M → M/G a submersion; dimension dim M−dim G; M → M/G is a principal G-bundle.
as-functor: Coequalizer of G×M ⇉ M in Man^∞; smooth maps from M/G = G-invariant smooth maps from M.
why: free: truth, stabilizers give orbifolds; proper: truth, an irrational line on the torus has non-Hausdorff quotient
origin: native
compute: Slices as charts.
engines: none
formal: mathlib MulAction.instChartedSpaceQuotient, IsManifold (free properly discontinuous actions of a discrete group by C^n maps; the instance that the quotient is a C^n manifold has no written name and follows the first declaration in its file) ; new (free and proper actions of Lie groups of positive dimension, and the principal bundle)
needs: smooth-manifolds.submanifolds lie-groups.smooth-action
test: S³/U(1) = S². not: ℝ²/⟨−1⟩ is a smooth manifold with smooth submersive projection.
from: cap:manifolds.differentiable-manifolds
