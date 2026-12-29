# Sets with injective maps

**Status:** required in version 1, milestones v1.27, v1.28 and v1.19 in dependency order. **Depends on:** `010-public-api-functorial-transport` v1.18b, `011-rankings-and-frames`, `013-obligations-and-routes` (obligation rows, regions and the route report).

This feature adds one small category to the catalogue. It is the last formal work of version 1 and serves as its closing audit: it is carried out by a weaker model than the one that built version 1, which receives only the [role document](../../docs/roles/formalization.md), this specification, the catalogue file `specs/012-category-interfaces/items/087-mono-sets.md` and the task record. If the category can be added this way, the interfaces of version 1 are sufficient for later work.

## The mathematics

`MonoSets` has all sets as objects and the injective functions as morphisms. It is the wide subcategory of the category of sets on its monomorphisms. Injectivity is a property of a map, not extra data. No finiteness is assumed anywhere in the definition of the category or of its functors. Finiteness occurs only in the counting formula, for the reason stated there, and as the region on which values can be listed.

The table lists the twelve catalogue items with the exact content that this feature publishes. "Computed" means that the item has a wire form and a program can compute it. "Stored" means that evaluation reads data the object or map already carries. "Derived" means that the value is a composite of other items.

| Item | Content | Evaluation |
|---|---|---|
| `087.injection` | A map `f : X → Y` with `f(x) = f(x') ⇒ x = x'` is a morphism. Identities and composites are injective; if `g ∘ f` is injective then `f` is. | a construction, computed: injectivity is decidable for finite `X` with an equality test; for infinite `X` a proof is part of the input |
| `087.to-sets` | The functor `MonoSets → Sets`, identity on objects and maps. It is bijective on objects and faithful, not full (6 of the 9 maps `[2] → [3]` are in the image). It preserves pullbacks, equalizers and filtered colimits; `X` and `Y` have no product in `MonoSets` when `X` is not empty and `Y` has at least two elements, since the projection `X × Y → X` would have to be injective; a product that exists has the underlying set `X × Y`. | stored |
| `087.core-inclusion` | The functor `Core(Sets) → MonoSets`, a bijection regarded as an injection. Every isomorphism of `MonoSets` is in the image, so `Core(Sets)` is the core of `MonoSets`. | derived from `087.injection` |
| `087.disjoint-union` | The functor `(X, Y) ↦ X ⊔ Y`, `(f, g) ↦ f ⊔ g`, with unit `∅`; it is a symmetric monoidal structure whose unit is initial, and `MonoSets → Sets` is strong monoidal to `(Sets, ⊔)`. The inclusions `X → X ⊔ Y ← Y` are morphisms. Their cocone is a coproduct in `MonoSets` if and only if `X = ∅` or `Y = ∅`. The copairing of `h : X → W` and `k : Y → W` is injective if and only if `h` and `k` are injective with disjoint images. Every span of injections `f : Z → X`, `g : Z → Y` has the amalgam `X ⊔_Z Y` in `Sets` with both legs injective; this Set pushout is a pushout in `MonoSets` if and only if `f` or `g` is surjective. | derived from the coproduct of sets |
| `087.core-triangle` | `Core(Sets) → MonoSets → Sets` equals the inclusion `Core(Sets) → Sets`. | derived, identity components |
| `087.cardinality` | The functor `MonoSets → Cardinalities`, `X ↦ \|X\|`, `f ↦ (\|X\| ≤ \|Y\|)`. If `\|X\| ≤ \|Y\|` then `Hom(X, Y)` is not empty. It is surjective on objects and not faithful. | derived from the cardinality of sets |
| `087.cardinality-triangle` | `Core(Sets) → MonoSets → Cardinalities` equals `Core(Sets) → Cardinals → Cardinalities`. | derived, identity components |
| `087.k-subsets` | For `k ∈ ℕ`: `Sub_k(X) = {A ⊆ X : \|A\| = k}` and `Sub_k(f)(A) = f(A)`. This is a functor `MonoSets → MonoSets`. `\|Sub_k(X)\| = C(\|X\|, k)` for finite `X`; `Sub_0(X) = {∅}`; `Sub_1(X) ≅ X`. Injectivity is needed for truth: `[2] → [1]` sends the 2-element subset to a 1-element set. | computed for finite `X` |
| `087.k-subsets-inclusion` | The natural transformation `Sub_k ⇒ 𝒫 ∘ (MonoSets → Sets)`, `A ↦ A`, where `𝒫` acts by direct image. The finite power set functor restricted to `MonoSets` is the coproduct of the `Sub_k`. | computed for finite `X`, as the indicator map `X → [2]` of `A` |
| `087.two-subsets-comparison` | The functor of two-element subsets on `Core(Sets)` equals `Core(Sets) → MonoSets →(Sub_2) MonoSets → Sets`. | derived, identity components |
| `087.partial-inverse` | An injection `f : X → Y` gives the partial map `f† : Y ⇀ X` with domain `f(X)` and `f†(f(x)) = x`. `(g f)† = f† g†` and `f† f = id_X`. This is a functor from `MonoSets` to the opposite of the category of sets and partial maps. | computed for finite `X`, as the total map `Y → X ⊔ 1` with value the added point outside `f(X)` |
| `087.count-injections` | For finite `X`, `Y` with `\|X\| = k`, `\|Y\| = n` there are `n(n−1)⋯(n−k+1)` injections (0 for `k > n`), listed in lexicographic order as the words of length `k` without repeats. Finiteness is needed for truth of the formula: `Hom([1], ℕ)` is infinite. | derived from the traversal of words and `087.injection` |

**Universal-property boundary for `087.disjoint-union`.** Write `P = X ⊔_Z Y`, with canonical injections `i` and `j`. Each element of `P` comes from `X` or `Y`; the two images intersect exactly in the common image of `Z`. For a compatible pair of injections `h : X → W`, `k : Y → W`, the unique Set mediator `m : P → W` is injective precisely when `h(X) ∩ k(Y) = h(f(Z)) = k(g(Z))`. If either span leg is surjective, this equality holds for every such pair (or, equivalently, `P` is the other target and its mediator is the corresponding injection). Otherwise choose `x ∈ X \ f(Z)` and `y ∈ Y \ g(Z)`. Quotient `P` by identifying just `i(x)` and `j(y)`: the quotient is injective on each of `i(X)` and `j(Y)`, giving a compatible pair whose mediator is not injective. Thus the Set pushout fails the pushout property in `MonoSets`. No alternative pushout exists: a pushout in `MonoSets` would map injectively to `P` by universality, and that map is surjective since its image contains both canonical images, hence is an isomorphism. Taking `Z = ∅` proves the coproduct criterion. In particular an empty summand gives a coproduct, an identity span leg gives a pushout, and the existing two singleton counterexamples establish failure in general. These are statements about the specified construction; the fixed Lean counterexamples `disjointUnion_not_coproduct` and `amalgam_not_pushout` and their acceptance are unchanged.

The feature does not restrict an obligation to finite sets. Each obligation row has the full category `MonoSets` as its source; the two regions `finite` and `infinite` are registered on it, so that a partial implementation can state what it covers. The category itself is the largest example of a class of maps: on `cat.sets` the injective maps are the registered class `arr.sets.injective`, and the maps of `MonoSets` are exactly the maps of this class. An implementation of an operation on sets that handles injective maps only says so with the name of the class.

## Requirements

- **FR-001**: Every catalogue item `087.*` has at least one registry row: nine obligation rows (`injection`, `to-sets`, `core-inclusion`, `disjoint-union`, `cardinality`, `k-subsets`, `k-subsets-inclusion`, `partial-inverse`, `count-injections`) and three cell rows (`core-triangle`, `cardinality-triangle`, `two-subsets-comparison`).
- **FR-002**: The category, its functors and its laws are stated for all sets. A hypothesis of finiteness occurs only in counting theorems and in the algorithms, with its reason in the docstring.
- **FR-003**: Existing declarations are reused: the wide subcategory construction, the core, the disjoint union of sets, the two-element subsets on the core, the cardinality functor, the power set functor and the finite power set functor. No existing row changes.
- **FR-004**: The route report of `cat.mono_sets` and of `cat.core_sets` has no unanswered pair.
- **FR-005**: Every sentence after `test:` in the catalogue file is a proved example, and every sentence after `not:` is refuted by a proved example.
- **FR-006**: The document `docs/roles/formalization.md` is sufficient for the work of this feature.
- **FR-007**: The functor to sets sends every map to the class `arr.sets.injective`, and this is a row of the registry. A file in `LeanCategories/Demo/` prints the constructions on small sets.

## Success criteria

- **SC-001**: `lake exe cas-catalogue-routes --category cat.mono_sets` ends with `result: 0 unanswered, 0 coherence equations open`.
- **SC-002**: `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` prints `statements: <n> rows, 0 findings`.
- **SC-003**: The snapshot contains nine obligation rows and three cells of this category.

## Relation to later versions

The complete category in version 2 adds power objects and further operations to the same declarations. The statements of `specs/005-catalogue-foundation-and-release` about this category (injective maps with their actual underlying functions; `Sub_n` for every `n`, including `n = 0` and `n > |X|`; refusal of a map that is not injective even when `n = 0` or the source is empty; injectivity of the induced map; the square with the inclusion in the power set; the comparison on the core with its inverse) are proved here or kept unchanged for version 2, and nothing proved here is replaced there.
