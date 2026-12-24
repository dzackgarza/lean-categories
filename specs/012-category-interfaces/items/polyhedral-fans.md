# polyhedral-fans: Fans and polyhedral complexes
objects: (N,Σ) with N a finitely generated free ℤ-module and Σ a set of pointed rational polyhedral cones closed under faces, any two meeting in a common face; finite unless said otherwise; also locally finite fans with group action, semifans, polyhedral complexes
morphisms: φ: N → N' linear such that each φ(σ) lies in some σ' ∈ Σ'
kind: both-none
paired-with: toric-varieties; chosen ray order in polyhedral-fans.from-cones
equality: equality of cone sets; isomorphism by lattice isomorphisms
forgets-to: polyhedral-fans.to-lattices polyhedral-fans.to-posets
parallel-routes: star of τ then lattice against lattice then quotient N/⟨τ⟩: cell polyhedral-fans.star-comparison


### polyhedral-fans.from-cones
kind: constructor
statement: From maximal cones given by rays: verify the intersection condition; face fan of a polytope with interior origin; product fan.
as-functor: Finite fans: colimit of cones along faces in the category of fans.
why: none
origin: native
compute: Pairwise intersections.
engines: Sage: Fan, FaceFan, NormalFan (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan.html); Oscar: polyhedral_fan, normal_fan (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/fans.md); Macaulay2: fan (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: new (finite set of cones)
needs: rational-cones.face-lattice
test: ℙ²: rays e_1,e_2,−e_1−e_2. not: cones {quadrant, cone(e_1+e_2,e_1−e_2)} form a fan.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes ; spec 006 FR-007, FR-009 category of fans

### polyhedral-fans.fan
kind: constructor
statement: Object constructor for possibly infinite Σ: every cone rational polyhedral, faces included, intersections common faces, locally finite on the relative interior of the support; Γ-admissible: Γ acts, finitely many orbits.
as-functor: Presheaf on lattices; fans in N ordered by refinement.
why: locally finite: truth, a limit ray in the interior destroys the local toric model
origin: native
compute: Finite orbit data.
engines: Oscar: polyhedral_fan (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/fans.md)
formal: lean-categories LeanCategories.Lattices.Valued.Fan (finite sets of salient rational cones with faces and intersections) ; new locally finite and Γ-admissible fans and the order by refinement
needs: polyhedral-fans.from-cones
test: {0}; the infinite periodic fan of a Hilbert modular cusp. not: every locally finite set of cones is a fan.
from:  ; spec 006 FR-009; spec 008 FR-009

### polyhedral-fans.semifan
kind: constructor
statement: For a nondegenerate open convex cone C ⊂ N_ℝ defined over ℚ with rational closure C^{rc} and Γ ⊂ GL(N) preserving C: a Γ-invariant set Σ of convex cones with disjoint relative interiors covering C^{rc}, closed under faces and intersections, such that for every rational polyhedral Π ⊂ C^{rc} the set {σ∩Π} is finite and consists of rational polyhedral cones. Cones may have infinitely many faces. Fans supported on C^{rc} are the case with all σ polyhedral.
as-functor: Ordered by refinement; pull back along embeddings of cones; restriction to rational subspaces.
why: none
origin: native
compute: Arrangements: Γ-orbits of hyperplanes, locally finite in C.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/LocallyRationalDecomposition.lean (IsLocallyRationalDecomposition: Looijenga's Definition 4.2 for a cone in the real form of a rational space) ; new Γ-invariance for one cone and pullback along embeddings
needs: rational-cones.face-lattice
test: Trivial semifan: faces of C^{rc}. not: every semifan is a fan (one hyperplane arrangement with infinite stabilizers).
from:  ; spec 008 FR-010 semifan axioms; FOUNDATIONS Def. 58.5

### polyhedral-fans.refines
kind: decision
statement: Σ' refines Σ iff equal supports and every σ' ⊂ some σ; coarsening map σ' ↦ minimal σ containing it; common refinement {σ∩τ}.
as-functor: Partial order; the identity of N is then a morphism Σ' → Σ, proper and birational on toric schemes.
why: none
origin: native
compute: Containment tests.
engines: Sage: RationalPolyhedralFan.common_refinement (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan.html); Oscar: common_refinement (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/polyhedral_complexes.md)
formal: lean-categories LeanCategories/Lattices/Valued/FibreRefinement.lean (Refines: every member lies in a member of the coarser set, reflexive and transitive) ; new equality of supports and the common refinement
needs: polyhedral-fans.semifan rational-cones.operations
test: Stellar subdivision. not: any two complete fans are comparable.
from:  ; spec 006 FR-005 coarsening

### polyhedral-fans.to-lattices
kind: functor
statement: (N,Σ) ↦ N.
as-functor: Faithful.
why: none
origin: native
compute: Projection.
engines: none
formal: new (forgetful)
needs: polyhedral-fans.from-cones rational-cones.to-lattices
test: Fan of ℙ² ↦ ℤ². not: full.
from:  ; category structure

### polyhedral-fans.to-posets
kind: functor
statement: (N,Σ) ↦ poset of cones under inclusion (meet semilattice with bottom 0); φ ↦ (σ ↦ minimal cone containing φ(σ)).
as-functor: Covariant functor to posets; simplicial fan: face poset of the complex of rays.
why: none
origin: native
compute: Incidence closure.
engines: Sage: RationalPolyhedralFan.cone_lattice, RationalPolyhedralFan.vertex_graph (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan.html)
formal: new (finite poset)
needs: polyhedral-fans.from-cones 008.poset
test: ℙ²: 1+3+3 cones. not: isomorphic posets imply isomorphic fans.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes

### polyhedral-fans.predicates
kind: decision
statement: Complete (support N_ℝ), simplicial, smooth, polytopal = normal fan of a polytope (strictly convex support function), f-vector, primitive collections, support |Σ|.
as-functor: Isomorphism invariants; polytopal iff toric variety projective (complete Σ).
why: finite Σ: compactness
origin: native
compute: Linear programming for polytopality.
engines: Sage: RationalPolyhedralFan.is_complete, RationalPolyhedralFan.is_smooth, RationalPolyhedralFan.is_polytopal, RationalPolyhedralFan.primitive_collections (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan.html); Oscar: is_complete, is_regular (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/homological_algebra.md); Macaulay2: isPolytopal (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Polyhedra/html/index.html)
formal: lean-categories LeanCategories.Lattices.Valued.Fan.support, LeanCategories.Lattices.Valued.Fan.IsComplete ; mathlib PointedCone.IsSimplicial (one cone) ; new smooth and polytopal fans and f-vector and primitive collections
needs: polyhedral-fans.from-cones rational-cones.predicates
test: All complete 2-dimensional fans are polytopal. not: every complete smooth 3-dimensional fan is.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes

### polyhedral-fans.fan-morphism
kind: method
statement: φ: (N,Σ) → (N',Σ'): image cone and preimage cones, kernel fan, index, factorization surjective/isogeny/embedding; birational: φ iso and Σ refines φ^*Σ'; proper: φ⁻¹|Σ'| = |Σ|; fibration, bundle.
as-functor: Hom-functor; preimage fan is the cartesian lift.
why: none
origin: native
compute: Cone containment.
engines: Sage: FanMorphism, FanMorphism.is_birational, FanMorphism.is_fibration, FanMorphism.factor, FanMorphism.kernel_fan (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan_morphism.html)
formal: new (category of fans)
needs: polyhedral-fans.from-cones polyhedral-fans.refines
test: Hirzebruch fan → ℙ¹ fan. not: every lattice map is a morphism.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes ; spec 006 FR-007

### polyhedral-fans.subdivide
kind: method
statement: Star subdivision at a primitive v ∈ |Σ|∩N; simplicial refinement without new rays; smooth refinement by finitely many star subdivisions with smooth cones unchanged; product, Cartesian products, disjoint gluing.
as-functor: Refinement morphisms.
why: none
origin: native
compute: Barycentric or Hilbert basis vectors; multiplicity decreases.
engines: Sage: RationalPolyhedralFan.subdivide, RationalPolyhedralFan.make_simplicial (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/fan.html); Macaulay2: makeSmooth, makeSimplicial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/NormalToricVarieties/html/index.html); Oscar: star_subdivision (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/PolyhedralGeometry/fans.md)
formal: new (.refines)
needs: polyhedral-fans.refines rational-cones.predicates
test: v = e_1+e_2 on 𝔸²: blow-up. not: smooth refinement is unique.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes

### polyhedral-fans.star-comparison
kind: cell
statement: star(τ) = {σ+⟨τ⟩/⟨τ⟩ : σ ⊇ τ} in N(τ) = N/(N∩⟨τ⟩); its lattice is the quotient; star(star) = star of the larger cone.
as-functor: Invertible cell; fan of the orbit closure V(τ).
why: none
origin: native
compute: Quotient lattice by Smith form.
engines: none
formal: new (definitional)
needs: polyhedral-fans.to-lattices rational-cones.operations
test: τ ray of ℙ²: fan of ℙ¹. not: star(τ) ⊂ N.
from:  ; category structure

### polyhedral-fans.polyhedral-complex
kind: constructor
statement: Set of polyhedra closed under faces, meeting in common faces; locally finite; fan = all cones; recession fan (finite, when compatible), subdivisions, join, wedge, union, boundary, skeleta, connectedness, purity; regular subdivision induced by heights.
as-functor: Realization functor to topological spaces; cellular chain complex.
why: none
origin: native
compute: Incidence data.
engines: Sage: PolyhedralComplex, PolyhedralComplex.subdivide, PolyhedralComplex.chain_complex, PolyhedralComplex.join (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/polyhedral_complex.html); Oscar: polyhedral_complex (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/TropicalGeometry/variety.md)
formal: mathlib Geometry.SimplicialComplex (all cells simplices) ; new polyhedral cells and the remaining operations
needs: convex-polyhedra.face-lattice
test: Boundary of a cube. not: recession cones always form a fan.
from: cap:discrete-geometry.cones-fans-and-polyhedral-complexes

### polyhedral-fans.groebner-fan
kind: constructor
statement: I ⊂ k[x_1..x_n]: w ~ w' iff in_w(I) = in_{w'}(I); closed classes form the Gröbner fan (complete for homogeneous I, otherwise support ⊇ ℝ^n_{≥0} for global orders); maximal cones ↔ reduced Gröbner bases ↔ initial ideals; Gröbner cone from marked basis; universal Gröbner basis; Newton polytope, state polytope with this normal fan (homogeneous).
as-functor: Contravariant under coordinate torus and permutations.
why: homogeneous (completeness, state polytope): truth, for I = (x−1) the weight −1 gives in_w(I) = (1), which is no initial ideal of a global order
origin: native
compute: Flip along facets (gfan).
engines: Sage: GroebnerFan, GroebnerFan.reduced_groebner_bases, GroebnerFan.maximal_total_degree_of_a_groebner_basis (https://doc.sagemath.org/html/en/reference/rings/sage/rings/polynomial/groebner_fan.html); Macaulay2: gfan, groebnerFan (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/gfanInterface/html/index.html); Oscar: groebner_fan (https://github.com/oscar-system/Oscar.jl/blob/master/src/TropicalGeometry/groebner_fan.jl)
formal: new (Gröbner cones)
needs: polyhedral-fans.fan 047.ideal 009.monomial-order
test: I = (f), f homogeneous: outer normal fan of Newton polytope of f. not: Gröbner fan is simplicial.
from: cap:discrete-geometry.groebner-fans

### polyhedral-fans.tropical-variety
kind: functor
statement: Trop(V(I)) = {w: in_w(I) contains no monomial}, I ⊂ k[x^±]: subfan of the Gröbner fan of dimension dim V (irreducible: pure, connected in codimension 1), with multiplicities balanced; tropical basis; mixed volume counts solutions (BKK); stable intersection.
as-functor: Covariant for monomial maps, contravariant for inclusions of ideals.
why: trivial valuation for a fan; with valuation a polyhedral complex
origin: native
compute: Traversal from a tropical point.
engines: Sage: GroebnerFan.tropical_basis, GroebnerFan.tropical_intersection, GroebnerFan.mixed_volume (https://doc.sagemath.org/html/en/reference/rings/sage/rings/polynomial/groebner_fan.html); Oscar: tropical_variety (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/TropicalGeometry/variety.md); Macaulay2: tropicalVariety (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Tropical/html/index.html)
formal: new (initial ideals)
needs: polyhedral-fans.groebner-fan polyhedral-fans.polyhedral-complex
test: x+y+1: three rays. not: intersection of tropical hypersurfaces of generators is Trop V(I).
from: cap:discrete-geometry.groebner-fans
