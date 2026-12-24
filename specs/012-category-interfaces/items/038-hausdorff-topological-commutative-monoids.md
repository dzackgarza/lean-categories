# 038-hausdorff-topological-commutative-monoids: Hausdorff topological commutative monoids
objects: a commutative monoid (Y,+,0) with a Hausdorff topology for which + : Y×Y → Y is continuous. Inverses, completeness and a countable base are not assumed.
morphisms: continuous monoid homomorphisms.
kind: both-none
paired-with: none
equality: elements: equality in Y, which for power series over R is coefficientwise and only co-semidecidable; maps: equality of functions, enough on a dense submonoid.
forgets-to: 038.forget-to-commutative-monoids 038.forget-to-hausdorff-spaces
parallel-routes: (038.forget-to-commutative-monoids then to sets) and (038.forget-to-hausdorff-spaces then to sets): cell 038.carrier-comparison

### 038.topological-commutative-monoid
kind: constructor
statement: From a commutative monoid Y and a Hausdorff topology on U(Y) such that addition is continuous; refuses otherwise. Discrete topology is always allowed.
as-functor: object of the pullback of CMon and Haus over Sets with continuous addition; equivalently a commutative monoid object in Haus.
why: none
origin: native
compute: by proof; discrete case immediate.
engines: none
formal: lean-categories CasCatalogue.Algebra.Series.HausdorffTopAddCommMon, CasCatalogue.Algebra.Series.asTopMonoid ; mathlib ContinuousAdd, T2Space (the two laws)
needs: 021.commutative-monoid hausdorff-spaces.is-hausdorff 082.limit
test: ([0,∞],+). not: ([−∞,∞] with ∞+(−∞) = 0).
from: api:038-A01 leaf:038-r01; Mathlib Topology/Algebra/Monoid.lean

### 038.forget-to-commutative-monoids
kind: functor
statement: (Y,τ) ↦ Y. Left adjoint: Y with the discrete topology.
as-functor: HTCMon → CMon; faithful; preserves limits, but does not create them: finer Hausdorff topologies on the limit monoid also give cones over the diagram.
why: none
origin: native
compute: immediate.
engines: none
formal: lean-categories CasCatalogue.Algebra.Series.HausdorffTopAddCommMon.forgetTopology ; new for the left adjoint (discrete topology) and preservation of limits
needs: 038.topological-commutative-monoid 021.commutative-monoid
test: discrete ℤ and p-adic ℤ have the same image. not: the functor is full.
from: api:038-A01 leaf:038-r01

### 038.forget-to-hausdorff-spaces
kind: functor
statement: (Y,+) ↦ the Hausdorff space Y.
as-functor: HTCMon → Haus; faithful; creates limits.
why: none
origin: native
compute: immediate.
engines: none
formal: new
needs: 038.topological-commutative-monoid hausdorff-spaces.is-hausdorff
test: addition Y×Y → Y is an arrow of Haus. not: every continuous map Y → Y is a homomorphism.
from: ; mathematics

### 038.carrier-comparison
kind: cell
statement: Both routes to Sets return U(Y) with the same functions; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: 038.forget-to-commutative-monoids 038.forget-to-hausdorff-spaces
test: identity at R[[t]]. not: the component is y ↦ 2y.
from: ; owner of the diamond

### 038.limit
kind: universal
statement: Limits are set limits with componentwise addition and the limit topology: products over any index set, equalizers (closed submonoids), inverse limits; unique continuous homomorphisms as mediators.
as-functor: right adjoint to constant diagrams; created by 038.forget-to-hausdorff-spaces.
why: none
origin: native
compute: as 082.limit.
engines: none
formal: mathlib Pi.continuousMul (products, additive form by to_additive) ; new for equalizers and general limits
needs: 082.limit 021.limit hausdorff-spaces.forget-to-topological-spaces
test: R[[t]] = lim R[t]/t^n for discrete R. not: ⊕_ℕ ℤ is ∏_ℕ ℤ.
from: ; mathematics

### 038.finite-biproduct
kind: universal
statement: For objects A, B the product A×B with a ↦ (a,0), b ↦ (0,b) is also their coproduct: continuous homomorphisms f: A → E, g: B → E extend uniquely to (a,b) ↦ f(a)+g(b). The one-element monoid is the zero object, so finite products are biproducts.
as-functor: HTCMon×HTCMon → HTCMon, left and right adjoint to the diagonal; Hom sets are commutative monoids under pointwise addition and composition is biadditive.
why: finite: truth, on ∏_ℕ ℤ (discrete factors) the coordinate inclusions generate only the dense submonoid ⊕_ℕ ℤ, and the family id: ℤ → ℤ (n∈ℕ) extends to no continuous homomorphism ∏_ℕ ℤ → ℤ
origin: native
compute: immediate from + of E.
engines: none
formal: mathlib ContinuousAddMonoidHom.coprod
needs: 038.limit 038.topological-commutative-monoid
test: + : Y×Y → Y is the map extending (id,id). not: ∏_ℕ ℤ is the coproduct of the copies of ℤ.
from: survey; Mathlib/Topology/Algebra/ContinuousMonoidHom.lean

### 038.has-sum
kind: decision
statement: For a : I → U(Y), I any set: a sums to s if for each neighbourhood V of s there is a finite F₀ ⊆ I with Σ_{i∈F} a_i ∈ V for every finite F ⊇ F₀. s is unique as Y is Hausdorff. The order of I plays no part (unconditional convergence).
as-functor: convergence of a net indexed by finite subsets of I; f continuous homomorphism ⇒ f(a) sums to f(s).
why: finite partial sums: only finite sums exist in a monoid.
origin: native
compute: undecidable for general input; decided in the cases of 038.locally-finite-family.
engines: none
formal: mathlib HasSum (with the default SummationFilter.unconditional), HasSum.unique, HasSum.map
needs: 038.topological-commutative-monoid 021.unordered-product hausdorff-spaces.limit-of-filter
test: Σ_{n≥0} t^n sums to 1/(1−t) in R[[t]]. not: Σ (−1)^n/n (n ≥ 1) is summable in ℝ in this sense.
from: api:038-A03 leaf:038-r03

### 038.summable-families
kind: functor
statement: Sum(Y,I) = {a : I → U(Y) : a sums to some s}, a set containing all families with finite support; for a topological group complete in its uniformity it is given by the Cauchy condition on finite partial sums.
as-functor: Sum(−,I) : HTCMon → Sets by composition; in I contravariant for injections when Y is a complete group, covariant for all injections by extension by 0.
why: finite partial sums: definition of the sum; I is any set.
origin: native
compute: membership not decidable in general.
engines: none
formal: mathlib Summable, summable_of_hasFiniteSupport, summable_iff_cauchySeq_finset, Summable.comp_injective ; lean-categories CasCatalogue.Algebra.Series.summableFamilies
needs: 038.has-sum
test: every family in ([0,∞],+) is summable. not: every subfamily of a summable family is summable in every Y (monoids without completeness).
from: api:001-A76 leaf:001-r76 api:038-A02 leaf:038-r02 api:038-A03 leaf:038-r03

### 038.sum
kind: map
statement: Σ_I : Sum(Y,I) → U(Y), a ↦ the unique s. Additive: if a, b are summable so is a+b, with sum s_a+s_b. Invariant under bijections I ≅ I′ and under extension by 0.
as-functor: natural transformation Sum(−,I) ⇒ U; the assignment total = 0 on nonsummable families used by some libraries is not part of it.
why: none
origin: native
compute: value to finite precision when a bound for the tail is given.
engines: none
formal: lean-categories CasCatalogue.Algebra.Series.seriesSum (the map Sum(Y,I)→U(Y)) ; mathlib tsum (total, 0 on families that are not summable), HasSum.add, Equiv.hasSum_iff, Function.Injective.hasSum_iff
needs: 038.summable-families
test: f(Σ a_i) = Σ f(a_i) for f continuous. not: this holds for a discontinuous homomorphism f in general.
from: api:038-A02 leaf:038-r02 api:038-A03 leaf:038-r03

### 038.associativity
kind: theorem
statement: For I = ∐_{j∈J} I_j, a summable with each restriction to I_j summable with sum b_j, and Y regular: b is summable and Σ_J b_j = Σ_I a. In a complete group the restrictions are automatically summable. The converse fails.
as-functor: comparison of Σ_I with Σ_J ∘ (Σ_{I_j})_j.
why: regularity of Y: truth of the passage to the limit; a Hausdorff topological group is regular.
origin: native
compute: as 038.sum.
engines: none
formal: mathlib HasSum.sigma (Y regular), Summable.sigma (complete groups)
needs: 038.sum 082.separation-axioms
test: double series in ℓ¹. not: Σ_j(1−1) = 0 implies that the family 1,−1,1,−1,… is summable in ℝ.
from: ; Mathlib Topology/Algebra/InfiniteSum/Basic.lean

### 038.locally-finite-family
kind: decision
statement: For Y = lim_n Y_n with discrete Y_n (R[[t]], p-adic integers, R[[M]] for graded M): a is summable if for every n only finitely many a_i are nonzero in Y_n; for Y a group whose stages are quotient groups this is also necessary. The sum is computed stage by stage.
as-functor: a natural subset of Sum(Y,I) for maps of inverse systems.
why: finitely many nonzero terms at each stage: truth, for discrete groups a summable family has finite support.
origin: native
compute: decidable stage by stage from a rule bounding the support at stage n; without such a rule only semidecidable.
engines: none
formal: mathlib PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top (power series) ; new for general inverse limits
needs: 038.limit 038.has-sum
test: (t^{n!})_n in R[[t]]. not: (1,1,1,…) in R[[t]] for R ≠ 0 discrete.
from: api:038-A04 leaf:038-r04; Mathlib RingTheory/PowerSeries/PiTopology.lean

### 038.power-series-object
kind: constructor
statement: For a commutative ring R with a topology (discrete by default) and a set X: R[[X]] = ∏_{monomials} R with the product topology, a Hausdorff complete topological ring when R is; its additive monoid is an object here. For X = {t} and R discrete it is the t-adic topology.
as-functor: CRing → HTCMon for discrete coefficients, R ↦ (R[[t]],+).
why: none
origin: native
compute: elements as rules for coefficients; equality co-semidecidable, addition and product coefficientwise.
engines: Sage: LazyPowerSeriesRing (https://doc.sagemath.org/html/en/reference/power_series/sage/rings/lazy_series_ring.html)
formal: lean-categories CasCatalogue.Algebra.Series.powerSeriesTAdic (X={t}, R discrete) ; mathlib MvPowerSeries.WithPiTopology.instT2Space, MvPowerSeries.WithPiTopology.instIsTopologicalRing, MvPowerSeries.WithPiTopology.instCompleteSpace, PowerSeries.WithPiTopology.hasSum_iff_hasSum_coeff
needs: 038.limit 022.polynomial-ring 020.additive-group
test: f = Σ_n [t^n]f·t^n as a sum of monomials. not: the polynomials are closed in R[[t]].
from: api:038-A01 leaf:038-r01 api:038-A04 leaf:038-r04

### 038.completion
kind: universal
statement: For a Hausdorff abelian topological group Y: Ŷ complete with Y → Ŷ an embedding of dense image; continuous homomorphisms to complete Hausdorff groups extend uniquely. Defined on the full subcategory of groups, where the uniformity exists.
as-functor: left adjoint to the inclusion of complete groups among Hausdorff abelian topological groups.
why: inverses: truth, a topological monoid has no canonical uniformity.
origin: derived uniform-spaces.from-topological-group uniform-spaces.completion
compute: as uniform-spaces.completion.
engines: none
formal: mathlib UniformSpace.Completion, UniformSpace.Completion.isDenseInducing_toCompl, AddMonoidHom.extension, AddMonoidHom.continuous_extension
needs: uniform-spaces.completion uniform-spaces.from-topological-group
test: ℤ[t] with the t-adic topology ↦ ℤ[[t]]. not: ℤ with the discrete topology is changed by this construction.
from: ; Mathlib Topology/Algebra/GroupCompletion.lean

### 038.infinite-product
kind: map
statement: For a multiplicatively written object, the same notions: ∏ a_i is the sum in the underlying commutative monoid. For a commutative topological ring, both the additive and the multiplicative monoid are objects, and they are different objects; ∏(1+a_i) converges in R[[t]] when (a_i) is a 038.locally-finite-family ; no condition on constant terms is needed.
as-functor: the same map Σ_I applied along the two functors from topological commutative rings.
why: finiteness is that of 038.locally-finite-family at each stage; the index set is arbitrary.
origin: derived 022.multiplicative-commutative-monoid 038.sum
compute: as 038.locally-finite-family.
engines: none
formal: mathlib HasProd, Multipliable
needs: 038.sum 038.locally-finite-family 022.multiplicative-commutative-monoid
test: ∏_{n≥1} (1−t^n) = 1−t−t²+t⁵+t⁷−… in ℤ[[t]]. not: ∏_{n≥1} (1+t) converges in ℤ[[t]].
from: ; Mathlib Topology/Algebra/InfiniteSum/Defs.lean
