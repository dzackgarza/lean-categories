# lie-groups: Lie groups
objects: groups G with a smooth (equivalently real analytic) manifold structure, Hausdorff and second countable, for which multiplication and inverse are smooth; over ℂ: complex Lie groups; over ℚ_p: p-adic analytic groups
morphisms: smooth group homomorphisms; over ℝ every continuous homomorphism is smooth
kind: existence
paired-with: topological groups; the smooth structure is unique if it exists
equality: of homomorphisms; isomorphism; local isomorphism = isomorphism of Lie algebras is coarser
forgets-to: lie-groups.forget
parallel-routes: tangent space at e by left or right invariant fields: anti-isomorphic brackets, lie-groups.invariant-fields


### lie-groups.lie-group
kind: constructor
statement: Group object in Man^∞. Hilbert's fifth problem: a locally Euclidean topological group is a Lie group in exactly one way. Finite products, semidirect products, coverings, quotients by closed normal subgroups; G/G° = π_0(G) discrete countable.
as-functor: Group objects of smooth manifolds; full image in topological groups.
why: second countable: definition; a discrete Lie group is therefore countable, and ℝ with the discrete topology is excluded
origin: native
compute: Matrix groups by equations; nilpotent groups by the Baker–Campbell–Hausdorff chart.
engines: Sage: NilpotentLieGroup (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html); Sage: LieGroups (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_groups.html)
formal: mathlib LieGroup
needs: smooth-manifolds.atlas 013.group
test: GL_n(ℝ), O(p,q), T^n. not: ℤ_p is a real Lie group.
from: cat:lie_groups:LieGroups

### lie-groups.forget
kind: functor
statement: G ↦ abstract group, G ↦ manifold, G ↦ topological group; the two routes to the underlying set agree.
as-functor: To groups: faithful, not full (ℂ has wild field automorphisms); to topological groups: fully faithful over ℝ; to manifolds: faithful.
why: none
origin: native
compute: Forget structure.
engines: Sage: NilpotentLieGroup (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html)
formal: mathlib LieGroup, topologicalGroup_of_lieGroup (underlying topological group) ; new for the categories and functors
needs: lie-groups.lie-group 013.forget-to-sets smooth-manifolds.forget
test: ℝ and ℝ² are isomorphic as abstract groups, not as Lie groups. not: Lie groups with diffeomorphic manifolds are isomorphic (ℝ³ and the Heisenberg group).
from:  ; category structure

### lie-groups.lie-algebra
kind: functor
statement: Lie(G) = T_eG with bracket of left invariant vector fields; dim Lie(G) = dim G; Lie(ker f) = ker df_e; Lie(GL_n) = 𝔤𝔩_n with [A,B] = AB−BA.
as-functor: Functor to finite-dimensional real Lie algebras; faithful on connected G; preserves finite limits; equivalence from simply connected Lie groups (Lie's three theorems).
why: simply connected: truth of the equivalence, S¹ and ℝ have the same algebra; connected: faithfulness
origin: native
compute: Linearize equations at e.
engines: Sage: NilpotentLieGroup.lie_algebra (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html)
formal: mathlib GroupLieAlgebra, instLieAlgebraGroupLieAlgebra ; new for functoriality, kernels and Lie(GL_n)
needs: lie-groups.lie-group smooth-manifolds.vector-fields lie-algebras.bracket
test: Lie(O(p,q)) = {A : A^TG+GA = 0}. not: Lie(G) = Lie(H) implies G ≅ H.
from: cat:lie_groups:LieGroups

### lie-groups.invariant-fields
kind: method
statement: Left translation L_g, right R_g. Left invariant field of x ∈ T_eG: g ↦ d(L_g)x; right invariant: d(R_g)x. x ↦ left field preserves, x ↦ right field reverses the bracket. Frames of invariant fields trivialize TG; Maurer–Cartan form θ with dθ+½[θ,θ] = 0.
as-functor: Lie algebra isomorphism T_eG ≅ 𝔛(G)^{G} for left translations; inversion exchanges left and right with sign −1.
why: none
origin: native
compute: Differentiate the multiplication map.
engines: Sage: NilpotentLieGroup.left_translation, NilpotentLieGroup.right_translation, NilpotentLieGroup.left_invariant_frame, NilpotentLieGroup.right_invariant_frame, NilpotentLieGroup.left_invariant_extension (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html)
formal: mathlib mulInvariantVectorField, mulInvariantVectorField_mlieBracket (left invariant fields) ; new for right invariant fields and the Maurer–Cartan form
needs: lie-groups.lie-algebra smooth-manifolds.frames
test: Heisenberg: X = ∂_x−(y/2)∂_z, Y = ∂_y+(x/2)∂_z, [X,Y] = ∂_z. not: S² admits a Lie group structure.
from: cat:lie_groups:LieGroups

### lie-groups.exponential
kind: method
statement: exp: Lie(G) → G, exp(x) = γ(1), γ the one-parameter subgroup with γ'(0) = x; d(exp)_0 = id; f(exp x) = exp(df x); exp x exp y = exp(x+y+½[x,y]+…) near 0. Diffeomorphism for simply connected nilpotent G; onto for compact connected G.
as-functor: Natural transformation Lie ⇒ id on underlying manifolds.
why: nilpotent simply connected or compact connected: truth of the two global statements
origin: native
compute: Matrix exponential; for nilpotent G finite sum.
engines: Sage: NilpotentLieGroup.exp, NilpotentLieGroup.log (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html)
formal: lean-categories LeanCategories/Topology/LieExponentialData.lean (the definition) ; mathlib NormedSpace.exp (Banach algebras) ; new for naturality, local diffeomorphism and the product formula
needs: lie-groups.lie-algebra lie-algebras.baker-campbell-hausdorff
test: SO(2): x ↦ rotation by x. not: exp is onto for SL_2(ℝ) (diag(−2,−½)).
from: cat:lie_groups:LieGroups

### lie-groups.adjoint
kind: method
statement: Ad_g = d(h ↦ ghg^{−1})_e ∈ Aut(Lie G); d(Ad) = ad; ker Ad = Z(G) for connected G; coadjoint action on Lie(G)^*, orbits symplectic; unimodular iff |det Ad_g| = 1 for all g.
as-functor: Homomorphism G → Aut(Lie G), natural in isomorphisms.
why: connected: kernel statement
origin: native
compute: Conjugation of matrices; exp(ad x) for g = exp x.
engines: Sage: NilpotentLieGroup.adjoint, NilpotentLieGroup.conjugation (https://doc.sagemath.org/html/en/reference/groups/sage/groups/lie_gps/nilpotent_lie_group.html)
formal: lean-categories LeanCategories/Topology/LieAdjointData.lean (definition of Ad_g) ; new for the representation law, d(Ad)=ad, the kernel and the coadjoint action
needs: lie-groups.exponential lie-algebras.adjoint-action
test: Heisenberg: Ad has unipotent matrices. not: the affine group x ↦ ax+b is unimodular.
from: cat:lie_groups:LieGroups

### lie-groups.closed-subgroup
kind: theorem
statement: H ⊂ G closed: H is an embedded Lie subgroup, Lie(H) = {x : exp(tx) ∈ H for all t}; G/H is a smooth manifold of dimension dim G−dim H with G → G/H a principal H-bundle; H normal: G/H Lie group. Connected immersed subgroups ↔ subalgebras of Lie(G).
as-functor: G/H: coequalizer; Lie(G/H) = Lie(G)/Lie(H) for normal H.
why: closed: truth, an irrational line in T² is immersed and not embedded
origin: native
compute: Equations of H linearized at e.
engines: none
formal: new (Cartan)
needs: lie-groups.exponential smooth-manifolds.quotient
test: O(n+1)/O(n) = S^n. not: every subalgebra integrates to a closed subgroup.
from: cat:lie_groups:LieGroups

### lie-groups.smooth-action
kind: constructor
statement: G×M → M smooth; infinitesimal action Lie(G) → 𝔛(M) reversing the bracket; orbits G/G_x immersed; proper actions: orbits closed embedded, slices, M/G Hausdorff.
as-functor: Category of G-manifolds; induction M ↦ G×_HM left adjoint to restriction for closed H.
why: proper: slice theorem; compact G always acts properly
origin: native
compute: Infinitesimal generators by differentiation at e.
engines: none
formal: mathlib ContMDiffSMul ; lean-categories LeanCategories/Topology/LieActionFlowData.lean (flow of x∈Lie(G)) ; new for orbits, slices and induction
needs: lie-groups.lie-group 074.g-set smooth-manifolds.smooth-map
test: SO(3) on S²: one orbit, stabilizer SO(2). not: all orbits of ℝ on T² are embedded.
from: cat:lie_groups:LieGroups

### lie-groups.haar-measure
kind: method
statement: Left invariant positive smooth density, unique up to positive scalar: |θ¹∧…∧θ^d| of a left invariant coframe (the form itself is unique up to a nonzero scalar); right translation multiplies by the modular character Δ(g) = |det Ad_{g^{−1}}|; compact G: Δ = 1, normalized ∫_G1 = 1.
as-functor: Torsor under ℝ_{>0}; compatible with quotients for unimodular G ⊃ H.
why: compact: normalization; positive scalar needed otherwise
origin: native
compute: Determinant of the left invariant coframe.
engines: none
formal: mathlib MeasureTheory.Measure.haar, MeasureTheory.Measure.haarMeasure_unique, MeasureTheory.Measure.modularCharacter ; new for the density of a coframe and Δ(g)=|det Ad_{g⁻¹}|
needs: lie-groups.invariant-fields lie-groups.adjoint smooth-manifolds.integration
test: GL_n(ℝ): |det x|^{−n}∏dx_{ij}. not: left and right Haar measures agree for the affine group.
from: cat:lie_groups:LieGroups

### lie-groups.compact-classification
kind: theorem
statement: G compact connected: maximal tori T are conjugate and cover G, W = N(T)/T finite; G = (torus × ∏ simply connected simple)/finite central; root datum (X^*(T),Φ,X_*(T),Φ^∨) determines G up to isomorphism; π_1(G) = X_*(T)/ℤΦ^∨. Irreducible representations ↔ dominant weights.
as-functor: Bijection of isomorphism classes of compact connected G and root data.
why: compact connected: truth, O(2) is not determined by its torus
origin: native
compute: Root datum of a matrix group; Weyl character formula.
engines: Sage: WeylCharacterRing (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html); Oscar: root_system (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/LieTheory/root_systems.md)
formal: new (classification of compact Lie groups)
needs: lie-groups.adjoint lie-groups.exponential root-systems.object
test: SU(2): X_*/ℤΦ^∨ = 0; SO(3): ℤ/2. not: SU(3) and SU(3)/μ_3 have equal weight lattices.
from: cat:lie_groups:LieGroups

### lie-groups.universal-cover
kind: functor
statement: G connected: G̃ has a unique Lie group structure with G̃ → G a homomorphism, kernel π_1(G,e) discrete central, so π_1(G) is abelian. Connected groups with given Lie algebra = G̃/Γ, Γ ⊂ Z(G̃) discrete.
as-functor: Coreflection: the inclusion of simply connected groups in connected groups has right adjoint G ↦ G̃.
why: connected: definition
origin: native
compute: π_1 from the root datum, or from the maximal compact subgroup.
engines: none
formal: mathlib IsCoveringMap
needs: lie-groups.lie-group topological-manifolds.coverings
test: Spin(n) → SO(n), n ≥ 3, kernel ℤ/2. not: the universal cover of SL_2(ℝ) is a matrix group.
from: cat:lie_groups:LieGroups

### lie-groups.indefinite-orthogonal
kind: constructor
statement: O(p,q) = isometries of Σ_{i≤p}x_i²−Σ_{j≤q}y_j²; p,q ≥ 1: 4 components detected by determinant and by the signs on maximal positive and negative subspaces; maximal compact O(p)×O(q); symmetric space O(p,q)/(O(p)×O(q)) = Grassmannian of positive p-planes, dimension pq, hermitian for p = 2 or q = 2.
as-functor: Functor from real quadratic spaces with isometries to Lie groups; contains O(L) of a lattice L ⊗ ℝ of signature (p,q) as an arithmetic subgroup, of finite covolume for p+q ≥ 3.
why: p+q ≥ 3: truth of finite covolume, the hyperbolic plane over ℚ has O(U) finite in O(1,1)
origin: native
compute: Signs by orientation of projected bases.
engines: none
formal: new ; mathlib LieAlgebra.Orthogonal.so' (the Lie algebra of O(p,q))
needs: lie-groups.closed-subgroup quadratic-spaces.signature 034.orthogonal-group 034.o-plus
test: O(1,1): 4 components, each a line. not: SO(p,q) is connected for p,q ≥ 1.
from: cat:lie_groups:LieGroups ; spec 006 and 008 real groups of lattices
