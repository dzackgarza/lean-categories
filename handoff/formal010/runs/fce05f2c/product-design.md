# Product design: dzackgarza/lean-categories#264, units T001 to T008, T024, T025 (milestone v1.3a)

This feature has an interface that is fixed, reviewed and committed before this run (interface.md, core-obligations.md, spec.md at the starting revision; the plan's signatures were compiled at commit 554f828f with Lean 4.37.0 and Mathlib d9b52be3; each task compiles its declarations at the present pin). No unit changes it. This file records the purpose, the baseline and the walkthrough of that interface; it adds no requirement and no alternative of its own.

## Purpose, user and goal

- **User.** The author of the language core (cas-dsl) and of a leaf, who reads a Lean library and does not read its private code. Second user: a person who wants to see values.
- **Situation.** The core needs functors that it can execute: free pointing FinSet → FinPointed, the forgetful functor, products of pointed sets, and the two point selections on the coslice under a chosen two-element set. Today the library has the categories, the chosen sum and product of sets and the forgetful functor (rows `cat.sets`, `cat.pointed_sets`, `colim.sets.coproduct`, `lim.sets.product`, `fun.pointed_sets.projection`), but no public operations out of which the functors above are composed, no functor row for free pointing, and no address for a constructor of an object in a published body.
- **Goal** (spec.md, FR-001 to FR-006, FR-010, FR-012). Each argument of a public constructor of the target category is the result of public operations that every object of the source has; each functor has its action on maps and proofs of the identity and composition laws; each derived operation has its body as a checked Lean expression in the registry; each row that the language spells has its surface name.
- **Result the user gets.** `lake exe cas-catalogue-snapshot` lists the rows with identifier, surface name, declaration and type; `checkedComputationDerivations target` returns the body; `LeanCategories/Demo/PointedSets.lean` prints values on small sets.

## Baseline: what a user of the ordinary libraries expects

- **Mathlib.** Pointed types with point-preserving maps, and free pointing as `Option` with its adjunction to the forgetful functor: <https://github.com/leanprover-community/mathlib4/blob/b9095a9f31018f31a400966fcb15703a24e3623b/Mathlib/CategoryTheory/Category/Pointed.lean> (`Pointed`, `typeToPointed`, `typeToPointedForgetAdjunction`). Coslice as `Under`: <https://github.com/leanprover-community/mathlib4/blob/b9095a9f31018f31a400966fcb15703a24e3623b/Mathlib/CategoryTheory/Comma/Over/Basic.lean>. Arrow category as `Arrow`: <https://github.com/leanprover-community/mathlib4/blob/b9095a9f31018f31a400966fcb15703a24e3623b/Mathlib/CategoryTheory/Comma/Arrow.lean>. The feature uses the last two as they are, and proves an equivalence with the first (`pointedEquivalence`, `freePointingIsoOption`), so a Mathlib user finds the known object again.
- **CAP (GAP), chapter "Managing Derived Methods".** A category operation derived from other operations is recorded together with the operations it uses: the source of that chapter, <https://github.com/homalg-project/CAP_project/blob/master/CAP/gap/Derivations.gd>, says that a derivation object "contains information about which operation the derived method implements, and which other operations it relies on" (read 2026-12-24). The published bodies are the same idea; here the body is a Lean term with a proof that it equals the operation.
- **Lean.** Core terms with all arguments explicit, checked by the kernel: <https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/> (read for research.md on 2026-12-12; not read again in this run, the host is refused here). The body is such a term; there is no second expression language.

**Departures and their grounds.**

1. Free pointing is built from the chosen sum X ⊔ 1 and its right leg, not from `Option`. Ground: spec.md FR-001 and "Fixed decisions" 2 in research.md; the core has to compose public operations, and `Option` as a new primitive would hide the composition. The comparison with `Option` is published.
2. A point is a map `fin 1 ⟶ X`, not an element. Ground: operations of the category of sets take maps; `pointEquiv` relates the two.
3. The object constructors get an address of their own (`ObjectId` arm of `ComputationRef`). Ground: research.md, "Reuse comparison and exact missing capability": neither an indexed morphism family nor a functor family is an address of an object constructor. It extends the present type; it is not a second registry.
4. `Nonempty` does not occur in a check's type; negative statements use `IsEmpty`. Ground: the declaration audit of this repository.

## Compared designs

1. **Selected:** the interface above: general definitions, finite restrictions with comparison isomorphisms, rows and bodies in the present registry.
2. **Publish Mathlib's `typeToPointed` alone.** Simplest; it does not meet FR-001 and FR-010, because its object action has no public constructor call and no body in the registry.
3. **A table of transport data for each functor.** Rejected in research.md: duplicates `ConstructorRegistration.lean` and `Registry/Computation.lean`.

## Walkthrough

- A core author runs `lake exe cas-catalogue-snapshot`, finds the functor row named `FreePointing`, reads its body: the pointed object `pointed (S(X, 1)) inr` and the map `pointedMap (sumMap f id)`. Each head in the body is again a row. For X = {0,1,2} the result has 4 elements and the point is the added one; for X = ∅ it has 1 element.
- The author applies the forgetful functor (`fun.pointed_sets.projection`) to that value: the carrier S(X, 1), not X.
- The author forms the product of two pointed sets: carrier the chosen product, point the pair of the points.
- For a map q : 2 → X the two functors `SelectPoint(0)`, `SelectPoint(1)` give X with point q(0) or q(1). Their composites with the forgetful functor agree, with published coherent isomorphisms; the functors themselves are not isomorphic (`finiteSelectPoint_not_iso`), and the core must refuse to identify them.
- Second use: another source object, made by another constructor, goes through the same rows. A wrong endpoint does not elaborate. An unregistered object address in a target or a slot of a body is refused with `unregistered computation object`; an unregistered head is refused by the consumer (cas-dsl T161, T163).
- A reader without interest in declarations runs `lake env lean LeanCategories/Demo/PointedSets.lean` and reads lists of values.
- A maintainer who changes the library runs `just test-file FILE`, `just test-commit`; the push runs once at the end of the milestone.

## Decisions

- Owner and specification decisions: all of the above are in spec.md, research.md and interface.md.
- Inferred design decisions of this run: none.
