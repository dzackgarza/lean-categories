# integral-transforms: Integral transforms and Fourier analysis
objects: Locally compact abelian groups G with a chosen Haar measure and function spaces on them; the cases used are Z/n, Z^d, R^d, the circle, R_{>0} (Mellin), and finite nonabelian groups through their representations.
morphisms: Continuous homomorphisms (pullback and integration along fibres); translations and modulations.
kind: chosen
paired-with: the group without measure; normalization of the transform is a choice of dual measure
equality: Equality of functions almost everywhere for L^p, pointwise for continuous functions, equality of vectors for finite G.
forgets-to: vector-spaces-k.as-modules
parallel-routes: none (the convolution theorem is part of integral-transforms.fourier-transform)

### integral-transforms.pontryagin-dual
kind: functor
statement: Ĝ = Hom(G,U(1)) with compact-open topology; G ≅ Ĝ̂ naturally; Z/n self-dual after choice of a primitive nth root of unity, dual of Z the circle, R self-dual after choice of a nontrivial character.
as-functor: Contravariant equivalence of locally compact abelian groups with themselves; exact on strict exact sequences.
why: finite G over any field containing enough roots of unity gives the algebraic version
origin: native
compute: tables of characters for finite groups
engines: none
formal: mathlib PontryaginDual, PontryaginDual.map (contravariant functor), AddChar.zmodAddEquiv (Z/n self-dual), AddChar.doubleDualEquiv (double dual of a finite group) ; new for G ≅ double dual for locally compact G and the duals of Z and R
needs: 010.product
test: the dual of R/Z is Z; not: a finite abelian group is canonically isomorphic to its dual.
from: none

### integral-transforms.fourier-transform
kind: functor
statement: f̂(χ) = ∫_G f(x) χ̄(x) dx on L¹(G), unitary extension to L²(G) for dual measures, inversion f(x) = ∫ f̂(χ)χ(x)dχ when f̂ ∈ L¹; exchanges translation and modulation, derivative and multiplication, convolution and product.
as-functor: Natural isomorphism L²(G) → L²(Ĝ) for isomorphisms of G; algebra homomorphism (L¹,∗) → (C_0(Ĝ),·).
why: L¹ for the integral, L² by density; for finite G everything is a finite sum
origin: native
compute: table and residue methods; quadrature
engines: none
formal: mathlib VectorFourier.fourierIntegral, MeasureTheory.Integrable.fourierInv_fourier_eq (inversion at points of continuity), MeasureTheory.Lp.norm_fourier_eq (Plancherel), Real.fourier_mul_convolution_eq (these three on finite-dimensional real inner product spaces), ZMod.dft, ZMod.dft_dft (Z/n) ; new for a general locally compact abelian group with dual measures
needs: integral-transforms.pontryagin-dual smooth-maps.integral
test: e^{−πx²} is its own transform for the kernel e^{−2πixy}; not: f̂ ∈ L¹(R) for every f ∈ L¹(R).
from: none

### integral-transforms.discrete-fourier-transform
kind: method
statement: For Z/n and a primitive nth root of unity ω in a commutative ring where n is invertible and ω−powers differ by units: X_k = Σ x_j ω^{jk}, inverse with ω^{−1} and 1/n; circulant matrices are diagonalized; cosine and sine variants; transforms with values of characters of finite groups.
as-functor: Ring isomorphism R[x]/(x^n−1) ≅ R^n (evaluation at the powers of ω).
why: n finite; existence of ω with the Vandermonde matrix invertible
origin: native
compute: fast algorithms Cooley–Tukey, Bluestein, number-theoretic transform; O(n log n) operations
engines: Sage: sage.calculus.transforms.dft IndexedSequence.{dft, idft, dct, dst, fft, ifft, convolution, convolution_periodic} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus/transforms), sage.calculus.transforms.fft {FastFourierTransform, FourierTransform_real, FourierTransform_complex}
formal: mathlib ZMod.dft, ZMod.dft_dft (complex values) ; new for a general ring and the variants
needs: 022.quotient 010.product
test: for n = 2 the matrix is [1,1;1,−1]; not: the transform over F_p of length p is invertible.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.transforms.dft * calculus.transforms.fft *

### integral-transforms.convolution
kind: method
statement: (f∗g)(x) = ∫ f(y)g(x−y)dy; periodic convolution on Z/n and linear convolution of sequences; commutative, associative, δ_0 the unit for discrete groups; subset and Walsh–Hadamard convolutions as other finite monoids.
as-functor: Pushforward along G×G → G; group algebra of a finite group is the convolution algebra.
why: finite or integrable functions; L¹∗L^p ⊆ L^p
origin: native
compute: transform, multiply, invert
engines: Sage: sage.functions.piecewise PiecewiseFunction.EvaluationMethods.convolution (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib MeasureTheory.convolution, MeasureTheory.convolution_flip, MeasureTheory.convolution_assoc (with integrability hypotheses), MonoidAlgebra (finitely supported functions on a monoid, δ at the unit is 1) ; new for the subset and Walsh–Hadamard convolutions as named instances
needs: integral-transforms.fourier-transform
test: the convolution of two indicators of [0,1] is the tent function on [0,2]; not: L¹(R) has a unit for convolution.
from: cap:functions.symbolic-and-special

### integral-transforms.fourier-series
kind: method
statement: Coefficients c_n = (1/T)∫ f(x)e^{−2πinx/T}dx of a T-periodic function, real form with cosine and sine coefficients, partial sums, Parseval; convergence at points of Dini or bounded variation to the mean of the one-sided limits.
as-functor: Isomorphism L²(R/TZ) ≅ ℓ²(Z); natural for translations.
why: pointwise convergence fails for some continuous functions; L² convergence always holds
origin: native
compute: integrate each piece
engines: Sage: sage.functions.piecewise PiecewiseFunction.EvaluationMethods.{fourier_series_cosine_coefficient, fourier_series_sine_coefficient, fourier_series_partial_sum} (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: mathlib AddCircle.fourierCoeff | mathlib AddCircle.fourierBasis | mathlib AddCircle.hasSum_fourier_series_L2
needs: integral-transforms.fourier-transform
test: a square wave converges to its midpoint at a jump; not: the Fourier series of every continuous function converges everywhere.
from: cap:functions.symbolic-and-special

### integral-transforms.laplace
kind: method
statement: L[f](s) = ∫_0^∞ f(t)e^{−st}dt on the half-plane of convergence; derivative rule L[f'] = sL[f] − f(0), shift, convolution on [0,∞) to product; inverse by the Bromwich integral or residues.
as-functor: Algebra homomorphism from (locally integrable functions of exponential order, ∗) to holomorphic functions on half-planes; injective up to null sets (Lerch).
why: exponential order gives a nonempty half-plane
origin: native
compute: table plus partial fractions
engines: Sage: sage.calculus.calculus {laplace, inverse_laplace} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus), sage.symbolic.expression Expression.{laplace, inverse_laplace} (https://github.com/sagemath/sage/tree/10.9/src/sage/symbolic), sage.functions.piecewise PiecewiseFunction.EvaluationMethods.laplace (https://github.com/sagemath/sage/tree/10.9/src/sage/functions)
formal: new
needs: integral-transforms.convolution
test: L[t^n](s) = n!/s^{n+1} for Re s > 0; not: e^{t²} has a Laplace transform.
from: cap:calculus.documented-operations cap:functions.symbolic-and-special

### integral-transforms.mellin
kind: method
statement: M[f](s) = ∫_0^∞ f(t)t^{s−1}dt on a strip: the Fourier transform on the multiplicative group R_{>0}; inversion along a vertical line; poles of the continuation correspond to asymptotic terms of f at 0 and ∞; Hankel transform with Bessel kernel.
as-functor: Transport of the Fourier transform along exp : R ≅ R_{>0}.
why: a strip a < Re s < b fixed by growth at 0 and ∞; the same formula on different strips has different inverses
origin: native
compute: gamma factor tables
engines: none
formal: mathlib mellin, HasMellin, mellinInv, mellinInv_mellin_eq (inversion along a vertical line) ; new for poles of the continuation from asymptotic terms and for the Hankel transform
needs: integral-transforms.fourier-transform special-functions.gamma-function
test: M[e^{−t}](s) = Γ(s); not: a nonzero constant function has a Mellin transform on some strip.
from: none

### integral-transforms.wavelet-transform
kind: method
statement: Multilevel decomposition of a vector of length 2^k by an orthogonal filter pair (Haar, Daubechies, B-spline biorthogonal): averages and details at each scale, exact inverse.
as-functor: Multiresolution: orthogonal direct sum V_k = V_0 ⊕ W_0 ⊕ … ⊕ W_{k−1}; the transform is a change of basis; for biorthogonal filters the sum is direct but not orthogonal.
why: finite length a power of two; the quadrature mirror condition on filters gives invertibility
origin: native
compute: filter bank in O(n) operations
engines: Sage: sage.calculus.transforms.dwt {WaveletTransform, DiscreteWaveletTransform} (https://github.com/sagemath/sage/tree/10.9/src/sage/calculus/transforms), sage.calculus.transforms.dwt DiscreteWaveletTransform.{forward_transform, backward_transform}, sage.calculus.transforms.dft IndexedSequence.{dwt, idwt}
formal: new
needs: vector-spaces-k.as-modules
test: one Haar step sends (a,b) to ((a+b)/√2,(a−b)/√2); not: the wavelet transform commutes with all cyclic shifts.
from: cap:calculus.documented-operations; Sage names of the same operation: calculus.transforms.dwt *
