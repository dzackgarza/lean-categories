# Plan: obligations, regions, extensions and route answers

**Feature:** [specification](spec.md). **Rules for authors, with all row types:** [obligations.md](obligations.md). **Records:** [v1.10](records/v1.10.md), [v1.12](records/v1.12.md), [v1.14](records/v1.14.md).

## Summary

The registry and finite-region extension are delivered in v1.24 before v1.10. The first numbered part adds registry rows for operations, regions, classes of maps and extensions, the category in which the element at a position is natural, and the rows of all operations of version 1. The second part computes the classes of parallel routes, records an answer for each pair but one, and prints what is needed to answer it. The third part makes the answer of the published implementation a row.

## Technical context

| Field | Content |
| --- | --- |
| Registry | `LeanCategories/Catalogue/Registry/Entry.lean` (row types), `Semantic.lean` (`SemanticEntry`, `SemanticState`, `validateCell`), `Computation.lean` (`ComputationRef`, `ComputationDerivationEntry` and their check), `RouteDiscovery.lean` (finiteness of routes, `selectComparison`), `Snapshot.lean` with the executable `cas-catalogue-snapshot` |
| Mathematics reused here | `RankedSet` with `nth`, `indexOf`, `map_nth`, `power`, `transport` ([interface of 011](../011-rankings-and-frames/interface.md)); the sets, sums, products and pointed sets of [010](../010-public-api-functorial-transport/interface.md); the forgetful comparisons of 011 T013 |
| Mathlib | `CategoryTheory.ObjectProperty` with `ι`, `FullSubcategory`, `inverseImage`, `IsClosedUnderIsomorphisms`; `CategoryTheory.CostructuredArrow`; `CategoryTheory.MorphismProperty` with `IsMultiplicative`, `RespectsIso`, `inverseImage`, `injective`, `surjective`; `CategoryTheory.WideSubcategory`; `CategoryTheory.Functor.LeftExtension.IsPointwiseLeftKanExtension` and `CategoryTheory.Functor.RightExtension.IsPointwiseRightKanExtension`; `CategoryTheory.Functor.homEquivOfIsLeftKanExtension` and `homEquivOfIsRightKanExtension`; `CategoryTheory.Arrow.leftToRight`; `CategoryTheory.Core` |
| Programs | `scripts/check_statement.py` (Python 3.11, standard library), executables `cas-catalogue-snapshot`, `cas-catalogue-routes` |

`LeanCategories/Foundation` and `LeanCategories/Algebra` do not import the catalogue. Definitions that use a declaration of the catalogue, such as the category of pointed sets, therefore stand below `Catalogue/Semantics/`.

## Constitution check

| Rule | How it is met |
| --- | --- |
| One owner for each definition | A row names a registered functor, cell or classifier. It has no second statement of the ends and no second proof. |
| No gap in proofs | Kan extension, disjointness, cover, form facts, separations and coherence are theorems. A row without its theorem is refused. |
| Full generality | A source that is a refinement by a classifier is refused. |
| Chosen data stays data | Positions belong to enumerated sets; the finite and infinite parts are parts of that category and not of countable sets. |
| Tests at the public interface | The refused rows, the report on small graphs and the values at closed objects are tested; internal steps are not. |

## Files and order

| Task | File | Milestone |
| --- | --- | --- |
| T001 | `Catalogue/Id.lean`; `Catalogue/Registry/Obligation.lean`, `Entry.lean`, `Computation.lean`, `Semantic.lean`, `Snapshot.lean`, `ObligationTests.lean` | v1.24 |
| T002 | `scripts/check_statement.py` | v1.24 |
| T003, T004 | `Foundation/EnumerationPreserving.lean` | v1.24 |
| T005 | `Catalogue/Semantics/Foundation/EnumerationPreserving.lean` | v1.24 |
| T006 | `Foundation/RankedResidues.lean`, `Catalogue/Semantics/Foundation/RankedObligations.lean`, `Catalogue/Semantics/Modules/Obligations.lean`, `Catalogue/Semantics/Enumeration/OfCoordinates.lean` | v1.10 |
| T009 | `Catalogue/Semantics/Foundation/SetFunctors.lean`, `Catalogue/Semantics/Foundation/SetRegions.lean` | v1.10 |
| T013 | `Catalogue/Semantics/Foundation/MapClassProperties.lean`, `Catalogue/Semantics/Foundation/MapClasses.lean`, registry kinds for classes of maps | v1.10 |
| T012 | `Catalogue/Semantics/Foundation/Obligations.lean` | v1.10 |
| T010 | `Demo/Regions.lean`, publication | v1.10 |
| T007 | `Catalogue/Registry/Semantic.lean`, `RouteClasses.lean`, `RouteReport.lean`, `RouteReportMain.lean`, `RouteReportTests.lean` | v1.12 |
| T008 | `Algebra/RouteAnswers.lean`, `Catalogue/Semantics/Algebra/RouteAnswers.lean`, `RouteAnswerTests.lean`, `Catalogue/Semantics/Foundation/RouteAnswers.lean` | v1.12 |
| T014 | `Catalogue/Registry/Entry.lean`, `RouteReport.lean`: the words for each functor, open pairs, the option `--json` | v1.12 |
| T015 | `Modules/RegularSection.lean` and its rows, `Demo/ParallelRoutes.lean` | v1.25 |
| T011 | publication | v1.25 |
| T016 | `Catalogue/Semantics/Algebra/RouteAnswers.lean`: the answer of the open pair | v1.14 |
| T049 | `docs/transport/base-A.snapshot.json` and `tests/Registry/check_additive.py`: the stable registry baseline after the module choice | v1.14 |

The dependency order is v1.24, v1.10, v1.12, v1.25, v1.14. The labels identify outcomes; the task list gives their execution order.

Lean paths are relative to `LeanCategories/`.

## Decisions

- **The declaration of an obligation is a registered row.** The registry has checked the type of a functor or a cell once. An obligation repeats neither the type nor the routes.
- **Regions are invariant under isomorphism.** Only then does an isomorphism between the image of an object and a known object place the image in a region. Restrictions by the form of an expression are statements of an implementation, not of mathematics.
- **A property and a class of maps are registered separately.** Every pair of them on one category is a region, so that no list of pairs has to be maintained. The property must be invariant under isomorphism; the class of maps need not contain all isomorphisms.
- **`exact` form facts.** A form fact is an equivalence, so that a program can conclude both ways.
- **The computation of route classes stands in `Semantic.lean`.** The check of an open pair uses it when the row is registered. `RouteClasses.lean` contains the loops of cells, which only the report needs.
- **A cell also relates the functors between categories of maps and between cores.** Every functor and every natural isomorphism induces one there, so these pairs have no rows of their own.
- **The left Kan extension is stated for the source of the transformation, the right one for its target.** These are the hypotheses that make a transformation determined by its restriction. The analogous theorem for the carrier is proved as well, because functors out of the carrier use it.
- **The plan of an extension finds the finite object.** The theorem alone gives no program. For `nth` the segment of length `k + 1` is known from `k`; for the rank it is not, and no row is registered.
- **One pair is left open on purpose.** The module of an algebra has two readings and no theorem decides between them. The open pair shows the way from a question through the manifest of an implementation to a published row, and that the identifier of the pair stays the same on this way.
- **The action of a functor in words.** The author of an implementation decides between two routes without reading Lean. The words are part of the functor row, so that every report has the same ones.
- **Conversions take part in the comparison and are not inserted silently.** Without them the additive route from rings to magmas would be invisible, and the unqualified magma of a ring would silently mean the multiplicative one.
- **Simple routes.** A route visits no category twice, so the number of routes is finite also if the graph has a cycle, for example between two equivalent categories.
- **Separation at the last target.** Functors that are not isomorphic at monoids could become isomorphic at magmas. Each inherited name therefore has its own proof.
