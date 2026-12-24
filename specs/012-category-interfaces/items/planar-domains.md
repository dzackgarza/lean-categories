# planar-domains: Planar domains and conformal maps
objects: Domains Ω ⊂ C (connected open sets), with chosen smooth parametrized boundary curves when numerical maps are computed.
morphisms: Holomorphic maps; isomorphisms are biholomorphic (conformal) maps.
kind: existence
paired-with: simply connected domain with a base point z_0 and a tangent direction, where the Riemann map is unique
equality: Equality of domains as subsets; equality of maps as functions.
forgets-to: smooth-maps.map
parallel-routes: map to the disc through different intermediate domains: cell planar-domains.riemann-map (uniqueness after normalisation at z_0)

### planar-domains.riemann-map
kind: universal
statement: For Ω simply connected, Ω ≠ ∅, Ω ≠ C, and z_0 ∈ Ω there is a unique biholomorphic φ : Ω → 𝔻 with φ(z_0) = 0 and φ'(z_0) > 0; for Ω bounded by n ≥ 2 disjoint Jordan curves the Ahlfors map at z_0 is an n-sheeted branched cover Ω → 𝔻.
as-functor: Pointed simply connected proper domains with direction and conformal maps form a contractible groupoid: one object up to unique isomorphism.
why: simply connected and proper for existence, base point with direction for uniqueness
origin: native
compute: Szegő kernel through the Kerzman–Stein integral equation, Nyström method
engines: Sage: sage.calculus.riemann Riemann_Map (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.calculus.riemann Riemann_Map.{riemann_map, get_szego, get_theta_points, compute_on_grid}
formal: new Riemann mapping theorem and Ahlfors map (Mathlib has the Schwarz lemma Complex.dist_le_dist_of_mapsTo_ball for uniqueness and ConformalAt for conformality at one point, antiholomorphic maps included)
needs: smooth-maps.complex-coordinates
test: the upper half-plane is conformal to the disc by (z−i)/(z+i); not: C is conformal to the disc.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.riemann *

### planar-domains.inverse-riemann-map
kind: method
statement: The inverse 𝔻 → Ω, computed from boundary correspondence by Cauchy's formula; Schwarz–Christoffel formula for polygons; extension to a homeomorphism of closures iff ∂Ω is a Jordan curve, Ω bounded (Carathéodory).
as-functor: Inverse in the groupoid of conformal maps.
why: Jordan boundary for the homeomorphic extension
origin: native
compute: Cauchy integral on boundary samples
engines: Sage: sage.calculus.riemann Riemann_Map.inverse_riemann_map (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: new
needs: planar-domains.riemann-map
test: w ↦ i(1+w)/(1−w) inverts the half-plane map; not: every conformal map of a simply connected domain extends to a homeomorphism of closures.
from: cap:calculus.documented-operations

### planar-domains.automorphisms
kind: method
statement: Automorphisms of the disc e^{iθ}(z−a)/(1−āz), the half-plane PSL_2(R), the sphere PGL_2(C), the plane az+b; Schwarz lemma; hyperbolic metric.
as-functor: Stabilizers and orbits of the groupoid of simply connected surfaces (uniformization: sphere, plane, disc).
why: classification for simply connected Riemann surfaces
origin: native
compute: Möbius matrices
engines: Sage: sage.calculus.riemann {analytic_boundary, analytic_interior, cauchy_kernel} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus)
formal: mathlib UpperHalfPlane | mathlib Complex.dist_le_dist_of_mapsTo_ball
needs: planar-domains.riemann-map
test: the automorphism group of the disc acts transitively on points; not: it acts transitively on ordered pairs of distinct points.
from: cap:calculus.documented-operations
