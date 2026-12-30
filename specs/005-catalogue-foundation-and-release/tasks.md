# Tasks for classifier foundation, proof-carrying registry and catalogue release [dzackgarza/lean-categories#30](https://github.com/dzackgarza/lean-categories/issues/30)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `005-catalogue-foundation-and-release`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v0.2: Classifiers of properties, structures and operations
Deliverable: classifiers with their fibres, reindexing with its four laws, operation and extension classifiers, and the refusal of duplicate classifiers
Inspect: In `ClassifierTests.lean`, `ReindexTests.lean` and `OperationClassifierTests.lean` check the fibres and the four reindexing laws. Check all fourteen spelling collisions in `ClassifierIdentityTests.lean`.
Acceptance: just test-ci

### Unit U01: T001
Paths: LeanCategories/CategoryTheory/OneCat/Universes.lean, LeanCategories/CategoryTheory/OneCat/Classifier.lean, LeanCategories/CategoryTheory/OneCat/ClassifierTests.lean
Budget: 4h
Agent: standard
- [x] T001 id = "T001"
    order = 0
    prerequisites = []
    requirements = ["FR-001", "FR-002"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "fde012713501f5768656c243b9612bbab84e028f", "url": "https://github.com/dzackgarza/lean-categories/commit/fde012713501f5768656c243b9612bbab84e028f"}]}
    goals = []
    description = "Give the classifier an interface over an ambient model, with the strict 2-category of Mathlib categories as its realization; make `PropertyClassifier` the case that is full, faithful and replete, and prove that `Classifier.ofProperty P` is one; state property, structure and stuff as cumulative classes of the classifying fibre (decisions D1, D2)."
    acceptance = "In ClassifierTests.lean: the commutativity classifier of magmas is a property classifier; the forgetful functor of unital magmas with inverse is faithful and not full."

### Unit U02: T002
Paths: LeanCategories/CategoryTheory/OneCat/Reindex.lean, LeanCategories/CategoryTheory/OneCat/CategoricalPullback.lean, LeanCategories/CategoryTheory/OneCat/ReindexTests.lean
Budget: 4h
Agent: standard
- [x] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = ["FR-003"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "56fcd1ea6315142123855c01e6d208e62c055365", "url": "https://github.com/dzackgarza/lean-categories/commit/56fcd1ea6315142123855c01e6d208e62c055365"}]}
    goals = []
    description = "Prove the universal property of `reindex` from `CategoricalPullback.functorEquiv`, the identity and composition equivalences as theorems, and pasting of pullbacks; add `ClassifierSquare` with its 2-cell and its composition."
    acceptance = "In ReindexTests.lean: reindexing commutativity of magmas along groups gives commutative groups by a proved equivalence; the 2-cell of a composite square is the pasting of the two 2-cells."

### Unit U03: T003
Paths: LeanCategories/CategoryTheory/OneCat/OperationClassifier.lean, LeanCategories/CategoryTheory/OneCat/DiagramExtension.lean, LeanCategories/CategoryTheory/OneCat/OperadicMatching.lean, LeanCategories/CategoryTheory/OneCat/OperationClassifierTests.lean
Budget: 4h
Agent: standard
- [x] T003 id = "T003"
    order = 2
    prerequisites = ["T002"]
    requirements = ["FR-004"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b", "url": "https://github.com/dzackgarza/lean-categories/commit/8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b"}]}
    goals = []
    description = "Declare the arrow and diagram objects, the classifier of n-ary operations Op_n(C), the classifier of extensions of a diagram along a boundary, and the matching condition of operads with the A∞ case, instantiated by associativity and its pentagon (decision D4)."
    acceptance = "In OperationClassifierTests.lean: Op_2(Set) is equivalent to MagmaCat; the associativity extension classifier over it is equivalent to Semigrp."

### Unit U04: T004
Paths: LeanCategories/Algebra/Concrete/Magmas.lean, LeanCategories/CategoryTheory/OneCat/Classifier.lean, LeanCategories/Algebra/Concrete/GroundingTests.lean
Budget: 4h
Agent: standard
- [x] T004 id = "T004"
    order = 3
    prerequisites = ["T003"]
    requirements = ["FR-005"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "1d6f64153732b47ad2742f273e87af8a46af5cb4", "url": "https://github.com/dzackgarza/lean-categories/commit/1d6f64153732b47ad2742f273e87af8a46af5cb4"}]}
    goals = []
    description = "Prove that the E₁-algebras in sets are the monoids, and the pseudomonoid case with strong monoidal 1-morphisms; prove the role components equivalent to `MagmaCat`; build the pullback of two operations over sets and rings as its iterated refinement; host the inverse classifier on monoids and prove groups → monoids fully faithful (decisions D3, D5)."
    acceptance = "In GroundingTests.lean: both equivalences elaborate; an involutive unary operation on a monoid that is not an inverse is refused as a group."

### Unit U05: T005
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean
Budget: 3h
Agent: standard
- [x] T005 id = "T005"
    order = 4
    prerequisites = ["T004"]
    requirements = ["FR-006"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "b649e96a9f2abd0476b31226357b73b6174c94e8", "url": "https://github.com/dzackgarza/lean-categories/commit/b649e96a9f2abd0476b31226357b73b6174c94e8"}]}
    goals = []
    description = "Refuse a second classifier row with the same classifier and host; record the fourteen collisions of issue #30 as fixtures; define the classifiers of lattices as partial orders from their operations."
    acceptance = "In LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean: each fixture registers once and its second spelling is an alias; a duplicate is refused."

## Milestone v2.8: Interpret a registered expression and detect an invalid declaration
Deliverable: Every category and functor row has a denotation. The evaluator recovers it, canonicalization records a certificate, and registration rejects cycles, missing references and ill-typed rows.
Inspect: In `Registry/InterpretationTests.lean` and `SnapshotTests.lean` evaluate the registered families and reconstruct the pullback defining commutative rings. Exercise a cyclic alias and a missing reference.
Acceptance: just test-ci

### Unit U06: T006
Paths: LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 4h
Agent: frontier
- [ ] T006 id = "T006"
    order = 5
    prerequisites = ["T005"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T006 and the passing recipes of its acceptance"}
    goals = []
    description = "Write one evaluator for the expression language of categories and functors, defined by recursion on the expression, with no case for a particular identifier. A constructor expression evaluates by the declaration of its constructor. Two endpoints are compared by an equivalence, not by equality of names."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the expression of the category of graded finite rings evaluates; grep finds no literal row identifier in Interpretation.lean; an expression with an unregistered constructor is refused with its name."

### Unit U07: T600
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 4h
Agent: frontier
- [ ] T600 id = "T600"
    order = 6
    prerequisites = ["T006"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T600 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the field `denotation` to every category and functor row (`data-model.md`): the category C, the expression e and the equivalence of the value of e with C. Fill it for the category rows."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean one theorem quantifies over the category rows of the snapshot: each evaluates and its equivalence elaborates. A row with the expression of another category is refused."

### Unit U08: T601
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 4h
Agent: frontier
- [ ] T601 id = "T601"
    order = 7
    prerequisites = ["T600"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T601 and the passing recipes of its acceptance"}
    goals = []
    description = "Fill `denotation` for the functor rows: the value of the expression between the denotations of the endpoints, with a natural isomorphism to the declared functor."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean one theorem quantifies over the functor rows of the snapshot; the functor from groups to monoids evaluates with the identity as comparison; a row with exchanged endpoints is refused."

### Unit U09: T007
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 4h
Agent: frontier
- [ ] T007 id = "T007"
    order = 8
    prerequisites = ["T600"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T007 and the passing recipes of its acceptance"}
    goals = []
    description = "Write `canonicalize`: it returns a normal form with the certificate of the rewriting on the fragment where termination and confluence are proved, and otherwise returns the expression unchanged with the reason. A chosen host is an initial object of the diagram of candidates, or a named section."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the two bracketings of a composite of three functors have one normal form with certificates; an expression outside the fragment is returned unchanged."

### Unit U10: T602
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 2h
Agent: frontier
- [ ] T602 id = "T602"
    order = 9
    prerequisites = ["T007"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T602 and the passing recipes of its acceptance"}
    goals = []
    description = "Refuse a cycle of aliases and a reference to a row that does not exist at registration. A structural projection that meets such a reference ends there."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean: a cycle of two aliases is refused and named; a dangling reference is refused at registration; a projection through it returns no functor."

### Unit U11: T008
Paths: LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 4h
Agent: frontier
- [ ] T008 id = "T008"
    order = 10
    prerequisites = ["T006"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T008 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the expressions for natural transformations, diagrams, fillers and equivalences (constructors of `CategoryExpr` in `data-model.md`) with their evaluation in a realization."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the pentagon of T003 is a filler expression that evaluates; a filler with a boundary that does not match is refused."

### Unit U12: T603
Paths: LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Registry/InterpretationTests.lean
Budget: 3h
Agent: frontier
- [ ] T603 id = "T603"
    order = 11
    prerequisites = ["T008"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T603 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the expression for algebras over an operad with its evaluation in a realization."
    acceptance = "In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the algebras over the associative operad in sets evaluate to a category equivalent to monoids, by the equivalence of T004."

### Unit U13: T009
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean
Budget: 4h
Agent: frontier
- [ ] T009 id = "T009"
    order = 12
    prerequisites = ["T601", "T602"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Validate at registration: the declaration exists, the host, the parameters of a family with their variance, the endpoints of a functor, the transport policy and the aliases. Each failure is one error with the row and the field."
    acceptance = "In LeanCategories/Catalogue/Registry/SnapshotTests.lean: one refused row for each of the six conditions, with its message."

### Unit U14: T604
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Snapshot.lean, LeanCategories/Catalogue/Semantics/Algebra/**, LeanCategories/Catalogue/Registry/SnapshotTests.lean
Budget: 4h
Agent: weaker
- [ ] T604 id = "T604"
    order = 13
    prerequisites = ["T009"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T604 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the total category and the leg of each classifier row (`ClassifierEntry.total`, `.leg`) and put the equivalences between presentations in the snapshot. Register `clf.division` by reindexing along the functor from rings to sets with two operations, with the two projections to the operations."
    acceptance = "In LeanCategories/Catalogue/Registry/SnapshotTests.lean: the pullback that defines the category of commutative rings is built again from the fields of the snapshot alone; a classifier row without a leg is refused; the fibre of clf.division over ℚ is inhabited and over ℤ empty."

## Milestone v2.9: Resolve a constructor or method at its exact category
Deliverable: Constructors retain their arguments and hypotheses. Families act with the declared variance, and a method resolves to a composite of registered functors on its host.
Inspect: In `ConstructorTests.lean` check that (u,v) acts on f by v ∘ f ∘ u. Compare module families in `FamilyTests.lean` and check in `OperationTests.lean` that the free ring functor gives no factorization method to a set.
Acceptance: just test-ci

### Unit U15: T010
Paths: LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/ConstructorTests.lean
Budget: 4h
Agent: weaker
- [ ] T010 id = "T010"
    order = 14
    prerequisites = ["T009"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T010 and the passing recipes of its acceptance"}
    goals = []
    description = "Give every constructor its typed declaration (`ConstructorEntry.parameters`, `.hypotheses`, `.onMorphisms`, `.evaluator`). Write subobjects of sets, slices, coslices, arrow categories and categories of elements as values of generic constructors. The automorphism group of an object is a value of an assignment and not a constructed category. The roles of constructors are those of lean-categories 001 T035."
    acceptance = "In LeanCategories/Catalogue/Registry/ConstructorTests.lean: each of the five examples elaborates through its generic constructor, and its exported row gives the same category; the coslice of the category of categories under the point is a different category from the category of categories."

### Unit U16: T605
Paths: LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Semantics/Foundation/TwoSubsets.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ConstructorTests.lean
Budget: 4h
Agent: weaker
- [ ] T605 id = "T605"
    order = 15
    prerequisites = ["T010"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T605 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the functor (A, B) ↦ B^A, contravariant in A and covariant in B, with (u, v) acting by f ↦ v ∘ f ∘ u, and the naturality of evaluation; the naturality of the singleton map X → P(X) for direct images; and for n ∈ ℕ the functor A ↦ {S ⊆ A : |S| = n} on sets with injections, with its natural inclusion into the power set. At n = 2, restricted to bijections, it is the existing functor of two-element subsets. Source: Mathlib `Set.powersetCard.map`."
    acceptance = "In LeanCategories/Catalogue/Registry/ConstructorTests.lean: for u : Fin 1 → Fin 2 with value 1 and v the transposition of Fin 2, the identity goes to the map with value 0; Fin 3 has 3 subsets with 2 elements; the map Fin 2 → Fin 1 is refused by the subset functor, for n = 0 as well."

### Unit U17: T011
Paths: LeanCategories/Catalogue/FamilyFibration.lean, LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean
Budget: 4h
Agent: weaker
- [ ] T011 id = "T011"
    order = 16
    prerequisites = ["T010"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the families of left modules, right modules, bimodules, graded modules and vector spaces as Grothendieck constructions over their parameter categories, with typed parameters and variance (`CategoryFamilyEntry.base`, `.variance`, `.fibration`). Modules(R) means left modules. Bimodules(R, S) has commuting left R-action and right S-action (decisions D6, D7)."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean: VectorSpaces(ℂ) and Bimodules(ℂ, ℂ) are different applications; ℂ with z acting on the right by its conjugate is a bimodule and is not in the image of the vector spaces; VectorSpaces(ℚ) maps to the left modules over ℚ."

### Unit U18: T606
Paths: LeanCategories/Catalogue/FamilyFibration.lean, LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean
Budget: 4h
Agent: weaker
- [ ] T606 id = "T606"
    order = 17
    prerequisites = ["T011"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T606 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the families of two-sided ideals of algebras and rings and of ideals of commutative rings, the equivalence of left R-modules with Bimodules(R, ℤ), and the change of scalars of bimodules in each of the two rings."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean: ℤ² with its left ℤ-action is recovered from its bimodule; the two actions of M₂(ℚ) on itself commute and give a bimodule; the left ideal of matrices with second column 0 in M₂(ℚ) is refused as a two-sided ideal."

### Unit U19: T012
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ConstructorTests.lean
Budget: 3h
Agent: frontier
- [ ] T012 id = "T012"
    order = 18
    prerequisites = ["T011"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that implements T012 and the passing recipes of its acceptance"}
    goals = []
    description = "Resolve a composed or refined name at its exact host category. No code splits a name at its dots. The five names of issue #54 (Cellular, Stratified, Supercocommutative, Supercommutative, WellGenerated) resolve or are refused with the declaration that is missing."
    acceptance = "In LeanCategories/Catalogue/Registry/ConstructorTests.lean: finite-dimensional vector spaces over K resolve to the finite-rank classifier on VectorSpaces(K); the same classifier at the host Modules(ℤ) is refused; each of the five names has its fixed result."

### Unit U20: T013
Paths: LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean, LeanCategories/Catalogue/Semantics/OperationTests.lean
Budget: 4h
Agent: weaker
- [ ] T013 id = "T013"
    order = 19
    prerequisites = ["T009"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T013 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the one cardinality |X| on the core of sets with its restriction to finite sets, and use it on other categories through their functors to sets. Register the index of a monomorphism of groups or modules as the cardinal of its set of cosets."
    acceptance = "In LeanCategories/Catalogue/Semantics/OperationTests.lean: |(ℤ/2)⁴| = 16 through the functor from modules to sets; the index of 2ℤ in ℤ is 2 and of 0 in ℤ is ℵ₀; the registry has one cardinality row."

### Unit U21: T607
Paths: LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean, LeanCategories/Catalogue/Semantics/Algebra/Catalogue/Magmas.lean, LeanCategories/Catalogue/Semantics/OperationTests.lean
Budget: 4h
Agent: weaker
- [ ] T607 id = "T607"
    order = 20
    prerequisites = ["T013"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T607 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the set of isomorphisms X → Y with its left action of Aut(Y) and right action of Aut(X), and the two transporters σ⁻¹ ∘ τ ∈ Aut(X) and τ ∘ σ⁻¹ ∈ Aut(Y). Register commutativity as a predicate on the core of magmas; abelian groups are its restriction along the functor from groups to magmas."
    acceptance = "In LeanCategories/Catalogue/Semantics/OperationTests.lean: σ ∘ (σ⁻¹ ∘ τ) = τ and (τ ∘ σ⁻¹) ∘ σ = τ for all σ, τ; Fin 3 → Fin 3 has 6 isomorphisms; commutativity of the addition and of the multiplication of a ring are two rows, and for the 2 × 2 matrices over ℚ the first holds and the second does not."

### Unit U22: T014
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/OperationTests.lean
Budget: 4h
Agent: frontier
- [ ] T014 id = "T014"
    order = 21
    prerequisites = ["T607", "T012"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T014 and the passing recipes of its acceptance"}
    goals = []
    description = "A method row names a functor or a composite of registered functors in normal form (`MethodEntry.semantic`). A row that does not typecheck is refused. A method is inherited along structural functors only. Two composites to the same method are identified only by registered cells, and the row lists these cells (decisions D8, D9)."
    acceptance = "In LeanCategories/Catalogue/Semantics/OperationTests.lean: the free functor from sets to commutative rings gives no method factor to a set; two composites related by a registered cell list that cell; two composites without a cell are reported as different."

## Milestone v2.25: Use adjunctions to change scalars and recognize local objects
Deliverable: A registered adjunction supplies its unit, counit and triangle identities. The vocabulary includes essential images, restriction of scalars with both adjoints, reflective and coreflective localizations and stackification.
Inspect: In `VocabularyTests.lean` compare extension and coextension along ℤ → ℤ/2. Check that the stackification unit is an equivalence exactly for stacks.
Acceptance: just test-ci

### Unit U23: T015
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T015 id = "T015"
    order = 22
    prerequisites = ["T014"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Register an adjunction with its unit, its counit and the two triangle identities (`AdjunctionEntry.unit`, `.counit`, `.triangles`). Register free objects as initial objects of comma categories. Sources: Mathlib `CategoryTheory.Adjunction`, `CategoryTheory.StructuredArrow`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the adjunction of free modules and underlying sets satisfies its triangle identities; the free module on Fin 2 with its map from Fin 2 is initial in its comma category; a row without a triangle identity is refused."

### Unit U24: T608
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 3h
Agent: weaker
- [ ] T608 id = "T608"
    order = 23
    prerequisites = ["T015"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T608 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the factorization of a functor through its essential image, restriction and corestriction of a functor to full subcategories, and mates of natural transformations. Sources: Mathlib `CategoryTheory.Functor.toEssImage`, `CategoryTheory.mateEquiv`, `CategoryTheory.conjugateEquiv`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the essential image of a fully faithful functor is replete and the functor onto it is an equivalence; the mate of the mate of a transformation is the transformation."

### Unit U25: T609
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean, LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T609 id = "T609"
    order = 24
    prerequisites = ["T015", "T011"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T609 and the passing recipes of its acceptance"}
    goals = []
    description = "Register for a ring map R → S the two adjunctions S ⊗_R − ⊣ Res ⊣ Hom_R(S, −) on left modules, with the action (s·f)(t) = f(ts) on Hom_R(S, M), the two natural bijections and the triangle identities. Sources: Mathlib `ModuleCat.extendRestrictScalarsAdj`, `ModuleCat.restrictCoextendScalarsAdj`. Right modules use the opposite rings."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean for ℤ → ℤ/2: S ⊗ ℤ = ℤ/2; Hom_ℤ(ℤ/2, ℤ) = 0 and Hom_ℤ(ℤ/2, ℤ/4) has 2 elements; both triangle identities hold for every R → S."

### Unit U26: T016
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/Localizations.lean, LeanCategories/CategoryTheory/Sites/**, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T016 id = "T016"
    order = 25
    prerequisites = ["T015"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T016 and the passing recipes of its acceptance"}
    goals = []
    description = "Register reflective and coreflective localizations with the recognition of a local object by its unit (`ReflectiveLocalizationEntry.recognition`), and sheafification as the reflective localization of presheaves. Sources: Mathlib `CategoryTheory.Reflective`, `CategoryTheory.sheafificationAdjunction`, `CategoryTheory.presheafToSheaf`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: a presheaf is a sheaf exactly when the unit at it is an isomorphism; abelian groups are reflective in groups, and the unit at a group with 6 elements that is not abelian is not an isomorphism."

### Unit U27: T610
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/Localizations.lean, LeanCategories/CategoryTheory/Sites/**, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T610 id = "T610"
    order = 26
    prerequisites = ["T016"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T610 and the passing recipes of its acceptance"}
    goals = []
    description = "Register stackification of a category fibred in groupoids over a site as the localization of [FOUNDATIONS.md](../../FOUNDATIONS.md), Theorem 31.5, with its unit and the recognition of stacks by the unit."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: a fibred category in groupoids is a stack exactly when its unit is an equivalence on every fibre; for a sheaf of sets with only identity arrows the unit is an equivalence."

## Milestone v2.700: Construct free algebras and their graded powers
Deliverable: A client can form the free monoid, group, abelian group or module on a set and use the registered algebra constructions and their functorial graded pieces.
Inspect: In `VocabularyTests.lean` recover the group-like elements of ℚ[ℤ/2]. On ℤ² the tensor, symmetric, exterior and divided squares have ranks 4, 3, 1 and 3. Multiplication by three acts by nine on the divided square.
Acceptance: just test-ci

### Unit U28: T017
Paths: LeanCategories/Algebra/FreeAlgebras.lean, LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T017 id = "T017"
    order = 27
    prerequisites = ["T015"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the free monoid, group, abelian group and module on a set, the tensor algebra and the symmetric algebra of a module, the free associative and the free commutative algebra on a set, and the free algebra over an operad, each with its adjunction. Sources: Mathlib `FreeMonoid`, `FreeGroup`, `FreeAbelianGroup`, `TensorAlgebra`, `SymmetricAlgebra`, `FreeAlgebra`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the words of length 2 on two letters are 4 in the free monoid; xy ≠ yx in the free associative algebra on {x, y} and xy = yx in the free commutative one; each adjunction is an AdjunctionEntry."

### Unit U29: T611
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T611 id = "T611"
    order = 28
    prerequisites = ["T017"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T611 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the monoid algebra functor M ↦ R[M] with Δ[m] = [m] ⊗ [m] and ε[m] = 1, the antipode [g] ↦ [g⁻¹] for a group, the functor of group-like elements and the adjunction between the two. Prove that over a ring R without idempotents other than 0 and 1 the bialgebras R[M] are those that the counit identifies. Sources: Mathlib `MonoidAlgebra`, `IsGroupLikeElem`, `GroupLike`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: ℚ[ℤ/2] with its coalgebra structure is recognized, and its group-like elements are [0] and [1]; [0] + [1] is not group-like; the statement that a basis exists is refused as definition of a monoid algebra; over ℚ × ℚ the element (1, 0)[0] + (0, 1)[1] is group-like and is no [m]."

### Unit U30: T612
Paths: LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean, LeanCategories/Modules/DividedPowers/**, LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean
Budget: 4h
Agent: weaker
- [ ] T612 id = "T612"
    order = 29
    prerequisites = ["T017"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T612 and the passing recipes of its acceptance"}
    goals = []
    description = "Register tensor, symmetric, exterior and divided powers as functors on modules through the graded parts of their algebras, with γ_n(x + y) = Σ γ_i(x) γ_{n−i}(y), γ_n(ax) = aⁿ γ_n(x), γ_i(x) γ_j(x) = C(i + j, i) γ_{i+j}(x). Prove the comparison of the n-th divided power of a finite free module with the invariant tensors. Register the free module functor as strong symmetric monoidal from sets with products. Sources: Mathlib `ExteriorAlgebra`, `DividedPowerAlgebra`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: for ℤ² the ranks of tensor, symmetric, exterior and divided square are 4, 3, 1, 3; γ₁(x)² = 2γ₂(x); the map 3 on ℤ acts on γ₂ by 9; the free module on Fin 2 × Fin 3 is the tensor product, of rank 6."

## Milestone v2.701: Relate a chosen module presentation to its intrinsic invariants
Deliverable: Free covers, bases and coordinates give one-term augmented objects with the same underlying module. The registered operations compute the invariants of a formed module and of A₂ in different coordinates.
Inspect: In `AugmentedObjectsTests.lean` distinguish the cover ℤ → ℤ/2 from a framing. In `VerticalSliceTests.lean` enumerate all four isotropic vectors of (ℤ/2)² and compare the two Gram matrices of A₂, whose discriminant group has order three.
Acceptance: just test-ci

### Unit U31: T018
Paths: FOUNDATIONS.md
Budget: 0.5h
Agent: open-standard
- [x] T018 id = "T018"
    order = 30
    prerequisites = []
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T018 and the passing recipes of its acceptance"}
    goals = []
    description = "Move the amendments of FOUNDATIONS.md to their places. Agent: open-standard. Move the content of Amendments 18.1 to 18.6 of the first addendum of `FOUNDATIONS.md` to the places that they name and delete the list of amendments; the mathematics does not change. 18.1 goes to \"Reference conventions\", 18.2 to Definition 13.4 and Remark 13.7, 18.3 to Definition 13.9, 18.4 to Theorem 30.4, and 18.5 and 18.6 become Conventions 17.5 and 17.6 of the addendum. In §13 replace the sentence on issue #62 by the statement that `AugmentedGradedObject` of `LeanCategories/Modules/AugmentedObjects.lean` is the general category and that T613 gives the functors into it. Old and new text are given in full. Full text: [records/units/T018.md](records/units/T018.md)."
    acceptance = "The first check command of the record prints `accepted: FOUNDATIONS.md`; the second one finds no Amendment 18. and no unresolved cross-reference in FOUNDATIONS.md; `just test-commit` passes."

### Unit U32: T613
Paths: LeanCategories/Modules/TruncatedResolutions.lean, LeanCategories/Modules/AugmentedObjects.lean, LeanCategories/Modules/AugmentedObjectsTests.lean
Budget: 4h
Agent: weaker
- [ ] T613 id = "T613"
    order = 31
    prerequisites = ["T018"]
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T613 and the passing recipes of its acceptance"}
    goals = []
    description = "Define the functors from the free covers, the based modules and the coordinates of `LeanCategories/Modules/TruncatedResolutions.lean` to `AugmentedGradedObject (ModuleCat R)`: an augmentation P → M goes to the object `oneTerm` with P in degree 0. Restrict it to `IsFreeCover` for free covers and to `IsFraming` for based modules; coordinates go through the inverse isomorphism. Each composite with `pointFunctor` is the forgetful functor to modules."
    acceptance = "In LeanCategories/Modules/AugmentedObjectsTests.lean: the cover ℤ → ℤ/2 goes to intCover and is not a framing; the identity of ℤ goes to intFraming; the three natural isomorphisms with the forgetful functors have identity components."

### Unit U33: T019
Paths: LeanCategories/Catalogue/Semantics/VerticalSliceTests.lean
Budget: 4h
Agent: weaker
- [ ] T019 id = "T019"
    order = 32
    prerequisites = ["T013"]
    requirements = ["FR-018"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Write two worked examples through registered rows only. M = (ℤ/2)² with the form of matrix (0, 1; 1, 0) in the standard basis: number of elements, numbering, element at a position, determinant, radical, isotropic vectors. The lattice A₂ with Gram matrix G = (2, −1; −1, 2): determinant and discriminant group; the matrix PᵀGP for P = (1, 1; 0, 1)."
    acceptance = "In LeanCategories/Catalogue/Semantics/VerticalSliceTests.lean: |M| = 4; every position 0 to 3 gives one element and the numbering returns the position; the determinant is 1 in ℤ/2 and the radical is 0; the isotropic vectors, b(v, v) = 0, are all 4 vectors; det G = 3 and the discriminant group has 3 elements; PᵀGP = (2, 1; 1, 2) is isometric to G and not equal to it."

## Milestone v2.26: Transport a subset specified by a predicate
Deliverable: A client can form the inclusion of a predicate and transport it by a bijection. Equality as subsets and isomorphism over a map have different tests.
Inspect: In `SelectedPredicateInputs/Release.lean` and the separate `Integration/RegistryConsumer` compare {0} and {1} in Fin 2 under the transposition. Check that a noncommuting square is refused.
Acceptance: just test-ci

### Unit U34: T195
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Constructors.lean
Budget: 3h
Agent: weaker
- [ ] T195 id = "T195"
    order = 33
    prerequisites = ["T010"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T195 and the passing recipes of its acceptance"}
    goals = []
    description = "For a set X and A ⊆ X give the subtype {x : x ∈ A} with its inclusion. Give the core of sets, the category of monomorphisms with commuting squares and its core, and the two categories of elements of the functors X ↦ (predicates on X) and X ↦ (predicates on subsets of X). A square of the core consists of isomorphisms of the domains and of the ambient sets. Prove `inputValues`: all types and projections."
    acceptance = "just test-file on Constructors.lean passes. For X = Fin 3 and A = {0, 2} the subtype has 2 elements; the empty subset is included; a map that is not injective is refused as an object of the category of monomorphisms."

### Unit U35: T196
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Actions.lean
Budget: 4h
Agent: weaker
- [ ] T196 id = "T196"
    order = 34
    prerequisites = ["T195"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T196 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the operations. whole(X) = id_X, domain(i : E → X) = E. For an isomorphism b : X → Y a predicate p goes to p ∘ b⁻¹, and a predicate P on subsets goes to A ↦ P(b⁻¹[A]). Contains(i) is x ↦ (x ∈ range i) and Equals(i) is A ↦ (A = range i). Use the theorem `member_extent_contains`. Prove `lawfulActions`: identities, composites and naturality."
    acceptance = "just test-file on Actions.lean passes. For the transposition b of Fin 2 and p(x) = (x = 0) the transported predicate is x = 1; the composite of two transports is the transport of the composite."

### Unit U36: T197
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Release.lean, Integration/RegistryConsumer/**
Budget: 4h
Agent: weaker
- [ ] T197 id = "T197"
    order = 35
    prerequisites = ["T196"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T197 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove for all sets: predicates are equal when they agree at all elements; b[range i] = range j for a square of the core with ambient part b; Contains and Equals are natural; a map h : Z → X with h(z) ∈ A for all z factors uniquely through the inclusion of A. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`."
    acceptance = "just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes. The subsets {0} and {1} of Fin 2 are isomorphic as monomorphisms over the transposition and are different subsets; a square that does not commute is refused."

## Milestone v2.27: Compute a normalized greatest common divisor by a finite fold
Deliverable: The interface gives order-sensitive monoid folds, finite sums and products and the normalized greatest common divisor of a family, with the universal divisibility property.
Inspect: In `SelectedFiniteFolds/Release.lean` compare a constant and a transposition in both orders. In `SelectedNormalizedDivisibility/Release.lean` and the consumer check gcd(2,x) = 1 in ℤ[x] although 1 is outside the ideal (2,x).
Acceptance: just test-ci

### Unit U37: T198
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Constructors.lean
Budget: 4h
Agent: weaker
- [ ] T198 id = "T198"
    order = 36
    prerequisites = ["T195"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T198 and the passing recipes of its acceptance"}
    goals = []
    description = "For a finite set X with m : X × X → X and e : 1 → X that satisfy associativity and the two unit laws give the monoid on X with exactly these operations, and the additive form. A function f is a morphism exactly when f(m(x, y)) = m′(f x, f y) and f(e) = e′. Give the inputs of folds: lists, finite subsets, and multisets with their set of occurrences {(x, i) : i < count(x)}. Prove `inputValues`."
    acceptance = "just test-file on Constructors.lean passes. The table of ℤ/3 is accepted; the table x − y on ℤ/3 is refused, because (0 − 0) − 1 = 2 and 0 − (0 − 1) = 1; the multiset {a, a, b} has 3 occurrences."

### Unit U38: T199
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Actions.lean
Budget: 3h
Agent: weaker
- [ ] T199 id = "T199"
    order = 37
    prerequisites = ["T198"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T199 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the operations for every monoid M: fold([]) = 1 and fold(a :: l) = a · fold(l); aⁿ with a⁰ = 1 and aⁿ⁺¹ = aⁿ · a; the additive forms; for a commutative monoid Y and f : X → Y the sum and the product over a finite subset and over a multiset with multiplicities. Prove `lawfulActions`."
    acceptance = "just test-file on Actions.lean passes. In (ℕ, +) the fold of [2, 3, 5] is 10; the product of the multiset {2, 2, 3} is 12 and of the subset {2, 3} is 6; the empty sum is 0 and the empty product 1."

### Unit U39: T200
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Release.lean, Integration/RegistryConsumer/**
Budget: 4h
Agent: weaker
- [ ] T200 id = "T200"
    order = 38
    prerequisites = ["T199"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T200 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove fold(l ++ k) = fold(l) · fold(k) for every monoid; every morphism of monoids preserves folds and powers; the unordered folds of a commutative monoid do not change under a bijection of the index set. A monoid that is not commutative has no unordered fold. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`."
    acceptance = "just test-file on Release.lean and the consumer pass. In the monoid of maps Fin 2 → Fin 2 with t the transposition and c the constant 0: (t ∘ c)(0) = 1 and (c ∘ t)(0) = 0, so the folds of [t, c] and [c, t] differ; the unordered fold of this monoid is refused."

### Unit U40: T201
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Constructors.lean
Budget: 3h
Agent: weaker
- [ ] T201 id = "T201"
    order = 39
    prerequisites = ["T198"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T201 and the passing recipes of its acceptance"}
    goals = []
    description = "For a commutative ring R with unique factorization and a normalization give the classes of associate elements with [a] ≤ [b] exactly when a ∣ b, and the normalized representative of each class. Give the instances ℤ, ℤ[x] and K[x] for a field K with their carriers. Prove `inputValues`."
    acceptance = "just test-file on Constructors.lean passes. The normalized representative of −4 in ℤ is 4 and of 2x + 2 in ℚ[x] is x + 1; [2] ≤ [6] and not [4] ≤ [6]; [0] is the greatest class."

### Unit U41: T614
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Constructors.lean
Budget: 3h
Agent: weaker
- [ ] T614 id = "T614"
    order = 40
    prerequisites = ["T201"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T614 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the data of the coefficients: numerator and denominator of a rational number with their admission (denominator > 0, coprime); the coefficient map and the generator x of R[x]; for a finite family a the polynomial Σ a_i xⁱ with its coefficients and its evaluation; the ring map ℤ → ℤ/2, declared by `integerCoefficients`."
    acceptance = "just test-file on Constructors.lean passes. The polynomial of (1, 0, 3) is 1 + 3x² and has value 13 at 2; the pair (2, 4) is refused as numerator and denominator."

### Unit U42: T202
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Actions.lean
Budget: 4h
Agent: weaker
- [ ] T202 id = "T202"
    order = 41
    prerequisites = ["T614", "T199"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T202 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the greatest common divisor of a finite family as the fold of the binary normalized one, starting at 0, and prove that it does not depend on the order of the family. Compare the case of two integers with `NumberSystems.gcd`. Give the evaluation of polynomials along a ring map q : R → A at a ∈ A, `mor.sets.polynomial_selected_evaluation`. Prove `lawfulActions`. Sources: Mathlib `GCDMonoid`, `normalize`."
    acceptance = "just test-file on Actions.lean passes. gcd(12, 18, 30) = 6; the empty family has gcd 0; the evaluation φ : ℤ[x] → ℤ/2 at x = 0 has φ(2) = φ(x) = 0 and φ(1) = 1."

### Unit U43: T203
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Release.lean, Integration/RegistryConsumer/**
Budget: 4h
Agent: weaker
- [ ] T203 id = "T203"
    order = 42
    prerequisites = ["T202"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T203 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove for g = gcd(a): g is normalized, g ∣ a_i for every i, and d ∣ a_i for all i implies d ∣ g. A nonzero polynomial over ℤ is normalized with positive leading coefficient and over a field with leading coefficient 1. Prove (a_1, …, a_n) = (g) only when every finitely generated ideal is principal. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`."
    acceptance = "just test-file on Release.lean and the consumer pass. In ℤ[x]: gcd(2, x) = 1, and the ideal (2, x) does not contain 1, by the map φ of T202; in ℚ[x]: the ideal (x² − 1, x² − x) is (x − 1)."

## Milestone v2.28: Pass between monomorphisms of sets and slices
Deliverable: A client can form monomorphisms, use commuting squares and triangles and evaluate the whole and domain functors through the public interface.
Inspect: In `SelectedMonoArrows/Release.lean` check the equation b ∘ i = j ∘ a and its fixed-base specialization. From `Integration/RegistryConsumer` run `lake lean RegistryConsumer.lean`.
Acceptance: just test-ci

### Unit U44: T192
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Constructors.lean
Budget: 3h
Agent: weaker
- [ ] T192 id = "T192"
    order = 43
    prerequisites = ["T010"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T192 and the passing recipes of its acceptance"}
    goals = []
    description = "For a monomorphism i : E → X of sets give the object of the category of monomorphisms with domain E, ambient set X and structure map i. For any p : E → B give the object of the slice Sets/B and the object of the arrow category. The accessors return the given maps. Prove `objectTelescopes`."
    acceptance = "just test-file on Constructors.lean passes. The empty map into Fin 1 is accepted; the constant map Fin 2 → Fin 1 is refused as a monomorphism and accepted in the slice; two injections Fin 1 → Fin 2 with values 0 and 1 give different objects with the same domain."

### Unit U45: T193
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Actions.lean
Budget: 3h
Agent: weaker
- [ ] T193 id = "T193"
    order = 44
    prerequisites = ["T192"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T193 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the morphisms: (a, b) from i : E → X to j : E′ → X′ exactly when b ∘ i = j ∘ a; a from p : E → B to q : E′ → B in the slice exactly when q ∘ a = p. Give their components, identities and composites, the functors domain and whole (X ↦ id_X, f ↦ (f, f)) and the isomorphism domain ∘ whole ≅ id. Prove `commutingSquareActions`, `fixedBaseTriangles` and `wholeDomainComparison`."
    acceptance = "just test-file on Actions.lean passes. For i = j = id of Fin 2, a = id and b the transposition the square is refused; for p = q = id the transposition is refused as a triangle."

### Unit U46: T194
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Release.lean, Integration/RegistryConsumer/**
Budget: 3h
Agent: weaker
- [ ] T194 id = "T194"
    order = 45
    prerequisites = ["T193"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T194 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the declarations of T192 and T193, publish the bodies of the derived operations, and apply them from `Integration/RegistryConsumer`. Prove `publicPublication`. Prove that whole ∘ domain is not isomorphic to the identity: the inclusion ∅ → Fin 1 is not an isomorphism, and its image is the identity of ∅."
    acceptance = "just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes with the revision of this commit."

## Milestone v2.49: Recognize an algebraic real and factor a nonnegative map
Deliverable: A polynomial with an isolating interval specifies a real root. The values obtained are exactly the real algebraic numbers, and a nonnegative map factors uniquely through the nonnegative reals.
Inspect: Check the six isolating triples and `SelectedRealOrderInputs/Release.lean`. The consumer distinguishes the two roots of x² − 2, admits the positive one and compares it to its translates by ±2⁻⁸⁰.
Acceptance: just test-ci

### Unit U47: T900
Paths: LeanCategories/Algebra/IsolatedRealRoots.lean
Budget: 0.5h
Agent: open-standard
- [x] T900 id = "T900"
    order = 46
    prerequisites = []
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T900 and the passing recipes of its acceptance"}
    goals = []
    description = "Define a real root by a polynomial and an interval. Agent: open-standard. A triple `(p, a, b)` with `p ∈ ℚ[X]` and `a, b ∈ ℚ` isolates a root when `p ≠ 0`, `a < b` and `p` has exactly one real root in the open interval `(a, b)`. Its value is this root. The value lies in `(a, b)`, it is a root of `p`, and it is the only number with both properties. If the conditions of two triples hold at one number, the two values are equal. The zero polynomial and bounds with `b ≤ a` are refused. The triples are the input form of the selected real numbers of feature 010. The record gives the text of the file, the hints and the check. Full text: [records/units/T900.md](records/units/T900.md)."
    acceptance = "`just test-file LeanCategories/Algebra/IsolatedRealRoots.lean` and the check file of the record, `just test-file .tmp/T900Check.lean`, exit with status 0; `just test-commit` passes."

### Unit U48: T901
Paths: LeanCategories/Algebra/IsolatedRealRootsExamples.lean
Budget: 1h
Agent: open-high
- [x] T901 id = "T901"
    order = 47
    prerequisites = ["T900"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T901 and the passing recipes of its acceptance"}
    goals = []
    description = "Test isolated real roots on six triples. Agent: open-high. `(X² - 2, 1, 2)` and `((X² - 2)², 1, 2)` isolate the root `√2` and have the same value. `(X (X - 1) (X - 2), 0, 2)` isolates the root `1`. The triples `(X² - 2, -2, 2)`, `(X, 0, 1)` and `(X - 1, 0, 1)` isolate no root: the first has two roots in the interval, and the only root of the others is a bound. The examples show that a root may be multiple, that a bound may be a root, and that the interval is open. The record gives the text of the file, the hints and the check. Full text: [records/units/T901.md](records/units/T901.md)."
    acceptance = "`just test-file LeanCategories/Algebra/IsolatedRealRootsExamples.lean` and the check file of the record, `just test-file .tmp/T901Check.lean`, exit with status 0; `just test-commit` passes."

### Unit U49: T210
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Constructors.lean, LeanCategories/All.lean
Budget: 2.5h
Agent: weaker
- [ ] T210 id = "T210"
    order = 48
    prerequisites = ["T900", "T901"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T210 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the inputs of the real order. T900 defines the set I of triples (p, a, b) with a proof that they isolate a root, as `LeanCategories.Algebra.IsolatedRealRoot`, and the map ρ : I → ℝ, as `IsolatedRealRoot.value`; it proves that ρ(t) is in (a, b), that p(ρ(t)) = 0, that ρ(t) is the only number with both properties, and that two triples whose conditions hold at one x have the same value x. T901 proves the examples. Use these declarations and do not define them again. Give the nonnegative reals with the inclusion i and the admission, which succeeds exactly for x ≥ 0 and returns the unique x⁺ with i(x⁺) = x. Write the proposition of `Statements.lean` for the inputs and prove it as `inputValues` in `Constructors.lean`, in the form of the section `selected-real-order-inputs` of [declaration-producers.md](../010-public-api-functorial-transport/declaration-producers.md). Import `LeanCategories/Algebra/IsolatedRealRootsExamples.lean` in `LeanCategories/All.lean`."
    acceptance = "just test-file on Constructors.lean passes. (x² − 2, 1, 2) and ((x² − 2)², 1, 2) have the same value s > 0 with s² = 2; (x(x − 1)(x − 2), 0, 2) has the value 1; the zero polynomial, (x² − 2, 2, 1), (x² − 2, −2, 2), (x, 0, 1) and (x − 1, 0, 1) are refused. The admission of the nonnegative reals returns 0 for 0 and refuses −1."

### Unit U50: T615
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Constructors.lean
Budget: 3h
Agent: weaker
- [ ] T615 id = "T615"
    order = 49
    prerequisites = ["T210"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T615 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that the values of ρ are exactly the real algebraic numbers. For x algebraic choose p ≠ 0 in ℚ[X] with p(x) = 0; its real roots are finitely many; choose rational a and b with a < x < b such that (a, b) contains no other root. The converse is the definition of algebraic. Sources: Mathlib `Polynomial.rootSet`, `exists_rat_btwn`, `IsAlgebraic`."
    acceptance = "just test-file on Constructors.lean passes. The statement is one theorem: for every x ∈ ℝ, x is algebraic over ℚ exactly when x = ρ(t) for some t ∈ I."

### Unit U51: T211
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Actions.lean
Budget: 3h
Agent: weaker
- [ ] T211 id = "T211"
    order = 50
    prerequisites = ["T210"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T211 and the passing recipes of its acceptance"}
    goals = []
    description = "For h : Z → ℝ with h ≥ 0 give the unique h⁺ into the nonnegative reals with i ∘ h⁺ = h, natural in Z. Give 0, addition and maximum of nonnegative reals with i(0) = 0, i(x + y) = i(x) + i(y), i(max(x, y)) = max(i(x), i(y)); i preserves and reflects ≤, < and equality. The inclusion ℚ → ℝ preserves 0, 1, +, · and both order relations. Prove `lawfulActions`."
    acceptance = "just test-file on Actions.lean passes. The factor of x ↦ x² composed with i is x ↦ x²; the map x ↦ x is refused, because it has the value −1; the maximum of √2 and 1 is √2."

### Unit U52: T212
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Release.lean, Integration/RegistryConsumer/**
Budget: 3h
Agent: weaker
- [ ] T212 id = "T212"
    order = 51
    prerequisites = ["T211", "T615"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that implements T212 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the declarations of T210, T615 and T211 with the bodies of the derived operations, prove `completePublication`, and apply the rows from `Integration/RegistryConsumer`."
    acceptance = "just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes. For s of T210 and ε = 2^(−80): s − ε < s < s + ε; the admission accepts s and refuses −s, which is the value of (x² − 2, −2, −1)."

## Milestone v3.109: Reproduce Foundation 0.1 and trace its registered categories
Deliverable: A client can build against `foundation-0.1` and reproduce its typed registry and diagram. The README, identifier changes and coverage report let a reader trace each catalogue category to its row or its planned construction.
Inspect: Compare the JSON and DOT files from two runs of `just registry-export`. Run `just coverage` and match `docs/coverage.md` to the catalogue. At the tag, check the release notes and build `Integration/RegistryConsumer`.
Acceptance: just test-ci

### Unit U53: T020
Paths: Tools/RegistryExport.lean, justfile
Budget: 4h
Agent: weaker
- [ ] T020 id = "T020"
    order = 52
    prerequisites = ["T014"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Write the export of `RegistrySnapshot.snapshot` as one JSON document: schema version, release tag, revision and every row in canonical order, by kind and then by identifier (fields of `ReleaseManifest` in `data-model.md`). Add the recipe `just registry-export`, which writes it from a clean checkout."
    acceptance = "Two runs of just registry-export at one revision give identical files; the number of rows of each kind equals the number in the snapshot; the file is read back into rows equal to the snapshot."

### Unit U54: T617
Paths: Tools/RegistryExport.lean, justfile, README.md
Budget: 3h
Agent: weaker
- [ ] T617 id = "T617"
    order = 53
    prerequisites = ["T020"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T617 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the export of the diagram of categories as one DOT file. Each edge has one of the kinds structural, classifier_leg, composite, cell, equivalence, construction, parameter. State in `README.md` that an identifier names one meaning for ever: a changed meaning gets a new identifier, the old one is deleted in the same release and the release notes name it."
    acceptance = "Two runs give identical files; every edge has a kind of the list; the edge from groups to sets is structural or a composite of structural edges."

### Unit U55: T021
Paths: README.md, COMPLAINTS.md
Budget: 2h
Agent: weaker
- [ ] T021 id = "T021"
    order = 54
    prerequisites = []
    requirements = ["FR-020"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Replace the source tree in `README.md` by the present one. Name `Catalogue/Syntax.lean`, `Registry/Entry.lean`, `Registry/Computation.lean`, `Catalogue/Interpretation.lean`, `Catalogue/Realization.lean`, `Registry/Semantic.lean` and `Registry/RouteDiscovery.lean` with one sentence each. Name the task lists below `specs/` as the order of work. The body of issue #53 gets the same paths."
    acceptance = "Every path in README.md exists; the entry on registry paths that no longer exist is removed from COMPLAINTS.md with the commit as evidence."

### Unit U58: T024
Paths: Tools/Coverage.lean, justfile, docs/coverage.md
Budget: 4h
Agent: weaker
- [ ] T024 id = "T024"
    order = 55
    prerequisites = ["T020"]
    requirements = ["FR-022"]
    evidence = {"pending": "the commit that implements T024 and the passing recipes of its acceptance"}
    goals = []
    description = "Compute the generating diagram of the registry and its closure under domains, codomains, totals and legs of classifiers, pullbacks, parameter categories and induced functors. Compare it with the list of categories of [feature 012](../012-category-interfaces/README.md), one file in `items/` for each. Add the recipe `just coverage`, which writes `docs/coverage.md` with the row or the milestone of each category (decision D14)."
    acceptance = "docs/coverage.md has one line for each file in items/; every category without a row names the milestone whose generated tasks register it; no generator can be removed without loss of a category of the closure; the report states that it counts categories and does not judge statements."

### Unit U56: T022
Paths: docs/releases/foundation-0.1.md, Integration/RegistryConsumer/**
Budget: 3h
Agent: frontier
- [ ] T022 id = "T022"
    order = 56
    prerequisites = ["T617", "T021", "T019", "T604", "T603", "T608", "T609", "T610", "T611", "T612", "T613", "dzackgarza/lean-categories#248:T611", "dzackgarza/lean-categories#248:T021", "dzackgarza/lean-categories#248:T029", "dzackgarza/lean-categories#248:T039", "dzackgarza/lean-categories#248:T626", "dzackgarza/lean-categories#248:T614", "dzackgarza/lean-categories#248:T025", "dzackgarza/lean-categories#248:T615", "dzackgarza/lean-categories#248:T616", "dzackgarza/lean-categories#248:T617", "dzackgarza/lean-categories#248:T619", "dzackgarza/lean-categories#248:T622"]
    requirements = ["FR-021"]
    evidence = {"pending": "the commit that implements T022 and the passing recipes of its acceptance"}
    goals = []
    description = "Make the release Foundation 0.1: the classifiers, the registry with denotations, the constructors and families, the operations and methods, the vocabulary and the milestones v2.22 to v2.24 of [feature 001](../001-catalogue-inputs-for-the-cas/tasks.md). Write the release notes with the export of T020 and set the tag `foundation-0.1` on `main` (decision D13)."
    acceptance = "just test-ci passes at the tag; Integration/RegistryConsumer builds with the tag as revision; the notes list the added, changed and deleted identifiers."

## Milestone v3.700: Use a published definition in a Prove2Me theorem
Deliverable: A reader can import a Lean definition and compile a dependent theorem on Prove2Me. The publisher checks the environment and axioms and recognizes modules that are already present.
Inspect: Compare the dry, private and public outputs in `docs/prove2me.md`. Compile the dependent theorem on the platform and confirm that a repeat public run submits nothing.
Acceptance: just test-ci

### Unit U59: T025
Paths: scripts/publish_prove2me.py, justfile, docs/prove2me.md
Budget: 4h
Agent: frontier
- [ ] T025 id = "T025"
    order = 57
    prerequisites = ["T022"]
    requirements = ["FR-023"]
    evidence = {"pending": "the commit that implements T025 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete `scripts/publish_prove2me.py` (decision D15): each definition module is one definition with its instances and lemmas; each theorem that another module uses is one card whose proof calls the original declaration. The script reads the environments from `GET /api/v1/environments`, builds in a separate checkout, refuses a module with an axiom outside the list of the axiom audit, and skips names that are published already. The credential is read from `PROVE2ME_API_KEY`. The runs are: without upload, private, public."
    acceptance = "The run without upload lists every definition module once; a second public run on an unchanged repository submits nothing; a theorem that imports a published definition compiles on the platform; docs/prove2me.md records the three outputs."

## Milestone v3.110: Use quandle maps with the existing operations on sets
Deliverable: The registry admits quandles and their three constructors, and computes the old operations through their forgetful functors.
Inspect: Check `FullExtensionTrials/Construction/Statements.lean` and `Proofs.lean`. On the dihedral quandle of order three, recover the nine affine endomorphisms and the image {0, 2} of {0, 1} under doubling. Check the rejected permutation in order four.
Acceptance: just test-push

### Unit U60: T693
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Dihedral.lean
Budget: 1h
Agent: open-high
- [x] T693 id = "T693"
    order = 58
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T693 and the passing recipes of its acceptance"}
    goals = []
    description = "The affine maps are all endomorphisms of the dihedral quandle of ℤ/3. Agent: open-high. For every n the map x ↦ ax + b is an endomorphism of the dihedral quandle of ℤ/n, where x ◃ y = 2x − y. For n = 3 every endomorphism is of this form for exactly one pair (a, b), so there are 9. The number 9 is the first acceptance value of the quandle example, and `affine` gives the maps on which the later functor equations are tested. The file, its statements, hints and check are given in full. Full text: [records/units/T693.md](records/units/T693.md)."
    acceptance = "just test-file on Dihedral.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the affine maps and the 9 endomorphisms."

### Unit U61: T694
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/DihedralImages.lean
Budget: 0.5h
Agent: open-standard
- [x] T694 id = "T694"
    order = 59
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T694 and the passing recipes of its acceptance"}
    goals = []
    description = "A direct image and a refused map for dihedral quandles. Agent: open-standard. The map x ↦ 2x of the dihedral quandle of ℤ/3 sends the subset {0, 1} to {0, 2}. On ℤ/4 the permutation that exchanges 0 and 1 and fixes 2 and 3 is not a morphism, because 0 ◃ 2 = 2 and 1 ◃ 2 = 0. These are the positive and the negative example of the acceptance of the quandle example. The file, its statements, hints and check are given in full. Full text: [records/units/T694.md](records/units/T694.md)."
    acceptance = "just test-file on DihedralImages.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the direct image {0, 2} and the refused map on ℤ/4."

### Unit U62: T695
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/RangeClosed.lean
Budget: 0.5h
Agent: open-standard
- [x] T695 id = "T695"
    order = 60
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T695 and the passing recipes of its acceptance"}
    goals = []
    description = "The image of a morphism of quandles is closed under both operations. Agent: open-standard. For a morphism f of racks (in particular of quandles) f(x ◃⁻¹ y) = f(x) ◃⁻¹ f(y), and the image of f is closed under ◃ and under ◃⁻¹. The statement is one of the equations of T374 and holds for all three constructors at once. The file, its statements, hints and check are given in full. Full text: [records/units/T695.md](records/units/T695.md)."
    acceptance = "just test-file on RangeClosed.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the image, which is closed under ◃ and ◃⁻¹."

### Unit U63: T902
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/TrivialQuandle.lean
Budget: 0.5h
Agent: open-standard
- [x] T902 id = "T902"
    order = 61
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T902 and the passing recipes of its acceptance"}
    goals = []
    description = "The trivial quandle of a set and the maps between trivial quandles. Agent: open-standard. On every set X the operation x ◃ y = y is a quandle, and every map of sets f : X → Y is a morphism of the trivial quandles. Identities and composites are preserved, and the maps X → Y are all morphisms. In the conjugation quandle of an abelian group x ◃ y = y too. The trivial quandle is the first of the three constructors of the quandle example, and the last statement compares it with the third. The file, its statements, hints and check are given in full. Full text: [records/units/T902.md](records/units/T902.md)."
    acceptance = "just test-file on TrivialQuandle.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the operation, the functor laws, the bijection and the abelian groups."

### Unit U64: T903
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/AffineComposition.lean
Budget: 0.5h
Agent: open-high
- [x] T903 id = "T903"
    order = 62
    prerequisites = ["T693"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T903 and the passing recipes of its acceptance"}
    goals = []
    description = "The affine maps of ℤ/n form a monoid. Agent: open-high. The composite of x ↦ ax + b after x ↦ cx + d is x ↦ acx + (ad + b), and (1, 0) gives the identity. The pairs (a, b) form a monoid with the product (ac, ad + b), and a pair is determined by its map. The monoid is the category of admitted maps on which the dihedral quandle is a functor. The file, its statements, hints and check are given in full. Full text: [records/units/T903.md](records/units/T903.md)."
    acceptance = "just test-file on AffineComposition.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the identity, the composites, the injectivity and the product of pairs."

### Unit U65: T904
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/ConjugationQuandle.lean
Budget: 0.5h
Agent: open-high
- [x] T904 id = "T904"
    order = 63
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T904 and the passing recipes of its acceptance"}
    goals = []
    description = "The conjugation quandle respects identities and composites of homomorphisms. Agent: open-high. For a group let x ◃ y = xyx⁻¹. The morphism of quandles of a homomorphism respects identities and composites, and it determines the homomorphism. One has x ◃ y = y if and only if xy = yx. In the symmetric group on 3 points (0 1) ◃ (1 2) = (0 2). For a target H ≠ 1 there is a morphism of quandles that is not from a homomorphism: the constant map with a value h ≠ 1. These are the functor equations of the third constructor of the quandle example; the last statement shows that its admitted maps are fewer than all maps of quandles. The file, its statements, hints and check are given in full. Full text: [records/units/T904.md](records/units/T904.md)."
    acceptance = "just test-file on ConjugationQuandle.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor laws, the fixed elements, the value in the symmetric group and the constant map."

### Unit U66: T905
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/QuandleCategory.lean
Budget: 1h
Agent: open-high
- [x] T905 id = "T905"
    order = 64
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T905 and the passing recipes of its acceptance"}
    goals = []
    description = "The category of quandles and its functor to sets. Agent: open-high. The objects are the quandles and the morphisms are the maps f with f(x ◃ y) = f(x) ◃ f(y). The functor U to sets forgets the operation. U is faithful, and a morphism whose map is bijective is an isomorphism of quandles. This is the new category of the quandle example with its structural functor to the baseline. The file, its statements, hints and check are given in full. Full text: [records/units/T905.md](records/units/T905.md)."
    acceptance = "just test-file on QuandleCategory.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the faithful functor to sets and the reflected isomorphisms."

### Unit U67: T906
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/ConstructorFunctors.lean
Budget: 0.5h
Agent: open-standard
- [x] T906 id = "T906"
    order = 65
    prerequisites = ["T902", "T903", "T904", "T905"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T906 and the passing recipes of its acceptance"}
    goals = []
    description = "The three constructors of quandles are functors. Agent: open-standard. The trivial quandle is a functor on sets, the conjugation quandle a functor on groups, and the dihedral quandle of ℤ/n a functor on the category with one object whose morphisms are the pairs (a, b). Followed by the functor U to sets they are the identity of sets, the functor to sets of the groups, and the maps x ↦ ax + b on ℤ/n. The first functor is full and faithful. The equations of the baseline operations in T374 are about the composites with U that are computed here. The file, its statements, hints and check are given in full. Full text: [records/units/T906.md](records/units/T906.md)."
    acceptance = "just test-file on ConstructorFunctors.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the composites with the functor to sets."

### Unit U68: T373
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T373 id = "T373"
    order = 66
    prerequisites = ["T693", "T694", "T695", "T902", "T903", "T904", "T905", "T906", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T373 and the passing recipes of its acceptance"}
    goals = []
    description = "New category with functors to the baseline: quandles. Agent: frontier. A quandle is a set with x ◃ y such that x ◃ −  is a bijection, x ◃ (y ◃ z) = (x ◃ y) ◃ (x ◃ z) and x ◃ x = x. Delivered by units: the affine maps of the dihedral quandle and its 9 endomorphisms on ℤ/3 (T693), a direct image and a refused map (T694), the image of a morphism (T695), the trivial quandle of a set, x ◃ y = y (T902), the monoid of the affine maps (T903), the conjugation quandle of a group, x ◃ y = xyx⁻¹, on homomorphisms (T904), the category of quandles with maps f(x ◃ y) = f(x) ◃ f(y) and its structural functor U to sets (T905), and the three constructors as functors on their admitted maps, where the dihedral quandle on ℤ/n has x ◃ y = 2x − y and the maps of T693 (T906). Define here in `Statements.lean` the proposition `Construction.completeInterface`, the conjunction of the equations of T374 and of the statements of the eight units. The equations of T374 are stated for the baseline operations: the power set with direct image, the product with a fixed set and the maps from a fixed set. Sources: the files of the units, Mathlib `Quandle`, `ShelfHom`, `Quandle.Conj`, `Quandle.Dihedral`, and the released rows of the baseline operations."
    acceptance = "just test-file on Statements.lean passes. The conjunction names the 9 endomorphisms x ↦ ax + b of the dihedral quandle on ℤ/3."

### Unit U69: T374
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Proofs.lean
Budget: 2h
Agent: frontier
- [ ] T374 id = "T374"
    order = 67
    prerequisites = ["T373"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T374 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove for each of the three constructors and each baseline operation O the equations (O ∘ U)(X) = O(U X) and (O ∘ U)(f) = O(U f), with identities and composites. Agent: frontier. The composites of the constructors with U are computed in T906; that the image of a morphism of quandles is closed under ◃ is T695. Prove `Construction.completeInterface_proved` from these equations and the theorems of the units, and register the category, the functor U, the three constructors and the declarations of the units with the bodies of the derived operations."
    acceptance = "just test-file on Proofs.lean passes. The released direct image of {0, 1} under f(x) = 2x on the dihedral quandle of ℤ/3 is {0, 2}; the registry refuses as a morphism on ℤ/4 the map that exchanges 0 and 1 and fixes 2 and 3, because 0 ◃ 2 = 2 and 1 ◃ 2 = 0."

## Milestone v3.701: Compute commuting pairs functorially
Deliverable: A group homomorphism acts on commuting pairs by applying it to each coordinate. Subgroup inclusions induce the expected injections.
Inspect: Check `FullExtensionTrials/GenericOperation/Statements.lean` and `Proofs.lean`. Count 18 pairs for S₃ and 40, 16 and 4 for the integral orthogonal group of x² + y² and the two specified subgroups.
Acceptance: just test-push

### Unit U70: T696
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SymmetricThree.lean
Budget: 0.5h
Agent: open-standard
- [x] T696 id = "T696"
    order = 68
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T696 and the passing recipes of its acceptance"}
    goals = []
    description = "The symmetric group on 3 points has 18 commuting pairs. Agent: open-standard. The set {(g, h) : gh = hg} of the symmetric group on 3 points has 18 elements. The 3-cycle 0 ↦ 1 ↦ 2 ↦ 0 and the exchange of 0 and 1 are not in it. The number 18 = 6 · 3 is the acceptance value of the operation of commuting pairs, and the refused pair shows that the condition is not empty. The file, its statements, hints and check are given in full. Full text: [records/units/T696.md](records/units/T696.md)."
    acceptance = "just test-file on SymmetricThree.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the number 18."

### Unit U71: T697
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Definitions.lean
Budget: 0.5h
Agent: open-standard
- [x] T697 id = "T697"
    order = 69
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T697 and the passing recipes of its acceptance"}
    goals = []
    description = "The set of commuting pairs of a group and its maps. Agent: open-standard. C(G) = {(g, h) ∈ G × G : gh = hg}. A homomorphism f acts by (g, h) ↦ (f g, f h); identities and composites are preserved; an injective f acts by an injection; for a subgroup H the image of C(H) in C(G) is C(G) ∩ (H × H). All later statements of the example use this definition; the functor from groups to sets is built from it without a new proof. The file, its statements, hints and check are given in full. Full text: [records/units/T697.md](records/units/T697.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on identities, composites and the image C(G) ∩ (H × H) of C(H)."

### Unit U72: T698
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/HomsFromSquare.lean
Budget: 1h
Agent: open-high
- [x] T698 id = "T698"
    order = 70
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T698 and the passing recipes of its acceptance"}
    goals = []
    description = "Homomorphisms from ℤ² to a group are the commuting pairs. Agent: open-high. For every group G the map f ↦ (f(1, 0), f(0, 1)) is a bijection from the homomorphisms ℤ² → G to the pairs (g, h) with gh = hg. The inverse sends (g, h) to (m, n) ↦ gᵐhⁿ. This is one of the four theorems of T376 and needs no other file of the example. The file, its statements, hints and check are given in full. Full text: [records/units/T698.md](records/units/T698.md)."
    acceptance = "just test-file on HomsFromSquare.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijection."

### Unit U73: T907
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Conjugation.lean
Budget: 0.5h
Agent: open-high
- [x] T907 id = "T907"
    order = 71
    prerequisites = ["T697"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T907 and the passing recipes of its acceptance"}
    goals = []
    description = "A group acts by conjugation on its commuting pairs. Agent: open-high. For x in a group G the pair (xgx⁻¹, xhx⁻¹) of a commuting pair (g, h) commutes. This is an action of G on the set C(G) of commuting pairs, namely the action of the inner automorphisms, and homomorphisms respect it. A pair is fixed by all x if and only if g and h are central. T376 asks for this action; it needs no other declaration of the example than C(G). The file, its statements, hints and check are given in full. Full text: [records/units/T907.md](records/units/T907.md)."
    acceptance = "just test-file on Conjugation.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the action by conjugation, its compatibility with homomorphisms and its fixed pairs."

### Unit U74: T908
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquareNaturality.lean
Budget: 0.5h
Agent: open-standard
- [x] T908 id = "T908"
    order = 72
    prerequisites = ["T697", "T698"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T908 and the passing recipes of its acceptance"}
    goals = []
    description = "The bijection of commuting pairs with homomorphisms from ℤ² is natural. Agent: open-standard. Let z : ℤ² → G correspond to the commuting pair (g, h). For a homomorphism f : G → H the composite f ∘ z corresponds to (f(g), f(h)), and the same holds for the inverse bijection. The composite of z with the exchange of the two factors of ℤ² corresponds to (h, g). T376 asks for this naturality. The file, its statements, hints and check are given in full. Full text: [records/units/T908.md](records/units/T908.md)."
    acceptance = "just test-file on SquareNaturality.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the naturality of both directions and the exchange."

### Unit U75: T909
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Counting.lean
Budget: 0.5h
Agent: open-standard
- [x] T909 id = "T909"
    order = 73
    prerequisites = ["T697"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T909 and the passing recipes of its acceptance"}
    goals = []
    description = "The number of commuting pairs of a finite group. Agent: open-standard. The number of commuting pairs of a group G is the number of conjugacy classes times |G|. For an abelian group it is |G|². An isomorphism G ≅ H gives a bijection C(G) ≅ C(H), and a subgroup of a finite group has at most as many commuting pairs as the group. The formula gives the numbers 40, 16 and 4 of the acceptance of T376. The file, its statements, hints and check are given in full. Full text: [records/units/T909.md](records/units/T909.md)."
    acceptance = "just test-file on Counting.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the counting formula, the abelian case and the subgroups."

### Unit U76: T910
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquareForm.lean
Budget: 1h
Agent: open-high
- [x] T910 id = "T910"
    order = 74
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T910 and the passing recipes of its acceptance"}
    goals = []
    description = "The form x² + y² on ℤ² has 8 automorphisms. Agent: open-high. The integral matrices M with M Mᵀ = 1 are the 8 matrices (±1, 0; 0, ±1) and (0, ±1; ±1, 0). Four of them have the determinant 1, and two of them fix the vector (1, 0). Both sets are subgroups. This is the group with its two subgroups on which T376 tests the operation; the group is an old constructor, the automorphism group of a form. The file, its statements, hints and check are given in full. Full text: [records/units/T910.md](records/units/T910.md)."
    acceptance = "just test-file on SquareForm.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the 8 matrices and the numbers 8, 4 and 2."

### Unit U77: T911
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquarePairs.lean
Budget: 0.5h
Agent: open-high
- [x] T911 id = "T911"
    order = 75
    prerequisites = ["T909", "T910"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T911 and the passing recipes of its acceptance"}
    goals = []
    description = "The automorphisms of x² + y² have 40 commuting pairs, the two subgroups have 16 and 4. Agent: open-high. The group of the 8 automorphisms of x² + y² on ℤ² has 40 commuting pairs and 5 conjugacy classes. Its subgroup of determinant 1 is abelian with 4 elements and has 16; the stabilizer of (1, 0) is abelian with 2 elements and has 4. These are the numbers of the acceptance of T376. The file, its statements, hints and check are given in full. Full text: [records/units/T911.md](records/units/T911.md)."
    acceptance = "just test-file on SquarePairs.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 40, 16, 4 and 5."

### Unit U78: T912
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/PairsFunctor.lean
Budget: 0.5h
Agent: open-standard
- [x] T912 id = "T912"
    order = 76
    prerequisites = ["T697"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T912 and the passing recipes of its acceptance"}
    goals = []
    description = "The commuting pairs are a functor from groups to sets. Agent: open-standard. G ↦ C(G) is a functor from groups to sets, which sends (g, h) to (f(g), f(h)) and an injective homomorphism to an injective map. C(G) is the set on which the maps (g, h) ↦ gh and (g, h) ↦ hg agree: every map t : T → G × G with equal composites is in exactly one way a map to C(G). The functor is the new operation of the example; the universal property is what the comparison with the released equalizer in T375 needs. The file, its statements, hints and check are given in full. Full text: [records/units/T912.md](records/units/T912.md)."
    acceptance = "just test-file on PairsFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the functor, the injectivity and the universal property."

### Unit U79: T375
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Statements.lean, LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Functor.lean
Budget: 1.5h
Agent: frontier
- [ ] T375 id = "T375"
    order = 77
    prerequisites = ["T696", "T697", "T698", "T907", "T908", "T909", "T910", "T911", "T912", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T375 and the passing recipes of its acceptance"}
    goals = []
    description = "New operation on a baseline category: commuting pairs. Agent: frontier. Delivered by units: for a group G the set C(G) = {(g, h) ∈ G × G : gh = hg} with the action of the homomorphisms and of the subgroups (T697), the 18 pairs of the symmetric group on 3 points (T696), the bijection with the homomorphisms from ℤ² (T698) and its naturality (T908), the functor C from groups to sets with the universal property of the set on which (g, h) ↦ gh and (g, h) ↦ hg agree (T912), the conjugation (T907), the counting formula (T909) and the numbers for the form x² + y² (T910, T911). Compare here in `Functor.lean` the functor C with the released equalizer of the two maps (g, h) ↦ gh and (g, h) ↦ hg by a natural isomorphism. The old constructors to which it is applied are the automorphism groups of finite forms, the subgroups with their inclusions and the stabilizers of vectors. The proposition `GenericOperation.completeInterface` in `Statements.lean` is the conjunction of the equations of T376 and of the statements of the nine units."
    acceptance = "just test-file on Statements.lean passes. The functor at the symmetric group on 3 points has 18 elements."

### Unit U80: T376
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Proofs.lean
Budget: 1.5h
Agent: frontier
- [ ] T376 id = "T376"
    order = 78
    prerequisites = ["T375"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T376 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that the inclusion of a subgroup H → G acts through the functor of T912 as the injection of T697 with image C(G) ∩ (H × H). Agent: frontier. That conjugation acts on C(G) is T907, that the bijection of T698 is natural in G is T908, and that for G finite the number of elements of C(G) is |G| times the number of conjugacy classes is T909. No declaration of an old constructor changes. Prove `GenericOperation.completeInterface_proved` and register the declarations with the bodies of the derived operations."
    acceptance = "just test-file on Proofs.lean passes. For the group O of the form x² + y² on ℤ² (8 elements), its subgroup of determinant 1 (4 elements) and the stabilizer of (1, 0) (2 elements) the numbers of the registered operation are 40, 16 and 4, by T911; for an inclusion of these subgroups the map on pairs is the restriction of the identity."

## Milestone v3.702: Construct the Heisenberg group of a bilinear map
Deliverable: A compatible triple of maps induces a homomorphism between the associated Heisenberg groups, with the construction available through the registry.
Inspect: Check `FullExtensionTrials/GroupValued/Statements.lean` and `Proofs.lean`. The product over ℤ/2 gives eight elements. Over ℤ check the accepted factors (2,2,4) and the refused factors (2,2,2).
Acceptance: just test-push

### Unit U81: T699
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Definitions.lean
Budget: 0.5h
Agent: open-high
- [x] T699 id = "T699"
    order = 79
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T699 and the passing recipes of its acceptance"}
    goals = []
    description = "The Heisenberg group of a bilinear map. Agent: open-high. For abelian groups A, B, C and β : A × B → C bilinear the set A × B × C is a group with (a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + β(a, b′)), unit (0, 0, 0) and inverse (−a, −b, −c + β(a, b)). The maps c ↦ (0, 0, c) and (a, b, c) ↦ (a, b) are homomorphisms. The next three units and the functor of T377 stand on this file. The file, its statements, hints and check are given in full. Full text: [records/units/T699.md](records/units/T699.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the group laws."

### Unit U82: T700
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Commutator.lean
Budget: 0.5h
Agent: open-high
- [x] T700 id = "T700"
    order = 80
    prerequisites = ["T699"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T700 and the passing recipes of its acceptance"}
    goals = []
    description = "Commutators in the Heisenberg group. Agent: open-high. The commutator of (a, b, c) and (a′, b′, c′) is (0, 0, β(a, b′) − β(a′, b)). The two elements commute if and only if β(a, b′) = β(a′, b). For β = 0 the group is abelian. The formula is one of the statements of T378; the later use of the example is the image of a commutator under a morphism. The file, its statements, hints and check are given in full. Full text: [records/units/T700.md](records/units/T700.md)."
    acceptance = "just test-file on Commutator.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the commutator formula."

### Unit U83: T701
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Exactness.lean
Budget: 0.5h
Agent: open-high
- [x] T701 id = "T701"
    order = 81
    prerequisites = ["T699"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T701 and the passing recipes of its acceptance"}
    goals = []
    description = "The Heisenberg group is a central extension. Agent: open-high. In C → H(β) → A × B the first map is injective, the second is surjective, the image of the first is the kernel of the second, and this image lies in the centre of H(β). These are the exactness statements of T378. The file, its statements, hints and check are given in full. Full text: [records/units/T701.md](records/units/T701.md)."
    acceptance = "just test-file on Exactness.lean passes, and the check command of the record prints `accepted`. It repeats the statements on exactness and centrality."

### Unit U84: T702
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/ResidueTwo.lean
Budget: 1h
Agent: open-high
- [x] T702 id = "T702"
    order = 82
    prerequisites = ["T699"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T702 and the passing recipes of its acceptance"}
    goals = []
    description = "The Heisenberg group of the product of ℤ/2. Agent: open-high. For the multiplication ℤ/2 × ℤ/2 → ℤ/2 the Heisenberg group has 8 elements, its centre is {(0, 0, 0), (0, 0, 1)} and the commutator of (1, 0, 0) and (0, 1, 0) is (0, 0, 1). These are the acceptance values of T377 and T378. The file, its statements, hints and check are given in full. Full text: [records/units/T702.md](records/units/T702.md)."
    acceptance = "just test-file on ResidueTwo.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the 8 elements, the centre and one commutator."

### Unit U85: T913
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Functoriality.lean
Budget: 0.5h
Agent: open-standard
- [x] T913 id = "T913"
    order = 83
    prerequisites = ["T699"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T913 and the passing recipes of its acceptance"}
    goals = []
    description = "The Heisenberg group is functorial in the bilinear map. Agent: open-standard. Let β : A × B → C and β′ : A′ × B′ → C′ be bilinear, and let f, g, h be homomorphisms with h(β(a, b)) = β′(f a, g b). Then (a, b, c) ↦ (f a, g b, h c) is a homomorphism of the Heisenberg groups. Identities and composites are preserved, and the inclusion of C and the projection to A × B are natural. These are the equations of the functor H of the example. The file, its statements, hints and check are given in full. Full text: [records/units/T913.md](records/units/T913.md)."
    acceptance = "just test-file on Functoriality.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor laws and the naturality of inclusion and projection."

### Unit U86: T914
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/IntegerScaling.lean
Budget: 0.5h
Agent: open-high
- [x] T914 id = "T914"
    order = 84
    prerequisites = ["T700", "T913"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T914 and the passing recipes of its acceptance"}
    goals = []
    description = "An admitted and a refused morphism of the product of ℤ. Agent: open-high. For the product ℤ × ℤ → ℤ the maps f = g = 2, h = 4 satisfy h(ab) = f(a)g(b), and f = g = h = 2 do not; the map (a, b, c) ↦ (2a, 2b, 2c) does not respect the product of the Heisenberg group. Under the admitted morphism a commutator goes to the commutator of the images, for example (0, 0, 1) to (0, 0, 4). This is the acceptance example of T378 with its later use, the image of a commutator. The file, its statements, hints and check are given in full. Full text: [records/units/T914.md](records/units/T914.md)."
    acceptance = "just test-file on IntegerScaling.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the admitted and the refused maps and the commutator (0, 0, 4)."

### Unit U87: T915
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/BilinearCategory.lean
Budget: 0.5h
Agent: open-high
- [x] T915 id = "T915"
    order = 85
    prerequisites = ["T913"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T915 and the passing recipes of its acceptance"}
    goals = []
    description = "The category of bilinear maps and the Heisenberg functor. Agent: open-high. The objects are the bilinear maps β : A × B → C of abelian groups; the morphisms are the triples (f, g, h) with h(β(a, b)) = β′(f a, g b). β ↦ H(β) is a functor to groups, and C → H(β) and H(β) → A × B are natural transformations. This is the source category and the functor of T377. The file, its statements, hints and check are given in full. Full text: [records/units/T915.md](records/units/T915.md)."
    acceptance = "just test-file on BilinearCategory.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the functor and of the inclusion."

### Unit U88: T377
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T377 id = "T377"
    order = 86
    prerequisites = ["T699", "T700", "T701", "T702", "T913", "T914", "T915", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T377 and the passing recipes of its acceptance"}
    goals = []
    description = "New construction with values in groups: the Heisenberg group of a bilinear map. Agent: frontier. Delivered by units: the group H(β) = A × B × C with (a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + β(a, b′)), unit (0, 0, 0) and inverse (−a, −b, −c + β(a, b)), the inclusion C → H(β) and the projection H(β) → A × B (T699), the commutators (T700), exactness and centrality (T701), the group of the product of ℤ/2 (T702), the action of the triples (f, g, h) by components (T913), the example of the product of ℤ (T914), and the source category, which has the bilinear maps β : A × B → C of abelian groups as objects and the triples (f, g, h) with h(β(a, b)) = β′(f a, g b) as morphisms, with the functor H to groups (T915). Define here in `Statements.lean` the proposition `GroupValued.completeInterface`, the conjunction of the equations of T378 and of the statements of the seven units."
    acceptance = "just test-file on Statements.lean passes. The functor at the product ℤ/2 × ℤ/2 → ℤ/2 has 8 elements."

### Unit U89: T378
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Proofs.lean
Budget: 1.5h
Agent: frontier
- [ ] T378 id = "T378"
    order = 87
    prerequisites = ["T377"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T378 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `GroupValued.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. That H is a functor and that inclusion and projection are natural in β are T913 and T915. The group laws, exactness with C central and the commutator (0, 0, β(a, b′) − β(a′, b)) are the theorems of T699, T701 and T700. The later use is the image of a commutator under H(f, g, h), with the values of T914."
    acceptance = "just test-file on Proofs.lean passes. For A = B = C = ℤ, f = g = 2 and h = 4 is a morphism of the product and f = g = h = 2 is refused; the image of a commutator under this morphism is the commutator of the images. The conjunction contains the centre {(0, 0, 0), (0, 0, 1)} and the commutator (0, 0, 1) for the product on ℤ/2, and that the group is abelian for β = 0."

## Milestone v3.703: Classify central elements of order dividing two
Deliverable: The fibre of the classifier over a group consists of the allowed central elements. Its maps preserve the selected element.
Inspect: Check `FullExtensionTrials/ClassifierRefinement/Statements.lean` and `Proofs.lean`. Count the two choices in the quaternion group of order eight and check why a transposition of S₃ is refused.
Acceptance: just test-push

### Unit U90: T703
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/FibreCounts.lean
Budget: 0.5h
Agent: open-standard
- [x] T703 id = "T703"
    order = 88
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T703 and the passing recipes of its acceptance"}
    goals = []
    description = "Central elements of order at most two in four finite groups. Agent: open-standard. Z(G)[2] = {z ∈ Z(G) : z² = 1} has 2 elements for the quaternion group with 8 elements, 2 for the dihedral group with 8 elements, 4 for (ℤ/2)² and 1 for the symmetric group on 3 points. These four numbers are the acceptance values of the fibres of the classifier of T379. The file, its statements, hints and check are given in full. Full text: [records/units/T703.md](records/units/T703.md)."
    acceptance = "just test-file on FibreCounts.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 2, 2, 4 and 1."

### Unit U91: T704
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Transport.lean
Budget: 0.5h
Agent: open-high
- [x] T704 id = "T704"
    order = 89
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T704 and the passing recipes of its acceptance"}
    goals = []
    description = "An isomorphism of groups transports central elements of order at most two. Agent: open-high. An isomorphism e : G ≅ H restricts to a bijection Z(G)[2] ≅ Z(H)[2] with Z(G)[2] = {z ∈ Z(G) : z² = 1}. Identities and composites are preserved. This is the transport of refinements that T380 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T704.md](records/units/T704.md)."
    acceptance = "just test-file on Transport.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijection with identities and composites."

### Unit U92: T705
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Refusals.lean
Budget: 0.5h
Agent: open-standard
- [x] T705 id = "T705"
    order = 90
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T705 and the passing recipes of its acceptance"}
    goals = []
    description = "Refused central elements and a refused homomorphism. Agent: open-standard. No transposition of 3 points is central. The double of 1 in ℤ/4 is not 0. The trivial endomorphism of ℤ/2 does not send 1 to 1. These are the three negative examples of T380; the last shows that the functor (G, z) ↦ G is not full. The file, its statements, hints and check are given in full. Full text: [records/units/T705.md](records/units/T705.md)."
    acceptance = "just test-file on Refusals.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the three refusals."

### Unit U93: T916
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Category.lean
Budget: 1h
Agent: open-high
- [x] T916 id = "T916"
    order = 91
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T916 and the passing recipes of its acceptance"}
    goals = []
    description = "The category of groups with a central element of order at most two. Agent: open-high. The objects of E are the pairs (G, z) of a group and z ∈ Z(G) with z² = 1; the morphisms are the homomorphisms that send z to z′. The functor p : E → groups forgets z. p is faithful, p(G, z) = G, and a homomorphism is in the image of p if and only if it sends z to z′. p is not full: the trivial endomorphism of ℤ/2 does not send 1 to 1. This is the new classifier of the example with its admission `refine`. The file, its statements, hints and check are given in full. Full text: [records/units/T916.md](records/units/T916.md)."
    acceptance = "just test-file on Category.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the faithful functor, its image on morphisms and that it is not full."

### Unit U94: T917
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Fibre.lean
Budget: 1h
Agent: open-high
- [x] T917 id = "T917"
    order = 92
    prerequisites = ["T916", "T703"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T917 and the passing recipes of its acceptance"}
    goals = []
    description = "The strict fibres of the functor that forgets the central element are discrete. Agent: open-high. The strict fibre of p : E → groups over a group G is the discrete category on Z(G)[2] = {z ∈ Z(G) : z² = 1}. It has 2 objects for the quaternion group with 8 elements, 2 for the dihedral group with 8 elements, 4 for (ℤ/2)² and 1 for the symmetric group on 3 points. The four numbers are the acceptance of T379. The file, its statements, hints and check are given in full. Full text: [records/units/T917.md](records/units/T917.md)."
    acceptance = "just test-file on Fibre.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the discrete fibre and the numbers 2, 2, 4 and 1."

### Unit U95: T918
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/UniversalProperty.lean
Budget: 0.5h
Agent: open-high
- [x] T918 id = "T918"
    order = 93
    prerequisites = ["T916"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T918 and the passing recipes of its acceptance"}
    goals = []
    description = "The universal property of the category of central elements of order at most two. Agent: open-high. For a functor T : D → groups the functors S : D → E with p ∘ S = T correspond to the families z_d ∈ Z(T d) with z_d² = 1 and T(u)(z_d) = z_d′ for every u : d → d′. This is the universal property that T380 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T918.md](records/units/T918.md)."
    acceptance = "just test-file on UniversalProperty.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor of a family and the correspondence."

### Unit U96: T919
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/IsoLift.lean
Budget: 0.5h
Agent: open-high
- [x] T919 id = "T919"
    order = 94
    prerequisites = ["T916", "T704"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T919 and the passing recipes of its acceptance"}
    goals = []
    description = "An isomorphism of groups lifts to the refinements. Agent: open-high. For an isomorphism e : G ≅ H and z ∈ Z(G) with z² = 1 the pairs (G, z) and (H, e(z)) are isomorphic in E, by an isomorphism over e. Two pairs (G, z) and (H, w) are isomorphic if and only if some isomorphism e : G ≅ H has e(z) = w. T380 asks that the transport along isomorphisms gives isomorphisms of the refinements. The file, its statements, hints and check are given in full. Full text: [records/units/T919.md](records/units/T919.md)."
    acceptance = "just test-file on IsoLift.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the isomorphism over e and the criterion."

### Unit U97: T379
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T379 id = "T379"
    order = 95
    prerequisites = ["T703", "T704", "T705", "T916", "T917", "T918", "T919", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T379 and the passing recipes of its acceptance"}
    goals = []
    description = "New classifier: a central element of order at most two. Agent: frontier. Delivered by units: the number of the elements of Z(G)[2] = {z ∈ Z(G) : z² = 1} for four groups (T703), the transport by isomorphisms (T704), three refusals (T705), the category E, whose objects are the pairs (G, z) of a group and z ∈ Z(G) with z² = 1 and whose morphisms are the homomorphisms that send z to z′, with the functor p : E → groups that forgets z and the admission of G, z and proofs of centrality and of z² = 1 (T916), the strict fibre over G, which is the discrete category on Z(G)[2] (T917), the universal property (T918) and the isomorphisms (T919). Define here in `Statements.lean` the proposition `ClassifierRefinement.completeInterface`, the conjunction of the equations of T380 and of the statements of the seven units."
    acceptance = "just test-file on Statements.lean passes. The fibre over the quaternion group with 8 elements has 2 objects, over the dihedral group with 8 elements 2, over (ℤ/2)² 4 and over the symmetric group on 3 points 1."

### Unit U98: T380
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Proofs.lean
Budget: 1.5h
Agent: frontier
- [ ] T380 id = "T380"
    order = 96
    prerequisites = ["T379"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T380 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ClassifierRefinement.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. The universal property is T918: for T : D → groups the functors S : D → E with p ∘ S = T correspond to the families z_d ∈ Z(T d)[2] with T(u)(z_d) = z_{d′} for every u : d → d′. That p is faithful and that p(refine(G, z)) = G are in T916; that the bijection of T704 for an isomorphism G ≅ G′ gives an isomorphism of the refinements in E is T919."
    acceptance = "just test-file on Proofs.lean passes. A transposition in the symmetric group on 3 points is refused, because it is not central; the element 1 of ℤ/4 is refused, because its double is 2; p is not full: the trivial endomorphism of ℤ/2 does not send 1 to 1."

## Milestone v3.704: Distinguish comparisons between products and underlying sets
Deliverable: Different integral matrices give distinct natural comparisons between the same two composite functors. The chosen comparison determines subsequent maps.
Inspect: Check `FullExtensionTrials/RouteComparisons/Statements.lean` and `Proofs.lean`. Evaluate the identity, exchange and shear at (0,1) over ℤ/2. The results are (0,1), (1,0) and (1,1), respectively. Check composition.
Acceptance: just test-push

### Unit U99: T706
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Component.lean
Budget: 0.5h
Agent: open-high
- [x] T706 id = "T706"
    order = 97
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T706 and the passing recipes of its acceptance"}
    goals = []
    description = "The map of pairs that is given by an integral 2 × 2 matrix. Agent: open-high. For an abelian group A and M = (m, n; k, l) over ℤ the map (a, b) ↦ (ma + nb, ka + lb) of A × A is natural in A; the unit matrix gives the identity, MN gives the composite, and a matrix with an inverse gives a bijection. The natural transformations α_M of T381 have these maps as components, so that T382 has no computation left. The file, its statements, hints and check are given in full. Full text: [records/units/T706.md](records/units/T706.md)."
    acceptance = "just test-file on Component.lean passes, and the check command of the record prints `accepted`. It repeats the statements on naturality, identity, composite and inverse."

### Unit U100: T707
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/ResidueTwo.lean
Budget: 0.5h
Agent: open-standard
- [x] T707 id = "T707"
    order = 98
    prerequisites = ["T706"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T707 and the passing recipes of its acceptance"}
    goals = []
    description = "Three different comparisons at ℤ/2. Agent: open-standard. With s = (0, 1; 1, 0) and t = (1, 1; 0, 1) the element (0, 1) of ℤ/2 × ℤ/2 goes to (0, 1), (1, 0) and (1, 1) under α_1, α_s and α_t. The composites α_s ∘ α_t and α_t ∘ α_s send it to (1, 1) and (1, 0). For (1, 1; 0, 0) the map is not injective. These are the acceptance values of T381 and T382. The file, its statements, hints and check are given in full. Full text: [records/units/T707.md](records/units/T707.md)."
    acceptance = "just test-file on ResidueTwo.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the six values."

### Unit U101: T920
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Comparison.lean
Budget: 1h
Agent: open-high
- [x] T920 id = "T920"
    order = 99
    prerequisites = ["T706"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T920 and the passing recipes of its acceptance"}
    goals = []
    description = "Each integral 2 × 2 matrix gives a comparison of U(A × A) with U(A) × U(A). Agent: open-high. Let F(A) = U(A × A) and G(A) = U(A) × U(A) on abelian groups. For a 2 × 2 matrix M = (m, n; k, l) over ℤ the maps (a, b) ↦ (ma + nb, ka + lb) are a natural transformation α_M : F → G. Different matrices give different α_M. With the identification of F and G by α_1 one has α_M ∘ α_N = α_{MN}, and α_M is an isomorphism when M is invertible over ℤ. These are the comparisons between two composites with the same source and target, among which the interface has to choose. The file, its statements, hints and check are given in full. Full text: [records/units/T920.md](records/units/T920.md)."
    acceptance = "just test-file on Comparison.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the composition law, the injectivity and the isomorphism."

### Unit U102: T381
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T381 id = "T381"
    order = 100
    prerequisites = ["T706", "T707", "T920", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T381 and the passing recipes of its acceptance"}
    goals = []
    description = "New comparisons between two composites: products and underlying sets. Agent: frontier. Delivered by units: the map (a, b) ↦ (ma + nb, ka + lb) of A × A for a 2 × 2 matrix M = (m, n; k, l) over ℤ with its laws (T706), its values at ℤ/2 (T707), and the comparison α_M : F → G with these maps as components, where F, G : abelian groups → sets are F(A) = U(A × A) and G(A) = U(A) × U(A) (T920). The preferred comparison is α_1; the choice of a comparison is an argument, and the equality of source and target does not identify two of them. Define here in `Statements.lean` the proposition `RouteComparisons.completeInterface`, the conjunction of the equations of T382 and of the statements of the three units."
    acceptance = "just test-file on Statements.lean passes. α_1, the exchange α_s with s = (0, 1; 1, 0) and the shear α_t with t = (1, 1; 0, 1) are three different comparisons at A = ℤ/2."

### Unit U103: T382
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Proofs.lean
Budget: 1h
Agent: frontier
- [ ] T382 id = "T382"
    order = 101
    prerequisites = ["T381"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T382 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RouteComparisons.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. The naturality G(f) ∘ α_M = α_M ∘ F(f), the law α_M ∘ α_N = α_{MN} with the identification of F(A) and G(A) by α_1, and that α_M is an isomorphism when M is invertible over ℤ are T920."
    acceptance = "just test-file on Proofs.lean passes. At A = ℤ/2 the element (0, 1) goes to (0, 1), (1, 0) and (1, 1) under α_1, α_s and α_t; α_s ∘ α_t and α_t ∘ α_s differ at (0, 1): (1, 1) and (1, 0); for M = (1, 1; 0, 0) the component at ℤ/2 is not injective; a call with two comparisons and no choice is refused."

## Milestone v3.705: Pull back a double cover and its sections
Deliverable: A map of sets reindexes double covers contravariantly and induces the specified map of sections, compatibly with identity and composition.
Inspect: Check `FullExtensionTrials/Reindexing/Statements.lean` and `Proofs.lean`. Pull a double cover of a two-element set back along the map with values 0,1,1. Compare its eight sections with the four original sections.
Acceptance: just test-ci

### Unit U104: T716
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Definitions.lean
Budget: 1h
Agent: open-high
- [x] T716 id = "T716"
    order = 102
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T716 and the passing recipes of its acceptance"}
    goals = []
    description = "Double covers of a set and their pullbacks. Agent: open-high. A double cover of a set B is a map p : E → B with an involution τ without fixed point such that p ∘ τ = p and each fibre is one orbit. B × {0, 1} is one. For f : B′ → B the set {(b′, e) : f(b′) = p(e)} with τ(b′, e) = (b′, τ e) is a double cover of B′, and a section s of E gives the section b′ ↦ (b′, s(f b′)). All later statements of the example use this definition and this chosen pullback. The file, its statements, hints and check are given in full. Full text: [records/units/T716.md](records/units/T716.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the pullback, its involution and the section that it receives."

### Unit U105: T717
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionCount.lean
Budget: 1h
Agent: open-high
- [x] T717 id = "T717"
    order = 103
    prerequisites = ["T716"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T717 and the passing recipes of its acceptance"}
    goals = []
    description = "The number of sections of a double cover of a finite set. Agent: open-high. Each fibre of a double cover has 2 elements, and a double cover of a finite set B has 2^|B| sections: 4 over a set with 2 elements, and 8 for the pullback along a map from a set with 3 elements. The numbers 4 and 8 are the acceptance values of T383 and T384; here they are proved for every double cover. The file, its statements, hints and check are given in full. Full text: [records/units/T717.md](records/units/T717.md)."
    acceptance = "just test-file on SectionCount.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 4 and 8."

### Unit U106: T921
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/CoverIsomorphisms.lean
Budget: 1h
Agent: open-high
- [x] T921 id = "T921"
    order = 104
    prerequisites = ["T716"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T921 and the passing recipes of its acceptance"}
    goals = []
    description = "The double covers of a set form a groupoid. Agent: open-high. A morphism of double covers of B is a map over B that commutes with the involutions. Every morphism is a bijection, so the double covers of B form a groupoid. The involution of a double cover is an automorphism of order two, different from the identity when B is not empty. This is the groupoid P(B) of T383. The file, its statements, hints and check are given in full. Full text: [records/units/T921.md](records/units/T921.md)."
    acceptance = "just test-file on CoverIsomorphisms.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijectivity, the composition and the involution as an automorphism."

### Unit U107: T922
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/PullbackFunctor.lean
Budget: 1h
Agent: open-high
- [x] T922 id = "T922"
    order = 105
    prerequisites = ["T921"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T922 and the passing recipes of its acceptance"}
    goals = []
    description = "The pullback of double covers is a functor with unit and comparison isomorphisms. Agent: open-high. A map f : B′ → B gives the functor f* : P(B) → P(B′) that takes the chosen pullback and sends m to (b′, e) ↦ (b′, m e). There are natural isomorphisms id* E → E, (b, e) ↦ e, and (g ∘ f)* E → f* g* E, (b″, e) ↦ (b″, (f b″, e)). This is the reindexing of the family in T383 with its unit and its comparison. The file, its statements, hints and check are given in full. Full text: [records/units/T922.md](records/units/T922.md)."
    acceptance = "just test-file on PullbackFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the components of the two natural isomorphisms."

### Unit U108: T923
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/PullbackCoherence.lean
Budget: 0.5h
Agent: open-standard
- [x] T923 id = "T923"
    order = 106
    prerequisites = ["T922"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T923 and the passing recipes of its acceptance"}
    goals = []
    description = "The coherence laws of the pullback of double covers. Agent: open-standard. The isomorphisms id* E → E and (g ∘ f)* E → f* g* E satisfy the two triangle equations, for f ∘ id and for id ∘ f, and the equation of the two composites (h ∘ g ∘ f)* E → f* g* h* E. With these laws the double covers are a family with reindexing, which T384 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T923.md](records/units/T923.md)."
    acceptance = "just test-file on PullbackCoherence.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two triangle equations and the equation for three maps."

### Unit U109: T924
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionsFunctor.lean
Budget: 0.5h
Agent: open-standard
- [x] T924 id = "T924"
    order = 107
    prerequisites = ["T922"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T924 and the passing recipes of its acceptance"}
    goals = []
    description = "The sections of double covers are a functor that is compatible with the pullback. Agent: open-standard. A morphism m : E → F of double covers of B sends a section s to m ∘ s, so Γ(B, −) is a functor to sets. The map Γ(B, E) → Γ(B′, f* E), s ↦ (b′ ↦ (b′, s(f b′))), is natural in E and compatible with the isomorphisms id* E → E and (g ∘ f)* E → f* g* E. The involution of E fixes no section when B is not empty. The sections are the observation of the family in T383, and T384 asks for these equations. The file, its statements, hints and check are given in full. Full text: [records/units/T924.md](records/units/T924.md)."
    acceptance = "just test-file on SectionsFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the compatibility with both isomorphisms and the involution."

### Unit U110: T925
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionFibres.lean
Budget: 1h
Agent: open-high
- [x] T925 id = "T925"
    order = 108
    prerequisites = ["T717"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T925 and the passing recipes of its acceptance"}
    goals = []
    description = "The map of sections of a pullback, for a surjection and for an inclusion. Agent: open-high. Two sections of E have the same image under Γ(B, E) → Γ(B′, f* E) if and only if they agree on f(B′); so the map is injective for a surjection f. For f : Fin 3 → Fin 2 with the values 0, 1, 1 it is injective from 4 to 8 sections. For the inclusion of the point 0 into Fin 2 each fibre has 2 elements. These are the numbers of the acceptance of T384. The file, its statements, hints and check are given in full. Full text: [records/units/T925.md](records/units/T925.md)."
    acceptance = "just test-file on SectionFibres.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the injectivity, the numbers 4 and 8 and the fibres with 2 elements."

### Unit U111: T383
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T383 id = "T383"
    order = 109
    prerequisites = ["T716", "T717", "T921", "T922", "T923", "T924", "T925", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T383 and the passing recipes of its acceptance"}
    goals = []
    description = "New family with reindexing: double covers of sets. Agent: frontier. Delivered by units: double covers p : E → B with their involution τ, the chosen pullback {(b′, e) : f(b′) = p(e)} with τ(b′, e) = (b′, τ e) and the map of sections (T716), the number of sections (T717), the groupoid P(B) of double covers with the isomorphisms over B that commute with τ (T921), for f : B′ → B the functor f* : P(B) → P(B′) that takes the chosen pullback, with the unit (b, e) ↦ e and the comparison (g ∘ f)* E → f* g* E, (b″, e) ↦ (b″, (f b″, e)) (T922), the coherence laws (T923), and the observation, the set Γ(B, E) of sections, as a functor (T924) with its fibres (T925). Define here in `Statements.lean` the proposition `Reindexing.completeInterface`, the conjunction of the equations of T384 and of the statements of the seven units."
    acceptance = "just test-file on Statements.lean passes. Over a set with 2 elements a double cover has 4 sections."

### Unit U112: T384
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Proofs.lean
Budget: 2h
Agent: frontier
- [ ] T384 id = "T384"
    order = 110
    prerequisites = ["T383"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T384 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Reindexing.completeInterface_proved` and register the family, its reindexing and its observation with the bodies of the derived operations. Agent: frontier. That unit and comparison are natural isomorphisms is T922; the two triangle equations and the equation for three composable maps are T923; that s ↦ (b′ ↦ (b′, s(f b′))) is natural and compatible with both is T924; the numbers of the acceptance are T925."
    acceptance = "just test-file on Proofs.lean passes. For f : Fin 3 → Fin 2 with values 0, 1, 1 the pullback has 8 sections and the map of sections is injective from 4 elements; for the inclusion Fin 1 → Fin 2 the map from 4 to 2 sections has fibres with 2 elements; the projection Fin 2 × Fin 1 → Fin 1 without an involution is refused; f* E and E are not identified for f = id: the unit is applied."

## Milestone v3.706: Transport norms and roots between two quadratic ring presentations
Deliverable: The isomorphism between ℤ[x]/(x² − 2) and ℤ[y]/(y² − 2y − 1) preserves the norm and transports the roots after reduction.
Inspect: Check `FullExtensionTrials/Presentations/Statements.lean` and `Proofs.lean`. Check that 1 + x maps to y and both have norm −1. The roots 3 and 4 modulo seven correspond to 4 and 5.
Acceptance: just test-ci

### Unit U113: T708
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Definitions.lean
Budget: 1h
Agent: open-high
- [x] T708 id = "T708"
    order = 111
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T708 and the passing recipes of its acceptance"}
    goals = []
    description = "Three quotients of ℤ[X] and three maps between them. Agent: open-high. The rings are ℤ[x]/(x² − 2), ℤ[y]/(y² − 2y − 1) and ℤ[u]/(u² − 8). The assignments x ↦ y − 1, y ↦ x + 1 and u ↦ 2x respect the relations and define homomorphisms of rings. The comparison of the two presentations (the next unit) and the directed comparison of T385 use these maps. The file, its statements, hints and check are given in full. Full text: [records/units/T708.md](records/units/T708.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the three maps."

### Unit U114: T709
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Isomorphism.lean
Budget: 0.5h
Agent: open-high
- [x] T709 id = "T709"
    order = 112
    prerequisites = ["T708"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T709 and the passing recipes of its acceptance"}
    goals = []
    description = "The two presentations give isomorphic rings. Agent: open-high. The maps x ↦ y − 1 and y ↦ x + 1 are inverse to each other. The isomorphism sends a + bx to (a − b) + by; in particular 1 + x goes to y. These are the two inverse laws of T386 and the matrix (1, −1; 0, 1) of T385 in the bases (1, x) and (1, y). The file, its statements, hints and check are given in full. Full text: [records/units/T709.md](records/units/T709.md)."
    acceptance = "just test-file on Isomorphism.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two inverse laws."

### Unit U115: T710
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/ResiduesSeven.lean
Budget: 0.5h
Agent: open-standard
- [x] T710 id = "T710"
    order = 113
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T710 and the passing recipes of its acceptance"}
    goals = []
    description = "The two polynomials modulo 7 and the two norm forms. Agent: open-standard. Modulo 7 the roots of x² − 2 are 3 and 4 and the roots of y² − 2y − 1 are 4 and 5. In every commutative ring r is a root of the first if and only if r + 1 is a root of the second. The forms c² + 2cd − d² at c = a − b, d = b and a² − 2b² agree; both have the value −1 at 1 + x and y. These are the numbers of the acceptance of T385 and T386. The file, its statements, hints and check are given in full. Full text: [records/units/T710.md](records/units/T710.md)."
    acceptance = "just test-file on ResiduesSeven.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the roots modulo 7 and the two forms."

### Unit U116: T926
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Coordinates.lean
Budget: 1h
Agent: open-high
- [x] T926 id = "T926"
    order = 114
    prerequisites = ["T709"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T926 and the passing recipes of its acceptance"}
    goals = []
    description = "The coordinates of the elements in the two presentations. Agent: open-high. Every element of ℤ[x]/(x² − 2) is a + bx for exactly one pair of integers (a, b), and every element of ℤ[y]/(y² − 2y − 1) is c + dy for exactly one pair (c, d). The first ring is isomorphic to the ring ℤ√2 of Mathlib by x ↦ √2. The norm and the image of the directed comparison are computed in these coordinates. The file, its statements, hints and check are given in full. Full text: [records/units/T926.md](records/units/T926.md)."
    acceptance = "just test-file on Coordinates.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the two homomorphisms and the unique coordinates."

### Unit U117: T927
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/NormValues.lean
Budget: 1h
Agent: open-high
- [x] T927 id = "T927"
    order = 115
    prerequisites = ["T926"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T927 and the passing recipes of its acceptance"}
    goals = []
    description = "The norm in the two presentations. Agent: open-high. The norm over ℤ of a + bx is a² − 2b², and the norm of c + dy is c² + 2cd − d². The isomorphism i of the two rings has N(i(z)) = N(z). The elements 1 + x and y have the norm −1. These are the acceptance values of T385 and the first equation of T386. The file, its statements, hints and check are given in full. Full text: [records/units/T927.md](records/units/T927.md)."
    acceptance = "just test-file on NormValues.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the invariance, the two norm forms and the value -1."

### Unit U118: T928
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/UnitGroups.lean
Budget: 0.5h
Agent: open-standard
- [x] T928 id = "T928"
    order = 116
    prerequisites = ["T709"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T928 and the passing recipes of its acceptance"}
    goals = []
    description = "The isomorphism of the two rings on the groups of units. Agent: open-standard. The isomorphism i of the two rings gives an isomorphism of the groups of units that is compatible with the inclusions into the rings. It sends the unit 1 + x, whose inverse is x − 1, to the unit y, whose inverse is y − 2. T386 asks that i commutes with the inclusion of the units; the example gives units different from 1 and −1. The file, its statements, hints and check are given in full. Full text: [records/units/T928.md](records/units/T928.md)."
    acceptance = "just test-file on UnitGroups.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the inclusions, the image of 1 + x and the squares."

### Unit U119: T929
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/ReductionSeven.lean
Budget: 1h
Agent: open-high
- [x] T929 id = "T929"
    order = 117
    prerequisites = ["T709", "T710"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T929 and the passing recipes of its acceptance"}
    goals = []
    description = "The isomorphism of the two rings commutes with the reduction modulo 7. Agent: open-high. The isomorphism i of the two rings gives an isomorphism of the quotients by 7 that is compatible with the reduction of the elements. The homomorphisms ℤ[x]/(x² − 2) → ℤ/7 send x to 3 or 4, those of the second ring send y to 4 or 5, and the homomorphism with x ↦ r corresponds under i to the one with y ↦ r + 1. T386 asks for this equation and for the correspondence of the roots. The file, its statements, hints and check are given in full. Full text: [records/units/T929.md](records/units/T929.md)."
    acceptance = "just test-file on ReductionSeven.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the reductions, the values at x and y and the correspondence of the homomorphisms."

### Unit U120: T930
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/DirectedImage.lean
Budget: 1h
Agent: open-high
- [x] T930 id = "T930"
    order = 118
    prerequisites = ["T926"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T930 and the passing recipes of its acceptance"}
    goals = []
    description = "The directed comparison is injective and its image has index 2. Agent: open-high. The homomorphism ℤ[u]/(u² − 8) → ℤ[x]/(x² − 2), u ↦ 2x, sends a + bu to a + 2bx. It is injective. An element a + bx lies in the image if and only if b is even; the image has the index 2, and x is not in it. This shows that the directed comparison of T386 has no inverse. The file, its statements, hints and check are given in full. Full text: [records/units/T930.md](records/units/T930.md)."
    acceptance = "just test-file on DirectedImage.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values, the injectivity, the image and the index 2."

### Unit U121: T385
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T385 id = "T385"
    order = 119
    prerequisites = ["T708", "T709", "T710", "T926", "T927", "T928", "T929", "T930", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T385 and the passing recipes of its acceptance"}
    goals = []
    description = "New comparison of two presentations: ℤ[x]/(x² − 2) and ℤ[y]/(y² − 2y − 1). Agent: frontier. Delivered by units: the isomorphism i that sends x to y − 1, its inverse, which sends y to x + 1, and the directed comparison ℤ[u]/(u² − 8) → ℤ[x]/(x² − 2), u ↦ 2x (T708, T709); the roots modulo 7 and the two norm forms (T710); the coordinates (T926); the operations: the norm (T927), the reduction modulo 7 (T929) and the group of units (T928); and the image of the directed comparison (T930). In the bases (1, x) and (1, y) the matrix of i is (1, −1; 0, 1), which is not the identity. Source: Mathlib `AdjoinRoot`, `Algebra.norm`. Define here in `Statements.lean` the proposition `Presentations.completeInterface`, the conjunction of the equations of T386 and of the statements of the eight units."
    acceptance = "just test-file on Statements.lean passes. The norms are a² − 2b² for a + bx and c² + 2cd − d² for c + dy."

### Unit U122: T386
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Proofs.lean
Budget: 1.5h
Agent: frontier
- [ ] T386 id = "T386"
    order = 120
    prerequisites = ["T385"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T386 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Presentations.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. N(i(z)) = N(z) is T927; that i commutes with the reduction modulo 7 is T929 and with the inclusion of the units T928; the equations i⁻¹ ∘ i = id and i ∘ i⁻¹ = id are in T709. The directed comparison is injective and its image has index 2, by T930; it has no inverse in the interface."
    acceptance = "just test-file on Proofs.lean passes. i(1 + x) = y, and both have norm −1; the roots 3 and 4 of x² − 2 modulo 7 go to the roots 4 and 5 of y² − 2y − 1; x is not in the image of the directed comparison."

## Milestone v3.707: Find the unique index of an element of a disjoint family
Deliverable: A proof of disjointness admits the index operation for a family. Overlap invalidates the request.
Inspect: Check `FullExtensionTrials/BindersAdmission/Statements.lean` and `Proofs.lean`. For the family defined by exact powers of two, the indices of 12 and 7 are 2 and 0. Check the refusal for overlapping multiples.
Acceptance: just test-ci

### Unit U123: T711
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Definitions.lean
Budget: 0.5h
Agent: open-high
- [x] T711 id = "T711"
    order = 121
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T711 and the passing recipes of its acceptance"}
    goals = []
    description = "The index of an element in a disjoint family of sets. Agent: open-high. For a family A : I → P(X) with A_i ∩ A_j = ∅ for i ≠ j the map ind from the union to I has x ∈ A_{ind(x)}, and x ∈ A_i implies ind(x) = i. An injective map e : J → I gives the disjoint family A ∘ e, and a map g : Y → X gives the disjoint family g⁻¹(A_i). This is the operation of the example, with the first two laws of T388. The file, its statements, hints and check are given in full. Full text: [records/units/T711.md](records/units/T711.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on membership and uniqueness."

### Unit U124: T712
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/TwoAdicFamily.lean
Budget: 0.5h
Agent: open-high
- [x] T712 id = "T712"
    order = 122
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T712 and the passing recipes of its acceptance"}
    goals = []
    description = "The positive integers by the exact power of 2. Agent: open-high. The sets A_i = {n ≥ 1 : 2^i divides n and 2^(i+1) does not} for i ∈ ℕ are disjoint in pairs and their union is the set of the positive integers. The number 12 lies in A_2 and 7 lies in A_0. This is the infinite family of the acceptance of T387 and T388, admitted by a proof and not by a decision. The file, its statements, hints and check are given in full. Full text: [records/units/T712.md](records/units/T712.md)."
    acceptance = "just test-file on TwoAdicFamily.lean passes, and the check command of the record prints `accepted`. It repeats the statements on disjointness and the union."

### Unit U125: T713
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Refusals.lean
Budget: 0.5h
Agent: open-standard
- [x] T713 id = "T713"
    order = 123
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T713 and the passing recipes of its acceptance"}
    goals = []
    description = "Refused families and a finite family that is decided. Agent: open-standard. The multiples of 2 and the multiples of 3 are not disjoint, because both contain 6. The subsets {0, 1} and {2} of Fin 4 are disjoint. If e(i) = e(j) for i ≠ j and A_{e(i)} is not empty, then A ∘ e is not disjoint in pairs. These are the negative examples of T388 and its finite example. The file, its statements, hints and check are given in full. Full text: [records/units/T713.md](records/units/T713.md)."
    acceptance = "just test-file on Refusals.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the witness 6 and the finite family."

### Unit U126: T931
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/ReindexLaws.lean
Budget: 1h
Agent: open-high
- [x] T931 id = "T931"
    order = 124
    prerequisites = ["T711"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T931 and the passing recipes of its acceptance"}
    goals = []
    description = "The index of a disjoint family is compatible with reindexing and with inverse images. Agent: open-high. Let A be a disjoint family of subsets of X with the index set I, and let ind_A(x) be the index i with x ∈ A_i. For an injective map e : J → I one has ind_A(x) = e(ind_{A∘e}(x)). For a map g : Y → X the index of y in the family g⁻¹(A_i) is ind_A(g(y)). The fibre of ind_A over i is A_i, so the union is the disjoint sum of the A_i. These are the two equations of T388 and the later use of the index. The file, its statements, hints and check are given in full. Full text: [records/units/T931.md](records/units/T931.md)."
    acceptance = "just test-file on ReindexLaws.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two equations of the index, the union and the fibres."

### Unit U127: T932
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/FiniteDecision.lean
Budget: 1h
Agent: open-high
- [x] T932 id = "T932"
    order = 125
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T932 and the passing recipes of its acceptance"}
    goals = []
    description = "The decision whether a finite family of finite sets is disjoint. Agent: open-high. For a finite index set I and finite subsets A_i of X the finite set of the triples (i, j, x) with i ≠ j and x ∈ A_i ∩ A_j is computed. The family is disjoint in pairs if and only if this set is empty. The family {0, 1}, {2} in Fin 4 has no such triple; for {2, 4, 6}, {3, 6} the triples are (0, 1, 6) and (1, 0, 6). This is the decision of T387, in which a refusal shows a common element. The file, its statements, hints and check are given in full. Full text: [records/units/T932.md](records/units/T932.md)."
    acceptance = "just test-file on FiniteDecision.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the meaning of a witness, the criterion and the two examples."

### Unit U128: T933
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/TwoAdicIndex.lean
Budget: 0.5h
Agent: open-standard
- [x] T933 id = "T933"
    order = 126
    prerequisites = ["T711", "T712"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T933 and the passing recipes of its acceptance"}
    goals = []
    description = "The index in the family of the exact powers of 2 is the exponent of 2. Agent: open-standard. Let A_i be the set of the n ≥ 1 with 2^i dividing n and 2^(i+1) not dividing n. The family is disjoint with the infinite index set ℕ, its union is the set of the positive integers, and the index of n is the exponent of 2 in n. The index of 12 is 2, and the index of 7 is 0. This is the acceptance example of T387 and T388 with an infinite index set. The file, its statements, hints and check are given in full. Full text: [records/units/T933.md](records/units/T933.md)."
    acceptance = "just test-file on TwoAdicIndex.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the union, the exponent of 2 and the indices of 12 and 7."

### Unit U129: T387
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T387 id = "T387"
    order = 127
    prerequisites = ["T711", "T712", "T713", "T931", "T932", "T933", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T387 and the passing recipes of its acceptance"}
    goals = []
    description = "New operation with a condition on a family: the index of a disjoint family. Agent: frontier. Delivered by units: for a set I, a family A : I → P(X) and a proof h that A_i ∩ A_j = ∅ for i ≠ j the map ind : ⋃ A_i → I that sends x to the unique i with x ∈ A_i, the family A ∘ e for an injective map e : J → I and the family g⁻¹(A_i) (T711); an infinite family (T712) with its index (T933); two refused families and a finite one (T713); the decision of h, only for finite I and finite decidable A_i, with a common element as the witness of a refusal (T932); the laws of the index (T931). The index set can be infinite. Define here in `Statements.lean` the proposition `BindersAdmission.completeInterface`, the conjunction of the equations of T388 and of the statements of the six units."
    acceptance = "just test-file on Statements.lean passes. The family A_i = {n ≥ 1 : 2^i divides n and 2^(i+1) does not} on ℕ is admitted by a proof."

### Unit U130: T388
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Proofs.lean
Budget: 1h
Agent: frontier
- [ ] T388 id = "T388"
    order = 128
    prerequisites = ["T387"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T388 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `BindersAdmission.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. ind_A(x) = e(ind_{A∘e}(x)) for x in the union over J, the naturality for a map of sets g : Y → X with the family g⁻¹(A_i), and the partition of the union by the fibres of ind, in which the result is used, are T931; x ∈ A_{ind(x)} is in T711."
    acceptance = "just test-file on Proofs.lean passes. In the family of T387 the index of 12 is 2 and of 7 is 0; the family of the multiples of 2 and the multiples of 3 is refused with the witness 6; the finite family {0, 1}, {2} in Fin 4 is decided; e that is not injective is refused."

## Milestone v3.708: Determine the lifts of a homomorphism of abelian groups
Deliverable: The registered family of lifts along a surjection distinguishes an empty fibre from several choices and carries its selected maps into later constructions.
Inspect: Check `FullExtensionTrials/StructuredLifts/Statements.lean` and `Proofs.lean`. For q from ℤ/4 onto ℤ/2 and h = q, the two lifts send 1 to 1 and 3. For h = id on ℤ/2 there is no lift. Check the pullback of order eight.
Acceptance: just test-ci

### Unit U131: T714
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Definitions.lean
Budget: 1h
Agent: open-high
- [x] T714 id = "T714"
    order = 129
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T714 and the passing recipes of its acceptance"}
    goals = []
    description = "The lifts of a homomorphism and the action of the homomorphisms to the kernel. Agent: open-high. For q : E → B and h : X → B homomorphisms of abelian groups let Lift(q, h) = {k : X → E : q ∘ k = h}. The group Hom(X, ker q) acts by (t + k)(x) = t(x) + k(x). Two lifts k, l have the difference k − l in Hom(X, ker q), and k = (k − l) + l and (t + k) − k = t. The four laws say that Lift(q, h) is empty or a torsor, the first theorem of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T714.md](records/units/T714.md)."
    acceptance = "just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the four laws of the torsor."

### Unit U132: T715
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/ResidueFour.lean
Budget: 0.5h
Agent: open-high
- [x] T715 id = "T715"
    order = 130
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T715 and the passing recipes of its acceptance"}
    goals = []
    description = "Lifts through the reduction ℤ/4 → ℤ/2. Agent: open-high. Let q : ℤ/4 → ℤ/2 be the reduction. The endomorphisms k of ℤ/4 with q ∘ k = q are those with k(1) = 1 or k(1) = 3. No homomorphism k : ℤ/2 → ℤ/4 has q ∘ k = id. The pullback of q along q has 8 elements. Multiplication by 3 exchanges 1 and 3 and respects q. These are the acceptance values of T389 and T390. The file, its statements, hints and check are given in full. Full text: [records/units/T715.md](records/units/T715.md)."
    acceptance = "just test-file on ResidueFour.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two lifts, the refused lift and the number 8."

### Unit U133: T934
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/PullbackSections.lean
Budget: 1h
Agent: open-high
- [x] T934 id = "T934"
    order = 131
    prerequisites = ["T714"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T934 and the passing recipes of its acceptance"}
    goals = []
    description = "The pullback of a homomorphism, its mediator, and lifts as sections. Agent: open-high. For homomorphisms q : E → B and h : X → B of abelian groups let P = {(x, e) : h(x) = q(e)}. For s : T → X and t : T → E with h ∘ s = q ∘ t there is exactly one homomorphism T → P with the composites s and t, namely x ↦ (s x, t x). The lifts of h through q correspond to the sections of the projection P → X. This is the pullback of T389 and the first statement of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T934.md](records/units/T934.md)."
    acceptance = "just test-file on PullbackSections.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the square, the unique mediator and the condition of the pullback."

### Unit U134: T935
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/LiftAction.lean
Budget: 0.5h
Agent: open-standard
- [x] T935 id = "T935"
    order = 132
    prerequisites = ["T714"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T935 and the passing recipes of its acceptance"}
    goals = []
    description = "Homomorphisms over the base and maps of the source act on lifts. Agent: open-standard. Let k : X → E be a lift of h : X → B through q : E → B. A homomorphism g : E → E′ over B sends k to the lift g ∘ k, and a homomorphism r : X′ → X sends k to the lift k ∘ r of h ∘ r. Both actions respect identities and composites, they commute, and the difference of two lifts k and l goes to g ∘ (k − l) and to (k − l) ∘ r. T390 asks for these two actions. The file, its statements, hints and check are given in full. Full text: [records/units/T935.md](records/units/T935.md)."
    acceptance = "just test-file on LiftAction.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the laws of the two actions and the differences."

### Unit U135: T936
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/LiftsResidueFour.lean
Budget: 1h
Agent: open-high
- [x] T936 id = "T936"
    order = 133
    prerequisites = ["T714", "T715"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T936 and the passing recipes of its acceptance"}
    goals = []
    description = "The two lifts of the reduction ℤ/4 → ℤ/2 and the group Hom(ℤ/4, {0, 2}). Agent: open-high. Let q : ℤ/4 → ℤ/2 be the reduction. Its lifts through itself are the identity and the multiplication by 3. The kernel of q is {0, 2}, and Hom(ℤ/4, {0, 2}) has 2 elements; its element a ↦ 2a sends the first lift to the second. The composite with the multiplication by 3 exchanges the two lifts. These are the values of the acceptance of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T936.md](records/units/T936.md)."
    acceptance = "just test-file on LiftsResidueFour.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the kernel, the two lifts, the two homomorphisms and the exchange."

### Unit U136: T389
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Statements.lean
Budget: 1h
Agent: frontier
- [ ] T389 id = "T389"
    order = 134
    prerequisites = ["T714", "T715", "T934", "T935", "T936", "dzackgarza/cas-dsl#31:T178"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T389 and the passing recipes of its acceptance"}
    goals = []
    description = "New family of lifts: homomorphisms of abelian groups through a surjection. Agent: frontier. Delivered by units: for q : E → B and h : X → B of abelian groups the set Lift(q, h) = {k : X → E : q ∘ k = h} with the action of Hom(X, ker q) by addition and the difference of two lifts (T714), the lifts through ℤ/4 → ℤ/2 (T715, T936), the pullback P = X ×_B E with its two projections, for every (s, t) with h ∘ s = q ∘ t the mediator (s, t), and the lifts as sections (T934), and the action of homomorphisms (T935). In the interface q is a surjection; the units do not need this. A lift is an argument of the later operations; none is chosen by the interface. Define here in `Statements.lean` the proposition `StructuredLifts.completeInterface`, the conjunction of the equations of T390 and of the statements of the five units."
    acceptance = "just test-file on Statements.lean passes. For q : ℤ/4 → ℤ/2 and h = q there are the lifts k(1) = 1 and k(1) = 3."

### Unit U137: T390
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Proofs.lean
Budget: 1.5h
Agent: frontier
- [ ] T390 id = "T390"
    order = 135
    prerequisites = ["T389"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T390 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `StructuredLifts.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. That the lifts correspond to the sections of P → X and that the mediator is the unique map with the two equations are T934; that a homomorphism g : E → E′ over B and a map X′ → X act on the lifts is T935; that Lift(q, h) is empty or a torsor under Hom(X, ker q) is given by the four laws of T714; the values of the acceptance are T715 and T936."
    acceptance = "just test-file on Proofs.lean passes. For q : ℤ/4 → ℤ/2 and h = id of ℤ/2 there is no lift; for h = q the pullback has 8 elements, the group Hom(ℤ/4, {0, 2}) has 2 elements, and multiplication by 3 on ℤ/4 exchanges the two lifts; an operation without a chosen lift is refused."

## Milestone v3.111: Use the nine independent additions together from a separate Lean package
Deliverable: The theorem `CasCatalogue.Independent.FullExtensionTrials.completeRelease` covers every contribution. A client uses each new operation on a nonidentity map while the preceding client still builds unchanged.
Inspect: Compare the registry exports for added rows only. In `Integration/RegistryConsumer` run `lake lean FullExtensionTrials.lean` and `lake lean RegistryConsumer.lean` at the same revision.
Acceptance: just test-ci

### Unit U138: T391
Paths: LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Release.lean, LeanCategories/All.lean
Budget: 3h
Agent: standard
- [ ] T391 id = "T391"
    order = 136
    prerequisites = ["T374", "T376", "T378", "T380", "T382", "T384", "T386", "T388", "T390", "T617"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T391 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.Independent.FullExtensionTrials.completeRelease`, the conjunction of the nine propositions `completeInterface` with the registered row of each declaration. `Release.lean` imports every file of the nine directories, and `LeanCategories/All.lean` imports `Release.lean`. Write the export of T020 for this revision."
    acceptance = "just test-file on Release.lean passes; the comparison of the export with the export of the previous revision has only added rows; no file outside the nine directories, the export and the import list differs."

### Unit U139: T616
Paths: Integration/RegistryConsumer/FullExtensionTrials.lean, Integration/RegistryConsumer/lakefile.toml, Integration/RegistryConsumer/lake-manifest.json
Budget: 3h
Agent: standard
- [ ] T616 id = "T616"
    order = 137
    prerequisites = ["T391"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T616 and the passing recipes of its acceptance"}
    goals = []
    description = "Use the release from the separate package `Integration/RegistryConsumer` at the revision of T391: construct one object of each of the nine additions, apply one map that is not an identity and use the result in the later operation of the record."
    acceptance = "lake lean FullExtensionTrials.lean in Integration/RegistryConsumer passes with one example for each addition; the old file RegistryConsumer.lean passes without a change."

## Milestone v4.700: Compute a discriminant group with Lattice arithmetic 0.2
Deliverable: A client can install `lattice-arithmetic-0.2` and use duals, discriminant forms, gluing and named lattices from the same revision.
Inspect: Compare rows N04, N05, N09 and N21 with the release notes and exported registry. At the tag run `just test-ci` and compute the order three discriminant group of A₂ in `Integration/RegistryConsumer`.
Acceptance: just test-ci

### Unit U57: T023
Paths: docs/releases/lattice-arithmetic-0.2.md, Integration/RegistryConsumer/**
Budget: 3h
Agent: frontier
- [ ] T023 id = "T023"
    order = 138
    prerequisites = ["T022", "dzackgarza/lean-categories#7:T009", "dzackgarza/lean-categories#7:T012", "dzackgarza/lean-categories#7:T525"]
    requirements = ["FR-021"]
    evidence = {"pending": "the commit that implements T023 and the passing recipes of its acceptance"}
    goals = []
    description = "Make the release Lattice arithmetic 0.2: dual lattices, discriminant forms with their functors, overlattices and gluing, and the named lattices of [feature 003](../003-arithmetic-lattice-foundations/spec.md), rows N04, N05, N09 and N21. Write the release notes with the export and set the tag `lattice-arithmetic-0.2` on `main` (decision D13)."
    acceptance = "just test-ci passes at the tag; the export contains the rows N04, N05, N09 and N21; from Integration/RegistryConsumer at the tag the discriminant group of A₂ has 3 elements."

## Milestone v5.498: Form functor quasi-categories and change universes
Deliverable: the quasi-category of maps B^K for every simplicial set K and quasi-category B, with composition, limits and change of universe
Inspect: In `Model.lean` inspect `H204.fullModel`. Check that B^K is a quasi-category for arbitrary simplicial K and quasi-category B, and that the universe comparison preserves the constructions.
Acceptance: just test-ci

### Unit U140: T618
Paths: LeanCategories/CategoryTheory/Higher/InnerAnodyne.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T618 id = "T618"
    order = 139
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T618 and the passing recipes of its acceptance"}
    goals = []
    description = "Already formalized. Use from Mathlib: `innerAnodyneExtensions_unionProd_ι`, `innerAnodyneExtensions_pushoutObjObjι` in `Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/Inner/PushoutProduct.lean`. Differences: the first is the horn and boundary case, the second is stated for every monomorphism and every inner anodyne map; both are in the pinned Mathlib. Left to do here: nothing: cite them. Prove that the pushout product of an inner horn inclusion and a boundary inclusion is inner anodyne. Start from `SSet.innerAnodyneExtensions` and `SSet.prodStdSimplex.innerAnodyneExtensions_unionProd_ι` of Mathlib. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The case Λ²₁ × Δ¹ ∪ Δ² × ∂Δ¹ → Δ² × Δ¹ is an instance; for the outer horn Λ²₀ no such instance is derivable from the statement."

### Unit U141: T619
Paths: LeanCategories/CategoryTheory/Higher/InnerAnodyne.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 3h
Agent: frontier
- [ ] T619 id = "T619"
    order = 140
    prerequisites = ["T618"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T619 and the passing recipes of its acceptance"}
    goals = []
    description = "Already formalized. Use from Mathlib: `innerAnodyneExtensions_unionProd_ι`, `innerAnodyneExtensions_pushoutObjObjι` in `Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/Inner/PushoutProduct.lean`. Differences: the first is the horn and boundary case, the second is stated for every monomorphism and every inner anodyne map; both are in the pinned Mathlib. Left to do here: nothing: cite them. Prove that the pushout product of an inner anodyne map with any monomorphism of simplicial sets is inner anodyne, by closure under pushout, transfinite composition and retract. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The statement quantifies over all monomorphisms of small simplicial sets; ∅ → K gives that A × K → B × K is inner anodyne."

### Unit U142: T620
Paths: LeanCategories/CategoryTheory/Higher/FunctorQuasicategory.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T620 id = "T620"
    order = 141
    prerequisites = ["T619", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T620 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `innerFibration_pullbackObjObjπ` in `Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/Inner/PushoutProduct.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `ihomObjEquiv`, `ihomObjEquiv_map` in `TauCeti/AlgebraicTopology/SimplicialSet/InternalHom/Basic.lean`. Differences: the pinned Mathlib has the instance that `(ihom A).obj X` is a quasi-category in the same file, and the adjunction is its closed monoidal structure on `SSet`. Left to do here: the simplicial formula in the notation of the plan. Prove that B^K is a quasi-category for every small simplicial set K and every quasi-category B, and give the adjunction Hom(K, B^A) ≅ Hom(K × A, B), natural in K, A and B, with the simplicial evaluation B^A × A → B. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. For K = Δ⁰ the map B → B^K is an isomorphism; the 0-simplices of B^A are the maps A → B and its 1-simplices the maps Δ¹ × A → B."

### Unit U143: T621
Paths: LeanCategories/CategoryTheory/Higher/FunctorQuasicategory.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 3h
Agent: frontier
- [ ] T621 id = "T621"
    order = 142
    prerequisites = ["T620"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T621 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the enrichment of Q in quasi-categories: composition C^B × B^A → C^A, identities, associativity and unit laws as equations of simplicial maps, with the compatibility with all faces and degeneracies. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The equations are equalities of maps of simplicial sets, not of homotopy classes; on 0-simplices composition is the composition of maps."

### Unit U144: T622
Paths: LeanCategories/CategoryTheory/Higher/Isofibrations.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T622 id = "T622"
    order = 143
    prerequisites = ["T621", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T622 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsCategoricalEquivalence` in `TauCeti/AlgebraicTopology/Quasicategory/CategoricalEquivalence.lean`; `CategoricalFibration` in `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration.lean`. Differences: the fibration class lifts equivalences and is an inner fibration, which between quasi-categories is the isofibration of the plan. Left to do here: products and cotensors with enriched universal properties. Define categorical equivalences and isofibrations of quasi-categories. Give the terminal object, small products and cotensors B^K with their enriched universal properties. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The map from the nerve of the groupoid with two isomorphic objects to Δ⁰ is an equivalence and an isofibration; the inclusion of one object into this nerve is an equivalence and no isofibration."

### Unit U145: T623
Paths: LeanCategories/CategoryTheory/Higher/Isofibrations.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T623 id = "T623"
    order = 144
    prerequisites = ["T622", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T623 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `comp`, `categoricalFibration_fst` in `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration.lean`. Differences: composition and projections only. Left to do here: pullbacks, countable towers and their enriched universal properties. Prove that pullbacks of isofibrations and limits of countable towers of isofibrations exist in Q with their enriched universal properties, and that isofibrations are closed under composition, products, pullbacks and limits of towers. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. For an isofibration E → B and an equivalence B′ → B the projection of the pullback to E is an equivalence; a strict pullback along the inclusion of an object into the groupoid of the previous record, which is no isofibration, need not be equivalent to the homotopy pullback: over the other object it is empty."

### Unit U146: T624
Paths: LeanCategories/CategoryTheory/Higher/Isofibrations.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T624 id = "T624"
    order = 145
    prerequisites = ["T623"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T624 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `innerFibration_pullbackObjObjπ` in `Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/Inner/PushoutProduct.lean`. Differences: gives the inner fibration part of the Leibniz cotensor map. Left to do here: lifting of equivalences and the trivial case. Prove the Leibniz cotensor laws: for a monomorphism K → L and an isofibration E → B the map E^L → E^K ×_{B^K} B^L is an isofibration, and it is a trivial one if the monomorphism is inner anodyne or E → B is trivial. All objects are cofibrant. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. For ∂Δ¹ → Δ¹ and E → Δ⁰ the map is E^{Δ¹} → E × E."

### Unit U147: T625
Paths: LeanCategories/CategoryTheory/Higher/UniverseLift.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 4h
Agent: frontier
- [ ] T625 id = "T625"
    order = 146
    prerequisites = ["T624", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T625 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `quasicategory_uliftFunctor_obj_iff` in `TauCeti/AlgebraicTopology/SimplicialSet/ULift.lean`. Differences: the lift preserves and reflects quasi-categories. Left to do here: isomorphisms for mapping objects, composition, cotensors and small diagrams. For universes u < v give the degreewise lift from u-small to v-small simplicial sets and the natural isomorphisms for points, mapping objects, composition, cotensors and small diagrams. Both universe parameters stay in the types. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The lift of B^A is isomorphic to the power of the lifts, naturally in A and B; the lift of a quasi-category is a quasi-category."

### Unit U148: T626
Paths: LeanCategories/CategoryTheory/Higher/MappingSpaces.lean, LeanCategories/Catalogue/Higher/Checks/Model.lean
Budget: 3h
Agent: frontier
- [ ] T626 id = "T626"
    order = 147
    prerequisites = ["T624", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T626 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `core`, `coreHomEquiv`, `coreFunctor`, `nerveIso` in `TauCeti/AlgebraicTopology/Quasicategory/Core.lean`. Differences: the core with its universal property for Kan complexes; TauCeti also has mapping spaces in `Quasicategory/MappingSpace`. Left to do here: recovery of `QCat.strictBicategory` from the enrichment. Give the core of a quasi-category and the mapping space of two objects with their endpoint equations. Recover `QCat.strictBicategory` of Mathlib as the image of the enrichment under the homotopy category functor on mapping objects. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. For the nerve of a category the core is the nerve of its core and the mapping space is the discrete set of arrows; the projection to the homotopy category forgets 2-simplices."

### Unit U149: T204
Paths: LeanCategories/Catalogue/Higher/Checks/Model.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T204 id = "T204"
    order = 148
    prerequisites = ["T625", "T626"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T204 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H204.fullModel`, the conjunction of the statements of this milestone for Q with the comparison of universes, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes; the axiom audit lists only the axioms of Mathlib."

## Milestone v5.499: Compare ordinary constructions under the nerve and reindex homotopy fibres
Deliverable: the comparison of ordinary categories with their nerves for functors, limits and all constructors, and homotopy fibres with reindexing
Inspect: Check the functor and limit comparisons in `Nerve.lean` and `OrdinaryRealization.lean`. In `Fibres.lean` verify the two-object groupoid where the homotopy fibre is contractible and the strict fibre is empty.
Acceptance: just test-ci

### Unit U150: T627
Paths: LeanCategories/CategoryTheory/Higher/NerveComparison.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 4h
Agent: frontier
- [ ] T627 id = "T627"
    order = 149
    prerequisites = ["T204", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T627 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nerveFunctorCategoryToIhom`, `nerveFunctorCategoryToIhom_evalAt` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/FunctorCategory.lean`. Differences: the comparison map and its compatibility with evaluation; that it is an isomorphism is not stated there. Left to do here: the inverse, and naturality with composition and whiskering. Prove the isomorphism N(Fun(C, D)) ≅ Fun(N C, N D) for all categories at their universes. An n-simplex [n] → Fun(C, D) corresponds to the functor [n] × C → D. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218)."
    acceptance = "just test-file on the check module of the record passes. On vertices it is the identity on functors, on edges it sends a natural transformation η to the functor [1] × C → D with value η_Y ∘ F(f) on (0 → 1, f : X → Y)."

### Unit U151: T628
Paths: LeanCategories/CategoryTheory/Higher/NerveComparison.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 3h
Agent: frontier
- [ ] T628 id = "T628"
    order = 150
    prerequisites = ["T627", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T628 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nerveFunctorCategoryToIhom`, `nerveFunctorCategoryToIhom_evalAt` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/FunctorCategory.lean`. Differences: the comparison map and its compatibility with evaluation; that it is an isomorphism is not stated there. Left to do here: the inverse, and naturality with composition and whiskering. Prove that this isomorphism is compatible with evaluation, identities, composition and whiskering, and is natural in C and D. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218)."
    acceptance = "just test-file on the check module of the record passes. The whiskering K ∘ η corresponds to the composite with N(K); the equations hold in every simplicial degree."

### Unit U152: T629
Paths: LeanCategories/CategoryTheory/Higher/NerveComparison.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 3h
Agent: frontier
- [ ] T629 id = "T629"
    order = 151
    prerequisites = ["T628", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T629 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `obj₀EquivNerve` in `TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/Nerve.lean`; `nerveIso` in `TauCeti/AlgebraicTopology/Quasicategory/Core.lean`. Differences: vertices of the mapping space and the core of a nerve. Left to do here: the mapping space is discrete. Prove that the mapping space of X and Y in N C is the discrete set C(X, Y), and that the core of N C is the nerve of the core of C, with the inverse maps. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218)."
    acceptance = "just test-file on the check module of the record passes. The edge of f : X → Y corresponds to f; an edge is in the core exactly when f is an isomorphism."

### Unit U153: T630
Paths: LeanCategories/CategoryTheory/Higher/NerveLimits.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 4h
Agent: frontier
- [ ] T630 id = "T630"
    order = 152
    prerequisites = ["T629", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T630 and the passing recipes of its acceptance"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `isLimit_iff` in `TauCeti/AlgebraicTopology/Quasicategory/Limit/Nerve/Basic.lean`. Differences: a cone is a limit cone in the nerve exactly when every cone has a unique map to it; the opposite gives colimits through `Quasicategory/Limit/ConeCocone`. Left to do here: the translation to `Limits.IsLimit` of Mathlib in the form of the plan. Prove for a diagram d : J → C that a cone is a limit cone in C exactly when its nerve is a limit cone of N(d) in N C, with legs, mediators and uniqueness, and the dual statement for colimits. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218)."
    acceptance = "just test-file on the check module of the record passes. The statement is about constructions inside N C; the acceptance contains the product of two sets and the coequalizer of two maps. No statement on an inclusion of N C into another quasi-category is made."

### Unit U154: T631
Paths: LeanCategories/CategoryTheory/Higher/NerveConstructors.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 4h
Agent: frontier
- [ ] T631 id = "T631"
    order = 153
    prerequisites = ["T629", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T631 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nerveCostructuredArrowIso` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/CostructuredArrow.lean`; `upperBoundsCosliceIso` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Coslice.lean`; `prodIso` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Prod.lean`; `nerveIso` in `TauCeti/AlgebraicTopology/Quasicategory/Core.lean`. Differences: products, comma objects and cores. Left to do here: arrow categories and the comparison with opposites and general slices, with naturality. Prove the comparisons of N with products, arrow categories, opposites, cores, slices and coslices with both directions, the projections and naturality. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors)."
    acceptance = "just test-file on the check module of the record passes. An n-simplex of N(C/c) is a chain x₀ → … → xₙ → c; the opposite reverses the order of the vertices."

### Unit U155: T632
Paths: LeanCategories/CategoryTheory/Higher/NerveConstructors.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 3h
Agent: frontier
- [ ] T632 id = "T632"
    order = 154
    prerequisites = ["T631"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T632 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Port from formal-math-library/quantum-topology at `4934c65b02` (Apache-2.0): `nerveElements` in `library/Canon/Lemmas/InfinityCat/ElementsOver.lean`. Differences: named for the category of elements over a nerve; the statement that it is the left fibration with the stated simplices was not found. Left to do here: the left fibration and its fibres. For F : C → Sets prove that the nerve of the category of elements is the left fibration over N C whose n-simplices are pairs of a chain c₀ → … → cₙ and x₀ ∈ F(c₀). Prove its fibres and its transport. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors)."
    acceptance = "just test-file on the check module of the record passes. The fibre over c is the discrete set F(c) and the transport along f : c → c′ is F(f)."

### Unit U156: T633
Paths: LeanCategories/CategoryTheory/Higher/NerveConstructors.lean, LeanCategories/Catalogue/Higher/Checks/Nerve.lean
Budget: 2h
Agent: frontier
- [ ] T633 id = "T633"
    order = 155
    prerequisites = ["T631", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T633 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nerveFullSubcategoryIso`, `nerveFullSubcategoryIso_hom_ι` in `TauCeti/AlgebraicTopology/Quasicategory/FullSubcategory.lean`. Differences: nerve of a full subcategory as the full simplicial subset. Left to do here: the category of monomorphisms. Prove the comparison for full subcategories and for the category of monomorphisms of sets: the n-simplices are the chains of the ambient category whose objects satisfy the condition. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors)."
    acceptance = "just test-file on the check module of the record passes. For subsets of a set X the total category of monomorphisms is used, not the set of isomorphism classes."

### Unit U157: T218
Paths: LeanCategories/Catalogue/Higher/Checks/Nerve.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T218 id = "T218"
    order = 156
    prerequisites = ["T630", "T632", "T633"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T218 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H218.nerve`, the conjunction of the statements on nerves, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes."

### Unit U158: T634
Paths: LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean, LeanCategories/Catalogue/Higher/Checks/Fibres.lean
Budget: 4h
Agent: frontier
- [ ] T634 id = "T634"
    order = 157
    prerequisites = ["T204"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T634 and the passing recipes of its acceptance"}
    goals = []
    description = "For p : E → C and x : Δ⁰ → C construct the homotopy fibre from E, the paths of isomorphisms in C and x, with its projections, the comparison cell and the universal property for full mapping quasi-categories. For F : D → C construct F*E in the same way. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213)."
    acceptance = "just test-file on the check module of the record passes. An object of the fibre is e ∈ E with an equivalence p(e) ≃ x; the fibre is a quasi-category whose edges need not be invertible."

### Unit U159: T635
Paths: LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean, LeanCategories/Catalogue/Higher/Checks/Fibres.lean
Budget: 4h
Agent: frontier
- [ ] T635 id = "T635"
    order = 158
    prerequisites = ["T634"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T635 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove (F*E)_d ≃ E_{F(d)} naturally, id*E ≃ E, G*F*E ≃ (F ∘ G)*E, and the coherence of these equivalences for units and for three composable functors. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213)."
    acceptance = "just test-file on the check module of the record passes. The equivalences are maps with inverse and homotopies; for an isofibration p the strict pullback is equivalent to F*E."

### Unit U160: T636
Paths: LeanCategories/CategoryTheory/Higher/Truncation.lean, LeanCategories/Catalogue/Higher/Checks/Fibres.lean
Budget: 4h
Agent: frontier
- [ ] T636 id = "T636"
    order = 159
    prerequisites = ["T635"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T636 and the passing recipes of its acceptance"}
    goals = []
    description = "Define n-truncated functors p for n ≥ −1 by the condition on Map(K, E) → Map(K, C) for every test quasi-category K. Prove stability under base change and finite intersections. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213)."
    acceptance = "just test-file on the check module of the record passes. For n = −1 the fibres of the maps of mapping spaces are empty or contractible; a replete fully faithful inclusion of categories gives a (−1)-truncated functor of nerves."

### Unit U161: T637
Paths: LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean, LeanCategories/Catalogue/Higher/Checks/Fibres.lean
Budget: 2h
Agent: frontier
- [ ] T637 id = "T637"
    order = 160
    prerequisites = ["T635"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T637 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the control: in the groupoid with two objects 0 and 1 and one arrow between each pair, the homotopy fibre of the inclusion of {0} over 1 is contractible and the strict fibre is empty. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213)."
    acceptance = "just test-file on the check module of the record passes. Both statements are theorems on the same functor."

### Unit U162: T213
Paths: LeanCategories/Catalogue/Higher/Checks/Fibres.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T213 id = "T213"
    order = 161
    prerequisites = ["T636", "T637"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T213 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H213.fibres`, the conjunction of the statements on homotopy fibres, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes."

## Milestone v5.500: Interpret composite expressions by comparing their primitives
Deliverable: the comparison of ordinary classifiers with homotopy fibres and the theorem that two interpretations of an expression agree
Inspect: In `OrdinaryRealization.lean` compare the homotopy pushout with fundamental group ℤ to the one-point pushout of sets. In `GenericAdequacy.lean` check that the comparison extends from the primitives to dependent substitution.
Acceptance: just test-ci

### Unit U163: T638
Paths: LeanCategories/CategoryTheory/Higher/OrdinaryClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean
Budget: 4h
Agent: frontier
- [ ] T638 id = "T638"
    order = 162
    prerequisites = ["T213", "T218"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T638 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that the ordinary classifier with objects (e, α : p(e) ≅ x) is the homotopy fibre of N(p) by (e, α) ↦ (e, N α); an arrow u goes to its edge with α′ ∘ p(u) = α. Give the inverse and the compatibility with reindexing. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219)."
    acceptance = "just test-file on the check module of the record passes. For the forgetful functor from groups to sets the fibre over a set X with 2 elements has objects (G, bijection G ≅ X) and only identities as automorphisms."

### Unit U164: T639
Paths: LeanCategories/CategoryTheory/Higher/Truncation.lean, LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean
Budget: 4h
Agent: frontier
- [ ] T639 id = "T639"
    order = 163
    prerequisites = ["T213"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T639 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the 0-truncation of spaces with its unit and prove Map(τ₀X, S) ≃ Map(X, S) for every space X and every 0-truncated S, naturally. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219)."
    acceptance = "just test-file on the check module of the record passes. For X = N of a groupoid, τ₀X is its set of isomorphism classes."

### Unit U165: T640
Paths: LeanCategories/CategoryTheory/Higher/Truncation.lean, LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean
Budget: 4h
Agent: frontier
- [ ] T640 id = "T640"
    order = 164
    prerequisites = ["T639"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T640 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the control: the homotopy pushout of Δ⁰ ← {0, 1} → Δ⁰ in spaces has fundamental group ℤ, and the pushout of sets has one element. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219)."
    acceptance = "just test-file on the check module of the record passes. The comparison map from the homotopy pushout to the set pushout is no equivalence; the statements on colimits of sets do not change."

### Unit U166: T219
Paths: LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T219 id = "T219"
    order = 165
    prerequisites = ["T638", "T640"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T219 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H219.ordinaryClassifiers`, the conjunction of the statements on ordinary classifiers and truncation, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes."

### Unit U167: T206
Paths: LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T206 id = "T206"
    order = 166
    prerequisites = ["T218", "T219"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T206 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H206.ordinaryRealization`, the conjunction of T218 and T219 with all endpoints, inverse maps and mediators, and register it. Section [higher-obligations.md](higher-obligations.md#h206--the-exact-ordinary-realization) (H206)."
    acceptance = "just test-file on the check module of the record passes. The interpretation of the expressions of T006 in nerves elaborates for every category row of the snapshot."

### Unit U168: T641
Paths: LeanCategories/Catalogue/Higher/Adequacy.lean, LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean
Budget: 4h
Agent: frontier
- [ ] T641 id = "T641"
    order = 167
    prerequisites = ["T008", "T603"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T641 and the passing recipes of its acceptance"}
    goals = []
    description = "Let M and H be two realizations of the expression language with comparisons on contexts and results and for every primitive. Construct the comparison I_T ∘ ⟦e⟧_M ≃ ⟦e⟧_H ∘ I_Γ by recursion on e for application, projection, identity and composition. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The hypotheses are the typed comparisons of the primitives and are arguments of the theorem; the case of a composite is the pasting of the two squares."

### Unit U169: T642
Paths: LeanCategories/Catalogue/Higher/Adequacy.lean, LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean
Budget: 4h
Agent: frontier
- [ ] T642 id = "T642"
    order = 168
    prerequisites = ["T641"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T642 and the passing recipes of its acceptance"}
    goals = []
    description = "Extend the comparison to public constructors and prove its compatibility with dependent substitution: c_{e[σ]} = c_e[σ] for every σ : Δ → Γ. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The equation contains the transport of the parameters; it is proved for composites of two substitutions."

### Unit U170: T643
Paths: LeanCategories/Catalogue/Higher/Adequacy.lean, LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean
Budget: 4h
Agent: frontier
- [ ] T643 id = "T643"
    order = 169
    prerequisites = ["T642"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T643 and the passing recipes of its acceptance"}
    goals = []
    description = "Extend the comparison to cells, diagrams and fillers, with the boundary equations. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The pentagon of T003 is compared in the two realizations through its five edges and its 2-cell."

### Unit U171: T644
Paths: LeanCategories/Catalogue/Higher/Adequacy.lean, LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean
Budget: 3h
Agent: frontier
- [ ] T644 id = "T644"
    order = 170
    prerequisites = ["T643"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T644 and the passing recipes of its acceptance"}
    goals = []
    description = "Extend the comparison to operadic expressions. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The associative operad gives the comparison of the categories of monoids of the two realizations."

### Unit U172: T645
Paths: LeanCategories/Catalogue/Higher/Adequacy.lean, LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean
Budget: 3h
Agent: frontier
- [ ] T645 id = "T645"
    order = 171
    prerequisites = ["T643"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T645 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the laws of continuations: for K : C → D the comparison of K(d) is (η_K) ∘ H(K)(c_d) = N(K)(c_d) ∘ (η_K), and two composable continuations paste. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The two formulas for the comparison of K(d) are proved equal by naturality of η_K."

### Unit U173: T217
Paths: LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T217 id = "T217"
    order = 172
    prerequisites = ["T644", "T645"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T217 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H217.genericCompositionalAdequacy` for the full expression language and register it. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217)."
    acceptance = "just test-file on the check module of the record passes. The statement has the comparisons of the primitives as only hypotheses; it does not state that they hold for a particular category."

## Milestone v5.501: Classify operations, extensions and operadic algebras by their fibres
Deliverable: the classifiers of operations and of extensions along a boundary, and algebras over a cellular operad as a limit of stages
Inspect: In `Classifiers.lean` check `H205.classifiers`, including the limit over cellular stages. At the associative operad in N(Sets), compare with monoids and the pentagon classifier.
Acceptance: just test-ci

### Unit U174: T647
Paths: LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/Operations.lean
Budget: 4h
Agent: frontier
- [ ] T647 id = "T647"
    order = 173
    prerequisites = ["T213"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T647 and the passing recipes of its acceptance"}
    goals = []
    description = "For a quasi-category C with finite products and n ≥ 0 construct Op_n(C) as the homotopy pullback of Fun(Δ¹, C) → C × C along X ↦ (Xⁿ, X). Prove that its fibre over X is Map_C(Xⁿ, X). Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214)."
    acceptance = "just test-file on the check module of the record passes. For n = 0 the fibre is Map(1, X), for n = 2 the binary operations; X ↦ Map(Xⁿ, X) is not stated to be a functor for all maps."

### Unit U175: T648
Paths: LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/Operations.lean
Budget: 4h
Agent: frontier
- [ ] T648 id = "T648"
    order = 174
    prerequisites = ["T647"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T648 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the universal property of Op_n(C) for full mapping quasi-categories. A morphism from (X, m) to (Y, m′) is f with a homotopy f ∘ m ≃ m′ ∘ fⁿ. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214)."
    acceptance = "just test-file on the check module of the record passes. For C = N(Sets) and n = 2 the comparison of T003 with magmas is recovered."

### Unit U176: T649
Paths: LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/Operations.lean
Budget: 3h
Agent: frontier
- [ ] T649 id = "T649"
    order = 175
    prerequisites = ["T648"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T649 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct the homotopy limit of a finite diagram of classifiers with all its structure maps and prove its universal property for cones. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214)."
    acceptance = "just test-file on the check module of the record passes. Two operations on one object with a common carrier are the pullback over C; a diagram with a third compatibility map gives another limit than its cospan."

### Unit U177: T214
Paths: LeanCategories/Catalogue/Higher/Checks/Operations.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T214 id = "T214"
    order = 176
    prerequisites = ["T649"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T214 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H214.operations`, the conjunction of the statements on operation classifiers, and register it. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than finite products."

### Unit U178: T650
Paths: LeanCategories/CategoryTheory/Higher/ExtensionClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/Boundaries.lean
Budget: 4h
Agent: frontier
- [ ] T650 id = "T650"
    order = 177
    prerequisites = ["T213"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T650 and the passing recipes of its acceptance"}
    goals = []
    description = "For a monomorphism i : K₀ → K, a quasi-category A and b : B → Fun(K₀, A) construct Ext_i(b) as the homotopy pullback of Fun(K, A) → Fun(K₀, A) along b. Prove the universal property and the restriction equation. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215)."
    acceptance = "just test-file on the check module of the record passes. For ∂Δ¹ → Δ¹ and b = (x, y) the fibre is the mapping space of x and y; for the boundary of the pentagon the fibre is the space of fillers."

### Unit U179: T651
Paths: LeanCategories/CategoryTheory/Higher/ExtensionClassifiers.lean, LeanCategories/Catalogue/Higher/Checks/Boundaries.lean
Budget: 3h
Agent: frontier
- [ ] T651 id = "T651"
    order = 178
    prerequisites = ["T650"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T651 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that Ext is natural for maps of the data (i, b) and that extensions along K₀ → K₁ → K₂ paste, with the coherence for three steps. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215)."
    acceptance = "just test-file on the check module of the record passes. The data of an extension contain the filler; the two composites of a square alone do not determine it."

### Unit U180: T215
Paths: LeanCategories/Catalogue/Higher/Checks/Boundaries.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T215 id = "T215"
    order = 179
    prerequisites = ["T651"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T215 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H215.boundaries`, the conjunction of the statements on extension classifiers, and register it. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes."

### Unit U181: T653
Paths: LeanCategories/CategoryTheory/Higher/CellularOperads.lean, LeanCategories/Catalogue/Higher/Checks/Operads.lean
Budget: 4h
Agent: frontier
- [ ] T653 id = "T653"
    order = 180
    prerequisites = ["T214", "T215"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T653 and the passing recipes of its acceptance"}
    goals = []
    description = "Define the presentation of an ∞-operad O by cells: stages O_r, each obtained from the previous one by attaching free cells along given maps, with colours, and an equivalence of O with the homotopy colimit of the stages. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. The associative operad has the presentation by associahedra: one cell for each arity n ≥ 2, attached along its boundary; the pentagon is the cell of arity 4."

### Unit U182: T654
Paths: LeanCategories/CategoryTheory/Higher/CellularOperads.lean, LeanCategories/Catalogue/Higher/Checks/Operads.lean
Budget: 4h
Agent: frontier
- [ ] T654 id = "T654"
    order = 181
    prerequisites = ["T653"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T654 and the passing recipes of its acceptance"}
    goals = []
    description = "For a symmetric monoidal ∞-category 𝓜 prove that Alg_{O_{r+1}}(𝓜) is the homotopy pullback of Alg_{O_r}(𝓜) along the restriction from the cells to their boundaries. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. For arity 3 the new datum is a homotopy between m(m × 1) and m(1 × m); no completeness of 𝓜 is assumed."

### Unit U183: T655
Paths: LeanCategories/CategoryTheory/Higher/CellularOperads.lean, LeanCategories/Catalogue/Higher/Checks/Operads.lean
Budget: 4h
Agent: frontier
- [ ] T655 id = "T655"
    order = 182
    prerequisites = ["T654"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T655 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove Alg_O(𝓜) ≃ holim_r Alg_{O_r}(𝓜) and Map(O, End(X)) ≃ holim_r Map(O_r, End(X)) for a family X of objects indexed by the colours. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. The projections of the limits are the restrictions to the stages; for one colour X is one object."

### Unit U184: T656
Paths: LeanCategories/CategoryTheory/Higher/CellularOperads.lean, LeanCategories/Catalogue/Higher/Checks/Operads.lean
Budget: 4h
Agent: frontier
- [ ] T656 id = "T656"
    order = 183
    prerequisites = ["T655"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T656 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove naturality of both equivalences for maps of presentations and for strong symmetric monoidal functors, with restriction and substitution of parameters. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. No preservation of limits by the functor is assumed or stated."

### Unit U185: T657
Paths: LeanCategories/CategoryTheory/Higher/CellularOperads.lean, LeanCategories/Catalogue/Higher/Checks/Operads.lean
Budget: 3h
Agent: frontier
- [ ] T657 id = "T657"
    order = 184
    prerequisites = ["T656", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T657 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/Assoc.lean`; the file `TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/Nerve.lean`. Differences: the associative ∞-operad and nerves of symmetric monoidal categories. Left to do here: the comparison of algebras in sets with monoids and with T003. Compare the result at 𝓜 = N(Sets) and the associative operad with the monoids and with the pentagon classifier of T003. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. The A∞-algebras in sets are the monoids; the fillers of the pentagon are unique there."

### Unit U186: T216
Paths: LeanCategories/Catalogue/Higher/Checks/Operads.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T216 id = "T216"
    order = 185
    prerequisites = ["T657"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T216 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H216.operads` for every presentation and every symmetric monoidal ∞-category of the stated universes, and register it. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216)."
    acceptance = "just test-file on the check module of the record passes. The theorem quantifies over the presentation; the associative operad is an instance."

### Unit U187: T205
Paths: LeanCategories/Catalogue/Higher/Checks/Classifiers.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T205 id = "T205"
    order = 186
    prerequisites = ["T213", "T214", "T215", "T216"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T205 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H205.classifiers`, the conjunction of T213, T214, T215 and T216 with their comparisons to ordinary categories, and register it. Section [higher-obligations.md](higher-obligations.md#h205--classifier-fibres-boundaries-and-higher-coherences) (H205)."
    acceptance = "just test-file on the check module of the record passes. Each of the four statements is used at its full generality."

## Milestone v5.502: Compute homology and cones in the derived ∞-category of a ring
Deliverable: the localization of complexes at quasi-isomorphisms as a stable ∞-category, with homology, cones and their comparison to the ordinary constructions
Inspect: Check `H369.stableModel` in `StableModel.lean` for an arbitrary ring. In `SelectedHomologyCone.lean` compare the ordinary cycles, boundaries and mapping cone with their images after localization.
Acceptance: just test-ci

### Unit U188: T658
Paths: LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean, LeanCategories/Catalogue/Higher/Checks/StableModelStatements.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean
Budget: 4h
Agent: frontier
- [ ] T658 id = "T658"
    order = 187
    prerequisites = ["T204", "T206"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T658 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Port from formal-math-library/quantum-topology at `4934c65b02` (Apache-2.0): `derivedInfinityCategory` in `library/Canon/InfinityCat/DerivedCategory.lean`; `derivedInfinityCategory_localization_and_tStructure_proved` in `library/Canon/InfinityCat/DerivedCategory/Proofs.lean`. Differences: for a Grothendieck abelian category: the localization of the nerve of chain complexes at quasi-isomorphisms, stable, presentable, with an accessible t-structure; Lean 4.33.1 and its own library of quasi-categories, so the closure has to be ported. Left to do here: the comparison of mapping quasi-categories naturally in E. Construct 𝓓(R) and L : N(Ch(R)) → 𝓓(R) and prove Fun(𝓓(R), E) ≃ Fun_W(N Ch(R), E) for every ∞-category E, naturally in E. The ordinary complexes, kernels, images and homology are those of the items `081.*` and `027.*` of the category catalogue. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. The equivalence is one of quasi-categories of functors; a functor that sends quasi-isomorphisms to equivalences factors, with a contractible space of factorizations."

### Unit U189: T659
Paths: LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean
Budget: 4h
Agent: frontier
- [ ] T659 id = "T659"
    order = 188
    prerequisites = ["T658"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T659 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Port from formal-math-library/quantum-topology at `4934c65b02` (Apache-2.0): `derivedInfinityCategory` in `library/Canon/InfinityCat/DerivedCategory.lean`; `derivedInfinityCategory_localization_and_tStructure_proved` in `library/Canon/InfinityCat/DerivedCategory/Proofs.lean`. Differences: for a Grothendieck abelian category: the localization of the nerve of chain complexes at quasi-isomorphisms, stable, presentable, with an accessible t-structure; Lean 4.33.1 and its own library of quasi-categories, so the closure has to be ported. Left to do here: the comparison of mapping quasi-categories naturally in E. Prove that 𝓓(R) has a zero object, finite limits and colimits, and that a square is a pushout exactly when it is a pullback. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. The loops of the suspension of an object are the object, by the unit of the adjunction."

### Unit U190: T660
Paths: LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean
Budget: 4h
Agent: frontier
- [ ] T660 id = "T660"
    order = 189
    prerequisites = ["T659", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T660 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: the file `Mathlib/Algebra/Homology/DerivedCategory/ShortExact.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Algebra/Homology/DerivedCategory/MappingCone.lean`. Differences: cones and shifts as triangles of `DerivedCategory`. Left to do here: the statements in the quasi-category. Prove that L sends the zero complex to the zero object, the shift C[1] to the suspension and the cone sequence of a chain map to a cofibre sequence. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. The signs are those of the differential of the shifted complex, −d."

### Unit U191: T661
Paths: LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean
Budget: 4h
Agent: frontier
- [ ] T661 id = "T661"
    order = 190
    prerequisites = ["T660", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T661 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/AlgebraicTopology/DGNerve/HomotopyCategory.lean`. Differences: homotopy category of a dg nerve. Left to do here: the equivalence with `DerivedCategory`, with triangles. Prove that the homotopy category of 𝓓(R) is `DerivedCategory` of Mathlib for left R-modules, by an equivalence that commutes with L and `DerivedCategory.Q` and with the triangles. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. The statement is about the homotopy category; the higher mapping spaces of 𝓓(R) stay part of the interface."

### Unit U192: T662
Paths: LeanCategories/CategoryTheory/Higher/DerivedHeart.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean
Budget: 4h
Agent: frontier
- [ ] T662 id = "T662"
    order = 191
    prerequisites = ["T661", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T662 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `heartEquivalence`, `homologyFunctorZeroCompHeartEquivalenceFunctorIso` in `TauCeti/Algebra/Homology/DerivedCategory/Heart.lean`. Differences: the heart of the standard t-structure of `DerivedCategory C` for every abelian C. Left to do here: the passage from the quasi-category to its homotopy category. Prove that the heart of the standard t-structure is the category of left R-modules and define H_n : 𝓓(R) → N(Mod_R), with H_n = H^{−n} in cohomological notation. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. A module in degree 0 has H₀ equal to itself and H_n = 0 for n ≠ 0; H_n(X[1]) = H_{n−1}(X)."

### Unit U193: T369
Paths: LeanCategories/Catalogue/Higher/Checks/StableModelStatements.lean, LeanCategories/Catalogue/Higher/Checks/StableModel.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T369 id = "T369"
    order = 192
    prerequisites = ["T662"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T369 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H369.stableModel`, the conjunction of the statements on 𝓓(R) for every ring and universe, and register it. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369)."
    acceptance = "just test-file on the check module of the record passes. The theorem has no hypothesis on R other than being a ring."

### Unit U194: T664
Paths: LeanCategories/CategoryTheory/Higher/DerivedHomology.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyConeStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 4h
Agent: frontier
- [ ] T664 id = "T664"
    order = 193
    prerequisites = ["T369"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T664 and the passing recipes of its acceptance"}
    goals = []
    description = "Already formalized. Use from Mathlib: `cycles`, `homology`, `homologyMap` in `Mathlib/Algebra/Homology/ShortComplex/HomologicalComplex.lean`. Differences: cycles, homology and induced maps with their universal properties; boundaries are the image of `toCycles`. Left to do here: names in the degree convention of the plan. For a complex C and n ∈ ℤ give Z_n → C_n (kernel of d_n), C_{n+1} → B_n → C_n (image of d_{n+1}), B_n → Z_n → H_n (cokernel) and, for a chain map, the unique induced maps with their four squares. Compare them with the homology of Mathlib, defined as cokernel of C_{n+1} → Z_n, by maps in both directions. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. For ℤ → ℤ, multiplication by 2, H₀ = ℤ/2; homotopic maps induce the same map on H_n; exactness is equality of subobjects."

### Unit U195: T665
Paths: LeanCategories/CategoryTheory/Higher/DerivedHomology.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 4h
Agent: frontier
- [ ] T665 id = "T665"
    order = 194
    prerequisites = ["T664"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T665 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `homologyFunctorFactors` in `Mathlib/Algebra/Homology/DerivedCategory/HomologySequence.lean`. Differences: the isomorphism for `DerivedCategory.Q`, natural in the complex. Left to do here: the same through the quasi-category of T658. Construct the equivalence χ : H_n → H_n ∘ L, natural in the complex, and the map Z_n(C) → H_n(L C) with its equation on boundaries and its universal property as cokernel. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. For f : C → D: H_n(L f) ∘ χ_C = χ_D ∘ H_n(f); the class of a cycle z goes to the class of f(z)."

### Unit U196: T666
Paths: LeanCategories/CategoryTheory/Higher/DerivedCones.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 4h
Agent: frontier
- [ ] T666 id = "T666"
    order = 195
    prerequisites = ["T369", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T666 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `mappingCone` in `Mathlib/Algebra/Homology/HomotopyCategory/MappingCone.lean`; `mapOfHomotopy` in `Mathlib/Algebra/Homology/HomotopyCategory/Pretriangulated.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `mappingConeFunctorMapTriangleIso` in `TauCeti/Algebra/Homology/HomotopyCategory/MappingCone/Basic.lean`. Differences: cones, maps of cones from a homotopy and their triangles; the sign convention of the plan has to be compared. Left to do here: the comparison with the cofibre in the quasi-category. For a chain map f : C → D let C(f)ⁿ = Dⁿ ⊕ Cⁿ⁺¹ with d(y, x) = (dy + f x, −dx). Construct κ_f : L C(f) ≃ cofib(L f), compatible with the inclusion of D and the projection to C[1], and prove the universal property for mapping spaces. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. For f = id the cone is contractible; for f : 0 → D it is D."

### Unit U197: T667
Paths: LeanCategories/CategoryTheory/Higher/DerivedCones.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 4h
Agent: frontier
- [ ] T667 id = "T667"
    order = 196
    prerequisites = ["T666", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T667 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `mappingCone` in `Mathlib/Algebra/Homology/HomotopyCategory/MappingCone.lean`; `mapOfHomotopy` in `Mathlib/Algebra/Homology/HomotopyCategory/Pretriangulated.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `mappingConeFunctorMapTriangleIso` in `TauCeti/Algebra/Homology/HomotopyCategory/MappingCone/Basic.lean`. Differences: cones, maps of cones from a homotopy and their triangles; the sign convention of the plan has to be compared. Left to do here: the comparison with the cofibre in the quasi-category. For maps a : C → C′, b : D → D′ and a homotopy h with b f − f′ a = dh + hd give the map of cones (y, x) ↦ (by + hx, ax) and prove that κ is natural for it. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. The equation of a chain map is verified for the displayed formula; without the term hx it fails for a square that commutes only up to homotopy."

### Unit U198: T668
Paths: LeanCategories/CategoryTheory/Higher/DerivedCones.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 3h
Agent: frontier
- [ ] T668 id = "T668"
    order = 197
    prerequisites = ["T667", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T668 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `mappingCone` in `Mathlib/Algebra/Homology/HomotopyCategory/MappingCone.lean`; `mapOfHomotopy` in `Mathlib/Algebra/Homology/HomotopyCategory/Pretriangulated.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `mappingConeFunctorMapTriangleIso` in `TauCeti/Algebra/Homology/HomotopyCategory/MappingCone/Basic.lean`. Differences: cones, maps of cones from a homotopy and their triangles; the sign convention of the plan has to be compared. Left to do here: the comparison with the cofibre in the quasi-category. For an augmentation ε : P → M[0] that is a quasi-isomorphism prove that L ε is an equivalence and that κ_ε identifies its cone with 0. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. For ℤ → ℤ → ℤ/2 with the first map 2 the cone of ε is acyclic and has no contracting homotopy, because every homomorphism ℤ/2 → ℤ is 0."

### Unit U199: T669
Paths: LeanCategories/CategoryTheory/Higher/DerivedHomology.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean
Budget: 2h
Agent: frontier
- [ ] T669 id = "T669"
    order = 198
    prerequisites = ["T665"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T669 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that cycles and boundaries do not factor through 𝓓(R): the complex id : ℤ → ℤ in degrees 1 and 0 is acyclic and has Z₀ = B₀ = ℤ, and the zero complex has Z₀ = B₀ = 0. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. The statement: no functor Φ on 𝓓(ℤ) with Φ ∘ L ≅ Z₀ exists."

### Unit U200: T370
Paths: LeanCategories/Catalogue/Higher/Checks/SelectedHomologyConeStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T370 id = "T370"
    order = 199
    prerequisites = ["T668", "T669"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T370 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H370.selectedHomologyAndCones`, the conjunction of the statements on homology and cones, and register it. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370)."
    acceptance = "just test-file on the check module of the record passes. The statement uses the released ordinary families as they are; it has no comparison of primitives as hypothesis."

## Milestone v5.503: Compare derived tensor product and change of rings with ordinary functors
Deliverable: derived change of rings, derived tensor product and Hom with their comparison to the ordinary functors, and the examples over ℤ/2
Inspect: In `DerivedRealization.lean` check that ℤ/2 ⊗ᴸ_ℤ ℤ/2 has homology ℤ/2 in degrees zero and one. The ordinary tensor product retains only degree zero. Also check the acyclic complex without a contraction.
Acceptance: just test-ci

### Unit U201: T671
Paths: LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChangeStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean
Budget: 4h
Agent: frontier
- [ ] T671 id = "T671"
    order = 200
    prerequisites = ["T370", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T671 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `derivedExtendScalars`, `derivedExtendScalarsKFlatIso`, `derivedExtendRestrictScalarsAdj` in `TauCeti/Algebra/Homology/ModuleCat/KFlat/BaseChange.lean`. Differences: derived extension of scalars on `DerivedCategory (ModuleCat R)` for commutative rings, computed by K-flat complexes, with its adjunction. Left to do here: the lift to the quasi-category, and noncommutative R if the plan keeps it. Construct S ⊗^𝐋_R − : 𝓓(R) → 𝓓(S) from K-flat or K-projective replacements and the equivalence α : L(S ⊗_R P) ≃ S ⊗^𝐋_R L(C) for a replacement ε : P → C, natural in maps of replacements and homotopies. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371)."
    acceptance = "just test-file on the check module of the record passes. The ordinary functor S ⊗_R − stays defined on all complexes; α has the replacement as an argument."

### Unit U202: T672
Paths: LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean
Budget: 3h
Agent: frontier
- [ ] T672 id = "T672"
    order = 201
    prerequisites = ["T671"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T672 and the passing recipes of its acceptance"}
    goals = []
    description = "Define γ = H_n(α) ∘ χ : H_n(S ⊗_R P) ≅ H_n(S ⊗^𝐋_R L C) and prove its equation on classes of cycles and its naturality. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371)."
    acceptance = "just test-file on the check module of the record passes. H_n(S ⊗^𝐋 L f) ∘ γ_P = γ_Q ∘ H_n(S ⊗ u) for a map u of replacements over f."

### Unit U203: T673
Paths: LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean
Budget: 4h
Agent: frontier
- [ ] T673 id = "T673"
    order = 202
    prerequisites = ["T672", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T673 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Use from Mathlib: `extendScalarsComp` in `Mathlib/Algebra/Category/ModuleCat/ChangeOfRings.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Algebra/Homology/ModuleCat/KFlat/ExtendScalars/Comp.lean`. Differences: composites and units for modules and for the derived functor. Left to do here: nothing beyond transport to the quasi-category. For R → S → T prove that T ⊗_S (S ⊗_R P) → T ⊗_R P, t ⊗ (s ⊗ x) ↦ t·p(s) ⊗ x, with inverse t ⊗ x ↦ t ⊗ (1 ⊗ x), induces the comparison of composites, with units, associativity and compatibility with γ. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371)."
    acceptance = "just test-file on the check module of the record passes. For R = S = T the comparison is the multiplication isomorphism."

### Unit U204: T674
Paths: LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean
Budget: 3h
Agent: frontier
- [ ] T674 id = "T674"
    order = 203
    prerequisites = ["T671", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T674 and the passing recipes of its acceptance"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `isKFlat_of_boundedAbove_flat_moduleCat` in `TauCeti/Algebra/Homology/ModuleCat/KFlat/Basic.lean`. Differences: every bounded-above complex of flat modules over a commutative ring is K-flat, stated for cochain complexes. Left to do here: the change of indexing. Prove that a bounded complex of finite free modules is K-flat, so that ε = id is a replacement. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371)."
    acceptance = "just test-file on the check module of the record passes. The statement holds for bounded above complexes of flat modules; a module that is not flat, ℤ/2 over ℤ, is refused as its own replacement."

### Unit U205: T675
Paths: LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean
Budget: 3h
Agent: frontier
- [ ] T675 id = "T675"
    order = 204
    prerequisites = ["T672", "T674"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T675 and the passing recipes of its acceptance"}
    goals = []
    description = "Compute the example ℤ → ℤ/2 with P = (2 : ℤ → ℤ): ℤ/2 ⊗ P has ℤ/2 in degrees 1 and 0 and differential 0. Section [higher-obligations.md](higher-obligations.md#fixed-separating-control-with-all-actual-maps) (the example)."
    acceptance = "just test-file on the check module of the record passes. H₁(ℤ/2 ⊗ P) = ℤ/2 and ℤ/2 ⊗ H₁(P) = 0, so change of rings and homology do not commute."

### Unit U206: T371
Paths: LeanCategories/Catalogue/Higher/Checks/SelectedScalarChangeStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T371 id = "T371"
    order = 205
    prerequisites = ["T673", "T675"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T371 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H371.selectedScalarChange`, the conjunction of the statements on change of rings, and register it. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371)."
    acceptance = "just test-file on the check module of the record passes. No statement asserts that change of rings commutes with homology in general."

### Unit U207: T676
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerivedStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 4h
Agent: frontier
- [ ] T676 id = "T676"
    order = 206
    prerequisites = ["T371", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T676 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `derivedTensor` in `TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor/Basic.lean`; `derivedTensorAssociator` in `TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor/Associator/Basic.lean`; `derivedTensorHomAdj` in `TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTensorHom.lean`. Differences: derived tensor product with unitors, associator and the adjunction with derived Hom on `DerivedCategory`. Left to do here: the lift to the quasi-category. For commutative R construct ⊗^𝐋 on 𝓓(R) with unit, symmetry and associativity, and derived Hom from K-projective replacements, with the adjunction between them. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. For free modules in degree 0 the derived tensor product is the ordinary one."

### Unit U208: T677
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 4h
Agent: frontier
- [ ] T677 id = "T677"
    order = 207
    prerequisites = ["T676"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T677 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct the natural map θ : ι(M) ⊗^𝐋 ι(N) → ι(M ⊗_R N) from the augmentations. Prove θ(ι(m) ⊗ ι(n)) = ι(m ⊗ n), that H₀(θ) is an isomorphism, and that θ is an equivalence exactly when Tor_i(M, N) = 0 for all i > 0. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. θ commutes with tensor products of maps, unit, symmetry and associativity."

### Unit U209: T678
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 4h
Agent: frontier
- [ ] T678 id = "T678"
    order = 208
    prerequisites = ["T676", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T678 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Algebra/Homology/Monoidal/KFlat/LeftDerivedTensor/Basic.lean`; the file `TauCeti/Algebra/Homology/Monoidal/KFlat/Tensor.lean`. Differences: the derived tensor product of K-flat complexes is their total tensor product. Left to do here: the statement for the quasi-category. For bounded complexes of finite free modules prove β : L Tot(C ⊗ D) ≃ L C ⊗^𝐋 L D with the total differential d ⊗ id + (−1)^i id ⊗ d, natural for chain maps and homotopies. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. The square of the total differential is 0; H_n(β) ∘ χ is compatible with the classes of cycles."

### Unit U210: T679
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 4h
Agent: frontier
- [ ] T679 id = "T679"
    order = 209
    prerequisites = ["T677", "T678", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T679 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `derivedTorIsoTor` in `TauCeti/Algebra/Homology/ModuleCat/KFlat/DerivedTor.lean`; `homologyZeroDerivedExtendScalarsSingleIso` in `TauCeti/Algebra/Homology/ModuleCat/KFlat/Tor.lean`. Use from Mathlib: `Ext` in `Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean`. Differences: Tor of modules as homology of the derived tensor product over a commutative ring; Mathlib defines Ext by shifted maps in the derived category. Left to do here: naturality in lifts of a chosen resolution. Compare Tor_i(M, N) with H_i(ι(M) ⊗^𝐋 ι(N)) and Ext^i(M, N) with π₀ Map(ι(M), ι(N)[i]), for a chosen resolution and naturally in the lifted maps. The fibre M ⊗_R k at a residue field k is H₀ of the derived change of rings. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. Tor₁(ℤ/2, ℤ/2) = ℤ/2 and Ext¹(ℤ/2, ℤ) = ℤ/2 over ℤ; the mapping space keeps its higher homotopy."

### Unit U211: T680
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 2h
Agent: frontier
- [ ] T680 id = "T680"
    order = 210
    prerequisites = ["T677"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T680 and the passing recipes of its acceptance"}
    goals = []
    description = "Compute θ for M = N = ℤ/2 over ℤ: the derived tensor product has homology ℤ/2 in degrees 0 and 1, the ordinary one only in degree 0; θ is the identity on H₀ and 0 on H₁. Section [higher-obligations.md](higher-obligations.md#fixed-separating-control-with-all-actual-maps) (the example)."
    acceptance = "just test-file on the check module of the record passes. θ is not an equivalence, by H₁."

### Unit U212: T681
Paths: LeanCategories/CategoryTheory/Higher/DerivedTensor.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean
Budget: 2h
Agent: frontier
- [ ] T681 id = "T681"
    order = 211
    prerequisites = ["T676", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T681 and the passing recipes of its acceptance"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Algebra/Homology/DerivedCategory/Perfect.lean`. Differences: perfect complexes in the derived category. Left to do here: the triangle equations for one projective module and the comparison of powers. Prove for a finitely generated projective module M that evaluation and coevaluation satisfy the triangle equations in 𝓓(R), and that tensor, symmetric, exterior and divided powers of modules are compared through N only. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. For M = ℤ/2 over ℤ no coevaluation is stated; no derived power functor is stated."

### Unit U213: T372
Paths: LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerivedStatements.lean, LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T372 id = "T372"
    order = 212
    prerequisites = ["T679", "T680", "T681"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T372 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H372.selectedTensorAndDerivedObservations`, the conjunction of the statements on tensor products, and register it. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372)."
    acceptance = "just test-file on the check module of the record passes. The hypotheses commutative, flat, projective and bounded stand at the statements that need them."

### Unit U214: T208
Paths: LeanCategories/Catalogue/Higher/Checks/DerivedRealizationStatements.lean, LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T208 id = "T208"
    order = 213
    prerequisites = ["T369", "T370", "T371", "T372"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T208 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H208.derivedRealization`, the conjunction of T369 to T372, and register it. Section [higher-obligations.md](higher-obligations.md#h208--stablederived-comparison-and-the-existing-complexes) (H208)."
    acceptance = "just test-file on the check module of the record passes. The two examples hold in it: ℤ/2 ⊗^𝐋 ℤ/2, and the acyclic complex 0 → ℤ → ℤ → ℤ/2 → 0 without contraction."

## Milestone v5.504: Interpret set constructions in the nerve of Sets
Deliverable: The higher interpretation agrees with ordinary set functions, points and their composites on the full domains of all seven versions.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `Sets.V6.completeReduction`. Trace a finite index point through the comparison. Its position satisfies k < n and there is no point when n = 0.
Acceptance: just test-push

### Unit U215: T682
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T682 id = "T682"
    order = 214
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T682 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#001-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#001-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#001-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#001-sets-a07) of 001-sets at all parameters of the [domain of version 0 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U216: T220
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T220 id = "T220"
    order = 215
    prerequisites = ["T206", "T217", "T682"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T220 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#001-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#001-sets-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#001-sets-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#001-sets-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#001-sets-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#001-sets-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#001-sets-a14) of 001-sets at all parameters of the [domain of version 0 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V0.completeReduction`, the conjunction for all 14 rows of the version."

### Unit U217: T683
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T683 id = "T683"
    order = 216
    prerequisites = ["T206", "T217", "T220"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T683 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#001-sets-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#001-sets-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#001-sets-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#001-sets-a18), [A19](../010-public-api-functorial-transport/api-obligations.md#001-sets-a19), [A20](../010-public-api-functorial-transport/api-obligations.md#001-sets-a20), [A21](../010-public-api-functorial-transport/api-obligations.md#001-sets-a21) of 001-sets at all parameters of the [domain of version 1 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U218: T221
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T221 id = "T221"
    order = 217
    prerequisites = ["T206", "T217", "T220", "T683"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T221 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A22](../010-public-api-functorial-transport/api-obligations.md#001-sets-a22), [A23](../010-public-api-functorial-transport/api-obligations.md#001-sets-a23), [A24](../010-public-api-functorial-transport/api-obligations.md#001-sets-a24), [A25](../010-public-api-functorial-transport/api-obligations.md#001-sets-a25), [A26](../010-public-api-functorial-transport/api-obligations.md#001-sets-a26), [A27](../010-public-api-functorial-transport/api-obligations.md#001-sets-a27), [A29](../010-public-api-functorial-transport/api-obligations.md#001-sets-a29) of 001-sets at all parameters of the [domain of version 1 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T220."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V1.completeReduction`, the conjunction for all 28 rows of the version."

### Unit U219: T222
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T222 id = "T222"
    order = 218
    prerequisites = ["T206", "T217", "T221"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T222 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A28](../010-public-api-functorial-transport/api-obligations.md#001-sets-a28), [A30](../010-public-api-functorial-transport/api-obligations.md#001-sets-a30), [A31](../010-public-api-functorial-transport/api-obligations.md#001-sets-a31), [A32](../010-public-api-functorial-transport/api-obligations.md#001-sets-a32), [A33](../010-public-api-functorial-transport/api-obligations.md#001-sets-a33), [A34](../010-public-api-functorial-transport/api-obligations.md#001-sets-a34), [A35](../010-public-api-functorial-transport/api-obligations.md#001-sets-a35), [A36](../010-public-api-functorial-transport/api-obligations.md#001-sets-a36) of 001-sets at all parameters of the [domain of version 2 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2). For the rows A01–A29 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T221."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V2.completeReduction`, the conjunction for all 36 rows of the version."

### Unit U220: T684
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T684 id = "T684"
    order = 219
    prerequisites = ["T206", "T217", "T222"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T684 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A37](../010-public-api-functorial-transport/api-obligations.md#001-sets-a37), [A38](../010-public-api-functorial-transport/api-obligations.md#001-sets-a38), [A39](../010-public-api-functorial-transport/api-obligations.md#001-sets-a39), [A40](../010-public-api-functorial-transport/api-obligations.md#001-sets-a40), [A41](../010-public-api-functorial-transport/api-obligations.md#001-sets-a41), [A42](../010-public-api-functorial-transport/api-obligations.md#001-sets-a42), [A43](../010-public-api-functorial-transport/api-obligations.md#001-sets-a43) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U221: T685
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T685 id = "T685"
    order = 220
    prerequisites = ["T206", "T217", "T222", "T684"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T685 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A44](../010-public-api-functorial-transport/api-obligations.md#001-sets-a44), [A45](../010-public-api-functorial-transport/api-obligations.md#001-sets-a45), [A46](../010-public-api-functorial-transport/api-obligations.md#001-sets-a46), [A47](../010-public-api-functorial-transport/api-obligations.md#001-sets-a47), [A48](../010-public-api-functorial-transport/api-obligations.md#001-sets-a48), [A49](../010-public-api-functorial-transport/api-obligations.md#001-sets-a49), [A50](../010-public-api-functorial-transport/api-obligations.md#001-sets-a50) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U222: T223
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T223 id = "T223"
    order = 221
    prerequisites = ["T206", "T217", "T222", "T684", "T685"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T223 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A51](../010-public-api-functorial-transport/api-obligations.md#001-sets-a51), [A52](../010-public-api-functorial-transport/api-obligations.md#001-sets-a52), [A53](../010-public-api-functorial-transport/api-obligations.md#001-sets-a53), [A54](../010-public-api-functorial-transport/api-obligations.md#001-sets-a54), [A55](../010-public-api-functorial-transport/api-obligations.md#001-sets-a55), [A56](../010-public-api-functorial-transport/api-obligations.md#001-sets-a56) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3). For the rows A01–A36 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T222."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V3.completeReduction`, the conjunction for all 56 rows of the version."

### Unit U223: T686
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T686 id = "T686"
    order = 222
    prerequisites = ["T206", "T217", "T223"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T686 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A57](../010-public-api-functorial-transport/api-obligations.md#001-sets-a57), [A58](../010-public-api-functorial-transport/api-obligations.md#001-sets-a58), [A59](../010-public-api-functorial-transport/api-obligations.md#001-sets-a59), [A60](../010-public-api-functorial-transport/api-obligations.md#001-sets-a60), [A61](../010-public-api-functorial-transport/api-obligations.md#001-sets-a61), [A62](../010-public-api-functorial-transport/api-obligations.md#001-sets-a62) of 001-sets at all parameters of the [domain of version 4 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1.lean passes. It contains the conjunction for the 6 rows of the record, without a hypothesis on them."

### Unit U224: T224
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T224 id = "T224"
    order = 223
    prerequisites = ["T206", "T217", "T223", "T686"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T224 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A63](../010-public-api-functorial-transport/api-obligations.md#001-sets-a63), [A64](../010-public-api-functorial-transport/api-obligations.md#001-sets-a64), [A65](../010-public-api-functorial-transport/api-obligations.md#001-sets-a65), [A66](../010-public-api-functorial-transport/api-obligations.md#001-sets-a66), [A67](../010-public-api-functorial-transport/api-obligations.md#001-sets-a67) of 001-sets at all parameters of the [domain of version 4 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4). For the rows A01–A56 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T223."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V4.completeReduction`, the conjunction for all 67 rows of the version."

### Unit U225: T225
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T225 id = "T225"
    order = 224
    prerequisites = ["T206", "T217", "T224"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T225 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A68](../010-public-api-functorial-transport/api-obligations.md#001-sets-a68), [A69](../010-public-api-functorial-transport/api-obligations.md#001-sets-a69), [A70](../010-public-api-functorial-transport/api-obligations.md#001-sets-a70), [A71](../010-public-api-functorial-transport/api-obligations.md#001-sets-a71), [A72](../010-public-api-functorial-transport/api-obligations.md#001-sets-a72), [A73](../010-public-api-functorial-transport/api-obligations.md#001-sets-a73), [A74](../010-public-api-functorial-transport/api-obligations.md#001-sets-a74) of 001-sets at all parameters of the [domain of version 5 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5). For the rows A01–A67 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T224."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V5.completeReduction`, the conjunction for all 74 rows of the version."

### Unit U226: T226
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T226 id = "T226"
    order = 225
    prerequisites = ["T206", "T217", "T225"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T226 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A75](../010-public-api-functorial-transport/api-obligations.md#001-sets-a75), [A76](../010-public-api-functorial-transport/api-obligations.md#001-sets-a76), [A77](../010-public-api-functorial-transport/api-obligations.md#001-sets-a77), [A78](../010-public-api-functorial-transport/api-obligations.md#001-sets-a78) of 001-sets at all parameters of the [domain of version 6 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6). For the rows A01–A74 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T225."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V6.completeReduction`, the conjunction for all 78 rows of the version."

## Milestone v5.505: Compare finite sets and their cardinalities through the nerve
Deliverable: A bijection induces the same identity of cardinal numbers in either interpretation. The comparison also distinguishes the discrete category of cardinals from the order by embeddings.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `CoreSets.V2.completeReduction` and `FiniteSets.V1.completeReduction`. Compare the image of a finite bijection under cardinality with the inequality induced by an embedding.
Acceptance: just test-push

### Unit U227: T227
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T227 id = "T227"
    order = 226
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T227 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a04) of 002-core-sets at all parameters of the [domain of version 0 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U228: T228
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T228 id = "T228"
    order = 227
    prerequisites = ["T206", "T217", "T227"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T228 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a07) of 002-core-sets at all parameters of the [domain of version 1 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T227."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V1.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U229: T229
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T229 id = "T229"
    order = 228
    prerequisites = ["T206", "T217", "T228"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T229 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a09) of 002-core-sets at all parameters of the [domain of version 2 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T228."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V2.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U230: T230
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T230 id = "T230"
    order = 229
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T230 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a04) of 003-cardinals at all parameters of the [domain of version 0 of 003-cardinals](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinals.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U231: T231
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T231 id = "T231"
    order = 230
    prerequisites = ["T206", "T217", "T230"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T231 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a06) of 003-cardinals at all parameters of the [domain of version 1 of 003-cardinals](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T230."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinals.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U232: T232
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T232 id = "T232"
    order = 231
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T232 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a04) of 004-cardinalities at all parameters of the [domain of version 0 of 004-cardinalities](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinalities.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U233: T233
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T233 id = "T233"
    order = 232
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T233 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a08) of 005-finite-sets at all parameters of the [domain of version 0 of 005-finite-sets](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteSets.V0.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U234: T234
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T234 id = "T234"
    order = 233
    prerequisites = ["T206", "T217", "T233"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T234 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a11) of 005-finite-sets at all parameters of the [domain of version 1 of 005-finite-sets](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T233."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteSets.V1.completeReduction`, the conjunction for all 11 rows of the version."

## Milestone v5.506: Recover the same subsets from monomorphisms and predicates
Deliverable: The comparisons carry inclusions, equivalences of subobjects, the power Boolean algebra and predicates on points and subsets to the corresponding ordinary maps.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `SubobjectsSets.V2.completeReduction` and `MonoSets.V0.completeReduction`. Follow a subset through its inclusion and characteristic predicate and check that an injective map acts on the same elements.
Acceptance: just test-push

### Unit U235: T235
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T235 id = "T235"
    order = 234
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T235 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a04), [A06](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a06) of 006-subobjects-sets at all parameters of the [domain of version 0 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U236: T236
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T236 id = "T236"
    order = 235
    prerequisites = ["T206", "T217", "T235"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T236 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a05) of 006-subobjects-sets at all parameters of the [domain of version 1 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T235."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U237: T237
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T237 id = "T237"
    order = 236
    prerequisites = ["T206", "T217", "T236"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T237 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a08) of 006-subobjects-sets at all parameters of the [domain of version 2 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T236."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V2.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U238: T238
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T238 id = "T238"
    order = 237
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T238 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a05) of 007-boolean-algebras at all parameters of the [domain of version 0 of 007-boolean-algebras](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BooleanAlgebras.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U239: T239
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T239 id = "T239"
    order = 238
    prerequisites = ["T206", "T217", "T238"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T239 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a06) of 007-boolean-algebras at all parameters of the [domain of version 1 of 007-boolean-algebras](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T238."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BooleanAlgebras.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U313: T308
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T308 id = "T308"
    order = 239
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T308 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a05) of 042-core-subobjects-sets at all parameters of the [domain of version 0 of 042-core-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsSets.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U314: T309
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T309 id = "T309"
    order = 240
    prerequisites = ["T206", "T217", "T308"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T309 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a07) of 042-core-subobjects-sets at all parameters of the [domain of version 1 of 042-core-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T308."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsSets.V1.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U315: T310
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T310 id = "T310"
    order = 241
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T310 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a04) of 043-subsets-point-predicates at all parameters of the [domain of version 0 of 043-subsets-point-predicates](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsPointPredicates.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U316: T311
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T311 id = "T311"
    order = 242
    prerequisites = ["T206", "T217", "T310"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T311 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a06) of 043-subsets-point-predicates at all parameters of the [domain of version 1 of 043-subsets-point-predicates](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T310."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsPointPredicates.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U317: T312
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T312 id = "T312"
    order = 243
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T312 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a04) of 044-subsets-subset-predicates at all parameters of the [domain of version 0 of 044-subsets-subset-predicates](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsSubsetPredicates.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U318: T313
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T313 id = "T313"
    order = 244
    prerequisites = ["T206", "T217", "T312"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T313 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a06) of 044-subsets-subset-predicates at all parameters of the [domain of version 1 of 044-subsets-subset-predicates](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T312."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsSubsetPredicates.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U373: T367
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T367 id = "T367"
    order = 245
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T367 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a04) of 087-mono-sets at all parameters of the [domain of version 0 of 087-mono-sets](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MonoSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

## Milestone v5.507: Preserve orders, well orders and ordinal comparisons
Deliverable: The nerve comparisons preserve monotone maps, selected order isomorphisms and the ordering read from an enumeration. They identify ordinal arrows with inequalities.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `PartialOrders.V1.completeReduction` and `Ordinals.V0.completeReduction`. Compare the orders on Fin n and its reverse, then check the inverse of a well-order isomorphism and composition of ordinal inequalities.
Acceptance: just test-push

### Unit U240: T240
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T240 id = "T240"
    order = 246
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T240 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a05) of 008-partial-orders at all parameters of the [domain of version 0 of 008-partial-orders](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PartialOrders.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U241: T241
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T241 id = "T241"
    order = 247
    prerequisites = ["T206", "T217", "T240"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T241 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a06) of 008-partial-orders at all parameters of the [domain of version 1 of 008-partial-orders](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T240."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PartialOrders.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U242: T242
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T242 id = "T242"
    order = 248
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T242 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a04) of 009-linear-orders at all parameters of the [domain of version 0 of 009-linear-orders](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.LinearOrders.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U243: T243
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T243 id = "T243"
    order = 249
    prerequisites = ["T206", "T217", "T242"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T243 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a05) of 009-linear-orders at all parameters of the [domain of version 1 of 009-linear-orders](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T242."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.LinearOrders.V1.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U351: T345
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T345 id = "T345"
    order = 250
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T345 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a02) of 065-well-ordered-sets at all parameters of the [domain of version 0 of 065-well-ordered-sets](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.WellOrderedSets.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U352: T346
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T346 id = "T346"
    order = 251
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T346 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a02) of 066-core-well-ordered-sets at all parameters of the [domain of version 0 of 066-core-well-ordered-sets](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreWellOrderedSets.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U353: T347
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T347 id = "T347"
    order = 252
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T347 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a02) of 067-enumerated-monotone-sets at all parameters of the [domain of version 0 of 067-enumerated-monotone-sets](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedMonotoneSets.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U354: T348
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T348 id = "T348"
    order = 253
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T348 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a04) of 068-ordinals at all parameters of the [domain of version 0 of 068-ordinals](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Ordinals.V0.completeReduction`, the conjunction for all 4 rows of the version."

## Milestone v5.508: Distinguish countability from a chosen enumeration under the nerve
Deliverable: A countability proof and a specified ranking have distinct interpretations. A selected enumeration retains its positions and inverse maps.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `CountableSets.V1.completeReduction` and `EnumeratedSets.V1.completeReduction`. Compare the point at a position before and after applying the nerve and check both inverse equations for a selected ranking.
Acceptance: just test-push

### Unit U319: T314
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T314 id = "T314"
    order = 254
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T314 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a05) of 045-countable-sets at all parameters of the [domain of version 0 of 045-countable-sets](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CountableSets.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U320: T315
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T315 id = "T315"
    order = 255
    prerequisites = ["T206", "T217", "T314"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T315 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a06) of 045-countable-sets at all parameters of the [domain of version 1 of 045-countable-sets](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T314."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CountableSets.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U321: T316
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T316 id = "T316"
    order = 256
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T316 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a04) of 046-enumerated-sets at all parameters of the [domain of version 0 of 046-enumerated-sets](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U322: T317
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T317 id = "T317"
    order = 257
    prerequisites = ["T206", "T217", "T316"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T317 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a09) of 046-enumerated-sets at all parameters of the [domain of version 1 of 046-enumerated-sets](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T316."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedSets.V1.completeReduction`, the conjunction for all 9 rows of the version."

## Milestone v5.509: Transport diagrams of sets and their distinguished maps
Deliverable: The higher interpretation preserves commuting squares, slice and coslice triangles, pointed maps and isomorphisms, natural transformations of endofunctors and quotient maps.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `ArrowsSets.V0.completeReduction` and `QuotientsSets.V0.completeReduction`. Follow a pointed map as a triangle under the singleton and compare the two composites in a square of quotient maps.
Acceptance: just test-push

### Unit U312: T307
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T307 id = "T307"
    order = 258
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T307 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a05) of 041-arrows-sets at all parameters of the [domain of version 0 of 041-arrows-sets](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsSets.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U345: T339
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T339 id = "T339"
    order = 259
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T339 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a03) of 060-slice-sets at all parameters of the [domain of version 0 of 060-slice-sets](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SliceSets.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U346: T340
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T340 id = "T340"
    order = 260
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T340 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a03) of 061-coslice-sets at all parameters of the [domain of version 0 of 061-coslice-sets](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CosliceSets.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U347: T341
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T341 id = "T341"
    order = 261
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T341 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a04) of 062-pointed-sets at all parameters of the [domain of version 0 of 062-pointed-sets](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PointedSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U348: T342
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T342 id = "T342"
    order = 262
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T342 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a02) of 063-core-pointed-sets at all parameters of the [domain of version 0 of 063-core-pointed-sets](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CorePointedSets.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U349: T343
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T343 id = "T343"
    order = 263
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T343 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a04) of 064-endofunctors-sets at all parameters of the [domain of version 0 of 064-endofunctors-sets](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EndofunctorsSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U350: T344
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T344 id = "T344"
    order = 264
    prerequisites = ["T206", "T217", "T343"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T344 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a05) of 064-endofunctors-sets at all parameters of the [domain of version 1 of 064-endofunctors-sets](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T343."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EndofunctorsSets.V1.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U359: T353
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T353 id = "T353"
    order = 265
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T353 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a04) of 073-quotients-sets at all parameters of the [domain of version 0 of 073-quotients-sets](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsSets.V0.completeReduction`, the conjunction for all 4 rows of the version."

## Milestone v5.510: Preserve operations from magmas through commutative monoids
Deliverable: The higher and ordinary interpretations agree on one or two binary operations, their homomorphisms, associativity, units and commutativity in additive and multiplicative notation.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `Magmas.V0.completeReduction` and `MagmasWithTwoOperations.V0.completeReduction`. Follow a homomorphism on a pair of elements and on the unit. For two operations, check both preservation equations on the same underlying map.
Acceptance: just test-push

### Unit U244: T244
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T244 id = "T244"
    order = 266
    prerequisites = ["T206", "T217", "T214"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T244 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a06) of 010-magmas at all parameters of the [domain of version 0 of 010-magmas](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Magmas.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U245: T245
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T245 id = "T245"
    order = 267
    prerequisites = ["T206", "T217", "T214", "T215"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T245 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a06) of 011-semigroups at all parameters of the [domain of version 0 of 011-semigroups](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Semigroups.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U246: T246
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T246 id = "T246"
    order = 268
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T246 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a08) of 012-monoids at all parameters of the [domain of version 0 of 012-monoids](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Monoids.V0.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U250: T249
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T249 id = "T249"
    order = 269
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T249 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a05) of 014-additive-magmas at all parameters of the [domain of version 0 of 014-additive-magmas](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveMagmas.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U251: T250
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T250 id = "T250"
    order = 270
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T250 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a05) of 015-additive-semigroups at all parameters of the [domain of version 0 of 015-additive-semigroups](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveSemigroups.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U252: T251
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T251 id = "T251"
    order = 271
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T251 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a06) of 016-additive-monoids at all parameters of the [domain of version 0 of 016-additive-monoids](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveMonoids.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U254: T253
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T253 id = "T253"
    order = 272
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T253 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a05) of 018-additive-commutative-monoids at all parameters of the [domain of version 0 of 018-additive-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveCommutativeMonoids.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U260: T259
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T259 id = "T259"
    order = 273
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T259 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a07) of 021-commutative-monoids at all parameters of the [domain of version 0 of 021-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeMonoids.V0.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U355: T349
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T349 id = "T349"
    order = 274
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T349 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a02) of 069-magmas-with-two-operations at all parameters of the [domain of version 0 of 069-magmas-with-two-operations](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MagmasWithTwoOperations.V0.completeReduction`, the conjunction for all 2 rows of the version."

## Milestone v5.511: Transport groups, subgroups and homomorphisms through the nerve
Deliverable: The comparisons preserve the group operations in both notations, inverses of isomorphisms, squares of group homomorphisms, subgroup inclusions and the abelian condition.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `Groups.V1.completeReduction` and `AbelianGroups.V0.completeReduction`. Compare the underlying map of a subgroup inclusion on both routes and compose a selected group isomorphism with its inverse.
Acceptance: just test-push

### Unit U247: T687
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T687 id = "T687"
    order = 275
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T687 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#013-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#013-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#013-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#013-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#013-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#013-groups-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#013-groups-a08) of 013-groups at all parameters of the [domain of version 0 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1.lean passes. It contains the conjunction for the 8 rows of the record, without a hypothesis on them."

### Unit U248: T247
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T247 id = "T247"
    order = 276
    prerequisites = ["T206", "T217", "T687"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T247 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#013-groups-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#013-groups-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#013-groups-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#013-groups-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#013-groups-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#013-groups-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#013-groups-a15) of 013-groups at all parameters of the [domain of version 0 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Groups.V0.completeReduction`, the conjunction for all 15 rows of the version."

### Unit U249: T248
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T248 id = "T248"
    order = 277
    prerequisites = ["T206", "T217", "T247"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T248 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A16](../010-public-api-functorial-transport/api-obligations.md#013-groups-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#013-groups-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#013-groups-a18) of 013-groups at all parameters of the [domain of version 1 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1). For the rows A01–A15 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T247."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Groups.V1.completeReduction`, the conjunction for all 18 rows of the version."

### Unit U253: T252
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T252 id = "T252"
    order = 278
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T252 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a07) of 017-additive-groups at all parameters of the [domain of version 0 of 017-additive-groups](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveGroups.V0.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U268: T267
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T267 id = "T267"
    order = 279
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T267 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a05) of 024-core-groups at all parameters of the [domain of version 0 of 024-core-groups](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreGroups.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U269: T268
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T268 id = "T268"
    order = 280
    prerequisites = ["T206", "T217", "T267"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T268 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a06) of 024-core-groups at all parameters of the [domain of version 1 of 024-core-groups](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T267."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreGroups.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U308: T303
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T303 id = "T303"
    order = 281
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T303 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a03) of 039-arrows-groups at all parameters of the [domain of version 0 of 039-arrows-groups](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsGroups.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U309: T304
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T304 id = "T304"
    order = 282
    prerequisites = ["T206", "T217", "T303"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T304 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a05) of 039-arrows-groups at all parameters of the [domain of version 1 of 039-arrows-groups](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T303."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsGroups.V1.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U310: T305
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T305 id = "T305"
    order = 283
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T305 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a07) of 040-subobjects-groups at all parameters of the [domain of version 0 of 040-subobjects-groups](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsGroups.V0.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U311: T306
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T306 id = "T306"
    order = 284
    prerequisites = ["T206", "T217", "T305"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T306 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a11) of 040-subobjects-groups at all parameters of the [domain of version 1 of 040-subobjects-groups](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T305."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsGroups.V1.completeReduction`, the conjunction for all 11 rows of the version."

### Unit U374: T368
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T368 id = "T368"
    order = 285
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T368 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a05) of 088-abelian-groups at all parameters of the [domain of version 0 of 088-abelian-groups](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AbelianGroups.V0.completeReduction`, the conjunction for all 5 rows of the version."

## Milestone v5.512: Compare actions on sets, torsors and modules
Deliverable: A group acts through the same maps on the ordinary and higher sides. Equivariance, linearity and the free transitive action of a torsor survive the comparison.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `GroupActionsSets.V0.completeReduction` and `Torsors.V0.completeReduction`. Check the image of (g,x) ↦ (x,gx) for a torsor and the equivariance square of a linear map.
Acceptance: just test-push

### Unit U360: T354
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T354 id = "T354"
    order = 286
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T354 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a05) of 074-group-actions-sets at all parameters of the [domain of version 0 of 074-group-actions-sets](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GroupActionsSets.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U370: T364
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T364 id = "T364"
    order = 287
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T364 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a04) of 084-group-modules at all parameters of the [domain of version 0 of 084-group-modules](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GroupModules.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U372: T366
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T366 id = "T366"
    order = 288
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T366 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a03) of 086-torsors at all parameters of the [domain of version 0 of 086-torsors](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Torsors.V0.completeReduction`, the conjunction for all 3 rows of the version."

## Milestone v5.513: Carry ring and field operations to nerves
Deliverable: Numerals, ring homomorphisms and multiplication agree under the comparisons from semirings to rings, commutative rings, division rings and fields, including the hypotheses for inversion.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `Semirings.V0.completeReduction` and `DivisionRings.V0.completeReduction`. Trace a numeral through a ring homomorphism and verify the nonzero input condition on inversion in a prime residue field.
Acceptance: just test-push

### Unit U255: T254
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T254 id = "T254"
    order = 289
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T254 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a04) of 019-semirings at all parameters of the [domain of version 0 of 019-semirings](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Semirings.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U256: T255
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T255 id = "T255"
    order = 290
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T255 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#020-rings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#020-rings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#020-rings-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#020-rings-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#020-rings-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#020-rings-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#020-rings-a08) of 020-rings at all parameters of the [domain of version 0 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V0.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U257: T256
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T256 id = "T256"
    order = 291
    prerequisites = ["T206", "T217", "T255"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T256 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#020-rings-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#020-rings-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#020-rings-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#020-rings-a12) of 020-rings at all parameters of the [domain of version 1 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T255."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V1.completeReduction`, the conjunction for all 12 rows of the version."

### Unit U258: T257
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T257 id = "T257"
    order = 292
    prerequisites = ["T206", "T217", "T256"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T257 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A13](../010-public-api-functorial-transport/api-obligations.md#020-rings-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#020-rings-a14) of 020-rings at all parameters of the [domain of version 2 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2). For the rows A01–A12 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T256."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V2.completeReduction`, the conjunction for all 14 rows of the version."

### Unit U259: T258
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T258 id = "T258"
    order = 293
    prerequisites = ["T206", "T217", "T257"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T258 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#020-rings-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#020-rings-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#020-rings-a17) of 020-rings at all parameters of the [domain of version 3 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T257."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V3.completeReduction`, the conjunction for all 17 rows of the version."

### Unit U261: T260
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T260 id = "T260"
    order = 294
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T260 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a04) of 022-commutative-rings at all parameters of the [domain of version 0 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U262: T261
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T261 id = "T261"
    order = 295
    prerequisites = ["T206", "T217", "T260"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T261 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a10) of 022-commutative-rings at all parameters of the [domain of version 1 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T260."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V1.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U263: T262
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T262 id = "T262"
    order = 296
    prerequisites = ["T206", "T217", "T261"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T262 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a14) of 022-commutative-rings at all parameters of the [domain of version 2 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T261."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V2.completeReduction`, the conjunction for all 14 rows of the version."

### Unit U264: T263
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T263 id = "T263"
    order = 297
    prerequisites = ["T206", "T217", "T262"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T263 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a15) of 022-commutative-rings at all parameters of the [domain of version 3 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T262."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V3.completeReduction`, the conjunction for all 15 rows of the version."

### Unit U265: T264
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T264 id = "T264"
    order = 298
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T264 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#023-fields-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#023-fields-a03) of 023-fields at all parameters of the [domain of version 0 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U266: T265
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T265 id = "T265"
    order = 299
    prerequisites = ["T206", "T217", "T264"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T265 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#023-fields-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#023-fields-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#023-fields-a06) of 023-fields at all parameters of the [domain of version 1 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T264."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V1.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U267: T266
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T266 id = "T266"
    order = 300
    prerequisites = ["T206", "T217", "T265"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T266 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#023-fields-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#023-fields-a08) of 023-fields at all parameters of the [domain of version 2 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T265."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V2.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U356: T350
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T350 id = "T350"
    order = 301
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T350 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a02) of 070-division-rings at all parameters of the [domain of version 0 of 070-division-rings](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.DivisionRings.V0.completeReduction`, the conjunction for all 2 rows of the version."

## Milestone v5.700: Compare modules over a fixed ring and under change of rings
Deliverable: The nerve of the ordinary module family agrees with the higher interpretation on linear maps, isomorphisms, pairs (R,M) and the selected maps over ring homomorphisms.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `ModulesR.V2.completeReduction` and `ModulesOverRingsExt.V0.completeReduction`. Check the inverse laws of a module isomorphism and the image of a map over a change of scalars under both projections.
Acceptance: just test-push

### Unit U270: T688
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T688 id = "T688"
    order = 302
    prerequisites = ["T206", "T217", "T208"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T688 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a07) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U271: T689
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T689 id = "T689"
    order = 303
    prerequisites = ["T206", "T217", "T208", "T688"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T689 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a14) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U272: T269
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T269 id = "T269"
    order = 304
    prerequisites = ["T206", "T217", "T208", "T688", "T689"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T269 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a18), [A19](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a19) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0). Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V0.completeReduction`, the conjunction for all 19 rows of the version."

### Unit U273: T270
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T270 id = "T270"
    order = 305
    prerequisites = ["T206", "T217", "T208", "T269"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T270 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A20](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a20), [A21](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a21), [A22](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a22), [A23](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a23), [A24](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a24), [A25](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a25), [A26](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a26), [A27](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a27) of 025-modules-r at all parameters of the [domain of version 1 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1). For the rows A01–A19 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T269. Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence; A27: the powers of modules are compared as functors between nerves; no derived power is stated."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V1.completeReduction`, the conjunction for all 27 rows of the version."

### Unit U274: T271
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T271 id = "T271"
    order = 306
    prerequisites = ["T206", "T217", "T208", "T270"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T271 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A28](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a28), [A29](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a29) of 025-modules-r at all parameters of the [domain of version 2 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2). For the rows A01–A27 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T270. Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence; A27: the powers of modules are compared as functors between nerves; no derived power is stated; A28: Tor and Ext through the chosen resolution, Ext as π₀ of the mapping space (T372); A29: the fibre at a residue field as H₀ of the derived change of rings (T372)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V2.completeReduction`, the conjunction for all 29 rows of the version."

### Unit U275: T272
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T272 id = "T272"
    order = 307
    prerequisites = ["T206", "T217", "T208"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T272 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a06) of 026-modules-total at all parameters of the [domain of version 0 of 026-modules-total](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0). Additional comparisons: A06: the equivalences α and γ of T371 for the termwise extension and a replacement."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesTotal.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U276: T273
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T273 id = "T273"
    order = 308
    prerequisites = ["T206", "T217", "T208", "T272"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T273 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a08) of 026-modules-total at all parameters of the [domain of version 1 of 026-modules-total](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T272. Additional comparisons: A06: the equivalences α and γ of T371 for the termwise extension and a replacement; A07: α and γ for the transpose of a semilinear map, for the identity and for a composite change of rings."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesTotal.V1.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U286: T282
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T282 id = "T282"
    order = 309
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T282 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a06) of 030-core-modules-r at all parameters of the [domain of version 0 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U287: T283
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T283 id = "T283"
    order = 310
    prerequisites = ["T206", "T217", "T282"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T283 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a10) of 030-core-modules-r at all parameters of the [domain of version 1 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T282."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V1.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U288: T284
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T284 id = "T284"
    order = 311
    prerequisites = ["T206", "T217", "T283"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T284 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a12) of 030-core-modules-r at all parameters of the [domain of version 2 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T283."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V2.completeReduction`, the conjunction for all 12 rows of the version."

### Unit U357: T351
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T351 id = "T351"
    order = 312
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T351 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a03) of 071-modules-over-rings-ext at all parameters of the [domain of version 0 of 071-modules-over-rings-ext](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesOverRingsExt.V0.completeReduction`, the conjunction for all 3 rows of the version."

## Milestone v5.701: Follow elements through maps, submodules and quotients
Deliverable: The comparisons preserve squares of linear maps, inclusions, isomorphisms of submodules, quotient projections and transport of module elements.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `ArrowsModulesR.V2.completeReduction` and `ModulePoints.V1.completeReduction`. Apply the two composites in a square of quotients to a point and compare the selected image of a spanning submodule.
Acceptance: just test-push

### Unit U277: T690
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T690 id = "T690"
    order = 313
    prerequisites = ["T206", "T217", "T208"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T690 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a05) of 027-arrows-modules-r at all parameters of the [domain of version 0 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1.lean passes. It contains the conjunction for the 5 rows of the record, without a hypothesis on them."

### Unit U278: T274
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T274 id = "T274"
    order = 314
    prerequisites = ["T206", "T217", "T208", "T690"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T274 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a09) of 027-arrows-modules-r at all parameters of the [domain of version 0 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0). Additional comparisons: A08, A09: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V0.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U279: T275
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T275 id = "T275"
    order = 315
    prerequisites = ["T206", "T217", "T208", "T274"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T275 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a12) of 027-arrows-modules-r at all parameters of the [domain of version 1 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T274. Additional comparisons: A08, A09, A10, A11, A12: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V1.completeReduction`, the conjunction for all 12 rows of the version."

### Unit U280: T276
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T276 id = "T276"
    order = 316
    prerequisites = ["T206", "T217", "T208", "T275"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T276 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A13](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a13) of 027-arrows-modules-r at all parameters of the [domain of version 2 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2). For the rows A01–A12 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T275. Additional comparisons: A08, A09, A10, A11, A12, A13: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V2.completeReduction`, the conjunction for all 13 rows of the version."

### Unit U281: T277
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T277 id = "T277"
    order = 317
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T277 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a06) of 028-subobjects-modules-r at all parameters of the [domain of version 0 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U282: T278
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T278 id = "T278"
    order = 318
    prerequisites = ["T206", "T217", "T277"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T278 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a09) of 028-subobjects-modules-r at all parameters of the [domain of version 1 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T277."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V1.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U283: T279
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T279 id = "T279"
    order = 319
    prerequisites = ["T206", "T217", "T278"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T279 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a10) of 028-subobjects-modules-r at all parameters of the [domain of version 2 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T278."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V2.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U284: T280
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T280 id = "T280"
    order = 320
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T280 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a02) of 029-core-subobjects-modules-r at all parameters of the [domain of version 0 of 029-core-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsModulesR.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U285: T281
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T281 id = "T281"
    order = 321
    prerequisites = ["T206", "T217", "T280"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T281 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a04) of 029-core-subobjects-modules-r at all parameters of the [domain of version 1 of 029-core-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T280."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsModulesR.V1.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U326: T320
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T320 id = "T320"
    order = 322
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T320 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a05) of 048-quotients-modules-r at all parameters of the [domain of version 0 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U327: T321
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T321 id = "T321"
    order = 323
    prerequisites = ["T206", "T217", "T320"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T321 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a08) of 048-quotients-modules-r at all parameters of the [domain of version 1 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T320."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V1.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U328: T322
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T322 id = "T322"
    order = 324
    prerequisites = ["T206", "T217", "T321"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T322 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a09) of 048-quotients-modules-r at all parameters of the [domain of version 2 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T321."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V2.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U329: T323
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T323 id = "T323"
    order = 325
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T323 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a03) of 049-module-points at all parameters of the [domain of version 0 of 049-module-points](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulePoints.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U330: T324
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T324 id = "T324"
    order = 326
    prerequisites = ["T206", "T217", "T323"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T324 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a05) of 049-module-points at all parameters of the [domain of version 1 of 049-module-points](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T323."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulePoints.V1.completeReduction`, the conjunction for all 5 rows of the version."

## Milestone v5.702: Distinguish a chosen module presentation from a module property
Deliverable: The comparisons preserve indexed and finite free covers, bases and coordinates together with their forgetful maps. They also preserve the full subcategories of free, finitely generated, finite-rank, torsion-free and cyclic modules.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `FreeCoverIndexed.V1.completeReduction` and `CyclicModules.V0.completeReduction`. Compare a chosen free cover with a basis at the same index set and check the underlying linear map after forgetting coordinates.
Acceptance: just test-push

### Unit U334: T328
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T328 id = "T328"
    order = 327
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T328 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a07) of 051-free-cover-indexed at all parameters of the [domain of version 0 of 051-free-cover-indexed](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCoverIndexed.V0.completeReduction`, the conjunction for all 7 rows of the version."

### Unit U335: T329
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T329 id = "T329"
    order = 328
    prerequisites = ["T206", "T217", "T328"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T329 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a08) of 051-free-cover-indexed at all parameters of the [domain of version 1 of 051-free-cover-indexed](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T328."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCoverIndexed.V1.completeReduction`, the conjunction for all 8 rows of the version."

### Unit U336: T330
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T330 id = "T330"
    order = 329
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T330 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a04) of 052-free-cover at all parameters of the [domain of version 0 of 052-free-cover](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCover.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U337: T331
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T331 id = "T331"
    order = 330
    prerequisites = ["T206", "T217", "T330"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T331 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a05) of 052-free-cover at all parameters of the [domain of version 1 of 052-free-cover](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T330."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCover.V1.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U338: T332
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T332 id = "T332"
    order = 331
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T332 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a03) of 053-based-module-indexed at all parameters of the [domain of version 0 of 053-based-module-indexed](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BasedModuleIndexed.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U339: T333
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T333 id = "T333"
    order = 332
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T333 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a03) of 054-based-module at all parameters of the [domain of version 0 of 054-based-module](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BasedModule.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U340: T334
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T334 id = "T334"
    order = 333
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T334 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a03) of 055-coord-indexed at all parameters of the [domain of version 0 of 055-coord-indexed](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoordIndexed.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U341: T335
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T335 id = "T335"
    order = 334
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T335 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#056-coord-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#056-coord-a02) of 056-coord at all parameters of the [domain of version 0 of 056-coord](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Coord.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U342: T336
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T336 id = "T336"
    order = 335
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T336 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a02) of 057-free-modules at all parameters of the [domain of version 0 of 057-free-modules](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeModules.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U343: T337
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T337 id = "T337"
    order = 336
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T337 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a02) of 058-finitely-generated-modules at all parameters of the [domain of version 0 of 058-finitely-generated-modules](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FinitelyGeneratedModules.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U344: T338
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T338 id = "T338"
    order = 337
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T338 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a02) of 059-finite-rank-modules at all parameters of the [domain of version 0 of 059-finite-rank-modules](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteRankModules.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U358: T352
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T352 id = "T352"
    order = 338
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T352 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a02) of 072-torsion-free-modules at all parameters of the [domain of version 0 of 072-torsion-free-modules](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.TorsionFreeModules.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U371: T365
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T365 id = "T365"
    order = 339
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T365 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a03) of 085-cyclic-modules at all parameters of the [domain of version 0 of 085-cyclic-modules](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CyclicModules.V0.completeReduction`, the conjunction for all 3 rows of the version."

## Milestone v5.703: Preserve bilinear forms and integral lattice operations under the nerve
Deliverable: The comparisons preserve morphisms of variable and fixed value forms, maps and subobjects of formed modules, and the dual and discriminant constructions on integral lattices.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `BilWform.V1.completeReduction` and `SubobjectsBilinModule.V2.completeReduction`. Compare a restriction before and after change of value, then follow the actual map to the discriminant group.
Acceptance: just test-push

### Unit U289: T285
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T285 id = "T285"
    order = 340
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T285 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a04) of 031-bil-wform at all parameters of the [domain of version 0 of 031-bil-wform](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilWform.V0.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U290: T286
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T286 id = "T286"
    order = 341
    prerequisites = ["T206", "T217", "T285"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T286 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a10) of 031-bil-wform at all parameters of the [domain of version 1 of 031-bil-wform](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T285."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilWform.V1.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U291: T691
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T691 id = "T691"
    order = 342
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T691 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a05) of 032-bilin-module at all parameters of the [domain of version 0 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1.lean passes. It contains the conjunction for the 5 rows of the record, without a hypothesis on them."

### Unit U292: T287
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T287 id = "T287"
    order = 343
    prerequisites = ["T206", "T217", "T691"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T287 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a09) of 032-bilin-module at all parameters of the [domain of version 0 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V0.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U293: T288
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T288 id = "T288"
    order = 344
    prerequisites = ["T206", "T217", "T287"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T288 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a13) of 032-bilin-module at all parameters of the [domain of version 1 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T287."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V1.completeReduction`, the conjunction for all 13 rows of the version."

### Unit U294: T289
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T289 id = "T289"
    order = 345
    prerequisites = ["T206", "T217", "T288"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T289 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A14](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a15) of 032-bilin-module at all parameters of the [domain of version 2 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2). For the rows A01–A13 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T288."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V2.completeReduction`, the conjunction for all 15 rows of the version."

### Unit U295: T290
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T290 id = "T290"
    order = 346
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T290 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a05) of 033-arrows-bilin-module at all parameters of the [domain of version 0 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U296: T291
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T291 id = "T291"
    order = 347
    prerequisites = ["T206", "T217", "T290"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T291 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a10) of 033-arrows-bilin-module at all parameters of the [domain of version 1 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T290."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V1.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U297: T292
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T292 id = "T292"
    order = 348
    prerequisites = ["T206", "T217", "T291"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T292 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a11) of 033-arrows-bilin-module at all parameters of the [domain of version 2 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T291."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V2.completeReduction`, the conjunction for all 11 rows of the version."

### Unit U298: T293
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T293 id = "T293"
    order = 349
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T293 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a03) of 034-integral-lattice at all parameters of the [domain of version 0 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U299: T294
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T294 id = "T294"
    order = 350
    prerequisites = ["T206", "T217", "T293"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T294 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a05) of 034-integral-lattice at all parameters of the [domain of version 1 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T293."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V1.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U300: T295
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T295 id = "T295"
    order = 351
    prerequisites = ["T206", "T217", "T294"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T295 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a10) of 034-integral-lattice at all parameters of the [domain of version 2 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T294."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V2.completeReduction`, the conjunction for all 10 rows of the version."

### Unit U331: T325
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T325 id = "T325"
    order = 352
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T325 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a02) of 050-subobjects-bilin-module at all parameters of the [domain of version 0 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U332: T326
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T326 id = "T326"
    order = 353
    prerequisites = ["T206", "T217", "T325"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T326 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a04) of 050-subobjects-bilin-module at all parameters of the [domain of version 1 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T325."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V1.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U333: T327
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T327 id = "T327"
    order = 354
    prerequisites = ["T206", "T217", "T326"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T327 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a06) of 050-subobjects-bilin-module at all parameters of the [domain of version 2 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T326."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V2.completeReduction`, the conjunction for all 6 rows of the version."

## Milestone v5.704: Compare algebra structures on modules
Deliverable: The ordinary and higher interpretations preserve algebras over a commutative ring, associative unital multiplication, bimodule actions, comultiplication and the Hopf antipode.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `Algebras.V1.completeReduction` and `Bimodules.V0.completeReduction`. Check the two commuting actions of a bimodule and the multiplication and comultiplication squares of a bialgebra map.
Acceptance: just test-push

### Unit U301: T296
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T296 id = "T296"
    order = 355
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T296 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a05) of 035-algebras at all parameters of the [domain of version 0 of 035-algebras](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Algebras.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U302: T297
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T297 id = "T297"
    order = 356
    prerequisites = ["T206", "T217", "T296"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T297 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a09) of 035-algebras at all parameters of the [domain of version 1 of 035-algebras](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T296."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Algebras.V1.completeReduction`, the conjunction for all 9 rows of the version."

### Unit U361: T355
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T355 id = "T355"
    order = 357
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T355 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a05) of 075-associative-unital-algebras at all parameters of the [domain of version 0 of 075-associative-unital-algebras](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AssociativeUnitalAlgebras.V0.completeReduction`, the conjunction for all 5 rows of the version."

### Unit U362: T356
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T356 id = "T356"
    order = 358
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T356 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a03) of 076-bialgebras-and-hopf-algebras at all parameters of the [domain of version 0 of 076-bialgebras-and-hopf-algebras](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BialgebrasAndHopfAlgebras.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U363: T357
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T357 id = "T357"
    order = 359
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T357 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a03) of 077-bimodules at all parameters of the [domain of version 0 of 077-bimodules](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Bimodules.V0.completeReduction`, the conjunction for all 3 rows of the version."

## Milestone v5.705: Compare ideals and affine schemes over a base
Deliverable: The comparisons preserve inclusions of ideals, contravariance of Spec and the structure morphisms of schemes over a ring.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `IdealsR.V1.completeReduction` and `SchemesOverRing.V1.completeReduction`. Follow a ring homomorphism through Spec, check the direction of the map and compare its triangle over the base.
Acceptance: just test-push

### Unit U323: T692
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T692 id = "T692"
    order = 360
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T692 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a07) of 047-ideals-r at all parameters of the [domain of version 0 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them."

### Unit U324: T318
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T318 id = "T318"
    order = 361
    prerequisites = ["T206", "T217", "T692"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T318 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a13) of 047-ideals-r at all parameters of the [domain of version 0 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IdealsR.V0.completeReduction`, the conjunction for all 13 rows of the version."

### Unit U325: T319
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T319 id = "T319"
    order = 362
    prerequisites = ["T206", "T217", "T318"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T319 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A14](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a18) of 047-ideals-r at all parameters of the [domain of version 1 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1). For the rows A01–A13 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T318."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IdealsR.V1.completeReduction`, the conjunction for all 18 rows of the version."

### Unit U303: T298
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T298 id = "T298"
    order = 363
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T298 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a02) of 036-schemes at all parameters of the [domain of version 0 of 036-schemes](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Schemes.V0.completeReduction`, the conjunction for all 2 rows of the version."

### Unit U304: T299
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T299 id = "T299"
    order = 364
    prerequisites = ["T206", "T217", "T298"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T299 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a04) of 036-schemes at all parameters of the [domain of version 1 of 036-schemes](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T298."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Schemes.V1.completeReduction`, the conjunction for all 4 rows of the version."

### Unit U305: T300
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T300 id = "T300"
    order = 365
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T300 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a03) of 037-schemes-over-ring at all parameters of the [domain of version 0 of 037-schemes-over-ring](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SchemesOverRing.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U306: T301
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1.lean, LeanCategories/All.lean
Budget: 1h
Agent: weaker
- [ ] T301 id = "T301"
    order = 366
    prerequisites = ["T206", "T217", "T300"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T301 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a05) of 037-schemes-over-ring at all parameters of the [domain of version 1 of 037-schemes-over-ring](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T300."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SchemesOverRing.V1.completeReduction`, the conjunction for all 5 rows of the version."

## Milestone v5.706: Preserve topological structure and continuous maps
Deliverable: The ordinary and higher interpretations agree on open sets and continuous maps, metric spaces and Hausdorff topological commutative monoids.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `TopologicalSpaces.V0.completeReduction` and `HausdorffTopologicalCommutativeMonoids.V0.completeReduction`. Compare the selected distance on a finite space and the underlying topological monoid of power series with its t-adic topology.
Acceptance: just test-push

### Unit U368: T362
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T362 id = "T362"
    order = 367
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T362 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a03) of 082-topological-spaces at all parameters of the [domain of version 0 of 082-topological-spaces](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.TopologicalSpaces.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U369: T363
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T363 id = "T363"
    order = 368
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T363 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a06) of 083-metric-spaces at all parameters of the [domain of version 0 of 083-metric-spaces](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MetricSpaces.V0.completeReduction`, the conjunction for all 6 rows of the version."

### Unit U307: T302
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T302 id = "T302"
    order = 369
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T302 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a04) of 038-hausdorff-topological-commutative-monoids at all parameters of the [domain of version 0 of 038-hausdorff-topological-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.HausdorffTopologicalCommutativeMonoids.V0.completeReduction`, the conjunction for all 4 rows of the version."

## Milestone v5.707: Compare graded, filtered and differential module structures
Deliverable: The comparisons retain the components of graded maps, filtration inclusions, parity and the chain map equation on complexes.
Inspect: Check every version’s `completeReduction` in `Catalogue/Higher/Checks/Instances/`, including `GradedModules.V0.completeReduction` and `ComplexesModules.V0.completeReduction`. Compare parity coarsening of a grading and the two composites of a chain map with the differentials.
Acceptance: just test-push

### Unit U364: T358
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T358 id = "T358"
    order = 370
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T358 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a03) of 078-graded-modules at all parameters of the [domain of version 0 of 078-graded-modules](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GradedModules.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U365: T359
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T359 id = "T359"
    order = 371
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T359 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a03) of 079-filtered-modules at all parameters of the [domain of version 0 of 079-filtered-modules](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FilteredModules.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U366: T360
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T360 id = "T360"
    order = 372
    prerequisites = ["T206", "T217"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T360 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a03) of 080-super-modules at all parameters of the [domain of version 0 of 080-super-modules](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0)."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SuperModules.V0.completeReduction`, the conjunction for all 3 rows of the version."

### Unit U367: T361
Paths: LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0Statements.lean, LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T361 id = "T361"
    order = 373
    prerequisites = ["T206", "T217", "T208"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T361 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a03) of 081-complexes-modules at all parameters of the [domain of version 0 of 081-complexes-modules](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0). Additional comparisons: A01: the comparisons of terms, differentials, shift and finite sums; A02: cycles, boundaries, homology as quotient, χ of T370, and α, γ of T371 after a change of rings; A03: β of T372 for the total complex with signs, κ of T370 for cones, the augmentation and the two examples of T208."
    acceptance = "just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ComplexesModules.V0.completeReduction`, the conjunction for all 3 rows of the version."

## Milestone v5.514: Prove the nerve comparison for every composite expression
Deliverable: `CasCatalogue.HigherChecks.H207.compositionalAdequacy` supplies every primitive comparison from the 149 versions and the classifiers. The resulting theorem applies to a composite of registered operations in a separate client.
Inspect: Check `CasCatalogue.HigherChecks.fullFR012Publication` and the export for every higher declaration. In `Integration/RegistryConsumer` run `lake lean HigherInterface.lean` on the comparison for modules followed by sets.
Acceptance: just test-ci

### Unit U375: T207
Paths: LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T207 id = "T207"
    order = 374
    prerequisites = ["T205", "T206", "T208", "T217", "T220", "T221", "T222", "T223", "T224", "T225", "T226", "T227", "T228", "T229", "T230", "T231", "T232", "T233", "T234", "T235", "T236", "T237", "T238", "T239", "T240", "T241", "T242", "T243", "T244", "T245", "T246", "T247", "T248", "T249", "T250", "T251", "T252", "T253", "T254", "T255", "T256", "T257", "T258", "T259", "T260", "T261", "T262", "T263", "T264", "T265", "T266", "T267", "T268", "T269", "T270", "T271", "T272", "T273", "T274", "T275", "T276", "T277", "T278", "T279", "T280", "T281", "T282", "T283", "T284", "T285", "T286", "T287", "T288", "T289", "T290", "T291", "T292", "T293", "T294", "T295", "T296", "T297", "T298", "T299", "T300", "T301", "T302", "T303", "T304", "T305", "T306", "T307", "T308", "T309", "T310", "T311", "T312", "T313", "T314", "T315", "T316", "T317", "T318", "T319", "T320", "T321", "T322", "T323", "T324", "T325", "T326", "T327", "T328", "T329", "T330", "T331", "T332", "T333", "T334", "T335", "T336", "T337", "T338", "T339", "T340", "T341", "T342", "T343", "T344", "T345", "T346", "T347", "T348", "T349", "T350", "T351", "T352", "T353", "T354", "T355", "T356", "T357", "T358", "T359", "T360", "T361", "T362", "T363", "T364", "T365", "T366", "T367", "T368"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T207 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.H207.compositionalAdequacy`: the generic theorem T217, the comparisons of the 149 versions and the classifiers of T205 give the comparison of every composed expression over the declared rows. Section [higher-obligations.md](higher-obligations.md#h207--compositional-adequacy-of-declared-reductions) (H207)."
    acceptance = "just test-file on ReductionAdequacy.lean passes; every comparison of a primitive that T217 has as a hypothesis is replaced by a theorem of T220 to T368 or T205."

### Unit U376: T209
Paths: LeanCategories/Catalogue/Higher/Checks/Release.lean, LeanCategories/All.lean, Integration/RegistryConsumer/HigherInterface.lean
Budget: 3h
Agent: frontier
- [ ] T209 id = "T209"
    order = 375
    prerequisites = ["T204", "T205", "T206", "T207", "T208"]
    requirements = ["FR-009", "FR-012"]
    evidence = {"pending": "the commit that implements T209 and the passing recipes of its acceptance"}
    goals = []
    description = "State and prove `CasCatalogue.HigherChecks.fullFR012Publication`, the conjunction of T204 to T208, and register every declaration of the higher interface in the export. Use it from the package `Integration/RegistryConsumer`: compose a comparison of modules with one of sets."
    acceptance = "just test-ci passes; lake lean HigherInterface.lean in Integration/RegistryConsumer passes; the export has every exported declaration of `LeanCategories/Catalogue/Higher/` once."

<!-- itree-task-document:v1:end -->
