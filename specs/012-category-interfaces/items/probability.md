# probability: Probability spaces and random variables
objects: Probability spaces (Ω,𝓕,P); a random variable is a measurable map X: Ω → E to a measurable space, real-valued by default; the discrete case is a function p: S → [0,1] with Σp = 1.
morphisms: Measure preserving maps modulo almost sure equality; Markov kernels for the stochastic version.
kind: existence
paired-with: a sampler with a generator state is chosen data and not part of the measure
equality: Almost sure equality of random variables; equality in distribution is weaker.
forgets-to: none
parallel-routes: none

### probability.random-variable
kind: constructor
statement: Probability space from a mass function, law of X as pushforward P∘X^{-1}, joint law, independence, conditional probability P(A|B) for P(B) > 0, conditional expectation given a σ-algebra; events and their probability.
as-functor: Giry functor: pushforward of measures.
why: the discrete form allows countable support; the measure form needs σ-additivity
origin: native
compute: finite sums for finite support
engines: Sage: sage.probability.random_variable {DiscreteProbabilitySpace, DiscreteRandomVariable} (https://github.com/sagemath/sage/tree/10.9/src/sage/probability), sage.probability.random_variable DiscreteRandomVariable.function; Macaulay2: discreteProbabilityDistribution (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Probability.m2), probability
formal: mathlib MeasureTheory.IsProbabilityMeasure | mathlib PMF.toMeasure | mathlib MeasureTheory.Measure.map, ProbabilityTheory.HasLaw (law of X) | mathlib ProbabilityTheory.IndepFun | mathlib ProbabilityTheory.cond (P(A|B)) | mathlib MeasureTheory.condExp
needs: 001.map
test: the law of a constant is a point mass; not: equality in distribution implies equality almost surely.
from: cap:probability.distributions; Sage names of the same operation: probability.random_variable *

### probability.moments
kind: method
statement: Expectation, variance, standard deviation, higher and central moments, covariance and correlation of two variables, translation statistics under a group action, moment and cumulant generating functions, characteristic function.
as-functor: Expectation is linear on L¹ and natural for measure preserving maps.
why: existence requires integrability: L¹ for the mean, L² for variance; correlation needs non-zero variances
origin: native
compute: exact finite sums; quadrature otherwise
engines: Sage: sage.probability.random_variable DiscreteRandomVariable.{expectation, variance, standard_deviation, covariance, correlation, translation_expectation} (https://github.com/sagemath/sage/tree/10.9/src/sage/probability)
formal: mathlib ProbabilityTheory.moment, ProbabilityTheory.centralMoment | mathlib ProbabilityTheory.variance | mathlib ProbabilityTheory.covariance | mathlib ProbabilityTheory.mgf, ProbabilityTheory.cgf | mathlib MeasureTheory.charFun | new for the correlation and the statistics under a group action
needs: probability.random-variable
test: E(X+Y) = E(X)+E(Y) without independence; not: zero covariance implies independence.
from: cap:probability.distributions

### probability.entropy
kind: method
statement: H(X) = −Σp log p, conditional entropy, relative entropy D(P‖Q), mutual information; base of the logarithm as a parameter.
as-functor: D decreases under kernels; H additive for independent pairs.
why: H can be infinite for countable support
origin: native
compute: sums over support
engines: Sage: sage.probability.random_variable DiscreteProbabilitySpace.entropy (https://github.com/sagemath/sage/tree/10.9/src/sage/probability)
formal: mathlib InformationTheory.klDiv (relative entropy), Real.negMulLog (the function −x log x), Real.binEntropy (two outcomes) ; new for H(X), conditional entropy, mutual information and the base
needs: probability.random-variable
test: uniform law on n points has entropy log n; not: relative entropy is symmetric.
from: cap:probability.distributions

### probability.distributions
kind: constructor
statement: Named families: uniform, Bernoulli, binomial, geometric, Poisson, hypergeometric, normal, bivariate normal, lognormal, exponential, exppow, gamma, beta, χ², t, F, Cauchy, Laplace, Rayleigh, Pareto, Weibull; uniform law on spheres.
as-functor: Maps from parameter spaces to probability measures.
why: parameter constraints such as σ > 0
origin: native
compute: densities by special functions
engines: Sage: sage.probability.probability_distribution {RealDistribution, SphericalDistribution, GeneralDiscreteDistribution} (https://github.com/sagemath/sage/tree/10.9/src/sage/probability), sage.probability.probability_distribution RealDistribution.set_distribution; Macaulay2: normalDistribution (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Probability.m2), binomialDistribution, poissonDistribution
formal: mathlib ProbabilityTheory.gaussianReal | mathlib ProbabilityTheory.poissonMeasure | mathlib ProbabilityTheory.expMeasure | mathlib ProbabilityTheory.gammaMeasure | mathlib ProbabilityTheory.binomial
needs: probability.random-variable
test: the sum of independent Poisson(a), Poisson(b) is Poisson(a+b); not: a Cauchy variable has a mean.
from: cap:probability.distributions; Sage names of the same operation: probability.probability_distribution *

### probability.distribution-functions
kind: method
statement: Density with respect to Lebesgue measure when it exists, cumulative function F(t) = P(X ≤ t), quantile function as generalized inverse, tail probabilities.
as-functor: Bijection between laws on R and right-continuous increasing functions with limits 0, 1.
why: a density needs absolute continuity
origin: native
compute: special functions, root finding for quantiles
engines: Sage: sage.probability.probability_distribution RealDistribution.{distribution_function, cum_distribution_function, cum_distribution_function_inv} (https://github.com/sagemath/sage/tree/10.9/src/sage/probability); Macaulay2: density (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Probability.m2), quantile
formal: mathlib ProbabilityTheory.cdf | mathlib MeasureTheory.HasPDF | new for the quantile function
needs: probability.distributions
test: F(F^{-1}(u)) = u for continuous F and 0 < u < 1; not: every law on R has a density.
from: cap:probability.distributions

### probability.sampling
kind: method
statement: A computable map from a random source (uniform bits with stated seed and generator) to values whose law is the given one, with exactness or error stated; independent sequences; histograms as empirical measures.
as-functor: Section up to law; composition with pushforward is pushforward of samplers.
why: termination almost surely for rejection methods
origin: native
compute: inversion, rejection, alias tables
engines: Sage: sage.probability.probability_distribution RealDistribution.get_random_element (https://github.com/sagemath/sage/tree/10.9/src/sage/probability), sage.probability.probability_distribution GeneralDiscreteDistribution.get_random_element, sage.misc.prandom random (https://github.com/sagemath/sage/tree/10.9/src/sage/misc); Macaulay2: RandomGeneration (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Probability.m2)
formal: new
needs: probability.distribution-functions
test: empirical means converge almost surely for integrable laws; not: a pseudo-random sequence with a fixed seed is a random variable of positive entropy.
from: cap:probability.distributions

### probability.discrete-gaussians
kind: constructor
statement: D_{Λ,σ,c}(x) ∝ exp(−‖x−c‖²/(2σ²)) on Z, a lattice or integer polynomials of degree < n, normalization by a theta value, exact sampling by rejection or Klein's algorithm with statistical distance bound.
as-functor: Natural for isometries of the lattice with centre.
why: the series converges because Λ is discrete in finite dimension
origin: native
compute: theta sum; nested sampling along Gram–Schmidt vectors
engines: Sage: sage.stats.distributions.discrete_gaussian_integer DiscreteGaussianDistributionIntegerSampler (https://github.com/sagemath/sage/tree/10.9/src/sage/stats/distributions), sage.stats.distributions.discrete_gaussian_lattice DiscreteGaussianDistributionLatticeSampler, sage.stats.distributions.discrete_gaussian_polynomial DiscreteGaussianDistributionPolynomialSampler
formal: new
needs: probability.sampling
test: for c = 0 the law is symmetric; not: its variance is exactly σ² for small σ.
from: cap:stats.documented; Sage names of the same operation: stats.distributions.* *

### probability.statistics
kind: method
statement: Sample mean, median, mode, variance with bias choice n or n−1, moving averages, sums, range, histograms, two-sample t statistic with p-value.
as-functor: Symmetric functions of the sample (order invariant), except moving averages.
why: finite sample; unbiased variance needs at least two values
origin: native
compute: exact arithmetic for exact data
engines: Sage: sage.stats.basic_stats {mean, median, mode, variance, std, moving_average} (https://github.com/sagemath/sage/tree/10.9/src/sage/stats), sage.stats.r ttest
formal: mathlib Finset.expect (the mean of a finite family) ; new for the other statistics
needs: probability.moments
test: variance with n−1 is unbiased; not: the median is additive.
from: cap:stats.documented; Sage names of the same operation: stats.basic_stats * stats.intlist * stats.r *

### probability.time-series
kind: method
statement: Finite real sequences as samples of a process: autocovariance and autocorrelation at a lag, autoregressive fit by Yule–Walker and forecast, differences, partial sums, scaling, exponential moving average, Hurst exponent by range statistic, discrete Fourier transform.
as-functor: Equivariant under affine rescaling for correlation.
why: finite series; stationarity is a hypothesis of the estimators
origin: native
compute: direct; Toeplitz system for autoregression
engines: Sage: sage.stats.time_series TimeSeries (https://github.com/sagemath/sage/tree/10.9/src/sage/stats), sage.stats.time_series TimeSeries.{autocorrelation, autocovariance, autoregressive_fit, autoregressive_forecast, hurst_exponent, fft, range_statistic}, sage.stats.time_series autoregressive_fit
formal: mathlib ZMod.dft (discrete Fourier transform of a function on ℤ/N) ; new for the rest
needs: probability.statistics
test: autocorrelation at lag 0 is 1 for a non-constant series; not: an autoregressive fit proves the data stationary.
from: cap:stats.documented; Sage names of the same operation: stats.time_series *

### probability.markov-chains
kind: constructor
statement: Stochastic matrices as kernels on a finite or countable set, n-step kernels, stationary laws, recurrence and period, absorption probabilities, hitting times, convergence for irreducible aperiodic positive recurrent chains.
as-functor: Category of sets with stochastic kernels (Kleisli category of the distribution monad).
why: on a finite nonempty set a stationary law exists; on a countable set it may not
origin: native
compute: linear equations over the exact field
engines: GAP Digraphs: DigraphAbsorptionProbabilities (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/attr.gd), DigraphRandomWalk (https://github.com/digraphs/Digraphs/blob/dad8b5213a7efe7ce42ae1add9785f49eb9cd906/gap/oper.gd)
formal: mathlib ProbabilityTheory.Kernel | mathlib Matrix.rowStochastic
needs: probability.random-variable digraphs.strong-components
test: the simple walk on a connected finite graph has law proportional to degrees stationary; not: simple random walk on Z has a stationary law.
from: none

### probability.hidden-markov-models
kind: constructor
statement: Data (A,B,π) with hidden chain and emission laws (finite alphabet, Gaussian, mixtures): likelihood of an observation by the forward recursion, most probable state path by Viterbi, Baum–Welch step increasing likelihood, sample generation.
as-functor: Isomorphisms permute hidden states.
why: finite hidden state set
origin: native
compute: dynamic programming in the log domain
engines: Sage: sage.stats.hmm.hmm DiscreteHiddenMarkovModel (https://github.com/sagemath/sage/tree/10.9/src/sage/stats/hmm), sage.stats.hmm.chmm {GaussianHiddenMarkovModel, GaussianMixtureHiddenMarkovModel}, sage.stats.hmm.hmm DiscreteHiddenMarkovModel.{log_likelihood, viterbi, baum_welch, generate_sequence}
formal: new
needs: probability.markov-chains probability.distributions
test: one Baum–Welch step does not decrease the likelihood; not: it converges to the global maximum always.
from: cap:stats.documented; Sage names of the same operation: stats.hmm.* *

### probability.independent-product
kind: constructor
statement: For any family of probability spaces (Ω_i,P_i), i ∈ I, a unique probability ⊗P_i on ΠΩ_i with the product σ-algebra and P(Π_{i∈F}A_i×Π_{i∉F}Ω_i) = Π_{i∈F}P_i(A_i) for F finite. (X_i) are independent iff the law of (X_i) is the product of the laws. Fubini for finite products.
as-functor: Symmetric monoidal structure on probability spaces with measure preserving maps, unit the one-point space, projections measure preserving; not the categorical product.
why: none (no topology and no countability of I is needed for product measures; for consistent non-product families standard Borel spaces are needed)
origin: native
compute: Finite supports: products of masses.
engines: none
formal: mathlib MeasureTheory.Measure.infinitePi, MeasureTheory.Measure.infinitePi_pi, MeasureTheory.Measure.eq_infinitePi | mathlib MeasureTheory.Measure.prod, MeasureTheory.integral_prod (Fubini) | mathlib ProbabilityTheory.iIndepFun_iff_map_fun_eq_infinitePi_map
needs: probability.random-variable 001.product
test: two fair coins: each of the four outcomes has mass 1/4. not: a probability on Ω_1×Ω_2 is determined by its two marginals (the diagonal coupling has the same ones).
from: none ; Mathlib/Probability/ProductMeasure.lean

### probability.limit-theorems
kind: theorem
statement: Convergence almost surely ⇒ in probability ⇒ in law, L^p ⇒ in probability. Strong law: X_n pairwise independent, identically distributed, integrable real ⇒ (X_1+…+X_n)/n → E(X_1) almost surely. Central limit theorem: X_n independent, identically distributed, square integrable, mean μ, variance v ⇒ (Σ_{k≤n}X_k−nμ)/√n → N(0,v) in law.
as-functor: Continuous maps preserve the three modes of convergence (almost sure, probability, law).
why: integrable: the means of independent Cauchy variables are Cauchy; square integrable: otherwise other stable limits or none; independence: X_n = X_1 for all n
origin: native
compute: not computable: statements about limits; explicit bounds (Chebyshev, Berry–Esseen) need moments
engines: none
formal: mathlib ProbabilityTheory.strong_law_ae | mathlib ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub
needs: probability.independent-product probability.moments probability.distributions
test: for fair signs X_k = ±1 the law of S_n/√n tends to N(0,1). not: S_n/√n converges almost surely.
from: none ; Mathlib/Probability/StrongLaw.lean, Mathlib/Probability/CentralLimitTheorem.lean
