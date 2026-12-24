# ribbon-graphs: Ribbon graphs
objects: (H,σ,ρ) with H a finite set of half-edges (darts), σ ∈ Sym(H) (cyclic order at vertices), ρ a fixed-point-free involution (edges)
morphisms: bijections of darts commuting with σ, ρ; edge contractions as generating non-invertible maps
kind: both-none
paired-with: none
equality: of permutation pairs; isomorphism by simultaneous conjugation, decidable by canonical labelling
forgets-to: ribbon-graphs.to-graphs
parallel-routes: none


### ribbon-graphs.ribbon-graph
kind: constructor
statement: (σ,ρ); vertices = cycles of σ, edges = cycles of ρ, faces = cycles of μ = ρσ⁻¹ (boundary components); connected iff ⟨σ,ρ⟩ transitive.
as-functor: Finite sets with an action of ℤ * ℤ/2 in which the involution ρ has no fixed point, with equivariant bijections; vertices without darts are not represented.
why: H finite: compact surfaces; locally finite H gives open ones
origin: native
compute: Permutation arithmetic.
engines: Sage: RibbonGraph, RibbonGraph.mu, RibbonGraph.reduced (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/ribbon_graph.html)
formal: mathlib Equiv.Perm.cycleType
needs: 074.g-set
test: One vertex, σ = (1 2 3 4), ρ = (1 3)(2 4): torus with one boundary. not: ρ may fix a dart.
from: cap:discrete-geometry.ribbon-graphs

### ribbon-graphs.to-graphs
kind: functor
statement: (H,σ,ρ) ↦ graph with vertex set H/σ, edge set H/ρ.
as-functor: Forgets cyclic orders.
why: none
origin: native
compute: Orbits.
engines: none
formal: new (forgetful)
needs: ribbon-graphs.ribbon-graph
test: Theta graph from two embeddings. not: genus depends only on the graph.
from:  ; category structure

### ribbon-graphs.surface
kind: functor
statement: Compact oriented surface with boundary: thickening; χ = |V|−|E|, b = |cycles of μ|, connected genus g = 1−(χ+b)/2; homology basis from a spanning tree with intersection form; closed surface with filled faces: dessin d'enfant, Belyi pair.
as-functor: Functor from isomorphisms to oriented homeomorphism classes; contraction of a non-loop edge preserves the surface.
why: none
origin: native
compute: Cycle counts.
engines: Sage: RibbonGraph.genus, RibbonGraph.number_boundaries, RibbonGraph.homology_basis (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/ribbon_graph.html)
formal: new (counting)
needs: ribbon-graphs.ribbon-graph symplectic-modules.form
test: Trefoil Seifert ribbon graph: g = 1, b = 1. not: b = 1 always.
from: cap:discrete-geometry.ribbon-graphs

### ribbon-graphs.contract-extrude
kind: method
statement: Contract a non-loop edge; extrude an edge at a vertex splitting a cyclic interval; normalized form and generic (trivalent) form; Whitehead moves connect trivalent graphs of one type (g,b).
as-functor: Cell structure of decorated Teichmüller space: cells ↔ metric ribbon graphs with valence ≥ 3.
why: non-loop: truth, contracting a loop changes the surface
origin: native
compute: Edit cycles.
engines: Sage: RibbonGraph.contract_edge, RibbonGraph.extrude_edge, RibbonGraph.normalize, RibbonGraph.make_generic (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/ribbon_graph.html)
formal: new (.surface invariance)
needs: ribbon-graphs.surface
test: (1,1): 2 combinatorial types with valence ≥ 3 (one trivalent). not: contraction preserves |V|.
from: cap:discrete-geometry.ribbon-graphs

### ribbon-graphs.duality
kind: functor
statement: (H,σ,ρ) ↦ (H,ρσ^-1,ρ): vertices and faces are exchanged, edges and components are kept, and the closed oriented surface with the faces capped is the same up to orientation. The bidual is (H,ρσρ^-1,ρ), isomorphic to (H,σ,ρ) by ρ.
as-functor: Functor from ribbon graphs with isomorphisms to itself, with a natural isomorphism ρ: id → square.
why: none
origin: native
compute: compose permutations
engines: none
formal: new
needs: ribbon-graphs.ribbon-graph
test: the genus one graph with one vertex and σ = (1 2 3 4), ρ = (1 3)(2 4) is its own dual; not: duality preserves the number of vertices.
from: none

### ribbon-graphs.standard
kind: constructor
statement: For g ≥ 0, r ≥ 1 with (g,r) ≠ (0,1), a chosen ribbon graph with one vertex, 2g+r−1 edges and r faces, whose surface has genus g with r boundary components; hence every compact connected oriented surface with non-empty boundary other than the disc is a thickened one-vertex graph.
as-functor: Function on pairs (g,r); isomorphism classes with the same (g,r) are not unique.
why: (0,1) is excluded because a vertex without edges has no darts
origin: native
compute: explicit permutations: r−1 adjacent pairs and g interlaced quadruples of darts in one cycle
engines: Sage: sage.geometry.ribbon_graph make_ribbon (https://doc.sagemath.org/html/en/reference/discrete_geometry/sage/geometry/ribbon_graph.html)
formal: new
needs: ribbon-graphs.surface
test: (0,3) gives σ = (1 2 3 4), ρ = (1 2)(3 4) with 3 faces; not: (g,r) determines the one-vertex ribbon graph up to isomorphism.
from: none
