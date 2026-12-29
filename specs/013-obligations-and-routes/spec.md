# Obligations, regions, extensions and route answers

**Status:** required in version 1, milestones v1.24, v1.10, v1.12, v1.25 and v1.14 in dependency order. **Depends on:** [011-rankings-and-frames](../011-rankings-and-frames/spec.md) v1.23 (T017).

An implementation that covers only a part of a category must be able to say which part, and a program must be able to compute what is missing. Both need a vocabulary in which the full operation, the parts of its source, and the relations between the parts are stated and proved. A second vocabulary is needed for forgetful functors: when two composites have the same ends, one of three answers says what the unqualified expression means. This feature supplies both vocabularies. The rules for authors are in [obligations.md](obligations.md).

## The mathematics

**An operation has a full source.** The operation "element at position `k`" of enumerated sets is the natural isomorphism from the functor of positions to the functor of carriers on the category of enumerated sets with position-preserving maps. A program that handles finite sets only computes its restriction along the inclusion of the subcategory of finite objects. The operation itself does not change. In the same way the cardinality is an operation on all sets, with cardinals as values; a program that counts finite sets covers a part, and `|ℤ| = ℵ₀` is a value outside this part.

**A part is a named subcategory.** It consists of a property of objects that is invariant under isomorphism and a class of maps that contains the identities and is closed under composition. If all maps are taken, the part is a full subcategory and its inclusion is fully faithful. Finite sets with injective maps are a part with fewer maps. The preimage of a part along any functor is again a part.

**A part seldom determines the whole.** The restriction of a functor `F` to a full part determines `F` if `F` is the pointwise left Kan extension of the restriction, or if it is the pointwise right Kan extension. These are two different conditions. For the positions and for the carriers of enumerated sets the left one holds for the finite objects, because an enumerated set is the union of its initial segments. It fails for the power set with direct images. The right one holds for the abelianization of groups, from abelian groups. A natural transformation is determined by its components on the part if its source is a left extension or its target a right one.

**Two routes need an answer.** From a ring there is a route to magmas through the additive group and one through the multiplicative monoid. The two functors are not isomorphic. Their composites to sets are equal. From an algebra there are two routes to abelian groups, through modules and through rings, and these are isomorphic by a transformation with identity components. The same algebra `A` over `R` is a module over `R` and a module over itself. Both readings are in use, and no theorem decides between them; the author of an implementation that offers algebras does.

## User stories

1. **State an operation (P1).** An author of a formal declaration registers an operation with its source, its class of maps, its laws and one example. *Independent test:* a row without a law that relates two evaluations, and a row whose declaration has other ends, are refused at elaboration.
2. **Name a part (P1).** An author registers the finite and the infinite enumerated sets, the fact that these two parts are disjoint and cover everything, and one object of each. *Independent test:* the snapshot contains the rows, and each names a theorem.
3. **Extend from a part (P1).** An author proves that `nth` is determined on all enumerated sets by finite ones and registers the computation. *Independent test:* the row is refused if the theorem is replaced by one about another functor.
4. **Answer every pair of routes (P1).** An author who declares a structural functor sees the new pairs of routes and must answer them, or state the question that is left, before the commit. *Independent test:* without the comparison of the two routes from algebras to additive groups, the report prints `UNANSWERED` and exits 1.
5. **Leave a question to an implementation (P1).** The author of an implementation that offers algebras reads both routes to modules, what they do to an object and to a map, and what each possible answer needs, and answers in the manifest. *Independent test:* `--json` for `cat.associative_algebras` contains the open pair with its two names and the steps of both routes, without a Lean term. After the next publication the answer is a row with the same identifier.

## Requirements

- **FR-001** The registry has the row kind `obligation` with the fields and checks of [obligations.md](obligations.md#2-the-obligation-row). Every obligation states the sentence of its catalogue item, and names its full source category, the class of maps on which it acts or is natural, and its kind.
- **FR-002** Every region is a subcategory given by a property of objects that is invariant under isomorphism and a class of maps. The property has a registered object inside it and one outside it, with a Lean proof for both. If no class is named, the region is the full subcategory.
- **FR-003** Relations between regions, the parameters for which a constructor lands in a region, the behaviour of regions along functors, and the absence of maps between regions are theorems. The rows name them.
- **FR-004** The category of enumerated sets with position-preserving maps is defined. The element at a position is a natural isomorphism on it, and initial segments are endofunctors with a natural inclusion.
- **FR-005** The functor of positions and the functor of carriers are proved to be pointwise left Kan extensions of their restrictions to the finite objects.
- **FR-006** An extension row requires the side, left or right, and the pointwise Kan extension theorem of this side, a plan that calls the operation only on the region, a proof that the plan computes the operation, and the list of the other obligations that the plan calls.
- **FR-007** A program compares obligation rows with the catalogue items and reports a sentence that differs from the item, a source that is narrower than the statement, a hypothesis without a reason, an operation that is not stated as a functor, a missing partner of a category with chosen data, and a wire form for an item that is not computable.
- **FR-008** Every operation that a statement of version 1 invokes has an obligation row under the identifier of its catalogue item. A functor that is no item of the catalogue and is a composite of operations with rows, such as `ArrowDiagonal()` and `SelectPoint(0)`, is published with its body and has no obligation row.
- **FR-009** For a category the registry computes all routes along structural functors, inclusions and conversions, their classes under invertible cells, and the pairs of classes without an answer. A commit that leaves a pair without an answer and does not register it as open is refused.
- **FR-010** A pair of routes is answered by an invertible cell, by a preferred route, or by two names together with a proof that the routes are not isomorphic.
- **FR-011** Every independent loop of cells is discharged: all its components are identities, or a theorem states that the composite is the identity.
- **FR-012** The pairs that arise from rings, associative algebras, modules, coordinatized modules and the coslice under a two-element set are answered.
- **FR-013** Tests keep the refusals: a transformation that is not invertible does not answer a pair, a transformation with constant components cannot be typed as an isomorphism, and a base ring functor marked structural leaves an unanswered pair.
- **FR-014** The rows are printed by kind as JSON, and the report of routes is an executable.
- **FR-015** A class of maps is a `MorphismProperty` that contains the identities and is closed under composition, registered under a name, with a map inside that is not an isomorphism and a map outside. Inclusions between classes and the behaviour of classes along functors are theorems.
- **FR-016** A pair of routes can be registered as open, with its question and a name for each route. The answer that an implementation publishes in its manifest becomes a choice row with the identifier of the open pair. In version 1 the pair of the two modules of an associative algebra is open in v1.12 and answered in v1.14.
- **FR-017** For every pair the report prints as data the routes as named functors, the action of each functor on an object and on a map in words, the published answer, and the question of an open pair.
- **FR-018** Each milestone has a Lean file in `LeanCategories/Demo/` that prints values of the registered functions, so that a reader can judge the mathematics without reading proofs.
- **FR-019** After the preferred module route is settled, the complete registry snapshot is recorded with its pinned revision and an additivity check that detects any changed or removed baseline row.

## Success criteria

- **SC-001** `lake exe cas-catalogue-snapshot --kind obligation | grep -c '"id"'` prints 31 after v1.10 and 33 after v1.25, and `--kind extension` prints exactly the row `ext.046.nth.finite`.
- **SC-002** `#print axioms` of the two Kan extension theorems lists only `propext`, `Classical.choice` and `Quot.sound`.
- **SC-003** `python3 scripts/check_statement.py` prints `statements: <n> rows, 0 findings`.
- **SC-004** `lake exe cas-catalogue-routes --all` ends with `result: 0 unanswered, 0 coherence equations open` and exits 0.
- **SC-005** The report for `cat.rings` shows two classes at monoids, semigroups and magmas and one class at sets.
- **SC-006** `lake exe cas-catalogue-routes --all` prints `left to implementations: 1` after v1.25 and `left to implementations: 0` after v1.14.
- **SC-007** The snapshot of the obligation `002.cardinality` has the source `cat.sets`, and the regions `clf.sets.finite` and `clf.sets.infinite` are registered with a cover and a disjointness theorem.

## Edge cases

- The empty enumerated set is finite, has no position, and is the initial object of the category with position-preserving maps.
- The power `E⁰` has one element for every `E`, so it is finite although `E` may be infinite. The power `Eⁿ` of the empty set for `n ≥ 1` is empty.
- A category without a registered region has one part, called `all`.
- A class of maps need not contain all isomorphisms. The position-preserving maps of enumerated sets do not, because a bijection can move positions. Such a class is registered with the result `respectsIso: false`, and no inclusion of `isos` in it is assumed.
- An implementation that covers the finite and one that covers the infinite objects leave the maps between a finite and an infinite object uncovered.
- A pair of routes in which both routes are the same path does not occur. A cell between a path and itself is an automorphism and is ignored by the report.
- Two different cells may connect the same two classes; they form a loop and fall under FR-011.
