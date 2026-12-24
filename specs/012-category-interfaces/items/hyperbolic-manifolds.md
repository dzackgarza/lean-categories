# hyperbolic-manifolds: Hyperbolic 3-manifolds and orbifolds
objects: complete hyperbolic n-manifolds M = H^n/Γ, Γ discrete torsion free; n = 3 of finite volume for all computational items
morphisms: local isometries; isometries as isomorphisms
kind: existence
paired-with: ideal triangulations with shapes hyperbolic-manifolds.ideal-triangulation
equality: isometry; by rigidity for finite volume and n ≥ 3 equal to homotopy equivalence
forgets-to: hyperbolic-manifolds.to-riemannian
parallel-routes: M from a triangulation or from its holonomy group: isometric


### hyperbolic-manifolds.to-riemannian
kind: functor
statement: M ↦ (M,g) complete with κ = −1; M ↦ conjugacy class of Γ = π_1(M) ⊂ Isom(H^n).
as-functor: Equivalence with complete Riemannian manifolds of constant curvature −1 and local isometries; connected based M ↔ discrete torsion free Γ with a frame.
why: none
origin: native
compute: Holonomy representation from side pairings or shapes.
engines: SnapPy: Manifold, fundamental_group, polished_holonomy (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py)
formal: new (developing map)
needs: hyperbolic-spaces.discrete-group riemannian-manifolds.space-forms
test: H²/Γ(2): sphere with 3 cusps. not: incomplete metrics of curvature −1 are quotients of H^n.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-manifolds.ideal-triangulation
kind: constructor
statement: Oriented tetrahedra with face pairings, all vertices ideal, vertex links tori: shapes z_i ∈ ℍ, edges carry z, 1/(1−z), (z−1)/z. Edge equations ∏z^{(·)} = 1 with argument sum 2π; cusp completeness: derivative of meridian and longitude 1. A solution with all Im z_i > 0 gives the complete structure.
as-functor: Realization functor to M; many triangulations for one M, joined by 2–3 and 3–2 moves.
why: Im z_i > 0: truth, degenerate solutions need not come from a hyperbolic structure
origin: native
compute: Newton iteration on logarithmic equations, interval certification.
engines: SnapPy: Triangulation, gluing_equations, tetrahedra_shapes, verify_hyperbolicity (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py)
formal: new (Thurston gluing equations)
needs: hyperbolic-manifolds.to-riemannian simplicial-complexes.complex
test: Figure eight complement: 2 regular ideal tetrahedra. not: every ideal triangulation of a hyperbolic M has a positively oriented solution.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-manifolds.mostow-rigidity
kind: theorem
statement: M, N complete finite volume of dimension n ≥ 3: every isomorphism π_1(M) → π_1(N) (preserving cusp groups automatically) is induced by a unique isometry; so vol, length spectrum and trace field are topological invariants; Out(π_1M) = Isom(M) finite.
as-functor: M ↦ π_1(M) is fully faithful on isometries and outer isomorphisms.
why: n ≥ 3: truth, Teichmüller space of Σ_g has dimension 6g−6; finite volume: truth
origin: native
compute: Compare canonical decompositions.
engines: SnapPy: is_isometric_to (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py)
formal: new (Mostow–Prasad)
needs: hyperbolic-manifolds.to-riemannian topological-manifolds.fundamental-group
test: Homeomorphic finite volume hyperbolic 3-manifolds have equal volume. not: equal volume implies isometric.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-manifolds.volume
kind: method
statement: n = 3: vol M = ΣD(z_i), D Bloch–Wigner dilogarithm; Chern–Simons invariant; complex volume vol+i·cs in ℂ/iπ²ℤ for cusped M; even n = 2m: vol = (−1)^mχ(M)·vol(S^{2m})/2. Volumes of hyperbolic 3-manifolds: well ordered set of type ω^ω, finite-to-one (Thurston, Jørgensen).
as-functor: Isometry invariant; multiplicative in covers.
why: finite volume: definition; n = 3: the statement on the set of volumes, in even dimension volumes are multiples of one constant
origin: native
compute: Dilogarithm at high precision; intervals.
engines: SnapPy: volume, chern_simons, complex_volume (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/number.py)
formal: new (hyperbolic volume)
needs: hyperbolic-manifolds.ideal-triangulation riemannian-manifolds.gauss-bonnet
test: Figure eight complement: 2.0299 to four decimals. not: volumes in dimension 3 form a discrete set.
from: cap:knots.invariants

### hyperbolic-manifolds.cusps
kind: method
statement: M of finite volume: ends T_i×[0,∞) with T_i a flat (n−1)-manifold, torus or Klein bottle for n = 3; cusp shape = longitude/meridian ∈ ℍ; maximal cusp neighbourhoods; canonical (Epstein–Penner) cell decomposition from equal volume cusps by convex hull of light-like vectors.
as-functor: Cusps ↔ conjugacy classes of maximal parabolic subgroups.
why: finite volume: finitely many cusps
origin: native
compute: Tilt of faces; retriangulate until convex.
engines: SnapPy: num_cusps, cusp_info, cusp_neighborhood, cusp_shape, canonical_retriangulation (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/basic.pyx)
formal: new (thick–thin decomposition)
needs: hyperbolic-manifolds.ideal-triangulation hyperbolic-spaces.horospheres
test: Figure eight: cusp shape 2√3i. not: closed M has a canonical cell decomposition by this construction.
from: cap:hyperbolic-geometry.hyperbolic-models-and-points

### hyperbolic-manifolds.dehn-filling
kind: constructor
statement: M with torus cusp, slope p/q ∈ ℚ∪{∞} for a chosen basis of H_1(T): M(p/q) = M∪(D²×S¹) with pμ+qλ bounding. All but finitely many slopes give hyperbolic manifolds (Thurston), closed if T is the only cusp, at most 10 exceptional ones; |slope length| > 6 suffices (Agol, Lackenby); vol M(s) < vol M.
as-functor: Defined for (M,T,s); not functorial in M alone.
why: coprime p, q: manifold; common factor: orbifold cone angle
origin: native
compute: Deform gluing equations to p log μ+q log λ = 2πi.
engines: SnapPy: dehn_fill, filled_triangulation, short_slopes (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: new (Dehn surgery)
needs: hyperbolic-manifolds.cusps topological-manifolds.with-boundary
test: Figure eight: exceptional slopes 0,±1,±2,±3,±4,∞. not: every filling of a hyperbolic M is hyperbolic.
from: cap:knots.invariants

### hyperbolic-manifolds.arithmetic-invariants
kind: method
statement: Trace field ℚ(tr Γ), number field for finite volume n = 3; invariant trace field ℚ(tr Γ^{(2)}) and invariant quaternion algebra: commensurability invariants; M arithmetic iff the invariant trace field has one complex place, the algebra ramifies at all real places and traces are integral.
as-functor: Invariants of commensurability classes.
why: finite volume, n = 3: field is a number field; n = 2: false for generic Γ
origin: native
compute: Recognize algebraic numbers from precise shapes, then certify.
engines: SnapPy: trace_field_gens, invariant_trace_field_gens, find_field (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/snap/__init__.py)
formal: new (Maclachlan–Reid invariants)
needs: hyperbolic-manifolds.to-riemannian quadratic-spaces.quaternion
test: Figure eight: ℚ(√−3), arithmetic. not: the trace field is a commensurability invariant.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-manifolds.isometry-and-spectrum
kind: method
statement: Isom(M) finite for finite volume; isometry decision by comparing canonical cell decompositions; isometry signature = canonical word of that decomposition; length spectrum: multiset of complex lengths ℓ+iθ of closed geodesics, finite below each bound.
as-functor: Length spectrum: isometry invariant, not complete.
why: finite volume: finiteness
origin: native
compute: Tile by the Dirichlet domain; combinatorial isomorphisms of canonical triangulations.
engines: SnapPy: symmetry_group, is_isometric_to, isometry_signature, length_spectrum, identify (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: new (finite isometry group)
needs: hyperbolic-manifolds.cusps hyperbolic-manifolds.mostow-rigidity hyperbolic-spaces.translation-length
test: Figure eight complement: isometry group dihedral of order 8. not: isospectral implies isometric.
from: cap:hyperbolic-geometry.hyperbolic-isometries
