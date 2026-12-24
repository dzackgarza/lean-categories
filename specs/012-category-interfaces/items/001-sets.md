# 001-sets: Sets
objects: a set X (a type of a fixed universe). No equality test, listing, order or countability is part of an object; those are extra data and live in 046, listed-sets or as explicit inputs.
morphisms: all functions X→Y. A function preserves nothing beyond the sets; a graph, table, formula or program presenting it is not part of it.
kind: both-none
paired-with: none (existence and choice of a listing are 045-countable-sets and 046-enumerated-sets, related by 046.forget-to-countable and 045.choose-enumeration)
equality: elements: 001.equal-elements, decidable only with a supplied equality test. Morphisms: 001.equal-maps, decidable for finite source and decidable equality of the target, undecidable for ℕ→ℕ. Subobjects: 006.equal-subobjects. Isomorphism of objects: 002.exists-isomorphism, that is equality of cardinals.
forgets-to: 041.identity-functor, 006.whole, categories.discrete (a set as a discrete category), relations-sets.graph, partial-maps-sets.total, 062.add-point
parallel-routes: Sets→Arr(Sets) as 041.identity-functor and Sets→006→041 as 006.inclusion-to-arrows∘006.whole: `cell 041.whole-comparison` (identity components); Sets→Sets_*→Sets through 062.add-point and 062.forget is X↦X⊔1, not the identity, so it is an endofunctor and not a parallel route: `two functors 062.add-point 001.identity`; Sets→SetsPart→Sets_* and 062.add-point: `cell partial-maps-sets.total-add-point-comparison`

### 001.finite-set
kind: constructor
statement: For n∈ℕ, [n]={k∈ℕ : k<n} with its points k for k<n; for a finite list x_1,…,x_r of points of a set A, the subset {x_1,…,x_r}⊆A (repeats allowed, order irrelevant) with its inclusion into A.
as-functor: n↦[n] is a functor from the discrete category ℕ to Sets, and from the poset (ℕ,≤) by the inclusions [m]⊆[n]. The literal is a point 1→P_fin(A).
why: finite list: a computable point of P(A) needs a finite presentation; membership in an arbitrary point of P(ℕ) is not computable (computability).
origin: native
compute: [n] always; {x_1,…,x_r} as a listed set always, its cardinality and membership when A has an equality test.
engines: Sage: FiniteEnumeratedSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_enumerated_set.py) ; Sage: Set (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; CAP: FinSet (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/SkeletalFinSets.gd) ; SymPy: FiniteSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py)
formal: mathlib Fin (points), Finset (literals)
needs: none
test: {1,1,2}⊆ℕ equals {2,1} and has 2 elements; [0] is empty. not: {1,1,2} has 3 elements.
from: api:001-A02 leaf:001-r02 api:001-A03 leaf:001-r03 cap:sets.finite-enumeration m:sets:Set m:sets:Set_object_enumerated m:sets:Set_object m:sets:TotallyOrderedFiniteSet m:sets:TotallyOrderedFiniteSetElement ; survey 1.1

### 001.strings
kind: constructor
statement: For an alphabet A, the set A* of finite words; Symbols is the case A = Unicode scalar values, and a quoted literal is the point 1→Symbols of its decoded word.
as-functor: value of 001.lists at A; a literal is a map from the terminal set.
why: finite words: infinite sequences over A do not form the free monoid (they have no concatenation with a unit) and equality of them is undecidable.
origin: derived 001.lists 001.terminal
compute: all of it: finite sequences with letterwise comparison.
engines: Sage: FiniteWords (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/words/words.py)
formal: mathlib String, List
needs: 001.lists
test: "ab" ≠ "ba" as points of Symbols, both have length 2. not: "ab" and "ba" are equal points.
from: api:001-A01 leaf:001-r01

### 001.naturals
kind: universal
statement: ℕ with 0:1→ℕ and s:ℕ→ℕ; for every set X, point x:1→X and map g:X→X there is a unique u:ℕ→X with u(0)=x and u∘s=g∘u (natural numbers object).
as-functor: (X,x,g)↦u is the unique morphism out of the initial object of the category of sets with a point and an endomap.
why: none
origin: native
compute: u(n) by n applications of g.
engines: Sage: NonNegativeIntegers (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/non_negative_integers.py) ; Sage: PositiveIntegers (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/positive_integers.py) ; SymPy: Naturals (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/fancysets.py)
formal: mathlib Nat, Nat.rec
needs: none
test: with X=ℕ, x=1, g(k)=2k, u(10)=1024. not: u is determined by g alone (x=0 gives u=0).
from: api:001-A28 leaf:001-r28 cap:sets.nonnegative-integer-carrier m:sets:NonNegativeIntegers m:sets:PositiveIntegers ; Mathlib.Data.Nat.Init

### 001.number-sets
kind: constructor
statement: The sets ℤ, ℚ, ℝ, ℂ, the subsets ℕ_{>0}, ℚ_{>0}, ℝ_{≥0} and the injections ℕ↪ℤ↪ℚ↪ℝ↪ℂ, as the underlying sets and maps of the corresponding ordered rings.
as-functor: the images under the forgetful functor from rings to sets of the unique ring maps between these rings.
why: none
origin: native
compute: ℕ, ℤ, ℚ with exact arithmetic and equality. ℝ and ℂ: points given by algebraic numbers are exact with decidable equality; for reals given by rational approximations equality is undecidable (computability).
engines: SymPy: Integers Rationals Reals Complexes (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/fancysets.py)
formal: mathlib Int, Rat, Real, Complex
needs: 001.naturals 001.map
test: the composite ℕ→ℂ is injective and sends 2 to 2. not: the inclusion ℤ↪ℚ is surjective.
from: api:001-A57 leaf:001-r57 api:001-A28 leaf:001-r28 ; Mathlib.Data.Real.Basic

### 001.residue-set
kind: constructor
statement: For n∈ℕ the set ℤ/n, quotient of ℤ by a~b iff n | a−b, with projection q_n; for n>0 the map [n]→ℤ/n, k↦q_n(k), is a bijection.
as-functor: value of 001.quotient at a relation; the bijection is an isomorphism in Core(Sets), not a map of rings.
why: n>0 for the bijection: for n=0 the set [0] is empty and ℤ/0≅ℤ.
origin: derived 001.quotient 001.finite-set
compute: total, by division with remainder.
engines: none
formal: mathlib ZMod
needs: 001.quotient 001.finite-set 001.number-sets
test: q_5(7)=q_5(−3). not: k↦q_n(k) is a bijection [n]→ℤ/n for n=0.
from: api:001-A15 leaf:001-r15 api:001-A16 leaf:001-r16 api:001-A31 leaf:001-r31 ; Mathlib.Data.ZMod.Defs

### 001.map
kind: constructor
statement: A map f:X→Y is given by (a) a formula or program x↦t(x) with t(x)∈Y, or (b) a graph G⊆X×Y such that each x∈X lies in exactly one pair (x,y)∈G. Both present the same mathematical object.
as-functor: a point of the set Hom(X,Y); graphs of maps are the image of Hom(X,Y)→P(X×Y).
why: exactly one pair: {(0,0),(0,1)}⊆{0}×{0,1} is not the graph of a map, nor is ∅ for X≠∅ (truth).
origin: native
compute: (a) for any computable program; (b) from a finite list when X is finite with an equality test, checking totality and single-valuedness.
engines: Sage: FiniteSetMaps from_dict (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py) ; CAP: MapOfFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; GAP: GeneralMappingByElements MappingByFunction (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.types, Function.graph (a map as its graph; single-valued and total relations are Function.graph values by Function.graph_injective and choice)
needs: none
test: the graph {(0,1),(1,1)} defines a map {0,1}→{1,2}. not: {(0,1),(0,2)} defines a map {0}→{1,2}.
from: api:001-A06 leaf:001-r06 cap:sets.finite-function-spaces m:sets:FiniteSetMap_MN m:sets:FiniteSetMap_Set m:sets:FiniteSetMap_Set_from_dict m:sets:FiniteSetMap_Set_from_list m:sets:FiniteSetEndoMap_N m:sets:FiniteSetEndoMap_Set m:sets:from_dict m:sets:check m:sets:setimage op:homset:hom op:homset:end cat:sets_cat:Sets ; survey 1.1

### 001.evaluate
kind: method
statement: ev_{X,Y}: Hom(X,Y)×X→Y, (f,x)↦f(x); for a point x:1→X the point f(x) is the composite f∘x.
as-functor: counit of (−×X)⊣Hom(X,−); natural in Y and extranatural in X.
why: none
origin: native
compute: whenever f is given by a program or a finite graph.
engines: Sage: getimage (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_map_cy.pyx) ; CAP: CartesianLeftEvaluationMorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: ImageElm (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Function.eval ; new for the joint map as an arrow Hom(X,Y)×X→Y of sets
needs: 001.map 001.hom-set
test: for f:ℤ→ℤ, f(n)=n², ev(f,−3)=9. not: f(x)=f(y) implies x=y for every map.
from: api:001-A07 leaf:001-r07 m:sets:getimage

### 001.identity
kind: map
statement: id_X:X→X, x↦x, with f∘id_X=f and id_Y∘f=f for every f:X→Y.
as-functor: identity 2-cell datum of Sets; X↦id_X is the functor 041.identity-functor.
why: none
origin: native
compute: always.
engines: Sage: identity (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/homset.py) ; CAP: IdentityMorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: IdentityMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.types
needs: none
test: id_ℤ∘(n↦n+1)=(n↦n+1). not: the only map X→X with f∘f=f is id_X (constant maps on [2]).
from: m:sets:one op:homset:Homset.identity op:homset:Homset.one op:morphism:Morphism.is_identity op:morphism:IdentityMorphism.is_identity op:functor:IdentityFunctor

### 001.compose
kind: map
statement: For f:X→Y and g:Y→Z, g∘f:X→Z, x↦g(f(x)); associative, with units 001.identity.
as-functor: Hom(Y,Z)×Hom(X,Y)→Hom(X,Z), the composition of the category Sets; natural in X and Z, extranatural in Y.
why: none
origin: native
compute: always; for finite graphs a finite graph.
engines: CAP: PreCompose (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; GAP: CompositionMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; Sage: FiniteSetEndoMap_N (endomaps only) (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_map_cy.pyx)
formal: mathlib CategoryTheory.types
needs: 001.map 001.identity
test: (n↦n+1)∘(n↦2n) sends 3 to 7. not: composition of endomaps of [2] is commutative (two constant maps).
from: api:001-A11 leaf:001-r11 op:map:FormalCompositeMap.then op:map:FormalCompositeMap.first op:map:Map.post_compose op:map:Map.pre_compose ; survey 1.1

### 001.constant-map
kind: map
statement: For y:1→Y and a set X, const_y:X→Y, the composite X→1→Y. A map X→Y with X≠∅ is constant iff it factors through 1.
as-functor: Y≅Hom(1,Y)→Hom(X,Y), natural in Y and X.
why: X≠∅: for X=∅, Y=∅ the empty map takes at most one value but does not factor through 1 (truth).
origin: derived 001.terminal 001.compose
compute: always; constancy is decidable for finite X with an equality test on Y.
engines: none
formal: mathlib Function.const
needs: 001.terminal 001.compose
test: const_5:ℕ→ℕ has image {5}. not: every map ∅→∅ factors through 1.
from: api:001-A13 ; Mathlib.Logic.Function.Defs

### 001.equal-elements
kind: decision
statement: The predicate eq_X:X×X→Ω, (x,y)↦(x=y), characteristic map of the diagonal X→X×X.
as-functor: a map X×X→Ω; natural only for injective maps, since f(x)=f(y) does not give x=y.
why: decidability needs a supplied equality test: for X = the set of maps ℕ→{0,1} given by programs, equality is undecidable (computability).
origin: native
compute: sets with an equality test: finite literals, ℕ, ℤ, ℚ, algebraic numbers, words, and finite products, coproducts and finitely supported functions of these.
engines: CAP: IsEqualForElementsOfFinSets (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; SymPy: FiniteSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py)
formal: mathlib DecidableEq, CategoryTheory.Limits.Types.equalizerLimit
needs: none
test: the points 6 and 2·3 of ℕ are equal. not: eq_X is computable for every set X with a computable presentation of its elements.
from: api:001-A08 leaf:001-r08 ; survey 1.1

### 001.equal-maps
kind: decision
statement: For f,g:X→Y, f=g iff f(x)=g(x) for all x∈X (extensionality). Maps with different source or target are never compared.
as-functor: the predicate Hom(X,Y)×Hom(X,Y)→Ω, characteristic map of the diagonal.
why: finite X and an equality test on Y: for X=ℕ, Y=[2], f=0 is the halting problem (computability).
origin: native
compute: finite X; also ℤ^n→ℤ polynomial maps by coefficients, since an integer polynomial vanishing on ℤ^n is zero.
engines: CAP: IsEqualForMorphisms (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.types_congr_hom
needs: 001.equal-elements
test: n↦n² and n↦(−n)² are equal maps ℤ→ℤ. not: n↦n² and n↦n are equal maps ℤ→ℤ because they agree on [2].
from: api:001-A07 leaf:001-r07 ; survey 1.1

### 001.is-injective
kind: decision
statement: f:X→Y is injective iff f(x)=f(x′) implies x=x′; equivalently f is a monomorphism, equivalently the diagonal X→X×_Y X is bijective.
as-functor: a predicate on objects of Arr(Sets), invariant under isomorphisms of arrows.
why: decidable for finite X with equality on Y; undecidable for maps ℕ→ℕ (computability).
origin: native
compute: finite X: sort or hash the values.
engines: GAP: IsInjective (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: IsMonomorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: is_injective (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib CategoryTheory.mono_iff_injective
needs: 001.equal-elements 001.pullback
test: n↦2n on ℤ is injective. not: n↦n² on ℤ is injective.
from: api:001-A26 leaf:001-r26 op:sets_cat:Sets.MorphismMethods.is_injective op:map:FormalCompositeMap.is_injective op:morphism:IdentityMorphism.is_injective op:morphism:SetIsomorphism.is_injective

### 001.is-surjective
kind: decision
statement: f:X→Y is surjective iff every y∈Y is f(x) for some x; equivalently f is an epimorphism, equivalently f is a coequalizer of its kernel pair.
as-functor: a predicate on objects of Arr(Sets), invariant under isomorphisms of arrows.
why: decidable for finite X and Y with equality on Y; for maps ℕ→ℕ undecidable (computability).
origin: native
compute: finite X and Y: compute the image and compare sizes.
engines: GAP: IsSurjective (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: IsEpimorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: is_surjective (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/map.pyx)
formal: mathlib CategoryTheory.epi_iff_surjective
needs: 001.map
test: n↦n mod 3 is a surjection ℤ→{0,1,2}. not: n↦2n on ℤ is surjective.
from: api:001-A26 leaf:001-r26 op:map:FormalCompositeMap.is_surjective op:map:Map.is_surjective op:morphism:IdentityMorphism.is_surjective op:morphism:SetIsomorphism.is_surjective

### 001.is-bijective
kind: decision
statement: f:X→Y is invertible in Sets iff it is injective and surjective (Sets is balanced); the inverse is then unique.
as-functor: a predicate on Arr(Sets); its domain subobject is the image of the arrows of Core(Sets).
why: decidability as for its two parts (computability).
origin: derived 001.is-injective 001.is-surjective
compute: finite X and Y with equality tests.
engines: GAP: IsBijective (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.isIso_iff_bijective
needs: 001.is-injective 001.is-surjective
test: n↦−n is bijective on ℤ. not: an injective map ℕ→ℕ is bijective (n↦n+1).
from: api:001-A12 leaf:001-r12 api:001-A26 leaf:001-r26

### 001.inverse
kind: method
statement: For bijective f:X→Y the unique g:Y→X with g∘f=id_X and f∘g=id_Y; undefined on maps that are not bijective.
as-functor: the involution Iso(X,Y)→Iso(Y,X), an identity-on-objects isomorphism Core(Sets)^op→Core(Sets).
why: bijectivity: n↦2n on ℤ has a left inverse and no inverse (truth).
origin: native
compute: finite graphs by swapping pairs. If X is listed and Y has an equality test, by search, which ends because f is surjective.
engines: GAP: InverseGeneralMapping RestrictedInverseGeneralMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.inv, Equiv.symm
needs: 001.is-bijective
test: the inverse of n↦n+1 on ℤ sends 0 to −1. not: n↦2n on ℤ has an inverse in Sets.
from: api:001-A12 leaf:001-r12 api:001-A33 leaf:001-r33 op:map:Section.inverse

### 001.section
kind: map
statement: A section of f:X→Y is s:Y→X with f∘s=id_Y; a retraction is r:Y→X with r∘f=id_X. The set of sections is ∏_{y∈Y} f^{-1}(y). A retraction of an injective f exists iff X≠∅ or Y=∅.
as-functor: sections are the maps from id_Y to f in the slice Sets/Y; they are chosen data, there is no functorial choice.
why: X≠∅ or Y=∅: ∅→1 is injective without retraction (truth). Existence of a section for each surjection is the axiom of choice (choice).
origin: native
compute: section: finite Y with listed X, or Y listed with X listed and equality on Y (search); retraction: when membership in im f is decidable.
engines: CAP: IsSplitEpimorphism IsSplitMonomorphism Lift (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: section (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/map.pyx)
formal: mathlib Function.surjInv, Function.invFun
needs: 001.is-surjective 001.is-injective
test: q:ℤ→ℤ/2 has exactly the sections choosing one even and one odd integer. not: ∅→1 has a retraction.
from: api:001-A26 leaf:001-r26 op:map:FormalCompositeMap.section op:map:Map.section op:morphism:IdentityMorphism.section op:morphism:SetIsomorphism.section

### 001.choice
kind: theorem
statement: Every surjection in Sets has a section; equivalently a product of nonempty sets over any index set is nonempty.
as-functor: a statement about Arr(Sets), not an operation: no natural transformation picks the sections.
why: Sets with the axiom of choice (choice). In the category of G-sets the projection G→1 of a nontrivial group is epi without section.
origin: native
compute: not computable: a decidable predicate family would yield decisions of arbitrary propositions (Diaconescu); computable instances are those of 001.section.
engines: none
formal: mathlib Classical.choice, Function.surjInv
needs: 001.section
test: every surjection [5]→[3] has a section. not: every natural surjection between functors to sets has a natural section.
from: api:001-A26 leaf:001-r26 ; Mathlib.Logic.Function.Basic

### 001.iterate
kind: method
statement: For g:X→X and n∈ℕ, gⁿ:X→X with g⁰=id_X and gⁿ⁺¹=g∘gⁿ; g^{m+n}=g^m∘g^n. For bijective g also g^{-n}=(g^{-1})ⁿ.
as-functor: the unique monoid map ℕ→End(X), 1↦g; natural for maps f with f∘g=h∘f.
why: none
origin: derived 001.naturals 001.compose
compute: always; repeated squaring for finite graphs.
engines: none
formal: mathlib Nat.iterate
needs: 001.naturals 001.compose
test: for g(k)=2k, g⁵(1)=32. not: g²=g for every g.
from: api:001-A33 leaf:001-r33 m:sets:FiniteSetEndoMaps_N m:sets:FiniteSetEndoMaps_Set ; Mathlib.Logic.Function.Iterate

### 001.terminal
kind: universal
statement: The one-point set 1; for every X a unique map X→1. Every one-point set is terminal, by a unique bijection with 1; in particular [1]≅1.
as-functor: the right adjoint of Sets→{*}; the empty limit.
why: none
origin: native
compute: always.
engines: CAP: TerminalObject UniversalMorphismIntoTerminalObject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Limits.Types.terminalLimitCone
needs: none
test: there is exactly one map ℤ→1. not: ∅ is terminal.
from: api:001-A13 leaf:001-r13

### 001.initial
kind: universal
statement: The empty set ∅; for every X a unique map ∅→X. A set with a map X→∅ is empty (∅ is strict initial).
as-functor: the left adjoint of Sets→{*}; the empty colimit.
why: none
origin: native
compute: always; emptiness of a set given by a program is undecidable.
engines: CAP: InitialObject UniversalMorphismFromInitialObject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Limits.Types.initialIso
needs: none
test: there is exactly one map ∅→∅. not: there is a map 1→∅.
from: api:001-A24 leaf:001-r24 ; Mathlib.CategoryTheory.Limits.Types.Products

### 001.product
kind: universal
statement: For a family (X_i)_{i∈I} of sets over any set I, ∏X_i with projections π_i; for maps f_i:T→X_i a unique ⟨f_i⟩:T→∏X_i with π_i∘⟨f_i⟩=f_i. I=∅ gives 1.
as-functor: the functor ∏:Sets^I→Sets, right adjoint of the diagonal; on maps ∏g_i=⟨g_i∘π_i⟩.
why: none
origin: native
compute: pairs and pairing for any I given by programs; a list of the elements for finite I and listed factors. For infinite I with infinitely many factors of size ≥2 the set is uncountable and has no listing.
engines: Sage: cartesian_product cartesian_projection (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py) ; CAP: DirectProduct ProjectionInFactorOfDirectProduct UniversalMorphismIntoDirectProduct (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; SymPy: ProductSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Catlab: universal (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.Types.productLimitCone
needs: 001.terminal
test: ⟨n↦n mod 2, n↦n mod 3⟩ sends 5 to (1,2). not: [2]×∅ is nonempty.
from: api:001-A17 leaf:001-r17 cap:sets.cartesian-and-disjoint-constructions con:CartesianProducts m:sets:CartesianProduct m:sets:Element m:sets:cartesian_factors m:sets:cartesian_projection cat:sets_cat:Sets.CartesianProducts cat:sets_cat:Sets.CartesianProducts.ElementMethods cat:sets_cat:Sets.CartesianProducts.ParentMethods op:sets_cat:Sets.CartesianProducts.ElementMethods.cartesian_factors op:sets_cat:Sets.CartesianProducts.ElementMethods.cartesian_projection op:sets_cat:Sets.CartesianProducts.ParentMethods.cartesian_factors op:sets_cat:Sets.CartesianProducts.ParentMethods.cartesian_projection op:sets_cat:Sets.ElementMethods.cartesian_product op:sets_cat:Sets.ParentMethods.cartesian_product op:sets_cat:Sets.SubcategoryMethods.CartesianProducts ; survey 1.3

### 001.diagonal
kind: map
statement: Δ_X:X→X×X, x↦(x,x), the pairing ⟨id,id⟩; and the symmetry X×Y→Y×X, (x,y)↦(y,x).
as-functor: Δ:Id⇒(−)×(−) and the symmetry are natural transformations of functors on Sets and Sets×Sets.
why: none
origin: derived 001.product 001.identity
compute: always.
engines: CAP: CartesianBraiding (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Limits.diag
needs: 001.product
test: Δ(3)=(3,3). not: the symmetry of X×X is the identity for X=[2].
from: api:001-A17 ; Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts

### 001.coproduct
kind: universal
statement: For a family (X_i)_{i∈I} over any set I, ⊔X_i={(i,x):x∈X_i} with injections ι_i(x)=(i,x), which are injective with disjoint images covering ⊔X_i; for f_i:X_i→T a unique [f_i] with [f_i]∘ι_i=f_i.
as-functor: the functor ⊔:Sets^I→Sets, left adjoint of the diagonal.
why: none
origin: native
compute: always as tagged elements; listing by 046.coproduct-traversal when I and the X_i are enumerated.
engines: CAP: Coproduct InjectionOfCofactorOfCoproduct UniversalMorphismFromCoproduct (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: DisjointUnionEnumeratedSets (keepkey=True only) (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_union_enumerated_sets.py) ; SymPy: DisjointUnion (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/sets.py) ; Catlab: universal (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/setcat/Colimits.jl)
formal: mathlib CategoryTheory.Limits.Types.coproductColimitCocone, CategoryTheory.Limits.Types.binaryCoproductCocone
needs: 001.initial
test: {1,2,3}⊔{1,2,3} has 6 elements. not: {1,2,3}⊔{1,2,3}≅{1,2,3} because the summands are equal subsets of ℕ.
from: api:001-A18 leaf:001-r18 m:sets:DisjointUnionEnumeratedSets ; survey 1.4

### 001.equalizer
kind: universal
statement: For f,g:X→Y, Eq(f,g)={x:f(x)=g(x)} with inclusion e; for t:T→X with f∘t=g∘t a unique t′ with e∘t′=t.
as-functor: the limit functor on parallel pairs; a natural transformation of pairs restricts to equalizers.
why: none
origin: native
compute: membership when Y has an equality test; a list when X is finite. For X listed and infinite a listing may stall, and emptiness is undecidable (Hilbert's tenth problem for f:ℤ^n→ℤ, g=0).
engines: CAP: Equalizer EmbeddingOfEqualizer UniversalMorphismIntoEqualizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: equalizer (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.Types.equalizerLimit
needs: none
test: Eq(n↦n², n↦n) on ℤ is {0,1}. not: Eq(f,g)=X whenever f and g have the same image.
from: api:001-A24 leaf:001-r24 ; survey 1.5

### 001.coequalizer
kind: universal
statement: For f,g:A→X, q:X→X/~ with ~ the equivalence relation generated by f(a)~g(a); for h:X→T with h∘f=h∘g a unique h̄ with h̄∘q=h.
as-functor: the colimit functor on parallel pairs.
why: none
origin: native
compute: finite X and listed finite A: union–find. X infinite with equality and A finite: only finitely many elements move, total. A infinite listed: equality in the quotient is semi-decidable only; it contains the word problem.
engines: CAP: Coequalizer ProjectionOntoCoequalizer UniversalMorphismFromCoequalizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: coequalizer (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Colimits.jl)
formal: mathlib CategoryTheory.Limits.Types.coequalizerColimit
needs: 073.generated-equivalence
test: for f,g:{a}→[3] with f(a)=0, g(a)=2 the quotient has 2 elements. not: X/~ has |X|−|A| elements in general (f=g).
from: api:001-A24 leaf:001-r24 ; survey 1.8

### 001.pullback
kind: universal
statement: For f:X→Z, g:Y→Z, X×_Z Y={(x,y):f(x)=g(y)} with projections p,q; for a:T→X, b:T→Y with f∘a=g∘b a unique T→X×_Z Y with these components. Also for families f_i:X_i→Z over any index set (wide pullback; empty family gives Z).
as-functor: the limit functor on cospans.
why: none
origin: native
compute: membership with equality on Z; list for finite X,Y. With X, Y listed the pullback is listed (listed-sets.pullback); an enumeration by rank needs a bound, for instance finite computable fibres of g.
engines: CAP: DirectProduct Equalizer (composed) (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: pullback (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.Types.pullbackLimitCone
needs: 001.product 001.equalizer
test: the pullback of mod 2:[4]→[2] and id is [4] with p=id. not: a:T→X, b:T→Y with f∘a≠g∘b induce a map to the pullback.
from: api:001-A29 leaf:001-r29 api:001-A24 leaf:001-r24 ; survey 1.6

### 001.pushout
kind: universal
statement: For f:A→X, g:A→Y, X⊔_A Y=(X⊔Y)/(f(a)~g(a)) with legs; for h:X→T, k:Y→T with h∘f=k∘g a unique map to T. If f is injective then so is Y→X⊔_A Y, and the square is then also a pullback.
as-functor: the colimit functor on spans.
why: f injective in the last clause: A=[2]→1, A=id→[2] gives pushout 1 and [2]→1 not injective (truth).
origin: derived 001.coproduct 001.coequalizer
compute: as 001.coequalizer. If f is injective with decidable image, every element has a normal form in Y⊔(X∖f(A)) and equality is decidable.
engines: CAP: Colimit (https://github.com/homalg-project/CategoricalTowers/blob/6e7e1c902bcd75efe63cad092bd37198bbde2456/ToolsForCategoricalTowers/gap/Tools.gd) ; Catlab: pushout (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Colimits.jl)
formal: mathlib CategoryTheory.Limits.Types.Pushout.isColimitCocone
needs: 001.coproduct 001.coequalizer
test: the pushout of [3]⊇{2}→[2], 2↦0, has 4 elements. not: legs of a pushout are always injective.
from: api:001-A24 leaf:001-r24 ; survey 1.9

### 001.limit
kind: universal
statement: For a small category J and D:J→Sets, lim D={(x_j)∈∏D_j : D(a)(x_i)=x_j for a:i→j} with projections; for a cone (c_j:T→D_j) a unique T→lim D. The empty diagram gives 1.
as-functor: lim:[J,Sets]→Sets, right adjoint of the constant functor; on α:D⇒D′ it acts by (x_j)↦(α_j(x_j)).
why: none
origin: native
compute: J given by finitely many generating arrows and objects and finite D_j: filter the product, or join along arrows. Relations of J play no role in the formula. Infinite J: elements are programs, equality undecidable.
engines: CAP: Limit ProjectionInFactorOfLimit UniversalMorphismIntoLimit (https://github.com/homalg-project/CategoricalTowers/blob/6e7e1c902bcd75efe63cad092bd37198bbde2456/ToolsForCategoricalTowers/gap/Tools.gd) ; Catlab: limit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.Types.limitConeIsLimit
needs: 001.product 001.equalizer
test: the limit of …→ℤ/8→ℤ/4→ℤ/2 (reductions) is infinite and maps onto each ℤ/2^k. not: the limit of a sequence of nonempty sets is nonempty (ℕ_{≥0}⊃ℕ_{≥1}⊃… has empty limit).
from: api:001-A24 leaf:001-r24 api:001-A17 leaf:001-r17 ; survey 1.10

### 001.colimit
kind: universal
statement: For a small category J and D:J→Sets, colim D=(⊔D_j)/~ with ~ generated by (i,x)~(j,D(a)(x)) for a:i→j; for a cocone (c_j:D_j→T) a unique colim D→T. Its set of points over a connected J with all D_j=1 is 1.
as-functor: colim:[J,Sets]→Sets, left adjoint of the constant functor.
why: none
origin: native
compute: finite graph J and finite D_j: union–find. In general as 001.coequalizer.
engines: CAP: Colimit InjectionOfCofactorOfColimit UniversalMorphismFromColimit (https://github.com/homalg-project/CategoricalTowers/blob/6e7e1c902bcd75efe63cad092bd37198bbde2456/ToolsForCategoricalTowers/gap/Tools.gd) ; Catlab: colimit (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Colimits.jl)
formal: mathlib CategoryTheory.Limits.Types.colimitCoconeIsColimit
needs: 001.coproduct 001.coequalizer
test: the colimit of the constant diagram 1 on a discrete category with 3 objects has 3 elements. not: colim of a diagram of injections has injective legs for every J (two parallel maps [1]→[2] with images 0 and 1).
from: api:001-A24 leaf:001-r24 ; survey 1.10

### 001.limit-map
kind: map
statement: For α:D⇒D′ in [J,Sets], lim α:lim D→lim D′ is the unique map with π′_j∘lim α=α_j∘π_j, and colim α the unique map with colim α∘ι_j=ι′_j∘α_j. For J discrete on two objects these are f×g and f⊔g.
as-functor: the arrow part of 001.limit and 001.colimit.
why: none
origin: derived diagrams-sets.limit-functor diagrams-sets.colimit-functor
compute: as the limits and colimits.
engines: Catlab: universal (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib CategoryTheory.Limits.limMap, CategoryTheory.Limits.colimMap
needs: 001.limit 001.colimit
test: (n↦n+1)×(n↦2n) sends (1,5) to (2,10). not: colim α is injective whenever all α_j are (from the span 1←∅→1 to 1←1→1 it is [2]→1).
from: api:001-A20 leaf:001-r20

### 001.filtered-colimit
kind: universal
statement: For filtered J, x∈D_i and y∈D_j have equal image in colim D iff D(a)(x)=D(b)(y) for some a:i→k, b:j→k; every element comes from some D_i. Filtered colimits commute with finite limits in Sets.
as-functor: the restriction of 001.colimit to filtered shapes; it preserves finite limits.
why: filtered: for J discrete with two objects, colim(1×1)=2 points but colim 1×colim 1 has 4. finite limits: colim_n ∏_{k∈ℕ}[n] is the set of bounded sequences, not ∏_{k∈ℕ}ℕ (truth).
origin: native
compute: representatives always; equality semi-decidable, decidable when all transition maps are injective or a stabilisation index is supplied.
engines: none
formal: mathlib CategoryTheory.Limits.Types.FilteredColimit.colimit_eq_iff
needs: 001.colimit 001.limit
test: colim([1]⊆[2]⊆[3]⊆…)=ℕ. not: the criterion holds for spans (in 1←1→1 the two points are identified, but the two outer objects have no common target).
from: api:001-A24 ; survey 1.11; Mathlib.CategoryTheory.Limits.Types.Filtered

### 001.increasing-union
kind: universal
statement: For a set A and a directed family of subsets A_i⊆A (i in a directed poset, A_i⊆A_j for i≤j), ⋃A_i⊆A is the colimit of the A_i and inclusions.
as-functor: colimit of a functor from a directed poset to the poset Sub(A), preserved by Sub(A)→Sets.
why: directed: for A_1=A_2={0} indexed by a discrete pair the colimit is [2] and the union is {0} (truth).
origin: derived 001.filtered-colimit 006.join
compute: membership semi-decidable for listed directed families with decidable members; decidable when an index containing x is computable from x.
engines: none
formal: mathlib CategoryTheory.Limits.Types.FilteredColimit.isColimitOf' (criterion: jointly surjective and eventually injective) ; new for the cocone of the subsets A_i ⊆ ⋃A_i
needs: 001.filtered-colimit 006.join
test: ℤ[x] as a set is the union of the sets of polynomials of degree <n. not: the union of {0,1} and {1,2} is the colimit of the discrete pair of these sets.
from: api:001-A24 ; survey 1.11

### 001.extensivity
kind: theorem
statement: In Sets: X×(⊔Y_i)≅⊔(X×Y_i) by the canonical map; more generally every colimit is preserved by pullback along any map (universal colimits); Sets/(X⊔Y)≃Sets/X×Sets/Y; injections of a coproduct are disjoint monos.
as-functor: natural isomorphisms between functors of X and the family (Y_i).
why: none
origin: native
compute: the two maps are tag manipulations, always computable.
engines: CAP: DirectProduct Coproduct (maps composed) (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.types.finitaryExtensive (Sets is extensive), CategoryTheory.FinitaryExtensive.mono_ι, CategoryTheory.FinitaryExtensive.isPullback_initial_to_sigma_ι, CategoryTheory.FinitaryExtensive.isVanKampen_finiteCoproducts (finite coproducts) ; new for universality of all colimits (CategoryTheory.IsUniversalColimit) and for Sets/(X⊔Y)≃Sets/X×Sets/Y
needs: 001.product 001.coproduct 001.pullback
test: [2]×([3]⊔[1])≅([2]×[3])⊔([2]×[1]), 8 elements. not: X⊔(Y×Z)≅(X⊔Y)×(X⊔Z) (X=Y=Z=1 gives 2 and 4).
from: api:001-A24 ; Mathlib.CategoryTheory.Extensive

### 001.hom-set
kind: universal
statement: For sets X,Y the set Y^X=Hom(X,Y) with 001.evaluate; for every h:Z×X→Y a unique ĥ:Z→Y^X with ev∘(ĥ×id)=h. X=∅ gives a one-point set; Y=∅ and X≠∅ gives ∅.
as-functor: Hom:Sets^op×Sets→Sets, (u:X′→X, v:Y→Y′)↦(f↦v∘f∘u); Y↦Y^X is right adjoint to −×X.
why: none
origin: native
compute: elements as programs always; a list and equality for finite X and listed Y (product over X). For infinite X and |Y|≥2 the set is uncountable, equality undecidable.
engines: CAP: ExponentialOnObjects CartesianLambdaIntroduction (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: FiniteSetMaps cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_maps.py) ; GAP: EnumeratorOfTuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib CategoryTheory.Functor.hom, CategoryTheory.MonoidalClosed
needs: 001.map 001.product
test: Hom([2],[3]) has 9 elements, Hom([0],[2]) has 1. not: Hom([1],[0]) has 1 element.
from: api:001-A05 leaf:001-r05 api:001-A26 leaf:001-r26 api:001-A27 leaf:001-r27 m:sets:FiniteSetMaps m:sets:FiniteSetMaps_MN m:sets:FiniteSetMaps_Set cat:homsets:Homsets con:Homsets op:homset:Hom op:homset:End op:homset:Homset.domain op:homset:Homset.codomain ; survey 1.12

### 001.curry
kind: map
statement: The bijection Hom(Z×X,Y)≅Hom(Z,Y^X), h↦ĥ, ĥ(z)(x)=h(z,x), inverse k↦ev∘(k×id).
as-functor: natural isomorphism of functors Sets^op×Sets^op×Sets→Sets.
why: none
origin: derived 001.hom-set 001.evaluate
compute: always, on programs.
engines: CAP: CartesianLambdaIntroduction DirectProductToExponentialRightAdjunctMorphism (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Equiv.curry
needs: 001.hom-set
test: currying addition ℕ×ℕ→ℕ gives n↦(m↦n+m), whose value at 2 sends 3 to 5. not: Hom(X×Z,Y)≅Hom(X,Y)×Hom(Z,Y).
from: api:001-A11 leaf:001-r11 api:001-A26 leaf:001-r26 ; Mathlib.Logic.Equiv.Basic

### 001.image
kind: universal
statement: im f={y:∃x f(x)=y}⊆Y with f=m∘e, e:X→im f surjective, m injective; for every factorisation f=j∘k with j injective a unique im f→dom j over Y.
as-functor: the image factorisation is the functor 041.image-factorization on Arr(Sets).
why: none
origin: native
compute: listed when X is listed; membership decidable for finite X, semi-decidable for listed X; cardinality for finite X.
engines: CAP: ImageObject ImageEmbedding CoastrictionToImage (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Sage: image_set (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_map_cy.pyx) ; Sage: image (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py) ; GAP: ImagesSource (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.Limits.Types.isImage
needs: 001.is-injective 001.is-surjective
test: the image of n↦n² on ℤ/8 is {0,1,4}. not: the image of every map defined on a 3-element set has 3 elements (x² on {−1,0,1} has image {0,1}).
from: api:001-A22 leaf:001-r22 m:sets:image_set op:sets_cat:Sets.MorphismMethods.image op:enumerated_sets:EnumeratedSets.ParentMethods.map ; survey 1.7

### 001.coimage-image
kind: comparison
statement: For f:X→Y let R=X×_Y X with q:X→X/R; the unique c:X/R→im f with c∘q=e is bijective. So every surjection is the coequalizer of its kernel pair and Sets is regular.
as-functor: a natural isomorphism of functors Arr(Sets)→Sets.
why: none
origin: derived 001.quotient 001.image 001.quotient-map
compute: c always; c^{-1} by search in listed X, total because e is surjective.
engines: CAP: CoastrictionToImage ImageObject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Setoid.quotientKerEquivRange
needs: 001.quotient 001.image 001.quotient-map
test: ℤ/(a~b iff a²=b²) ≅ {n² : n∈ℤ}. not: X/R≅Y for every f.
from: api:001-A25 leaf:001-r25 ; Mathlib.Data.Setoid.Basic

### 001.factor-through-mono
kind: method
statement: For an injective j:J→Y and h:W→Y with im h⊆im j, the unique k:W→J with j∘k=h; no such k exists if im h⊄im j.
as-functor: Hom(W,J)→{h∈Hom(W,Y):im h⊆im j} is a bijection, natural in W.
why: containment: h=id:[2]→[2], j:{0}→[2] (truth).
origin: native
compute: when j has a computable partial inverse, or J is listed and Y has an equality test (search ends by containment).
engines: CAP: Lift IsLiftable (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: universal (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Limits.jl)
formal: mathlib Function.Injective.factorsThrough
needs: 001.is-injective 001.image
test: n↦4n:ℤ→ℤ factors through n↦2n by n↦2n. not: n↦n+1 factors through n↦2n on ℤ.
from: api:001-A22 leaf:001-r22

### 001.quotient
kind: universal
statement: For an equivalence relation R⊆X×X, X/R with surjection q and q(x)=q(y) iff (x,y)∈R; for f:X→T constant on classes a unique f̄:X/R→T with f̄∘q=f. For an arbitrary relation S the quotient by the generated equivalence relation.
as-functor: the functor from sets with an equivalence relation and relation-preserving maps to Sets, left adjoint to Y↦(Y,equality).
why: none
origin: native
compute: elements by representatives; equality iff R decidable; a list of classes for finite X.
engines: GAP: EquivalenceClasses EquivalenceRelationByPairs (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; Sage: DisjointSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/disjoint_set.pyx) ; CAP: Coequalizer (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Quotient, Quot
needs: 001.equal-elements 001.subset-by-predicate
test: ℤ/(a~b iff 3|a−b) has 3 elements. not: every class of X/R has a canonical representative (choice of one in each class of ℝ/ℚ needs choice).
from: api:001-A25 leaf:001-r25 con:Quotients cat:sets_cat:Sets.Quotients cat:sets_cat:Sets.Quotients.ParentMethods op:sets_cat:Sets.SubcategoryMethods.Quotients ; survey 1.8

### 001.quotient-map
kind: map
statement: f:X→T descends to X/R iff (x,y)∈R implies f(x)=f(y), and then uniquely. For f:X→Y with f×f mapping R into R′ a unique X/R→Y/R′ commutes with the projections.
as-functor: the mediator of 001.quotient; on relation-preserving maps the arrow part of the quotient functor.
why: constancy: n↦n on ℤ does not descend to ℤ/2→ℤ (truth).
origin: native
compute: evaluation by a representative always; the hypothesis is decidable for a finite list of generating pairs and equality on T.
engines: Catlab: universal (checks the hypothesis) (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/skelfinsetcat/Colimits.jl) ; CAP: UniversalMorphismFromCoequalizer (does not check it) (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib Quotient.lift, Quotient.map
needs: 001.quotient
test: n↦n² descends to ℤ/3→ℤ/3 with value 1 at the class of 2. not: n↦⌊n/2⌋ descends to ℤ/3→ℤ/3.
from: api:001-A25 leaf:001-r25 ; survey 1.8

### 001.powerset
kind: constructor
statement: P(X) = the set of subsets of X, with ∈_X⊆X×P(X); P(f):P(X)→P(Y), A↦f[A]. |P(X)|=2^{|X|} and there is no surjection X→P(X).
as-functor: P:Sets→Sets covariant by direct image. P is not the left Kan extension of its restriction to finite sets: that extension is 001.finite-subsets.
why: none
origin: native
compute: a list for finite X. For infinite X elements are predicates; equality is undecidable.
engines: Sage: Subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py) ; Sage: subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/set.py) ; SymPy: PowerSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/powerset.py) ; GAP: Combinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd)
formal: mathlib CategoryTheory.ofTypeFunctor, Set
needs: 001.image 001.subobject-classifier
test: P([3]) has 8 elements; P(f)({0,1})={0} for constant f=0. not: P(f)(A∩B)=P(f)(A)∩P(f)(B) for all f (f:[2]→1, A={0}, B={1}).
from: api:001-A14 leaf:001-r14 api:001-A19 leaf:001-r19 m:sets:subsets ; survey 1.12; partial claims and Kan extension

### 001.powerset-preimage
kind: functor
statement: P^*(f):P(Y)→P(X), B↦f^{-1}(B); it preserves all unions, intersections and complements, and P^*≅Hom(−,Ω).
as-functor: P^*:Sets^op→Sets; it factors through Boolean algebras, and is self-adjoint on the right: Hom(X,P(Y))≅Hom(Y,P(X)).
why: none
origin: native
compute: on decidable subsets always (compose with f).
engines: CAP: Preimage (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd) ; GAP: PreImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib Set.preimage
needs: 001.subobject-classifier
test: preimage of {1} under n↦n² on ℤ is {1,−1}. not: f^{-1}(f[A])=A for all A (f not injective).
from: api:001-A23 leaf:001-r23 api:001-A27 leaf:001-r27 ; survey 1.6

### 001.image-preimage-adjunction
kind: comparison
statement: For f:X→Y and subsets A⊆X,B⊆Y: f[A]⊆B iff A⊆f^{-1}(B); and f^{-1}(B)⊆A iff B⊆f_*(A) with f_*(A)={y: f^{-1}(y)⊆A}. So f_!⊣f^*⊣f_* on power sets; f[A∩f^{-1}(B)]=f[A]∩B.
as-functor: adjunctions between the posets P(X) and P(Y), natural in f by 006.beck-chevalley.
why: none
origin: native
compute: f^* on decidable subsets; f_!, f_* on finite X with equality on Y.
engines: none
formal: mathlib Set.image_preimage, Set.kernImage
needs: 001.powerset 001.powerset-preimage
test: for f=n↦n² on ℤ, f_*({1}) is the set of non-squares; it does not contain 1, since −1∉{1}. not: f_!=f_* for every f.
from: api:001-A23 leaf:001-r23 ; Mathlib.Data.Set.Lattice.Image

### 001.subobject-classifier
kind: universal
statement: Ω={false,true} with true:1→Ω: for each injective i:S→X a unique χ_S:X→Ω making S the pullback of true; so subsets of X = maps X→Ω, x∈S iff χ_S(x)=true.
as-functor: Sub≅Hom(−,Ω) as functors Sets^op→Sets.
why: two truth values: classical logic (choice). For subsets given by programs χ_S is computable iff S is decidable.
origin: native
compute: from χ to S always; from S to χ for decidable membership.
engines: CAP: SubobjectClassifier ClassifyingMorphismOfSubobject (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi) ; Catlab: Subobject (https://github.com/AlgebraicJulia/Catlab.jl/blob/d1ea121e76d39c323c60a8a8fa9da5fa813f2988/src/categorical_algebra/setcats/Subsets.jl)
formal: mathlib CategoryTheory.Subobject.Classifier
needs: 001.pullback 001.is-injective
test: χ of the even integers sends 3 to false. not: every map ℕ→Ω is computable.
from: api:001-A14 leaf:001-r14 ; survey 1.5

### 001.subset-by-predicate
kind: constructor
statement: For p:X→Ω the subset {x∈X:p(x)} with its inclusion into X, the pullback of true along p.
as-functor: inverse of S↦χ_S; contravariant in X by substitution p↦p∘f.
why: none
origin: derived 001.subobject-classifier 001.pullback
compute: membership when p is computable; a list for finite X; for infinite listed X a listing (046.subset-traversal) whose next element may not be found in bounded time.
engines: Sage: ConditionSet (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/condition_set.py) ; SymPy: ConditionSet (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/sets/conditionset.py) ; CAP: FilteredOp (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd)
formal: mathlib Set.ofPred, Set.inclusion
needs: 001.subobject-classifier 001.pullback
test: {n∈ℤ:n²≤9}={−3,…,3}. not: {n∈ℕ: p(n)} is nonempty is decidable for every computable p.
from: api:001-A04 leaf:001-r04 api:001-A35 leaf:001-r35 api:001-A62 leaf:001-r62 api:001-A66 leaf:001-r66 cap:sets.predicate-defined-subsets m:sets:ConditionSet ; survey 1.5

### 001.singleton
kind: map
statement: {·}_X:X→P(X), x↦{x}, injective, with f[{x}]={f(x)}; the union map ⋃:P(P(X))→P(X).
as-functor: natural transformations Id⇒P and P∘P⇒P for direct image; they make P a monad whose algebras are complete join-semilattices.
why: none
origin: native
compute: {x} always with an equality test on X.
engines: none
formal: mathlib Set.singleton, Set.sUnion
needs: 001.powerset
test: ⋃{{1,2},{2,3}}={1,2,3}. not: singleton is natural for preimage (f:[2]→1 has f^{-1}({0})=[2]).
from: api:001-A14 leaf:001-r14 api:001-A27 leaf:001-r27 ; Mathlib.Data.Set.Functor

### 001.finite-subsets
kind: functor
statement: P_fin(X)={A⊆X: A finite} with P_fin(f)(A)=f[A]; it is the free join-semilattice with least element on X. P_fin(X)=P(X) iff X is finite.
as-functor: P_fin:Sets→Sets; it is the left Kan extension of P restricted to finite sets, hence commutes with filtered colimits; a submonad of P.
why: finite A is the definition. Equality P_fin=P fails for ℕ (truth).
origin: native
compute: with an equality test on X: union, membership, equality, image total; a list for finite X, an enumeration 046.finite-subsets-traversal.
engines: Sage: Subsets (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/subset.py) ; GAP: Combinations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Haskell containers: powerSet union (https://hackage.haskell.org/package/containers-0.7/docs/Data-Set.html)
formal: mathlib Finset, Finset.image
needs: 001.powerset
test: P_fin(ℕ) is countably infinite. not: P_fin(f) for preimage is defined for every f (the preimage of {0} under ℕ→1 is infinite).
from: api:001-A03 leaf:001-r03 api:001-A14 leaf:001-r14 api:001-A19 leaf:001-r19 ; Mathlib.Data.Finset.Functor

### 001.multisets
kind: functor
statement: Mult(X)=functions m:X→ℕ of finite support; Mult(f)(m)(y)=Σ_{f(x)=y}m(x); with count(m,x)=m(x), support supp(m)∈P_fin(X), size Σm(x)∈ℕ.
as-functor: Mult:Sets→Sets, underlying the free commutative monoid functor; supp:Mult⇒P_fin and size:Mult⇒const ℕ are natural.
why: finite support: Σ over an infinite fibre is undefined (f:ℕ→1, m=1) (truth).
origin: native
compute: with an equality test on X: total, as finite tables.
engines: Sage: OrderedMultisetPartitionsIntoSets (related) (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/multiset_partition_into_sets_ordered.py) ; GAP: Collected (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib Multiset, Multiset.map, Multiset.count
needs: 001.finite-subsets
test: for {2,2,3}, count of 2 is 2, support {2,3}, size 3; under n↦n mod 1 it maps to {0,0,0}. not: a multiset is determined by its support.
from: api:001-A34 leaf:001-r34 ; Mathlib.Data.Multiset.MapFold

### 001.lists
kind: functor
statement: List(X)=⊔_n X^n, finite sequences; List(f) letterwise; length:List(X)→ℕ; empty word; concatenation; reversal.
as-functor: List:Sets→Sets, underlying the free monoid functor; length:List⇒const ℕ, reversal and occurrence count List⇒Mult natural. Polynomial functor of the family n↦[n].
why: finite sequences: X^ℕ⊔List(X) has no concatenation extending that of List(X) for which every element is a product of letters.
origin: native
compute: always; equality with a test on X; enumeration 046.word-traversal.
engines: Sage: FiniteWords (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/words/words.py) ; GAP: Reversed (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/list.gd)
formal: mathlib CategoryTheory.ofTypeFunctor, List.map
needs: 001.coproduct 001.product
test: List(n↦n+1)([1,1,2])=[2,2,3], length 3. not: List(X)≅Mult(X) naturally ([1,2]≠[2,1]).
from: api:001-A30 leaf:001-r30 api:001-A34 leaf:001-r34 ; Mathlib.Data.List.Basic

### 001.tuples
kind: constructor
statement: X^n=Hom([n],X) with components π_i, empty tuple X^0=1, and the bijection cons:X×X^n→X^{n+1}, (x,v)↦(x,v_0,…,v_{n−1}).
as-functor: (−)^n:Sets→Sets; contravariant in [n] by reindexing; cons is natural in X.
why: finite n is only the shape; X^I for any set I is 001.hom-set.
origin: derived 001.hom-set 001.finite-set
compute: always.
engines: GAP: Tuples NrTuples (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd) ; Sage: Tuples (https://github.com/sagemath/sage/blob/10.9/src/sage/combinat/tuple.py)
formal: mathlib Fin.cons, Fin.consEquiv
needs: 001.hom-set 001.finite-set
test: [2]^3 has 8 elements. not: cons is a bijection X×X^n→X^n.
from: api:001-A45 leaf:001-r45 ; survey 1.12

### 001.finitely-supported-functions
kind: constructor
statement: For a set I and a pointed set (Y,y_0), Y^{(I)}={f:I→Y : supp f={i:f(i)≠y_0} finite}⊆Y^I with evaluations at i and the insertion ι_i(y)(j)=y if j=i, else y_0. For I finite it is Y^I.
as-functor: covariant in (Y,y_0) for pointed maps. In I: covariant for injections (extension by y_0), contravariant for maps with finite fibres; covariant for all maps only when Y is a commutative monoid with unit y_0, by summing over fibres.
why: finite support: without it Y^I. finite fibres: the pullback of f with f(0)≠y_0 along ℕ→1 has infinite support (truth).
origin: native
compute: with equality tests on I and on being y_0: finite tables, equality decidable; enumeration 046.finite-support-traversal.
engines: none
formal: mathlib Finsupp (needs a zero, not an additive structure)
needs: 062.point
test: for I=ℕ, Y=(ℤ,0) the element x↦(0:3,2:5) is the polynomial 3+5x². not: for I=ℕ and Y=([2],0), Y^{(I)}=Y^I.
from: api:001-A45 ; Mathlib.Data.Finsupp.Defs, survey 5.7

### 001.indexed-pairs
kind: constructor
statement: For a set I and family (X_i)_{i∈I}, the dependent sum Σ_{i}X_i→I and the dependent product ∏_{i}X_i = set of sections of that map.
as-functor: values at (X_i)∈Sets^I of the left and right adjoints of Sets→Sets^I; see 060.sum and 060.dependent-product for a change of base.
why: none
origin: derived 001.coproduct 001.product
compute: as the coproduct and product.
engines: none
formal: mathlib Sigma, Equiv.piEquivSubtypeSigma
needs: 001.coproduct 001.product
test: Σ_{i∈[3]}[i] has 0+1+2=3 elements, ∏_{i∈[3]}[i+1] has 1·2·3=6. not: ∏_{i∈[3]}[i] is nonempty.
from: cap:sets.indexed-families ; Mathlib.Data.Sigma.Basic

### 001.evaluate-at-points
kind: map
statement: The bijection X≅Hom(1,X), x↦(∗↦x); under it f∘x=f(x). Points separate maps: f=g iff f∘x=g∘x for all x:1→X.
as-functor: natural isomorphism Id≅Hom(1,−); Id is represented by 1, and 1 is a separator.
why: none
origin: native
compute: always.
engines: none
formal: mathlib CategoryTheory.coyoneda (unit object), Equiv.funUnique
needs: 001.terminal 001.hom-set
test: the point 5:1→ℤ composed with n↦n+1 is the point 6. not: maps of G-sets are determined by their values on fixed points.
from: api:001-A05 api:001-A01 ; Mathlib.CategoryTheory.Yoneda

### 001.fibre
kind: method
statement: For f:X→Y and y:1→Y, f^{-1}(y)={x:f(x)=y}, the pullback of f along y, with inclusion into X; X=⊔_{y}f^{-1}(y).
as-functor: value at y of the functor 060.to-families; natural for squares over a fixed y.
why: none
origin: derived 001.pullback
compute: membership with equality on Y; a list for finite X. For listed X no bound is known without extra data.
engines: Sage: fibers (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/finite_set_map_cy.pyx) ; GAP: PreImagesElm (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd) ; CAP: Preimage (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gd)
formal: mathlib Set.preimage, Equiv.sigmaFiberEquiv
needs: 001.pullback
test: the fibre of n↦n² on ℤ over 4 is {2,−2}, over 3 empty. not: all fibres of a surjection have the same size.
from: api:001-A22 leaf:001-r22 m:sets:fibers m:sets:fibers_args m:sets:inverse_family

### 001.generated-subset
kind: method
statement: For a set X, a subset S⊆X and a family of maps (or a relation R⊆X×X), the least subset C⊇S with g(C)⊆C for each g; C=⋃_n C_n with C_0=S, C_{n+1}=C_n∪⋃g[C_n]. The level of x is the least n with x∈C_n.
as-functor: least fixed point of a monotone map on P(X); functorial for maps commuting with the generators.
why: none
origin: native
compute: with S and the successors of each element finite and listed: breadth-first listing, each element at a finite position; membership semi-decidable, decidable for finite C. Depth-first search need not reach every element of an infinite C.
engines: Sage: RecursivelyEnumeratedSet graded_component breadth_first_search_iterator (https://github.com/sagemath/sage/blob/10.9/src/sage/sets/recursively_enumerated_set.pyx) ; GAP: TransitiveClosureBinaryRelation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Relation.ReflTransGen
needs: 001.powerset 001.image
test: from {1} under n↦2n and n↦3n the level of 6 is 2. not: from {1} under n↦2n one reaches 6.
from: cap:sets.recursive-enumeration m:sets:RecursivelyEnumeratedSet m:sets:RecursivelyEnumeratedSet_generic m:sets:RecursivelyEnumeratedSet_forest m:sets:RecursivelyEnumeratedSet_graded m:sets:RecursivelyEnumeratedSet_symmetric m:sets:seeds m:sets:roots m:sets:children m:sets:graded_component m:sets:graded_component_iterator m:sets:elements_of_depth_iterator m:sets:breadth_first_search_iterator m:sets:depth_first_search_iterator m:sets:naive_search_iterator m:sets:search_forest_iterator m:sets:map_reduce

### 001.cantor
kind: theorem
statement: No map X→P(X) is surjective: {x:x∉f(x)} is missed by f. Hence |X|<|P(X)|.
as-functor: a statement for each X; the missed subset is a function of f, natural for bijections of X.
why: none
origin: native
compute: the missed subset is decidable when f takes decidable values uniformly.
engines: none
formal: mathlib Function.cantor_surjective
needs: 001.powerset
test: the set of maps ℕ→{0,1} has no surjection from ℕ. not: there is no injection X→P(X).
from: api:001-A14 ; Mathlib.Logic.Function.Basic

### 001.schroeder-bernstein
kind: theorem
statement: Injections f:X→Y and g:Y→X yield a bijection h:X→Y with h(x)∈{f(x)}∪g^{-1}(x).
as-functor: a construction on pairs of injections, equivariant for pairs of bijections; not a functor on all pairs of maps.
why: none
origin: native
compute: not computable in general from f and g as programs: deciding the case of x needs membership in the images and an unbounded backward search; computable when images are decidable and backward chains are bounded.
engines: none
formal: mathlib Function.Embedding.schroeder_bernstein
needs: 001.is-injective 001.is-bijective
test: n↦2n and n↦2n between ℤ and ℤ give some bijection. not: injections X→Y and Y→X are themselves bijections.
from: api:001-A26 ; Mathlib.SetTheory.Cardinal.SchroederBernstein

### 001.approximate-real
kind: method
statement: For x∈ℝ and rational ε>0 the set A_{x,ε}={(q,δ)∈ℚ×ℚ_{>0}: δ≤ε, |x−q|<δ} is nonempty; a rational approximation is a point of it. For z∈ℂ the same with q∈ℚ² and |z−(a+ib)|<δ.
as-functor: a section over (x,ε) of the projection A→ℝ×ℚ_{>0}, A={(x,ε,q,δ)}; no choice is continuous in x with values in the discrete ℚ, so the output is a point of the fibre, not a function of x.
why: ε>0: for ε=0 the fibre is empty (truth).
origin: native
compute: x given by algebraic data or by a Cauchy program with modulus.
engines: none
formal: mathlib exists_rat_btwn (existence: exists_rat_btwn)
needs: 001.number-sets 001.fibre
test: (7/5, 1/50) lies in A_{√2, 1/10}. not: (3/2, 1/100) lies in A_{√2, 1/10}.
from: api:001-A59 leaf:001-r59 api:001-A65 leaf:001-r65 ; Mathlib.Algebra.Order.Archimedean.Basic

### 001.extended-reals
kind: constructor
statement: ℝ∪{−∞,+∞} as a linearly ordered set with inclusion of ℝ, the subset {−∞,+∞}, and for a∈ℝ the punctured line ℝ∖{a} with its inclusion.
as-functor: objects and monos of Sets; the two-point extension is the free addition of a least and a greatest element to a linear order.
why: none
origin: native
compute: as ℝ.
engines: none
formal: mathlib EReal
needs: 001.number-sets
test: every nonempty subset of ℝ∪{±∞} has a supremum; sup ℕ=+∞. not: addition on ℝ extends to a group structure on ℝ∪{±∞}.
from: api:001-A71 leaf:001-r71 ; Mathlib.Data.EReal.Basic

### 001.mono-epi-factorisation
kind: comparison
statement: (surjections, injections) is an orthogonal factorisation system: for a commuting square m∘u=v∘e with e surjective and m injective there is a unique diagonal d with d∘e=u and m∘d=v. Surjections are stable under pullback, injections under pushout.
as-functor: the unique diagonal is natural in squares.
why: none
origin: native
compute: d(e(x))=u(x): evaluation by a preimage under e, search in listed source.
engines: CAP: Lift (https://github.com/homalg-project/FinSetsForCAP/blob/eab50015556470da2bf0243993d4657538b4ceaf/gap/FinSets.gi)
formal: mathlib CategoryTheory.Limits.Types.monoFactorisation, CategoryTheory.Limits.Types.isImage, CategoryTheory.StrongEpi
needs: 001.is-injective 001.is-surjective 001.image
test: in the square with e:[2]→1, m=id_1 the diagonal is id_1. not: in rings every epimorphism has this lifting property against injections (ℤ→ℚ against itself).
from: api:001-A22 ; Mathlib.CategoryTheory.Limits.Shapes.StrongEpi
