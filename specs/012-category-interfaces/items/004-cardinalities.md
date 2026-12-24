# 004-cardinalities: Cardinalities
objects: cardinal numbers.
morphisms: one arrow κ→λ if κ≤λ, that is if an injection X→Y exists for |X|=κ,|Y|=λ; none otherwise. The injection is not part of the arrow.
kind: existence
paired-with: 087-mono-sets (sets with chosen injections); 087.cardinality is the functor to this category
equality: κ≅λ iff κ=λ (Schröder–Bernstein). Arrows are unique. κ≤λ is decidable on the class of 003.equality.
forgets-to: none
parallel-routes: Core(Sets)→003→004 and Core(Sets)→087→004: `cell 087.cardinality-triangle`

### 004.order
kind: constructor
statement: κ≤λ iff there is an injection X→Y for |X|=κ, |Y|=λ; independent of X,Y. Reflexive, transitive, and antisymmetric by 001.schroeder-bernstein.
as-functor: the category of the partially ordered class of cardinals; |−| sends injections to arrows.
why: none
origin: native
compute: on finite cardinals and ℶ_n: compare normal forms.
engines: none
formal: lean-categories CasCatalogue.Foundation.Cardinality.cardinalities_hom_iff ; mathlib Cardinal.le_def
needs: 003.cardinal 001.schroeder-bernstein
test: 2≤ℵ₀≤2^ℵ₀. not: ℵ₀≤5.
from: api:004-A01 leaf:004-r01 api:004-A03 leaf:004-r03 ; Mathlib.SetTheory.Cardinal.Order

### 004.from-equality
kind: cell
statement: κ=λ gives the isomorphism κ≅λ in Cardinalities, both arrows κ≤λ and λ≤κ; every isomorphism arises so.
as-functor: action on morphisms of 003.to-cardinalities; it identifies Cardinals with Core(Cardinalities).
why: none
origin: native
compute: identity.
engines: none
formal: mathlib le_of_eq, le_antisymm
needs: 004.order 003.to-cardinalities
test: ℵ₀+1→ℵ₀ is an isomorphism. not: 2→3 is an isomorphism.
from: api:004-A02 leaf:004-r02 ; Mathlib.Order.Defs.PartialOrder

### 004.total
kind: theorem
statement: For all κ,λ: κ≤λ or λ≤κ; every nonempty class of cardinals has a least element.
as-functor: Cardinalities is a well-ordered category; the infinite part is isomorphic to the ordinals by 003.aleph.
why: choice: comparability of all sets is equivalent to the axiom of choice (choice).
origin: native
compute: comparison on normal forms only.
engines: none
formal: mathlib Cardinal.lt_wf, le_total (the linear order of Cardinal) ; new for the converse, comparability implies choice
needs: 004.order
test: of ℵ₀ and |P(P(ℕ))| the first is smaller. not: there are incomparable cardinals in ZFC.
from: api:004-A01 leaf:004-r01 ; Mathlib.SetTheory.Cardinal.Order

### 004.monotone-operations
kind: theorem
statement: κ≤κ',λ≤λ' imply κ+λ≤κ'+λ', κλ≤κ'λ', κ^μ≤κ'^μ, and κ^λ≤κ^{λ'} if κ≠0; Σκ_i≤Σκ'_i and ∏κ_i≤∏κ'_i for κ_i≤κ'_i.
as-functor: sum and product are functors Cardinalities²→Cardinalities; power is a functor on {κ≥1}×Cardinalities.
why: κ≠0: 0^0=1>0=0^1 (truth). Infinite index sets use choice (choice).
origin: native
compute: total on normal forms.
engines: none
formal: mathlib Cardinal.power_le_power_left, Cardinal.power_le_power_right, Cardinal.sum_le_sum, Cardinal.prod_le_prod
needs: 004.order 003.sum 003.product 003.power
test: 2·ℵ₀≤3·ℵ₀. not: strict monotonicity: ℵ₀+2<ℵ₀+3.
from: api:004-A04 leaf:004-r04 ; Mathlib.SetTheory.Cardinal.Order

### 004.suprema
kind: universal
statement: Every small family has a supremum sup κ_i, and every nonempty class of cardinals a minimum; sup κ_i≤Σκ_i, with equality if sup κ_i is infinite and the index set has size ≤sup κ_i.
as-functor: colimits and nonempty limits of the order category; initial object 0, no terminal object.
why: small family: the class of all cardinals has no upper bound (truth). Equality hypothesis: κ_i=1 for i∈ℕ has sup 1 and sum ℵ₀ (truth).
origin: native
compute: finite families: maximum and minimum of normal forms.
engines: none
formal: mathlib Cardinal.iSup_le_sum, Cardinal.sum_eq_iSup_of_mk_le_iSup (equality, for an infinite index set of size ≤ the supremum), Cardinal.lt_wf (minima)
needs: 004.order 003.sum
test: sup_n n=ℵ₀. not: sup of finitely many finite cardinals is ℵ₀.
from: api:004-A04 leaf:004-r04 ; Mathlib.SetTheory.Cardinal.Order

### 004.finite-part
kind: theorem
statement: n↦n is an isomorphism of ordered sets from ℕ onto {κ : κ<ℵ₀}; ℵ₀ is the least infinite cardinal; κ is infinite iff ℵ₀≤κ.
as-functor: full embedding of the order category ℕ, preserving +,·, power and finite suprema.
why: ℵ₀≤κ for every infinite set needs countable choice (choice).
origin: native
compute: comparison in ℕ.
engines: none
formal: mathlib Cardinal.lt_aleph0, Cardinal.infinite_iff
needs: 004.order 003.to-natural
test: 7<ℵ₀. not: there is a cardinal strictly between all n and ℵ₀.
from: api:004-A03 leaf:004-r03 ; Mathlib.SetTheory.Cardinal.Basic

### 004.surjection-comparison
kind: theorem
statement: For κ≠0: κ≤λ iff there is a surjection Y→X with |X|=κ,|Y|=λ.
as-functor: on nonempty sets surjections Y→X also map to arrows |X|→|Y|, contravariantly.
why: κ≠0: ∅≤1 but no map 1→∅ exists (truth). From a surjection to an injection: a section (choice).
origin: native
compute: from an injection i with a chosen point x_0 and a decidable image: y↦i^{-1}(y) or x_0.
engines: none
formal: mathlib Cardinal.mk_le_of_surjective, Function.Embedding
needs: 004.order 001.section
test: ℚ is a quotient set of ℕ, so |ℚ|≤ℵ₀. not: a surjection [2]→[3] exists.
from: api:004-A01 leaf:004-r01 ; Mathlib.SetTheory.Cardinal.Order
