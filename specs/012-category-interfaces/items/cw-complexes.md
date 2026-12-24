# cw-complexes: CW complexes
objects: spaces X with a filtration ∅ = X^{−1} ⊂ X^0 ⊂ X^1 ⊂ … , X = colim X^n, such that X^n arises from X^{n−1} by attaching n-cells; the filtration is part of the object, characteristic maps are not
morphisms: cellular maps: continuous f with f(X^n) ⊂ Y^n
kind: chosen
paired-with: spaces admitting a CW structure; spaces of the homotopy type of a CW complex
equality: of filtrations; cellular isomorphism; homotopy equivalence is a separate relation
forgets-to: cw-complexes.forget
parallel-routes: cellular homology against singular homology: cw-complexes.cellular-chains


### cw-complexes.complex
kind: constructor
statement: Attaching: X^n = X^{n−1} ∪_φ ⊔_{α∈I_n}D^n, φ: ⊔S^{n−1} → X^{n−1}, a pushout; X has the colimit topology. Relative version (X,A) starts from X^{−1} = A. Equivalent: Hausdorff X with a partition in cells e with characteristic maps, closure-finite and weak topology.
as-functor: Relative CW complexes are the I-cell complexes for I = {S^{n−1} → D^n} attached in order of dimension.
why: closure-finite and weak topology: definition; the discrete set of points of ℝ² with the usual topology satisfies the partition alone
origin: native
compute: Finite X: attaching words and degrees.
engines: Sage: SimplicialSet (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); GAP HAP: RegularCWComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib Topology.CWComplex, Topology.RelCWComplex (cells in a given space), TopCat.RelativeCWComplex, TopCat.CWComplex (iterated attaching of cells) ; new for the equivalence of both descriptions
needs: 082.colimit
test: S^n = e^0∪e^n. not: the Hawaiian earring has a CW structure.
from: cat:cw_complexes:CWComplexes

### cw-complexes.forget
kind: functor
statement: (X,X^•) ↦ X, a Hausdorff, normal, locally contractible, compactly generated space.
as-functor: Faithful functor to Hausdorff spaces; every continuous map is homotopic to a cellular one, relative to a subcomplex where it is cellular.
why: none
origin: native
compute: Drop the filtration.
engines: none
formal: new, for mathlib Topology.CWComplex
needs: cw-complexes.complex
test: S¹ carries CW structures with n vertices and n edges for each n ≥ 1. not: full.
from:  ; cellular approximation

### cw-complexes.cells
kind: method
statement: Cells of dimension n = path components of X^n∖X^{n−1}, open n-balls; dim(e) = n is determined by e. Closure of e lies in finitely many cells. Finite X: finitely many cells ⟺ compact.
as-functor: Functor on cellular isomorphisms to sets graded by ℕ.
why: finite: equivalent to compactness
origin: native
compute: Read off the attachment data.
engines: Sage: GenericCellComplex.cells, GenericCellComplex.n_cells (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); GAP HAP: HAPRegularCWComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib Topology.RelCWComplex.openCell, Topology.RelCWComplex.disjoint_openCell_of_ne, Topology.RelCWComplex.finite_iff_finite_cells ; new for compactness as criterion and for cells as path components
needs: cw-complexes.complex 001.coproduct
test: Torus: 1, 2, 1 cells. not: the closure of a cell is a union of cells.
from: op:cw_complexes:CWComplexes.ParentMethods.cells op:cw_complexes:CWComplexes.ElementMethods.dimension cat:cw_complexes:CWComplexes.Finite

### cw-complexes.dimension
kind: method
statement: dim X = sup of dimensions of cells ∈ {−1,0,…,∞}; equals the covering dimension of the space, so it does not depend on the CW structure.
as-functor: Homeomorphism invariant.
why: finite-dimensional: names the subcategory with dim < ∞; finite ⇒ finite-dimensional
origin: native
compute: Largest n with a cell.
engines: Sage: GenericCellComplex.dimension (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html)
formal: mathlib Topology.RelCWComplex.FiniteDimensional (the predicate) ; lean-categories LeanCategories/Topology/CoveringDimension.lean:48 (covering dimension of a space, a definition) ; new for the number dim X and its equality with the covering dimension
needs: cw-complexes.cells
test: ℝP^n: n. not: a finite-dimensional CW complex is finite; not a homotopy invariant (ℝ^n ≃ pt).
from: op:cw_complexes:CWComplexes.ParentMethods.dimension op:cw_complexes:CWComplexes.Finite.ParentMethods.dimension cat:cw_complexes:CWComplexes.FiniteDimensional op:cw_complexes:CWComplexes.SubcategoryMethods.FiniteDimensional

### cw-complexes.is-connected
kind: decision
statement: X connected ⟺ path connected ⟺ X^1 connected and nonempty. π_1(X^2) → π_1(X) is an isomorphism, π_1(X^1) free.
as-functor: Components: functor to sets, equal to components of the graph X^1.
why: finite: algorithm
origin: native
compute: Graph search on X^1.
engines: Sage: GenericCellComplex.is_connected (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html)
formal: new (ConnectedSpace is the predicate on spaces ; no statement on skeleta of CW complexes exists)
needs: cw-complexes.cells graphs.connected-components
test: S¹ with one vertex: true. not: X connected iff X^0 is connected.
from: cat:cw_complexes:CWComplexes.Connected op:cw_complexes:CWComplexes.SubcategoryMethods.Connected

### cw-complexes.subcomplex-quotient
kind: universal
statement: Subcomplex A: closed union of cells containing the closures of its cells; skeleta. A ⊂ X is a cofibration; X/A, X∪_fY for f: A → Y cellular, ⊔X_i, ⋁X_i, cone, suspension, mapping cylinder and cone, and unions of increasing sequences are CW complexes.
as-functor: Cells of X/A = cells of X∖A plus a point; pushouts along subcomplexes are preserved by cw-complexes.forget.
why: none
origin: native
compute: Combine attachment data.
engines: Sage: GenericCellComplex.disjoint_union, GenericCellComplex.wedge, GenericCellComplex.join (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html)
formal: mathlib Topology.RelCWComplex.Subcomplex, Topology.RelCWComplex.skeleton ; new for cofibrations, quotients, cones, mapping cylinders and unions ; lean-categories LeanCategories/Topology/CWQuotientData.lean:41 (cells of a quotient, statement data)
needs: cw-complexes.complex 082.quotient-space
test: ℝP²/ℝP¹ = S². not: pushouts along arbitrary cellular maps X ← A → Y have a CW structure compatible with X and Y.
from: cap:topology.remaining-constructive

### cw-complexes.product
kind: functor
statement: X×Y with cells e×e' of dimension sum, topology compactly generated. The product topology agrees if one factor is locally compact or both have countably many cells.
as-functor: Symmetric monoidal on cellular maps: cells(X×Y) = cells(X)×cells(Y); categorical product in compactly generated spaces.
why: countable or locally compact: truth, Dowker's example fails with continuum many cells
origin: native
compute: Tensor cell data, boundary by the Leibniz rule.
engines: Sage: GenericCellComplex.product (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); GAP HAP: DirectProductOfRegularCWComplexes (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: lean-categories LeanCategories/Topology/CWProductData.lean:32 (index set and open cells of the product, no CW structure proved) ; new for the CW structure and the topology
needs: cw-complexes.cells 082.limit
test: S¹×S¹: 1, 2, 1 cells. not: the diagonal X → X×X is cellular.
from: cap:topology.remaining-constructive

### cw-complexes.cellular-chains
kind: functor
statement: C_n(X;R) = H_n(X^n,X^{n−1};R) ≅ R^{(I_n)} after choosing orientations; ∂e_α = Σ_β deg(S^{n−1} → X^{n−1}/X^{n−2} → S^{n−1}_β)e_β. H_n(C) ≅ H_n^{sing}(X;R). χ = Σ(−1)^n#I_n for finite X.
as-functor: Functor on cellular maps; natural isomorphism to singular homology.
why: finite: only for χ
origin: native
compute: Degrees from attaching maps; signs by regular subdivision.
engines: Sage: GenericCellComplex.chain_complex, GenericCellComplex.homology, GenericCellComplex.euler_characteristic (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html); GAP HAP: ChainComplexOfRegularCWComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib AlgebraicTopology.singularHomologyFunctor (singular homology only) ; lean-categories LeanCategories/Topology/CellularHomologyData.lean:42 (relative chains of skeleta, statement data) ; new for the cellular complex, its differential and the comparison
needs: cw-complexes.cells 081.homology
test: ℝP^n: ∂e_k = (1+(−1)^k)e_{k−1}. not: χ(X) depends on the chosen cell structure.
from: cap:topology.remaining-constructive

### cw-complexes.fundamental-group
kind: method
statement: X connected with one vertex: π_1(X) = ⟨1-cells | attaching words of 2-cells⟩; several vertices: first collapse a maximal tree of X^1. Conversely the presentation complex of ⟨S|R⟩ has this π_1.
as-functor: Functor on pointed connected complexes.
why: finite: finite presentation
origin: derived cw-complexes.forget topological-manifolds.fundamental-group
compute: Read attaching loops as words.
engines: GAP HAP: FundamentalGroupOfRegularCWComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd); Sage: PresentationComplex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_examples.html)
formal: new (van Kampen for cells)
needs: cw-complexes.is-connected presented-groups.presentation topological-manifolds.fundamental-group
test: 2-cell attached along aba^{−1}b^{−1}: ℤ². not: presentation complexes of the same group are homotopy equivalent.
from: cap:topology.remaining-constructive

### cw-complexes.whitehead
kind: theorem
statement: f: X → Y between CW complexes with π_n(f) bijective for all n and all base points is a homotopy equivalence; for X, Y simply connected H_*(f;ℤ) bijective suffices. Every space T has a weak equivalence Γ(T) → T from a CW complex, unique up to homotopy.
as-functor: The homotopy category of CW complexes is the localization of spaces at weak equivalences.
why: CW complexes: truth, the Warsaw circle is weakly contractible, not contractible; simply connected: truth of the homology form
origin: native
compute: Obstruction theory over cells.
engines: none
formal: new (Whitehead theorem)
needs: cw-complexes.forget pointed-simplicial-sets.homotopy-groups simplicial-sets.realization
test: |Sing T| → T is a weak equivalence. not: abstract isomorphisms π_n(X) ≅ π_n(Y) give X ≃ Y (S²×ℝP³, ℝP²×S³).
from: cap:topology.remaining-constructive

### cw-complexes.regular
kind: decision
statement: Regular: every closed cell is homeomorphic to a closed ball by its characteristic map. Then X is homeomorphic to the order complex of its poset of cells, and incidence numbers are 0, ±1, unique up to orientation of cells.
as-functor: Regular complexes and cell-poset maps: fully determined by the face poset.
why: none
origin: native
compute: Boundary check on spheres in the poset; barycentric subdivision.
engines: GAP HAP: RegularCWComplex, BarycentricSubdivision (https://github.com/gap-packages/hap/blob/master/lib/hap.gd); Sage: GenericCellComplex.face_poset (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html)
formal: new (regular CW complex)
needs: cw-complexes.cells simplicial-complexes.barycentric finite-posets.chains-and-order-complex
test: S¹ with 2 vertices, 2 edges is regular. not: S¹ with one vertex is regular.
from: cap:topology.remaining-constructive

### cw-complexes.delta-complex
kind: constructor
statement: Δ-complex: sets Σ_n with d_i: Σ_n → Σ_{n−1}, d_id_j = d_{j−1}d_i (i<j), a presheaf on finite ordinals and injective monotone maps. Realization glues simplices; chains free on Σ_n with ∂ = Σ(−1)^id_i.
as-functor: Free degeneracies: left adjoint from Δ-complexes to simplicial sets; simplicial complexes with a vertex order embed.
why: finite [n]: the index category; sets Σ_n are arbitrary
origin: native
compute: Face tables; elementary subdivision.
engines: Sage: DeltaComplex, DeltaComplex.chain_complex, DeltaComplex.elementary_subdivision, DeltaComplex.product (https://doc.sagemath.org/html/en/reference/topology/sage/topology/delta_complex.html); Sage: DeltaComplexExamples.SurfaceOfGenus, DeltaComplexExamples.Torus, DeltaComplexExamples.KleinBottle (https://doc.sagemath.org/html/en/reference/topology/sage/topology/delta_complex.html)
formal: lean-categories LeanCategories/Topology/DeltaComplex.lean:50 (Hatcher's Δ-complex structure on a given space) ; new for the presheaf description, realization and chains
needs: simplicial-sets.simplicial-set cw-complexes.cellular-chains
test: Torus: 1 vertex, 3 edges, 2 triangles. not: a constant map from an edge to a point is a map of Δ-complexes.
from: cap:topology.remaining-constructive

### cw-complexes.cubical-complex
kind: constructor
statement: Finite union closed under faces of elementary cubes I_1×…×I_m ⊂ ℝ^m, I_j = [a,a+1] or {a}, a ∈ ℤ. ∂(I_1×…×I_m) = Σ_j(−1)^{s_j}(upper − lower face in j), s_j = number of nondegenerate factors before j.
as-functor: Inclusions of subcomplexes; products are products of cube sets; triangulation functor to ordered simplicial complexes.
why: finite: compactness; locally finite families are also allowed
origin: native
compute: Bitmap collapses, then Smith form.
engines: Sage: CubicalComplex, CubicalComplex.homology, CubicalComplex.product, Cube (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cubical_complex.html); GAP HAP: PureCubicalComplex, ContractCubicalComplex, ChainComplexOfCubicalComplex (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (elementary cubes)
needs: cw-complexes.cellular-chains
test: Boundary of the unit square: 4 vertices, 4 edges, H_1 = ℤ. not: the solid triangle with its simplicial cell structure is a cubical complex.
from: cap:topology.remaining-constructive

### cw-complexes.finite-space-comparison
kind: cell
statement: P a finite T_0 space = finite poset. |N(P)| → P sending an interior point of the simplex x_0<…<x_r to x_0 is continuous for open sets = lower sets and a weak homotopy equivalence (McCord); for a finite complex K, |K| ≅ |N(𝓕(K))| → 𝓕(K)^op. Beat points are removed by deformation retraction; the core is unique up to homeomorphism.
as-functor: Natural transformation of functors from finite posets to spaces.
why: finite: algorithm; McCord's theorem holds for all Alexandrov T_0 spaces
origin: native
compute: Remove points with a unique upper or lower cover.
engines: none
formal: mathlib Topology.IsLowerSet, Topology.WithLowerSet (the topology on a poset) ; new for the comparison map, its weak homotopy equivalence and the core
needs: 082.alexandrov simplicial-complexes.realization finite-posets.finite-spaces
test: Four-point pseudocircle has π_1 = ℤ. not: weakly contractible finite spaces are contractible.
from: cap:topology.remaining-constructive
