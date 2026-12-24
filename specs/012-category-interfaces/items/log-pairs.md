# log-pairs: Log pairs and stable pairs
objects: (X,Δ) with X a normal (or demi-normal) variety over a field of characteristic 0, Δ an effective ℚ-divisor (no component in the double locus) with K_X+Δ ℚ-Cartier
morphisms: isomorphisms of pairs; crepant birational morphisms f with K_Y+Δ_Y = f^*(K_X+Δ)
kind: existence
paired-with: polyhedral-fans (toric pairs, all data combinatorial)
equality: of ℚ-divisors; discrepancies are exact rationals
forgets-to: log-pairs.to-varieties
parallel-routes: none


### log-pairs.pair
kind: constructor
statement: (X,Δ) as above; demi-normal: S₂ and at worst double normal crossings in codimension 1; ℚ-Gorenstein index = least m ≥ 1 with ω_X^{[m]}(mΔ) invertible.
as-functor: Groupoid Core and crepant category.
why: S₂, nodes in codimension 1: truth, reflexive theory of ω^{[m]}
origin: native
compute: ω by Ext; test invertibility of reflexive powers.
engines: Macaulay2: isQCartier, canonicalDivisor (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/WeilDivisors/html/index.html)
formal: new (divisors-line-bundles.q-divisor data)
needs: divisors-line-bundles.q-divisor quasicoherent-sheaves.dualizing quasicoherent-sheaves.reflexive
test: ¼(1,1): index 2. not: every normal X is ℚ-Gorenstein (cone over ℙ¹×ℙ² by O(1,1)).
from:  ; spec 007 FR-010 log pairs, demi-normal, ℚ-Gorenstein with index

### log-pairs.to-varieties
kind: functor
statement: (X,Δ) ↦ X.
as-functor: Forgetful functor to demi-normal varieties.
why: none
origin: native
compute: Projection.
engines: none
formal: new (forgetful)
needs: log-pairs.pair algebraic-varieties.variety
test: (ℙ²,½C) ↦ ℙ². not: reflects isomorphisms of pairs.
from:  ; category structure

### log-pairs.discrepancy
kind: method
statement: For f: Y → X birational, Y normal: K_Y+f_*^{-1}Δ = f^*(K_X+Δ)+Σa(E,X,Δ)E over exceptional E; a(D,X,Δ) = −coeff_DΔ for D ⊂ X; depends only on the valuation of E; total discrepancy = inf over E.
as-functor: Function on divisorial valuations of k(X), invariant under crepant maps.
why: none
origin: native
compute: Log resolution, linear solve through the negative definite intersection matrix (surfaces).
engines: Singular: discrepancy (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/reszeta.lib)
formal: new (function on valuations)
needs: log-pairs.pair algebraic-varieties.resolution
test: ¼(1,1): a = −½. not: a(E) ≥ −1 implies finitely many E with a < 0 for lc.
from:  ; spec 007 FR-010 discrepancy, log pullback relation

### log-pairs.singularity-class
kind: decision
statement: Terminal a > 0, canonical a ≥ 0 (exceptional E); klt: a > −1 for all E, including divisors on X (⌊Δ⌋ = 0); plt: a > −1 for exceptional E; lc: a ≥ −1; dlt: closed Z ⊂ X with X∖Z snc and a > −1 for E centred in Z. slc: demi-normal with (X^ν,Δ^ν+D^ν) lc. klt ⇒ plt ⇒ dlt ⇒ lc ⇒ slc.
as-functor: Predicates stable under étale maps; klt, lc decreasing in Δ.
why: log resolution (char 0): decidability on one resolution for klt, lc
origin: native
compute: Finite check on a log resolution.
engines: Singular: discrepancy (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/reszeta.lib); Oscar: has_canonical_singularities, has_terminal_singularities (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/LinearQuotients/docs/src/linear_quotients.md)
formal: new (.discrepancy)
needs: log-pairs.discrepancy
test: Surfaces: klt = quotient singularities; (𝔸²,xy = 0) is dlt, not plt. not: a cone over an elliptic curve is klt.
from:  ; spec 007 FR-010 klt, plt, lc, dlt, slc

### log-pairs.dlt-model
kind: theorem
statement: (Y,Δ_Y) → (X,Δ) proper birational crepant, Y ℚ-factorial, (Y,Δ_Y) dlt, exceptional divisors with a = −1 only; exists for lc (X,Δ); not unique; dual complex of Δ_Y^{=1} is unique up to PL homeomorphism for log resolutions with dlt type.
as-functor: Choice; PL type of the dual complex is a functor on crepant classes.
why: lc: truth, exceptional a < −1 otherwise
origin: native
compute: Surfaces: extract lc centres.
engines: none
formal: new (existence is a theorem input)
needs: log-pairs.singularity-class
test: Cone over E: extract the elliptic curve. not: dlt models are unique for threefolds.
from:  ; spec 007 dlt model; FOUNDATIONS Def. 62.4

### log-pairs.adjunction
kind: method
statement: (K_X+S+B)|_{S^ν} = K_{S^ν}+Diff(B); inversion of adjunction: (X,S+B) plt near S iff (S^ν,Diff) klt, lc iff lc; coefficients 1−1/m+Σr_ib_i/m.
as-functor: Residue functor from pairs with reduced component to lower dimension.
why: S reduced component of Δ, normalized: truth of the formula
origin: native
compute: Different at codimension two quotient points.
engines: none
formal: new (theorem input)
needs: log-pairs.singularity-class
test: Ruling of the quadric cone: Diff = ½[vertex]. not: Diff = 0 for every normal S.
from:  ; pair theory

### log-pairs.stable-pair
kind: decision
statement: (X,Δ) projective, connected, slc, K_X+Δ ample; volume (K_X+Δ)^n; finite automorphism group; canonical model Proj ⊕H⁰(⌊m(K+Δ)⌋) of an lc pair of general type.
as-functor: Full subgroupoid of pairs; bounded for fixed (n, coefficients, volume).
why: K+Δ ample: truth, finiteness of Aut (ℙ² fails)
origin: native
compute: Ampleness by Nakai or on toric models.
engines: Macaulay2: isVeryAmple (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/WeilDivisors/html/index.html)
formal: new (.singularity-class and ampleness)
needs: log-pairs.singularity-class divisors-line-bundles.positivity
test: (ℙ²,cΣL_i), 4 general lines, c > 3/4. not: (ℙ²,Δ) with deg Δ = 3 is stable.
from:  ; spec 007 FR-011 stable pair

### log-pairs.stable-family
kind: constructor
statement: f: X → T flat, projective, fibres stable pairs, Δ a relative Mumford divisor, and ω_{X/T}^{[m]}(mΔ) flat with formation commuting with every base change T' → T for all m with mΔ integral (Kollár); volume locally constant.
as-functor: Contravariant pseudofunctor in T by base change.
why: Kollár's condition: truth, the cone over the rational normal quartic smooths flatly to ℙ² (K² = 9) and to a quartic scroll (K² = 8)
origin: native
compute: Fibrewise check of reflexive powers over reduced T; valuative over curves.
engines: none
formal: new (.stable-pair in families)
needs: log-pairs.stable-pair 037.flat 037.proper divisors-line-bundles.reflexive-power
test: ℙ(1,1,4) smoothed to ℙ², with boundary making K+Δ ample. not: the ℚ-Gorenstein condition is automatic for flat families of slc surfaces.
from:  ; spec 007 FR-011 stable family, Kollár's condition on reflexive powers

### log-pairs.ksba-moduli
kind: constructor
statement: For a coefficient vector b=(b_1,…,b_r), 0<b_i≤1 rational, n≥1 and v>0 rational: SP(n,b,v)(T) = groupoid of families over T of stable pairs (X, Σb_iD_i) with fibres of dimension n and volume v; the divisors D_i are marked, and isomorphisms carry D_i to D_i'. fppf stack by descent of the ample ω^{[m]}(mΔ); separated, proper DM stack of finite type in characteristic 0 with projective coarse space.
as-functor: Pseudofunctor; fibred category over (Schemes/k)_fppf.
why: char 0: truth known there; n, b, v fixed: they are constant in connected families, and they are needed for boundedness (truth)
origin: native
compute: Combinatorial for toric pairs through secondary fans.
engines: none
formal: new (stack condition from descent; properness as theorem input)
needs: log-pairs.stable-family algebraic-stacks.stack point-configurations.secondary-fan
test: n = 1, r = 1, b = 1, v = 1: the disjoint union of M̄_{0,3}/S_3 and M̄_{1,1}. not: SP is smooth.
from:  ; spec 007 FR-012 KSBA moduli fibred category, stack condition

### log-pairs.coble-instance
kind: decision
statement: Predicate on a stable pair (S̄,Δ): S̄ has one ¼(1,1) point p and otherwise ADE or smooth points, 2K_{S̄} ~ 0, and on the minimal resolution at p, π: S → S̄, the exceptional curve C satisfies C² = −4, 2K_S+C ~ 0, K_S = π^*K_{S̄}−½C; Δ = εR for an ample divisor R, 0 < ε ≪ 1.
as-functor: Full subgroupoid of log-pairs.stable-pair objects.
why: none
origin: derived log-pairs.stable-pair algebraic-surfaces.coble-surface
compute: Local index and self-intersection on S.
engines: none
formal: new (instance)
needs: log-pairs.stable-pair algebraic-surfaces.coble-surface
test: Contraction of −2K_S for the blow-up at 10 nodes of a rational sextic. not: C is a curve on S̄.
from:  ; spec 007 FR-013 Coble instance as predicate on stable pairs

### log-pairs.lc-threshold
kind: method
statement: For (X,Δ) lc and D ≥ 0 a nonzero ℚ-Cartier divisor: lct(X,Δ;D) = sup{t: (X,Δ+tD) lc}; multiplier ideal; log canonical centres; minimal model program steps for surfaces: contraction of K+Δ-negative extremal curves, Zariski decomposition D = P+N.
as-functor: Numerical invariants of (X,Δ,D); Zariski decomposition is unique for pseudoeffective D on a surface.
why: surface for Zariski decomposition: truth, fails in dimension 3
origin: native
compute: Log resolution data; quadratic programming on NS.
engines: Macaulay2: lct (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/BernsteinSato/html/index.html)
formal: new (.discrepancy)
needs: log-pairs.singularity-class algebraic-surfaces.neron-severi
test: lct(𝔸²,y² = x³) = 5/6. not: lct(X;D) = 1 for every reduced D.
from:  ; pair theory
