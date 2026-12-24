# graded-posets: Graded posets
objects: a poset P with a rank function ρ : P → ℤ, strictly monotone with x ⋖ y ⇒ ρ(y) = ρ(x)+1. ρ is data; on a connected locally finite P it is unique up to a constant, and unique with ρ(0̂) = 0 when a least element exists. "Pure" (all maximal chains of equal finite length) is a further property.
morphisms: monotone maps with ρ(f(x)) = ρ(x). Forgetting ρ allows all monotone maps.
kind: chosen
paired-with: 008-partial-orders
equality: as in 008-partial-orders, with equal rank functions.
forgets-to: graded-posets.forget-to-partial-orders
parallel-routes: none

### graded-posets.graded-poset
kind: constructor
statement: From P and a function ρ satisfying the two conditions, checked on covers and, where covers do not generate ≤, on all comparable pairs. Refuses otherwise.
as-functor: object over PartOrd; the fibre over P is a (possibly empty) torsor under locally constant ℤ-valued functions, for locally finite P.
why: none
origin: native
compute: finite: check covers. Infinite: proof.
engines: Oscar: rank (https://docs.oscar-system.org/stable/Combinatorics/posets/) ; Macaulay2: Posets::rankPoset (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib GradeOrder (with 𝕆 = ℤ, on one poset), grade ; lean-categories LeanCategories/Orders/FiniteGradedPoset.lean:28 (FiniteGradedPoset, finite posets with a ℤ-grading and their category) ; new for the category without finiteness and the torsor statement
needs: 008.poset 008.covers
test: (ℕ_{>0},∣) with ρ = number of prime factors with multiplicity. not: the pentagon with any ρ.
from: ; Mathlib Order/Grade.lean

### graded-posets.forget-to-partial-orders
kind: functor
statement: (P,ρ) ↦ P. Faithful, not full, not injective on objects.
as-functor: GrPos → PartOrd.
why: none
origin: native
compute: immediate.
engines: none
formal: lean-categories LeanCategories/Orders/FiniteGradedPoset.lean:54 (forget, finite posets and grade-preserving monotone maps, to PartOrd) ; new for infinite posets
needs: graded-posets.graded-poset
test: ρ and ρ+1 have the same image. not: every finite poset is in the image.
from: ; mathematics

### graded-posets.is-ranked
kind: decision
statement: Whether a locally finite P admits a rank function (Sage: ranked), and whether all maximal chains have the same number of elements (Sage and Stanley: graded; also called pure). For finite bounded P the two agree; otherwise pure is stronger.
as-functor: isomorphism-invariant truth value: functor Core(locally finite posets) → Ω (Ω discrete); not functorial for other morphisms
why: local finiteness: covers must generate ≤.
origin: native
compute: finite: propagate ranks along covers.
engines: Sage: FinitePoset.is_ranked, is_graded (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::isRanked, isGraded (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new existence of a grading; GradeOrder is data in Mathlib
needs: graded-posets.graded-poset 008.maximal-chains
test: 1 ⊔ 2-chain is ranked. not: 1 ⊔ 2-chain is pure.
from: m:orders:is_ranked m:orders:is_graded cat:lattice_posets:LatticePosets.ChainGraded op:lattice_posets:LatticePosets.SubcategoryMethods.ChainGraded op:lattice_posets:LatticePosets.ChainGraded.ParentMethods.is_graded

### graded-posets.rank-function
kind: map
statement: For a ranked P whose rank functions are bounded below on each component, the ρ normalized to have minimum 0 on each component. For P with 0̂: ρ(x) = length of every maximal chain of [0̂,x]. The rank of finite graded P is its maximum.
as-functor: section over ranked posets on Core; ρ : U(P) → ℕ.
why: bounded below on each component: truth, ℤ has no canonical normalization; minimal elements do not suffice, as an infinite zigzag that goes up 1 and down 2 shows.
origin: native
compute: finite: propagate.
engines: Sage: FinitePoset.rank_function, rank (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::rankFunction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Oscar: rank, node_ranks (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: mathlib GradeMinOrder (the data with minimal elements in minimal grade; 𝕆 = ℕ), Order.height (the supremum of lengths of chains below x, in ℕ∞, for any preorder) ; new for ρ = height on a ranked poset with 0̂ and the normalization on components
needs: graded-posets.is-ranked 008.connected-components
test: ρ(12) = 3 in divisibility. not: ρ(12) = 5 in divisibility.
from: m:orders:rank_function m:orders:rank

### graded-posets.rank-sizes
kind: map
statement: W_i = number of elements of rank i, and Σ W_i q^i, for finite graded P. Rank symmetric: W_i = W_{h−i} with h the rank. Unimodality is a further condition.
as-functor: isomorphism-invariant value: functor Core(finite graded posets) → ℤ[q] (a discrete category); not functorial for other morphisms
why: finite levels: truth, for counts; graded P with finite levels give power series.
origin: native
compute: count.
engines: Macaulay2: Posets::rankGeneratingFunction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html) ; Sage: FinitePoset.is_rank_symmetric (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Oscar: elements_of_rank (https://docs.oscar-system.org/stable/Combinatorics/posets/)
formal: new rank generating function
needs: graded-posets.rank-function
test: 2^n: (1+q)^n. not: the rank polynomial of divisors of 12 fails to be symmetric.
from: m:orders:is_rank_symmetric

### graded-posets.is-sperner
kind: decision
statement: Whether no antichain of finite ranked P is larger than the largest level. Strictly Sperner: the maximum antichains are levels.
as-functor: isomorphism-invariant truth value: functor Core(finite ranked posets) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness: comparison of finite sizes.
origin: native
compute: width by matching.
engines: Sage: FinitePoset.is_sperner (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::isSperner, isStrictSperner (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IsAntichain.sperner (for finite power sets)
needs: graded-posets.rank-sizes finite-posets.width
test: 2^n (Sperner's theorem). not: divisors of 12 are strictly Sperner ({3,4} is a maximum antichain and not a level).
from: m:orders:is_sperner

### graded-posets.is-slender
kind: decision
statement: Whether no interval x < y of P with maximal chains of length 2 has more than two middle elements.
as-functor: isomorphism-invariant truth value: functor Core(PartOrd) → Ω (Ω discrete); not functorial for other morphisms
why: finite intervals of length 2 are counted; the test needs no finiteness of P.
origin: native
compute: finite P: from covers.
engines: Sage: FinitePoset.is_slender (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new slender posets
needs: 008.covers
test: 2^n. not: M₃.
from: m:orders:is_slender

### graded-posets.is-eulerian
kind: decision
statement: Whether a finite graded poset with 0̂ and 1̂ satisfies μ(x,y) = (−1)^{ρ(y)−ρ(x)} for all x ≤ y; equivalently each nontrivial interval has as many elements of even as of odd rank.
as-functor: isomorphism-invariant truth value: functor Core(finite bounded graded posets) → Ω (Ω discrete); not functorial for other morphisms
why: finiteness of intervals: μ must be defined; truth.
origin: native
compute: from locally-finite-posets.moebius.
engines: Sage: FinitePoset.is_eulerian (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib IncidenceAlgebra.mu (the Möbius function) ; new for Eulerian posets
needs: locally-finite-posets.moebius graded-posets.rank-function
test: 2^n and face lattices of polytopes. not: the 3-chain.
from: m:orders:is_eulerian

### graded-posets.characteristic-polynomial
kind: map
statement: χ_P(q) = Σ_{x} μ(0̂,x) q^{n−ρ(x)} for finite graded P with 0̂ of rank n. Multiplicative on products. For the intersection lattice of a real hyperplane arrangement (−1)^n χ(−1) counts regions, n being the rank of the arrangement.
as-functor: isomorphism-invariant value: functor Core(finite graded posets with 0̂) → ℤ[q] (a discrete category); not functorial for other morphisms
why: finite sum.
origin: native
compute: from μ.
engines: Sage: FinitePoset.characteristic_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::characteristicPolynomial, poincarePolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: mathlib IncidenceAlgebra.mu (the Möbius function) ; new for the characteristic polynomial and the count of regions
needs: locally-finite-posets.moebius graded-posets.rank-function
test: partitions of a 4-set: (q−1)(q−2)(q−3). not: 2²: q²−1.
from: m:orders:characteristic_polynomial

### graded-posets.flag-polynomials
kind: map
statement: For finite graded bounded P of rank n and S ⊆ {1,…,n−1}: α(S) = number of chains of P with rank set S, β(S) = Σ_{T⊆S} (−1)^{|S∖T|} α(T). The flag f- and h-polynomials collect them with one variable per rank.
as-functor: isomorphism-invariant value: functor Core(finite bounded graded posets) → functions on subsets (a discrete category); not functorial for other morphisms
why: finite counts.
origin: native
compute: rank-selected chain counts.
engines: Sage: FinitePoset.flag_f_polynomial, flag_h_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html) ; Macaulay2: Posets::flagfPolynomial, flaghPolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Posets/html/index.html)
formal: new flag f- and h-vectors
needs: graded-posets.rank-function 008.is-chain
test: 2²: α(∅)=1, α({1})=2, β({1})=1. not: β({1})=2 for 2².
from: m:orders:flag_f_polynomial m:orders:flag_h_polynomial

### graded-posets.rees-product
kind: constructor
statement: P ∗ Q for graded P, Q: pairs (p,q) with ρ(p) ≥ ρ(q), and (p,q) ≤ (p′,q′) iff p ≤ p′, q ≤ q′ and ρ(p′)−ρ(p) ≥ ρ(q′)−ρ(q). It is graded by ρ(p).
as-functor: functor GrPos × GrPos → GrPos.
why: none
origin: native
compute: immediate from the parts.
engines: Sage: FinitePoset.rees_product (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new Rees product (Björner–Welker)
needs: graded-posets.graded-poset 008.product
test: 2² ∗ 2-chain has 7 elements. not: it has 8 elements.
from: m:orders:rees_product

### graded-posets.kazhdan-lusztig
kind: map
statement: For finite graded bounded P: the unique family P_{x,y}(q), x ≤ y, with P_{x,x} = 1, deg P_{x,y} < (ρ(y)−ρ(x))/2 for x < y, and q^{ρ(y)−ρ(x)} P_{x,y}(q^{-1}) = Σ_{x≤z≤y} χ_{[x,z]}(q) P_{z,y}(q). For matroid lattices these are Elias–Proudfoot–Wakefield polynomials; Bruhat intervals use another kernel.
as-functor: function on Core of intervals.
why: finite intervals: finite sums.
origin: native
compute: recursion on intervals.
engines: Sage: FinitePoset.kazhdan_lusztig_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new Kazhdan–Lusztig–Stanley polynomials
needs: graded-posets.characteristic-polynomial
test: partitions of a 4-set: q+1. not: 2³: q+1 (it is 1).
from: m:orders:kazhdan_lusztig_polynomial

### graded-posets.m-triangle
kind: map
statement: M(x,y) = Σ_{a≤b} μ(a,b) x^{ρ(a)} y^{ρ(b)} for finite graded P.
as-functor: isomorphism-invariant value: functor Core(finite graded posets) → ℤ[x,y] (a discrete category); not functorial for other morphisms
why: finite sum.
origin: native
compute: from μ.
engines: Sage: FinitePoset.M_triangle (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: mathlib IncidenceAlgebra.mu (the Möbius function) ; new for the M-triangle
needs: locally-finite-posets.moebius graded-posets.rank-function
test: 2-chain: 1 − y + xy. not: 2-chain: 1 + y + xy.
from: m:orders:M_triangle

### graded-posets.apozeta-polynomial
kind: map
statement: The polynomial Z^a with Z^a(m) = number of multichains x₁ ≤ … ≤ x_{m−1} with x_{m−1} of top rank, for m ≥ 2, P finite graded. If P has 1̂ this is Z_P(m−1).
as-functor: isomorphism-invariant value: functor Core(finite graded posets) → ℚ[m] (a discrete category); not functorial for other morphisms
why: finite counts.
origin: native
compute: from graded-posets.rank-function and chain counts.
engines: Sage: FinitePoset.apozeta_polynomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new apozeta polynomial
needs: locally-finite-posets.zeta-polynomial graded-posets.rank-function
test: 3-chain: m(m−1)/2. not: 3-chain: m(m+1)/2.
from: m:orders:apozeta_polynomial

### graded-posets.el-labelling
kind: decision
statement: Whether a labelling λ of the covers of a finite graded poset by a totally ordered set of labels is an EL-labelling: every interval has exactly one maximal chain with weakly increasing labels, and it is lexicographically first. Then the order complex of each interval is shellable and μ(x,y) = ± the number of maximal chains with strictly decreasing labels.
as-functor: property of pairs (P,λ), functorial for isomorphisms; restricts to intervals.
why: finite maximal chains in intervals: words of labels are finite.
origin: native
compute: finite P: all intervals.
engines: Sage: FinitePoset.is_EL_labelling (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/posets.html)
formal: new edge-lexicographic labellings
needs: 008.covers 008.maximal-chains locally-finite-posets.moebius
test: 2^n with label i on S ⋖ S∪{i}. not: a constant labelling of 2².
from: m:orders:is_EL_labelling
