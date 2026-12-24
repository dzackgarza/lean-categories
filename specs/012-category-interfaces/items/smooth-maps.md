# smooth-maps: Open subsets of real vector spaces and smooth maps
objects: (n,U) with U⊆ℝⁿ open.
morphisms: C^∞ maps U→V. For k∈ℕ∪{∞,ω} the classes C^k (C^0 continuous, C^ω analytic) are composition-closed and give wide subcategories C^ω⊂C^∞⊂…⊂C^1⊂C^0 on the same objects; statements below give the class they need.
kind: both-none
paired-with: none
equality: f=g iff f(x)=g(x) for all x∈U. For maps built from rational numbers, π, exp, sin, | | and composition equality is undecidable; for polynomials with rational or algebraic coefficients on a nonempty open set it is decidable. Values are real numbers given by approximations, with only semi-decidable inequality.
forgets-to: smooth-maps.to-sets, smooth-maps.to-continuous
parallel-routes: smooth→Sets directly and through topological spaces: `cell smooth-maps.sets-triangle` (identity components)

### smooth-maps.map
kind: constructor
statement: f=(f_1,…,f_m):U→V⊆ℝ^m with all partial derivatives of all orders existing and continuous. Composites, identities, restrictions to open subsets, pairs, sums, products and quotients with nonvanishing denominators are again smooth.
as-functor: morphisms of the category; restriction to U'⊆U is composition with the inclusion.
why: none
origin: native
compute: closed expressions with interval evaluation at approximated points.
engines: SymPy: Function Lambda (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/core/function.py) ; Sage: symbolic ring functions (https://github.com/sagemath/sage/blob/10.9/src/sage/calculus/calculus.py)
formal: mathlib ContDiff, ContDiffOn, ContDiff.comp, ContDiff.prodMk, ContDiff.add, ContDiff.mul, ContDiff.div
needs: 001.map 001.compose
test: x↦x/(1+x²) is a map ℝ→ℝ. not: x↦|x| is a map ℝ→ℝ here.
from: none ; survey 1.8, Mathlib.Analysis.Calculus.ContDiff.Defs

### smooth-maps.to-sets
kind: functor
statement: (n,U)↦U, f↦f; faithful. C^∞(U,V)⊆C^0(U,V)⊆Sets(U,V).
as-functor: through smooth-maps.to-continuous or directly.
why: none
origin: native
compute: identity.
engines: none
formal: new
needs: smooth-maps.map
test: |·|:ℝ→ℝ is in C^0 and not in C^1. not: the functor is full.
from: none ; survey 1.8

### smooth-maps.to-continuous
kind: functor
statement: U with the subspace topology, f as a continuous map; C^∞(ℝ,ℝ)→C^0(ℝ,ℝ) is injective with dense image for uniform convergence on compact sets.
as-functor: to topological spaces (082).
why: none
origin: native
compute: identity.
engines: none
formal: mathlib ContDiff.continuous, ContinuousMap.dense_setOfPred_contDiff
needs: smooth-maps.map
test: exp goes to a continuous map. not: a homeomorphism ℝ→ℝ that is smooth has a smooth inverse (x³).
from: api:001-A69 leaf:001-r69 ; survey 1.8

### smooth-maps.sets-triangle
kind: cell
statement: smooth→Top→Sets and smooth→Sets are equal functors.
as-functor: identity components.
why: none
origin: derived smooth-maps.to-continuous 082.forget-to-sets
compute: identity.
engines: none
formal: new equality by definition
needs: smooth-maps.to-sets smooth-maps.to-continuous
test: both send exp to the same function. not: smooth→Top is full.
from: none ; survey 1.8

### smooth-maps.products
kind: universal
statement: U×V⊆ℝ^{n+m} with projections; terminal object ℝ⁰; f:W→U×V is smooth iff its two components are. Pullbacks along open inclusions and along projections U×V→V exist; not all pullbacks do.
as-functor: symmetric monoidal by ×.
why: general pullbacks: the pullback of |x|²:ℝ²∖0→ℝ along 1:ℝ⁰→ℝ would be a circle, which is compact and not isomorphic to an open subset of ℝ (truth).
origin: native
compute: tuples.
engines: none
formal: mathlib contDiff_prod_iff, ContDiff.prodMk, ContDiff.fst, ContDiff.snd ; new for the pullbacks along open inclusions and projections
needs: smooth-maps.map
test: ℝ×ℝ=ℝ². not: smooth-maps.to-sets reflects isomorphisms.
from: none ; survey 1.8

### smooth-maps.derivative
kind: functor
statement: Df:U→Hom(ℝⁿ,ℝ^m), Df(x) the unique linear map with f(x+h)=f(x)+Df(x)h+o(|h|); D(g∘f)(x)=Dg(f(x))∘Df(x). The tangent functor T(U)=U×ℝⁿ, T(f)(x,v)=(f(x),Df(x)v).
as-functor: T is an endofunctor preserving products, with natural transformations T⇒id and 0:id⇒T. For f:ℝ→ℝ, f'=Df(·)(1) defines the ℝ-linear map C^∞(ℝ)→C^∞(ℝ), a derivation.
why: none
origin: native
compute: symbolic rules on closed expressions, or forward evaluation of T(f) at a point.
engines: SymPy: diff Derivative (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/core/function.py)
formal: mathlib fderiv, deriv, HasDerivAt, HasFDerivAt.unique, HasFDerivAt.comp, tangentMap, tangentMap_comp
needs: smooth-maps.map 025.hom-module
test: (sin(x²))'=2x cos(x²). not: (fg)'=f'g'.
from: none ; survey 1.8, Mathlib.Analysis.Calculus.FDeriv.Basic

### smooth-maps.higher-derivatives
kind: method
statement: D^kf:U→Sym^k(ℝⁿ)^*⊗ℝ^m; partial derivatives ∂_i∂_jf=∂_j∂_if. f^{(k)} for n=1; Leibniz (fg)^{(k)}=∑C(k,i)f^{(i)}g^{(k−i)}.
as-functor: k-fold iteration of the derivation; ∂:ℕⁿ acts on C^∞(U).
why: C² for the symmetry: xy(x²−y²)/(x²+y²) has ∂_x∂_yf(0)=1 and ∂_y∂_xf(0)=−1.
origin: native
compute: as smooth-maps.derivative.
engines: SymPy: diff (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/core/function.py)
formal: mathlib iteratedDeriv, ContDiffAt
needs: smooth-maps.derivative
test: d⁴/dx⁴ sin=sin. not: f^{(k)}=0 for some k for every smooth f.
from: none ; survey 1.8

### smooth-maps.exponential-and-trigonometric
kind: constructor
statement: exp:ℝ→ℝ with exp'=exp, exp(0)=1; sin, cos with sin'=cos, cos'=−sin, sin(0)=0, cos(0)=1; π half the least positive period of sin. exp:(ℝ,+)≅(ℝ_{>0},×) with inverse log. sin²+cos²=1; sin(x+y)=sin x cos y+cos x sin y.
as-functor: points of C^ω(ℝ,ℝ); unique solutions of these initial value problems.
why: none
origin: native
compute: power series with error bounds; values as real numbers by approximations.
engines: SymPy: sin cos (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/trigonometric.py) ; SymPy: exp log (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/exponential.py)
formal: mathlib Real.exp, Real.sin, Real.cos, Real.pi, Real.log, Real.hasDerivAt_exp, Real.hasDerivAt_sin, Real.expOrderIso, Real.sin_periodic, Real.sin_sq_add_cos_sq, Real.sin_add
needs: smooth-maps.derivative 001.approximate-real
test: sin(π/2)=1, cos π=−1. not: exp is surjective onto ℝ.
from: none ; survey 1.8, Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

### smooth-maps.arctangent
kind: constructor
statement: arctan:ℝ→(−π/2,π/2), the inverse of tan restricted to that interval; smooth, increasing, odd, arctan'(x)=1/(1+x²), limits ±π/2 at ±∞. arctan is an isomorphism of ℝ with (−π/2,π/2) in this category.
as-functor: point of C^ω(ℝ,ℝ).
why: none
origin: native
compute: series for |x|<1 and arctan x=π/2−arctan(1/x) for x>0.
engines: SymPy: atan (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/trigonometric.py)
formal: mathlib Real.arctan, Real.hasDerivAt_arctan, Real.contDiff_arctan
needs: smooth-maps.exponential-and-trigonometric smooth-maps.limit
test: arctan(1)=π/4. not: arctan(tan x)=x for all x in the domain of tan.
from: api:001-A74 leaf:001-r74 ; Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

### smooth-maps.roots-and-absolute-value
kind: constructor
statement: √:ℝ_{≥0}→ℝ_{≥0}, the inverse of squaring on ℝ_{≥0}; continuous, smooth on ℝ_{>0}. |x|=√(x²). Extension of √ by 0 to negative x is a different map ℝ→ℝ. x↦x^a=exp(a log x) on ℝ_{>0}.
as-functor: √ is an order isomorphism of ℝ_{≥0}.
why: x≥0: no real square of −1.
origin: native
compute: Newton iteration to any precision; exact for squares of algebraic numbers.
engines: SymPy: sqrt (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/miscellaneous.py) ; SymPy: Abs (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/complexes.py)
formal: mathlib Real.sqrt (extended by 0 to negative numbers), Real.contDiffAt_sqrt, Real.sqrt_sq_eq_abs, Real.rpow_def_of_pos
needs: smooth-maps.map 001.inverse
test: √(x²)=|x|. not: √ is smooth at 0.
from: none ; survey 1.8, Mathlib.Analysis.SpecialFunctions.Sqrt

### smooth-maps.complex-coordinates
kind: method
statement: On ℂ=ℝ²: re, im:ℂ→ℝ, z=re z+i·im z, conjugation z̄=re z−i im z, |z|=√(z z̄), i with i²=−1. re, im, conjugation are ℝ-linear, conjugation is a ring automorphism, |zw|=|z||w|, |z| is smooth on ℂ∖0.
as-functor: morphisms of this category except | |, which is C^0 on ℂ.
why: none
origin: native
compute: componentwise.
engines: SymPy: re im conjugate Abs (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/functions/elementary/complexes.py)
formal: mathlib Complex, Complex.I, Complex.conjAe, Complex.mul_conj, Complex.norm_mul, ContDiffAt.norm (smoothness of the norm away from 0)
needs: smooth-maps.products smooth-maps.roots-and-absolute-value 001.number-sets
test: |3+4i|=5. not: conjugation is ℂ-linear.
from: api:001-A58 leaf:001-r58 ; Mathlib.Analysis.Complex.Basic

### smooth-maps.limit
kind: method
statement: For f:A→ℝ, A⊆ℝ, and a∈ℝ∪{±∞} a limit point of A: lim_{x→a}f=L iff for every neighbourhood W of L some neighbourhood N of a has f(N∩A∖{a})⊆W. L is unique if it exists. One-sided limits: A∩(a,∞), A∩(−∞,a).
as-functor: linear and multiplicative on the functions with a limit; f=g near a gives equal limits: a map on germs.
why: limit point: otherwise every L qualifies. Existence is a hypothesis: sin(1/x) at 0.
origin: native
compute: not computable for general f; for expressions in exp, log and field operations by comparing growth rates.
engines: SymPy: limit Limit (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/series/limits.py) ; Sage: limit (https://github.com/sagemath/sage/blob/10.9/src/sage/calculus/calculus.py)
formal: mathlib Filter.Tendsto, tendsto_nhds_unique (with nhdsWithin at the punctured set, Filter.atTop and Filter.atBot for the source)
needs: smooth-maps.map 001.extended-reals
test: lim_{x→0}sin(x)/x=1; lim_{x→∞}arctan x=π/2. not: lim_{x→0}|x|/x exists.
from: api:001-A72 leaf:001-r72 ; survey 1.8, Mathlib.Topology.Order.LiminfLimsup

### smooth-maps.integral
kind: method
statement: For f continuous on [a,b]: ∫_a^bf=lim of Riemann sums; ∫_b^a=−∫_a^b; additive in the interval, linear in f, monotone for a≤b. Substitution: ∫_{φ(a)}^{φ(b)}f=∫_a^b(f∘φ)φ'.
as-functor: ∫_a^b:C^0(ℝ)→ℝ a linear map, and a map C^0(ℝ)×ℝ²→ℝ of class C^1 in (a,b).
why: continuity or integrability: 1/x on [0,1] (with any value at 0) has infinite integral.
origin: native
compute: approximation by quadrature with a modulus of continuity; closed form when an elementary antiderivative is found.
engines: SymPy: integrate Integral (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/integrals/integrals.py)
formal: mathlib intervalIntegral, intervalIntegral.integral_symm, intervalIntegral.integral_add_adjacent_intervals, intervalIntegral.integral_mono_on, intervalIntegral.integral_comp_mul_deriv, MeasureTheory.ContinuousOn.hasBoxIntegral (Riemann sums)
needs: smooth-maps.to-continuous smooth-maps.limit
test: ∫_0^πsin=2. not: ∫_a^bfg=∫_a^bf·∫_a^bg.
from: api:001-A70 leaf:001-r70 ; Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

### smooth-maps.fundamental-theorem
kind: theorem
statement: For f∈C^0(I), I an open interval, a∈I: F(x)=∫_a^xf is the unique C^1 function with F'=f, F(a)=0; hence ∫_a^bG'=G(b)−G(a). The set of antiderivatives of f is a torsor under the constants ℝ.
as-functor: 0→ℝ→C^∞(I)→C^∞(I)→0 (constants, derivative) is exact, split by ∫_a.
why: interval: on ℝ∖0 the kernel of the derivative is ℝ² (truth).
origin: native
compute: F by smooth-maps.integral.
engines: none
formal: mathlib intervalIntegral.integral_eq_sub_of_hasDerivAt, intervalIntegral.integral_hasDerivAt_right
needs: smooth-maps.integral smooth-maps.derivative
test: antiderivatives of cos: sin+c. not: every f∈C^∞(ℝ∖0) has antiderivatives differing by one constant.
from: none ; survey 1.8, Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

### smooth-maps.taylor
kind: method
statement: For f of class C^{k+1} on an interval around a: T_a^kf=∑_{i≤k}f^{(i)}(a)(x−a)^i/i!, with f(x)−T_a^kf(x)=f^{(k+1)}(ξ)(x−a)^{k+1}/(k+1)! for some ξ between a and x. The full series map C^∞(ℝ)→ℝ[[t]] is a ring map, compatible with d/dt and with composition of germs fixing the base points.
as-functor: jets: functor on pointed open sets; surjective onto ℝ[[t]] and not injective.
why: none
origin: native
compute: from the derivatives at a.
engines: SymPy: diff (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/core/function.py) ; SymPy: series (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/series/series.py)
formal: mathlib taylorWithinEval, taylor_mean_remainder_lagrange ; new for the map to power series
needs: smooth-maps.higher-derivatives
test: T_0^3 sin=x−x³/6. not: a smooth function with zero Taylor series at 0 vanishes near 0 (exp(−1/x²)).
from: none ; survey 1.8, Mathlib.Analysis.Calculus.Taylor

### smooth-maps.inverse-function
kind: theorem
statement: If Df(a) is invertible for f:U→ℝⁿ, then f restricts to an isomorphism in this category from a neighbourhood of a to a neighbourhood of f(a), and D(f^{-1})(f(x))=Df(x)^{-1}. A bijective f with Df invertible everywhere is an isomorphism.
as-functor: T(f^{-1})=T(f)^{-1}.
why: Df(a) invertible: x³ at 0 is bijective with non-differentiable inverse.
origin: native
compute: Newton iteration on a ball given a Lipschitz bound of Df.
engines: none
formal: mathlib HasStrictFDerivAt.to_localInverse, ContDiffAt.toOpenPartialHomeomorph
needs: smooth-maps.derivative
test: exp is an isomorphism ℝ→ℝ_{>0} and exp is locally invertible on ℂ. not: a locally invertible smooth map is injective (exp on ℂ).
from: none ; survey 1.8

### smooth-maps.extrema
kind: method
statement: If f:U→ℝ has a local extremum at a then Df(a)=0. If Df(a)=0 and D²f(a) is positive definite, a is a strict local minimum. A continuous function on a nonempty compact set attains its minimum.
as-functor: the critical set {Df=0} is preserved by isomorphisms of U.
why: compact nonempty: x on (0,1) and any f on ∅ have no minimum.
origin: native
compute: critical points by solving Df=0 (finite algebraic problem for polynomials with isolated solutions).
engines: SymPy: minimum maximum stationary_points (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/calculus/util.py)
formal: mathlib IsLocalMin.fderiv_eq_zero, IsCompact.exists_isMinOn, isLocalMin_of_deriv_deriv_pos (one variable, not strict) ; new for the positive definite second derivative in several variables
needs: smooth-maps.higher-derivatives
test: x²−2x has minimum −1 at 1. not: Df(a)=0 implies a local extremum (x³).
from: none ; survey 1.8

### smooth-maps.polynomial-maps
kind: functor
statement: ℝ[x_1,…,x_n]→C^∞(ℝⁿ), injective ring map taking formal to analytic partial derivatives; polynomial maps are closed under composition (substitution).
as-functor: from the category of affine spaces with polynomial maps to smooth-maps; faithful, not full.
why: none
origin: native
compute: evaluation; derivative and composition exact.
engines: none
formal: mathlib MvPolynomial.eval, MvPolynomial.pderiv
needs: smooth-maps.derivative
test: x²+1 goes to a map with derivative 2x. not: exp is in the image.
from: none ; survey 1.8
