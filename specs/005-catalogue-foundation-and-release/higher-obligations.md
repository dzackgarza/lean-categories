# Higher interfaces and realization adequacy for the retained CAS requirement

This is the fixed mathematical acceptance for [005 T204–T209 and T213–T372](tasks.md),
the receiving decomposition of cas-dsl001 T001/T056 and FR-012. All these tasks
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

T205 is the complete publication of the following four separately assigned proof deliveries. None of their remaining obligations is waived by that decomposition.

### H213 — homotopy fibres and coherent reindexing

For every admitted \(p:E\to C\) and \(x:\Delta^0\to C\), construct the
homotopy fibre \(E_x=\Delta^0\times_C^h E\), with its projections, comparison
cell and universal equivalence of full mapping infinity-categories.
This is the categorical homotopy fibre in Cat∞, not a space-valued fibre of cores; its morphisms need not be invertible. Use the actual Isom(C) endpoint-pullback model of [Kerodon4.5.3.1](https://kerodon.net/tag/032Z).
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

Fixed child check: CasCatalogue.HigherChecks.H213.fibres in LeanCategories/Catalogue/Higher/Checks/Fibres.lean includes the two-isomorphic-objects control below.

### H214 — operation classifiers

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

Fixed child check: CasCatalogue.HigherChecks.H214.operations in LeanCategories/Catalogue/Higher/Checks/Operations.lean.

### H215 — boundary-extension classifiers

For every boundary inclusion \(i:K_0\hookrightarrow K\), quasi-category \(A\),
and actual boundary family \(b:B\to\operatorname{Fun}(K_0,A)\), construct
\[
 \operatorname{Ext}_i(b)
 = B\times^h_{\operatorname{Fun}(K_0,A)}\operatorname{Fun}(K,A).
\]
Prove the full classifier universal property, restriction equation and
naturality under maps of boundary-extension data, including pasting of
extensions. No replacement by only the two boundary composites is permitted.

Fixed child check: CasCatalogue.HigherChecks.H215.boundaries in LeanCategories/Catalogue/Higher/Checks/Boundaries.lean.

### H216 — complete cellular-operad matching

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

Fixed child check: CasCatalogue.HigherChecks.H216.operads in LeanCategories/Catalogue/Higher/Checks/Operads.lean.

Separating control (owned by H213): in the groupoid with distinct isomorphic objects 0 and 1
and exactly one arrow between each pair, the homotopy fibre of the inclusion
of 0 over 1 is contractible and inhabited, while the literal strict fibre is
empty. Publish the actual equivalence; do not use a strict equality fibre.

Fixed check: `CasCatalogue.HigherChecks.H205.classifiers` in
`LeanCategories/Catalogue/Higher/Checks/Classifiers.lean` conjoins these
constructions, all universal/naturality/coherence statements and the control.

## H206 — the exact ordinary realization

T206 publishes the complete independently proved H218/H219 comparison. It does not wait for the operadic theorem H216 or full classifier publication H205.

### H218 — ordinary nerve and diagram comparisons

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
into another infinity-category preserves all colimits. Include every explicit product, functor/Arrow, opposite, Core, slice/coslice, Elements and source-declared full-subcategory comparison in the fixed ordinary-instance table below, with both directions and projection/naturality equations.

Fixed child check: CasCatalogue.HigherChecks.H218.nerve in LeanCategories/Catalogue/Higher/Checks/Nerve.lean.

### H219 — ordinary classifiers and truncation observations

For classifiers and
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

Fixed child check: CasCatalogue.HigherChecks.H219.ordinaryClassifiers in LeanCategories/Catalogue/Higher/Checks/OrdinaryClassifiers.lean.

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

### H217 — independently assignable compositional theorem

The generic theorem is owned by 005 T217. It consumes the existing accepted syntax/interpretation and lawful realization types, and is proved before any complete version-instance release. Its hypotheses are the actual typed primitive comparisons below. It quantifies over the full existing syntax fragment and proves application, projection, identity, composition, dependent substitution, cell boundaries and all admitted continuations. It does not assume the final concrete primitive premises have been discharged. Its separate fixed target is CasCatalogue.HigherChecks.H217.genericCompositionalAdequacy in LeanCategories/Catalogue/Higher/Checks/GenericAdequacy.lean.

### Fixed ordinary comparison for each literal A-row

This specifies actual maps, rather than an unspecified pair of models. Let J be the ordinary-nerve realization fixed by H218. For each actual category C in an A-row, J(C)=N(C). Its object map sends X to the vertex X; a morphism f:X→Y goes to its actual nerve edge. On an n-simplex (X₀→…→Xₙ), the map of J(F) is
\[
 (X_0\xrightarrow{f_1}\cdots\xrightarrow{f_n}X_n)
 \longmapsto
 (F X_0\xrightarrow{F f_1}\cdots\xrightarrow{F f_n}F X_n).
\]
Faces compose the displayed arrows and degeneracies insert their actual identities. For every X,Y the comparison of the ordinary hom-set with Map_{NC}(X,Y) sends f to that edge, has the actual edge-reading inverse, and identifies the full mapping space with the discrete hom-set. A natural transformation η is the map NC×Δ¹→ND induced by its actual functor [1]×C→D; its cross arrow on f:X→Y is η_Y∘F(f)=G(f)∘η_X. Natural isomorphisms retain the two actual component arrows and inverse equations. A generalized point k:K→C maps to the actual N(k):NK→NC. A selected set element is still its original global-element map, not a vertex in the wrong category.

For a row a, its exact dependent parameter telescope is the one fixed in a.Inputs and the displayed whole source-family types, including every category-owned telescope repair and every original domain hypothesis. The target category/family is the one in that same type. No implementer chooses a new context, easier target or different observation. The higher term is the existing catalogue interpretation of that same registered public term in J; it is not a separately maintained native term or a redefinition chosen to make the comparison true.

The category-constructor comparisons used in c are fixed maps as well:

| Actual ordinary constructor | Higher-to-ordinary nerve comparison and inverse |
| --- | --- |
| Product C×D | Pair the two n-simplex chains to obtain the chain of pairs in N(C×D); inverse takes the two projections. |
| Fun(J,C), including Arrow(C) at J=[1] | H218's exponential comparison reads an n-simplex as the actual functor [n]×J→C and curries it to [n]→Fun(J,C); inverse evaluates that functor. |
| Opposite Cᵒᵖ | Reverse the ordered simplex and all its arrows, with the inverse reversal. |
| Core(C) | Keep exactly the edges that are actual isomorphisms; the inverse reads the same isomorphisms and their uniquely determined inverse arrows. |
| Over(C,c) and Under(C,c) | Read the actual chain with its commuting arrows to c, or from c, respectively; inverse forms the corresponding nerve slice simplex. |
| Elements(F), F:C→Sets | Use the concrete simplicial left-fibration model whose n-simplices are a chain c₀→…→cₙ together with x₀∈F(c₀); subsequent x_i are F(c₀→c_i)(x₀). This is exactly the chain in the ordinary category of elements. Prove its left-fibration, fibre Disc(F(c)) and transport properties. No unproved general straightening premise is substituted. |
| A source-declared full subcategory or selected mono-arrow category | Restrict that same chain comparison to its exact object/admission predicate and actual arrow equations. For Subobjects retain the source's actual total mono-arrow/fixed-base category; do not replace it by a set of isomorphism classes. |

These fixed maps use [Kerodon1.5.3.3](https://kerodon.net/tag/005Z) for the exponential and [Kerodon5.3.3.19](https://kerodon.net/tag/036N) for the discrete-fibre weighted nerve. Both directions, naturality in all actual source functors/parameters and compatibility with the corresponding projections are part of H218. Chosen object-level limits and colimits use its unique-mediator comparison inside N(C). These maps and the exact source-row chosen-model isomorphisms are the only c maps in the instance statement; there is no free comparison parameter to choose during implementation.

For precision, every action square is checked after these fixed category comparisons put its source and target in the named ordinary nerve. For f:X→Y it has the typed form c_Y∘H(f)=N(f)∘c_X. Consequently every subsequent arrow k:Y→Z obeys c_Z∘H(k)∘H(f)=N(k)∘N(f)∘c_X. For a functor continuation K:C→D, let η_K:H(K)⇒N(K) be the actual component comparison. Its composite-object comparison is fixed by
\[
 c_{K(d)}=(\eta_K)_{N(d)}\circ H(K)(c_d)
        =N(K)(c_d)\circ(\eta_K)_{H(d)}.
\]
These equations specify the whiskering rather than composing a functor with an untyped value. Dependent substitution is the same component/pasting equation on the existing context interpretation, with the actual parameter equalities from the row. A parameter family with only a declared Core action is never assigned a functor on unrelated parameter maps.

The row-specific a.NerveValues is the complete predetermined conjunction, for every family d in a.Values and every admitted parameter tuple p: the higher interpretation of d(p) equals its actual J-image at that displayed semantic sort, with the maps just defined. Where the row requires a selected-model isomorphism c_d rather than literal equality, the comparison is exactly J(c_d), with J(c_d⁻¹) as inverse. The two endpoint comparisons are fixed by those same source declarations, not quantified as arbitrary unproved parameters. All proof/structure fields required to type a returned functor, homomorphism, cone or classifier remain present.

The row-specific a.NerveActions requires this actual square for every action f in a.Actions on its original admitted source:
\[
 c_{\mathrm{out}}\circ\llbracket f\rrbracket_J
   =J(f_{\mathrm{source}})\circ c_{\mathrm{in}}.
\]
The endpoint maps c are exactly the compositional nerve-constructor maps in the table and the J-images of the source row’s actual chosen-model comparisons; identities are used only when both selected endpoints already coincide. The square is at the full dependent type of f, not only on a sample. For an ordinary functor the n-simplex formula above is mandatory; for a morphism family it is the actual edge formula; for a natural component it is the displayed [1]×C formula. Each required defining equation in a.Actions and a.Laws is sent through those same maps. In particular a mediator retains every leg equation, a quotient descent retains d∘q=h, and an admitted map retains its full preservation predicate. A source row with only a Core action is not given an action on arbitrary maps.

The row-specific a.NerveObservations requires, for every actually well-typed public continuation k and every admitted dependent substitution σ in the existing syntax,
\[
 c_Z\circ H(k)\circ H(d)=N(k)\circ N(d)\circ c_X,\qquad
 c_{d[\sigma]}=c_d[J(\sigma)]
\]
with the existing interpretation's parameter/endpoint transports on both sides. Here c_{k(d)} is the comparison obtained from the actual composed public body, not a newly selected witness. Include all original observations in that row: the named point, map, class, inclusion, quotient, predicate, selected lift, inverse, diagram leg and higher boundary that its statement exposes. This is precisely the full ordinary fragment in N(C). It does not assert that embedding N(C) into another infinity-category preserves that category's colimits or that a derived object remembers a chosen presentation.

For selected classifiers the concrete comparison is fixed. The ordinary iso-comma object (e,α:p(e)≅x) maps to the homotopy-fibre point consisting of the same e and the nerve equivalence N(α); an arrow u maps to its nerve edge with the actual compatibility equation α′∘p(u)=α. The inverse reads these same ordinary arrows from the discrete mapping spaces. Thus the selected lift and its endpoint comparison survive. The operation classifier sends an ordinary (X,m:X^n→X) to (N X,N m) with its actual product-cone comparison; its arrow square is exactly f∘m=m′∘f^n. Boundary-extension data maps to the nerve of the entire specified diagram and every filler, with its original restriction equation. These comparisons use H213/H214/H215 at those exact ordinary inputs, not a strict equality fibre or unrelated filler choices. They are required on the rows whose actual public values are such classifiers; there is no classifier premise for a row that only mentions a geometric fibre or a later owner.

Every literal A-row has its own named NerveValues/NerveActions/NerveObservations fields with its actual source families and fixed statement as parameters. The 149 task conjunctions select rows by their individual Since fields and instantiate them on exactly that version's original per-port domains. These definitions fix the maps and all premise types; the instance tasks must prove them using the actual primitive bodies. The generic H217 theorem, a row count or an assumed naturality flag does not discharge them. The separate stable fields for the explicitly listed complex/tensor/scalar rows are fixed below; no arbitrary stable reduction is added to other ordinary ports.

### H207 — complete concrete instance publication

The version-instance tasks are 005 T220–T368, one independently assignable complete proof per original category/version. Each consumes only its actual ordinary release, the concrete nerve/comparison prerequisites and specifically listed stable fields. The ordinary API release never waits for these later higher comparisons. H207's fixed statement is the conjunction of H217, all 149 concrete instance propositions, H205's full classifier/operadic comparison and the stated separating controls. Its target remains CasCatalogue.HigherChecks.H207.compositionalAdequacy in LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean; T207 publishes that completed conjunction and does not hide an earlier generic proof or unfinished instance inside an indivisible allocation.


## H369 — the actual stable model before selected catalogue comparisons

For every ring and universe admitted by H208, construct the actual
\(L_R:N\operatorname{Ch}(R)\to\mathcal D(R)\) and the full functor-infinity-category
localization equivalence displayed in H208, natural in the target \(E\).
Prove stability, the actual zero/shift/cofiber comparisons, and the equivalence
of \(h\mathcal D(R)\) with the existing ordinary derived category, compatible
with the actual localization of complexes and maps. Prove the standard heart
equivalence with \(\operatorname{Mod}_R\); construct the homology observations
\(H_n^\infty\) with their signed degree conventions. Retain all higher mapping
data and every original ring/universe domain.

This is a concrete model theorem over the existing ordinary complex definitions
and constructor publication009 T159. It does not assume the selected
kernel/image/quotient, tensor/Hom or scalar-extension comparisons as parameters.
Those conclusions belong to H370–H372 at their actual registered families.
It imports neither their proof checks nor the final complex release009 T161.

The statement-only module
`LeanCategories/Catalogue/Higher/Checks/StableModelStatements.lean`
defines `CasCatalogue.HigherChecks.H369.StableModel`, the entire displayed
conjunction without an assumed model-law inhabitant. The proof
`CasCatalogue.HigherChecks.H369.stableModel` in
`LeanCategories/Catalogue/Higher/Checks/StableModel.lean` inhabits it using
the accepted statement and completed005 T204/T206 and009 T159.

## H370 — selected homology, quotient and cone comparisons

Use H369 and the actual ordinary action publications009 T082/T160, including
their constructor/earlier-action inputs. Prove every field of the sections
"081A01 and ordinary primitive realization", "081A02 and027A08–A13: cycles,
boundaries and quotient" and "081A03: signed cones, augmentation and cofiber
continuation" below on each original admitted domain.

The selected \(i,e,b,j,\pi,z_f,b_f,h_f\) are exactly the027A08–A13/081A01–A03
families, with all four displayed induced-map squares, kernel/image/quotient
universal properties, unique selected-model comparisons and both inverse
equations. Construct \(\chi:N(H_n)\simeq H_n^\infty L_R\), its actual
quotient-to-observation map, boundary-zero and continuation squares.
Construct \(\kappa_f:L_R\operatorname{Cone}(f)\simeq\operatorname{cofib}(L_Rf)\)
at the selected signed cone, with inclusion/projection, full mapping-space
universal property and inverse. Its square-with-homotopy action has the
specified off-diagonal \(h x\) term. Include the actual augmentation comparison,
the two-term identity-complex obstruction to descending cycles/boundaries,
and the acyclic nonsplit control. A chosen representative is never recovered
from the localized object.

`LeanCategories/Catalogue/Higher/Checks/SelectedHomologyConeStatements.lean`
binds those actual published families and defines
`CasCatalogue.HigherChecks.H370.SelectedHomologyAndCones`.
The proof `CasCatalogue.HigherChecks.H370.selectedHomologyAndCones` in
`LeanCategories/Catalogue/Higher/Checks/SelectedHomologyCone.lean`
imports H369 and the actual
`CategoryVersionChecks/ArrowsModulesR/V2/Actions.lean` and
`CategoryVersionChecks/ComplexesModules/V0/Actions.lean` checks.
It does not replace them with arbitrary assumed morphism families or import
the later H208/009 T161 conjunction.

## H371 — selected scalar extension before homology

Use H369/H370 and the actual009 T067/T073/T160 action publications.
For every original admitted \(q:R\to S\), construct derived extension from
actual adequate K-flat/projective replacement data and prove every field of
"026A06–A07 and081A02–A03: scalar change before homology" below.
The ordinary \(E_q\), tensor lift, unit/counit, generator/relation maps and
semilinear transpose are precisely the025/026 published operations; their
unrestricted ordinary right-exact domain is retained.

For every actual \(\epsilon:P\to C\) and compatible replacement map, construct
the displayed \(\alpha_{q,P,\epsilon}\) and
\(\gamma=H_n^\infty(\alpha)\circ\chi_{E_qP}\), with their exact endpoints,
inverses, augmentation/homotopy/naturality squares and
\(\gamma\circ\pi_{E_qP}\) continuation. Prove identity/composite base-change
coherence using the displayed tensor associator and its inverse. Prove the
stated K-flat admission for bounded finite-free complexes. No arbitrary
scalar change/homology exchange is asserted. The fixed
\(\mathbb Z\to\mathbb Z/2\) complex gives the specified actual \(H_1\),
quotient/class maps and failed exchange equation.

`LeanCategories/Catalogue/Higher/Checks/SelectedScalarChangeStatements.lean`
defines `CasCatalogue.HigherChecks.H371.SelectedScalarChange` at those bodies.
Its proof `CasCatalogue.HigherChecks.H371.selectedScalarChange` in
`LeanCategories/Catalogue/Higher/Checks/SelectedScalarChange.lean` imports
H369/H370 and the actual `CategoryVersionChecks/ModulesR/V2/Actions.lean`,
`CategoryVersionChecks/ModulesTotal/V1/Actions.lean` and
`CategoryVersionChecks/ComplexesModules/V0/Actions.lean`.
The complete result is not conditional on unproved selected primitive
comparisons and imports neither009 T161 nor H208.

## H372 — selected tensor, Hom and derived observations

Use H369–H371 and the actual009 T067/T073/T082/T160 actions. Prove every field
of "025A13,025A27–A29 and081A03: ordinary versus derived tensor/Hom" and
"Fixed separating control with all actual maps" below.
Construct the requisite derived tensor/Hom operations and actual
adequate-model comparisons, retaining each port's original commutativity,
flatness, projectivity, boundedness and universe hypotheses.

The actual025A13 bilinear map/lift, tensor of arrows, unit/symmetry/associator
and finite-projective evaluation/coevaluation satisfy the fixed primitive
equations. Construct
\(\theta:\iota M\otimes_R^{\mathbb L}\iota N\to\iota(M\otimes_RN)\)
from the actual augmentations, with its pure-point/coherence equations.
Prove its \(H_0\) comparison, and a full equivalence only on the specified
Tor-acyclic domain. Prove the signed bounded finite-free total-tensor
equivalence \(\beta\), its biproduct/differential/map equations and
\(\chi\)-based homology continuation.
Bind025A28 Tor/Ext to the actual selected resolution, tensor/Hom complex
and lifted maps; Ext has the stated
\(\pi_0\operatorname{Map}_{\mathcal D}\) observation without discarding higher
mapping data. Bind025A29 to the \(H_0\) observation of actual scalar extension.
Retain all ordinary025A27 power functors and exact nerve comparisons without
an undeclared derived replacement. In the fixed \(\mathbb Z/2\) control,
\(\theta\) is identity on \(H_0\) and kills the specified nonzero degree-one class.

`LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerivedStatements.lean`
defines `CasCatalogue.HigherChecks.H372.SelectedTensorAndDerivedObservations`.
The proof `CasCatalogue.HigherChecks.H372.selectedTensorAndDerivedObservations`
in `LeanCategories/Catalogue/Higher/Checks/SelectedTensorDerived.lean`
imports H369–H371 and those four actual action checks. It includes every
original admissible continuation, not only finite examples, and does not
import the final H208/009 T161 publication.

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
H369 realizes the model after their constructor child T159. H370–H372
consume the actual constructor/action children T159/T160 and the selected
ordinary action publications009 T067 (Modules(R) version2), T073 (total modules
version1) and T082 (arrow modules version2), at the exact boundaries above.
H208 requires all four completed proofs, with no assumed selected comparison
premise. The full T161 release consumes the unchanged complete H208 conjunction
for its remaining higher/cofiber adequacy comparison; none of those producer
actions waits for T161 or H208. The fixed rows are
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

The statement-only target
`LeanCategories/Catalogue/Higher/Checks/DerivedRealizationStatements.lean`
retains full H208 and every exact complex/tensor field below. It binds the
actual published ordinary families and the four fixed child proposition types,
without importing their proof inhabitants. The final proof
`CasCatalogue.HigherChecks.H208.derivedRealization` in
`LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean`
imports all four completed H369–H372 proofs and assembles the entire original
conjunction. H369 alone or arbitrary assumed primitive comparisons cannot
complete it; no field is removed by this decomposition.

## Exact complex and tensor reduction instances

These are mandatory concrete premise fields of H208 and of precisely the A-row instances identified below. They preserve the entire ordinary domains and all their valid continuations.

### Conventions and source owners

Retain each row's original admitted ring/module/presentation domain. For homology let R be a ring and C an actual selected complex of left R-modules. Write d_n:C_n→C_(n−1). For tensor products of two left-module arguments retain the row's commutativity hypothesis. For scalar extension along q:R→S, use the actual(S,R)-bimodule S and the admitted source category.

For an ordinary module M, J_R(M) denotes its vertex in NMod_R; for a module arrow use its actual nerve edge. In the tensor point equation below, ι(m) is the image of the linear map R→M, r↦r·m, not a set point silently relabeled a linear map.

Let NCh_R be the nerve of the actual ordinary complex category; L_R:NCh_R→D∞(R) is H208's localization. Let H_n∞:D∞(R)→NMod_R be its actual homology/heart observation, using the stated equivalence of the standard heart with Mod_R. This observation and its comparison are to be proved at H208, not assumed from a homotopy-category name. In cochain notation, C^i=C_(-i), H_n=H^(-n), the chain degree-one homotopy becomes a cochain degree-minus-one homotopy, and the selected shifts agree with their signed differential. For the existing nonnegative augmented object, reuse ChainComplexModel.cochainComplexOf and its explicit zero terms and augmentation.

Existing pinned source:
- lean-categories a1cee9e98fb3c5a0365d1179655783e808c33f6d, LeanCategories/Modules/ChainComplexModel.lean, blob41bcb205f6c1dcb0feb7e72a1df23661fe825d2d: actual chain/cochain conversion and augmentation.
- Same pin, LeanCategories/Modules/StableEnhancement.lean, blob8c4e5e638405723ce5f5b33b5cd0b769aefd3803: actual suspension, mapping-cone triangle and its ordinary homotopy-category distinguishedness. This is not already the higher realization.
- Mathlib9f5e3ee2890d150b4b0cd169c90365256c03287b, Algebra/Homology/ShortComplex/HomologicalComplex.lean, blob3647acc97ee4370a13046fce3b968fe52d736004: cycles, iCycles, homologyπ, cyclesIsKernel, homologyIsCokernel, cyclesMap, homologyMap, homologyπ_naturality and homologyFunctorIso'.
- Same Mathlib pin, Algebra/Homology/ImageToKernel.lean, blob5f2d8ed07f2607a822dda8c3d83d8d2a1a6da8a5: imageToKernel_arrow and factorThruImageSubobject_comp_imageToKernel.
- Same pin, Algebra/Homology/DerivedCategory/Basic.lean, blobeb7735e5bd52cb88467b650be17c371189e0e810: ordinary Q, quotientCompQhIso, Q_map_eq_of_homotopy and mapping-cone triangle. Retain its exact ordinary scope.
- [Stacks064K](https://stacks.math.columbia.edu/tag/064K) supplies the bounded-above-flat K-flat theorem; [Stacks06XY](https://stacks.math.columbia.edu/tag/06XY) fixes K-flat tensor/replacement and scalar-change properties. [Stacks0A5W](https://stacks.math.columbia.edu/tag/0A5W) and [Stacks06XR](https://stacks.math.columbia.edu/tag/06XR) fix the chosen-projective Hom/Ext comparison. These sources support the mathematical specification; the local higher proofs remain required.

### 081A01 and ordinary primitive realization

Instantiate H206 on the actual ordinary complex category and its actual term, differential, identity, composition, finite biproduct, shift and homotopy families. Fix the termwise comparison isomorphisms a_(C,n) between the two ordinary realizations, not merely an object label. Require

d'_n ∘ a_(C,n) = a_(C,n−1) ∘ d_n,
a_(D,n) ∘ f_n = f'_n ∘ a_(C,n).

The identity/composition, biproduct injection/projection, signed shift and supplied homotopy equations are the exact081A01 equations transported by these maps. The inverse comparisons obey the inverse equations. Prove the actual evaluation/application/substitution comparisons on the row's dependent parameter context. Applying L_R to these actual maps gives the corresponding higher diagrams; it does not identify an arbitrary complex with its homology modules.

### 081A02 and027A08–A13: cycles, boundaries and quotient

For every actual C and degree n, fix the selected objects and arrows

Z_n(C) --i_C--> C_n,
C_(n+1) --e_C--> B_n(C) --b_C--> C_n,
B_n(C) --j_C--> Z_n(C) --π_C--> H_n(C),

where i_C is the kernel of d_n, e_C;b_C is the actual image factorization of d_(n+1), i_C∘j_C=b_C, and π_C is the cokernel of j_C. For a chain map f:C→D, require the actual unique maps z_f,b_f,h_f with

i_D∘z_f=f_n∘i_C,
b_D∘b_f=f_n∘b_C,
z_f∘j_C=j_D∘b_f,
h_f∘π_C=π_D∘z_f.

Require their identity/composition laws and the actual quotient universal property. A supplied homotopy gives h_f=h_g. Exactness is equality of the actual image/kernel subobjects, not of ranks.

For an ordinary realization comparison a_C as above, supply actual isomorphisms z_C,b_C,h_C between the selected Z,B,H objects, characterized by the same inclusion/image/quotient squares. Thus h_C∘π_C=π'_C∘z_C and z_C∘j_C=j'_C∘b_C, with actual inverse maps. If the chosen Mathlib homology is defined as the cokernel of toCycles:C_(n+1)→Z_n, compare it to coker(j_C) by these equations: toCycles=j_C∘e_C and e_C is epi, so a map annihilates toCycles iff it annihilates j_C. The two cokernel universal properties give inverse maps and all induced-map naturality. This is an actual comparison of the selected quotient constructions.

For027's short complex M--f→N--g→P with gf=0, extend by zero to the actual three-term complex with degrees1,0,−1. The same construction at degree0 is the row's short-complex homology. Use the existing shortComplexFunctor/homologyFunctorIso' comparison, retaining its actual maps and indices. The later integral/polynomial rows instantiate the same fields only on their original stated domains.

The stable homology reduction is the actual natural equivalence

χ_(R,n): N(H_n) ≃ H_n∞∘L_R.

In particular, for every f:C→D,

H_n∞(L_R f)∘χ_C = χ_D∘h_f.

The actual quotient-to-observation map is π_C∞=χ_C∘π_C:J_R(Z_n(C))→H_n∞(L_R C). Require its boundary-zero equation, its cokernel universal property in NMod_R, and

H_n∞(L_R f)∘π_C∞ = π_D∞∘z_f.

This fixes the primitive compatibility and the continuation on actual homology classes, not only dimensions. χ and its inverse must agree with the selected heart comparison and actual localization; their existence is not an unproved premise in final acceptance.

Cycles and boundaries themselves remain over NCh_R. They are not declared functors out of D∞(R). Concrete obstruction: the two-term complex Z--id→Z in degrees1,0 is acyclic and maps quasi-isomorphically to0, but Z_0=B_0=Z, whereas both are0 for the zero complex. Any functor from the localization would send that equivalence to an isomorphism, which would force Z≅0, contradicting1≠0. A later cycle/boundary query therefore takes its actual chosen complex/classifier lift as an explicit public argument; it is not reconstructed or silently remembered from the localized object. The full original ordinary cycle/boundary API remains available.

### 026A06–A07 and081A02–A03: scalar change before homology

The ordinary extension functor E_q(C)=S⊗_R C applies the existing ordinary extension to each term and differential. Its comparison under ordinary nerves preserves the exact tensor lift, unit/counit, generator-image, relation and semilinear transpose maps of026A06–A07. No flatness restriction is added to that ordinary right-exact API.

For a derived scalar-change observation, the actual input is an admitted chosen K-flat/projective replacement ε:P→C, with its quasi-isomorphism and adequacy hypotheses. Supply the actual equivalence

α_(q,P,ε): L_S(E_q P) ≃ (S⊗_R^L−)(L_R C).

For a map f:C→D with an actual compatible replacement map u:P→Q and augmentation square, require the naturality square for α and E_q(u), and compatibility with the supplied homotopies. An additional comparison of replacements is an actual map with its augmentation/coherence; it cannot be recovered from just the existence of some resolution.

The homology observation is the explicitly fixed composite

γ_(q,P,ε,n)
 = H_n∞(α_(q,P,ε)) ∘ χ_(S,n,E_q P)
 : H_n(E_q P) ≅ H_n∞((S⊗_R^L−)(L_R C)).

Its cycle-class map is γ∘π_(E_qP). Require the defining boundary-zero/quotient square and

H_n∞((S⊗_R^L−)(L_R f))∘γ_(P)
 = γ_(Q)∘H_n(E_q u).

Hence the homology map used after scalar change is the actual restriction/descent map for E_q u. For bounded finite free complexes P=C and ε=id are allowed by the proved K-flat admission. For arbitrary C, the ordinary query H_n(E_q C) still has χ for that actual complex, but it is not identified with derived scalar extension unless the actual adequacy hypothesis is proved.

For q:R→S and p:S→T, bind identity/composite scalar-change comparisons to the actual tensor associator

T⊗_S(S⊗_R P) → T⊗_R P, t⊗(s⊗x) ↦ t·p(s)⊗x,

and its inverse t⊗x↦t⊗(1⊗x), with naturality, inverse laws and the unit/associativity coherence. The induced γ comparisons must commute with these maps and the quotient maps. Do not assert S⊗H_n(C)≅H_n(S⊗C) in general. Such a comparison is a separate proved flat/exactness-domain statement when actually promised.

### 025A13,025A27–A29 and081A03: ordinary versus derived tensor/Hom

For025A13 ordinary tensor on its full original commutative-module domain, instantiate the ordinary-nerve comparison using its actual bilinear map, tensor lift, tensor of arrows, unit, swap and associator. Its primitive square is fixed on every pure tensor, and the universal property proves the square for every induced linear map. For the finite-projective duality subdomain, retain the actual evaluation, coevaluation and triangle equations. Ordinary Hom/dual without that hypothesis does not acquire a new coevaluation.

Writing ι_R(M)=L_R(M[0]), the general comparison is an actual natural map

θ_(M,N):ι_R(M)⊗_R^Lι_R(N) → ι_R(M⊗_R N),

constructed from the actual adequate resolutions and augmentations. It has the stated H_0 comparison with ordinary tensor. Its actual pure-point equation is θ∘(ι(m)⊗ι(n))=ι(m⊗n), using the unit R⊗R≃R. It commutes with f⊗g, unit/symmetry/associator and their coherence. The full map is an equivalence only on the explicitly proved Tor-acyclic/flat domain. Ordinary tensor remains defined outside that domain; it is not reclassified as derived tensor.

For the bounded finite free tensor-complex family of081A03, the actual signed total complex represents the derived tensor through a selected equivalence

β_(C,D):L_R Tot(C⊗D) ≃ L_R C⊗_R^L L_R D.

The input domain makes both complexes K-flat; retain the degreewise biproduct maps, d⊗id+(-1)^i id⊗d, actual tensor maps, and unit/symmetry/associator comparisons. β's naturality is required on each actual pair of chain maps and supplied homotopies. Its homology observation is H_n∞(β)∘χ_(Tot(C⊗D)), with the actual cycle/quotient equation above.

For025A28's specified Tor observation with chosen adequate resolution P→M[0], bind H_i(P⊗N[0]) to H_i∞(ιM⊗^LιN) through these actual maps. For its specified Ext observation, use a chosen K-projective/projective model and the actual Hom complex; bind H^i Hom(P,N[0]) to π_0 Map_D∞(ιM,ιN[i]), naturally in the actual lifted maps and with the stated shift conventions. This is a declared π_0 observation, not an equivalence replacing the full mapping space by a set. Keep the original full per-port derived domains and continuation. For025A29's ordinary residue-field fibre, its comparison is H_0 of derived scalar extension; higher Tor is not silently discarded by any continuation that asks for it.

025A27's ordinary tensor/symmetric/exterior/divided-power functors retain their exact ordinary-nerve comparisons and original hypotheses. No automatic derived symmetric/divided-power or homotopy-invariant replacement is inferred merely from the existence of an ordinary functor.

### 081A03: signed cones, augmentation and cofiber continuation

For a cochain map f:C→D, retain the exact cone differential from the row,

Cone(f)^n=D^n⊕C^(n+1),
d(y,x)=(d_Dy+f^(n+1)x,−d_Cx).

Supply the actual equivalence κ_f:L_R Cone(f)≃cofib(L_R f), commuting with the displayed inclusion from L_R D and the displayed projection to L_R(C[1]) followed by the actual shift comparison L_R(C[1])≃ΣL_R C. Include the null composite/cofiber cocone and its full mapping-space universal property, with actual inverse comparison.

For strict commuting squares use the actual componentwise cone map. If the promised square includes a cochain homotopy b f−f'a=dh+hd, its map is(y,x)↦(b y+h x,a x), with h in the matching degree. The displayed homotopy equation verifies the chain-map equation directly. Require κ natural for this actual map and its coherences; do not omit the off-diagonal homotopy term.

For the chosen augmentation ε:P→M[0], L_R ε is the actual equivalence when quasi-isomorphism is proved, and κ_ε identifies its actual cone with a zero cofiber. This does not assert a contracting homotopy exists for every acyclic chosen complex. Queries of the chosen cone/augmentation remain over the explicit public model, not inferred construction history.

### Fixed separating control with all actual maps

Take R=Z, S=M=N=Z/2 and q the quotient. Let P_1=P_0=Z, d_1=2, all other terms0, and ε:P→M[0] the actual quotient in degree0 and zero elsewhere. Then ε is a quasi-isomorphism: ker(2)=0 and coker(2)=Z/2.

E_q(P) has S in degrees1 and0 and zero differential, so Z_1=S, B_1=0, H_1=S with class projection identity; likewise H_0=S. The actual E_q(ε) is identity S→S in degree0 and zero S→0 in degree1. Its H_1 map is S→0 and is not an isomorphism since1≠0. Thus it cannot supply the unrestricted derived equivalence. θ in this case preserves H_0 but kills the explicit nonzero degree-one class. Ordinary M⊗_Z N is S concentrated in degree0. Also E_q(H_1(P))=0 whereas H_1(E_q(P))=S, so the false scalar-change/homology exchange is detected by its actual class map. In cohomological notation the nonzero extra group is H^(-1), not H^1.

Keep H208's acyclic nonsplit complex0→Z--2→Z→Z/2→0. A contraction would give a section Z/2→Z of the quotient in the terminal degree; every such group homomorphism is zero, so no section exists. Its derived image is nevertheless zero. These are independent fixed controls, not replacements for existing complex/Cone acceptance.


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
checks. The exact receiving tuple is 005 T204–T209 and their complete T213–T372
children together with 005 T008 and 009 T159–T161. CAS T001 consumes the full mathematical interface;
CAS T056 independently checks the complete realization/adequacy and
product claims. Neither parent is completed merely by this planning text.

## Complete version comparison instances

Each row below is an actual separate proof task. Its statement is the full product of the named A-row NerveValues/NerveActions/NerveObservations at their exact dependent source types and the listed stable fields. The fixed comparison maps are above; no instance chooses a different reduction or observation. Original domain paragraphs remain in the linked version owner. These later proofs do not gate the ordinary API releases.

| Task | Complete ordinary version and exact A-row members | Additional fixed comparison fields | Focused proof module |
| --- | --- | --- | --- |
| [T220](tasks.md) | [001-sets@0](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V0.lean` |
| [T221](tasks.md) | [001-sets@1](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A29 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V1.lean` |
| [T222](tasks.md) | [001-sets@2](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29, A30, A31, A32, A33, A34, A35, A36 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V2.lean` |
| [T223](tasks.md) | [001-sets@3](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29, A30, A31, A32, A33, A34, A35, A36, A37, A38, A39, A40, A41, A42, A43, A44, A45, A46, A47, A48, A49, A50, A51, A52, A53, A54, A55, A56 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V3.lean` |
| [T224](tasks.md) | [001-sets@4](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29, A30, A31, A32, A33, A34, A35, A36, A37, A38, A39, A40, A41, A42, A43, A44, A45, A46, A47, A48, A49, A50, A51, A52, A53, A54, A55, A56, A57, A58, A59, A60, A61, A62, A63, A64, A65, A66, A67 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V4.lean` |
| [T225](tasks.md) | [001-sets@5](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29, A30, A31, A32, A33, A34, A35, A36, A37, A38, A39, A40, A41, A42, A43, A44, A45, A46, A47, A48, A49, A50, A51, A52, A53, A54, A55, A56, A57, A58, A59, A60, A61, A62, A63, A64, A65, A66, A67, A68, A69, A70, A71, A72, A73, A74 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V5.lean` |
| [T226](tasks.md) | [001-sets@6](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29, A30, A31, A32, A33, A34, A35, A36, A37, A38, A39, A40, A41, A42, A43, A44, A45, A46, A47, A48, A49, A50, A51, A52, A53, A54, A55, A56, A57, A58, A59, A60, A61, A62, A63, A64, A65, A66, A67, A68, A69, A70, A71, A72, A73, A74, A75, A76, A77, A78 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Sets/V6.lean` |
| [T227](tasks.md) | [002-core-sets@0](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V0.lean` |
| [T228](tasks.md) | [002-core-sets@1](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V1.lean` |
| [T229](tasks.md) | [002-core-sets@2](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSets/V2.lean` |
| [T230](tasks.md) | [003-cardinals@0](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V0.lean` |
| [T231](tasks.md) | [003-cardinals@1](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinals/V1.lean` |
| [T232](tasks.md) | [004-cardinalities@0](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Cardinalities/V0.lean` |
| [T233](tasks.md) | [005-finite-sets@0](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V0.lean` |
| [T234](tasks.md) | [005-finite-sets@1](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteSets/V1.lean` |
| [T235](tasks.md) | [006-subobjects-sets@0](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0): A01, A02, A03, A04, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V0.lean` |
| [T236](tasks.md) | [006-subobjects-sets@1](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V1.lean` |
| [T237](tasks.md) | [006-subobjects-sets@2](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsSets/V2.lean` |
| [T238](tasks.md) | [007-boolean-algebras@0](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V0.lean` |
| [T239](tasks.md) | [007-boolean-algebras@1](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BooleanAlgebras/V1.lean` |
| [T240](tasks.md) | [008-partial-orders@0](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V0.lean` |
| [T241](tasks.md) | [008-partial-orders@1](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/PartialOrders/V1.lean` |
| [T242](tasks.md) | [009-linear-orders@0](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V0.lean` |
| [T243](tasks.md) | [009-linear-orders@1](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/LinearOrders/V1.lean` |
| [T244](tasks.md) | [010-magmas@0](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Magmas/V0.lean` |
| [T245](tasks.md) | [011-semigroups@0](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Semigroups/V0.lean` |
| [T246](tasks.md) | [012-monoids@0](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Monoids/V0.lean` |
| [T247](tasks.md) | [013-groups@0](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V0.lean` |
| [T248](tasks.md) | [013-groups@1](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Groups/V1.lean` |
| [T249](tasks.md) | [014-additive-magmas@0](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMagmas/V0.lean` |
| [T250](tasks.md) | [015-additive-semigroups@0](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveSemigroups/V0.lean` |
| [T251](tasks.md) | [016-additive-monoids@0](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveMonoids/V0.lean` |
| [T252](tasks.md) | [017-additive-groups@0](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveGroups/V0.lean` |
| [T253](tasks.md) | [018-additive-commutative-monoids@0](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AdditiveCommutativeMonoids/V0.lean` |
| [T254](tasks.md) | [019-semirings@0](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Semirings/V0.lean` |
| [T255](tasks.md) | [020-rings@0](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V0.lean` |
| [T256](tasks.md) | [020-rings@1](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V1.lean` |
| [T257](tasks.md) | [020-rings@2](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V2.lean` |
| [T258](tasks.md) | [020-rings@3](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Rings/V3.lean` |
| [T259](tasks.md) | [021-commutative-monoids@0](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeMonoids/V0.lean` |
| [T260](tasks.md) | [022-commutative-rings@0](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V0.lean` |
| [T261](tasks.md) | [022-commutative-rings@1](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V1.lean` |
| [T262](tasks.md) | [022-commutative-rings@2](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V2.lean` |
| [T263](tasks.md) | [022-commutative-rings@3](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CommutativeRings/V3.lean` |
| [T264](tasks.md) | [023-fields@0](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V0.lean` |
| [T265](tasks.md) | [023-fields@1](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V1.lean` |
| [T266](tasks.md) | [023-fields@2](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Fields/V2.lean` |
| [T267](tasks.md) | [024-core-groups@0](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V0.lean` |
| [T268](tasks.md) | [024-core-groups@1](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreGroups/V1.lean` |
| [T269](tasks.md) | [025-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19 | A13: θ (ordinary tensor, H0 and exact equivalence domain) | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V0.lean` |
| [T270](tasks.md) | [025-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27 | A13: θ (ordinary tensor, H0 and exact equivalence domain); A27: ordinary nerve of powers only, no automatic derived powers | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V1.lean` |
| [T271](tasks.md) | [025-modules-r@2](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A26, A27, A28, A29 | A13: θ (ordinary tensor, H0 and exact equivalence domain); A27: ordinary nerve of powers only, no automatic derived powers; A28: Tor/Ext actual resolution/π0 observations; A29: residue-fibre H0 comparison | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesR/V2.lean` |
| [T272](tasks.md) | [026-modules-total@0](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0): A01, A02, A03, A04, A05, A06 | A06: α/γ (actual degreewise extension and adequate replacement) | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V0.lean` |
| [T273](tasks.md) | [026-modules-total@1](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1): A01, A02, A03, A04, A05, A06, A07, A08 | A06: α/γ (actual degreewise extension and adequate replacement); A07: α/γ (semilinear transpose and identity/composite scalar change) | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesTotal/V1.lean` |
| [T274](tasks.md) | [027-arrows-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09 | A08: actual short-complex Z/B/H inclusions, quotient and χ naturality; A09: actual short-complex Z/B/H inclusions, quotient and χ naturality | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V0.lean` |
| [T275](tasks.md) | [027-arrows-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12 | A08: actual short-complex Z/B/H inclusions, quotient and χ naturality; A09: actual short-complex Z/B/H inclusions, quotient and χ naturality; A10: actual short-complex Z/B/H inclusions, quotient and χ naturality; A11: actual short-complex Z/B/H inclusions, quotient and χ naturality; A12: actual short-complex Z/B/H inclusions, quotient and χ naturality | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V1.lean` |
| [T276](tasks.md) | [027-arrows-modules-r@2](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13 | A08: actual short-complex Z/B/H inclusions, quotient and χ naturality; A09: actual short-complex Z/B/H inclusions, quotient and χ naturality; A10: actual short-complex Z/B/H inclusions, quotient and χ naturality; A11: actual short-complex Z/B/H inclusions, quotient and χ naturality; A12: actual short-complex Z/B/H inclusions, quotient and χ naturality; A13: actual short-complex Z/B/H inclusions, quotient and χ naturality | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsModulesR/V2.lean` |
| [T277](tasks.md) | [028-subobjects-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V0.lean` |
| [T278](tasks.md) | [028-subobjects-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V1.lean` |
| [T279](tasks.md) | [028-subobjects-modules-r@2](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsModulesR/V2.lean` |
| [T280](tasks.md) | [029-core-subobjects-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V0.lean` |
| [T281](tasks.md) | [029-core-subobjects-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsModulesR/V1.lean` |
| [T282](tasks.md) | [030-core-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V0.lean` |
| [T283](tasks.md) | [030-core-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V1.lean` |
| [T284](tasks.md) | [030-core-modules-r@2](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreModulesR/V2.lean` |
| [T285](tasks.md) | [031-bil-wform@0](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V0.lean` |
| [T286](tasks.md) | [031-bil-wform@1](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BilWform/V1.lean` |
| [T287](tasks.md) | [032-bilin-module@0](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V0.lean` |
| [T288](tasks.md) | [032-bilin-module@1](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V1.lean` |
| [T289](tasks.md) | [032-bilin-module@2](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BilinModule/V2.lean` |
| [T290](tasks.md) | [033-arrows-bilin-module@0](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V0.lean` |
| [T291](tasks.md) | [033-arrows-bilin-module@1](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V1.lean` |
| [T292](tasks.md) | [033-arrows-bilin-module@2](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsBilinModule/V2.lean` |
| [T293](tasks.md) | [034-integral-lattice@0](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V0.lean` |
| [T294](tasks.md) | [034-integral-lattice@1](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V1.lean` |
| [T295](tasks.md) | [034-integral-lattice@2](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/IntegralLattice/V2.lean` |
| [T296](tasks.md) | [035-algebras@0](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V0.lean` |
| [T297](tasks.md) | [035-algebras@1](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Algebras/V1.lean` |
| [T298](tasks.md) | [036-schemes@0](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V0.lean` |
| [T299](tasks.md) | [036-schemes@1](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Schemes/V1.lean` |
| [T300](tasks.md) | [037-schemes-over-ring@0](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V0.lean` |
| [T301](tasks.md) | [037-schemes-over-ring@1](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SchemesOverRing/V1.lean` |
| [T302](tasks.md) | [038-hausdorff-topological-commutative-monoids@0](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/HausdorffTopologicalCommutativeMonoids/V0.lean` |
| [T303](tasks.md) | [039-arrows-groups@0](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V0.lean` |
| [T304](tasks.md) | [039-arrows-groups@1](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsGroups/V1.lean` |
| [T305](tasks.md) | [040-subobjects-groups@0](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V0.lean` |
| [T306](tasks.md) | [040-subobjects-groups@1](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsGroups/V1.lean` |
| [T307](tasks.md) | [041-arrows-sets@0](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ArrowsSets/V0.lean` |
| [T308](tasks.md) | [042-core-subobjects-sets@0](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V0.lean` |
| [T309](tasks.md) | [042-core-subobjects-sets@1](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreSubobjectsSets/V1.lean` |
| [T310](tasks.md) | [043-subsets-point-predicates@0](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V0.lean` |
| [T311](tasks.md) | [043-subsets-point-predicates@1](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsPointPredicates/V1.lean` |
| [T312](tasks.md) | [044-subsets-subset-predicates@0](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V0.lean` |
| [T313](tasks.md) | [044-subsets-subset-predicates@1](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubsetsSubsetPredicates/V1.lean` |
| [T314](tasks.md) | [045-countable-sets@0](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V0.lean` |
| [T315](tasks.md) | [045-countable-sets@1](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CountableSets/V1.lean` |
| [T316](tasks.md) | [046-enumerated-sets@0](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V0.lean` |
| [T317](tasks.md) | [046-enumerated-sets@1](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedSets/V1.lean` |
| [T318](tasks.md) | [047-ideals-r@0](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V0.lean` |
| [T319](tasks.md) | [047-ideals-r@1](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/IdealsR/V1.lean` |
| [T320](tasks.md) | [048-quotients-modules-r@0](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V0.lean` |
| [T321](tasks.md) | [048-quotients-modules-r@1](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V1.lean` |
| [T322](tasks.md) | [048-quotients-modules-r@2](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2): A01, A02, A03, A04, A05, A06, A07, A08, A09 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsModulesR/V2.lean` |
| [T323](tasks.md) | [049-module-points@0](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V0.lean` |
| [T324](tasks.md) | [049-module-points@1](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulePoints/V1.lean` |
| [T325](tasks.md) | [050-subobjects-bilin-module@0](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V0.lean` |
| [T326](tasks.md) | [050-subobjects-bilin-module@1](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V1.lean` |
| [T327](tasks.md) | [050-subobjects-bilin-module@2](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SubobjectsBilinModule/V2.lean` |
| [T328](tasks.md) | [051-free-cover-indexed@0](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0): A01, A02, A03, A04, A05, A06, A07 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V0.lean` |
| [T329](tasks.md) | [051-free-cover-indexed@1](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1): A01, A02, A03, A04, A05, A06, A07, A08 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCoverIndexed/V1.lean` |
| [T330](tasks.md) | [052-free-cover@0](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V0.lean` |
| [T331](tasks.md) | [052-free-cover@1](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FreeCover/V1.lean` |
| [T332](tasks.md) | [053-based-module-indexed@0](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModuleIndexed/V0.lean` |
| [T333](tasks.md) | [054-based-module@0](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BasedModule/V0.lean` |
| [T334](tasks.md) | [055-coord-indexed@0](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoordIndexed/V0.lean` |
| [T335](tasks.md) | [056-coord@0](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Coord/V0.lean` |
| [T336](tasks.md) | [057-free-modules@0](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FreeModules/V0.lean` |
| [T337](tasks.md) | [058-finitely-generated-modules@0](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FinitelyGeneratedModules/V0.lean` |
| [T338](tasks.md) | [059-finite-rank-modules@0](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FiniteRankModules/V0.lean` |
| [T339](tasks.md) | [060-slice-sets@0](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SliceSets/V0.lean` |
| [T340](tasks.md) | [061-coslice-sets@0](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CosliceSets/V0.lean` |
| [T341](tasks.md) | [062-pointed-sets@0](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/PointedSets/V0.lean` |
| [T342](tasks.md) | [063-core-pointed-sets@0](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CorePointedSets/V0.lean` |
| [T343](tasks.md) | [064-endofunctors-sets@0](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V0.lean` |
| [T344](tasks.md) | [064-endofunctors-sets@1](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/EndofunctorsSets/V1.lean` |
| [T345](tasks.md) | [065-well-ordered-sets@0](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/WellOrderedSets/V0.lean` |
| [T346](tasks.md) | [066-core-well-ordered-sets@0](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CoreWellOrderedSets/V0.lean` |
| [T347](tasks.md) | [067-enumerated-monotone-sets@0](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/EnumeratedMonotoneSets/V0.lean` |
| [T348](tasks.md) | [068-ordinals@0](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Ordinals/V0.lean` |
| [T349](tasks.md) | [069-magmas-with-two-operations@0](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/MagmasWithTwoOperations/V0.lean` |
| [T350](tasks.md) | [070-division-rings@0](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/DivisionRings/V0.lean` |
| [T351](tasks.md) | [071-modules-over-rings-ext@0](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/ModulesOverRingsExt/V0.lean` |
| [T352](tasks.md) | [072-torsion-free-modules@0](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0): A01, A02 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/TorsionFreeModules/V0.lean` |
| [T353](tasks.md) | [073-quotients-sets@0](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/QuotientsSets/V0.lean` |
| [T354](tasks.md) | [074-group-actions-sets@0](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/GroupActionsSets/V0.lean` |
| [T355](tasks.md) | [075-associative-unital-algebras@0](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AssociativeUnitalAlgebras/V0.lean` |
| [T356](tasks.md) | [076-bialgebras-and-hopf-algebras@0](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/BialgebrasAndHopfAlgebras/V0.lean` |
| [T357](tasks.md) | [077-bimodules@0](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Bimodules/V0.lean` |
| [T358](tasks.md) | [078-graded-modules@0](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/GradedModules/V0.lean` |
| [T359](tasks.md) | [079-filtered-modules@0](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/FilteredModules/V0.lean` |
| [T360](tasks.md) | [080-super-modules@0](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/SuperModules/V0.lean` |
| [T361](tasks.md) | [081-complexes-modules@0](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0): A01, A02, A03 | A01: actual term/differential/shift/biproduct comparisons; A02: Z/B/H quotient, χ and α/γ after actual scalar change; A03: β signed total tensor, κ cone/cofiber, actual augmentation and separating controls | `LeanCategories/Catalogue/Higher/Checks/Instances/ComplexesModules/V0.lean` |
| [T362](tasks.md) | [082-topological-spaces@0](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/TopologicalSpaces/V0.lean` |
| [T363](tasks.md) | [083-metric-spaces@0](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0): A01, A02, A03, A04, A05, A06 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/MetricSpaces/V0.lean` |
| [T364](tasks.md) | [084-group-modules@0](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/GroupModules/V0.lean` |
| [T365](tasks.md) | [085-cyclic-modules@0](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/CyclicModules/V0.lean` |
| [T366](tasks.md) | [086-torsors@0](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0): A01, A02, A03 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/Torsors/V0.lean` |
| [T367](tasks.md) | [087-mono-sets@0](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0): A01, A02, A03, A04 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/MonoSets/V0.lean` |
| [T368](tasks.md) | [088-abelian-groups@0](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0): A01, A02, A03, A04, A05 | Exact ordinary nerve comparisons and all typed continuations | `LeanCategories/Catalogue/Higher/Checks/Instances/AbelianGroups/V0.lean` |
