# Foundational correspondence search

The [fixed source population](https://github.com/dzackgarza/lean-categories/tree/91328d012d59cc49a40b05496e01fa389d4808b3/corpus) has 19,318 units. Existing mapping rows without a delivered implementation account for 5,210 units. Another 1,117 rows cover only definitions. The remaining 6,812 units in the search had no prior mapping row and all belong to Kerodon. They are reported separately throughout.

The search queried the Formalization Corpus literature API with the 17 work titles and checked the returned citation author. A title can identify multiple books; some providers use only a DOI, tag URI or alternate edition. Work-level retrieval returned 3,373 work–assertion pairs across 14 titles. The title of a book is insufficient evidence for any particular passage. Numbered statements and stable unit IDs were queried in addition to work names. Existing declaration names were reverse-queried; all Kerodon units in these two cohorts were queried by their source tag URIs. The [query evidence](issue-255-search.json.gz) records the query parameters, source IDs, provider revision, path and line of each resulting candidate. Work title retrieval is shared by units of the same book. Candidates obtained by matching a unit's statement to a work-level result remain candidates until a source comparison establishes the route.

## Declaration-to-literature results

The reverse lookup returned 28 assertions for 27 existing declaration spellings and 31 distinct source units. Comparison used both the provider's recorded revision and the project Mathlib pin `9f5e3ee2890d150b4b0cd169c90365256c03287b`. A citation for a declaration already named as a component in a canonical mapping generally confirms that component. The missing implication recorded in the unit still requires its own proof.

| Declaration queried | Source comparison and disposition |
| --- | --- |
| `TopologicalSpace` | Wikidata identifies the ambient structure already used by FC02-C02-U002. |
| `IsCoveringMap.injective_path_homotopic_map` | The Hatcher citation concerns injectivity for coverings. FC02-C09-U045 and FC07-C01-U046 already name it. It adds no subgroup/range theorem or monodromy comparison. |
| `NumberField.RingOfIntegers` | The Wikidata concept matches the definition already used by FC04-C09-U013. The Gaussian-integer example requires a separate identification. |
| `Module.Flat.projective_of_finitePresentation` | Stacks 00NX concerns finite presentation over a commutative ring. FC05-C04-U007 also requires the one-sided noncommutative statement. |
| `Algebra.IsTranscendentalSeparable` | Stacks 030O describes the separability notion already identified in FC05-C09-U041; the definition supplies no new result-layer implication. |
| `CategoryTheory.Equivalence` | Stacks 001J confirms the equivalence data in FC05-CA-U025. It supplies no proof for the examples in that row. |
| `Algebra.trdeg` | Stacks 030G supplies the transcendence degree in FC06-C01-U031; the dimension comparison needs another declaration. |
| `UniqueFactorizationMonoid.iff_forall_isPrincipal_of_height_eq_one` | Stacks 0AFT is the algebraic component in FC06-C01-U036. It does not identify an affine hypersurface with its classical locus. |
| `Field.exists_primitive_element` | Stacks 030N is the finite separable primitive-element theorem already present in FC06-C01-U078. |
| `exists_isTranscendenceBasis_and_isSeparable_of_linearIndepOn_pow_of_adjoin_eq_top` | Stacks 0H71 confirms the generator and separability hypotheses of the existing FC06-C01-U080 component. |
| `IsRegularLocalRing` | Stacks 00KU defines regular local rings. FC06-C01-U095 needs the equivalence with the geometric Jacobian condition. |
| `IsDedekindDomain` | The cited definition leaves FC06-C01-U117's inseparable integral-closure case open. |
| `IsCoveringMap.liftHomotopy` | Hatcher's homotopy lifting result provides the existing component of FC07-C04-U005. A lift of one homotopy does not construct the induced isomorphisms on all higher homotopy groups. |
| `ClassGroup` | Wikidata identifies ideal class groups; FC09-C01-U096 already uses the class group. |
| `AlgebraicClosure` | The upper-case declaration constructs an algebraic closure (Stacks 09GT). Case-insensitive search also returned lower-case `algebraicClosure`, the relative algebraic closure in an extension (09GI). Neither supplies the missing unramified-extension comparison of FC09-C01-U131. |
| `Padic` | The concept link confirms the field already underlying FC09-C02-U059. The row distinguishes its local-field hypotheses and logarithm references. |
| `Algebra.norm` | Stacks 0BIF confirms the determinant norm used by FC09-C06-U021. The determinant on one field extension supplies no product formula for idèles. |
| `RootPairing.weylGroup` | The Wikidata concept supplies neither the full orthogonal-group comparison in FC11-C04-U019 nor any new proof for FC14-C06-U001. |
| `Irreducible` | The concept citation identifies the element predicate already in FC13-C01-U024. |
| `Ideal.IsUnmixed` | PaperLib's predicate compares associated and minimal primes. Its `Ideal.IsHeightUnmixed` adds equality of heights. The height-generated ideal theorem and Cohen–Macaulay characterization in the adjoining Macaulay module give additional routes for FC13-C06-U030 and FC13-C06-U032, now recorded there. |
| `IsRegularLocalRing.uniqueFactorizationMonoid` | The PaperLib reference states the all-dimensions theorem of FC13-C07-U025. The previous open Mathlib PR and the PaperLib/TauCeti proof are distinct port routes. The original PR file path is absent from the project pin. |
| `LieAlgebra.HasTrivialRadical` | The modular Lie algebras citation confirms the vanishing-radical predicate, already distinguished from the direct-sum predicate in FC14-C01-U042. |
| `Module.End.eigenspace` | The linear-algebra citation supplies the existing eigenspace in FC14-C02-U044, without the raising/lowering or highest-weight results. |
| `IsAlgClosed` | Stacks 09GR identifies an ambient field assumption in FC14-C04-U009, U021, FC14-C05-U022, U034 and FC14-C06-U001. It does not add characteristic-zero or representation-theoretic claims. |
| `LieAlgebra.IsSemisimple` | The modular Lie algebras citation identifies a structural assumption on the ambient algebra in FC14-C05-U022 and FC14-C06-U001. |
| `Module.Dual` | The Wikidata concept covers the ambient linear dual of FC14-C07-U038; the integral conditions defining the dual lattice are additional data. |
| `Circle` | The Wikidata concept covers the circle group already known for FC16-C12-U037. The anisotropic real torus identification remains a separate theorem. |

## Kerodon tag checks

Seven direct tag URI matches had no previous canonical mapping row. The reviewed comparison is in the FC17 mapping for each accepted component. Four matches cover the complete passage at the project pin (01BB, 01BJ, 01BR, 02MK). Two are partial (003C, 02MH). For 003C the missing clause is the singular simplicial set example. For 02MH it is the example of a braced simplicial set with a singular nondegenerate simplex. The seventh tag, 02MT, cites a Mathlib instance for the nerve of a poset. The actual source requires a finite nonsingular simplicial set equipped with a universally localizing map to the given finite simplicial set. The instance constructs no such map. Its citation therefore supplies no mapping for that unit. [Kerodon 02MT](https://kerodon.net/tag/02MT) · [cited declaration at the project pin](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/AlgebraicTopology/SimplicialSet/Nonsingular.lean#L73-L84)

## Work-level discoveries

Six rows previously labelled unmatched gained a PaperLib proof source. Weibel's Hopf formula 6.8.8, Hartshorne II.7.14, Neukirch VI.7.5 and Matsumura 16.2 have reference-port evidence for their mathematical conclusions. The other two supply a component: the Rees-model exceptional fibre for Hartshorne I §4 and the positive-definiteness equivalence in Humphreys §6.4. The individual rows record the remaining comparison and the dependency and toolchain difference. Three more existing Matsumura rows gained the additional sources described above. On the same six IDs, the production code search for each fully qualified declaration returned zero files in all six cases. Searching the paired spellings also found ingredients of the blowing-up and class-field results. The correspondence query supplied all six formal source modules.

The reviewed PaperLib proof sources use Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and TauCeti `d91980bdc255e6e50506be147ad9bcb88eb9fcc0`. The upstream full Lean build passed at `7537be1fb5dd9509d3396e21e965844ca47c6d6d`, whose PaperLib tree and package pins are identical to the `7308d778fb017668cbed66cd6ebb2cd693f6d181` citation revision. No downstream port is counted as compiled. [Build, lint and audit run](https://github.com/google-deepmind/formal-papers/actions/runs/48559313462)
