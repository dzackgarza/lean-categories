# partial-maps-sets: Sets with partial maps
objects: sets.
morphisms: partial maps f:X⇀Y: a subset D=dom f⊆X and a map D→Y. (g∘f) has domain {x∈dom f : f(x)∈dom g}. Hom-sets are ordered by extension: f≤f' iff dom f⊆dom f' and f'|_{dom f}=f.
kind: both-none
paired-with: none
equality: f=f' iff equal domains and values; undecidable for programs that may not stop, even at one point. Isomorphisms are the total bijections.
forgets-to: partial-maps-sets.to-pointed, partial-maps-sets.to-relations
parallel-routes: Sets→SetsPart→Sets_* and 062.add-point: `cell partial-maps-sets.total-add-point-comparison`; Sets→SetsPart→Rel: `cell relations-sets.graph-triangle`

### partial-maps-sets.map
kind: constructor
statement: f:X⇀Y as (D⊆X, D→Y), a span X←D→Y with injective left leg, or a map X→Y⊔1, or a single-valued relation.
as-functor: SetsPart(X,Y)≅Sets(X,Y⊔1): the Kleisli category of the monad Y↦Y⊔1.
why: the form X→Y⊔1 computes with a decidable D; a program that may run forever has only a listed domain (computability).
origin: native
compute: value at x∈D; decision x∈D only in the form X→Y⊔1.
engines: Sage: SetsWithPartialMaps (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_with_partial_maps.py) ; GAP: IsSingleValued IsTotal (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib PartialFun, PFun
needs: 001.map 006.from-mono 001.coproduct
test: x↦1/x on ℚ with domain ℚ∖{0}. not: 1/x is a morphism ℚ→ℚ of Sets.
from: cat:sets_with_partial_maps:SetsWithPartialMaps ; survey 1.6, Mathlib.CategoryTheory.Category.PartialFun

### partial-maps-sets.compose
kind: method
statement: dom(g∘f)=f^{-1}(dom g), (g∘f)(x)=g(f(x)); identities are total; associative.
as-functor: composition of spans by pullback.
why: none
origin: native
compute: total on X→Y⊔1 forms.
engines: GAP: CompositionMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib PFun.comp, PFun.dom_comp, PFun.comp_assoc, PartialFun
needs: partial-maps-sets.map 006.preimage
test: (1/x)∘(x−1) on ℚ has domain ℚ∖{1}. not: dom(g∘f)=dom f.
from: none ; survey 1.6

### partial-maps-sets.domain-of-definition
kind: method
statement: dom f⊆X; f is total iff dom f=X. dom(gf)⊆dom f; x∈dom f iff f(x) is defined.
as-functor: lax: for total h, dom(f∘h)=h^{-1}dom f; a map of ordered sets SetsPart(X,Y)→P(X).
why: none
origin: native
compute: decidable for maps X→Y⊔1; semi-decidable for programs.
engines: GAP: PreImagesRange (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib PFun.Dom
needs: partial-maps-sets.map
test: dom(√ on ℤ with values in ℤ)={squares}. not: dom f is determined by the image of f.
from: none ; survey 1.6

### partial-maps-sets.total
kind: functor
statement: Sets→SetsPart, f↦(X,f); faithful, bijective on objects, left adjoint of Y↦Y⊔1.
as-functor: functor on all maps.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib typeToPartialFun (the functor) ; new (left adjoint to adjoining a point)
needs: partial-maps-sets.map
test: n↦n² goes to a total map. not: it is full.
from: op:sets_with_partial_maps:SetsWithPartialMaps.super_categories ; Mathlib.CategoryTheory.Category.PartialFun

### partial-maps-sets.to-pointed
kind: functor
statement: SetsPart→Sets_*, X↦X_+, f↦(f on dom f, ∗ elsewhere and at ∗); an equivalence with quasi-inverse partial-maps-sets.from-pointed.
as-functor: Sets_*(X_+,Y_+)≅SetsPart(X,Y).
why: none
origin: native
compute: total for decidable domains.
engines: none
formal: mathlib partialFunToPointed, partialFunEquivPointed
needs: partial-maps-sets.map 062.add-point
test: the nowhere defined map goes to the zero map. not: it is an isomorphism of categories (objects of Sets_* are not all of the form X⊔1).
from: cat:sets_with_partial_maps:SetsWithPartialMaps ; Mathlib.CategoryTheory.Category.PartialFun

### partial-maps-sets.from-pointed
kind: functor
statement: Sets_*→SetsPart, (X,x)↦X∖{x}, f↦f restricted to {a≠x : f(a)≠y}.
as-functor: functor on all pointed maps; quasi-inverse of partial-maps-sets.to-pointed.
why: decidable equality with base points for computing (computability).
origin: native
compute: total with that test.
engines: none
formal: mathlib pointedToPartialFun
needs: 062.pointed-set partial-maps-sets.map
test: f:([3],0)→([3],0), 0,1↦0,2↦1 goes to {1,2}⇀{1,2}, 2↦1. not: X↦X∖{x} is a functor Sets_*→Sets.
from: none ; Mathlib.CategoryTheory.Category.PartialFun

### partial-maps-sets.total-add-point-comparison
kind: cell
statement: partial-maps-sets.to-pointed∘partial-maps-sets.total≅062.add-point, components identities of X⊔1.
as-functor: natural isomorphism of functors Sets→Sets_*.
why: none
origin: derived partial-maps-sets.total partial-maps-sets.to-pointed 062.add-point
compute: identity.
engines: none
formal: mathlib typeToPartialFunIsoPartialFunToPointed
needs: partial-maps-sets.total partial-maps-sets.to-pointed 062.add-point
test: on n↦n+1 both are the same map of ℕ⊔1. not: the comparison is with 062.forget.
from: none ; Mathlib.CategoryTheory.Category.PartialFun

### partial-maps-sets.to-relations
kind: functor
statement: f↦{(x,f(x)) : x∈dom f}; faithful; image: single-valued relations.
as-functor: SetsPart→Rel, identity on objects, order preserving.
why: none
origin: native
compute: total.
engines: none
formal: mathlib PFun.graph, CategoryTheory.RelCat (the graph and the category of relations) ; new (the functor, its faithfulness and image)
needs: partial-maps-sets.map relations-sets.relation
test: 1/x goes to {(x,y) : xy=1}. not: it is full.
from: none ; survey 1.11

### partial-maps-sets.restrict-extend
kind: method
statement: f|_A for A⊆X with domain A∩dom f. A family f_i with f_i=f_j on dom f_i∩dom f_j has the unique least upper bound ⋃f_i with domain ⋃dom f_i; least element the nowhere defined map. Extension by a default value y_0 gives a total map.
as-functor: SetsPart(X,Y) is a directed-complete partial order with bottom; composition is continuous.
why: compatibility: x↦0 and x↦1 have no common extension (truth). Default extension needs decidable domain (computability).
origin: native
compute: total for decidable domains.
engines: none
formal: mathlib PFun.res (restriction of a total function to a subset) ; new (restriction of a partial map, least upper bounds of compatible families, extension by a default value)
needs: partial-maps-sets.domain-of-definition 006.join
test: ⋃ of n↦n! on [k] over k is the factorial. not: two partial maps always have an upper bound.
from: none ; survey 1.6

### partial-maps-sets.products-and-coproducts
kind: universal
statement: Coproduct X⊔Y; product X⊔Y⊔(X×Y) with projections defined on X⊔(X×Y) and Y⊔(X×Y); zero object ∅; equalizers {x : f(x)=g(x) both defined or both undefined}. All limits and colimits exist.
as-functor: transported from 062 along the equivalence: (X_+×Y_+)∖∗=X⊔Y⊔X×Y.
why: none
origin: derived partial-maps-sets.to-pointed 062.limits 062.colimits
compute: total with decidable domains.
engines: none
formal: new CategoryTheory.Limits.HasLimits and CategoryTheory.Limits.HasColimits for PartialFun, transported along partialFunEquivPointed
needs: partial-maps-sets.to-pointed 062.limits 062.colimits
test: the product of 1 and 1 has 3 points. not: X×Y is the product in SetsPart.
from: none ; survey 1.6
