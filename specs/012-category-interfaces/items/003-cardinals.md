# 003-cardinals: Cardinals
objects: cardinal numbers κ: isomorphism classes of sets in a fixed universe.
morphisms: only identities; the category is discrete, a morphism κ→λ is a proof of κ=λ.
kind: both-none
paired-with: none
equality: κ=λ is equality of objects. Decidable for expressions built from finite cardinals, ℵ₀ and ℶ_n by +,·,power (003.equality). For ℵ_1 against 2^ℵ₀ neither equality nor inequality is provable in ZFC.
forgets-to: 003.to-cardinalities
parallel-routes: none

### 003.cardinal
kind: constructor
statement: |X| for a set X, with |X|=|Y| iff X≅Y; for n∈ℕ the finite cardinal n=|[n]|; ℵ₀=|ℕ|.
as-functor: value of 002.cardinality on objects; n↦|[n]| is a functor from the discrete category ℕ, injective on objects.
why: finite n only names the literals; no hypothesis on X (truth).
origin: native
compute: finite literals and ℵ₀.
engines: none
formal: mathlib Cardinal.mk, Cardinal.aleph0 ; lean-categories CasCatalogue.Foundation.Cardinality.CardinalLiteral
needs: 001.map
test: |[3]|=3 and |ℕ|=ℵ₀. not: ℵ₀=n for some n∈ℕ.
from: api:003-A01 leaf:003-r01 api:003-A05 leaf:003-r05 ; Mathlib.SetTheory.Cardinal.Defs

### 003.equality
kind: decision
statement: The proposition κ=λ. On the smallest class containing the finite cardinals and all ℶ_n (n∈ℕ, ℶ_0=ℵ₀) and closed under +,·,(−)^(−), every value is a finite number or some ℶ_n, and equality is decided by this normal form.
as-functor: the hom-sets of the discrete category.
why: class restriction: ℵ_1=2^ℵ₀ is independent of ZFC, so no decision exists for expressions containing ℵ_1 and powers (truth).
origin: native
compute: normal form: for infinite a,b≠0: a+b=a·b=max; k^{ℶ_n}=ℶ_{n+1} for finite k≥2; ℶ_m^{ℶ_n}=ℶ_{max(m,n+1)}; ℶ_m^k=ℶ_m for 1≤k<ℵ₀.
engines: none
formal: lean-categories CasCatalogue.Foundation.Cardinality.CardinalLiteral.decidableEqDenote ; mathlib Cardinal.beth
needs: 003.cardinal 003.sum 003.product 003.power 003.beth
test: ℵ₀^ℵ₀=2^ℵ₀. not: 2^ℵ₀=ℵ₀.
from: api:003-A01 leaf:003-r01 api:003-A05 leaf:003-r05 ; Mathlib.SetTheory.Cardinal.Aleph

### 003.sum
kind: method
statement: κ+λ=|X⊔Y| for |X|=κ,|Y|=λ; Σ_{i∈I}κ_i=|∐X_i|. Zero is |∅|. If one of κ,λ is infinite, κ+λ=max(κ,λ).
as-functor: the functor Cardinals×Cardinals→Cardinals with 002.cardinality(X⊔Y)=sum: 002.cardinality is monoidal for ⊔.
why: independence of Σκ_i from the X_i over infinite I uses choice of bijections (choice). Max formula needs an infinite summand: 2+2≠2 (truth).
origin: native
compute: finite: addition in ℕ; infinite: maximum.
engines: none
formal: mathlib Cardinal.sum, Cardinal.mk_sum, Cardinal.add_eq_max
needs: 003.cardinal 001.coproduct
test: ℵ₀+5=ℵ₀. not: κ+1=κ for every κ.
from: api:003-A03 leaf:003-r03 api:003-A06 leaf:003-r06 ; Mathlib.SetTheory.Cardinal.Arithmetic

### 003.product
kind: method
statement: κ·λ=|X×Y|; ∏_{i∈I}κ_i=|∏X_i|, the empty product is 1. If one factor is infinite and none is 0, κ·λ=max(κ,λ).
as-functor: 002.cardinality is monoidal for ×.
why: nonzero: ℵ₀·0=0 (truth). Infinite: 2·3≠3 (truth). Choice for infinite I as in 003.sum (choice).
origin: native
compute: finite: multiplication; infinite: maximum of nonzero factors.
engines: Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib Cardinal.prod, Cardinal.mk_prod, Cardinal.mul_eq_max
needs: 003.cardinal 001.product
test: ℵ₀·ℵ₀=ℵ₀. not: ∏_{n∈ℕ}2=ℵ₀.
from: api:003-A03 leaf:003-r03 api:003-A06 leaf:003-r06 ; Mathlib.SetTheory.Cardinal.Arithmetic

### 003.power
kind: method
statement: κ^λ=|Y^X| for |Y|=κ,|X|=λ. Laws: κ^{λ+μ}=κ^λκ^μ, (κλ)^μ=κ^μλ^μ, κ^{λμ}=(κ^λ)^μ, κ^0=1, 0^λ=0 for λ≠0.
as-functor: 002.cardinality(Hom(X,Y))=|Y|^{|X|}, natural on Core(Sets)^op×Core(Sets).
why: λ≠0 in 0^λ=0: 0^0=1 (truth).
origin: native
compute: finite: integer power; on the class of 003.equality by its table.
engines: none
formal: mathlib Cardinal.power_def, Cardinal.power_add, Cardinal.mul_power, Cardinal.power_mul
needs: 003.cardinal 001.hom-set
test: 2^3=8 and (2^ℵ₀)^ℵ₀=2^ℵ₀. not: κ^λ=λ^κ for κ=2,λ=ℵ₀.
from: api:003-A03 leaf:003-r03 ; Mathlib.SetTheory.Cardinal.Defs

### 003.to-natural
kind: method
statement: κ is finite iff κ=n for a unique n∈ℕ iff κ<ℵ₀; toNat(n)=n. On infinite κ no value is assigned (Mathlib's total function returns 0 there).
as-functor: isomorphism of discrete categories {κ : κ<ℵ₀}≅ℕ, carrying +,·,power to those of ℕ.
why: κ<ℵ₀ (truth).
origin: native
compute: read from the normal form.
engines: none
formal: mathlib Cardinal.toNat, Cardinal.lt_aleph0
needs: 003.cardinal
test: toNat(|P([3])|)=8. not: a set X with |X|=κ, κ finite, comes with an enumeration.
from: api:003-A04 leaf:003-r04 ; Mathlib.SetTheory.Cardinal.ToNat

### 003.beth
kind: constructor
statement: ℶ_0=ℵ₀, ℶ_{α+1}=2^{ℶ_α}, ℶ_δ=sup_{α<δ}ℶ_α for limit ordinals δ. The continuum is ℶ_1=2^ℵ₀=|ℝ|=|P(ℕ)|=|Hom(ℕ,ℕ)|.
as-functor: a strictly increasing map from ordinals to cardinals.
why: none
origin: native
compute: symbols ℶ_n, n∈ℕ, with 003.equality.
engines: none
formal: mathlib Cardinal.beth, Cardinal.continuum, Cardinal.mk_real
needs: 003.power 003.cardinal
test: |ℝ×ℝ|=ℶ_1. not: |Hom(ℝ,ℝ)|=ℶ_1 (it is ℶ_2).
from: api:004-A03 leaf:004-r03 ; Mathlib.SetTheory.Cardinal.Aleph

### 003.aleph
kind: constructor
statement: κ⁺, the least cardinal greater than κ; ℵ_{α+1}=ℵ_α⁺, ℵ_δ=sup. Every infinite cardinal is some ℵ_α.
as-functor: isomorphism of ordered classes from ordinals to infinite cardinals; κ↦κ⁺ is monotone on 004.
why: every infinite cardinal is an ℵ and κ⁺ is well defined among all cardinals: uses the well-ordering theorem (choice).
origin: native
compute: symbols with ℵ_α<ℵ_β iff α<β; comparison of ℵ_α with 2^ℵ_β is not decidable in ZFC.
engines: none
formal: mathlib Cardinal.aleph, Order.succ
needs: 003.cardinal
test: ℵ_1≤2^ℵ₀. not: ZFC proves ℵ_1=2^ℵ₀.
from: api:004-A03 leaf:004-r03 ; Mathlib.SetTheory.Cardinal.Aleph

### 003.cantor
kind: theorem
statement: κ<2^κ for every κ.
as-functor: a non-identity comparison in 004: κ→2^κ has no reverse arrow.
why: none
origin: derived 001.cantor 003.power 004.order
compute: the diagonal subset {x : x∉f(x)} from f:X→P(X), computable from f as a program.
engines: none
formal: mathlib Cardinal.cantor
needs: 001.cantor 003.power 004.order
test: 5<32. not: 2^κ=κ for some infinite κ.
from: api:004-A03 leaf:004-r03 ; Mathlib.SetTheory.Cardinal.Order

### 003.koenig
kind: theorem
statement: If κ_i<λ_i for all i∈I then Σκ_i<∏λ_i.
as-functor: a strict comparison between 003.sum and 003.product over the same index set.
why: strict inequality: κ_i=λ_i=1 on I=ℕ gives ℵ₀>1 (truth). Infinite I uses choice (choice).
origin: native
compute: not computable: a statement without algorithm.
engines: none
formal: mathlib Cardinal.sum_lt_prod
needs: 003.sum 003.product 004.order
test: I=ℕ, κ_i=i, λ_i=ℵ₀: ℵ₀<ℵ₀^ℵ₀. not: Σκ_i<∏λ_i under κ_i≤λ_i.
from: api:004-A04 leaf:004-r04 ; Mathlib.SetTheory.Cardinal.Order

### 003.cofinality
kind: method
statement: For infinite κ, cof(κ) is the least cardinal of an index set I with κ=Σ_{i∈I}κ_i and all κ_i<κ; κ is regular if cof(κ)=κ. κ^{cof κ}>κ.
as-functor: a map on infinite cardinals; not monotone.
why: infinite: for finite κ≥2 the least number of smaller summands is 2, a different notion (truth).
origin: native
compute: cof(ℵ_n)=ℵ_n, cof(ℵ_ω)=ℵ₀ as symbols.
engines: none
formal: mathlib Ordinal.cof (applied to Cardinal.ord: least cardinal of a cofinal subset), Cardinal.IsRegular, Cardinal.lt_power_cof_ord (κ<κ^{cof κ}) ; new for the description by sums of smaller cardinals, from Cardinal.sum_lt_prod
needs: 003.sum 003.koenig 003.aleph
test: 2^ℵ₀≠ℵ_ω, since cof(2^ℵ₀)>ℵ₀. not: ℵ_ω is regular.
from: none ; Mathlib.SetTheory.Cardinal.Cofinality

### 003.to-cardinalities
kind: functor
statement: Cardinals→Cardinalities, κ↦κ, (κ=λ)↦(κ≤λ).
as-functor: the inclusion of the discrete category in the order category; bijective on objects, faithful, not full.
why: none
origin: native
compute: identity.
engines: none
formal: lean-categories CasCatalogue.Foundation.Cardinality.cardinalsToCardinalities
needs: 003.cardinal 004.order
test: the arrow 2≤3 is not in the image. not: the functor is full.
from: api:003-A02 leaf:003-r02 ; LeanCategories.Foundation.Cardinality
