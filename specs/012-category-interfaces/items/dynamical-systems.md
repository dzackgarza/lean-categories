# dynamical-systems: Dynamical systems on sets
objects: Pairs (X,f) with f: X → X; finite when X is finite, invertible when f is a bijection; topological or measurable structure may be added.
morphisms: Maps h: X → Y with h∘f = g∘h.
kind: existence
paired-with: a cycle decomposition with chosen base points
equality: Equality of (X,f); conjugacy is a separate decision.
forgets-to: 001.map
parallel-routes: none

### dynamical-systems.system
kind: constructor
statement: A set with a self-map; evolution, iterates f^n, inverse evolution, forward orbit, action of the monoid ℕ; catalogue examples: permutations, bulgarian solitaire, Striker sweep, promotion and rowmotion.
as-functor: Category of ℕ-sets; limits and colimits computed on sets.
why: no finiteness
origin: native
compute: iterate
engines: Sage: sage.dynamics.finite_dynamical_system {DiscreteDynamicalSystem, FiniteDynamicalSystem, InvertibleDiscreteDynamicalSystem, InvertibleFiniteDynamicalSystem} (https://github.com/sagemath/sage/tree/10.9/src/sage/dynamics), sage.dynamics.finite_dynamical_system DiscreteDynamicalSystem.{evolution, evolution_power, orbit}
formal: mathlib Function.Semiconj, Function.Commute (morphisms and commuting maps ; the iterate is Nat.iterate) ; new for the bundled object
needs: 001.map
test: f^{m+n} = f^m∘f^n; not: a semiconjugacy maps orbits bijectively.
from: cap:dynamics.finite-dynamical-systems; Sage names of the same operation: dynamics.finite_dynamical_system * dynamics.finite_dynamical_system_catalog *

### dynamical-systems.periodic-points
kind: method
statement: Fixed points, periodic points with exact period, preperiod and tail, cycles, orbit lengths, limit set ∩f^n(X), order of a bijection; dynamical zeta function counting fixed points.
as-functor: Fix(f^n) is a finite limit, functorial.
why: finite X: every point is preperiodic; for infinite X existence may be undecidable
origin: native
compute: Brent or Floyd cycle finding
engines: Sage: sage.dynamics.finite_dynamical_system FiniteDynamicalSystem.cycles (https://github.com/sagemath/sage/tree/10.9/src/sage/dynamics), sage.dynamics.finite_dynamical_system InvertibleFiniteDynamicalSystem.{orbits, orbit_lengths}
formal: mathlib Function.IsPeriodicPt, Function.minimalPeriod, Function.periodicPts, Function.periodicOrbit ; new for preperiod, limit set and zeta function
needs: dynamical-systems.system
test: on a finite set some iterate is idempotent; not: every point of a finite system is periodic.
from: cap:dynamics.finite-dynamical-systems

### dynamical-systems.homomesy
kind: decision
statement: A statistic s: X → k is c-mesic when its average on every orbit is c; invariants are functions with s∘f = s.
as-functor: Linear in s; orbit average is a projection onto invariants.
why: finite orbits and characteristic 0 for averages
origin: native
compute: sum on each orbit
engines: Sage: sage.dynamics.finite_dynamical_system DiscreteDynamicalSystem.is_homomesic (https://github.com/sagemath/sage/tree/10.9/src/sage/dynamics), sage.dynamics.finite_dynamical_system FiniteDynamicalSystem.is_invariant
formal: mathlib birkhoffAverage, birkhoffAverage_of_comp_eq (invariant functions) ; new for homomesy
needs: dynamical-systems.periodic-points
test: rowmotion on order ideals of [a]×[b] is homomesic for cardinality with average ab/2; not: each invariant is homomesic.
from: cap:dynamics.finite-dynamical-systems

### dynamical-systems.topological
kind: method
statement: For X a compact metric space and f continuous: topological entropy, ω-limit sets, Lyapunov functions; for nonempty subshifts of finite type entropy is the logarithm of the spectral radius of the transition matrix.
as-functor: Entropy is a conjugacy invariant, monotone under factor maps.
why: compactness for finiteness of covers
origin: native
compute: spectral radius for shifts of finite type
engines: none
formal: mathlib Dynamics.coverEntropy, Dynamics.netEntropyEntourage, omegaLimit ; new for Lyapunov functions and the entropy of subshifts of finite type
needs: dynamical-systems.system
test: the full shift on k symbols has entropy log k; not: equal entropy implies conjugacy.
from: none

### dynamical-systems.conjugacy
kind: decision
statement: (X,f) ≅ (Y,g) iff there is a bijection h with hf = gh. For bijections f, g of arbitrary sets: iff for every n ∈ {1,2,…,∞} the sets of orbits of length n are equipotent; Aut(X,f) = Π_n (C_n ≀ Sym(orbits of length n)), C_∞ = ℤ, unrestricted wreath products. For finite X: iff the multisets of components agree, a component being a cyclic word of rooted trees.
as-functor: Isomorphism in ℕ-sets; Aut on Core.
why: bijective: a fixed point with two preimages and a chain of length two have the same periodic points; choice of a point in every orbit for infinitely many orbits
origin: native
compute: Finite X: canonical forms of rooted trees and least rotation of the cyclic word, linear time.
engines: GAP: RepresentativeAction (https://docs.gap-system.org/doc/ref/chap41.html), CycleStructurePerm (https://docs.gap-system.org/doc/ref/chap42.html)
formal: mathlib Equiv.Perm.isConj_iff_cycleType_eq (finite sets) ; new for infinite sets and the automorphism group
needs: dynamical-systems.periodic-points
test: a set with 3 elements has 7 self-maps up to conjugacy. not: two self-maps of a finite set with equal numbers of points of each period are conjugate.
from: none ; Mathlib/GroupTheory/Perm/Cycle/Type.lean

### dynamical-systems.cellular-automata
kind: constructor
statement: A set A of states, d ≥ 1, a finite N ⊂ ℤ^d and a local rule ρ: A^N → A give F: A^{ℤ^d} → A^{ℤ^d}, F(c)(x) = ρ((c(x+n))_{n∈N}), and the system (A^{ℤ^d},F); F commutes with all translations. For finite A these are exactly the continuous translation-equivariant self-maps for the product topology (Curtis–Hedlund–Lyndon), and an injective F is bijective. Elementary: d = 1, A = {0,1}, N = {−1,0,1}, rule number Σ_b ρ(b)2^b in 0..255 with b = 4c(x−1)+2c(x)+c(x+1). Graftal lace: the state of a node is the set of edges ⊆ {−1,0,1} to the next row, given by (r_7,…,r_0) ∈ {0,…,7}^8 applied to the set of edges that arrive.
as-functor: A map h: A → A' with ρ'∘h^N = h∘ρ gives the morphism c ↦ h∘c of systems; functor from local rules with fixed N to dynamical-systems.
why: finite N: F is evaluated from finitely many states, and without it the map that sends 0 to 0 and every other configuration to the constant 1 is translation-equivariant and not continuous; finite A for the two theorems: on ℕ^ℤ the injective map c ↦ c+1 is not surjective
origin: native
compute: finite A and a configuration that is constant outside a finite set: such configurations are preserved, each step is finite; injectivity and surjectivity are decidable for d = 1 and undecidable for d ≥ 2 (Kari)
engines: Sage: ElementaryCellularAutomata.evolve (https://github.com/sagemath/sage/blob/10.9/src/sage/dynamics/cellular_automata/elementary.py), GraftalLaceCellularAutomata.evolve (https://github.com/sagemath/sage/blob/10.9/src/sage/dynamics/cellular_automata/glca.py)
formal: new from Mathlib Nat.iterate and the product topology
needs: dynamical-systems.system 001.map
test: rule 90 started from a single 1 has at time n the row binom(n,j) mod 2 at the places 2j−n. not: every elementary rule is surjective (rule 0).
from: m:tail-misc:cellular_automata

### dynamical-systems.julia-and-mandelbrot
kind: constructor
statement: For f ∈ ℂ[z] of degree d ≥ 2: the filled Julia set K(f) = {z : (f^n(z))_n bounded} is compact, nonempty, f^{-1}(K) = K, and J(f) = ∂K(f); for a rational map J is the complement of the largest open set where the iterates form a normal family. For f_c = z²+c: M = {c : 0 ∈ K(f_c)} = {c : K(f_c) connected}, a compact connected subset of |c| ≤ 2 (Douady–Hubbard); an orbit with |f_c^n(0)| > 2 is unbounded. Escape time of c: least n with |f_c^n(0)| > 2, or ∞. Φ: ℂ∖M → ℂ∖D̄, the conformal bijection with Φ(c)/c → 1 at ∞; the external ray of angle θ ∈ ℝ/ℤ is Φ^{-1}({re^{2πiθ} : r > 1}).
as-functor: f ↦ (K(f),f) is a functor on polynomials with affine conjugations: h∘f = g∘h gives h(K(f)) = K(g).
why: degree ≥ 2: for z+1 no orbit is bounded and K is empty; the bound 2 is sharp, c = −2 lies in M
origin: native
compute: c ∉ M and z ∉ K(f_c) are confirmed after finitely many steps by enclosures, for c, z given by enclosures; a bound on the number of steps never confirms membership; points of external rays by Newton iteration to a stated error
engines: Sage: mandelbrot_plot, external_ray, julia_plot (https://github.com/sagemath/sage/blob/10.9/src/sage/dynamics/complex_dynamics/mandel_julia.py)
formal: new
needs: dynamical-systems.system effective-reals.arithmetic real-enclosures.arithmetic
test: K(z²) is the closed unit disc and J(z²−2) = [−2,2]. not: 1/2 ∈ M.
from: m:tail-misc:mandel_julia

### dynamical-systems.kneading-sequence
kind: map
statement: For θ ∈ ℝ/ℤ the points θ/2 and (θ+1)/2 cut the circle into two open arcs; the arc that contains θ (for θ ≠ 0) has label 1, the other label 0, and the two cut points label *. The kneading sequence of θ is the sequence (ν_n)_{n≥1} of labels of 2^{n−1}θ. θ is periodic under doubling iff θ ∈ ℚ/ℤ has odd denominator; then ν is periodic, * stands exactly at the multiples of the exact period p of θ, and the word ν_1…ν_p determines ν; for θ = 0 it is the word *.
as-functor: Map from the circle to sequences in {0,1,*}; complex conjugation θ ↦ −θ preserves it, so it is a map on ℝ/ℤ modulo ±1.
why: odd denominator for the finite word: 1/4 ↦ 1/2 ↦ 0 is not periodic, its sequence has no *
origin: native
compute: θ ∈ ℚ/ℤ: exact comparison of rationals until * or a repetition; for an irrational θ given by a Cauchy name each label with 2^{n−1}θ off the cut points
engines: Sage: kneading_sequence (https://github.com/sagemath/sage/blob/10.9/src/sage/dynamics/complex_dynamics/mandel_julia.py), for odd denominators
formal: new
needs: dynamical-systems.system dynamical-systems.periodic-points
test: 1/3 ↦ 1*, 1/5 ↦ 110*. not: the sequence determines θ (1/3 and 2/3 have the same).
from: m:tail-misc:kneading_sequence
