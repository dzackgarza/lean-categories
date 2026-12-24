# relations-sets: Sets with relations
objects: sets.
morphisms: relations R:X⇸Y, that is subsets R⊆X×Y; composition (S∘R)={(x,z) : ∃y, xRy and ySz}; identity {(x,x)}. Hom-sets are complete Boolean algebras under ⊆ and composition preserves unions in each variable, so this is a 2-category with one 2-cell R⇒R' iff R⊆R'.
kind: both-none
paired-with: none
equality: relations equal iff equal subsets; decidable for finite X,Y. Isomorphisms are the graphs of bijections.
forgets-to: relations-sets.power, relations-sets.converse
parallel-routes: Sets→SetsPart→Rel and Sets→Rel: `cell relations-sets.graph-triangle`; Sets→Rel→Sets by graph and power, and P: `cell relations-sets.power-graph`

### relations-sets.relation
kind: constructor
statement: R⊆X×Y from a predicate on pairs, a list of pairs, an X×Y table of truth values, or a map X→P(Y).
as-functor: a morphism X⇸Y; Hom(X,Y)=P(X×Y)≅Hom(X,P(Y)).
why: none
origin: native
compute: decidable if the predicate is; finite tables for finite X,Y.
engines: GAP: BinaryRelationByElements BinaryRelationOnPoints (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; GAP: GeneralMappingByElements (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib SetRel, CategoryTheory.RelCat
needs: 006.from-predicate 001.product
test: divisibility on ℕ. not: a relation relates every x to exactly one y.
from: m:sets:to_digraph ; survey 1.11, Mathlib.CategoryTheory.Category.RelCat

### relations-sets.compose
kind: method
statement: S∘R; associative with unit Δ_X. As truth-valued tables: matrix product over ({0,1},∨,∧).
as-functor: composition of Rel.
why: finite or bounded middle set for decidability: with Y=ℕ the ∃y is a search (computability).
origin: native
compute: finite Y: |X||Y||Z| steps; listed R,S: listed.
engines: GAP: CompositionMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib SetRel.comp, SetRel.id
needs: relations-sets.relation
test: "parent of"∘"parent of"="grandparent of". not: S∘R=R∘S for X=Y=Z.
from: none ; survey 1.11

### relations-sets.converse
kind: functor
statement: R°={(y,x) : xRy}; (SR)°=R°S°, R°°=R, order preserving.
as-functor: Rel^op→Rel, identity on objects: an isomorphism of categories (dagger).
why: none
origin: native
compute: total.
engines: GAP: InverseGeneralMapping (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib SetRel.inv, SetRel.inv_comp, SetRel.inv_inv, CategoryTheory.RelCat.opEquivalence
needs: relations-sets.relation
test: converse of < is >. not: R°∘R=Δ for every R.
from: none ; survey 1.11

### relations-sets.graph
kind: functor
statement: Γ:Sets→Rel, X↦X, f↦Γ_f={(x,f(x))}; faithful, bijective on objects. R is in its image iff R is total (Δ⊆R°R) and single-valued (RR°⊆Δ); equivalently iff R has a right adjoint in the 2-category Rel, which is then R°.
as-functor: left adjoint of relations-sets.power.
why: none
origin: native
compute: total; from R to f: value by search in Y.
engines: GAP: UnderlyingRelation IsMapping IsSingleValued IsTotal (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib CategoryTheory.RelCat.graphFunctor, CategoryTheory.RelCat.graphFunctor_faithful, Function.graph ; new the characterization of the image by total and single-valued relations and by right adjoints
needs: relations-sets.relation 041.graph
test: Γ_f°∘Γ_f=ker f. not: every relation with full domain is a graph.
from: none ; survey 1.11, Mathlib.CategoryTheory.Category.RelCat

### relations-sets.graph-triangle
kind: cell
statement: partial-maps-sets.to-relations∘partial-maps-sets.total=relations-sets.graph.
as-functor: identity components.
why: none
origin: derived partial-maps-sets.total partial-maps-sets.to-relations relations-sets.graph
compute: identity.
engines: none
formal: new (definitional)
needs: relations-sets.graph partial-maps-sets.total partial-maps-sets.to-relations
test: both send n↦n² to {(n,n²)}. not: they differ for non-injective maps.
from: none ; survey 1.11

### relations-sets.power
kind: functor
statement: X↦P(X), R↦(A↦R(A)={y : ∃x∈A, xRy}).
as-functor: Rel→Sets, right adjoint of Γ: Rel(X,Y)=Sets(X,P(Y)); the induced monad on Sets is the covariant P, and Rel is its Kleisli category.
why: none
origin: native
compute: finite listed A: union of the sets R(x).
engines: GAP: Successors (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; GAP: ImagesSet (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib SetRel.image (R(A)) ; new the adjunction with the graph functor and Rel as the Kleisli category of the power set monad
needs: relations-sets.graph 064.powerset-functors 064.kleisli
test: divisibility: {2,3}↦2ℕ∪3ℕ. not: R(A∩B)=R(A)∩R(B).
from: none ; survey 1.11

### relations-sets.power-graph
kind: cell
statement: power∘graph=P with P(f) the direct image.
as-functor: identity components at P(X).
why: none
origin: derived relations-sets.graph relations-sets.power 006.direct-image
compute: identity.
engines: none
formal: new (Γ_f(A)=f(A))
needs: relations-sets.power relations-sets.graph 006.direct-image
test: both give {1,4} for n↦n² at {1,2}. not: both give the preimage.
from: none ; survey 1.11

### relations-sets.domain-and-range
kind: method
statement: dom R={x : ∃y xRy}, ran R={y : ∃x xRy}, fibres R(x), R°(y); R is total if dom R=X, surjective if ran R=Y, injective if R° is single-valued.
as-functor: dom R=im of R→X; monotone in R.
why: none
origin: derived 001.image relations-sets.relation
compute: finite Y (resp. X), or listed R (semi-decidable).
engines: GAP: Source and Range are the ambient sets (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd) ; GAP: PreImagesRange ImagesSource (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib SetRel.dom, SetRel.cod
needs: relations-sets.relation 001.image
test: R={(0,1),(0,2)}⊆[3]×[3]: dom {0}, ran {1,2}. not: dom(SR)=dom R.
from: none ; survey 1.11

### relations-sets.lattice-operations
kind: method
statement: R∪R', R∩R', complement X×Y∖R; S∘(⋃R_i)=⋃S∘R_i; R⊆R' iff every pair of R is in R'. Residuals: S∘R⊆T iff R⊆S\T iff S⊆T/R.
as-functor: Hom(X,Y) is a complete Boolean algebra; composition preserves arbitrary unions in each variable.
why: composition does not preserve ∩ or complements (truth): R={(0,0)}, R'={(0,1)}, S={(0,0),(1,0)}: S∘(R∩R')=∅, (SR)∩(SR')={(0,0)}.
origin: derived 006.join 006.meet 006.complement
compute: pointwise; residuals need finite quantifier ranges.
engines: GAP: through sets of pairs (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib SetRel (a set of pairs, so a complete Boolean algebra), SetRel.comp_iUnion, SetRel.iUnion_comp ; new residuals
needs: relations-sets.compose 006.join 006.meet 006.complement
test: (<)∪(Δ)=(≤) on ℤ. not: S∘(R∩R')=(S∘R)∩(S∘R').
from: none ; survey 1.11

### relations-sets.properties
kind: decision
statement: For R on X: reflexive Δ⊆R; irreflexive R∩Δ=∅; symmetric R°=R; antisymmetric R∩R°⊆Δ; transitive RR⊆R; total R∪R°=X×X; equivalence, preorder, partial order as conjunctions.
as-functor: predicates on Rel(X,X) invariant under bijections; reflexive, symmetric and transitive are preserved by pullback along any map.
why: none
origin: native
compute: finite X: at most |X|³ tests.
engines: GAP: IsReflexiveBinaryRelation IsSymmetricBinaryRelation IsTransitiveBinaryRelation IsAntisymmetricBinaryRelation IsPreOrderBinaryRelation IsPartialOrderBinaryRelation IsEquivalenceRelation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib SetRel.IsRefl, SetRel.IsIrrefl, SetRel.IsSymm, SetRel.IsTrans, Std.Antisymm, Std.Total, Setoid, IsPreorder, IsPartialOrder
needs: relations-sets.compose relations-sets.converse
test: | on ℕ is a partial order. not: | on ℤ is antisymmetric (1 and −1).
from: none ; survey 1.11

### relations-sets.closures
kind: constructor
statement: Reflexive closure R∪Δ, symmetric R∪R°, transitive R⁺=⋃_{n≥1}R^n, reflexive-transitive R*=⋃_{n≥0}R^n, equivalence closure ⟨R⟩=(R∪R°)*. Each is the least relation with the property containing R.
as-functor: left adjoints of the inclusions into Rel(X,X); reachability: xR*y iff a finite R-path exists.
why: finite X or finite out-neighbourhoods for decidability; for the step relation of a Turing machine R* is undecidable (computability).
origin: native
compute: finite X: boolean matrix closure, |X|³; listed R: listed.
engines: GAP: ReflexiveClosureBinaryRelation SymmetricClosureBinaryRelation TransitiveClosureBinaryRelation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/relation.gd)
formal: mathlib Relation.ReflTransGen, Relation.TransGen, Relation.ReflGen, Relation.EqvGen
needs: relations-sets.compose relations-sets.lattice-operations
test: R={(n,n+1)} on ℤ: R⁺ is <. not: the symmetric closure of a transitive relation is transitive.
from: m:sets:to_digraph ; Mathlib.Logic.Relation

### relations-sets.biproducts
kind: universal
statement: X⊔Y with the graphs of the inclusions and their converses is both product and coproduct in Rel, for any family; ∅ is a zero object. Rel is self-dual and compact closed under ×: Rel(X×Y,Z)≅Rel(Y,X×Z). It lacks equalizers.
as-functor: Γ preserves coproducts, not products.
why: no equalizers: they would split all idempotents, but the idempotent ≤ on [2] does not split, since its fixed subsets form a 3-element lattice and not some P(Y) (truth).
origin: native
compute: total.
engines: none
formal: new CategoryTheory.Limits.HasBinaryBiproducts for CategoryTheory.RelCat, from CategoryTheory.Limits.BinaryBicone
needs: relations-sets.compose 001.coproduct
test: Rel([2],[3])=Rel(1,[2]×[3]) has 64 elements. not: X×Y is the categorical product in Rel.
from: none ; survey 1.11
