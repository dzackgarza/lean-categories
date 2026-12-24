# 068-ordinals: Ordinals
objects: the ordinals (order types of well-ordered sets in a fixed universe).
morphisms: exactly one arrow α → β when α ≤ β, none otherwise; a thin category, linearly ordered and well-founded, with a proper class (or large type) of objects.
kind: both-none
paired-with: none
equality: equality of ordinals. Decidable on a chosen notation system (Cantor normal forms below ε₀, Veblen forms below Γ₀); there is no computable notation for all countable ordinals.
forgets-to: 068.cardinality 068.to-well-ordered-sets
parallel-routes: none

### 068.ordinal
kind: constructor
statement: An ordinal is given as the type of a well-ordered set, as a natural number, as a named constant (ω, ε₀), or as a term of a notation system. Every ordinal α is the type of {β : β < α}.
as-functor: object 1 → Ord; type of a well-order is 066.order-type.
why: none
origin: native
compute: notation systems only.
engines: SymPy: sympy.sets.ordinals.Ordinal, OmegaPower, OrdinalOmega (https://docs.sympy.org/latest/modules/sets.html)
formal: mathlib Ordinal, Ordinal.type
needs: 065.is-well-ordered
test: 3 is the type of {0,1,2}. not: ω is the type of ℕ^op.
from: api:068-A01 leaf:068-r01; SymPy sets.ordinals

### 068.le
kind: map
statement: α ≤ β iff some (equivalently each) well-order of type α embeds as an initial segment of one of type β; a linear order, and α < β iff α embeds as a proper initial segment. Arrow α → β exists iff α ≤ β.
as-functor: Hom in the thin category; the functor Ord^op × Ord → Ω.
why: none
origin: native
compute: Cantor normal forms: compare leading exponents recursively.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) comparison operators
formal: mathlib Ordinal.partialOrder, Ordinal.type_le_iff
needs: 068.ordinal 065.comparison-theorem
test: ω+1 ≤ ω·2. not: ω·2 ≤ ω+5.
from: api:068-A01 leaf:068-r01

### 068.to-well-ordered-sets
kind: functor
statement: α ↦ {β : β < α} with its order, α ≤ β ↦ the inclusion as initial segment. type of the result is α, so this is a section of 066.order-type.
as-functor: Ord → (WellOrd, initial-segment embeddings), an equivalence of categories.
why: none
origin: native
compute: listing for finite α; membership for notations.
engines: none
formal: mathlib Ordinal.ToType, Ordinal.ToType.mk (α≅{β:β<α}), Ordinal.type_toType, Ordinal.enum ; new for the functor and the equivalence
needs: 068.le 065.initial-segment
test: ω ↦ ℕ. not: the functor hits every well-order on the nose (only up to isomorphism).
from: ; Mathlib SetTheory/Ordinal/Basic.lean

### 068.successor
kind: map
statement: α+1, the least ordinal above α; every α is exactly one of 0, a successor β+1 (β its predecessor), or a nonzero limit α = sup{β : β < α}.
as-functor: Ord → Ord strictly monotone with α ≤ α+1.
why: none
origin: native
compute: notations: constant term of the normal form.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) properties is_successor_ordinal, is_limit_ordinal
formal: mathlib SuccOrder, Order.IsSuccLimit
needs: 068.le
test: ω is a limit. not: ω = β+1 for some β.
from: ; Mathlib SetTheory/Ordinal/Arithmetic.lean

### 068.supremum
kind: universal
statement: For a small family (α_i), sup α_i is the least ordinal ≥ all α_i; it is the colimit in the thin category. The infimum of a nonempty family is its minimum and is the limit. The initial object is 0 and there is no terminal object.
as-functor: colim : Fun(I, Ord) → Ord for every small I.
why: smallness of the family: truth, all ordinals together have no supremum.
origin: native
compute: finite families: maximum. Infinite families: for sequences given with a rule in the notation system.
engines: none
formal: mathlib Ordinal.bddAbove_of_small
needs: 068.le
test: sup{n : n < ω} = ω. not: the supremum of an infinite family is always attained.
from: ; Mathlib SetTheory/Ordinal/Family.lean

### 068.addition
kind: functor
statement: α+β = type(W_α ⊕ W_β). Associative, unit 0, not commutative. Weakly monotone in α, strictly in β; left cancellative; continuous in β.
as-functor: + : Ord × Ord → Ord, a functor in both variables, since α ≤ α′ and β ≤ β′ give α+β ≤ α′+β′.
why: none
origin: native
compute: on Cantor normal forms: drop the terms of α below the leading term of β.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) addition
formal: mathlib Ordinal.type_sum_lex
needs: 065.sum-and-product 066.order-type 068.le
test: 1+ω = ω. not: 1+ω = ω+1.
from: api:068-A02 leaf:068-r02

### 068.multiplication
kind: functor
statement: α·β = type of β copies of W_α in succession. Associative, unit 1, left distributive α(β+γ) = αβ+αγ, not right distributive. Weakly monotone in both; strictly in β for α ≥ 1.
as-functor: · : Ord × Ord → Ord, functor in both variables.
why: none
origin: native
compute: on Cantor normal forms.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) multiplication
formal: mathlib Ordinal.type_prod_lex
needs: 068.addition 065.sum-and-product
test: 2·ω = ω and ω·2 = ω+ω. not: (1+1)·ω = 1·ω + 1·ω.
from: api:068-A02 leaf:068-r02

### 068.exponentiation
kind: functor
statement: α^0 = 1, α^{β+1} = α^β·α, α^λ = sup_{0<β<λ} α^β for limits λ. α^{β+γ} = α^β α^γ. It differs from cardinal exponentiation: 2^ω = ω.
as-functor: for α ≥ 1 monotone in both variables, so a functor Ord_{≥1} × Ord → Ord; 0^β is not monotone (0^0 = 1, 0^1 = 0).
why: none
origin: native
compute: on Cantor normal forms.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) powers
formal: mathlib Ordinal.opow_zero, Ordinal.opow_add_one, Ordinal.opow_limit, Ordinal.opow_add ; new for 2^ω=ω
needs: 068.multiplication 068.supremum
test: 2^ω = ω. not: 2^ω is uncountable.
from: api:068-A02 leaf:068-r02

### 068.subtraction-and-division
kind: map
statement: For β ≤ α the unique γ with β+γ = α (left subtraction). For β ≠ 0 unique γ, δ with α = βγ+δ, δ < β. For β ≥ 2 and α ≠ 0 the logarithm: largest γ with β^γ ≤ α.
as-functor: partial maps on U(Ord)²; −β is left adjoint to β+−.
why: none
origin: native
compute: notations.
engines: none
formal: mathlib Ordinal.sub, Ordinal.div, Ordinal.mod, Ordinal.log
needs: 068.addition 068.multiplication 068.exponentiation
test: ω² = ω·ω + 0. not: γ+ω = ω+1 has a solution γ, although ω ≤ ω+1.
from: ; Mathlib SetTheory/Ordinal/Exponential.lean

### 068.cantor-normal-form
kind: map
statement: Every α is uniquely ω^{β₁}c₁ + … + ω^{β_k}c_k with β₁ > … > β_k and integers c_i ≥ 1. For α < ε₀ all exponents are smaller than α, so iterating gives finite terms.
as-functor: bijection of U(Ord) with finitely supported functions Ord → ℕ.
why: finitely many terms: truth of the theorem.
origin: native
compute: below ε₀ terms are finite trees with linear-time comparison.
engines: SymPy: sympy.sets.ordinals.Ordinal (https://docs.sympy.org/latest/modules/sets.html) (stores this form)
formal: mathlib Ordinal.CNF, ONote
needs: 068.exponentiation 068.subtraction-and-division
test: (ω+1)·2 = ω·2+1. not: 1+ω is in Cantor normal form.
from: ; Mathlib SetTheory/Ordinal/CantorNormalForm.lean

### 068.natural-sum
kind: functor
statement: α ♯ β: add Cantor normal forms coefficientwise. Commutative, associative, cancellative, strictly monotone in both variables; α+β ≤ α ♯ β. It is the largest type of a linear extension of W_α ⊔ W_β.
as-functor: Ord × Ord → Ord; (Ord, ♯, 0) is a commutative ordered monoid.
why: none
origin: native
compute: on normal forms.
engines: none
formal: lean-categories CasCatalogue.Foundation.Ordinals.naturalSumFunctor
needs: 068.cantor-normal-form 068.addition
test: 1 ♯ ω = ω+1. not: 1 ♯ ω = 1+ω.
from: api:068-A02 leaf:068-r02 api:068-A03 leaf:068-r03

### 068.natural-product
kind: functor
statement: α ⊗ β: multiply Cantor normal forms as polynomials, with ω^β·ω^γ ↦ ω^{β♯γ}. Commutative, associative, distributive over ♯, αβ ≤ α ⊗ β; strictly monotone for nonzero factors. Largest type of a linear extension of the poset W_α × W_β.
as-functor: Ord × Ord → Ord; (Ord, ♯, ⊗) is a commutative ordered semiring.
why: none
origin: native
compute: on normal forms.
engines: none
formal: lean-categories CasCatalogue.Foundation.Ordinals.naturalProductFunctor
needs: 068.natural-sum
test: (ω+1) ⊗ (ω+1) = ω²+ω·2+1. not: 2 ⊗ ω = 2·ω.
from: api:068-A02 leaf:068-r02 api:068-A03 leaf:068-r03

### 068.sum-to-natural-sum
kind: cell
statement: The inequalities α+β ≤ α♯β form a natural transformation + ⇒ ♯ of functors Ord × Ord → Ord, and αβ ≤ α⊗β one · ⇒ ⊗. They are not invertible, so the operations are kept as separate functors.
as-functor: noninvertible 2-cells in Cat.
why: none
origin: native
compute: none needed.
engines: none
formal: new the two natural transformations from inequalities
needs: 068.natural-sum 068.natural-product 068.addition 068.multiplication
test: component at (1,ω): ω → ω+1. not: the component at (1,ω) is an identity.
from: api:068-A02 leaf:068-r02 api:068-A03 leaf:068-r03

### 068.cardinality
kind: functor
statement: card(α) = |{β : β < α}|; α ≤ β ⇒ card α ≤ card β. The initial ordinal of a cardinal κ, ord κ = min{α : card α = κ}, satisfies ord κ ≤ α ⇔ κ ≤ card α.
as-functor: card : Ord → Card, right adjoint of ord : Card → Ord.
why: none
origin: native
compute: on notations below ε₀: finite n, or ℵ₀ for infinite ones.
engines: none
formal: mathlib Ordinal.card, Cardinal.ord
needs: 068.le 005.cardinality
test: card(ω²) = ℵ₀. not: card is injective.
from: api:068-A04 leaf:068-r04

### 068.cofinality
kind: map
statement: cf(α) = least cardinality of a cofinal subset A of α (every β < α is ≤ some element of A); cf(0) = 0, cf(β+1) = 1, and cf(λ) is a regular infinite cardinal for limit λ.
as-functor: Ord → Card on objects only; not monotone.
why: none
origin: native
compute: notations for countable α: 0, 1 or ℵ₀.
engines: none
formal: mathlib Ordinal.cof, Ordinal.cof_zero, Ordinal.cof_add_one, Cardinal.isRegular_cof
needs: 068.supremum 068.cardinality
test: cf(ω_ω) = ℵ₀. not: α ≤ β ⇒ cf α ≤ cf β.
from: ; Mathlib SetTheory/Cardinal/Cofinality

### 068.normal-functions
kind: constructor
statement: f : Ord → Ord strictly monotone and continuous at limits. Each has arbitrarily large fixed points; the function enumerating them is normal again (derivative). ε₀ is the least fixed point of α ↦ ω^α; the Veblen hierarchy iterates the derivative.
as-functor: a submonoid of strictly monotone endofunctors preserving nonempty small colimits.
why: none
origin: native
compute: on Veblen notations below Γ₀.
engines: none
formal: mathlib Order.IsNormal, Ordinal.nfp, Ordinal.deriv, Ordinal.veblen, Ordinal.epsilon
needs: 068.supremum 068.exponentiation
test: ω^{ε₀} = ε₀. not: α ↦ α+1 is normal.
from: ; Mathlib SetTheory/Ordinal/FixedPoint.lean

### 068.principal-ordinals
kind: decision
statement: α ≠ 0 is additively principal if β, γ < α ⇒ β+γ < α, exactly α = ω^δ; multiplicatively principal infinite ordinals are ω^{ω^δ}.
as-functor: subsets of Ord closed under suprema of nonempty families.
why: none
origin: native
compute: from normal form.
engines: none
formal: mathlib Ordinal.CNF
needs: 068.cantor-normal-form
test: ω² is additively principal. not: ω·2 is.
from: ; Mathlib SetTheory/Ordinal/Principal.lean

### 068.transfinite-induction
kind: universal
statement: A family of values f(α), or a property, on all ordinals is determined by a value at 0, a rule for successors and one for limits; f is unique.
as-functor: 065.transfinite-recursion for the well-founded class Ord.
why: none
origin: derived 065.transfinite-recursion 068.to-well-ordered-sets
compute: values at notations whose limits have a computable fundamental sequence.
engines: none
formal: mathlib Ordinal.limitRecOn
needs: 065.transfinite-recursion 068.successor 068.supremum 068.to-well-ordered-sets
test: defines α ↦ ω^α. not: rules at 0 and successors alone determine f(ω).
from: ; Mathlib SetTheory/Ordinal/Arithmetic.lean

### 068.fundamental-sequence
kind: map
statement: For a limit λ below ε₀ in normal form a chosen increasing sequence λ[n] with supremum λ: (γ+ω^{β+1})[n] = γ+ω^β·n, (γ+ω^β)[n] = γ+ω^{β[n]} for limit β. The choice is data; the fast-growing hierarchy depends on it.
as-functor: section over limit notations; not natural in Ord.
why: countable cofinality: truth, ω₁ has no such sequence.
origin: native
compute: on notations.
engines: none
formal: mathlib ONote.fundamentalSequence, ONote.fundamentalSequence_has_prop (it increases to the limit), ONote.fastGrowing
needs: 068.cantor-normal-form 068.cofinality
test: ω²[3] = ω·3. not: every limit ordinal is the supremum of an ω-sequence.
from: ; Mathlib SetTheory/Ordinal/Notation.lean
