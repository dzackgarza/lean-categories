# Higher interfaces and realization adequacy for the retained CAS requirement

This is the fixed mathematical acceptance for [005 T204–T209](tasks.md),
the receiving decomposition of cas-dsl001 T001/T056 and FR-012. All six tasks
follow cas-dsl001 T172. They preserve the original higher mathematical scope;
the finite core neither waits for them nor establishes them. The actual
implementation/proofs belong to a separately assigned lean-categories worker.

These are future statements and proof obligations. No new theorem, model,
dependency compatibility or runtime implementation is claimed by this plan.
Before proof allocation, the existing mathematical-statement workflow checks
the precise dependent statements below. The proof workflow then binds that
accepted revision. A declaration-name census, a record of assumed laws,
`sorry`, an axiom, a homotopy-category shadow or selected examples does not
inhabit the required complete acceptance.

## Sources and reuse decision

The source authority is [FOUNDATIONS.md at a1cee9e](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/FOUNDATIONS.md),
Definitions 1.1–1.4, 2.1–2.6, 3.1–3.3, 4.1–4.7, 5.1–5.5, 7.1–7.3,
6.1–6.6, 8.1/8.5, 9.1–9.4, 10.1–10.3, 79.1–80.1 and
Conventions 64.1–64.5/Remark 65.1.
The existing checked ordinary classifier tasks 005 T001–T004 remain checked;
they are reused as ordinary realizations, not relabeled full higher models.

The selected formal substrate is the actual simplicial-set/quasicategory
development in Mathlib at
`9f5e3ee2890d150b4b0cd169c90365256c03287b`:
`AlgebraicTopology/Quasicategory/{Basic,Nerve,StrictBicategory}.lean` and
`AlgebraicTopology/SimplicialCategory/Basic.lean`. Their existing public types
include `SSet.Quasicategory`, `SSet.QCat`,
`CategoryTheory.SimplicialCategory.sHom` and
`CategoryTheory.Nerve.quasicategory`.
The actual StrictBicategory source constructs hom-*categories* by applying
`hoFunctor` to simplicial internal homs. It expressly does not supply the
full higher mapping objects or their required cartesian-closure theorem.
The existing local `CategoryTheory/OneCat/Universes.lean` similarly defines
`AmbientModel` as `Bicategory`; it remains the specified truncated model.

Riehl–Verity, [Fibrations and Yoneda's lemma in an infinity-cosmos](https://math.jhu.edu/~eriehl/yoneda.pdf),
JPAA 221 (2017), Definition 2.1.1, Example 2.1.4 and Sections 2–3,
fix the full quasi-categorically enriched model and distinguish it from its
homotopy 2-category. The actual
[Infinity Cosmos source at d5b7e3ca](https://github.com/emilyriehl/infinity-cosmos/blob/d5b7e3ca91c8fe51cacbdf580d7e39ead4945ec6/InfinityCosmos/ForMathlib/InfinityCosmos/Basic.lean)
provides reusable `PreInfinityCosmos`/`InfinityCosmos` signatures; its
[Goals source](https://github.com/emilyriehl/infinity-cosmos/blob/d5b7e3ca91c8fe51cacbdf580d7e39ead4945ec6/InfinityCosmos/ForMathlib/InfinityCosmos/Goals.lean)
does not assert that the missing concrete QCat realization has been proved.
That repository pins Lean 4.34.0-rc1 and a different Mathlib revision.
It is comparative mathematical/source evidence, not an admitted build dependency.

Extend the existing Mathlib definitions locally at
`LeanCategories/CategoryTheory/Higher/`; reuse existing compatible declarations
and checked proofs rather than replace their definitions. Prove the missing
concrete model facts at this owner. No external source edit is required by this
selected route, and an incompatible or axiom-bearing imported package cannot
discharge it. This does not introduce another catalogue, expression language,
native solver or runtime scheduler.

Ordinary nerve comparisons use Kerodon, Proposition 1.3.3.1, Proposition 1.5.3.3
and [Remark 5.5.3.10](https://kerodon.net/tag/020H).
The stable model uses Lurie,
[Higher Algebra, 18 September 2017](https://www.math.ias.edu/~lurie/papers/HA.pdf),
Sections 1.3.1–1.3.5 and 7.1.2, in particular Propositions 7.1.2.8/7.1.2.11.
The existing Mathlib
`Algebra/Homology/DerivedCategory/{Basic,KProjective,KInjective}.lean`
is ordinary derived-category material to compare with the new higher realization;
it is not itself an infinity-category realization.

## Fixed conventions and theorem boundary

Fix universes \(u<v\), with explicit lifts whenever an ambient construction
lives in the larger universe. Let \(\mathcal Q_u\) be the existing full
subcategory of \(u\)-small simplicial sets satisfying the inner-horn condition.
For \(A,B\in\mathcal Q_u\), the full mapping infinity-category is the simplicial
internal hom \(B^A\), not \(h(B^A)\) or its set of components.
A point of \(A\) is \(\Delta^0\to A\); a generalized point has its actual
domain \(K\to A\). Transformations and modifications retain their simplices,
faces, degeneracies and dependent endpoints.

Every equation below is universally quantified over its displayed admitted
objects, arrows, parameters and witnesses. An equivalence includes its actual
maps/inverse and coherence at the appropriate level. The notation fixes
mathematical types; implementation names cannot weaken those types.
Use the existing checked registry/interpretation and its actual source
expressions. The named check modules below contain complete conjunctions of
these fields, not independently chosen tests.

## H204 — the actual full higher model

For every \(u\)-small simplicial set \(K\) and \(B\in\mathcal Q_u\), prove
\(B^K\in\mathcal Q_u\). Supply enriched evaluation, identity and composition,
with the exponential adjunction natural in \(K,A,B\):
\[
 \operatorname{Hom}_{sSet}(K,B^A)
 \cong \operatorname{Hom}_{sSet}(K\times A,B).
\]
Prove identity/associativity on the full simplicial homs and compatibility
with every face and degeneracy, not merely their homotopy classes.

Realize the quasi-category cosmos of the cited Example 2.1.4: categorical
equivalences and isofibrations at these actual simplicial-set types; terminal
objects, small products, cotensors, pullbacks of isofibrations and countable
isofibration towers, with their enriched universal properties and the
isofibration/trivial-isofibration closure and Leibniz-cotensor laws of the
cited definition. All objects are cofibrant in this selected model.
Prove these facts for \(\mathcal Q_u\); an abstract parameter satisfying them
is useful for generic lemmas but is not this task's realization.

For each actual size enlargement \(u<v\), give the degreewise universe-lift
functor and the natural comparisons for points, mapping objects, composition,
the admitted cotensors and the required small diagrams. Retain both universe
parameters instead of identifying them. Expose the actual higher simplices
and the mapping-space/core constructions, with their endpoint equations.
The existing \(\operatorname{QCat.strictBicategory}\) is recovered only after
the explicit \(h\)-projection on mapping quasi-categories.

Fixed check: `CasCatalogue.HigherChecks.H204.fullModel` in
`LeanCategories/Catalogue/Higher/Checks/Model.lean` is the conjunction of
all the fields above, including the concrete realization and size comparisons.

## H205 — classifier fibres, boundaries and higher coherences

For every admitted \(p:E\to C\) and \(x:\Delta^0\to C\), construct the
homotopy fibre \(E_x=\Delta^0\times_C^h E\), with its projections, comparison
cell and universal equivalence of full mapping infinity-categories.
Its objects are actual selected lifts together with the comparison to \(x\);
its arrows and higher cells remain those of the fibre. Taking a core or a
set of components requires its explicit declared functor.

For every \(F:D\to C\), form \(F^*E=D\times_C^h E\) and prove the natural
fibre comparison \((F^*E)_d\simeq E_{F(d)}\), identity and composite reindexing
equivalences, and their unit/pasting coherences. For \(n\ge-1\), the
truncation hypothesis on \(p\) means that, for **every** test quasi-category
\(K\), the map of mapping spaces
\(\operatorname{Map}_{\mathrm{Cat}_\infty}(K,E)\to
\operatorname{Map}_{\mathrm{Cat}_\infty}(K,C)\) is \(n\)-truncated.
Prove preservation under the stated base changes and finite intersections.
At \(n=-1\) its fibres are empty or contractible; the pointwise condition
alone does not replace the quantified local condition. In the ordinary
presentation, prove the actual comparison for a replete fully faithful
inclusion. A selected lift is not recovered from mere existence.

For \(C\in\mathcal Q_u\) with its chosen finite products and every \(n\ge0\),
fix \(t_n:C\to C\times C\) by \(X\mapsto(X^n,X)\). Construct
\[
 \operatorname{Op}_n(C)
 =C\times^h_{C\times C}\operatorname{Fun}(\Delta^1,C)
\]
using \(t_n\) and the two endpoint evaluations. Prove its full mapping
universal property, projection and fibre comparison
\(\operatorname{Op}_n(C)_X\simeq\operatorname{Map}_C(X^n,X)\).
Objects include the actual operation and endpoint comparisons; maps include
their actual commuting coherence. Retain the nullary unit and binary
operation cases. No assignment \(X\mapsto\operatorname{Map}(X^n,X)\) on
arbitrary maps is silently treated as a functor or category of elements.
For a finite complete diagram of classifiers and all its specified structural
maps, form its homotopy limit with the full mapping-cone universal property;
a selected cospan cannot replace additional compatibility maps.

For every boundary inclusion \(i:K_0\hookrightarrow K\), quasi-category \(A\),
and actual boundary family \(b:B\to\operatorname{Fun}(K_0,A)\), construct
\[
 \operatorname{Ext}_i(b)
 = B\times^h_{\operatorname{Fun}(K_0,A)}\operatorname{Fun}(K,A).
\]
Prove the full classifier universal property, restriction equation and
naturality under maps of boundary-extension data, including pasting of
extensions. No replacement by only the two boundary composites is permitted.

For every specified infinity-operad \(O\), its actual chosen cofibrant cellular
presentation and symmetric monoidal infinity-category \(\mathcal M\) at the
declared universes, the matching limits are taken in \(\mathrm{Cat}_\infty\).
No unrelated completeness hypothesis is imposed on \(\mathcal M\).
The matching-tower construction must retain every attaching map, filler and
compatibility and give the comparison to the standard \(O\)-algebra
infinity-category. In particular, for the displayed cellular tower \(O_r\) with
\(O\simeq\operatorname{hocolim}_r O_r\), the required maps realize
\[
 \operatorname{Alg}_O(\mathcal M)
 \simeq \operatorname{holim}_r\operatorname{Alg}_{O_r}(\mathcal M),
 \qquad
 \operatorname{Map}^{h}_{\mathrm{Op}}(O,\operatorname{End}_{\mathcal M}(X))
 \simeq
 \operatorname{holim}_r
 \operatorname{Map}^{h}_{\mathrm{Op}}(O_r,\operatorname{End}_{\mathcal M}(X)).
\]
Here \(X\) is the actual object family indexed by the chosen colours; in the
single-colour case it is one object of \(\mathcal M\).
Each stage is the homotopy pullback of its actual attaching-boundary map.
Retain the chosen colours, free-cell attachments and the named operad model;
the theorem is quantified over that supplied presentation, not a guessed
list of independent fillers. The comparisons are natural for maps of the
specified presentations and the induced algebra functors of the admitted
strong symmetric monoidal functors, with their actual parameter maps, and
respect restriction/substitution. No extra preservation of arbitrary ambient
limits is inferred. Reuse the existing \(A_\infty\)
associativity/pentagon instance of 005 T003 and its ordinary comparison;
that single instance does not replace the quantified matching statement.

Separating control: in the groupoid with distinct isomorphic objects 0 and 1
and exactly one arrow between each pair, the homotopy fibre of the inclusion
of 0 over 1 is contractible and inhabited, while the literal strict fibre is
empty. Publish the actual equivalence; do not use a strict equality fibre.

Fixed check: `CasCatalogue.HigherChecks.H205.classifiers` in
`LeanCategories/Catalogue/Higher/Checks/Classifiers.lean` conjoins these
constructions, all universal/naturality/coherence statements and the control.

## H206 — the exact ordinary realization

For all ordinary categories \(C,D\) at their actual object/hom universes,
construct the nerve \(NC,ND\) using the existing nerve and prove the natural
simplicial isomorphism
\[
 N(\operatorname{Fun}(C,D))\cong\operatorname{Fun}(NC,ND).
\]
Its object/action/component formulas must be the ordinary functor and
natural-transformation formulas; evaluation, identities, composition,
whiskering and the required higher simplices commute with the isomorphism.
The \(n\)-simplex comparison is the actual identification between
\([n]\to\operatorname{Fun}(C,D)\) and \([n]\times C\to D\).
Prove the corresponding discrete mapping-space comparison for objects of
an ordinary category and the core comparison with its actual isomorphisms.

For every ordinary diagram \(d:J\to C\), prove that its selected ordinary
limit/colimit cone is universal iff its nerve is universal for \(Nd:NJ\to NC\).
The result includes the actual legs, mediators and unique-factor equations.
It concerns constructions *inside \(NC\)*, not an assertion that an inclusion
into another infinity-category preserves all colimits. For classifiers and
reindexing, compare the existing ordinary iso-comma/weak pullback model to
H205's homotopy construction; a strict fibre requires the actual extra
hypothesis that makes its comparison valid.

Retain the natural unit of \(0\)-truncation and prove
\(\operatorname{Map}(\tau_{\le0}X,S)\simeq\operatorname{Map}(X,S)\)
for every space \(X\) and \(0\)-truncated space \(S\). A reduction to components
is admitted only for observations through this stated comparison.
As the fixed negative control, the homotopy pushout
\(*\leftarrow\{0,1\}\to *\) in spaces has nontrivial fundamental group
\(\mathbb Z\), whereas its ordinary set pushout is a singleton.
Thus the set quotient does not preserve the promised loop observation.
This control does not alter any correctly typed ordinary set colimit.

Fixed check: `CasCatalogue.HigherChecks.H206.ordinaryRealization` in
`LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean`.
The entire general comparison and its controls are required.

## H207 — compositional adequacy of declared reductions

Extend the existing `Catalogue/Syntax.lean`/`Interpretation.lean` and
realization declarations of 005 T006/T008/T009/T010. There is no second
expression grammar or evaluator. The exact fragments are the existing
well-typed category/object/map, application, composition, public-constructor,
projection, substitution, cell, diagram, filler and operadic expressions,
with their full dependent contexts and all admitted hypotheses.

For any two actual realizations \(M,H\), actual comparison on their context
and result families, and every primitive in an admitted fragment, require
the actual natural comparison between its two interpretations with the exact
parameter/endpoint types. For every well-typed expression \(e:\Gamma\to T\)
in that fragment, construct the induced comparison
\[
 I_T\circ\llbracket e\rrbracket_M
 \simeq \llbracket e\rrbracket_H\circ I_\Gamma.
\]
Prove the application/projection/identity/composition clauses, substitution
for every \(\sigma:\Delta\to\Gamma\), and compatibility of these comparisons
with every declared cell, filler boundary and continuation. For an
observation through an explicitly truncated target, use H206's actual
observation comparison rather than falsely asserting an equivalence before
truncation. The source of a partial operation is its declared subcategory;
the proof covers every input in that source.

This conditional compositional theorem is only one part of acceptance.
Instantiate and prove its primitive comparison premises for every reduction
promised by the complete CAS FR-012 and the existing catalogue/version
interfaces. Ordinary constructions use H206 within their actual ordinary
ambient; stable/derived ones use H208. Preserve the original input domains
and complete continuations. An unproved premise, an unexplained
`Adequate` flag or disabling a promised continuation does not complete the
task. The selected homotopy-fibre point and every required higher cell must
survive the actual interpretation; they cannot be reconstructed from a
truncated result. The H205 strict-fibre and H206 loop controls must fail the
inappropriate reduction while their correctly typed interpretations remain
available.

Fixed check: `CasCatalogue.HigherChecks.H207.compositionalAdequacy` in
`LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean`.
Its generic theorem is proved before the final instantiation conjunction;
the task closes only when both hold. The concrete instantiations consume
every exact version release in the existing downstream owner table and H208
for stable reductions. H208 does not depend on this full task.

## H208 — stable/derived comparison and the existing complexes

For every ordinary coefficient ring \(R\) at the declared universe, realize the stable
infinity-category
\(\mathcal D(R)=N(\operatorname{Ch}(R))[W^{-1}]\), where \(W\) is the actual
class of quasi-isomorphisms. Prove its localization universal property on
full functor infinity-categories:
\[
 \operatorname{Fun}(\mathcal D(R),E)
 \simeq \operatorname{Fun}_W(N\operatorname{Ch}(R),E)
\]
for every target infinity-category \(E\).
Retain higher mapping data. Prove that its homotopy category agrees with
the existing ordinary derived category; equality of those homotopy
categories alone does not establish the higher realization.

The ordinary selected complexes/maps remain the exact work of
[009 T159–T161](../009-algebraic-category-catalogue/tasks.md).
H208 consumes their constructor/action children T159/T160; the full T161
release consumes H208 for its remaining higher/cofiber adequacy comparison,
so the producer never waits for that consumer's complete release. The fixed rows are
[081 A01–A03](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01).
For every such complex, cochain map and supplied homotopy, provide the
actual localization maps and their coherent comparisons. Homology of the
higher realization agrees naturally with the actual cycle/boundary
quotient, including all induced maps and both comparison directions.
The chosen signed cone maps to the actual cofiber diagram, and a supplied
quasi-isomorphic free/projective model maps by its *actual augmentation*.
Freeness and quasi-isomorphism remain separate admission predicates. The
presentation classifier maps an actual chosen complex/resolution and its
augmentation to the corresponding object of \(\mathcal D(R)\); a chosen
presentation remains its selected homotopy-fibre lift with that comparison.

For every admitted ring map \(R\to S\), compare scalar extension with
\(S\otimes_R^{\mathbb L}-\) using the actual chosen K-flat/projective
replacement or the proved domain on which the supplied complex already
computes it. Prove naturality in cochain maps, identity/composition of base
change and compatibility with the cofiber/augmentation comparisons.
One applies scalar change to the complex before taking homology; no general
exchange of these operations is asserted.

Fixed negative controls, with their actual maps: the resolution
\(\mathbb Z\xrightarrow{2}\mathbb Z\to\mathbb Z/2\) computes
\((\mathbb Z/2)\otimes_{\mathbb Z}^{\mathbb L}(\mathbb Z/2)\) with nonzero
homology in degrees 0 and 1, while the ordinary tensor is concentrated in
degree 0; the acyclic nonsplit complex
\(0\to\mathbb Z\xrightarrow{2}\mathbb Z\to\mathbb Z/2\to0\)
has no contracting homotopy although its image in the derived category is
zero. Preserve the original `complexes-v0.cas`/`complex-cones-v0.cas`
questions and all original negative admissions without replacing them by
these controls. Conventions are translated explicitly when the actual
cochain library uses cohomological indices.

Fixed check: `CasCatalogue.HigherChecks.H208.derivedRealization` in
`LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean`.

## H209 — full receiving publication

Publish the actual H204–H208 declarations, their whole dependent types,
laws and all required comparison/component families through the existing
registry and the existing proof/executable-body distinction. Incorporate
the full 005 T008 cell/diagram/filler interface; it remains an independent
unchecked task until its complete original acceptance holds.
Use already proved 005 T001–T004 without changing their statuses.

The fresh `Integration/RegistryConsumer/` check must reconstruct the actual
higher interface, select an ordinary comparison and a stable comparison,
apply them to objects, nonidentity maps, substitution and the prescribed
continuations, and reject each inappropriate reduction at the actual
mathematical admission. A concrete higher model must be present in this
tuple; assumed model laws and an ordinary bicategory-only tuple fail.

Fixed check: `CasCatalogue.HigherChecks.fullFR012Publication` in
`LeanCategories/Catalogue/Higher/Checks/Release.lean` contains H204–H208,
every exact CAS FR-012 clause, the original higher/classifier/operadic
scope, the existing ordinary complex release and the fresh consumer
checks. The exact receiving tuple is 005 T204–T209 together with 005 T008
and 009 T159–T161. CAS T001 consumes the full mathematical interface;
CAS T056 independently checks the complete realization/adequacy and
product claims. Neither parent is completed merely by this planning text.
