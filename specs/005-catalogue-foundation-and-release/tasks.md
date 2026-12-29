<!-- GENERATED FROM plan.json — DO NOT EDIT -->

# Tasks for classifier foundation, proof-carrying registry and catalogue release (dzackgarza/lean-categories#30)

- **Feature:** `005-catalogue-foundation-and-release`
- **Workflow:** `owner-sdd`

## Milestone v0.2: Classifiers of properties, structures and operations
- **Deliverable:** classifiers with their fibres, reindexing with its four laws, operation and extension classifiers, and the refusal of duplicate classifiers
- **Inspect:** `open LeanCategories/CategoryTheory/OneCat/ClassifierTests.lean, ReindexTests.lean and OperationClassifierTests.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 19h

### U01 (T001) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/OneCat/Universes.lean`, `LeanCategories/CategoryTheory/OneCat/Classifier.lean`, `LeanCategories/CategoryTheory/OneCat/ClassifierTests.lean`
- [x] T001 Give the classifier an interface over an ambient model, with the strict 2-category of Mathlib categories as its realization; make `PropertyClassifier` the case that is full, faithful and replete, and prove that `Classifier.ofProperty P` is one; state property, structure and stuff as cumulative classes of the classifying fibre (decisions D1, D2).
  - Acceptance: In ClassifierTests.lean: the commutativity classifier of magmas is a property classifier; the forgetful functor of unital magmas with inverse is faithful and not full.

### U02 (T002) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/OneCat/Reindex.lean`, `LeanCategories/CategoryTheory/OneCat/CategoricalPullback.lean`, `LeanCategories/CategoryTheory/OneCat/ReindexTests.lean`
- [x] T002 Prove the universal property of `reindex` from `CategoricalPullback.functorEquiv`, the identity and composition equivalences as theorems, and pasting of pullbacks; add `ClassifierSquare` with its 2-cell and its composition. *(after: T001)*
  - Acceptance: In ReindexTests.lean: reindexing commutativity of magmas along groups gives commutative groups by a proved equivalence; the 2-cell of a composite square is the pasting of the two 2-cells.

### U03 (T003) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/OneCat/OperationClassifier.lean`, `LeanCategories/CategoryTheory/OneCat/DiagramExtension.lean`, `LeanCategories/CategoryTheory/OneCat/OperadicMatching.lean`, `LeanCategories/CategoryTheory/OneCat/OperationClassifierTests.lean`
- [x] T003 Declare the arrow and diagram objects, the classifier of n-ary operations Op_n(C), the classifier of extensions of a diagram along a boundary, and the matching condition of operads with the A∞ case, instantiated by associativity and its pentagon (decision D4). *(after: T002)*
  - Acceptance: In OperationClassifierTests.lean: Op_2(Set) is equivalent to MagmaCat; the associativity extension classifier over it is equivalent to Semigrp.

### U04 (T004) — 4h [standard]
Paths: `LeanCategories/Algebra/Concrete/Magmas.lean`, `LeanCategories/CategoryTheory/OneCat/Classifier.lean`, `LeanCategories/Algebra/Concrete/GroundingTests.lean`
- [x] T004 Prove that the E₁-algebras in sets are the monoids, and the pseudomonoid case with strong monoidal 1-morphisms; prove the role components equivalent to `MagmaCat`; build the pullback of two operations over sets and rings as its iterated refinement; host the inverse classifier on monoids and prove groups → monoids fully faithful (decisions D3, D5). *(after: T003)*
  - Acceptance: In GroundingTests.lean: both equivalences elaborate; an involutive unary operation on a monoid that is not an inverse is refused as a group.

### U05 (T005) — 3h [standard]
Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`
- [x] T005 Refuse a second classifier row with the same classifier and host; record the fourteen collisions of issue #30 as fixtures; define the classifiers of lattices as partial orders from their operations. *(after: T004)*
  - Acceptance: In LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean: each fixture registers once and its second spelling is an alias; a duplicate is refused.

## Milestone v2.8: Every row carries its meaning and is checked at registration
- **Deliverable:** a generic evaluator, a denotation in every category and functor row, normal forms with certificates and refusals of ill-typed rows
- **Inspect:** `open LeanCategories/Catalogue/Registry/InterpretationTests.lean and SnapshotTests.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 33h

### U06 (T006) — 4h [standard]
Paths: `LeanCategories/Catalogue/Syntax.lean`, `LeanCategories/Catalogue/Interpretation.lean`, `LeanCategories/Catalogue/Realization.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T006 Write one evaluator for the expression language of categories and functors, defined by recursion on the expression, with no case for a particular identifier. A constructor expression evaluates by the declaration of its constructor. Two endpoints are compared by an equivalence, not by equality of names. *(after: T005)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the expression of the category of graded finite rings evaluates; grep finds no literal row identifier in Interpretation.lean; an expression with an unregistered constructor is refused with its name.

### U07 (T600) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T600 Add the field `denotation` to every category and functor row (`data-model.md`): the category C, the expression e and the equivalence of the value of e with C. Fill it for the category rows. *(after: T006)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean one theorem quantifies over the category rows of the snapshot: each evaluates and its equivalence elaborates. A row with the expression of another category is refused.

### U08 (T601) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/**`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T601 Fill `denotation` for the functor rows: the value of the expression between the denotations of the endpoints, with a natural isomorphism to the declared functor. *(after: T600)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean one theorem quantifies over the functor rows of the snapshot; the functor from groups to monoids evaluates with the identity as comparison; a row with exchanged endpoints is refused.

### U09 (T007) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Syntax.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T007 Write `canonicalize`: it returns a normal form with the certificate of the rewriting on the fragment where termination and confluence are proved, and otherwise returns the expression unchanged with the reason. A chosen host is an initial object of the diagram of candidates, or a named section. *(after: T600)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the two bracketings of a composite of three functors have one normal form with certificates; an expression outside the fragment is returned unchanged.

### U10 (T602) — 2h [standard]
Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T602 Refuse a cycle of aliases and a reference to a row that does not exist at registration. A structural projection that meets such a reference ends there. *(after: T007)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean: a cycle of two aliases is refused and named; a dangling reference is refused at registration; a projection through it returns no functor.

### U11 (T008) — 4h [standard]
Paths: `LeanCategories/Catalogue/Syntax.lean`, `LeanCategories/Catalogue/Interpretation.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T008 Add the expressions for natural transformations, diagrams, fillers and equivalences (constructors of `CategoryExpr` in `data-model.md`) with their evaluation in a realization. *(after: T006)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the pentagon of T003 is a filler expression that evaluates; a filler with a boundary that does not match is refused.

### U12 (T603) — 3h [standard]
Paths: `LeanCategories/Catalogue/Syntax.lean`, `LeanCategories/Catalogue/Interpretation.lean`, `LeanCategories/Catalogue/Registry/InterpretationTests.lean`
- [ ] T603 Add the expression for algebras over an operad with its evaluation in a realization. *(after: T008)*
  - Acceptance: In LeanCategories/Catalogue/Registry/InterpretationTests.lean: the algebras over the associative operad in sets evaluate to a category equivalent to monoids, by the equivalence of T004.

### U13 (T009) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/SnapshotTests.lean`
- [ ] T009 Validate at registration: the declaration exists, the host, the parameters of a family with their variance, the endpoints of a functor, the transport policy and the aliases. Each failure is one error with the row and the field. *(after: T601, T602)*
  - Acceptance: In LeanCategories/Catalogue/Registry/SnapshotTests.lean: one refused row for each of the six conditions, with its message.

### U14 (T604) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Snapshot.lean`, `LeanCategories/Catalogue/Semantics/Algebra/**`, `LeanCategories/Catalogue/Registry/SnapshotTests.lean`
- [ ] T604 Record the total category and the leg of each classifier row (`ClassifierEntry.total`, `.leg`) and put the equivalences between presentations in the snapshot. Register `clf.division` by reindexing along the functor from rings to sets with two operations, with the two projections to the operations. *(after: T009)*
  - Acceptance: In LeanCategories/Catalogue/Registry/SnapshotTests.lean: the pullback that defines the category of commutative rings is built again from the fields of the snapshot alone; a classifier row without a leg is refused; the fibre of clf.division over ℚ is inhabited and over ℤ empty.

## Milestone v2.9: Constructors, families, operations and methods are typed
- **Deliverable:** typed constructors, families with a variance, one cardinality and methods that are composites of registered functors
- **Inspect:** `open LeanCategories/Catalogue/Registry/ConstructorTests.lean, LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean and LeanCategories/Catalogue/Semantics/OperationTests.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 31h

### U15 (T010) — 4h [standard]
Paths: `LeanCategories/Catalogue/Constructors.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/ConstructorTests.lean`
- [ ] T010 Give every constructor its typed declaration (`ConstructorEntry.parameters`, `.hypotheses`, `.onMorphisms`, `.evaluator`). Write subobjects of sets, slices, coslices, arrow categories and categories of elements as values of generic constructors. The automorphism group of an object is a value of an assignment and not a constructed category. The roles of constructors are those of lean-categories 001 T035. *(after: T009)*
  - Acceptance: In LeanCategories/Catalogue/Registry/ConstructorTests.lean: each of the five examples elaborates through its generic constructor, and its exported row gives the same category; the coslice of the category of categories under the point is a different category from the category of categories.

### U16 (T605) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/TwoSubsets.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Registry/ConstructorTests.lean`
- [ ] T605 Register the functor (A, B) ↦ B^A, contravariant in A and covariant in B, with (u, v) acting by f ↦ v ∘ f ∘ u, and the naturality of evaluation; the naturality of the singleton map X → P(X) for direct images; and for n ∈ ℕ the functor A ↦ {S ⊆ A : |S| = n} on sets with injections, with its natural inclusion into the power set. At n = 2, restricted to bijections, it is the existing functor of two-element subsets. Source: Mathlib `Set.powersetCard.map`. *(after: T010)*
  - Acceptance: In LeanCategories/Catalogue/Registry/ConstructorTests.lean: for u : Fin 1 → Fin 2 with value 1 and v the transposition of Fin 2, the identity goes to the map with value 0; Fin 3 has 3 subsets with 2 elements; the map Fin 2 → Fin 1 is refused by the subset functor, for n = 0 as well.

### U17 (T011) — 4h [standard]
Paths: `LeanCategories/Catalogue/FamilyFibration.lean`, `LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean`
- [ ] T011 Declare the families of left modules, right modules, bimodules, graded modules and vector spaces as Grothendieck constructions over their parameter categories, with typed parameters and variance (`CategoryFamilyEntry.base`, `.variance`, `.fibration`). Modules(R) means left modules. Bimodules(R, S) has commuting left R-action and right S-action (decisions D6, D7). *(after: T010)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean: VectorSpaces(ℂ) and Bimodules(ℂ, ℂ) are different applications; ℂ with z acting on the right by its conjugate is a bimodule and is not in the image of the vector spaces; VectorSpaces(ℚ) maps to the left modules over ℚ.

### U18 (T606) — 4h [standard]
Paths: `LeanCategories/Catalogue/FamilyFibration.lean`, `LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean`
- [ ] T606 Declare the families of two-sided ideals of algebras and rings and of ideals of commutative rings, the equivalence of left R-modules with Bimodules(R, ℤ), and the change of scalars of bimodules in each of the two rings. *(after: T011)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Modules/FamilyTests.lean: ℤ² with its left ℤ-action is recovered from its bimodule; the two actions of M₂(ℚ) on itself commute and give a bimodule; the left ideal of matrices with second column 0 in M₂(ℚ) is refused as a two-sided ideal.

### U19 (T012) — 3h [standard]
Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/ConstructorTests.lean`
- [ ] T012 Resolve a composed or refined name at its exact host category. No code splits a name at its dots. The five names of issue #54 (Cellular, Stratified, Supercocommutative, Supercommutative, WellGenerated) resolve or are refused with the declaration that is missing. *(after: T011)*
  - Acceptance: In LeanCategories/Catalogue/Registry/ConstructorTests.lean: finite-dimensional vector spaces over K resolve to the finite-rank classifier on VectorSpaces(K); the same classifier at the host Modules(ℤ) is refused; each of the five names has its fixed result.

### U20 (T013) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean`, `LeanCategories/Catalogue/Semantics/OperationTests.lean`
- [ ] T013 Register the one cardinality |X| on the core of sets with its restriction to finite sets, and use it on other categories through their functors to sets. Register the index of a monomorphism of groups or modules as the cardinal of its set of cosets. *(after: T009)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/OperationTests.lean: |(ℤ/2)⁴| = 16 through the functor from modules to sets; the index of 2ℤ in ℤ is 2 and of 0 in ℤ is ℵ₀; the registry has one cardinality row.

### U21 (T607) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Catalogue/Magmas.lean`, `LeanCategories/Catalogue/Semantics/OperationTests.lean`
- [ ] T607 Register the set of isomorphisms X → Y with its left action of Aut(Y) and right action of Aut(X), and the two transporters σ⁻¹ ∘ τ ∈ Aut(X) and τ ∘ σ⁻¹ ∈ Aut(Y). Register commutativity as a predicate on the core of magmas; abelian groups are its restriction along the functor from groups to magmas. *(after: T013)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/OperationTests.lean: σ ∘ (σ⁻¹ ∘ τ) = τ and (τ ∘ σ⁻¹) ∘ σ = τ for all σ, τ; Fin 3 → Fin 3 has 6 isomorphisms; commutativity of the addition and of the multiplication of a ring are two rows, and for the 2 × 2 matrices over ℚ the first holds and the second does not.

### U22 (T014) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/OperationTests.lean`
- [ ] T014 A method row names a functor or a composite of registered functors in normal form (`MethodEntry.semantic`). A row that does not typecheck is refused. A method is inherited along structural functors only. Two composites to the same method are identified only by registered cells, and the row lists these cells (decisions D8, D9). *(after: T607, T012)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/OperationTests.lean: the free functor from sets to commutative rings gives no method factor to a set; two composites related by a registered cell list that cell; two composites without a cell are reported as different.

## Milestone v2.25: Adjunctions, localizations, free algebras and two worked examples
- **Deliverable:** the standard vocabulary of adjunctions with its laws, free constructions and two examples that use registered rows only
- **Inspect:** `open LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean and LeanCategories/Catalogue/Semantics/VerticalSliceTests.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 40h

### U23 (T015) — 4h [standard]
Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T015 Register an adjunction with its unit, its counit and the two triangle identities (`AdjunctionEntry.unit`, `.counit`, `.triangles`). Register free objects as initial objects of comma categories. Sources: Mathlib `CategoryTheory.Adjunction`, `CategoryTheory.StructuredArrow`. *(after: T014)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the adjunction of free modules and underlying sets satisfies its triangle identities; the free module on Fin 2 with its map from Fin 2 is initial in its comma category; a row without a triangle identity is refused.

### U24 (T608) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T608 Register the factorization of a functor through its essential image, restriction and corestriction of a functor to full subcategories, and mates of natural transformations. Sources: Mathlib `CategoryTheory.Functor.toEssImage`, `CategoryTheory.mateEquiv`, `CategoryTheory.conjugateEquiv`. *(after: T015)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the essential image of a fully faithful functor is replete and the functor onto it is an equivalence; the mate of the mate of a transformation is the transformation.

### U25 (T609) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/Adjunctions.lean`, `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T609 Register for a ring map R → S the two adjunctions S ⊗_R − ⊣ Res ⊣ Hom_R(S, −) on left modules, with the action (s·f)(t) = f(ts) on Hom_R(S, M), the two natural bijections and the triangle identities. Sources: Mathlib `ModuleCat.extendRestrictScalarsAdj`, `ModuleCat.restrictCoextendScalarsAdj`. Right modules use the opposite rings. *(after: T015, T011)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean for ℤ → ℤ/2: S ⊗ ℤ = ℤ/2; Hom_ℤ(ℤ/2, ℤ) = 0 and Hom_ℤ(ℤ/2, ℤ/4) has 2 elements; both triangle identities hold for every R → S.

### U26 (T016) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/Localizations.lean`, `LeanCategories/CategoryTheory/Sites/**`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T016 Register reflective and coreflective localizations with the recognition of a local object by its unit (`ReflectiveLocalizationEntry.recognition`), and sheafification as the reflective localization of presheaves. Sources: Mathlib `CategoryTheory.Reflective`, `CategoryTheory.sheafificationAdjunction`, `CategoryTheory.presheafToSheaf`. *(after: T015)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: a presheaf is a sheaf exactly when the unit at it is an isomorphism; abelian groups are reflective in groups, and the unit at a group with 6 elements that is not abelian is not an isomorphism.

### U27 (T610) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/Localizations.lean`, `LeanCategories/CategoryTheory/Sites/**`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T610 Register stackification of a category fibred in groupoids over a site as the localization of [FOUNDATIONS.md](../../FOUNDATIONS.md), Theorem 31.5, with its unit and the recognition of stacks by the unit. *(after: T016)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: a fibred category in groupoids is a stack exactly when its unit is an equivalence on every fibre; for a sheaf of sets with only identity arrows the unit is an equivalence.

### U28 (T017) — 4h [standard]
Paths: `LeanCategories/Algebra/FreeAlgebras.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T017 Register the free monoid, group, abelian group and module on a set, the tensor algebra and the symmetric algebra of a module, the free associative and the free commutative algebra on a set, and the free algebra over an operad, each with its adjunction. Sources: Mathlib `FreeMonoid`, `FreeGroup`, `FreeAbelianGroup`, `TensorAlgebra`, `SymmetricAlgebra`, `FreeAlgebra`. *(after: T015)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: the words of length 2 on two letters are 4 in the free monoid; xy ≠ yx in the free associative algebra on {x, y} and xy = yx in the free commutative one; each adjunction is an AdjunctionEntry.

### U29 (T611) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T611 Register the monoid algebra functor M ↦ R[M] with Δ[m] = [m] ⊗ [m] and ε[m] = 1, the antipode [g] ↦ [g⁻¹] for a group, the functor of group-like elements and the adjunction between the two. Prove that over a ring R without idempotents other than 0 and 1 the bialgebras R[M] are those that the counit identifies. Sources: Mathlib `MonoidAlgebra`, `IsGroupLikeElem`, `GroupLike`. *(after: T017)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: ℚ[ℤ/2] with its coalgebra structure is recognized, and its group-like elements are [0] and [1]; [0] + [1] is not group-like; the statement that a basis exists is refused as definition of a monoid algebra; over ℚ × ℚ the element (1, 0)[0] + (0, 1)[1] is group-like and is no [m].

### U30 (T612) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Vocabulary/FreeAlgebras.lean`, `LeanCategories/Modules/DividedPowers/**`, `LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean`
- [ ] T612 Register tensor, symmetric, exterior and divided powers as functors on modules through the graded parts of their algebras, with γ_n(x + y) = Σ γ_i(x) γ_{n−i}(y), γ_n(ax) = aⁿ γ_n(x), γ_i(x) γ_j(x) = C(i + j, i) γ_{i+j}(x). Prove the comparison of the n-th divided power of a finite free module with the invariant tensors. Register the free module functor as strong symmetric monoidal from sets with products. Sources: Mathlib `ExteriorAlgebra`, `DividedPowerAlgebra`. *(after: T017)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/Vocabulary/VocabularyTests.lean: for ℤ² the ranks of tensor, symmetric, exterior and divided square are 4, 3, 1, 3; γ₁(x)² = 2γ₂(x); the map 3 on ℤ acts on γ₂ by 9; the free module on Fin 2 × Fin 3 is the tensor product, of rank 6.

### U31 (T018) — 1h [open-standard]
Paths: `FOUNDATIONS.md`
- [x] T018 Move the amendments of FOUNDATIONS.md to their places. Agent: open-standard. Move the content of Amendments 18.1 to 18.6 of the first addendum of `FOUNDATIONS.md` to the places that they name and delete the list of amendments; the mathematics does not change. 18.1 goes to "Reference conventions", 18.2 to Definition 13.4 and Remark 13.7, 18.3 to Definition 13.9, 18.4 to Theorem 30.4, and 18.5 and 18.6 become Conventions 17.5 and 17.6 of the addendum. In §13 replace the sentence on issue #62 by the statement that `AugmentedGradedObject` of `LeanCategories/Modules/AugmentedObjects.lean` is the general category and that T613 gives the functors into it. Old and new text are given in full. Full text: [records/units/T018.md](records/units/T018.md).
  - Acceptance: The first check command of the record prints `accepted: FOUNDATIONS.md`; the second one finds no Amendment 18. and no unresolved cross-reference in FOUNDATIONS.md; `just test-commit` passes.

### U32 (T613) — 4h [standard]
Paths: `LeanCategories/Modules/TruncatedResolutions.lean`, `LeanCategories/Modules/AugmentedObjects.lean`, `LeanCategories/Modules/AugmentedObjectsTests.lean`
- [ ] T613 Define the functors from the free covers, the based modules and the coordinates of `LeanCategories/Modules/TruncatedResolutions.lean` to `AugmentedGradedObject (ModuleCat R)`: an augmentation P → M goes to the object `oneTerm` with P in degree 0. Restrict it to `IsFreeCover` for free covers and to `IsFraming` for based modules; coordinates go through the inverse isomorphism. Each composite with `pointFunctor` is the forgetful functor to modules. *(after: T018)*
  - Acceptance: In LeanCategories/Modules/AugmentedObjectsTests.lean: the cover ℤ → ℤ/2 goes to intCover and is not a framing; the identity of ℤ goes to intFraming; the three natural isomorphisms with the forgetful functors have identity components.

### U33 (T019) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/VerticalSliceTests.lean`
- [ ] T019 Write two worked examples through registered rows only. M = (ℤ/2)² with the form of matrix (0, 1; 1, 0) in the standard basis: number of elements, numbering, element at a position, determinant, radical, isotropic vectors. The lattice A₂ with Gram matrix G = (2, −1; −1, 2): determinant and discriminant group; the matrix PᵀGP for P = (1, 1; 0, 1). *(after: T013)*
  - Acceptance: In LeanCategories/Catalogue/Semantics/VerticalSliceTests.lean: |M| = 4; every position 0 to 3 gives one element and the numbering returns the position; the determinant is 1 in ℤ/2 and the radical is 0; the isotropic vectors, b(v, v) = 0, are all 4 vectors; det G = 3 and the discriminant group has 3 elements; PᵀGP = (2, 1; 1, 2) is isometric to G and not equal to it.

## Milestone v2.26: Predicates on finite sets
- **Deliverable:** the interface of subsets given by predicates, with its data, its maps and its laws, applied from a separate package
- **Inspect:** `open LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Release.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 11h

### U34 (T195) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Constructors.lean`
- [ ] T195 For a set X and A ⊆ X give the subtype {x : x ∈ A} with its inclusion. Give the core of sets, the category of monomorphisms with commuting squares and its core, and the two categories of elements of the functors X ↦ (predicates on X) and X ↦ (predicates on subsets of X). A square of the core consists of isomorphisms of the domains and of the ambient sets. Prove `inputValues`: all types and projections. *(after: T010)*
  - Acceptance: just test-file on Constructors.lean passes. For X = Fin 3 and A = {0, 2} the subtype has 2 elements; the empty subset is included; a map that is not injective is refused as an object of the category of monomorphisms.

### U35 (T196) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Actions.lean`
- [ ] T196 Give the operations. whole(X) = id_X, domain(i : E → X) = E. For an isomorphism b : X → Y a predicate p goes to p ∘ b⁻¹, and a predicate P on subsets goes to A ↦ P(b⁻¹[A]). Contains(i) is x ↦ (x ∈ range i) and Equals(i) is A ↦ (A = range i). Use the theorem `member_extent_contains`. Prove `lawfulActions`: identities, composites and naturality. *(after: T195)*
  - Acceptance: just test-file on Actions.lean passes. For the transposition b of Fin 2 and p(x) = (x = 0) the transported predicate is x = 1; the composite of two transports is the transport of the composite.

### U36 (T197) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Release.lean`, `Integration/RegistryConsumer/**`
- [ ] T197 Prove for all sets: predicates are equal when they agree at all elements; b[range i] = range j for a square of the core with ambient part b; Contains and Equals are natural; a map h : Z → X with h(z) ∈ A for all z factors uniquely through the inclusion of A. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`. *(after: T196)*
  - Acceptance: just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes. The subsets {0} and {1} of Fin 2 are isomorphic as monomorphisms over the transposition and are different subsets; a square that does not commute is refused.

## Milestone v2.27: Finite folds and greatest common divisors
- **Deliverable:** the interfaces of finite sums and products and of normalized divisibility, with their data, their maps and their laws, applied from a separate package
- **Inspect:** `open the two files Release.lean below LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ (SelectedFiniteFolds, SelectedNormalizedDivisibility)`
- **Acceptance:** `just test-ci`
- **Budget:** 25h

### U37 (T198) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Constructors.lean`
- [ ] T198 For a finite set X with m : X × X → X and e : 1 → X that satisfy associativity and the two unit laws give the monoid on X with exactly these operations, and the additive form. A function f is a morphism exactly when f(m(x, y)) = m′(f x, f y) and f(e) = e′. Give the inputs of folds: lists, finite subsets, and multisets with their set of occurrences {(x, i) : i < count(x)}. Prove `inputValues`. *(after: T195)*
  - Acceptance: just test-file on Constructors.lean passes. The table of ℤ/3 is accepted; the table x − y on ℤ/3 is refused, because (0 − 0) − 1 = 2 and 0 − (0 − 1) = 1; the multiset {a, a, b} has 3 occurrences.

### U38 (T199) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Actions.lean`
- [ ] T199 Give the operations for every monoid M: fold([]) = 1 and fold(a :: l) = a · fold(l); aⁿ with a⁰ = 1 and aⁿ⁺¹ = aⁿ · a; the additive forms; for a commutative monoid Y and f : X → Y the sum and the product over a finite subset and over a multiset with multiplicities. Prove `lawfulActions`. *(after: T198)*
  - Acceptance: just test-file on Actions.lean passes. In (ℕ, +) the fold of [2, 3, 5] is 10; the product of the multiset {2, 2, 3} is 12 and of the subset {2, 3} is 6; the empty sum is 0 and the empty product 1.

### U39 (T200) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Release.lean`, `Integration/RegistryConsumer/**`
- [ ] T200 Prove fold(l ++ k) = fold(l) · fold(k) for every monoid; every morphism of monoids preserves folds and powers; the unordered folds of a commutative monoid do not change under a bijection of the index set. A monoid that is not commutative has no unordered fold. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`. *(after: T199)*
  - Acceptance: just test-file on Release.lean and the consumer pass. In the monoid of maps Fin 2 → Fin 2 with t the transposition and c the constant 0: (t ∘ c)(0) = 1 and (c ∘ t)(0) = 0, so the folds of [t, c] and [c, t] differ; the unordered fold of this monoid is refused.

### U40 (T201) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Constructors.lean`
- [ ] T201 For a commutative ring R with unique factorization and a normalization give the classes of associate elements with [a] ≤ [b] exactly when a ∣ b, and the normalized representative of each class. Give the instances ℤ, ℤ[x] and K[x] for a field K with their carriers. Prove `inputValues`. *(after: T198)*
  - Acceptance: just test-file on Constructors.lean passes. The normalized representative of −4 in ℤ is 4 and of 2x + 2 in ℚ[x] is x + 1; [2] ≤ [6] and not [4] ≤ [6]; [0] is the greatest class.

### U41 (T614) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Constructors.lean`
- [ ] T614 Give the data of the coefficients: numerator and denominator of a rational number with their admission (denominator > 0, coprime); the coefficient map and the generator x of R[x]; for a finite family a the polynomial Σ a_i xⁱ with its coefficients and its evaluation; the ring map ℤ → ℤ/2, declared by `integerCoefficients`. *(after: T201)*
  - Acceptance: just test-file on Constructors.lean passes. The polynomial of (1, 0, 3) is 1 + 3x² and has value 13 at 2; the pair (2, 4) is refused as numerator and denominator.

### U42 (T202) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Actions.lean`
- [ ] T202 Give the greatest common divisor of a finite family as the fold of the binary normalized one, starting at 0, and prove that it does not depend on the order of the family. Compare the case of two integers with `NumberSystems.gcd`. Give the evaluation of polynomials along a ring map q : R → A at a ∈ A, `mor.sets.polynomial_selected_evaluation`. Prove `lawfulActions`. Sources: Mathlib `GCDMonoid`, `normalize`. *(after: T614, T199)*
  - Acceptance: just test-file on Actions.lean passes. gcd(12, 18, 30) = 6; the empty family has gcd 0; the evaluation φ : ℤ[x] → ℤ/2 at x = 0 has φ(2) = φ(x) = 0 and φ(1) = 1.

### U43 (T203) — 4h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Release.lean`, `Integration/RegistryConsumer/**`
- [ ] T203 Prove for g = gcd(a): g is normalized, g ∣ a_i for every i, and d ∣ a_i for all i implies d ∣ g. A nonzero polynomial over ℤ is normalized with positive leading coefficient and over a field with leading coefficient 1. Prove (a_1, …, a_n) = (g) only when every finitely generated ideal is principal. Prove `completePublication` and apply the rows from `Integration/RegistryConsumer`. *(after: T202)*
  - Acceptance: just test-file on Release.lean and the consumer pass. In ℤ[x]: gcd(2, x) = 1, and the ideal (2, x) does not contain 1, by the map φ of T202; in ℚ[x]: the ideal (x² − 1, x² − x) is (x − 1).

## Milestone v2.28: The category of monomorphisms and the slices of sets
- **Deliverable:** monomorphisms with commuting squares, slices with commuting triangles and the functors whole and domain
- **Inspect:** `open LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Release.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 9h

### U44 (T192) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Constructors.lean`
- [ ] T192 For a monomorphism i : E → X of sets give the object of the category of monomorphisms with domain E, ambient set X and structure map i. For any p : E → B give the object of the slice Sets/B and the object of the arrow category. The accessors return the given maps. Prove `objectTelescopes`. *(after: T010)*
  - Acceptance: just test-file on Constructors.lean passes. The empty map into Fin 1 is accepted; the constant map Fin 2 → Fin 1 is refused as a monomorphism and accepted in the slice; two injections Fin 1 → Fin 2 with values 0 and 1 give different objects with the same domain.

### U45 (T193) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Actions.lean`
- [ ] T193 Give the morphisms: (a, b) from i : E → X to j : E′ → X′ exactly when b ∘ i = j ∘ a; a from p : E → B to q : E′ → B in the slice exactly when q ∘ a = p. Give their components, identities and composites, the functors domain and whole (X ↦ id_X, f ↦ (f, f)) and the isomorphism domain ∘ whole ≅ id. Prove `commutingSquareActions`, `fixedBaseTriangles` and `wholeDomainComparison`. *(after: T192)*
  - Acceptance: just test-file on Actions.lean passes. For i = j = id of Fin 2, a = id and b the transposition the square is refused; for p = q = id the transposition is refused as a triangle.

### U46 (T194) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Release.lean`, `Integration/RegistryConsumer/**`
- [ ] T194 Register the declarations of T192 and T193, publish the bodies of the derived operations, and apply them from `Integration/RegistryConsumer`. Prove `publicPublication`. Prove that whole ∘ domain is not isomorphic to the identity: the inclusion ∅ → Fin 1 is not an isomorphism, and its image is the identity of ∅. *(after: T193)*
  - Acceptance: just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes with the revision of this commit.

## Milestone v2.49: Isolated real roots and nonnegative real numbers
- **Deliverable:** real roots given by a polynomial and an interval, and the nonnegative reals with their factorization property
- **Inspect:** `open LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Release.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 12h

### U47 (T900) — 1h [open-standard]
Paths: `LeanCategories/Algebra/IsolatedRealRoots.lean`
- [x] T900 Define a real root by a polynomial and an interval. Agent: open-standard. A triple `(p, a, b)` with `p ∈ ℚ[X]` and `a, b ∈ ℚ` isolates a root when `p ≠ 0`, `a < b` and `p` has exactly one real root in the open interval `(a, b)`. Its value is this root. The value lies in `(a, b)`, it is a root of `p`, and it is the only number with both properties. If the conditions of two triples hold at one number, the two values are equal. The zero polynomial and bounds with `b ≤ a` are refused. The triples are the input form of the selected real numbers of feature 010. The record gives the text of the file, the hints and the check. Full text: [records/units/T900.md](records/units/T900.md).
  - Acceptance: `just test-file LeanCategories/Algebra/IsolatedRealRoots.lean` and the check file of the record, `just test-file .tmp/T900Check.lean`, exit with status 0; `just test-commit` passes.

### U48 (T901) — 1h [open-high]
Paths: `LeanCategories/Algebra/IsolatedRealRootsExamples.lean`
- [x] T901 Test isolated real roots on six triples. Agent: open-high. `(X² - 2, 1, 2)` and `((X² - 2)², 1, 2)` isolate the root `√2` and have the same value. `(X (X - 1) (X - 2), 0, 2)` isolates the root `1`. The triples `(X² - 2, -2, 2)`, `(X, 0, 1)` and `(X - 1, 0, 1)` isolate no root: the first has two roots in the interval, and the only root of the others is a bound. The examples show that a root may be multiple, that a bound may be a root, and that the interval is open. The record gives the text of the file, the hints and the check. Full text: [records/units/T901.md](records/units/T901.md). *(after: T900)*
  - Acceptance: `just test-file LeanCategories/Algebra/IsolatedRealRootsExamples.lean` and the check file of the record, `just test-file .tmp/T901Check.lean`, exit with status 0; `just test-commit` passes.

### U49 (T210) — 1h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Constructors.lean`, `LeanCategories/All.lean`
- [ ] T210 Give the inputs of the real order. T900 defines the set I of triples (p, a, b) with a proof that they isolate a root, as `LeanCategories.Algebra.IsolatedRealRoot`, and the map ρ : I → ℝ, as `IsolatedRealRoot.value`; it proves that ρ(t) is in (a, b), that p(ρ(t)) = 0, that ρ(t) is the only number with both properties, and that two triples whose conditions hold at one x have the same value x. T901 proves the examples. Use these declarations and do not define them again. Give the nonnegative reals with the inclusion i and the admission, which succeeds exactly for x ≥ 0 and returns the unique x⁺ with i(x⁺) = x. Write the proposition of `Statements.lean` for the inputs and prove it as `inputValues` in `Constructors.lean`, in the form of the section `selected-real-order-inputs` of [declaration-producers.md](../010-public-api-functorial-transport/declaration-producers.md). Import `LeanCategories/Algebra/IsolatedRealRootsExamples.lean` in `LeanCategories/All.lean`. *(after: T900, T901)*
  - Acceptance: just test-file on Constructors.lean passes. (x² − 2, 1, 2) and ((x² − 2)², 1, 2) have the same value s > 0 with s² = 2; (x(x − 1)(x − 2), 0, 2) has the value 1; the zero polynomial, (x² − 2, 2, 1), (x² − 2, −2, 2), (x, 0, 1) and (x − 1, 0, 1) are refused. The admission of the nonnegative reals returns 0 for 0 and refuses −1.

### U50 (T615) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Constructors.lean`
- [ ] T615 Prove that the values of ρ are exactly the real algebraic numbers. For x algebraic choose p ≠ 0 in ℚ[X] with p(x) = 0; its real roots are finitely many; choose rational a and b with a < x < b such that (a, b) contains no other root. The converse is the definition of algebraic. Sources: Mathlib `Polynomial.rootSet`, `exists_rat_btwn`, `IsAlgebraic`. *(after: T210)*
  - Acceptance: just test-file on Constructors.lean passes. The statement is one theorem: for every x ∈ ℝ, x is algebraic over ℚ exactly when x = ρ(t) for some t ∈ I.

### U51 (T211) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Actions.lean`
- [ ] T211 For h : Z → ℝ with h ≥ 0 give the unique h⁺ into the nonnegative reals with i ∘ h⁺ = h, natural in Z. Give 0, addition and maximum of nonnegative reals with i(0) = 0, i(x + y) = i(x) + i(y), i(max(x, y)) = max(i(x), i(y)); i preserves and reflects ≤, < and equality. The inclusion ℚ → ℝ preserves 0, 1, +, · and both order relations. Prove `lawfulActions`. *(after: T210)*
  - Acceptance: just test-file on Actions.lean passes. The factor of x ↦ x² composed with i is x ↦ x²; the map x ↦ x is refused, because it has the value −1; the maximum of √2 and 1 is √2.

### U52 (T212) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedRealOrderInputs/Release.lean`, `Integration/RegistryConsumer/**`
- [ ] T212 Register the declarations of T210, T615 and T211 with the bodies of the derived operations, prove `completePublication`, and apply the rows from `Integration/RegistryConsumer`. *(after: T211, T615)*
  - Acceptance: just test-file on Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer passes. For s of T210 and ε = 2^(−80): s − ε < s < s + ε; the admission accepts s and refuses −s, which is the value of (x² − 2, −2, −1).

## Milestone v3.109: Export, documentation and releases
- **Deliverable:** a reproducible export of the registry, a current README, two release tags, a coverage report and the published modules
- **Inspect:** `run just registry-export twice and compare; open README.md and docs/coverage.md`
- **Acceptance:** `just test-ci`
- **Budget:** 23h

### U53 (T020) — 4h [standard]
Paths: `Tools/RegistryExport.lean`, `justfile`
- [ ] T020 Write the export of `RegistrySnapshot.snapshot` as one JSON document: schema version, release tag, revision and every row in canonical order, by kind and then by identifier (fields of `ReleaseManifest` in `data-model.md`). Add the recipe `just registry-export`, which writes it from a clean checkout. *(after: T014)*
  - Acceptance: Two runs of just registry-export at one revision give identical files; the number of rows of each kind equals the number in the snapshot; the file is read back into rows equal to the snapshot.

### U54 (T617) — 3h [standard]
Paths: `Tools/RegistryExport.lean`, `justfile`, `README.md`
- [ ] T617 Add the export of the diagram of categories as one DOT file. Each edge has one of the kinds structural, classifier_leg, composite, cell, equivalence, construction, parameter. State in `README.md` that an identifier names one meaning for ever: a changed meaning gets a new identifier, the old one is deleted in the same release and the release notes name it. *(after: T020)*
  - Acceptance: Two runs give identical files; every edge has a kind of the list; the edge from groups to sets is structural or a composite of structural edges.

### U55 (T021) — 2h [standard]
Paths: `README.md`, `COMPLAINTS.md`
- [ ] T021 Replace the source tree in `README.md` by the present one. Name `Catalogue/Syntax.lean`, `Registry/Entry.lean`, `Registry/Computation.lean`, `Catalogue/Interpretation.lean`, `Catalogue/Realization.lean`, `Registry/Semantic.lean` and `Registry/RouteDiscovery.lean` with one sentence each. Name the task lists below `specs/` as the order of work. The body of issue #53 gets the same paths.
  - Acceptance: Every path in README.md exists; the entry on registry paths that no longer exist is removed from COMPLAINTS.md with the commit as evidence.

### U56 (T022) — 3h [standard]
Paths: `docs/releases/foundation-0.1.md`, `Integration/RegistryConsumer/**`
- [ ] T022 Make the release Foundation 0.1: the classifiers, the registry with denotations, the constructors and families, the operations and methods, the vocabulary and the milestones v2.22 to v2.24 of [feature 001](../001-catalogue-inputs-for-the-cas/tasks.md). Write the release notes with the export of T020 and set the tag `foundation-0.1` on `main` (decision D13). *(after: T617, T021, T019, T604, T603, T608, T609, T610, T611, T612, T613)*
  - Acceptance: just test-ci passes at the tag; Integration/RegistryConsumer builds with the tag as revision; the notes list the added, changed and deleted identifiers.

### U57 (T023) — 3h [standard]
Paths: `docs/releases/lattice-arithmetic-0.2.md`, `Integration/RegistryConsumer/**`
- [ ] T023 Make the release Lattice arithmetic 0.2: dual lattices, discriminant forms with their functors, overlattices and gluing, and the named lattices of [feature 003](../003-arithmetic-lattice-foundations/spec.md), rows N04, N05, N09 and N21. Write the release notes with the export and set the tag `lattice-arithmetic-0.2` on `main` (decision D13). *(after: T022)*
  - Acceptance: just test-ci passes at the tag; the export contains the rows N04, N05, N09 and N21; from Integration/RegistryConsumer at the tag the discriminant group of A₂ has 3 elements.

### U58 (T024) — 4h [standard]
Paths: `Tools/Coverage.lean`, `justfile`, `docs/coverage.md`
- [ ] T024 Compute the generating diagram of the registry and its closure under domains, codomains, totals and legs of classifiers, pullbacks, parameter categories and induced functors. Compare it with the list of categories of [feature 012](../012-category-interfaces/README.md), one file in `items/` for each. Add the recipe `just coverage`, which writes `docs/coverage.md` with the row or the milestone of each category (decision D14). *(after: T020)*
  - Acceptance: docs/coverage.md has one line for each file in items/; every category without a row names the milestone whose generated tasks register it; no generator can be removed without loss of a category of the closure; the report states that it counts categories and does not judge statements.

### U59 (T025) — 4h [standard]
Paths: `scripts/publish_prove2me.py`, `justfile`, `docs/prove2me.md`
- [ ] T025 Complete `scripts/publish_prove2me.py` (decision D15): each definition module is one definition with its instances and lemmas; each theorem that another module uses is one card whose proof calls the original declaration. The script reads the environments from `GET /api/v1/environments`, builds in a separate checkout, refuses a module with an axiom outside the list of the axiom audit, and skips names that are published already. The credential is read from `PROVE2ME_API_KEY`. The runs are: without upload, private, public. *(after: T022)*
  - Acceptance: The run without upload lists every definition module once; a second public run on an unchanged repository submits nothing; a theorem that imports a published definition compiles on the platform; docs/prove2me.md records the three outputs.

## Milestone v3.110: Five independent additions to the registry
- **Deliverable:** quandles, commuting pairs, Heisenberg groups, central involutions and comparisons of products, each with its uses by old operations
- **Inspect:** `open LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ and read the five files Proofs.lean`
- **Acceptance:** `just test-push`
- **Budget:** 45h

### U60 (T693) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Dihedral.lean`
- [x] T693 The affine maps are all endomorphisms of the dihedral quandle of ℤ/3. Agent: open-high. For every n the map x ↦ ax + b is an endomorphism of the dihedral quandle of ℤ/n, where x ◃ y = 2x − y. For n = 3 every endomorphism is of this form for exactly one pair (a, b), so there are 9. The number 9 is the first acceptance value of the quandle example, and `affine` gives the maps on which the later functor equations are tested. The file, its statements, hints and check are given in full. Full text: [records/units/T693.md](records/units/T693.md).
  - Acceptance: just test-file on Dihedral.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the affine maps and the 9 endomorphisms.

### U61 (T694) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/DihedralImages.lean`
- [x] T694 A direct image and a refused map for dihedral quandles. Agent: open-standard. The map x ↦ 2x of the dihedral quandle of ℤ/3 sends the subset {0, 1} to {0, 2}. On ℤ/4 the permutation that exchanges 0 and 1 and fixes 2 and 3 is not a morphism, because 0 ◃ 2 = 2 and 1 ◃ 2 = 0. These are the positive and the negative example of the acceptance of the quandle example. The file, its statements, hints and check are given in full. Full text: [records/units/T694.md](records/units/T694.md).
  - Acceptance: just test-file on DihedralImages.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the direct image {0, 2} and the refused map on ℤ/4.

### U62 (T695) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/RangeClosed.lean`
- [x] T695 The image of a morphism of quandles is closed under both operations. Agent: open-standard. For a morphism f of racks (in particular of quandles) f(x ◃⁻¹ y) = f(x) ◃⁻¹ f(y), and the image of f is closed under ◃ and under ◃⁻¹. The statement is one of the equations of T374 and holds for all three constructors at once. The file, its statements, hints and check are given in full. Full text: [records/units/T695.md](records/units/T695.md).
  - Acceptance: just test-file on RangeClosed.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the image, which is closed under ◃ and ◃⁻¹.

### U63 (T902) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/TrivialQuandle.lean`
- [x] T902 The trivial quandle of a set and the maps between trivial quandles. Agent: open-standard. On every set X the operation x ◃ y = y is a quandle, and every map of sets f : X → Y is a morphism of the trivial quandles. Identities and composites are preserved, and the maps X → Y are all morphisms. In the conjugation quandle of an abelian group x ◃ y = y too. The trivial quandle is the first of the three constructors of the quandle example, and the last statement compares it with the third. The file, its statements, hints and check are given in full. Full text: [records/units/T902.md](records/units/T902.md).
  - Acceptance: just test-file on TrivialQuandle.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the operation, the functor laws, the bijection and the abelian groups.

### U64 (T903) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/AffineComposition.lean`
- [x] T903 The affine maps of ℤ/n form a monoid. Agent: open-high. The composite of x ↦ ax + b after x ↦ cx + d is x ↦ acx + (ad + b), and (1, 0) gives the identity. The pairs (a, b) form a monoid with the product (ac, ad + b), and a pair is determined by its map. The monoid is the category of admitted maps on which the dihedral quandle is a functor. The file, its statements, hints and check are given in full. Full text: [records/units/T903.md](records/units/T903.md). *(after: T693)*
  - Acceptance: just test-file on AffineComposition.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the identity, the composites, the injectivity and the product of pairs.

### U65 (T904) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/ConjugationQuandle.lean`
- [x] T904 The conjugation quandle respects identities and composites of homomorphisms. Agent: open-high. For a group let x ◃ y = xyx⁻¹. The morphism of quandles of a homomorphism respects identities and composites, and it determines the homomorphism. One has x ◃ y = y if and only if xy = yx. In the symmetric group on 3 points (0 1) ◃ (1 2) = (0 2). For a target H ≠ 1 there is a morphism of quandles that is not from a homomorphism: the constant map with a value h ≠ 1. These are the functor equations of the third constructor of the quandle example; the last statement shows that its admitted maps are fewer than all maps of quandles. The file, its statements, hints and check are given in full. Full text: [records/units/T904.md](records/units/T904.md).
  - Acceptance: just test-file on ConjugationQuandle.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor laws, the fixed elements, the value in the symmetric group and the constant map.

### U66 (T905) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/QuandleCategory.lean`
- [x] T905 The category of quandles and its functor to sets. Agent: open-high. The objects are the quandles and the morphisms are the maps f with f(x ◃ y) = f(x) ◃ f(y). The functor U to sets forgets the operation. U is faithful, and a morphism whose map is bijective is an isomorphism of quandles. This is the new category of the quandle example with its structural functor to the baseline. The file, its statements, hints and check are given in full. Full text: [records/units/T905.md](records/units/T905.md).
  - Acceptance: just test-file on QuandleCategory.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the faithful functor to sets and the reflected isomorphisms.

### U67 (T906) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/ConstructorFunctors.lean`
- [x] T906 The three constructors of quandles are functors. Agent: open-standard. The trivial quandle is a functor on sets, the conjugation quandle a functor on groups, and the dihedral quandle of ℤ/n a functor on the category with one object whose morphisms are the pairs (a, b). Followed by the functor U to sets they are the identity of sets, the functor to sets of the groups, and the maps x ↦ ax + b on ℤ/n. The first functor is full and faithful. The equations of the baseline operations in T374 are about the composites with U that are computed here. The file, its statements, hints and check are given in full. Full text: [records/units/T906.md](records/units/T906.md). *(after: T902, T903, T904, T905)*
  - Acceptance: just test-file on ConstructorFunctors.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the composites with the functor to sets.

### U68 (T373) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Statements.lean`
- [ ] T373 New category with functors to the baseline: quandles. Agent: frontier. A quandle is a set with x ◃ y such that x ◃ −  is a bijection, x ◃ (y ◃ z) = (x ◃ y) ◃ (x ◃ z) and x ◃ x = x. Delivered by units: the affine maps of the dihedral quandle and its 9 endomorphisms on ℤ/3 (T693), a direct image and a refused map (T694), the image of a morphism (T695), the trivial quandle of a set, x ◃ y = y (T902), the monoid of the affine maps (T903), the conjugation quandle of a group, x ◃ y = xyx⁻¹, on homomorphisms (T904), the category of quandles with maps f(x ◃ y) = f(x) ◃ f(y) and its structural functor U to sets (T905), and the three constructors as functors on their admitted maps, where the dihedral quandle on ℤ/n has x ◃ y = 2x − y and the maps of T693 (T906). Define here in `Statements.lean` the proposition `Construction.completeInterface`, the conjunction of the equations of T374 and of the statements of the eight units. The equations of T374 are stated for the baseline operations: the power set with direct image, the product with a fixed set and the maps from a fixed set. Sources: the files of the units, Mathlib `Quandle`, `ShelfHom`, `Quandle.Conj`, `Quandle.Dihedral`, and the released rows of the baseline operations. *(after: T693, T694, T695, T902, T903, T904, T905, T906)*
  - Acceptance: just test-file on Statements.lean passes. The conjunction names the 9 endomorphisms x ↦ ax + b of the dihedral quandle on ℤ/3.

### U69 (T374) — 2h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Construction/Proofs.lean`
- [ ] T374 Prove for each of the three constructors and each baseline operation O the equations (O ∘ U)(X) = O(U X) and (O ∘ U)(f) = O(U f), with identities and composites. Agent: frontier. The composites of the constructors with U are computed in T906; that the image of a morphism of quandles is closed under ◃ is T695. Prove `Construction.completeInterface_proved` from these equations and the theorems of the units, and register the category, the functor U, the three constructors and the declarations of the units with the bodies of the derived operations. *(after: T373)*
  - Acceptance: just test-file on Proofs.lean passes. The released direct image of {0, 1} under f(x) = 2x on the dihedral quandle of ℤ/3 is {0, 2}; the registry refuses as a morphism on ℤ/4 the map that exchanges 0 and 1 and fixes 2 and 3, because 0 ◃ 2 = 2 and 1 ◃ 2 = 0.

### U70 (T696) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SymmetricThree.lean`
- [x] T696 The symmetric group on 3 points has 18 commuting pairs. Agent: open-standard. The set {(g, h) : gh = hg} of the symmetric group on 3 points has 18 elements. The 3-cycle 0 ↦ 1 ↦ 2 ↦ 0 and the exchange of 0 and 1 are not in it. The number 18 = 6 · 3 is the acceptance value of the operation of commuting pairs, and the refused pair shows that the condition is not empty. The file, its statements, hints and check are given in full. Full text: [records/units/T696.md](records/units/T696.md).
  - Acceptance: just test-file on SymmetricThree.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the number 18.

### U71 (T697) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Definitions.lean`
- [x] T697 The set of commuting pairs of a group and its maps. Agent: open-standard. C(G) = {(g, h) ∈ G × G : gh = hg}. A homomorphism f acts by (g, h) ↦ (f g, f h); identities and composites are preserved; an injective f acts by an injection; for a subgroup H the image of C(H) in C(G) is C(G) ∩ (H × H). All later statements of the example use this definition; the functor from groups to sets is built from it without a new proof. The file, its statements, hints and check are given in full. Full text: [records/units/T697.md](records/units/T697.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on identities, composites and the image C(G) ∩ (H × H) of C(H).

### U72 (T698) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/HomsFromSquare.lean`
- [x] T698 Homomorphisms from ℤ² to a group are the commuting pairs. Agent: open-high. For every group G the map f ↦ (f(1, 0), f(0, 1)) is a bijection from the homomorphisms ℤ² → G to the pairs (g, h) with gh = hg. The inverse sends (g, h) to (m, n) ↦ gᵐhⁿ. This is one of the four theorems of T376 and needs no other file of the example. The file, its statements, hints and check are given in full. Full text: [records/units/T698.md](records/units/T698.md).
  - Acceptance: just test-file on HomsFromSquare.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijection.

### U73 (T907) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Conjugation.lean`
- [x] T907 A group acts by conjugation on its commuting pairs. Agent: open-high. For x in a group G the pair (xgx⁻¹, xhx⁻¹) of a commuting pair (g, h) commutes. This is an action of G on the set C(G) of commuting pairs, namely the action of the inner automorphisms, and homomorphisms respect it. A pair is fixed by all x if and only if g and h are central. T376 asks for this action; it needs no other declaration of the example than C(G). The file, its statements, hints and check are given in full. Full text: [records/units/T907.md](records/units/T907.md). *(after: T697)*
  - Acceptance: just test-file on Conjugation.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the action by conjugation, its compatibility with homomorphisms and its fixed pairs.

### U74 (T908) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquareNaturality.lean`
- [x] T908 The bijection of commuting pairs with homomorphisms from ℤ² is natural. Agent: open-standard. Let z : ℤ² → G correspond to the commuting pair (g, h). For a homomorphism f : G → H the composite f ∘ z corresponds to (f(g), f(h)), and the same holds for the inverse bijection. The composite of z with the exchange of the two factors of ℤ² corresponds to (h, g). T376 asks for this naturality. The file, its statements, hints and check are given in full. Full text: [records/units/T908.md](records/units/T908.md). *(after: T697, T698)*
  - Acceptance: just test-file on SquareNaturality.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the naturality of both directions and the exchange.

### U75 (T909) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Counting.lean`
- [x] T909 The number of commuting pairs of a finite group. Agent: open-standard. The number of commuting pairs of a group G is the number of conjugacy classes times |G|. For an abelian group it is |G|². An isomorphism G ≅ H gives a bijection C(G) ≅ C(H), and a subgroup of a finite group has at most as many commuting pairs as the group. The formula gives the numbers 40, 16 and 4 of the acceptance of T376. The file, its statements, hints and check are given in full. Full text: [records/units/T909.md](records/units/T909.md). *(after: T697)*
  - Acceptance: just test-file on Counting.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the counting formula, the abelian case and the subgroups.

### U76 (T910) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquareForm.lean`
- [x] T910 The form x² + y² on ℤ² has 8 automorphisms. Agent: open-high. The integral matrices M with M Mᵀ = 1 are the 8 matrices (±1, 0; 0, ±1) and (0, ±1; ±1, 0). Four of them have the determinant 1, and two of them fix the vector (1, 0). Both sets are subgroups. This is the group with its two subgroups on which T376 tests the operation; the group is an old constructor, the automorphism group of a form. The file, its statements, hints and check are given in full. Full text: [records/units/T910.md](records/units/T910.md).
  - Acceptance: just test-file on SquareForm.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the 8 matrices and the numbers 8, 4 and 2.

### U77 (T911) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/SquarePairs.lean`
- [x] T911 The automorphisms of x² + y² have 40 commuting pairs, the two subgroups have 16 and 4. Agent: open-high. The group of the 8 automorphisms of x² + y² on ℤ² has 40 commuting pairs and 5 conjugacy classes. Its subgroup of determinant 1 is abelian with 4 elements and has 16; the stabilizer of (1, 0) is abelian with 2 elements and has 4. These are the numbers of the acceptance of T376. The file, its statements, hints and check are given in full. Full text: [records/units/T911.md](records/units/T911.md). *(after: T909, T910)*
  - Acceptance: just test-file on SquarePairs.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 40, 16, 4 and 5.

### U78 (T912) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/PairsFunctor.lean`
- [x] T912 The commuting pairs are a functor from groups to sets. Agent: open-standard. G ↦ C(G) is a functor from groups to sets, which sends (g, h) to (f(g), f(h)) and an injective homomorphism to an injective map. C(G) is the set on which the maps (g, h) ↦ gh and (g, h) ↦ hg agree: every map t : T → G × G with equal composites is in exactly one way a map to C(G). The functor is the new operation of the example; the universal property is what the comparison with the released equalizer in T375 needs. The file, its statements, hints and check are given in full. Full text: [records/units/T912.md](records/units/T912.md). *(after: T697)*
  - Acceptance: just test-file on PairsFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the functor, the injectivity and the universal property.

### U79 (T375) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Statements.lean`, `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Functor.lean`
- [ ] T375 New operation on a baseline category: commuting pairs. Agent: frontier. Delivered by units: for a group G the set C(G) = {(g, h) ∈ G × G : gh = hg} with the action of the homomorphisms and of the subgroups (T697), the 18 pairs of the symmetric group on 3 points (T696), the bijection with the homomorphisms from ℤ² (T698) and its naturality (T908), the functor C from groups to sets with the universal property of the set on which (g, h) ↦ gh and (g, h) ↦ hg agree (T912), the conjugation (T907), the counting formula (T909) and the numbers for the form x² + y² (T910, T911). Compare here in `Functor.lean` the functor C with the released equalizer of the two maps (g, h) ↦ gh and (g, h) ↦ hg by a natural isomorphism. The old constructors to which it is applied are the automorphism groups of finite forms, the subgroups with their inclusions and the stabilizers of vectors. The proposition `GenericOperation.completeInterface` in `Statements.lean` is the conjunction of the equations of T376 and of the statements of the nine units. *(after: T696, T697, T698, T907, T908, T909, T910, T911, T912)*
  - Acceptance: just test-file on Statements.lean passes. The functor at the symmetric group on 3 points has 18 elements.

### U80 (T376) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GenericOperation/Proofs.lean`
- [ ] T376 Prove that the inclusion of a subgroup H → G acts through the functor of T912 as the injection of T697 with image C(G) ∩ (H × H). Agent: frontier. That conjugation acts on C(G) is T907, that the bijection of T698 is natural in G is T908, and that for G finite the number of elements of C(G) is |G| times the number of conjugacy classes is T909. No declaration of an old constructor changes. Prove `GenericOperation.completeInterface_proved` and register the declarations with the bodies of the derived operations. *(after: T375)*
  - Acceptance: just test-file on Proofs.lean passes. For the group O of the form x² + y² on ℤ² (8 elements), its subgroup of determinant 1 (4 elements) and the stabilizer of (1, 0) (2 elements) the numbers of the registered operation are 40, 16 and 4, by T911; for an inclusion of these subgroups the map on pairs is the restriction of the identity.

### U81 (T699) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Definitions.lean`
- [x] T699 The Heisenberg group of a bilinear map. Agent: open-high. For abelian groups A, B, C and β : A × B → C bilinear the set A × B × C is a group with (a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + β(a, b′)), unit (0, 0, 0) and inverse (−a, −b, −c + β(a, b)). The maps c ↦ (0, 0, c) and (a, b, c) ↦ (a, b) are homomorphisms. The next three units and the functor of T377 stand on this file. The file, its statements, hints and check are given in full. Full text: [records/units/T699.md](records/units/T699.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the group laws.

### U82 (T700) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Commutator.lean`
- [x] T700 Commutators in the Heisenberg group. Agent: open-high. The commutator of (a, b, c) and (a′, b′, c′) is (0, 0, β(a, b′) − β(a′, b)). The two elements commute if and only if β(a, b′) = β(a′, b). For β = 0 the group is abelian. The formula is one of the statements of T378; the later use of the example is the image of a commutator under a morphism. The file, its statements, hints and check are given in full. Full text: [records/units/T700.md](records/units/T700.md). *(after: T699)*
  - Acceptance: just test-file on Commutator.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the commutator formula.

### U83 (T701) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Exactness.lean`
- [x] T701 The Heisenberg group is a central extension. Agent: open-high. In C → H(β) → A × B the first map is injective, the second is surjective, the image of the first is the kernel of the second, and this image lies in the centre of H(β). These are the exactness statements of T378. The file, its statements, hints and check are given in full. Full text: [records/units/T701.md](records/units/T701.md). *(after: T699)*
  - Acceptance: just test-file on Exactness.lean passes, and the check command of the record prints `accepted`. It repeats the statements on exactness and centrality.

### U84 (T702) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/ResidueTwo.lean`
- [x] T702 The Heisenberg group of the product of ℤ/2. Agent: open-high. For the multiplication ℤ/2 × ℤ/2 → ℤ/2 the Heisenberg group has 8 elements, its centre is {(0, 0, 0), (0, 0, 1)} and the commutator of (1, 0, 0) and (0, 1, 0) is (0, 0, 1). These are the acceptance values of T377 and T378. The file, its statements, hints and check are given in full. Full text: [records/units/T702.md](records/units/T702.md). *(after: T699)*
  - Acceptance: just test-file on ResidueTwo.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the 8 elements, the centre and one commutator.

### U85 (T913) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Functoriality.lean`
- [x] T913 The Heisenberg group is functorial in the bilinear map. Agent: open-standard. Let β : A × B → C and β′ : A′ × B′ → C′ be bilinear, and let f, g, h be homomorphisms with h(β(a, b)) = β′(f a, g b). Then (a, b, c) ↦ (f a, g b, h c) is a homomorphism of the Heisenberg groups. Identities and composites are preserved, and the inclusion of C and the projection to A × B are natural. These are the equations of the functor H of the example. The file, its statements, hints and check are given in full. Full text: [records/units/T913.md](records/units/T913.md). *(after: T699)*
  - Acceptance: just test-file on Functoriality.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor laws and the naturality of inclusion and projection.

### U86 (T914) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/IntegerScaling.lean`
- [x] T914 An admitted and a refused morphism of the product of ℤ. Agent: open-high. For the product ℤ × ℤ → ℤ the maps f = g = 2, h = 4 satisfy h(ab) = f(a)g(b), and f = g = h = 2 do not; the map (a, b, c) ↦ (2a, 2b, 2c) does not respect the product of the Heisenberg group. Under the admitted morphism a commutator goes to the commutator of the images, for example (0, 0, 1) to (0, 0, 4). This is the acceptance example of T378 with its later use, the image of a commutator. The file, its statements, hints and check are given in full. Full text: [records/units/T914.md](records/units/T914.md). *(after: T700, T913)*
  - Acceptance: just test-file on IntegerScaling.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the admitted and the refused maps and the commutator (0, 0, 4).

### U87 (T915) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/BilinearCategory.lean`
- [x] T915 The category of bilinear maps and the Heisenberg functor. Agent: open-high. The objects are the bilinear maps β : A × B → C of abelian groups; the morphisms are the triples (f, g, h) with h(β(a, b)) = β′(f a, g b). β ↦ H(β) is a functor to groups, and C → H(β) and H(β) → A × B are natural transformations. This is the source category and the functor of T377. The file, its statements, hints and check are given in full. Full text: [records/units/T915.md](records/units/T915.md). *(after: T913)*
  - Acceptance: just test-file on BilinearCategory.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the functor and of the inclusion.

### U88 (T377) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Statements.lean`
- [ ] T377 New construction with values in groups: the Heisenberg group of a bilinear map. Agent: frontier. Delivered by units: the group H(β) = A × B × C with (a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + β(a, b′)), unit (0, 0, 0) and inverse (−a, −b, −c + β(a, b)), the inclusion C → H(β) and the projection H(β) → A × B (T699), the commutators (T700), exactness and centrality (T701), the group of the product of ℤ/2 (T702), the action of the triples (f, g, h) by components (T913), the example of the product of ℤ (T914), and the source category, which has the bilinear maps β : A × B → C of abelian groups as objects and the triples (f, g, h) with h(β(a, b)) = β′(f a, g b) as morphisms, with the functor H to groups (T915). Define here in `Statements.lean` the proposition `GroupValued.completeInterface`, the conjunction of the equations of T378 and of the statements of the seven units. *(after: T699, T700, T701, T702, T913, T914, T915)*
  - Acceptance: just test-file on Statements.lean passes. The functor at the product ℤ/2 × ℤ/2 → ℤ/2 has 8 elements.

### U89 (T378) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/GroupValued/Proofs.lean`
- [ ] T378 Prove `GroupValued.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. That H is a functor and that inclusion and projection are natural in β are T913 and T915. The group laws, exactness with C central and the commutator (0, 0, β(a, b′) − β(a′, b)) are the theorems of T699, T701 and T700. The later use is the image of a commutator under H(f, g, h), with the values of T914. *(after: T377)*
  - Acceptance: just test-file on Proofs.lean passes. For A = B = C = ℤ, f = g = 2 and h = 4 is a morphism of the product and f = g = h = 2 is refused; the image of a commutator under this morphism is the commutator of the images. The conjunction contains the centre {(0, 0, 0), (0, 0, 1)} and the commutator (0, 0, 1) for the product on ℤ/2, and that the group is abelian for β = 0.

### U90 (T703) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/FibreCounts.lean`
- [x] T703 Central elements of order at most two in four finite groups. Agent: open-standard. Z(G)[2] = {z ∈ Z(G) : z² = 1} has 2 elements for the quaternion group with 8 elements, 2 for the dihedral group with 8 elements, 4 for (ℤ/2)² and 1 for the symmetric group on 3 points. These four numbers are the acceptance values of the fibres of the classifier of T379. The file, its statements, hints and check are given in full. Full text: [records/units/T703.md](records/units/T703.md).
  - Acceptance: just test-file on FibreCounts.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 2, 2, 4 and 1.

### U91 (T704) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Transport.lean`
- [x] T704 An isomorphism of groups transports central elements of order at most two. Agent: open-high. An isomorphism e : G ≅ H restricts to a bijection Z(G)[2] ≅ Z(H)[2] with Z(G)[2] = {z ∈ Z(G) : z² = 1}. Identities and composites are preserved. This is the transport of refinements that T380 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T704.md](records/units/T704.md).
  - Acceptance: just test-file on Transport.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijection with identities and composites.

### U92 (T705) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Refusals.lean`
- [x] T705 Refused central elements and a refused homomorphism. Agent: open-standard. No transposition of 3 points is central. The double of 1 in ℤ/4 is not 0. The trivial endomorphism of ℤ/2 does not send 1 to 1. These are the three negative examples of T380; the last shows that the functor (G, z) ↦ G is not full. The file, its statements, hints and check are given in full. Full text: [records/units/T705.md](records/units/T705.md).
  - Acceptance: just test-file on Refusals.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the three refusals.

### U93 (T916) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Category.lean`
- [x] T916 The category of groups with a central element of order at most two. Agent: open-high. The objects of E are the pairs (G, z) of a group and z ∈ Z(G) with z² = 1; the morphisms are the homomorphisms that send z to z′. The functor p : E → groups forgets z. p is faithful, p(G, z) = G, and a homomorphism is in the image of p if and only if it sends z to z′. p is not full: the trivial endomorphism of ℤ/2 does not send 1 to 1. This is the new classifier of the example with its admission `refine`. The file, its statements, hints and check are given in full. Full text: [records/units/T916.md](records/units/T916.md).
  - Acceptance: just test-file on Category.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the faithful functor, its image on morphisms and that it is not full.

### U94 (T917) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Fibre.lean`
- [x] T917 The strict fibres of the functor that forgets the central element are discrete. Agent: open-high. The strict fibre of p : E → groups over a group G is the discrete category on Z(G)[2] = {z ∈ Z(G) : z² = 1}. It has 2 objects for the quaternion group with 8 elements, 2 for the dihedral group with 8 elements, 4 for (ℤ/2)² and 1 for the symmetric group on 3 points. The four numbers are the acceptance of T379. The file, its statements, hints and check are given in full. Full text: [records/units/T917.md](records/units/T917.md). *(after: T916, T703)*
  - Acceptance: just test-file on Fibre.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the discrete fibre and the numbers 2, 2, 4 and 1.

### U95 (T918) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/UniversalProperty.lean`
- [x] T918 The universal property of the category of central elements of order at most two. Agent: open-high. For a functor T : D → groups the functors S : D → E with p ∘ S = T correspond to the families z_d ∈ Z(T d) with z_d² = 1 and T(u)(z_d) = z_d′ for every u : d → d′. This is the universal property that T380 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T918.md](records/units/T918.md). *(after: T916)*
  - Acceptance: just test-file on UniversalProperty.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the functor of a family and the correspondence.

### U96 (T919) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/IsoLift.lean`
- [x] T919 An isomorphism of groups lifts to the refinements. Agent: open-high. For an isomorphism e : G ≅ H and z ∈ Z(G) with z² = 1 the pairs (G, z) and (H, e(z)) are isomorphic in E, by an isomorphism over e. Two pairs (G, z) and (H, w) are isomorphic if and only if some isomorphism e : G ≅ H has e(z) = w. T380 asks that the transport along isomorphisms gives isomorphisms of the refinements. The file, its statements, hints and check are given in full. Full text: [records/units/T919.md](records/units/T919.md). *(after: T916, T704)*
  - Acceptance: just test-file on IsoLift.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the isomorphism over e and the criterion.

### U97 (T379) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Statements.lean`
- [ ] T379 New classifier: a central element of order at most two. Agent: frontier. Delivered by units: the number of the elements of Z(G)[2] = {z ∈ Z(G) : z² = 1} for four groups (T703), the transport by isomorphisms (T704), three refusals (T705), the category E, whose objects are the pairs (G, z) of a group and z ∈ Z(G) with z² = 1 and whose morphisms are the homomorphisms that send z to z′, with the functor p : E → groups that forgets z and the admission of G, z and proofs of centrality and of z² = 1 (T916), the strict fibre over G, which is the discrete category on Z(G)[2] (T917), the universal property (T918) and the isomorphisms (T919). Define here in `Statements.lean` the proposition `ClassifierRefinement.completeInterface`, the conjunction of the equations of T380 and of the statements of the seven units. *(after: T703, T704, T705, T916, T917, T918, T919)*
  - Acceptance: just test-file on Statements.lean passes. The fibre over the quaternion group with 8 elements has 2 objects, over the dihedral group with 8 elements 2, over (ℤ/2)² 4 and over the symmetric group on 3 points 1.

### U98 (T380) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/ClassifierRefinement/Proofs.lean`
- [ ] T380 Prove `ClassifierRefinement.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. The universal property is T918: for T : D → groups the functors S : D → E with p ∘ S = T correspond to the families z_d ∈ Z(T d)[2] with T(u)(z_d) = z_{d′} for every u : d → d′. That p is faithful and that p(refine(G, z)) = G are in T916; that the bijection of T704 for an isomorphism G ≅ G′ gives an isomorphism of the refinements in E is T919. *(after: T379)*
  - Acceptance: just test-file on Proofs.lean passes. A transposition in the symmetric group on 3 points is refused, because it is not central; the element 1 of ℤ/4 is refused, because its double is 2; p is not full: the trivial endomorphism of ℤ/2 does not send 1 to 1.

### U99 (T706) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Component.lean`
- [x] T706 The map of pairs that is given by an integral 2 × 2 matrix. Agent: open-high. For an abelian group A and M = (m, n; k, l) over ℤ the map (a, b) ↦ (ma + nb, ka + lb) of A × A is natural in A; the unit matrix gives the identity, MN gives the composite, and a matrix with an inverse gives a bijection. The natural transformations α_M of T381 have these maps as components, so that T382 has no computation left. The file, its statements, hints and check are given in full. Full text: [records/units/T706.md](records/units/T706.md).
  - Acceptance: just test-file on Component.lean passes, and the check command of the record prints `accepted`. It repeats the statements on naturality, identity, composite and inverse.

### U100 (T707) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/ResidueTwo.lean`
- [x] T707 Three different comparisons at ℤ/2. Agent: open-standard. With s = (0, 1; 1, 0) and t = (1, 1; 0, 1) the element (0, 1) of ℤ/2 × ℤ/2 goes to (0, 1), (1, 0) and (1, 1) under α_1, α_s and α_t. The composites α_s ∘ α_t and α_t ∘ α_s send it to (1, 1) and (1, 0). For (1, 1; 0, 0) the map is not injective. These are the acceptance values of T381 and T382. The file, its statements, hints and check are given in full. Full text: [records/units/T707.md](records/units/T707.md). *(after: T706)*
  - Acceptance: just test-file on ResidueTwo.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the six values.

### U101 (T920) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Comparison.lean`
- [x] T920 Each integral 2 × 2 matrix gives a comparison of U(A × A) with U(A) × U(A). Agent: open-high. Let F(A) = U(A × A) and G(A) = U(A) × U(A) on abelian groups. For a 2 × 2 matrix M = (m, n; k, l) over ℤ the maps (a, b) ↦ (ma + nb, ka + lb) are a natural transformation α_M : F → G. Different matrices give different α_M. With the identification of F and G by α_1 one has α_M ∘ α_N = α_{MN}, and α_M is an isomorphism when M is invertible over ℤ. These are the comparisons between two composites with the same source and target, among which the interface has to choose. The file, its statements, hints and check are given in full. Full text: [records/units/T920.md](records/units/T920.md). *(after: T706)*
  - Acceptance: just test-file on Comparison.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the composition law, the injectivity and the isomorphism.

### U102 (T381) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Statements.lean`
- [ ] T381 New comparisons between two composites: products and underlying sets. Agent: frontier. Delivered by units: the map (a, b) ↦ (ma + nb, ka + lb) of A × A for a 2 × 2 matrix M = (m, n; k, l) over ℤ with its laws (T706), its values at ℤ/2 (T707), and the comparison α_M : F → G with these maps as components, where F, G : abelian groups → sets are F(A) = U(A × A) and G(A) = U(A) × U(A) (T920). The preferred comparison is α_1; the choice of a comparison is an argument, and the equality of source and target does not identify two of them. Define here in `Statements.lean` the proposition `RouteComparisons.completeInterface`, the conjunction of the equations of T382 and of the statements of the three units. *(after: T706, T707, T920)*
  - Acceptance: just test-file on Statements.lean passes. α_1, the exchange α_s with s = (0, 1; 1, 0) and the shear α_t with t = (1, 1; 0, 1) are three different comparisons at A = ℤ/2.

### U103 (T382) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/RouteComparisons/Proofs.lean`
- [ ] T382 Prove `RouteComparisons.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. The naturality G(f) ∘ α_M = α_M ∘ F(f), the law α_M ∘ α_N = α_{MN} with the identification of F(A) and G(A) by α_1, and that α_M is an isomorphism when M is invertible over ℤ are T920. *(after: T381)*
  - Acceptance: just test-file on Proofs.lean passes. At A = ℤ/2 the element (0, 1) goes to (0, 1), (1, 0) and (1, 1) under α_1, α_s and α_t; α_s ∘ α_t and α_t ∘ α_s differ at (0, 1): (1, 1) and (1, 0); for M = (1, 1; 0, 0) the component at ℤ/2 is not injective; a call with two comparisons and no choice is refused.

## Milestone v3.111: Four independent families and the joint release
- **Deliverable:** double covers, two presentations of one ring, disjoint families and lifts, and the release of all nine additions
- **Inspect:** `open LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Release.lean and run Integration/RegistryConsumer/FullExtensionTrials.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 41h

### U104 (T716) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Definitions.lean`
- [x] T716 Double covers of a set and their pullbacks. Agent: open-high. A double cover of a set B is a map p : E → B with an involution τ without fixed point such that p ∘ τ = p and each fibre is one orbit. B × {0, 1} is one. For f : B′ → B the set {(b′, e) : f(b′) = p(e)} with τ(b′, e) = (b′, τ e) is a double cover of B′, and a section s of E gives the section b′ ↦ (b′, s(f b′)). All later statements of the example use this definition and this chosen pullback. The file, its statements, hints and check are given in full. Full text: [records/units/T716.md](records/units/T716.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the pullback, its involution and the section that it receives.

### U105 (T717) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionCount.lean`
- [x] T717 The number of sections of a double cover of a finite set. Agent: open-high. Each fibre of a double cover has 2 elements, and a double cover of a finite set B has 2^|B| sections: 4 over a set with 2 elements, and 8 for the pullback along a map from a set with 3 elements. The numbers 4 and 8 are the acceptance values of T383 and T384; here they are proved for every double cover. The file, its statements, hints and check are given in full. Full text: [records/units/T717.md](records/units/T717.md). *(after: T716)*
  - Acceptance: just test-file on SectionCount.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the numbers 4 and 8.

### U106 (T921) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/CoverIsomorphisms.lean`
- [x] T921 The double covers of a set form a groupoid. Agent: open-high. A morphism of double covers of B is a map over B that commutes with the involutions. Every morphism is a bijection, so the double covers of B form a groupoid. The involution of a double cover is an automorphism of order two, different from the identity when B is not empty. This is the groupoid P(B) of T383. The file, its statements, hints and check are given in full. Full text: [records/units/T921.md](records/units/T921.md). *(after: T716)*
  - Acceptance: just test-file on CoverIsomorphisms.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the bijectivity, the composition and the involution as an automorphism.

### U107 (T922) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/PullbackFunctor.lean`
- [x] T922 The pullback of double covers is a functor with unit and comparison isomorphisms. Agent: open-high. A map f : B′ → B gives the functor f* : P(B) → P(B′) that takes the chosen pullback and sends m to (b′, e) ↦ (b′, m e). There are natural isomorphisms id* E → E, (b, e) ↦ e, and (g ∘ f)* E → f* g* E, (b″, e) ↦ (b″, (f b″, e)). This is the reindexing of the family in T383 with its unit and its comparison. The file, its statements, hints and check are given in full. Full text: [records/units/T922.md](records/units/T922.md). *(after: T921)*
  - Acceptance: just test-file on PullbackFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the components of the two natural isomorphisms.

### U108 (T923) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/PullbackCoherence.lean`
- [x] T923 The coherence laws of the pullback of double covers. Agent: open-standard. The isomorphisms id* E → E and (g ∘ f)* E → f* g* E satisfy the two triangle equations, for f ∘ id and for id ∘ f, and the equation of the two composites (h ∘ g ∘ f)* E → f* g* h* E. With these laws the double covers are a family with reindexing, which T384 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T923.md](records/units/T923.md). *(after: T922)*
  - Acceptance: just test-file on PullbackCoherence.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two triangle equations and the equation for three maps.

### U109 (T924) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionsFunctor.lean`
- [x] T924 The sections of double covers are a functor that is compatible with the pullback. Agent: open-standard. A morphism m : E → F of double covers of B sends a section s to m ∘ s, so Γ(B, −) is a functor to sets. The map Γ(B, E) → Γ(B′, f* E), s ↦ (b′ ↦ (b′, s(f b′))), is natural in E and compatible with the isomorphisms id* E → E and (g ∘ f)* E → f* g* E. The involution of E fixes no section when B is not empty. The sections are the observation of the family in T383, and T384 asks for these equations. The file, its statements, hints and check are given in full. Full text: [records/units/T924.md](records/units/T924.md). *(after: T922)*
  - Acceptance: just test-file on SectionsFunctor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the compatibility with both isomorphisms and the involution.

### U110 (T925) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/SectionFibres.lean`
- [x] T925 The map of sections of a pullback, for a surjection and for an inclusion. Agent: open-high. Two sections of E have the same image under Γ(B, E) → Γ(B′, f* E) if and only if they agree on f(B′); so the map is injective for a surjection f. For f : Fin 3 → Fin 2 with the values 0, 1, 1 it is injective from 4 to 8 sections. For the inclusion of the point 0 into Fin 2 each fibre has 2 elements. These are the numbers of the acceptance of T384. The file, its statements, hints and check are given in full. Full text: [records/units/T925.md](records/units/T925.md). *(after: T717)*
  - Acceptance: just test-file on SectionFibres.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the injectivity, the numbers 4 and 8 and the fibres with 2 elements.

### U111 (T383) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Statements.lean`
- [ ] T383 New family with reindexing: double covers of sets. Agent: frontier. Delivered by units: double covers p : E → B with their involution τ, the chosen pullback {(b′, e) : f(b′) = p(e)} with τ(b′, e) = (b′, τ e) and the map of sections (T716), the number of sections (T717), the groupoid P(B) of double covers with the isomorphisms over B that commute with τ (T921), for f : B′ → B the functor f* : P(B) → P(B′) that takes the chosen pullback, with the unit (b, e) ↦ e and the comparison (g ∘ f)* E → f* g* E, (b″, e) ↦ (b″, (f b″, e)) (T922), the coherence laws (T923), and the observation, the set Γ(B, E) of sections, as a functor (T924) with its fibres (T925). Define here in `Statements.lean` the proposition `Reindexing.completeInterface`, the conjunction of the equations of T384 and of the statements of the seven units. *(after: T716, T717, T921, T922, T923, T924, T925)*
  - Acceptance: just test-file on Statements.lean passes. Over a set with 2 elements a double cover has 4 sections.

### U112 (T384) — 2h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Reindexing/Proofs.lean`
- [ ] T384 Prove `Reindexing.completeInterface_proved` and register the family, its reindexing and its observation with the bodies of the derived operations. Agent: frontier. That unit and comparison are natural isomorphisms is T922; the two triangle equations and the equation for three composable maps are T923; that s ↦ (b′ ↦ (b′, s(f b′))) is natural and compatible with both is T924; the numbers of the acceptance are T925. *(after: T383)*
  - Acceptance: just test-file on Proofs.lean passes. For f : Fin 3 → Fin 2 with values 0, 1, 1 the pullback has 8 sections and the map of sections is injective from 4 elements; for the inclusion Fin 1 → Fin 2 the map from 4 to 2 sections has fibres with 2 elements; the projection Fin 2 × Fin 1 → Fin 1 without an involution is refused; f* E and E are not identified for f = id: the unit is applied.

### U113 (T708) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Definitions.lean`
- [x] T708 Three quotients of ℤ[X] and three maps between them. Agent: open-high. The rings are ℤ[x]/(x² − 2), ℤ[y]/(y² − 2y − 1) and ℤ[u]/(u² − 8). The assignments x ↦ y − 1, y ↦ x + 1 and u ↦ 2x respect the relations and define homomorphisms of rings. The comparison of the two presentations (the next unit) and the directed comparison of T385 use these maps. The file, its statements, hints and check are given in full. Full text: [records/units/T708.md](records/units/T708.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the three maps.

### U114 (T709) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Isomorphism.lean`
- [x] T709 The two presentations give isomorphic rings. Agent: open-high. The maps x ↦ y − 1 and y ↦ x + 1 are inverse to each other. The isomorphism sends a + bx to (a − b) + by; in particular 1 + x goes to y. These are the two inverse laws of T386 and the matrix (1, −1; 0, 1) of T385 in the bases (1, x) and (1, y). The file, its statements, hints and check are given in full. Full text: [records/units/T709.md](records/units/T709.md). *(after: T708)*
  - Acceptance: just test-file on Isomorphism.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two inverse laws.

### U115 (T710) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/ResiduesSeven.lean`
- [x] T710 The two polynomials modulo 7 and the two norm forms. Agent: open-standard. Modulo 7 the roots of x² − 2 are 3 and 4 and the roots of y² − 2y − 1 are 4 and 5. In every commutative ring r is a root of the first if and only if r + 1 is a root of the second. The forms c² + 2cd − d² at c = a − b, d = b and a² − 2b² agree; both have the value −1 at 1 + x and y. These are the numbers of the acceptance of T385 and T386. The file, its statements, hints and check are given in full. Full text: [records/units/T710.md](records/units/T710.md).
  - Acceptance: just test-file on ResiduesSeven.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the roots modulo 7 and the two forms.

### U116 (T926) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Coordinates.lean`
- [x] T926 The coordinates of the elements in the two presentations. Agent: open-high. Every element of ℤ[x]/(x² − 2) is a + bx for exactly one pair of integers (a, b), and every element of ℤ[y]/(y² − 2y − 1) is c + dy for exactly one pair (c, d). The first ring is isomorphic to the ring ℤ√2 of Mathlib by x ↦ √2. The norm and the image of the directed comparison are computed in these coordinates. The file, its statements, hints and check are given in full. Full text: [records/units/T926.md](records/units/T926.md). *(after: T709)*
  - Acceptance: just test-file on Coordinates.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the two homomorphisms and the unique coordinates.

### U117 (T927) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/NormValues.lean`
- [x] T927 The norm in the two presentations. Agent: open-high. The norm over ℤ of a + bx is a² − 2b², and the norm of c + dy is c² + 2cd − d². The isomorphism i of the two rings has N(i(z)) = N(z). The elements 1 + x and y have the norm −1. These are the acceptance values of T385 and the first equation of T386. The file, its statements, hints and check are given in full. Full text: [records/units/T927.md](records/units/T927.md). *(after: T926)*
  - Acceptance: just test-file on NormValues.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the invariance, the two norm forms and the value -1.

### U118 (T928) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/UnitGroups.lean`
- [x] T928 The isomorphism of the two rings on the groups of units. Agent: open-standard. The isomorphism i of the two rings gives an isomorphism of the groups of units that is compatible with the inclusions into the rings. It sends the unit 1 + x, whose inverse is x − 1, to the unit y, whose inverse is y − 2. T386 asks that i commutes with the inclusion of the units; the example gives units different from 1 and −1. The file, its statements, hints and check are given in full. Full text: [records/units/T928.md](records/units/T928.md). *(after: T709)*
  - Acceptance: just test-file on UnitGroups.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the inclusions, the image of 1 + x and the squares.

### U119 (T929) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/ReductionSeven.lean`
- [x] T929 The isomorphism of the two rings commutes with the reduction modulo 7. Agent: open-high. The isomorphism i of the two rings gives an isomorphism of the quotients by 7 that is compatible with the reduction of the elements. The homomorphisms ℤ[x]/(x² − 2) → ℤ/7 send x to 3 or 4, those of the second ring send y to 4 or 5, and the homomorphism with x ↦ r corresponds under i to the one with y ↦ r + 1. T386 asks for this equation and for the correspondence of the roots. The file, its statements, hints and check are given in full. Full text: [records/units/T929.md](records/units/T929.md). *(after: T709, T710)*
  - Acceptance: just test-file on ReductionSeven.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the reductions, the values at x and y and the correspondence of the homomorphisms.

### U120 (T930) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/DirectedImage.lean`
- [x] T930 The directed comparison is injective and its image has index 2. Agent: open-high. The homomorphism ℤ[u]/(u² − 8) → ℤ[x]/(x² − 2), u ↦ 2x, sends a + bu to a + 2bx. It is injective. An element a + bx lies in the image if and only if b is even; the image has the index 2, and x is not in it. This shows that the directed comparison of T386 has no inverse. The file, its statements, hints and check are given in full. Full text: [records/units/T930.md](records/units/T930.md). *(after: T926)*
  - Acceptance: just test-file on DirectedImage.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values, the injectivity, the image and the index 2.

### U121 (T385) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Statements.lean`
- [ ] T385 New comparison of two presentations: ℤ[x]/(x² − 2) and ℤ[y]/(y² − 2y − 1). Agent: frontier. Delivered by units: the isomorphism i that sends x to y − 1, its inverse, which sends y to x + 1, and the directed comparison ℤ[u]/(u² − 8) → ℤ[x]/(x² − 2), u ↦ 2x (T708, T709); the roots modulo 7 and the two norm forms (T710); the coordinates (T926); the operations: the norm (T927), the reduction modulo 7 (T929) and the group of units (T928); and the image of the directed comparison (T930). In the bases (1, x) and (1, y) the matrix of i is (1, −1; 0, 1), which is not the identity. Source: Mathlib `AdjoinRoot`, `Algebra.norm`. Define here in `Statements.lean` the proposition `Presentations.completeInterface`, the conjunction of the equations of T386 and of the statements of the eight units. *(after: T708, T709, T710, T926, T927, T928, T929, T930)*
  - Acceptance: just test-file on Statements.lean passes. The norms are a² − 2b² for a + bx and c² + 2cd − d² for c + dy.

### U122 (T386) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Presentations/Proofs.lean`
- [ ] T386 Prove `Presentations.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. N(i(z)) = N(z) is T927; that i commutes with the reduction modulo 7 is T929 and with the inclusion of the units T928; the equations i⁻¹ ∘ i = id and i ∘ i⁻¹ = id are in T709. The directed comparison is injective and its image has index 2, by T930; it has no inverse in the interface. *(after: T385)*
  - Acceptance: just test-file on Proofs.lean passes. i(1 + x) = y, and both have norm −1; the roots 3 and 4 of x² − 2 modulo 7 go to the roots 4 and 5 of y² − 2y − 1; x is not in the image of the directed comparison.

### U123 (T711) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Definitions.lean`
- [x] T711 The index of an element in a disjoint family of sets. Agent: open-high. For a family A : I → P(X) with A_i ∩ A_j = ∅ for i ≠ j the map ind from the union to I has x ∈ A_{ind(x)}, and x ∈ A_i implies ind(x) = i. An injective map e : J → I gives the disjoint family A ∘ e, and a map g : Y → X gives the disjoint family g⁻¹(A_i). This is the operation of the example, with the first two laws of T388. The file, its statements, hints and check are given in full. Full text: [records/units/T711.md](records/units/T711.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on membership and uniqueness.

### U124 (T712) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/TwoAdicFamily.lean`
- [x] T712 The positive integers by the exact power of 2. Agent: open-high. The sets A_i = {n ≥ 1 : 2^i divides n and 2^(i+1) does not} for i ∈ ℕ are disjoint in pairs and their union is the set of the positive integers. The number 12 lies in A_2 and 7 lies in A_0. This is the infinite family of the acceptance of T387 and T388, admitted by a proof and not by a decision. The file, its statements, hints and check are given in full. Full text: [records/units/T712.md](records/units/T712.md).
  - Acceptance: just test-file on TwoAdicFamily.lean passes, and the check command of the record prints `accepted`. It repeats the statements on disjointness and the union.

### U125 (T713) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Refusals.lean`
- [x] T713 Refused families and a finite family that is decided. Agent: open-standard. The multiples of 2 and the multiples of 3 are not disjoint, because both contain 6. The subsets {0, 1} and {2} of Fin 4 are disjoint. If e(i) = e(j) for i ≠ j and A_{e(i)} is not empty, then A ∘ e is not disjoint in pairs. These are the negative examples of T388 and its finite example. The file, its statements, hints and check are given in full. Full text: [records/units/T713.md](records/units/T713.md).
  - Acceptance: just test-file on Refusals.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the witness 6 and the finite family.

### U126 (T931) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/ReindexLaws.lean`
- [x] T931 The index of a disjoint family is compatible with reindexing and with inverse images. Agent: open-high. Let A be a disjoint family of subsets of X with the index set I, and let ind_A(x) be the index i with x ∈ A_i. For an injective map e : J → I one has ind_A(x) = e(ind_{A∘e}(x)). For a map g : Y → X the index of y in the family g⁻¹(A_i) is ind_A(g(y)). The fibre of ind_A over i is A_i, so the union is the disjoint sum of the A_i. These are the two equations of T388 and the later use of the index. The file, its statements, hints and check are given in full. Full text: [records/units/T931.md](records/units/T931.md). *(after: T711)*
  - Acceptance: just test-file on ReindexLaws.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two equations of the index, the union and the fibres.

### U127 (T932) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/FiniteDecision.lean`
- [x] T932 The decision whether a finite family of finite sets is disjoint. Agent: open-high. For a finite index set I and finite subsets A_i of X the finite set of the triples (i, j, x) with i ≠ j and x ∈ A_i ∩ A_j is computed. The family is disjoint in pairs if and only if this set is empty. The family {0, 1}, {2} in Fin 4 has no such triple; for {2, 4, 6}, {3, 6} the triples are (0, 1, 6) and (1, 0, 6). This is the decision of T387, in which a refusal shows a common element. The file, its statements, hints and check are given in full. Full text: [records/units/T932.md](records/units/T932.md).
  - Acceptance: just test-file on FiniteDecision.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the meaning of a witness, the criterion and the two examples.

### U128 (T933) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/TwoAdicIndex.lean`
- [x] T933 The index in the family of the exact powers of 2 is the exponent of 2. Agent: open-standard. Let A_i be the set of the n ≥ 1 with 2^i dividing n and 2^(i+1) not dividing n. The family is disjoint with the infinite index set ℕ, its union is the set of the positive integers, and the index of n is the exponent of 2 in n. The index of 12 is 2, and the index of 7 is 0. This is the acceptance example of T387 and T388 with an infinite index set. The file, its statements, hints and check are given in full. Full text: [records/units/T933.md](records/units/T933.md). *(after: T711, T712)*
  - Acceptance: just test-file on TwoAdicIndex.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the union, the exponent of 2 and the indices of 12 and 7.

### U129 (T387) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Statements.lean`
- [ ] T387 New operation with a condition on a family: the index of a disjoint family. Agent: frontier. Delivered by units: for a set I, a family A : I → P(X) and a proof h that A_i ∩ A_j = ∅ for i ≠ j the map ind : ⋃ A_i → I that sends x to the unique i with x ∈ A_i, the family A ∘ e for an injective map e : J → I and the family g⁻¹(A_i) (T711); an infinite family (T712) with its index (T933); two refused families and a finite one (T713); the decision of h, only for finite I and finite decidable A_i, with a common element as the witness of a refusal (T932); the laws of the index (T931). The index set can be infinite. Define here in `Statements.lean` the proposition `BindersAdmission.completeInterface`, the conjunction of the equations of T388 and of the statements of the six units. *(after: T711, T712, T713, T931, T932, T933)*
  - Acceptance: just test-file on Statements.lean passes. The family A_i = {n ≥ 1 : 2^i divides n and 2^(i+1) does not} on ℕ is admitted by a proof.

### U130 (T388) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/BindersAdmission/Proofs.lean`
- [ ] T388 Prove `BindersAdmission.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. ind_A(x) = e(ind_{A∘e}(x)) for x in the union over J, the naturality for a map of sets g : Y → X with the family g⁻¹(A_i), and the partition of the union by the fibres of ind, in which the result is used, are T931; x ∈ A_{ind(x)} is in T711. *(after: T387)*
  - Acceptance: just test-file on Proofs.lean passes. In the family of T387 the index of 12 is 2 and of 7 is 0; the family of the multiples of 2 and the multiples of 3 is refused with the witness 6; the finite family {0, 1}, {2} in Fin 4 is decided; e that is not injective is refused.

### U131 (T714) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Definitions.lean`
- [x] T714 The lifts of a homomorphism and the action of the homomorphisms to the kernel. Agent: open-high. For q : E → B and h : X → B homomorphisms of abelian groups let Lift(q, h) = {k : X → E : q ∘ k = h}. The group Hom(X, ker q) acts by (t + k)(x) = t(x) + k(x). Two lifts k, l have the difference k − l in Hom(X, ker q), and k = (k − l) + l and (t + k) − k = t. The four laws say that Lift(q, h) is empty or a torsor, the first theorem of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T714.md](records/units/T714.md).
  - Acceptance: just test-file on Definitions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the four laws of the torsor.

### U132 (T715) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/ResidueFour.lean`
- [x] T715 Lifts through the reduction ℤ/4 → ℤ/2. Agent: open-high. Let q : ℤ/4 → ℤ/2 be the reduction. The endomorphisms k of ℤ/4 with q ∘ k = q are those with k(1) = 1 or k(1) = 3. No homomorphism k : ℤ/2 → ℤ/4 has q ∘ k = id. The pullback of q along q has 8 elements. Multiplication by 3 exchanges 1 and 3 and respects q. These are the acceptance values of T389 and T390. The file, its statements, hints and check are given in full. Full text: [records/units/T715.md](records/units/T715.md).
  - Acceptance: just test-file on ResidueFour.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two lifts, the refused lift and the number 8.

### U133 (T934) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/PullbackSections.lean`
- [x] T934 The pullback of a homomorphism, its mediator, and lifts as sections. Agent: open-high. For homomorphisms q : E → B and h : X → B of abelian groups let P = {(x, e) : h(x) = q(e)}. For s : T → X and t : T → E with h ∘ s = q ∘ t there is exactly one homomorphism T → P with the composites s and t, namely x ↦ (s x, t x). The lifts of h through q correspond to the sections of the projection P → X. This is the pullback of T389 and the first statement of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T934.md](records/units/T934.md). *(after: T714)*
  - Acceptance: just test-file on PullbackSections.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the square, the unique mediator and the condition of the pullback.

### U134 (T935) — 1h [open-standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/LiftAction.lean`
- [x] T935 Homomorphisms over the base and maps of the source act on lifts. Agent: open-standard. Let k : X → E be a lift of h : X → B through q : E → B. A homomorphism g : E → E′ over B sends k to the lift g ∘ k, and a homomorphism r : X′ → X sends k to the lift k ∘ r of h ∘ r. Both actions respect identities and composites, they commute, and the difference of two lifts k and l goes to g ∘ (k − l) and to (k − l) ∘ r. T390 asks for these two actions. The file, its statements, hints and check are given in full. Full text: [records/units/T935.md](records/units/T935.md). *(after: T714)*
  - Acceptance: just test-file on LiftAction.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the laws of the two actions and the differences.

### U135 (T936) — 1h [open-high]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/LiftsResidueFour.lean`
- [x] T936 The two lifts of the reduction ℤ/4 → ℤ/2 and the group Hom(ℤ/4, {0, 2}). Agent: open-high. Let q : ℤ/4 → ℤ/2 be the reduction. Its lifts through itself are the identity and the multiplication by 3. The kernel of q is {0, 2}, and Hom(ℤ/4, {0, 2}) has 2 elements; its element a ↦ 2a sends the first lift to the second. The composite with the multiplication by 3 exchanges the two lifts. These are the values of the acceptance of T390. The file, its statements, hints and check are given in full. Full text: [records/units/T936.md](records/units/T936.md). *(after: T714, T715)*
  - Acceptance: just test-file on LiftsResidueFour.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the kernel, the two lifts, the two homomorphisms and the exchange.

### U136 (T389) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Statements.lean`
- [ ] T389 New family of lifts: homomorphisms of abelian groups through a surjection. Agent: frontier. Delivered by units: for q : E → B and h : X → B of abelian groups the set Lift(q, h) = {k : X → E : q ∘ k = h} with the action of Hom(X, ker q) by addition and the difference of two lifts (T714), the lifts through ℤ/4 → ℤ/2 (T715, T936), the pullback P = X ×_B E with its two projections, for every (s, t) with h ∘ s = q ∘ t the mediator (s, t), and the lifts as sections (T934), and the action of homomorphisms (T935). In the interface q is a surjection; the units do not need this. A lift is an argument of the later operations; none is chosen by the interface. Define here in `Statements.lean` the proposition `StructuredLifts.completeInterface`, the conjunction of the equations of T390 and of the statements of the five units. *(after: T714, T715, T934, T935, T936)*
  - Acceptance: just test-file on Statements.lean passes. For q : ℤ/4 → ℤ/2 and h = q there are the lifts k(1) = 1 and k(1) = 3.

### U137 (T390) — 1h [frontier]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/StructuredLifts/Proofs.lean`
- [ ] T390 Prove `StructuredLifts.completeInterface_proved` and register the declarations with the bodies of the derived operations. Agent: frontier. That the lifts correspond to the sections of P → X and that the mediator is the unique map with the two equations are T934; that a homomorphism g : E → E′ over B and a map X′ → X act on the lifts is T935; that Lift(q, h) is empty or a torsor under Hom(X, ker q) is given by the four laws of T714; the values of the acceptance are T715 and T936. *(after: T389)*
  - Acceptance: just test-file on Proofs.lean passes. For q : ℤ/4 → ℤ/2 and h = id of ℤ/2 there is no lift; for h = q the pullback has 8 elements, the group Hom(ℤ/4, {0, 2}) has 2 elements, and multiplication by 3 on ℤ/4 exchanges the two lifts; an operation without a chosen lift is refused.

### U138 (T391) — 3h [standard]
Paths: `LeanCategories/Catalogue/Semantics/Independent/FullExtensionTrials/Release.lean`, `LeanCategories/All.lean`
- [ ] T391 State and prove `CasCatalogue.Independent.FullExtensionTrials.completeRelease`, the conjunction of the nine propositions `completeInterface` with the registered row of each declaration. `Release.lean` imports every file of the nine directories, and `LeanCategories/All.lean` imports `Release.lean`. Write the export of T020 for this revision. *(after: T374, T376, T378, T380, T382, T384, T386, T388, T390, T617)*
  - Acceptance: just test-file on Release.lean passes; the comparison of the export with the export of the previous revision has only added rows; no file outside the nine directories, the export and the import list differs.

### U139 (T616) — 3h [standard]
Paths: `Integration/RegistryConsumer/FullExtensionTrials.lean`, `Integration/RegistryConsumer/lakefile.toml`, `Integration/RegistryConsumer/lake-manifest.json`
- [ ] T616 Use the release from the separate package `Integration/RegistryConsumer` at the revision of T391: construct one object of each of the nine additions, apply one map that is not an identity and use the result in the later operation of the record. *(after: T391)*
  - Acceptance: lake lean FullExtensionTrials.lean in Integration/RegistryConsumer passes with one example for each addition; the old file RegistryConsumer.lean passes without a change.

## Milestone v5.498: Quasi-categories of functors and the cosmos of quasi-categories
- **Deliverable:** the quasi-category of maps B^K for every simplicial set K and quasi-category B, with composition, limits and change of universe
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Model.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 35h

### U140 (T618) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/InnerAnodyne.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T618 Prove that the pushout product of an inner horn inclusion and a boundary inclusion is inner anodyne. Start from `SSet.innerAnodyneExtensions` and `SSet.prodStdSimplex.innerAnodyneExtensions_unionProd_ι` of Mathlib. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204).
  - Acceptance: just test-file on the check module of the record passes. The case Λ²₁ × Δ¹ ∪ Δ² × ∂Δ¹ → Δ² × Δ¹ is an instance; for the outer horn Λ²₀ no such instance is derivable from the statement.

### U141 (T619) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/InnerAnodyne.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T619 Prove that the pushout product of an inner anodyne map with any monomorphism of simplicial sets is inner anodyne, by closure under pushout, transfinite composition and retract. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T618)*
  - Acceptance: just test-file on the check module of the record passes. The statement quantifies over all monomorphisms of small simplicial sets; ∅ → K gives that A × K → B × K is inner anodyne.

### U142 (T620) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/FunctorQuasicategory.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T620 Prove that B^K is a quasi-category for every small simplicial set K and every quasi-category B, and give the adjunction Hom(K, B^A) ≅ Hom(K × A, B), natural in K, A and B, with the simplicial evaluation B^A × A → B. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T619)*
  - Acceptance: just test-file on the check module of the record passes. For K = Δ⁰ the map B → B^K is an isomorphism; the 0-simplices of B^A are the maps A → B and its 1-simplices the maps Δ¹ × A → B.

### U143 (T621) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/FunctorQuasicategory.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T621 Give the enrichment of Q in quasi-categories: composition C^B × B^A → C^A, identities, associativity and unit laws as equations of simplicial maps, with the compatibility with all faces and degeneracies. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T620)*
  - Acceptance: just test-file on the check module of the record passes. The equations are equalities of maps of simplicial sets, not of homotopy classes; on 0-simplices composition is the composition of maps.

### U144 (T622) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Isofibrations.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T622 Define categorical equivalences and isofibrations of quasi-categories. Give the terminal object, small products and cotensors B^K with their enriched universal properties. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T621)*
  - Acceptance: just test-file on the check module of the record passes. The map from the nerve of the groupoid with two isomorphic objects to Δ⁰ is an equivalence and an isofibration; the inclusion of one object into this nerve is an equivalence and no isofibration.

### U145 (T623) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Isofibrations.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T623 Prove that pullbacks of isofibrations and limits of countable towers of isofibrations exist in Q with their enriched universal properties, and that isofibrations are closed under composition, products, pullbacks and limits of towers. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T622)*
  - Acceptance: just test-file on the check module of the record passes. For an isofibration E → B and an equivalence B′ → B the projection of the pullback to E is an equivalence; a strict pullback along the inclusion of an object into the groupoid of the previous record, which is no isofibration, need not be equivalent to the homotopy pullback: over the other object it is empty.

### U146 (T624) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Isofibrations.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T624 Prove the Leibniz cotensor laws: for a monomorphism K → L and an isofibration E → B the map E^L → E^K ×_{B^K} B^L is an isofibration, and it is a trivial one if the monomorphism is inner anodyne or E → B is trivial. All objects are cofibrant. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T623)*
  - Acceptance: just test-file on the check module of the record passes. For ∂Δ¹ → Δ¹ and E → Δ⁰ the map is E^{Δ¹} → E × E.

### U147 (T625) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/UniverseLift.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T625 For universes u < v give the degreewise lift from u-small to v-small simplicial sets and the natural isomorphisms for points, mapping objects, composition, cotensors and small diagrams. Both universe parameters stay in the types. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T624)*
  - Acceptance: just test-file on the check module of the record passes. The lift of B^A is isomorphic to the power of the lifts, naturally in A and B; the lift of a quasi-category is a quasi-category.

### U148 (T626) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/MappingSpaces.lean`, `LeanCategories/Catalogue/Higher/Checks/Model.lean`
- [ ] T626 Give the core of a quasi-category and the mapping space of two objects with their endpoint equations. Recover `QCat.strictBicategory` of Mathlib as the image of the enrichment under the homotopy category functor on mapping objects. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T624)*
  - Acceptance: just test-file on the check module of the record passes. For the nerve of a category the core is the nerve of its core and the mapping space is the discrete set of arrows; the projection to the homotopy category forgets 2-simplices.

### U149 (T204) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Model.lean`, `LeanCategories/All.lean`
- [ ] T204 State and prove `CasCatalogue.HigherChecks.H204.fullModel`, the conjunction of the statements of this milestone for Q with the comparison of universes, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h204--the-actual-full-higher-model) (H204). *(after: T625, T626)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes; the axiom audit lists only the axioms of Mathlib.

## Milestone v5.499: Nerves of ordinary categories and homotopy fibres
- **Deliverable:** the comparison of ordinary categories with their nerves for functors, limits and all constructors, and homotopy fibres with reindexing
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Nerve.lean, Fibres.lean and OrdinaryRealization.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 41h

### U150 (T627) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveComparison.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T627 Prove the isomorphism N(Fun(C, D)) ≅ Fun(N C, N D) for all categories at their universes. An n-simplex [n] → Fun(C, D) corresponds to the functor [n] × C → D. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218). *(after: T204)*
  - Acceptance: just test-file on the check module of the record passes. On vertices it is the identity on functors, on edges it sends a natural transformation η to the functor [1] × C → D with value η_Y ∘ F(f) on (0 → 1, f : X → Y).

### U151 (T628) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveComparison.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T628 Prove that this isomorphism is compatible with evaluation, identities, composition and whiskering, and is natural in C and D. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218). *(after: T627)*
  - Acceptance: just test-file on the check module of the record passes. The whiskering K ∘ η corresponds to the composite with N(K); the equations hold in every simplicial degree.

### U152 (T629) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveComparison.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T629 Prove that the mapping space of X and Y in N C is the discrete set C(X, Y), and that the core of N C is the nerve of the core of C, with the inverse maps. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218). *(after: T628)*
  - Acceptance: just test-file on the check module of the record passes. The edge of f : X → Y corresponds to f; an edge is in the core exactly when f is an isomorphism.

### U153 (T630) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveLimits.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T630 Prove for a diagram d : J → C that a cone is a limit cone in C exactly when its nerve is a limit cone of N(d) in N C, with legs, mediators and uniqueness, and the dual statement for colimits. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218). *(after: T629)*
  - Acceptance: just test-file on the check module of the record passes. The statement is about constructions inside N C; the acceptance contains the product of two sets and the coequalizer of two maps. No statement on an inclusion of N C into another quasi-category is made.

### U154 (T631) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveConstructors.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T631 Prove the comparisons of N with products, arrow categories, opposites, cores, slices and coslices with both directions, the projections and naturality. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors). *(after: T629)*
  - Acceptance: just test-file on the check module of the record passes. An n-simplex of N(C/c) is a chain x₀ → … → xₙ → c; the opposite reverses the order of the vertices.

### U155 (T632) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveConstructors.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T632 For F : C → Sets prove that the nerve of the category of elements is the left fibration over N C whose n-simplices are pairs of a chain c₀ → … → cₙ and x₀ ∈ F(c₀). Prove its fibres and its transport. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors). *(after: T631)*
  - Acceptance: just test-file on the check module of the record passes. The fibre over c is the discrete set F(c) and the transport along f : c → c′ is F(f).

### U156 (T633) — 2h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/NerveConstructors.lean`, `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`
- [ ] T633 Prove the comparison for full subcategories and for the category of monomorphisms of sets: the n-simplices are the chains of the ambient category whose objects satisfy the condition. Section [higher-obligations.md](higher-obligations.md#fixed-ordinary-comparison-for-each-literal-a-row) (the table of the constructors). *(after: T631)*
  - Acceptance: just test-file on the check module of the record passes. For subsets of a set X the total category of monomorphisms is used, not the set of isomorphism classes.

### U157 (T218) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Nerve.lean`, `LeanCategories/All.lean`
- [ ] T218 State and prove `CasCatalogue.HigherChecks.H218.nerve`, the conjunction of the statements on nerves, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h218--ordinary-nerve-and-diagram-comparisons) (H218). *(after: T630, T632, T633)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes.

### U158 (T634) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean`, `LeanCategories/Catalogue/Higher/Checks/Fibres.lean`
- [ ] T634 For p : E → C and x : Δ⁰ → C construct the homotopy fibre from E, the paths of isomorphisms in C and x, with its projections, the comparison cell and the universal property for full mapping quasi-categories. For F : D → C construct F*E in the same way. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213). *(after: T204)*
  - Acceptance: just test-file on the check module of the record passes. An object of the fibre is e ∈ E with an equivalence p(e) ≃ x; the fibre is a quasi-category whose edges need not be invertible.

### U159 (T635) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean`, `LeanCategories/Catalogue/Higher/Checks/Fibres.lean`
- [ ] T635 Prove (F*E)_d ≃ E_{F(d)} naturally, id*E ≃ E, G*F*E ≃ (F ∘ G)*E, and the coherence of these equivalences for units and for three composable functors. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213). *(after: T634)*
  - Acceptance: just test-file on the check module of the record passes. The equivalences are maps with inverse and homotopies; for an isofibration p the strict pullback is equivalent to F*E.

### U160 (T636) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Truncation.lean`, `LeanCategories/Catalogue/Higher/Checks/Fibres.lean`
- [ ] T636 Define n-truncated functors p for n ≥ −1 by the condition on Map(K, E) → Map(K, C) for every test quasi-category K. Prove stability under base change and finite intersections. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213). *(after: T635)*
  - Acceptance: just test-file on the check module of the record passes. For n = −1 the fibres of the maps of mapping spaces are empty or contractible; a replete fully faithful inclusion of categories gives a (−1)-truncated functor of nerves.

### U161 (T637) — 2h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/HomotopyFibres.lean`, `LeanCategories/Catalogue/Higher/Checks/Fibres.lean`
- [ ] T637 Prove the control: in the groupoid with two objects 0 and 1 and one arrow between each pair, the homotopy fibre of the inclusion of {0} over 1 is contractible and the strict fibre is empty. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213). *(after: T635)*
  - Acceptance: just test-file on the check module of the record passes. Both statements are theorems on the same functor.

### U162 (T213) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Fibres.lean`, `LeanCategories/All.lean`
- [ ] T213 State and prove `CasCatalogue.HigherChecks.H213.fibres`, the conjunction of the statements on homotopy fibres, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h213--homotopy-fibres-and-coherent-reindexing) (H213). *(after: T636, T637)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes.

## Milestone v5.500: Ordinary classifiers in quasi-categories and the interpretation of expressions
- **Deliverable:** the comparison of ordinary classifiers with homotopy fibres and the theorem that two interpretations of an expression agree
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean and GenericAdequacy.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 36h

### U163 (T638) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/OrdinaryClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean`
- [ ] T638 Prove that the ordinary classifier with objects (e, α : p(e) ≅ x) is the homotopy fibre of N(p) by (e, α) ↦ (e, N α); an arrow u goes to its edge with α′ ∘ p(u) = α. Give the inverse and the compatibility with reindexing. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219). *(after: T213, T218)*
  - Acceptance: just test-file on the check module of the record passes. For the forgetful functor from groups to sets the fibre over a set X with 2 elements has objects (G, bijection G ≅ X) and only identities as automorphisms.

### U164 (T639) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Truncation.lean`, `LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean`
- [ ] T639 Give the 0-truncation of spaces with its unit and prove Map(τ₀X, S) ≃ Map(X, S) for every space X and every 0-truncated S, naturally. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219). *(after: T213)*
  - Acceptance: just test-file on the check module of the record passes. For X = N of a groupoid, τ₀X is its set of isomorphism classes.

### U165 (T640) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/Truncation.lean`, `LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean`
- [ ] T640 Prove the control: the homotopy pushout of Δ⁰ ← {0, 1} → Δ⁰ in spaces has fundamental group ℤ, and the pushout of sets has one element. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219). *(after: T639)*
  - Acceptance: just test-file on the check module of the record passes. The comparison map from the homotopy pushout to the set pushout is no equivalence; the statements on colimits of sets do not change.

### U166 (T219) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean`, `LeanCategories/All.lean`
- [ ] T219 State and prove `CasCatalogue.HigherChecks.H219.ordinaryClassifiers`, the conjunction of the statements on ordinary classifiers and truncation, and register the declarations. Section [higher-obligations.md](higher-obligations.md#h219--ordinary-classifiers-and-truncation-observations) (H219). *(after: T638, T640)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes.

### U167 (T206) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean`, `LeanCategories/All.lean`
- [ ] T206 State and prove `CasCatalogue.HigherChecks.H206.ordinaryRealization`, the conjunction of T218 and T219 with all endpoints, inverse maps and mediators, and register it. Section [higher-obligations.md](higher-obligations.md#h206--the-exact-ordinary-realization) (H206). *(after: T218, T219)*
  - Acceptance: just test-file on the check module of the record passes. The interpretation of the expressions of T006 in nerves elaborates for every category row of the snapshot.

### U168 (T641) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Adequacy.lean`, `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`
- [ ] T641 Let M and H be two realizations of the expression language with comparisons on contexts and results and for every primitive. Construct the comparison I_T ∘ ⟦e⟧_M ≃ ⟦e⟧_H ∘ I_Γ by recursion on e for application, projection, identity and composition. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T008, T603)*
  - Acceptance: just test-file on the check module of the record passes. The hypotheses are the typed comparisons of the primitives and are arguments of the theorem; the case of a composite is the pasting of the two squares.

### U169 (T642) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Adequacy.lean`, `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`
- [ ] T642 Extend the comparison to public constructors and prove its compatibility with dependent substitution: c_{e[σ]} = c_e[σ] for every σ : Δ → Γ. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T641)*
  - Acceptance: just test-file on the check module of the record passes. The equation contains the transport of the parameters; it is proved for composites of two substitutions.

### U170 (T643) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Adequacy.lean`, `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`
- [ ] T643 Extend the comparison to cells, diagrams and fillers, with the boundary equations. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T642)*
  - Acceptance: just test-file on the check module of the record passes. The pentagon of T003 is compared in the two realizations through its five edges and its 2-cell.

### U171 (T644) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Adequacy.lean`, `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`
- [ ] T644 Extend the comparison to operadic expressions. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T643)*
  - Acceptance: just test-file on the check module of the record passes. The associative operad gives the comparison of the categories of monoids of the two realizations.

### U172 (T645) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Adequacy.lean`, `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`
- [ ] T645 Prove the laws of continuations: for K : C → D the comparison of K(d) is (η_K) ∘ H(K)(c_d) = N(K)(c_d) ∘ (η_K), and two composable continuations paste. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T643)*
  - Acceptance: just test-file on the check module of the record passes. The two formulas for the comparison of K(d) are proved equal by naturality of η_K.

### U173 (T217) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean`, `LeanCategories/All.lean`
- [ ] T217 State and prove `CasCatalogue.HigherChecks.H217.genericCompositionalAdequacy` for the full expression language and register it. Section [higher-obligations.md](higher-obligations.md#h217--independently-assignable-compositional-theorem) (H217). *(after: T644, T645)*
  - Acceptance: just test-file on the check module of the record passes. The statement has the comparisons of the primitives as only hypotheses; it does not state that they hold for a particular category.

## Milestone v5.501: Classifiers of operations, extensions and operadic algebras
- **Deliverable:** the classifiers of operations and of extensions along a boundary, and algebras over a cellular operad as a limit of stages
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Classifiers.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 42h

### U174 (T647) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/Operations.lean`
- [ ] T647 For a quasi-category C with finite products and n ≥ 0 construct Op_n(C) as the homotopy pullback of Fun(Δ¹, C) → C × C along X ↦ (Xⁿ, X). Prove that its fibre over X is Map_C(Xⁿ, X). Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214). *(after: T213)*
  - Acceptance: just test-file on the check module of the record passes. For n = 0 the fibre is Map(1, X), for n = 2 the binary operations; X ↦ Map(Xⁿ, X) is not stated to be a functor for all maps.

### U175 (T648) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/Operations.lean`
- [ ] T648 Prove the universal property of Op_n(C) for full mapping quasi-categories. A morphism from (X, m) to (Y, m′) is f with a homotopy f ∘ m ≃ m′ ∘ fⁿ. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214). *(after: T647)*
  - Acceptance: just test-file on the check module of the record passes. For C = N(Sets) and n = 2 the comparison of T003 with magmas is recovered.

### U176 (T649) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/OperationClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/Operations.lean`
- [ ] T649 Construct the homotopy limit of a finite diagram of classifiers with all its structure maps and prove its universal property for cones. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214). *(after: T648)*
  - Acceptance: just test-file on the check module of the record passes. Two operations on one object with a common carrier are the pullback over C; a diagram with a third compatibility map gives another limit than its cospan.

### U177 (T214) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Operations.lean`, `LeanCategories/All.lean`
- [ ] T214 State and prove `CasCatalogue.HigherChecks.H214.operations`, the conjunction of the statements on operation classifiers, and register it. Section [higher-obligations.md](higher-obligations.md#h214--operation-classifiers) (H214). *(after: T649)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than finite products.

### U178 (T650) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/ExtensionClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/Boundaries.lean`
- [ ] T650 For a monomorphism i : K₀ → K, a quasi-category A and b : B → Fun(K₀, A) construct Ext_i(b) as the homotopy pullback of Fun(K, A) → Fun(K₀, A) along b. Prove the universal property and the restriction equation. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215). *(after: T213)*
  - Acceptance: just test-file on the check module of the record passes. For ∂Δ¹ → Δ¹ and b = (x, y) the fibre is the mapping space of x and y; for the boundary of the pentagon the fibre is the space of fillers.

### U179 (T651) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/ExtensionClassifiers.lean`, `LeanCategories/Catalogue/Higher/Checks/Boundaries.lean`
- [ ] T651 Prove that Ext is natural for maps of the data (i, b) and that extensions along K₀ → K₁ → K₂ paste, with the coherence for three steps. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215). *(after: T650)*
  - Acceptance: just test-file on the check module of the record passes. The data of an extension contain the filler; the two composites of a square alone do not determine it.

### U180 (T215) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Boundaries.lean`, `LeanCategories/All.lean`
- [ ] T215 State and prove `CasCatalogue.HigherChecks.H215.boundaries`, the conjunction of the statements on extension classifiers, and register it. Section [higher-obligations.md](higher-obligations.md#h215--boundary-extension-classifiers) (H215). *(after: T651)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis other than the universes.

### U181 (T653) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/CellularOperads.lean`, `LeanCategories/Catalogue/Higher/Checks/Operads.lean`
- [ ] T653 Define the presentation of an ∞-operad O by cells: stages O_r, each obtained from the previous one by attaching free cells along given maps, with colours, and an equivalence of O with the homotopy colimit of the stages. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T214, T215)*
  - Acceptance: just test-file on the check module of the record passes. The associative operad has the presentation by associahedra: one cell for each arity n ≥ 2, attached along its boundary; the pentagon is the cell of arity 4.

### U182 (T654) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/CellularOperads.lean`, `LeanCategories/Catalogue/Higher/Checks/Operads.lean`
- [ ] T654 For a symmetric monoidal ∞-category 𝓜 prove that Alg_{O_{r+1}}(𝓜) is the homotopy pullback of Alg_{O_r}(𝓜) along the restriction from the cells to their boundaries. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T653)*
  - Acceptance: just test-file on the check module of the record passes. For arity 3 the new datum is a homotopy between m(m × 1) and m(1 × m); no completeness of 𝓜 is assumed.

### U183 (T655) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/CellularOperads.lean`, `LeanCategories/Catalogue/Higher/Checks/Operads.lean`
- [ ] T655 Prove Alg_O(𝓜) ≃ holim_r Alg_{O_r}(𝓜) and Map(O, End(X)) ≃ holim_r Map(O_r, End(X)) for a family X of objects indexed by the colours. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T654)*
  - Acceptance: just test-file on the check module of the record passes. The projections of the limits are the restrictions to the stages; for one colour X is one object.

### U184 (T656) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/CellularOperads.lean`, `LeanCategories/Catalogue/Higher/Checks/Operads.lean`
- [ ] T656 Prove naturality of both equivalences for maps of presentations and for strong symmetric monoidal functors, with restriction and substitution of parameters. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T655)*
  - Acceptance: just test-file on the check module of the record passes. No preservation of limits by the functor is assumed or stated.

### U185 (T657) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/CellularOperads.lean`, `LeanCategories/Catalogue/Higher/Checks/Operads.lean`
- [ ] T657 Compare the result at 𝓜 = N(Sets) and the associative operad with the monoids and with the pentagon classifier of T003. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T656)*
  - Acceptance: just test-file on the check module of the record passes. The A∞-algebras in sets are the monoids; the fillers of the pentagon are unique there.

### U186 (T216) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Operads.lean`, `LeanCategories/All.lean`
- [ ] T216 State and prove `CasCatalogue.HigherChecks.H216.operads` for every presentation and every symmetric monoidal ∞-category of the stated universes, and register it. Section [higher-obligations.md](higher-obligations.md#h216--complete-cellular-operad-matching) (H216). *(after: T657)*
  - Acceptance: just test-file on the check module of the record passes. The theorem quantifies over the presentation; the associative operad is an instance.

### U187 (T205) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Classifiers.lean`, `LeanCategories/All.lean`
- [ ] T205 State and prove `CasCatalogue.HigherChecks.H205.classifiers`, the conjunction of T213, T214, T215 and T216 with their comparisons to ordinary categories, and register it. Section [higher-obligations.md](higher-obligations.md#h205--classifier-fibres-boundaries-and-higher-coherences) (H205). *(after: T213, T214, T215, T216)*
  - Acceptance: just test-file on the check module of the record passes. Each of the four statements is used at its full generality.

## Milestone v5.502: The derived ∞-category of a ring and homology
- **Deliverable:** the localization of complexes at quasi-isomorphisms as a stable ∞-category, with homology, cones and their comparison to the ordinary constructions
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/StableModel.lean and SelectedHomologyCone.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 43h

### U188 (T658) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModelStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`
- [ ] T658 Construct 𝓓(R) and L : N(Ch(R)) → 𝓓(R) and prove Fun(𝓓(R), E) ≃ Fun_W(N Ch(R), E) for every ∞-category E, naturally in E. The ordinary complexes, kernels, images and homology are those of the items `081.*` and `027.*` of the category catalogue (labels v2.85 and v3.74). Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T204, T206)*
  - Acceptance: just test-file on the check module of the record passes. The equivalence is one of quasi-categories of functors; a functor that sends quasi-isomorphisms to equivalences factors, with a contractible space of factorizations.

### U189 (T659) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`
- [ ] T659 Prove that 𝓓(R) has a zero object, finite limits and colimits, and that a square is a pushout exactly when it is a pullback. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T658)*
  - Acceptance: just test-file on the check module of the record passes. The loops of the suspension of an object are the object, by the unit of the adjunction.

### U190 (T660) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`
- [ ] T660 Prove that L sends the zero complex to the zero object, the shift C[1] to the suspension and the cone sequence of a chain map to a cofibre sequence. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T659)*
  - Acceptance: just test-file on the check module of the record passes. The signs are those of the differential of the shifted complex, −d.

### U191 (T661) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedInfinityCategory.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`
- [ ] T661 Prove that the homotopy category of 𝓓(R) is `DerivedCategory` of Mathlib for left R-modules, by an equivalence that commutes with L and `DerivedCategory.Q` and with the triangles. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T660)*
  - Acceptance: just test-file on the check module of the record passes. The statement is about the homotopy category; the higher mapping spaces of 𝓓(R) stay part of the interface.

### U192 (T662) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedHeart.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`
- [ ] T662 Prove that the heart of the standard t-structure is the category of left R-modules and define H_n : 𝓓(R) → N(Mod_R), with H_n = H^{−n} in cohomological notation. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T661)*
  - Acceptance: just test-file on the check module of the record passes. A module in degree 0 has H₀ equal to itself and H_n = 0 for n ≠ 0; H_n(X[1]) = H_{n−1}(X).

### U193 (T369) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/StableModelStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/StableModel.lean`, `LeanCategories/All.lean`
- [ ] T369 State and prove `CasCatalogue.HigherChecks.H369.stableModel`, the conjunction of the statements on 𝓓(R) for every ring and universe, and register it. Section [higher-obligations.md](higher-obligations.md#h369--the-actual-stable-model-before-selected-catalogue-comparisons) (H369). *(after: T662)*
  - Acceptance: just test-file on the check module of the record passes. The theorem has no hypothesis on R other than being a ring.

### U194 (T664) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedHomology.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyConeStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T664 For a complex C and n ∈ ℤ give Z_n → C_n (kernel of d_n), C_{n+1} → B_n → C_n (image of d_{n+1}), B_n → Z_n → H_n (cokernel) and, for a chain map, the unique induced maps with their four squares. Compare them with the homology of Mathlib, defined as cokernel of C_{n+1} → Z_n, by maps in both directions. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T369)*
  - Acceptance: just test-file on the check module of the record passes. For ℤ → ℤ, multiplication by 2, H₀ = ℤ/2; homotopic maps induce the same map on H_n; exactness is equality of subobjects.

### U195 (T665) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedHomology.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T665 Construct the equivalence χ : H_n → H_n ∘ L, natural in the complex, and the map Z_n(C) → H_n(L C) with its equation on boundaries and its universal property as cokernel. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T664)*
  - Acceptance: just test-file on the check module of the record passes. For f : C → D: H_n(L f) ∘ χ_C = χ_D ∘ H_n(f); the class of a cycle z goes to the class of f(z).

### U196 (T666) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedCones.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T666 For a chain map f : C → D let C(f)ⁿ = Dⁿ ⊕ Cⁿ⁺¹ with d(y, x) = (dy + f x, −dx). Construct κ_f : L C(f) ≃ cofib(L f), compatible with the inclusion of D and the projection to C[1], and prove the universal property for mapping spaces. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T369)*
  - Acceptance: just test-file on the check module of the record passes. For f = id the cone is contractible; for f : 0 → D it is D.

### U197 (T667) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedCones.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T667 For maps a : C → C′, b : D → D′ and a homotopy h with b f − f′ a = dh + hd give the map of cones (y, x) ↦ (by + hx, ax) and prove that κ is natural for it. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T666)*
  - Acceptance: just test-file on the check module of the record passes. The equation of a chain map is verified for the displayed formula; without the term hx it fails for a square that commutes only up to homotopy.

### U198 (T668) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedCones.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T668 For an augmentation ε : P → M[0] that is a quasi-isomorphism prove that L ε is an equivalence and that κ_ε identifies its cone with 0. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T667)*
  - Acceptance: just test-file on the check module of the record passes. For ℤ → ℤ → ℤ/2 with the first map 2 the cone of ε is acyclic and has no contracting homotopy, because every homomorphism ℤ/2 → ℤ is 0.

### U199 (T669) — 2h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedHomology.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
- [ ] T669 Prove that cycles and boundaries do not factor through 𝓓(R): the complex id : ℤ → ℤ in degrees 1 and 0 is acyclic and has Z₀ = B₀ = ℤ, and the zero complex has Z₀ = B₀ = 0. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T665)*
  - Acceptance: just test-file on the check module of the record passes. The statement: no functor Φ on 𝓓(ℤ) with Φ ∘ L ≅ Z₀ exists.

### U200 (T370) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyConeStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`, `LeanCategories/All.lean`
- [ ] T370 State and prove `CasCatalogue.HigherChecks.H370.selectedHomologyAndCones`, the conjunction of the statements on homology and cones, and register it. Section [higher-obligations.md](higher-obligations.md#h370--selected-homology-quotient-and-cone-comparisons) (H370). *(after: T668, T669)*
  - Acceptance: just test-file on the check module of the record passes. The statement uses the released ordinary families as they are; it has no comparison of primitives as hypothesis.

## Milestone v5.503: Derived tensor product and change of rings
- **Deliverable:** derived change of rings, derived tensor product and Hom with their comparison to the ordinary functors, and the examples over ℤ/2
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 41h

### U201 (T671) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChangeStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`
- [ ] T671 Construct S ⊗^𝐋_R − : 𝓓(R) → 𝓓(S) from K-flat or K-projective replacements and the equivalence α : L(S ⊗_R P) ≃ S ⊗^𝐋_R L(C) for a replacement ε : P → C, natural in maps of replacements and homotopies. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371). *(after: T370)*
  - Acceptance: just test-file on the check module of the record passes. The ordinary functor S ⊗_R − stays defined on all complexes; α has the replacement as an argument.

### U202 (T672) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`
- [ ] T672 Define γ = H_n(α) ∘ χ : H_n(S ⊗_R P) ≅ H_n(S ⊗^𝐋_R L C) and prove its equation on classes of cycles and its naturality. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371). *(after: T671)*
  - Acceptance: just test-file on the check module of the record passes. H_n(S ⊗^𝐋 L f) ∘ γ_P = γ_Q ∘ H_n(S ⊗ u) for a map u of replacements over f.

### U203 (T673) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`
- [ ] T673 For R → S → T prove that T ⊗_S (S ⊗_R P) → T ⊗_R P, t ⊗ (s ⊗ x) ↦ t·p(s) ⊗ x, with inverse t ⊗ x ↦ t ⊗ (1 ⊗ x), induces the comparison of composites, with units, associativity and compatibility with γ. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371). *(after: T672)*
  - Acceptance: just test-file on the check module of the record passes. For R = S = T the comparison is the multiplication isomorphism.

### U204 (T674) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`
- [ ] T674 Prove that a bounded complex of finite free modules is K-flat, so that ε = id is a replacement. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371). *(after: T671)*
  - Acceptance: just test-file on the check module of the record passes. The statement holds for bounded above complexes of flat modules; a module that is not flat, ℤ/2 over ℤ, is refused as its own replacement.

### U205 (T675) — 3h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedScalarChange.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`
- [ ] T675 Compute the example ℤ → ℤ/2 with P = (2 : ℤ → ℤ): ℤ/2 ⊗ P has ℤ/2 in degrees 1 and 0 and differential 0. Section [higher-obligations.md](higher-obligations.md#fixed-separating-control-with-all-actual-maps) (the example). *(after: T672, T674)*
  - Acceptance: just test-file on the check module of the record passes. H₁(ℤ/2 ⊗ P) = ℤ/2 and ℤ/2 ⊗ H₁(P) = 0, so change of rings and homology do not commute.

### U206 (T371) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChangeStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean`, `LeanCategories/All.lean`
- [ ] T371 State and prove `CasCatalogue.HigherChecks.H371.selectedScalarChange`, the conjunction of the statements on change of rings, and register it. Section [higher-obligations.md](higher-obligations.md#h371--selected-scalar-extension-before-homology) (H371). *(after: T673, T675)*
  - Acceptance: just test-file on the check module of the record passes. No statement asserts that change of rings commutes with homology in general.

### U207 (T676) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerivedStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T676 For commutative R construct ⊗^𝐋 on 𝓓(R) with unit, symmetry and associativity, and derived Hom from K-projective replacements, with the adjunction between them. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T371)*
  - Acceptance: just test-file on the check module of the record passes. For free modules in degree 0 the derived tensor product is the ordinary one.

### U208 (T677) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T677 Construct the natural map θ : ι(M) ⊗^𝐋 ι(N) → ι(M ⊗_R N) from the augmentations. Prove θ(ι(m) ⊗ ι(n)) = ι(m ⊗ n), that H₀(θ) is an isomorphism, and that θ is an equivalence exactly when Tor_i(M, N) = 0 for all i > 0. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T676)*
  - Acceptance: just test-file on the check module of the record passes. θ commutes with tensor products of maps, unit, symmetry and associativity.

### U209 (T678) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T678 For bounded complexes of finite free modules prove β : L Tot(C ⊗ D) ≃ L C ⊗^𝐋 L D with the total differential d ⊗ id + (−1)^i id ⊗ d, natural for chain maps and homotopies. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T676)*
  - Acceptance: just test-file on the check module of the record passes. The square of the total differential is 0; H_n(β) ∘ χ is compatible with the classes of cycles.

### U210 (T679) — 4h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T679 Compare Tor_i(M, N) with H_i(ι(M) ⊗^𝐋 ι(N)) and Ext^i(M, N) with π₀ Map(ι(M), ι(N)[i]), for a chosen resolution and naturally in the lifted maps. The fibre M ⊗_R k at a residue field k is H₀ of the derived change of rings. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T677, T678)*
  - Acceptance: just test-file on the check module of the record passes. Tor₁(ℤ/2, ℤ/2) = ℤ/2 and Ext¹(ℤ/2, ℤ) = ℤ/2 over ℤ; the mapping space keeps its higher homotopy.

### U211 (T680) — 2h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T680 Compute θ for M = N = ℤ/2 over ℤ: the derived tensor product has homology ℤ/2 in degrees 0 and 1, the ordinary one only in degree 0; θ is the identity on H₀ and 0 on H₁. Section [higher-obligations.md](higher-obligations.md#fixed-separating-control-with-all-actual-maps) (the example). *(after: T677)*
  - Acceptance: just test-file on the check module of the record passes. θ is not an equivalence, by H₁.

### U212 (T681) — 2h [standard]
Paths: `LeanCategories/CategoryTheory/Higher/DerivedTensor.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
- [ ] T681 Prove for a finitely generated projective module M that evaluation and coevaluation satisfy the triangle equations in 𝓓(R), and that tensor, symmetric, exterior and divided powers of modules are compared through N only. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T676)*
  - Acceptance: just test-file on the check module of the record passes. For M = ℤ/2 over ℤ no coevaluation is stated; no derived power functor is stated.

### U213 (T372) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerivedStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`, `LeanCategories/All.lean`
- [ ] T372 State and prove `CasCatalogue.HigherChecks.H372.selectedTensorAndDerivedObservations`, the conjunction of the statements on tensor products, and register it. Section [higher-obligations.md](higher-obligations.md#h372--selected-tensor-hom-and-derived-observations) (H372). *(after: T679, T680, T681)*
  - Acceptance: just test-file on the check module of the record passes. The hypotheses commutative, flat, projective and bounded stand at the statements that need them.

### U214 (T208) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/DerivedRealizationStatements.lean`, `LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean`, `LeanCategories/All.lean`
- [ ] T208 State and prove `CasCatalogue.HigherChecks.H208.derivedRealization`, the conjunction of T369 to T372, and register it. Section [higher-obligations.md](higher-obligations.md#h208--stablederived-comparison-and-the-existing-complexes) (H208). *(after: T369, T370, T371, T372)*
  - Acceptance: just test-file on the check module of the record passes. The two examples hold in it: ℤ/2 ⊗^𝐋 ℤ/2, and the acyclic complex 0 → ℤ → ℤ → ℤ/2 → 0 without contraction.

## Milestone v5.504: Comparison with nerves, category 001
- **Deliverable:** the comparison of the rows of 001-sets with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 43h

### U215 (T682) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T682 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#001-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#001-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#001-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#001-sets-a07) of 001-sets at all parameters of the [domain of version 0 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U216 (T220) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0.lean`, `LeanCategories/All.lean`
- [ ] T220 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#001-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#001-sets-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#001-sets-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#001-sets-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#001-sets-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#001-sets-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#001-sets-a14) of 001-sets at all parameters of the [domain of version 0 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0). *(after: T206, T217, T682)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V0.completeReduction`, the conjunction for all 14 rows of the version.

### U217 (T683) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1.lean`, `LeanCategories/All.lean`
- [ ] T683 Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#001-sets-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#001-sets-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#001-sets-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#001-sets-a18), [A19](../010-public-api-functorial-transport/api-obligations.md#001-sets-a19), [A20](../010-public-api-functorial-transport/api-obligations.md#001-sets-a20), [A21](../010-public-api-functorial-transport/api-obligations.md#001-sets-a21) of 001-sets at all parameters of the [domain of version 1 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1). *(after: T206, T217, T220)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U218 (T221) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1.lean`, `LeanCategories/All.lean`
- [ ] T221 Prove the comparison with nerves for the rows [A22](../010-public-api-functorial-transport/api-obligations.md#001-sets-a22), [A23](../010-public-api-functorial-transport/api-obligations.md#001-sets-a23), [A24](../010-public-api-functorial-transport/api-obligations.md#001-sets-a24), [A25](../010-public-api-functorial-transport/api-obligations.md#001-sets-a25), [A26](../010-public-api-functorial-transport/api-obligations.md#001-sets-a26), [A27](../010-public-api-functorial-transport/api-obligations.md#001-sets-a27), [A29](../010-public-api-functorial-transport/api-obligations.md#001-sets-a29) of 001-sets at all parameters of the [domain of version 1 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T220. *(after: T206, T217, T220, T683)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V1.completeReduction`, the conjunction for all 28 rows of the version.

### U219 (T222) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2.lean`, `LeanCategories/All.lean`
- [ ] T222 Prove the comparison with nerves for the rows [A28](../010-public-api-functorial-transport/api-obligations.md#001-sets-a28), [A30](../010-public-api-functorial-transport/api-obligations.md#001-sets-a30), [A31](../010-public-api-functorial-transport/api-obligations.md#001-sets-a31), [A32](../010-public-api-functorial-transport/api-obligations.md#001-sets-a32), [A33](../010-public-api-functorial-transport/api-obligations.md#001-sets-a33), [A34](../010-public-api-functorial-transport/api-obligations.md#001-sets-a34), [A35](../010-public-api-functorial-transport/api-obligations.md#001-sets-a35), [A36](../010-public-api-functorial-transport/api-obligations.md#001-sets-a36) of 001-sets at all parameters of the [domain of version 2 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2). For the rows A01–A29 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T221. *(after: T206, T217, T221)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V2.completeReduction`, the conjunction for all 36 rows of the version.

### U220 (T684) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1.lean`, `LeanCategories/All.lean`
- [ ] T684 Prove the comparison with nerves for the rows [A37](../010-public-api-functorial-transport/api-obligations.md#001-sets-a37), [A38](../010-public-api-functorial-transport/api-obligations.md#001-sets-a38), [A39](../010-public-api-functorial-transport/api-obligations.md#001-sets-a39), [A40](../010-public-api-functorial-transport/api-obligations.md#001-sets-a40), [A41](../010-public-api-functorial-transport/api-obligations.md#001-sets-a41), [A42](../010-public-api-functorial-transport/api-obligations.md#001-sets-a42), [A43](../010-public-api-functorial-transport/api-obligations.md#001-sets-a43) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3). *(after: T206, T217, T222)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U221 (T685) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2.lean`, `LeanCategories/All.lean`
- [ ] T685 Prove the comparison with nerves for the rows [A44](../010-public-api-functorial-transport/api-obligations.md#001-sets-a44), [A45](../010-public-api-functorial-transport/api-obligations.md#001-sets-a45), [A46](../010-public-api-functorial-transport/api-obligations.md#001-sets-a46), [A47](../010-public-api-functorial-transport/api-obligations.md#001-sets-a47), [A48](../010-public-api-functorial-transport/api-obligations.md#001-sets-a48), [A49](../010-public-api-functorial-transport/api-obligations.md#001-sets-a49), [A50](../010-public-api-functorial-transport/api-obligations.md#001-sets-a50) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3). *(after: T206, T217, T222, T684)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Part2.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U222 (T223) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3.lean`, `LeanCategories/All.lean`
- [ ] T223 Prove the comparison with nerves for the rows [A51](../010-public-api-functorial-transport/api-obligations.md#001-sets-a51), [A52](../010-public-api-functorial-transport/api-obligations.md#001-sets-a52), [A53](../010-public-api-functorial-transport/api-obligations.md#001-sets-a53), [A54](../010-public-api-functorial-transport/api-obligations.md#001-sets-a54), [A55](../010-public-api-functorial-transport/api-obligations.md#001-sets-a55), [A56](../010-public-api-functorial-transport/api-obligations.md#001-sets-a56) of 001-sets at all parameters of the [domain of version 3 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3). For the rows A01–A36 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T222. *(after: T206, T217, T222, T684, T685)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V3.completeReduction`, the conjunction for all 56 rows of the version.

### U223 (T686) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1.lean`, `LeanCategories/All.lean`
- [ ] T686 Prove the comparison with nerves for the rows [A57](../010-public-api-functorial-transport/api-obligations.md#001-sets-a57), [A58](../010-public-api-functorial-transport/api-obligations.md#001-sets-a58), [A59](../010-public-api-functorial-transport/api-obligations.md#001-sets-a59), [A60](../010-public-api-functorial-transport/api-obligations.md#001-sets-a60), [A61](../010-public-api-functorial-transport/api-obligations.md#001-sets-a61), [A62](../010-public-api-functorial-transport/api-obligations.md#001-sets-a62) of 001-sets at all parameters of the [domain of version 4 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4). *(after: T206, T217, T223)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Part1.lean passes. It contains the conjunction for the 6 rows of the record, without a hypothesis on them.

### U224 (T224) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4.lean`, `LeanCategories/All.lean`
- [ ] T224 Prove the comparison with nerves for the rows [A63](../010-public-api-functorial-transport/api-obligations.md#001-sets-a63), [A64](../010-public-api-functorial-transport/api-obligations.md#001-sets-a64), [A65](../010-public-api-functorial-transport/api-obligations.md#001-sets-a65), [A66](../010-public-api-functorial-transport/api-obligations.md#001-sets-a66), [A67](../010-public-api-functorial-transport/api-obligations.md#001-sets-a67) of 001-sets at all parameters of the [domain of version 4 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4). For the rows A01–A56 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T223. *(after: T206, T217, T223, T686)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V4.completeReduction`, the conjunction for all 67 rows of the version.

### U225 (T225) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5.lean`, `LeanCategories/All.lean`
- [ ] T225 Prove the comparison with nerves for the rows [A68](../010-public-api-functorial-transport/api-obligations.md#001-sets-a68), [A69](../010-public-api-functorial-transport/api-obligations.md#001-sets-a69), [A70](../010-public-api-functorial-transport/api-obligations.md#001-sets-a70), [A71](../010-public-api-functorial-transport/api-obligations.md#001-sets-a71), [A72](../010-public-api-functorial-transport/api-obligations.md#001-sets-a72), [A73](../010-public-api-functorial-transport/api-obligations.md#001-sets-a73), [A74](../010-public-api-functorial-transport/api-obligations.md#001-sets-a74) of 001-sets at all parameters of the [domain of version 5 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5). For the rows A01–A67 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T224. *(after: T206, T217, T224)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V5.completeReduction`, the conjunction for all 74 rows of the version.

### U226 (T226) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6.lean`, `LeanCategories/All.lean`
- [ ] T226 Prove the comparison with nerves for the rows [A75](../010-public-api-functorial-transport/api-obligations.md#001-sets-a75), [A76](../010-public-api-functorial-transport/api-obligations.md#001-sets-a76), [A77](../010-public-api-functorial-transport/api-obligations.md#001-sets-a77), [A78](../010-public-api-functorial-transport/api-obligations.md#001-sets-a78) of 001-sets at all parameters of the [domain of version 6 of 001-sets](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6). For the rows A01–A74 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T225. *(after: T206, T217, T225)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Sets.V6.completeReduction`, the conjunction for all 78 rows of the version.

## Milestone v5.505: Comparison with nerves, categories 002 to 012
- **Deliverable:** the comparison of every row of the categories 002-core-sets to 012-monoids with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 42h

### U227 (T227) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T227 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a04) of 002-core-sets at all parameters of the [domain of version 0 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U228 (T228) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T228 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a07) of 002-core-sets at all parameters of the [domain of version 1 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T227. *(after: T206, T217, T227)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V1.completeReduction`, the conjunction for all 7 rows of the version.

### U229 (T229) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2.lean`, `LeanCategories/All.lean`
- [ ] T229 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a09) of 002-core-sets at all parameters of the [domain of version 2 of 002-core-sets](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T228. *(after: T206, T217, T228)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSets.V2.completeReduction`, the conjunction for all 9 rows of the version.

### U230 (T230) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0.lean`, `LeanCategories/All.lean`
- [ ] T230 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a04) of 003-cardinals at all parameters of the [domain of version 0 of 003-cardinals](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinals.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U231 (T231) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1.lean`, `LeanCategories/All.lean`
- [ ] T231 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a06) of 003-cardinals at all parameters of the [domain of version 1 of 003-cardinals](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T230. *(after: T206, T217, T230)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinals.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U232 (T232) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0.lean`, `LeanCategories/All.lean`
- [ ] T232 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a04) of 004-cardinalities at all parameters of the [domain of version 0 of 004-cardinalities](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Cardinalities.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U233 (T233) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T233 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a08) of 005-finite-sets at all parameters of the [domain of version 0 of 005-finite-sets](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteSets.V0.completeReduction`, the conjunction for all 8 rows of the version.

### U234 (T234) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T234 Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a11) of 005-finite-sets at all parameters of the [domain of version 1 of 005-finite-sets](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T233. *(after: T206, T217, T233)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteSets.V1.completeReduction`, the conjunction for all 11 rows of the version.

### U235 (T235) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T235 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a04), [A06](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a06) of 006-subobjects-sets at all parameters of the [domain of version 0 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U236 (T236) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T236 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a05) of 006-subobjects-sets at all parameters of the [domain of version 1 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T235. *(after: T206, T217, T235)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U237 (T237) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2.lean`, `LeanCategories/All.lean`
- [ ] T237 Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a08) of 006-subobjects-sets at all parameters of the [domain of version 2 of 006-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T236. *(after: T206, T217, T236)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsSets.V2.completeReduction`, the conjunction for all 8 rows of the version.

### U238 (T238) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0.lean`, `LeanCategories/All.lean`
- [ ] T238 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a05) of 007-boolean-algebras at all parameters of the [domain of version 0 of 007-boolean-algebras](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BooleanAlgebras.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U239 (T239) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1.lean`, `LeanCategories/All.lean`
- [ ] T239 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a06) of 007-boolean-algebras at all parameters of the [domain of version 1 of 007-boolean-algebras](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T238. *(after: T206, T217, T238)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BooleanAlgebras.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U240 (T240) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0.lean`, `LeanCategories/All.lean`
- [ ] T240 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a05) of 008-partial-orders at all parameters of the [domain of version 0 of 008-partial-orders](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PartialOrders.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U241 (T241) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1.lean`, `LeanCategories/All.lean`
- [ ] T241 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a06) of 008-partial-orders at all parameters of the [domain of version 1 of 008-partial-orders](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T240. *(after: T206, T217, T240)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PartialOrders.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U242 (T242) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0.lean`, `LeanCategories/All.lean`
- [ ] T242 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a04) of 009-linear-orders at all parameters of the [domain of version 0 of 009-linear-orders](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.LinearOrders.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U243 (T243) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1.lean`, `LeanCategories/All.lean`
- [ ] T243 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a05) of 009-linear-orders at all parameters of the [domain of version 1 of 009-linear-orders](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T242. *(after: T206, T217, T242)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.LinearOrders.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U244 (T244) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0.lean`, `LeanCategories/All.lean`
- [ ] T244 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a06) of 010-magmas at all parameters of the [domain of version 0 of 010-magmas](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0). *(after: T206, T217, T214)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Magmas.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U245 (T245) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T245 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a06) of 011-semigroups at all parameters of the [domain of version 0 of 011-semigroups](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0). *(after: T206, T217, T214, T215)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Semigroups.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U246 (T246) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0.lean`, `LeanCategories/All.lean`
- [ ] T246 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a08) of 012-monoids at all parameters of the [domain of version 0 of 012-monoids](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Monoids.V0.completeReduction`, the conjunction for all 8 rows of the version.

## Milestone v5.506: Comparison with nerves, categories 013 to 021
- **Deliverable:** the comparison of every row of the categories 013-groups to 021-commutative-monoids with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 41h

### U247 (T687) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T687 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#013-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#013-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#013-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#013-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#013-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#013-groups-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#013-groups-a08) of 013-groups at all parameters of the [domain of version 0 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Part1.lean passes. It contains the conjunction for the 8 rows of the record, without a hypothesis on them.

### U248 (T247) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0.lean`, `LeanCategories/All.lean`
- [ ] T247 Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#013-groups-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#013-groups-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#013-groups-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#013-groups-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#013-groups-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#013-groups-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#013-groups-a15) of 013-groups at all parameters of the [domain of version 0 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0). *(after: T206, T217, T687)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Groups.V0.completeReduction`, the conjunction for all 15 rows of the version.

### U249 (T248) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1.lean`, `LeanCategories/All.lean`
- [ ] T248 Prove the comparison with nerves for the rows [A16](../010-public-api-functorial-transport/api-obligations.md#013-groups-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#013-groups-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#013-groups-a18) of 013-groups at all parameters of the [domain of version 1 of 013-groups](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1). For the rows A01–A15 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T247. *(after: T206, T217, T247)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Groups.V1.completeReduction`, the conjunction for all 18 rows of the version.

### U250 (T249) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0.lean`, `LeanCategories/All.lean`
- [ ] T249 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a05) of 014-additive-magmas at all parameters of the [domain of version 0 of 014-additive-magmas](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveMagmas.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U251 (T250) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T250 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a05) of 015-additive-semigroups at all parameters of the [domain of version 0 of 015-additive-semigroups](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveSemigroups.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U252 (T251) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0.lean`, `LeanCategories/All.lean`
- [ ] T251 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a06) of 016-additive-monoids at all parameters of the [domain of version 0 of 016-additive-monoids](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveMonoids.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U253 (T252) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T252 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a07) of 017-additive-groups at all parameters of the [domain of version 0 of 017-additive-groups](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveGroups.V0.completeReduction`, the conjunction for all 7 rows of the version.

### U254 (T253) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0.lean`, `LeanCategories/All.lean`
- [ ] T253 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a05) of 018-additive-commutative-monoids at all parameters of the [domain of version 0 of 018-additive-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AdditiveCommutativeMonoids.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U255 (T254) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0.lean`, `LeanCategories/All.lean`
- [ ] T254 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a04) of 019-semirings at all parameters of the [domain of version 0 of 019-semirings](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Semirings.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U256 (T255) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0.lean`, `LeanCategories/All.lean`
- [ ] T255 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#020-rings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#020-rings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#020-rings-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#020-rings-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#020-rings-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#020-rings-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#020-rings-a08) of 020-rings at all parameters of the [domain of version 0 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V0.completeReduction`, the conjunction for all 8 rows of the version.

### U257 (T256) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1.lean`, `LeanCategories/All.lean`
- [ ] T256 Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#020-rings-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#020-rings-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#020-rings-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#020-rings-a12) of 020-rings at all parameters of the [domain of version 1 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T255. *(after: T206, T217, T255)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V1.completeReduction`, the conjunction for all 12 rows of the version.

### U258 (T257) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2.lean`, `LeanCategories/All.lean`
- [ ] T257 Prove the comparison with nerves for the rows [A13](../010-public-api-functorial-transport/api-obligations.md#020-rings-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#020-rings-a14) of 020-rings at all parameters of the [domain of version 2 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2). For the rows A01–A12 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T256. *(after: T206, T217, T256)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V2.completeReduction`, the conjunction for all 14 rows of the version.

### U259 (T258) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3.lean`, `LeanCategories/All.lean`
- [ ] T258 Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#020-rings-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#020-rings-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#020-rings-a17) of 020-rings at all parameters of the [domain of version 3 of 020-rings](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T257. *(after: T206, T217, T257)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Rings.V3.completeReduction`, the conjunction for all 17 rows of the version.

### U260 (T259) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0.lean`, `LeanCategories/All.lean`
- [ ] T259 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a07) of 021-commutative-monoids at all parameters of the [domain of version 0 of 021-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeMonoids.V0.completeReduction`, the conjunction for all 7 rows of the version.

## Milestone v5.507: Comparison with nerves, categories 022 to 026
- **Deliverable:** the comparison of every row of the categories 022-commutative-rings to 026-modules-total with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 44h

### U261 (T260) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0.lean`, `LeanCategories/All.lean`
- [ ] T260 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a04) of 022-commutative-rings at all parameters of the [domain of version 0 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U262 (T261) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1.lean`, `LeanCategories/All.lean`
- [ ] T261 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a10) of 022-commutative-rings at all parameters of the [domain of version 1 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T260. *(after: T206, T217, T260)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V1.completeReduction`, the conjunction for all 10 rows of the version.

### U263 (T262) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2.lean`, `LeanCategories/All.lean`
- [ ] T262 Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a14) of 022-commutative-rings at all parameters of the [domain of version 2 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T261. *(after: T206, T217, T261)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V2.completeReduction`, the conjunction for all 14 rows of the version.

### U264 (T263) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3.lean`, `LeanCategories/All.lean`
- [ ] T263 Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a15) of 022-commutative-rings at all parameters of the [domain of version 3 of 022-commutative-rings](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3). For the rows A01–A14 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T262. *(after: T206, T217, T262)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CommutativeRings.V3.completeReduction`, the conjunction for all 15 rows of the version.

### U265 (T264) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0.lean`, `LeanCategories/All.lean`
- [ ] T264 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#023-fields-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#023-fields-a03) of 023-fields at all parameters of the [domain of version 0 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U266 (T265) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1.lean`, `LeanCategories/All.lean`
- [ ] T265 Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#023-fields-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#023-fields-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#023-fields-a06) of 023-fields at all parameters of the [domain of version 1 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T264. *(after: T206, T217, T264)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U267 (T266) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2.lean`, `LeanCategories/All.lean`
- [ ] T266 Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#023-fields-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#023-fields-a08) of 023-fields at all parameters of the [domain of version 2 of 023-fields](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T265. *(after: T206, T217, T265)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Fields.V2.completeReduction`, the conjunction for all 8 rows of the version.

### U268 (T267) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T267 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a05) of 024-core-groups at all parameters of the [domain of version 0 of 024-core-groups](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreGroups.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U269 (T268) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1.lean`, `LeanCategories/All.lean`
- [ ] T268 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a06) of 024-core-groups at all parameters of the [domain of version 1 of 024-core-groups](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T267. *(after: T206, T217, T267)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreGroups.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U270 (T688) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T688 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a07) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0). *(after: T206, T217, T208)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U271 (T689) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2.lean`, `LeanCategories/All.lean`
- [ ] T689 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a13), [A14](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a14) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0). *(after: T206, T217, T208, T688)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Part2.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U272 (T269) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T269 Prove the comparison with nerves for the rows [A15](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a18), [A19](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a19) of 025-modules-r at all parameters of the [domain of version 0 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0). Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence. *(after: T206, T217, T208, T688, T689)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V0.completeReduction`, the conjunction for all 19 rows of the version.

### U273 (T270) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T270 Prove the comparison with nerves for the rows [A20](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a20), [A21](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a21), [A22](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a22), [A23](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a23), [A24](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a24), [A25](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a25), [A26](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a26), [A27](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a27) of 025-modules-r at all parameters of the [domain of version 1 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1). For the rows A01–A19 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T269. Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence; A27: the powers of modules are compared as functors between nerves; no derived power is stated. *(after: T206, T217, T208, T269)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V1.completeReduction`, the conjunction for all 27 rows of the version.

### U274 (T271) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2.lean`, `LeanCategories/All.lean`
- [ ] T271 Prove the comparison with nerves for the rows [A28](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a28), [A29](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a29) of 025-modules-r at all parameters of the [domain of version 2 of 025-modules-r](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2). For the rows A01–A27 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T270. Additional comparisons: A13: the map θ of T372 from the derived to the ordinary tensor product, the isomorphism on H₀ and the condition for an equivalence; A27: the powers of modules are compared as functors between nerves; no derived power is stated; A28: Tor and Ext through the chosen resolution, Ext as π₀ of the mapping space (T372); A29: the fibre at a residue field as H₀ of the derived change of rings (T372). *(after: T206, T217, T208, T270)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesR.V2.completeReduction`, the conjunction for all 29 rows of the version.

### U275 (T272) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0.lean`, `LeanCategories/All.lean`
- [ ] T272 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a06) of 026-modules-total at all parameters of the [domain of version 0 of 026-modules-total](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0). Additional comparisons: A06: the equivalences α and γ of T371 for the termwise extension and a replacement. *(after: T206, T217, T208)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesTotal.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U276 (T273) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1.lean`, `LeanCategories/All.lean`
- [ ] T273 Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a08) of 026-modules-total at all parameters of the [domain of version 1 of 026-modules-total](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T272. Additional comparisons: A06: the equivalences α and γ of T371 for the termwise extension and a replacement; A07: α and γ for the transpose of a semilinear map, for the identity and for a composite change of rings. *(after: T206, T217, T208, T272)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesTotal.V1.completeReduction`, the conjunction for all 8 rows of the version.

## Milestone v5.508: Comparison with nerves, categories 027 to 032
- **Deliverable:** the comparison of every row of the categories 027-arrows-modules-r to 032-bilin-module with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 41h

### U277 (T690) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T690 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a05) of 027-arrows-modules-r at all parameters of the [domain of version 0 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0). *(after: T206, T217, T208)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Part1.lean passes. It contains the conjunction for the 5 rows of the record, without a hypothesis on them.

### U278 (T274) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T274 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a09) of 027-arrows-modules-r at all parameters of the [domain of version 0 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0). Additional comparisons: A08, A09: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370). *(after: T206, T217, T208, T690)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V0.completeReduction`, the conjunction for all 9 rows of the version.

### U279 (T275) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T275 Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a12) of 027-arrows-modules-r at all parameters of the [domain of version 1 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T274. Additional comparisons: A08, A09, A10, A11, A12: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370). *(after: T206, T217, T208, T274)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V1.completeReduction`, the conjunction for all 12 rows of the version.

### U280 (T276) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2.lean`, `LeanCategories/All.lean`
- [ ] T276 Prove the comparison with nerves for the rows [A13](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a13) of 027-arrows-modules-r at all parameters of the [domain of version 2 of 027-arrows-modules-r](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2). For the rows A01–A12 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T275. Additional comparisons: A08, A09, A10, A11, A12, A13: inclusions of cycles and boundaries, the quotient map to homology and naturality of χ (T370). *(after: T206, T217, T208, T275)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsModulesR.V2.completeReduction`, the conjunction for all 13 rows of the version.

### U281 (T277) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T277 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a06) of 028-subobjects-modules-r at all parameters of the [domain of version 0 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U282 (T278) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T278 Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a09) of 028-subobjects-modules-r at all parameters of the [domain of version 1 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T277. *(after: T206, T217, T277)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V1.completeReduction`, the conjunction for all 9 rows of the version.

### U283 (T279) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2.lean`, `LeanCategories/All.lean`
- [ ] T279 Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a10) of 028-subobjects-modules-r at all parameters of the [domain of version 2 of 028-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T278. *(after: T206, T217, T278)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsModulesR.V2.completeReduction`, the conjunction for all 10 rows of the version.

### U284 (T280) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T280 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a02) of 029-core-subobjects-modules-r at all parameters of the [domain of version 0 of 029-core-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsModulesR.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U285 (T281) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T281 Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a04) of 029-core-subobjects-modules-r at all parameters of the [domain of version 1 of 029-core-subobjects-modules-r](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T280. *(after: T206, T217, T280)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsModulesR.V1.completeReduction`, the conjunction for all 4 rows of the version.

### U286 (T282) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T282 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a06) of 030-core-modules-r at all parameters of the [domain of version 0 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U287 (T283) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T283 Prove the comparison with nerves for the rows [A07](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a10) of 030-core-modules-r at all parameters of the [domain of version 1 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1). For the rows A01–A06 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T282. *(after: T206, T217, T282)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V1.completeReduction`, the conjunction for all 10 rows of the version.

### U288 (T284) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2.lean`, `LeanCategories/All.lean`
- [ ] T284 Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a12) of 030-core-modules-r at all parameters of the [domain of version 2 of 030-core-modules-r](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T283. *(after: T206, T217, T283)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreModulesR.V2.completeReduction`, the conjunction for all 12 rows of the version.

### U289 (T285) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0.lean`, `LeanCategories/All.lean`
- [ ] T285 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a04) of 031-bil-wform at all parameters of the [domain of version 0 of 031-bil-wform](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilWform.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U290 (T286) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1.lean`, `LeanCategories/All.lean`
- [ ] T286 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a10) of 031-bil-wform at all parameters of the [domain of version 1 of 031-bil-wform](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T285. *(after: T206, T217, T285)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilWform.V1.completeReduction`, the conjunction for all 10 rows of the version.

### U291 (T691) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T691 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a05) of 032-bilin-module at all parameters of the [domain of version 0 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Part1.lean passes. It contains the conjunction for the 5 rows of the record, without a hypothesis on them.

### U292 (T287) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0.lean`, `LeanCategories/All.lean`
- [ ] T287 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a09) of 032-bilin-module at all parameters of the [domain of version 0 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0). *(after: T206, T217, T691)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V0.completeReduction`, the conjunction for all 9 rows of the version.

### U293 (T288) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1.lean`, `LeanCategories/All.lean`
- [ ] T288 Prove the comparison with nerves for the rows [A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a13) of 032-bilin-module at all parameters of the [domain of version 1 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1). For the rows A01–A09 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T287. *(after: T206, T217, T287)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V1.completeReduction`, the conjunction for all 13 rows of the version.

### U294 (T289) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2.lean`, `LeanCategories/All.lean`
- [ ] T289 Prove the comparison with nerves for the rows [A14](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a15) of 032-bilin-module at all parameters of the [domain of version 2 of 032-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2). For the rows A01–A13 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T288. *(after: T206, T217, T288)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BilinModule.V2.completeReduction`, the conjunction for all 15 rows of the version.

## Milestone v5.509: Comparison with nerves, categories 033 to 043
- **Deliverable:** the comparison of every row of the categories 033-arrows-bilin-module to 043-subsets-point-predicates with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 44h

### U295 (T290) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0.lean`, `LeanCategories/All.lean`
- [ ] T290 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a05) of 033-arrows-bilin-module at all parameters of the [domain of version 0 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U296 (T291) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1.lean`, `LeanCategories/All.lean`
- [ ] T291 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a10) of 033-arrows-bilin-module at all parameters of the [domain of version 1 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T290. *(after: T206, T217, T290)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V1.completeReduction`, the conjunction for all 10 rows of the version.

### U297 (T292) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2.lean`, `LeanCategories/All.lean`
- [ ] T292 Prove the comparison with nerves for the rows [A11](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a11) of 033-arrows-bilin-module at all parameters of the [domain of version 2 of 033-arrows-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2). For the rows A01–A10 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T291. *(after: T206, T217, T291)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsBilinModule.V2.completeReduction`, the conjunction for all 11 rows of the version.

### U298 (T293) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0.lean`, `LeanCategories/All.lean`
- [ ] T293 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a03) of 034-integral-lattice at all parameters of the [domain of version 0 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U299 (T294) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1.lean`, `LeanCategories/All.lean`
- [ ] T294 Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a05) of 034-integral-lattice at all parameters of the [domain of version 1 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T293. *(after: T206, T217, T293)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U300 (T295) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2.lean`, `LeanCategories/All.lean`
- [ ] T295 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a10) of 034-integral-lattice at all parameters of the [domain of version 2 of 034-integral-lattice](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T294. *(after: T206, T217, T294)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IntegralLattice.V2.completeReduction`, the conjunction for all 10 rows of the version.

### U301 (T296) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0.lean`, `LeanCategories/All.lean`
- [ ] T296 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a05) of 035-algebras at all parameters of the [domain of version 0 of 035-algebras](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Algebras.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U302 (T297) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1.lean`, `LeanCategories/All.lean`
- [ ] T297 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a09) of 035-algebras at all parameters of the [domain of version 1 of 035-algebras](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T296. *(after: T206, T217, T296)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Algebras.V1.completeReduction`, the conjunction for all 9 rows of the version.

### U303 (T298) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0.lean`, `LeanCategories/All.lean`
- [ ] T298 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a02) of 036-schemes at all parameters of the [domain of version 0 of 036-schemes](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Schemes.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U304 (T299) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1.lean`, `LeanCategories/All.lean`
- [ ] T299 Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a04) of 036-schemes at all parameters of the [domain of version 1 of 036-schemes](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T298. *(after: T206, T217, T298)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Schemes.V1.completeReduction`, the conjunction for all 4 rows of the version.

### U305 (T300) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0.lean`, `LeanCategories/All.lean`
- [ ] T300 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a03) of 037-schemes-over-ring at all parameters of the [domain of version 0 of 037-schemes-over-ring](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SchemesOverRing.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U306 (T301) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1.lean`, `LeanCategories/All.lean`
- [ ] T301 Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a05) of 037-schemes-over-ring at all parameters of the [domain of version 1 of 037-schemes-over-ring](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T300. *(after: T206, T217, T300)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SchemesOverRing.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U307 (T302) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0.lean`, `LeanCategories/All.lean`
- [ ] T302 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a04) of 038-hausdorff-topological-commutative-monoids at all parameters of the [domain of version 0 of 038-hausdorff-topological-commutative-monoids](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.HausdorffTopologicalCommutativeMonoids.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U308 (T303) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T303 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a03) of 039-arrows-groups at all parameters of the [domain of version 0 of 039-arrows-groups](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsGroups.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U309 (T304) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1.lean`, `LeanCategories/All.lean`
- [ ] T304 Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a05) of 039-arrows-groups at all parameters of the [domain of version 1 of 039-arrows-groups](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T303. *(after: T206, T217, T303)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsGroups.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U310 (T305) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T305 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a07) of 040-subobjects-groups at all parameters of the [domain of version 0 of 040-subobjects-groups](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsGroups.V0.completeReduction`, the conjunction for all 7 rows of the version.

### U311 (T306) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1.lean`, `LeanCategories/All.lean`
- [ ] T306 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a11) of 040-subobjects-groups at all parameters of the [domain of version 1 of 040-subobjects-groups](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T305. *(after: T206, T217, T305)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsGroups.V1.completeReduction`, the conjunction for all 11 rows of the version.

### U312 (T307) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T307 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a05) of 041-arrows-sets at all parameters of the [domain of version 0 of 041-arrows-sets](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ArrowsSets.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U313 (T308) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T308 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a05) of 042-core-subobjects-sets at all parameters of the [domain of version 0 of 042-core-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsSets.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U314 (T309) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T309 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a07) of 042-core-subobjects-sets at all parameters of the [domain of version 1 of 042-core-subobjects-sets](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T308. *(after: T206, T217, T308)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreSubobjectsSets.V1.completeReduction`, the conjunction for all 7 rows of the version.

### U315 (T310) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0.lean`, `LeanCategories/All.lean`
- [ ] T310 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a04) of 043-subsets-point-predicates at all parameters of the [domain of version 0 of 043-subsets-point-predicates](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsPointPredicates.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U316 (T311) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1.lean`, `LeanCategories/All.lean`
- [ ] T311 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a06) of 043-subsets-point-predicates at all parameters of the [domain of version 1 of 043-subsets-point-predicates](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T310. *(after: T206, T217, T310)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsPointPredicates.V1.completeReduction`, the conjunction for all 6 rows of the version.

## Milestone v5.510: Comparison with nerves, categories 044 to 049
- **Deliverable:** the comparison of every row of the categories 044-subsets-subset-predicates to 049-module-points with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 31h

### U317 (T312) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0.lean`, `LeanCategories/All.lean`
- [ ] T312 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a04) of 044-subsets-subset-predicates at all parameters of the [domain of version 0 of 044-subsets-subset-predicates](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsSubsetPredicates.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U318 (T313) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1.lean`, `LeanCategories/All.lean`
- [ ] T313 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a06) of 044-subsets-subset-predicates at all parameters of the [domain of version 1 of 044-subsets-subset-predicates](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T312. *(after: T206, T217, T312)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubsetsSubsetPredicates.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U319 (T314) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T314 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a05) of 045-countable-sets at all parameters of the [domain of version 0 of 045-countable-sets](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CountableSets.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U320 (T315) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T315 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a06) of 045-countable-sets at all parameters of the [domain of version 1 of 045-countable-sets](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T314. *(after: T206, T217, T314)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CountableSets.V1.completeReduction`, the conjunction for all 6 rows of the version.

### U321 (T316) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T316 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a04) of 046-enumerated-sets at all parameters of the [domain of version 0 of 046-enumerated-sets](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U322 (T317) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T317 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a09) of 046-enumerated-sets at all parameters of the [domain of version 1 of 046-enumerated-sets](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T316. *(after: T206, T217, T316)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedSets.V1.completeReduction`, the conjunction for all 9 rows of the version.

### U323 (T692) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1.lean`, `LeanCategories/All.lean`
- [ ] T692 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a07) of 047-ideals-r at all parameters of the [domain of version 0 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Part1.lean passes. It contains the conjunction for the 7 rows of the record, without a hypothesis on them.

### U324 (T318) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0.lean`, `LeanCategories/All.lean`
- [ ] T318 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a08), [A09](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a09), [A10](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a10), [A11](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a11), [A12](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a12), [A13](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a13) of 047-ideals-r at all parameters of the [domain of version 0 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0). *(after: T206, T217, T692)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IdealsR.V0.completeReduction`, the conjunction for all 13 rows of the version.

### U325 (T319) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1.lean`, `LeanCategories/All.lean`
- [ ] T319 Prove the comparison with nerves for the rows [A14](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a14), [A15](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a15), [A16](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a16), [A17](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a17), [A18](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a18) of 047-ideals-r at all parameters of the [domain of version 1 of 047-ideals-r](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1). For the rows A01–A13 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T318. *(after: T206, T217, T318)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.IdealsR.V1.completeReduction`, the conjunction for all 18 rows of the version.

### U326 (T320) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0.lean`, `LeanCategories/All.lean`
- [ ] T320 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a05) of 048-quotients-modules-r at all parameters of the [domain of version 0 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U327 (T321) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1.lean`, `LeanCategories/All.lean`
- [ ] T321 Prove the comparison with nerves for the rows [A06](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a07), [A08](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a08) of 048-quotients-modules-r at all parameters of the [domain of version 1 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1). For the rows A01–A05 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T320. *(after: T206, T217, T320)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V1.completeReduction`, the conjunction for all 8 rows of the version.

### U328 (T322) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2.lean`, `LeanCategories/All.lean`
- [ ] T322 Prove the comparison with nerves for the rows [A09](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a09) of 048-quotients-modules-r at all parameters of the [domain of version 2 of 048-quotients-modules-r](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2). For the rows A01–A08 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T321. *(after: T206, T217, T321)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsModulesR.V2.completeReduction`, the conjunction for all 9 rows of the version.

### U329 (T323) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0.lean`, `LeanCategories/All.lean`
- [ ] T323 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a03) of 049-module-points at all parameters of the [domain of version 0 of 049-module-points](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulePoints.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U330 (T324) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1.lean`, `LeanCategories/All.lean`
- [ ] T324 Prove the comparison with nerves for the rows [A04](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a05) of 049-module-points at all parameters of the [domain of version 1 of 049-module-points](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1). For the rows A01–A03 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T323. *(after: T206, T217, T323)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulePoints.V1.completeReduction`, the conjunction for all 5 rows of the version.

## Milestone v5.511: Comparison with nerves, categories 050 to 054
- **Deliverable:** the comparison of every row of the categories 050-subobjects-bilin-module to 054-based-module with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 15h

### U331 (T325) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0.lean`, `LeanCategories/All.lean`
- [ ] T325 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a02) of 050-subobjects-bilin-module at all parameters of the [domain of version 0 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U332 (T326) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1.lean`, `LeanCategories/All.lean`
- [ ] T326 Prove the comparison with nerves for the rows [A03](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a04) of 050-subobjects-bilin-module at all parameters of the [domain of version 1 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1). For the rows A01–A02 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T325. *(after: T206, T217, T325)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V1.completeReduction`, the conjunction for all 4 rows of the version.

### U333 (T327) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2.lean`, `LeanCategories/All.lean`
- [ ] T327 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a06) of 050-subobjects-bilin-module at all parameters of the [domain of version 2 of 050-subobjects-bilin-module](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T326. *(after: T206, T217, T326)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SubobjectsBilinModule.V2.completeReduction`, the conjunction for all 6 rows of the version.

### U334 (T328) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0.lean`, `LeanCategories/All.lean`
- [ ] T328 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a06), [A07](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a07) of 051-free-cover-indexed at all parameters of the [domain of version 0 of 051-free-cover-indexed](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCoverIndexed.V0.completeReduction`, the conjunction for all 7 rows of the version.

### U335 (T329) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1.lean`, `LeanCategories/All.lean`
- [ ] T329 Prove the comparison with nerves for the rows [A08](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a08) of 051-free-cover-indexed at all parameters of the [domain of version 1 of 051-free-cover-indexed](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1). For the rows A01–A07 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T328. *(after: T206, T217, T328)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCoverIndexed.V1.completeReduction`, the conjunction for all 8 rows of the version.

### U336 (T330) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0.lean`, `LeanCategories/All.lean`
- [ ] T330 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a04) of 052-free-cover at all parameters of the [domain of version 0 of 052-free-cover](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCover.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U337 (T331) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1.lean`, `LeanCategories/All.lean`
- [ ] T331 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a05) of 052-free-cover at all parameters of the [domain of version 1 of 052-free-cover](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T330. *(after: T206, T217, T330)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeCover.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U338 (T332) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0.lean`, `LeanCategories/All.lean`
- [ ] T332 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a03) of 053-based-module-indexed at all parameters of the [domain of version 0 of 053-based-module-indexed](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BasedModuleIndexed.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U339 (T333) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0.lean`, `LeanCategories/All.lean`
- [ ] T333 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a03) of 054-based-module at all parameters of the [domain of version 0 of 054-based-module](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BasedModule.V0.completeReduction`, the conjunction for all 3 rows of the version.

## Milestone v5.512: Comparison with nerves, categories 055 to 080
- **Deliverable:** the comparison of every row of the categories 055-coord-indexed to 080-super-modules with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 44h

### U340 (T334) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0.lean`, `LeanCategories/All.lean`
- [ ] T334 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a03) of 055-coord-indexed at all parameters of the [domain of version 0 of 055-coord-indexed](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoordIndexed.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U341 (T335) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0.lean`, `LeanCategories/All.lean`
- [ ] T335 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#056-coord-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#056-coord-a02) of 056-coord at all parameters of the [domain of version 0 of 056-coord](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Coord.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U342 (T336) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T336 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a02) of 057-free-modules at all parameters of the [domain of version 0 of 057-free-modules](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FreeModules.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U343 (T337) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T337 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a02) of 058-finitely-generated-modules at all parameters of the [domain of version 0 of 058-finitely-generated-modules](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FinitelyGeneratedModules.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U344 (T338) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T338 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a02) of 059-finite-rank-modules at all parameters of the [domain of version 0 of 059-finite-rank-modules](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FiniteRankModules.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U345 (T339) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T339 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a03) of 060-slice-sets at all parameters of the [domain of version 0 of 060-slice-sets](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SliceSets.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U346 (T340) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T340 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a03) of 061-coslice-sets at all parameters of the [domain of version 0 of 061-coslice-sets](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CosliceSets.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U347 (T341) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T341 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a04) of 062-pointed-sets at all parameters of the [domain of version 0 of 062-pointed-sets](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.PointedSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U348 (T342) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T342 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a02) of 063-core-pointed-sets at all parameters of the [domain of version 0 of 063-core-pointed-sets](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CorePointedSets.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U349 (T343) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T343 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a04) of 064-endofunctors-sets at all parameters of the [domain of version 0 of 064-endofunctors-sets](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EndofunctorsSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U350 (T344) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1.lean`, `LeanCategories/All.lean`
- [ ] T344 Prove the comparison with nerves for the rows [A05](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a05) of 064-endofunctors-sets at all parameters of the [domain of version 1 of 064-endofunctors-sets](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1). For the rows A01–A04 of the earlier versions prove the statement on the part of the domain that this version adds; on the old part use T343. *(after: T206, T217, T343)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EndofunctorsSets.V1.completeReduction`, the conjunction for all 5 rows of the version.

### U351 (T345) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T345 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a02) of 065-well-ordered-sets at all parameters of the [domain of version 0 of 065-well-ordered-sets](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.WellOrderedSets.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U352 (T346) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T346 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a02) of 066-core-well-ordered-sets at all parameters of the [domain of version 0 of 066-core-well-ordered-sets](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CoreWellOrderedSets.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U353 (T347) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T347 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a02) of 067-enumerated-monotone-sets at all parameters of the [domain of version 0 of 067-enumerated-monotone-sets](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.EnumeratedMonotoneSets.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U354 (T348) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0.lean`, `LeanCategories/All.lean`
- [ ] T348 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a04) of 068-ordinals at all parameters of the [domain of version 0 of 068-ordinals](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Ordinals.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U355 (T349) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0.lean`, `LeanCategories/All.lean`
- [ ] T349 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a02) of 069-magmas-with-two-operations at all parameters of the [domain of version 0 of 069-magmas-with-two-operations](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MagmasWithTwoOperations.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U356 (T350) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0.lean`, `LeanCategories/All.lean`
- [ ] T350 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a02) of 070-division-rings at all parameters of the [domain of version 0 of 070-division-rings](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.DivisionRings.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U357 (T351) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0.lean`, `LeanCategories/All.lean`
- [ ] T351 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a03) of 071-modules-over-rings-ext at all parameters of the [domain of version 0 of 071-modules-over-rings-ext](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ModulesOverRingsExt.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U358 (T352) — 1h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T352 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a02) of 072-torsion-free-modules at all parameters of the [domain of version 0 of 072-torsion-free-modules](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.TorsionFreeModules.V0.completeReduction`, the conjunction for all 2 rows of the version.

### U359 (T353) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T353 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a04) of 073-quotients-sets at all parameters of the [domain of version 0 of 073-quotients-sets](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.QuotientsSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U360 (T354) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T354 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a05) of 074-group-actions-sets at all parameters of the [domain of version 0 of 074-group-actions-sets](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GroupActionsSets.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U361 (T355) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0.lean`, `LeanCategories/All.lean`
- [ ] T355 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a05) of 075-associative-unital-algebras at all parameters of the [domain of version 0 of 075-associative-unital-algebras](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AssociativeUnitalAlgebras.V0.completeReduction`, the conjunction for all 5 rows of the version.

### U362 (T356) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0.lean`, `LeanCategories/All.lean`
- [ ] T356 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a03) of 076-bialgebras-and-hopf-algebras at all parameters of the [domain of version 0 of 076-bialgebras-and-hopf-algebras](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.BialgebrasAndHopfAlgebras.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U363 (T357) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0.lean`, `LeanCategories/All.lean`
- [ ] T357 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a03) of 077-bimodules at all parameters of the [domain of version 0 of 077-bimodules](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Bimodules.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U364 (T358) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T358 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a03) of 078-graded-modules at all parameters of the [domain of version 0 of 078-graded-modules](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GradedModules.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U365 (T359) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T359 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a03) of 079-filtered-modules at all parameters of the [domain of version 0 of 079-filtered-modules](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.FilteredModules.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U366 (T360) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T360 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a03) of 080-super-modules at all parameters of the [domain of version 0 of 080-super-modules](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.SuperModules.V0.completeReduction`, the conjunction for all 3 rows of the version.

## Milestone v5.513: Comparison with nerves, categories 081 to 088
- **Deliverable:** the comparison of every row of the categories 081-complexes-modules to 088-abelian-groups with the nerve of the category
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Instances and read the statement files of the categories`
- **Acceptance:** `just test-push`
- **Budget:** 20h

### U367 (T361) — 4h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T361 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a03) of 081-complexes-modules at all parameters of the [domain of version 0 of 081-complexes-modules](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0). Additional comparisons: A01: the comparisons of terms, differentials, shift and finite sums; A02: cycles, boundaries, homology as quotient, χ of T370, and α, γ of T371 after a change of rings; A03: β of T372 for the total complex with signs, κ of T370 for cones, the augmentation and the two examples of T208. *(after: T206, T217, T208)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.ComplexesModules.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U368 (T362) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0.lean`, `LeanCategories/All.lean`
- [ ] T362 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a03) of 082-topological-spaces at all parameters of the [domain of version 0 of 082-topological-spaces](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.TopologicalSpaces.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U369 (T363) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0.lean`, `LeanCategories/All.lean`
- [ ] T363 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a05), [A06](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a06) of 083-metric-spaces at all parameters of the [domain of version 0 of 083-metric-spaces](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MetricSpaces.V0.completeReduction`, the conjunction for all 6 rows of the version.

### U370 (T364) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T364 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a04) of 084-group-modules at all parameters of the [domain of version 0 of 084-group-modules](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.GroupModules.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U371 (T365) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0.lean`, `LeanCategories/All.lean`
- [ ] T365 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a03) of 085-cyclic-modules at all parameters of the [domain of version 0 of 085-cyclic-modules](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.CyclicModules.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U372 (T366) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0.lean`, `LeanCategories/All.lean`
- [ ] T366 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a03) of 086-torsors at all parameters of the [domain of version 0 of 086-torsors](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.Torsors.V0.completeReduction`, the conjunction for all 3 rows of the version.

### U373 (T367) — 2h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0.lean`, `LeanCategories/All.lean`
- [ ] T367 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a04) of 087-mono-sets at all parameters of the [domain of version 0 of 087-mono-sets](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.MonoSets.V0.completeReduction`, the conjunction for all 4 rows of the version.

### U374 (T368) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0Statements.lean`, `LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0.lean`, `LeanCategories/All.lean`
- [ ] T368 Prove the comparison with nerves for the rows [A01](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a01), [A02](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a02), [A03](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a03), [A04](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a04), [A05](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a05) of 088-abelian-groups at all parameters of the [domain of version 0 of 088-abelian-groups](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0). *(after: T206, T217)*
  - Acceptance: just test-file on LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0.lean passes; it contains `CasCatalogue.HigherChecks.Instances.AbelianGroups.V0.completeReduction`, the conjunction for all 5 rows of the version.

## Milestone v5.514: Release of the higher interface
- **Deliverable:** one theorem for all declared comparisons and the export of the higher interface
- **Inspect:** `open LeanCategories/Catalogue/Higher/Checks/Release.lean`
- **Acceptance:** `just test-ci`
- **Budget:** 6h

### U375 (T207) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean`, `LeanCategories/All.lean`
- [ ] T207 State and prove `CasCatalogue.HigherChecks.H207.compositionalAdequacy`: the generic theorem T217, the comparisons of the 149 versions and the classifiers of T205 give the comparison of every composed expression over the declared rows. Section [higher-obligations.md](higher-obligations.md#h207--compositional-adequacy-of-declared-reductions) (H207). *(after: T205, T206, T208, T217, T220, T221, T222, T223, T224, T225, T226, T227, T228, T229, T230, T231, T232, T233, T234, T235, T236, T237, T238, T239, T240, T241, T242, T243, T244, T245, T246, T247, T248, T249, T250, T251, T252, T253, T254, T255, T256, T257, T258, T259, T260, T261, T262, T263, T264, T265, T266, T267, T268, T269, T270, T271, T272, T273, T274, T275, T276, T277, T278, T279, T280, T281, T282, T283, T284, T285, T286, T287, T288, T289, T290, T291, T292, T293, T294, T295, T296, T297, T298, T299, T300, T301, T302, T303, T304, T305, T306, T307, T308, T309, T310, T311, T312, T313, T314, T315, T316, T317, T318, T319, T320, T321, T322, T323, T324, T325, T326, T327, T328, T329, T330, T331, T332, T333, T334, T335, T336, T337, T338, T339, T340, T341, T342, T343, T344, T345, T346, T347, T348, T349, T350, T351, T352, T353, T354, T355, T356, T357, T358, T359, T360, T361, T362, T363, T364, T365, T366, T367, T368)*
  - Acceptance: just test-file on ReductionAdequacy.lean passes; every comparison of a primitive that T217 has as a hypothesis is replaced by a theorem of T220 to T368 or T205.

### U376 (T209) — 3h [standard]
Paths: `LeanCategories/Catalogue/Higher/Checks/Release.lean`, `LeanCategories/All.lean`, `Integration/RegistryConsumer/HigherInterface.lean`
- [ ] T209 State and prove `CasCatalogue.HigherChecks.fullFR012Publication`, the conjunction of T204 to T208, and register every declaration of the higher interface in the export. Use it from the package `Integration/RegistryConsumer`: compose a comparison of modules with one of sets. *(after: T204, T205, T206, T207, T208)*
  - Acceptance: just test-ci passes; lake lean HigherInterface.lean in Integration/RegistryConsumer passes; the export has every exported declaration of `LeanCategories/Catalogue/Higher/` once.
