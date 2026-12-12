# Tasks: Arithmetic lattice foundations at their natural generality

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[data-model.md](data-model.md), [quickstart.md](quickstart.md)

**Tests**: each task's check is the tier-1 elaboration of its modules and the comparison theorems
it names (plan.md Contract O); each phase ends with `just test`.

## Format: `[ID] [P?] [Story] Description`

`[P]` marks a task whose drafting can run beside its neighbours (other files, no open input). Lean
checks still run one at a time (constitution E10). Each task applies plan.md Contract O to the owner
rows it names, starting from the source at its own revision. "Vault" names the superseded card that
the task carries.

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. The aggregate task 002 T107 records whole-feature acceptance only (research D2); it does not
hold definitions until after Sweep IV. Inputs from feature 002 are cited as "002 Tnnn".

## Phase 1: Projective formed arithmetic (US1)

- [ ] T001 [US1] N01, N02: give the $W$-valued form both correlation maps $\lambda_b$, $\rho_b$, the
  left and right radicals and the separation predicates; prove that symmetry identifies the two
  conditions; define perfection by the correlation isomorphisms; prove the equivalence of
  fraction-field nondegeneracy and fraction-field perfection for scalar-valued symmetric forms on
  finite projective modules over a domain, and compare `IsFractionFieldPerfect` with it. Files:
  `LeanCategories/Modules/Bilinear/Valued/{Fixed,Total}.lean`,
  `LeanCategories/Lattices/Valued/MetricDual.lean`. Source: [@MH73, §I.1]. Decision: D5. Vault:
  TASK-ARITHMETIC-FORMED-LATTICE-INTERFACES. Separating example: a nonsymmetric form with zero left
  and nonzero right radical.
- [ ] T002 [US1] N01–N05: state each comparison among nondegeneracy, fraction-field perfection, the
  integral correlation map, primitive embedding, perfectness and unimodularity with its exact
  hypotheses; unify integrality, ideal-integrality, scale ideals, diagonal-value ideals, finite
  projective and finite free formed modules, formed submodules, saturation, primitive closure,
  orthogonal sums and finite orthogonal powers on the existing form, tensor, base-change and
  orthogonal-sum operations. Inputs: T001. Decisions: D5, D9. Vault:
  TASK-ARITHMETIC-FORMED-LATTICE-INTERFACES.
- [ ] T050 [US1] N28 (FR-034): the scale, norm and volume functors with their theorems, the twist
  and the ideal multiple with the laws of D27, and $L \otimes_R \mathfrak a \cong \mathfrak a L$.
  Files: `Lattices/Valued/{Constructions,Arithmetic}.lean`. Inputs: T002. Source: O'Meara §82.
  Decision: D27. Separating example: $A_1 = \langle 2 \rangle$ is even with $\mathfrak n = \mathfrak s = 2\mathbb Z$;
  $U(\tfrac12)$ is not integral.
- [ ] T051 [P] [US1] N29 (FR-035): $D$ and $P$ natural in the value module with $P \circ D = 2$ on
  symmetric forms and $D \circ P = 2$, $\operatorname{im}(P)$ and $\operatorname{Ref}(b)$, the
  comparison with $b(x, x) \in 2W$, and the symmetric, alternating and skew-symmetric classifiers
  with their implications. Files: `Modules/{Bilinear,Quadratic}/Valued/`. Inputs: T001.
  Source: [FOUNDATIONS.md](../../FOUNDATIONS.md) §§16–17. Separating example: $b(x, y) = x_1 y_2$ on
  $R^2$ has $P(D(b)) \neq 2b$; at $W = \mathbb Q/\mathbb Z$ the form with $b(x, x) = \tfrac12$ is
  skew-symmetric and not alternating.
- [ ] T003 [P] [US1] N03: construct the fibre comparison between the fixed-value category
  $(M, b : M \otimes M \to W)$ and the variable-value category $(M, W, b)$, the scalar-extension and
  value-change functors and their composition laws; the arithmetic lattice locus; the framed and
  coordinate presentations, the generating-frame and basis-frame lattice pullbacks of FOUNDATIONS
  Def. 21.1, the arbitrary-index coordinate lattice category, $\mathbf{SymMat}_n(R)$, the Gram
  constructor $\operatorname{Gram}_n$ and the equivalence theorem of FOUNDATIONS Def. 21.3, and the
  symmetry of the form induced by a finite basis (`Basis.toDual`, if Mathlib lacks it; #33). Files:
  `Lattices/Valued/{Basic,Arithmetic,Based}.lean`, `Modules/TruncatedResolutions.lean`. Source:
  [@MH73, §§I.1–I.2]. Vault: TASK-CANONICAL-FORMED-CATEGORY-COMPARISONS.
- [ ] T004 [P] [US1] N08: connect Mathlib's PID structure theorem, `Basis.SmithNormalForm` and the
  Dedekind torsion primary decomposition to lattice rank, elementary divisors, discriminant modules
  and the free Gram-determinant formulas; relate local freeness and height-one ranks to the
  determinant line and Steinitz class. Files: `Lattices/Valued/{SmithNormalForm,Arithmetic}.lean`.
  Source: [@Rot15, Thm. 11.117]. Vault: TASK-PID-DEDEKIND-MODULE-STRUCTURE.
- [ ] T005 [US1] N06, N07: prove $\operatorname{Cl}(R) \cong \operatorname{Pic}(R)$ for a Dedekind
  domain, invertibility of $\bigwedge^n P$ for $P$ projective of constant rank $n$, the Steinitz
  classification with its hypotheses, the comparison of the discriminant ideal through the
  determinant map with $\operatorname{Fitt}_0(\operatorname{coker} \operatorname{ad}_b)$, localization,
  orthogonal-sum behaviour and recovery of the Gram determinant ideal after a basis; the Steinitz
  form $P \cong R^{n-1} \oplus I$ and the class laws of D30 with the witness
  $(2, 1 + \sqrt{-5}) \subset \mathbb Z[\sqrt{-5}]$ (#105). Files:
  `Lattices/Valued/{DeterminantLine,FittingIdeal}.lean`. Inputs: T004. Source: [@Rot15, Thm. 11.117];
  [@MH73, §I.2]. Decisions: D10, D30. Vault: TASK-DETERMINANT-STEINITZ-DISCRIMINANT-IDEAL.
- [ ] T006 [US1] N04, N05: prove that `metricDual` is `fractionalIdealDual` at $I = R$ and
  `idealDual` its integral-ideal case, with membership and equality at arbitrary points of the
  rational span; attach the $K/I$-valued bilinear form to $A_L^I$ and, under the evenness and
  integrality hypotheses of D8, its $K/2I$-valued quadratic refinement; prove the comparison of
  $A_L^R$ with the adjoint defect with the Riesz and finite projective hypotheses and of their
  Fitting and discriminant ideals. Files: `Lattices/Valued/{IdealDual,Discriminant,DiscriminantQuadratic}.lean`.
  Inputs: T002, T005. Source: [@MH73, §I.1]; [@Nik80, §§2°–4°]. Decisions: D7, D8. Vault:
  TASK-IDEAL-DUAL-DISCRIMINANT-COMPARISON.
- [ ] T052 [US1] N30 (FR-036): $\ell$ with $\ell(A) = \max_{\mathfrak p} \ell(A_{\mathfrak p})$, its
  subadditivity and monotonicity, and $(r, a, \delta)$ on even $p$-elementary lattices. Files:
  `Lattices/Valued/Discriminant.lean`. Inputs: T006. Decision: D28. Separating example:
  $\ell(\mathbb Z/2 \oplus \mathbb Z/3) = 1$; $E_8$ and $U^{\perp 4}$ share $(8, 0, 0)$ and differ in signature.
- [ ] T053 [US1] N31 (FR-037): $\operatorname{disc}_b$ and $\operatorname{disc}_q$ on isometry cores, the
  polarization $\mathbf{DiscQuad} \to \mathbf{DiscBil}$ and the commuting square, with the
  $\langle 2 \rangle \hookrightarrow \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$ test. Files:
  `Lattices/Valued/DiscriminantFunctor.lean`. Inputs: T006. Source: [FOUNDATIONS.md](../../FOUNDATIONS.md)
  §26.
- [ ] T007 [US1] N09: one formed-module theory of primitive embeddings, orthogonal complements,
  saturation, discriminant forms, isotropic subgroups and overlattices: construction and recovery in
  both directions and the extension criterion for isometries; the equivariant and nonequivariant
  integral defects consume these constructions. Files: `Lattices/Valued/{Gluing,GluingAction,Overlattice*,Cusps}.lean`.
  Inputs: T006, 002 T112. Source: [@Nik80, §§4°–6°]. Decision: D9. Vault:
  TASK-COMMON-EMBEDDING-GLUING-THEORY.
- [ ] T008 [P] [US1] D25, forms: make orthogonal sum a symmetric monoidal structure on
  `QuadModuleCat R W` and `IsometryClass R W` its skeleton monoid; prove the degree-2 representability
  of quadratic maps by $\Gamma_2$ and Roby's base change of $\Gamma$ in degree 2 (port of
  DividedPowers4, with provenance) and compare with `QuadraticMap.baseChange'`; prove
  `IsStronglyCocartesian (forget F) f φ ↔ IsIso φ.fiber` for both Grothendieck constructions. Files:
  `Modules/Quadratic/Valued/IsometryClasses.lean`, `ForMathlib/QuadraticBaseChange.lean`,
  `ForMathlib/GrothendieckCocartesian.lean`. Source: FOUNDATIONS Def. 15.6; Roby 1963, Thm. III.3.
  Each closes its COMPLAINTS.md entry and its `TODO(LC-12)`.
- [ ] T009 Phase gate: `just test` passes; rows N01–N09 and N28–N31 have every comparison named in
  data-model.md.

## Phase 2: Equivariant lattice arithmetic (US1)

- [ ] T010 [US1] N10: prove the equivalence of $G$-objects on a fixed lattice with homomorphisms
  $G \to O(L)$; obtain stabilizers, centralizers and normalizers from the generic group-action,
  stabilizer and normalizer constructions (INTENT.md, "O(L) := Aut"); construct the discriminant
  action and equivariant scalar change; recover `Involution.lean` from $G = C_2$ by a comparison.
  Files: `Lattices/Valued/{Equivariant,Involution,FamilyStabilizer}.lean`. Inputs: the relevant formed and arithmetic category declarations of T001–T007; T009 remains a phase acceptance check. Source:
  [@Sch21, Def. 2.4.1]. Vault: TASK-EQUIVARIANT-LATTICE-CATEGORY.
- [ ] T011 [US1] N11: rational isotypic components through Mathlib's `isotypicComponent`; under
  Maschke or other explicit semisimplicity hypotheses the constituents $L_\lambda = L \cap V_\lambda$,
  the finite defect of $\bigoplus_\lambda L_\lambda \to L$, its primary parts and its gluing data
  through T007. Inputs: T010, T007. Source: [@Mor19, §I.1.7]; FOUNDATIONS Rem. 28.6. Vault:
  TASK-RATIONAL-ISOTYPIC-INTEGRAL-GLUE.
- [ ] T012 Phase gate: `just test`; rows N10, N11 closed.

## Phase 3: Places and completions (US2)

- [ ] T013 [P] [US2] N12: the place-indexed realization interface over an arithmetic base:
  height-one points as nonarchimedean indices, the distinguished places as a separate index, the
  comparison diagram $R \to R_{\mathfrak p} \to R_v$, $K \to K_v$; no new prime spectrum. Files:
  `Lattices/Valued/{ArithmeticPlace,ArithmeticBase,Localization,Residue}.lean`. Inputs: the relevant formed and arithmetic category declarations of T001–T007; T009 remains a phase acceptance check.
  Source: [@Wei82, Ch. I]. Decision: D3. Vault: TASK-ARITHMETIC-PLACES-REALIZATIONS.
- [ ] T014 [US2] N12: lattice scalar extension to $R_v$ and formed-space extension to $K_v$ from
  `HeightOneSpectrum.adicCompletionIntegers`; compatibility with orthogonal sums, ideal duals,
  discriminant forms, equivariant actions and orthogonal groups; the $\mathbb Z_p$ and $\mathbb Q_p$
  constructions as specialization theorems. Files: `Lattices/Valued/Completion.lean`. Inputs: T013,
  T006, T010. Source: [@Wei82, Ch. I]. Vault: TASK-GENERAL-HEIGHT-ONE-COMPLETION.
- [ ] T015 [P] [US2] N13: prove that the natural-prime and $\mathbb Z_2$ statements in the source are
  specializations of `IsIElementary` and `IsDyadic`. Files: `Lattices/Valued/{Elementary,Dyadic}.lean`
  and their $\mathbb Z_2$ consumers. Inputs: T006. Source: [@Ger08, §§3.1, 8.1–8.2]. Vault:
  TASK-ANNIHILATOR-ELEMENTARY-DYADIC.
- [ ] T016 Phase gate: `just test`; rows N12, N13 closed.

## Phase 4: Canonical local invariants (US3)

- [ ] T017 [P] [US3] N16: define the Hasse invariant on the isometry class of a nondegenerate
  quadratic space over a field with a bilinear Hilbert symbol, values $\{\pm 1\}$, normalization of
  D13; prove the diagonal formula, isometry invariance, orthogonal-sum behaviour and the
  scalar-extension comparisons. Files: `Lattices/Valued/{Hasse,HasseInvariance}.lean`. Inputs: the relevant formed and arithmetic category declarations of T001–T007; T009 remains a phase acceptance check.
  Source: [@Jac85, §9.9]; [@Cas08a, Lemma 2.2]. Decision: D13. Vault: TASK-INTRINSIC-HASSE-INVARIANT.
- [ ] T018 [P] [US3] N17: make the canonical spinor norm the owner; prove its kernel and
  exact-sequence statements, the reflection formula, the comparison with reflection products and its
  local and adelic forms; turn `Spinor.lean`'s `SpinorNorm` into the characterization theorem of the
  canonical map. Files: `Lattices/Valued/{CanonicalSpinorNorm,Spinor,AdelicSpinorNorm}.lean`. Inputs:
  T009. Source: [@Cas08a, §10.3]. Decision: D14. Vault: TASK-CANONICAL-CLIFFORD-SPINOR-NORM.
- [ ] T054 [US3] N32 (FR-039): $SO(L)$, $\widetilde O(L)$ with the image of $O(L) \to O(A_L, q_L)$,
  $O^+(L)$ by the real spinor norm, $SO^+(L)$, $\widetilde{SO}(L)$, $\widetilde{SO}^+(L)$, and the theorem
  that $O^+$ of a Lorentzian lattice is the subgroup preserving the positive cone. Files:
  `Lattices/Valued/{OrthogonalGroup,CanonicalSpinorNorm}.lean`. Inputs: T018, T010. Decision: D31.
- [ ] T019 Phase gate: `just test`; rows N16, N17 (except the spinor-genus laws of T025) and the
  subgroup tower of N32 closed.

## Phase 5: Ring and field adeles (US2)

- [ ] T020 [US2] N14: construct $\widehat R = \prod_{v<\infty} R_v$ and
  $\widehat L = \prod_v (L \otimes_R R_v)$ over an arithmetic base; prove the comparison with
  $L \otimes_R \widehat R$ for finite projective $L$ (port of FLT `tensorPiEquivPiTensor'`); construct
  the integral finite adelic formed module, orthogonal group and lattice stabilizer, and the
  intersection statements for $R$ and $L$ in their generic realizations; compare with
  `FiniteAdeleRing R K` only as field adeles. Files: `Lattices/Valued/{Adele,AdelicClass}.lean`,
  `IntegralAdeleRing.lean`, `Modules/TensorProduct/Pi.lean`. Inputs: T014. Source: [@Wei82, Ch. I].
  Decisions: D11, D24. Vault: TASK-FINITE-ADELIC-LATTICE-REALIZATION.
- [ ] T021 [US2] N14: $\mathbb A_R$ for an arithmetic base, the comparison with FOUNDATIONS Def. 29.1
  at $\mathcal O_K$, $\mathbb A_{\mathbb Z} \cong \mathbb R \times \prod_p \mathbb Z_p$,
  $L_{\mathbb A_R}$ with its componentwise description, the form and orthogonal action, and the
  comparison with $\mathbb A_K$. Inputs: T020. Source: [@Wei82, Ch. I]. Decision: D11. Vault:
  TASK-FULL-ADELIC-NUMBER-FIELD-REALIZATION.
- [ ] T022 Phase gate: `just test`; row N14 closed.

## Phase 6: Genus (US2)

- [ ] T023 [US2] N15: prove the componentwise characterization of the ring-adelic genus over an
  arithmetic base; for $R = \mathbb Z$ delete the definition `SameGenus` and keep
  `sameGenus_iff_sameAdeleGenus` as the characterization theorem of the ring-adelic owner, with its
  consumers moved to the owner. Files: `Lattices/Valued/{Adele,LocalGlobal,GenusInvariants}.lean`.
  Inputs: T021. Source: [@Nik80, §1.9, Cor. 1.9.4]. Decision: D12. Vault: TASK-GENERAL-DEDEKIND-GENUS.
- [ ] T024 [US2] N15: prove the classification of the global isometry classes in a genus by
  $O(V)(K)\backslash O(V)(\mathbb A_{K,f})/K_L$, with the relation between the field-adelic group and
  the integral adelic stabilizer, and the comparison of $K_L$ with local integral bases for a
  projective nonfree $L$ (FOUNDATIONS Def. 29.5). Files: `Lattices/Valued/AdelicClass.lean`. Inputs:
  T023. Source: [@Wei82, Ch. II]; [@Cas08a, ch. 10]. Vault: TASK-GENUS-ADELIC-DOUBLE-COSET.
- [ ] T025 [US3] N17: functorial base change of isometries, and with it symmetry and transitivity of
  the spinor-genus relation over the ring-adelic genus (FOUNDATIONS Def. 29b.3). Files:
  `Lattices/Valued/{SpinorGenusAdelic,BaseChangeIsometry}.lean`. Inputs: T018, T023. Decision: D14.
- [ ] T026 Phase gate: `just test`; rows N15, N17 closed.

## Phase 7: Local classification (US3)

- [ ] T027 [US3] N18: over a discrete valuation ring, scale and norm ideals, modularity,
  unimodularity and Jordan constituents; existence and orthogonality of Jordan decompositions in
  every residual characteristic; the uniqueness and classification data that survive isometry; the
  Witt decomposition, determinant square class and Hasse invariant of the generic space; the primary
  discriminant form; at dyadic places the unit square-class filtrations, Type I and Type II
  constituents, oddity-type invariants and finite quadratic modules, with the $\mathbb Z_2$
  declarations as special cases. Files: `Lattices/Valued/{Jordan*,Witt,Dyadic*,PadicMixedSymbol}.lean`.
  Inputs: T006, T014, T017; use T015 for specialization results, not as a prerequisite of the general definitions. Source: [@Ger08, §§6.7, 8.1–8.2]; [@Jac85, §9.9]. Decisions: D15,
  D24. Vault: TASK-JORDAN-WITT-DYADIC-CLASSIFICATION.
- [ ] T028 [US3] D25: the argument half of Milgram's formula,
  $G(q) = \sqrt{|A_L|}\, e^{2\pi i \sigma/8}$, through the $p$-adic Jordan components, with the
  character on the value group of `discriminantSymBilWQuadraticMap`. Files:
  `Algebra/QuadraticGaussSum.lean`, `Lattices/Valued/Discriminant.lean`. Inputs: T027. Closes the
  COMPLAINTS.md entry "Missing theorem: Milgram's formula (argument half)".
- [ ] T029 Phase gate: `just test`; row N18 closed.

## Phase 8: Signatures, reflections, named lattices, realizations and the surface (US4)

- [ ] T030 [P] [US4] N19: $\operatorname{sig}_v(L) = (r_v, s_v)$ at each real place of an arithmetic
  base; positive definite, negative definite, totally definite, indefinite and Lorentzian properties
  with explicit sign conventions and their full subcategories; `Signature.lean` as the $\mathbb Z$
  specialization. Files: `Lattices/Valued/{Signature,DefiniteIndefinite}.lean`. Inputs: T021. Source:
  [@MH73, §I.1]. Decision: D16. Vault: TASK-SIGNATURE-FULL-SUBCATEGORIES.
- [ ] T031 [P] [US4] D25: express the orthogonal subgroup of a scaled lattice so that the sign twist
  transports $O(L) = O(L(-1))$; replace the direct negative definite proof in `Mass.lean` by the
  transport. Files: `Lattices/Valued/{Constructions,Mass}.lean`. Inputs: T002. Closes the COMPLAINTS.md
  entry "The sign twist does not transport the orthogonal group definitionally".
- [ ] T032 [P] [US4] D25: transport `negativeCone_two_components` along Sylvester's normal form to an
  arbitrary real quadratic form of negative index one. Files: `Topology/LorentzCone.lean`. Closes
  the COMPLAINTS.md entry "Missing theorem: the Lorentzian negative cone, coordinate-free".
- [ ] T033 [US4] N20: reflective vectors, reflections and reflection subgroups on the general
  lattice category with no definiteness hypothesis, compared with the root-pairing realization;
  finiteness, root bases, Weyl chambers and ADE classification on the definite root-lattice locus.
  Files: `Lattices/Valued/{Reflection,RootSystem,RootBase,WeylChambers}.lean`. Inputs: T030. Source:
  [@Hum90, §§1.1–1.3, 1.9, 1.12]. Decisions: D4, D17. Vault: TASK-REFLECTION-ROOT-CLASSIFICATION.
- [ ] T034 [US4] N21: the hyperbolic plane from its form, $U^{\perp n}$ by finite orthogonal powers,
  $E_8^{\perp n}$ and $\Lambda_{K3} = U^{\perp 3} \perp E_8^{\perp 2}$ by the generic operations; rank,
  signature, parity and discriminant from generic theorems; no matrix-first hierarchy. Files:
  `Lattices/Valued/{Standard,U2Lattice,Constructions}.lean`; $\mathrm{II}_{s,t}$ by D26 and the
  theorem $s \equiv t \pmod 8$ for even unimodular lattices. Inputs: T030. Source: [@Nik80, §1°];
  [@Tel22, §2.1]; [@LZ16, §1.3]; Serre, *A Course in Arithmetic*, ch. V. Decisions: D4, D26. Vault:
  TASK-STANDARD-LATTICES-GENERIC-CONSTRUCTIONS.
- [ ] T035 [P] [US4] N22: the comparison $(L, b) \mapsto L \hookrightarrow L_{\mathbb R}$ with its
  finite-rank, embedding and positivity hypotheses, compared with Mathlib `ZLattice` and
  `ZLattice.covolume`, relating determinant ideals to covolumes. Files: `Lattices/Valued/{Topological,RealTorus}.lean`.
  Inputs: T005. Source: [@MH73, §I.2]; [@LZ16, §1.3]. Vault: TASK-ALGEBRAIC-ANALYTIC-LATTICE-COMPARISON.
- [ ] T036 [US4] N23: the categories $\mathrm{Fil}^{\mathrm{fin}}_{\uparrow}(C)$,
  $\mathrm{Fil}^{\mathrm{fin}}_{\downarrow}(C)$ and $\mathrm{BiFil}^{\mathrm{fin}}(C)$ of an abelian
  category with induced, strict and graded constructions; scalar extension
  $\mathbb Z \to \mathbb Q \to \mathbb R \to \mathbb C$ with conjugation from the real form; the pure
  categories $\mathrm{HS}_{\mathbb R}(n)$, $\mathrm{HS}_{\mathbb Q}(n)$, $\mathrm{HS}_{\mathbb Z}(n)$ and
  the filtration–decomposition equivalence; the mixed categories with graded purity and strictness;
  tensor, dual, internal Hom, Tate objects and twists; polarizations and Hodge isometries, with the
  Hodge-isometry subgroup of $O(L)$. Files: new owners under `LeanCategories/Homological/` and
  `Lattices/Valued/` (M4). Source: Deligne, *Théorie de Hodge II*, §§1.1, 2.1, 2.3; Huybrechts,
  *Lectures on K3 Surfaces*, Ch. 3 §1. Closes the COMPLAINTS.md entry "Hodge structures need
  filtered-module categories and their comparison maps".
- [ ] T037 [US4] N23: construct $V_{\mathbb C}/L$ only from complex or Hodge data, keep $L_K/L$ a
  distinct torsion module, and build Type IV period domains from signature $(2, n)$ lattices with the
  positive-isotropic-line convention. Files: `Lattices/Valued/{ComplexStructure,ComplexTorus,PeriodDomainData,K3PeriodDomainData}.lean`.
  Inputs: T035, T036, T030. Source: [@LZ16, §§1.3, 2.1, 3.1.2]; [@PK16, Def. 1.3]. Decision: D22. Vault:
  TASK-COMPLEX-TORUS-PERIOD-REALIZATION.
- [ ] T038 [US4] FR-030: for each root-imported file named by D23 (genus, completion, dyadic, Hasse,
  spinor, spinor genus, involution) record its outcome (a comparison theorem with its canonical owner, which this task proves after
  the owner tasks T001–T037; a restricted name; or removal from `LeanCategories/All.lean`) and apply it; retain the general owners the
  vault card lists (formed-module categories, scalar and value change, localization and residue,
  metric discriminant forms, orthogonal groups, discriminant actions, stable kernels, square classes,
  height-one primary decomposition). Inputs: T001–T037. Decision: D23. Vault:
  TASK-CANONICAL-PUBLIC-LATTICE-SURFACE.
- [ ] T039 Phase gate: `just test`; rows N19–N23 closed.

## Phase 9: Definite theory (US4)

- [ ] T040 [US4] N24: prove that the class set of a definite genus is finite (input: the Hermite
  bound of `ClassFiniteness.lean`); define the class number and the mass of the genus
  $\sum_{[M]} 1/|O(M)|$. Files: `Lattices/Valued/{Mass,ClassFiniteness}.lean`.
  Inputs: the genus definition and T030; the finiteness proof is required to construct the finite
  class set. The independent comparisons are T058. Source: [@Nik80, §1.9]; [@CS88, §1].
  Decision: D20. Vault: TASK-DEFINITE-CLASS-NUMBER-MASS.
- [ ] T058 [US4] N24: relate the class set of T040 to the finite adelic double coset of T024,
  and express the explicit-family mass of `Mass.lean` as its comparison. Files:
  `Lattices/Valued/{Mass,AdelicClass}.lean`. Inputs: T040, T024. Source: [@Nik80, §1.9];
  [@CS88, §1]. Decision: D20. Check: Contract O and tier 1.
- [ ] T041 [P] [US4] N25: compare $\Theta_L$ of `Theta.lean` with Mathlib's analytic lattice, Jacobi
  theta and Gaussian Poisson-summation interfaces. Files: `Lattices/Valued/Theta.lean`. Inputs: T035.
  Source: [@Ros21, §7.1.10]. Decision: D19. Vault: TASK-DEFINITE-THETA-SERIES.
- [ ] T042 Phase gate: `just test`; rows N24, N25 closed.

## Phase 10: ADE realization and uniqueness (US5)

- [ ] T043 [US5] For each finite ADE type: the named lattice from a cited root realization (not from
  a Cartan or Gram matrix); diagram enumeration giving an ordered simple-root basis and the derived
  Gram comparison (FOUNDATIONS Thm. 72.2). The independent realization-independence and
  uniqueness theorem is T059. Files:
  `Lattices/Valued/{ADERealization,RootLattice,DRootLattice,SimplyLaced,RootBaseExists}.lean`.
  Inputs: T033, T034. Source: [@Hum90, ch. 1]; [@Bou08, chs. IV–VI]. Decision: D18. Vault:
  PLAN-ADE-REALIZATION-UNIQUENESS.
- [ ] T059 [US5] Prove realization independence and uniqueness up to isometry for each finite ADE
  type of T043 from the finite root-system classification (FOUNDATIONS Thm. 68.7), with the source
  hypotheses. Files: `Lattices/Valued/{ADERealization,RootLattice,SimplyLaced}.lean`.
  Inputs: T043 and the classification theorem of T033. Source: [@Hum90, ch. 1]; [@Bou08, chs. IV–VI].
  Decision: D18. Vault: PLAN-ADE-REALIZATION-UNIQUENESS. Check: Contract O and tier 1.

## Phase 11: Indefinite lattices (US5)

- [ ] T044 [US5] N27: isotropic vectors and subspaces, hyperbolic planes, Witt index and arithmetic
  orthogonal groups on the indefinite full subcategories; symmetric domains from the real-place
  signatures. Files: `Lattices/Valued/{IsotropicReduction*,PositiveCone*,Witt}.lean`. Inputs: T030,
  T037. Source: [@Nik80, §§4°–6°]; [@LZ16, §§1.3, 3.1]. Vault: TASK-INDEFINITE-ISOTROPIC-APPROXIMATION.
- [ ] T045 [US5] N27: strong approximation with its group, topology, place set and hypotheses,
  through the canonical spinor kernel; the Eichler criterion for its lattice class and rank and
  signature hypotheses; the comparison of genus, spinor genus and global isometry classes. Inputs:
  T044, T025. Decision: D21. Vault: PLAN-INDEFINITE-LATTICE-CLASSIFICATION.
- [ ] T046 [US5] N27: $O(L)$ infinite for an indefinite rank-two $\mathbb Z$-lattice with $-\det G$
  not a square, from Pell existence; then read a library source for the rank-at-least-three
  statement and state and prove it from that source (FR-033); the search that finds the source is
  recorded in the commit, and a source that the library lacks is added to it first (002 research
  D16). Files:
  `Lattices/Valued/SplitBinaryLattice.lean`. Inputs: T044. Source: O'Sullivan, arXiv:2408.14405v3,
  §8.1. Decision: D21.

- [ ] T055 [US5] N32 (FR-038): Nikulin's Cor. 1.9.4, Thm. 1.10.1 and Cor. 1.10.2, with signature and
  discriminant form as monoid homomorphisms on genera. Files: `Lattices/Valued/GenusInvariants.lean`.
  Inputs: T023, T027, T052. Source: [@Nik80, §§1.9–1.10]. Decision: D29.
- [ ] T056 [US5] N32 (FR-038): Nikulin's Thm. 1.13.2, Cor. 1.13.3, Cor. 1.13.4 and Thm. 1.14.2.
  Files: `Lattices/Valued/{GenusInvariants,OrthogonalGroup}.lean`. Inputs: T055, T045. Source:
  [@Nik80, §§1.13–1.14]. Decision: D29. Check: $U \perp U \perp E_8$ is unique in its genus.

## Phase 12: The Siegel mass formula (US5)

- [ ] T047 [US5] N26: define the real-place factor of the Siegel mass expression at
  `Lattices/Valued/DensityProduct.lean`, with the source's place data, normalization, and domain.
  Inputs: the arithmetic and adelic data of T020, T021 and the mass definition of T040.
  Decision: D20. Vault: PLAN-SIEGEL-MASS-FORMULA. Check: source comparison and tier 1.
- [ ] T057 [US5] N26: compare the real-place factor of T047 with the finite adelic density
  product; prove the measurable fundamental-domain theorem for the rational orthogonal quotient
  that the counting comparison needs; prove the identification of the mass of the genus with the
  normalized product of local densities under explicit hypotheses. Files:
  `Lattices/Valued/DensityProduct.lean` and the quotient's mathematical owner. Inputs: T047, T040,
  T024. Decision: D20. Vault: PLAN-SIEGEL-MASS-FORMULA. Check: Contract O and tier 1.

## Phase 13: Theta-series modularity (US5)

- [ ] T048 [US5] N25: Poisson summation for the real realization of a $\mathbb Z$-lattice with its
  measure normalization; the generator transformation laws of $\Theta_L$ with explicit weight, level
  and character hypotheses; the comparison of the analytic modular form with the formal $q$-series.
  Inputs: T041. Decision: D19. Vault: PLAN-THETA-SERIES-MODULARITY.
- [ ] T049 Milestone: every row of data-model.md is closed, the spec's success-criteria table is
  measured at the milestone revision, and `just test` passes. Performs no other work.

## Dependencies & Execution Order

- The M11 bands are authoritative. The former phase gates T009, T012, T016, T019, T022, T026,
  T029, T039 and T042 retain their original acceptance checks, but their whole phase's proofs
  are not prerequisites of independent definitions. Tier 1 still runs on every change.
- T050 needs T002, T051 needs T001; T052 and T053 need T006; T054 needs T018 and T010.
  T055 needs T023, T027, T052; T056 needs T055 and T045. T057 needs T047, T040, T024;
  T058 needs T040, T024; T059 needs T043 and the classification in T033.
- External inputs: the source definitions of 002 T086 (or the exact units needed by a consumer
  under M9) and 002 T112 for T007. Follow the exact named inputs in the task bodies, including
  any proof that genuinely constructs the required mathematical object. Milestone T049 retains
  all original rows and the added proof tasks T057–T059.

## Implementation Strategy

Construct the formed, arithmetic and equivariant objects, places, invariants, adeles, genus,
local data, named lattices and realizations in the definition band. Perform only the proofs
needed to construct those objects before the independent proof band. The comparison,
classification, approximation, mass, modularity and other independent results retain their
original statements and acceptance; the phase gates certify the complete corresponding rows.

Each task is committed by explicit pathspec; a commit carries mathematics, not only a record
update.

## Public API substeps for CAS-directed owner tasks

[Feature 010](../010-public-api-functorial-transport/spec.md) establishes the core
mechanism first. The [complete domain map](../010-public-api-functorial-transport/downstream-owners.md)
names which category versions consume the tasks below. For each named unchecked
task, the numbered substeps below are part of its full acceptance. Its original
checkbox owns its whole scope; the exact domain children below own their named releases. These substeps do not replace its earlier
requirements. Previously checked tasks referenced by the map remain unchanged:
they contribute only their actual published results, and do not discharge new
domain expansion owned by an unchecked task.

For each version, use its complete linked domain and public-signature request,
including later expansions. Independently establish the mathematics from this
repository, Mathlib and cited sources. A consumer request is not evidence of a
theorem. A separate formal implementer is assigned here and returns the exact
commit, declarations, checks and release pin. For cas-dsl-directed work these
later substeps follow cas-dsl T172; the exact finite prerequisite is instead
owned by feature 010 T001–T012.

Each decomposition ends with a checked export at the public mathematical owner.
Constructor inputs have public producers; object and arrow expressions use only
their declared source API; laws and comparisons hold on the full domain; positive
and separating cases use the actual public declarations. Constructor history,
packets, inherited layout and backend results provide no mathematical structure.

| Task | Substep 1: constructors and inputs | Substep 2: actual map action | Substep 3: laws and publication |
| --- | --- | --- | --- |
| T001 | Scalar, carrier and value modules and the actual form. | Both correlation maps through public tensor/Hom operations. | Prove the distinct left/right correlation equations. |
| T002 | Each precise duality/nondegeneracy property and hypothesis. | Its actual comparison maps. | Prove distinctions between nondegeneracy, fraction-field perfection and perfection. |
| T003 | Fixed-value and variable-value formed categories. | The actual fibre comparison and scalar/value/carrier actions. | Prove compatibility while retaining all selected arrows. |
| T004 | Finite integral presentations and actual relation maps. | Smith/decomposition maps and selected lattice comparisons. | Prove both inverse equations and the requested presentation comparisons. |
| T006 | Actual metric dual, ideal dual and discriminant quotient inputs. | Embedding, quotient and induced form maps. | Prove duality/quotient comparisons on their precise domain. |
| T007 | Actual orthogonal subobject and supplied relation factor. | Formed quotient projection, compatible-map descent, embedding and gluing maps. | Prove universal and form equations, including nonsaturated/isotropic relation cases. |
| T008 | Actual formed-module orthogonal sum inputs. | Tensor/sum functors and symmetry/association maps. | Prove the requested symmetric monoidal laws. |
| T010 | A selected group homomorphism to lattice automorphisms. | The actual action and equivariant comparison maps. | Prove the stated G-object equivalence and action laws. |
| T023 | Actual local/adelic realizations and genus hypotheses. | Their component and comparison maps. | Prove the componentwise genus criterion. |
| T027 | Actual scale/norm ideals and modular data. | Selected local decomposition and comparison maps. | Prove the specified classification without replacing objects by invariant lists. |
| T033 | Reflection vector, form and invertibility hypotheses. | The actual reflection and subgroup action. | Prove its equations and group compatibility. |
| T034 | Named forms, modules and root/hyperbolic-plane inputs. | Actual sum, inclusion and comparison maps. | Prove the requested named-lattice comparisons. |
| T040 | The definite class-set domain and stated finiteness hypotheses. | The declared representative-selection and comparison interface. | Prove finiteness and preserve the actual class/comparison content. |
| T043 | Each cited ADE root realization. | Actual root inclusions and form comparisons. | Prove that the construction has the requested root/form structure. |
| T044 | Actual isotropic vectors/submodules and their hypotheses. | Perpendicular, supplied relation and reduction projection. | Prove the required reduction-domain and comparison laws. |
| T053 | Actual discriminant form and isometry-core input. | The discriminant functor's arrow action. | Prove invariance/comparison without reconstructing a form from its invariant. |
| T054 | Actual lattice orthogonal group and discriminant form. | Group action, kernel, image and preimage maps. | Prove compatibility with selected lattice isometries. |
| T055 | The source-specified local/existence hypotheses. | Actual witnesses through the declared selection interfaces. | Prove the full existence/local statements without strengthening inputs. |
| T056 | The specified uniqueness/genus domains. | Their actual lattice comparisons. | Prove the source statements rather than equality of invariants alone. |
| T058 | Definite class set and specified adelic double coset. | The actual comparison in both directions. | Prove the inverse equations. |
| T059 | The admitted ADE realizations. | The actual isometry comparisons. | Prove the requested realization independence and uniqueness. |

## Exact domain delivery children

Each of the following children has its own complete dependent mathematical
statement, receiving module and exact prerequisite edges. The [fixed API
obligations](../010-public-api-functorial-transport/api-obligations.md) enumerate
all619 original public rows and expand the actual types, equations, universal
properties, selected-model comparisons and admission conditions. The complete
version domains are preserved in [downstream-owners.md](../010-public-api-functorial-transport/downstream-owners.md).
The previous three check names are fixed finite products of every enumerated
Axx.values, Axx.actions and Axx.laws member; they no longer leave proposition
selection to an implementer. Bind the accepted mathematical statement pin and
these exact members before proof or executable implementation allocation.

Follow [the declaration dependency DOT](../010-public-api-functorial-transport/declaration-dependencies.dot).
Pinned existing declarations are usable mathematical inputs, not unfinished
whole-category releases. A new row's checked-body/admission publication is owned
by its exact action/release children, except the specifically shared complete
narrow producers in [declaration-producers.md](../010-public-api-functorial-transport/declaration-producers.md).
Historical cross-category mentions in the domain are source requirements, not
extra whole-version blocking edges. The listed exact declarations and task
edges replace the former implicit “co-develop” scheduling instruction. No
coordinator is required to discover missing intermediate ownership while executing.

Each literal Unit is one attributable commit. A constructor child includes all
laws needed to type its actual objects, homomorphisms and input values. Actions
include all laws needed to type their lawful functors/cones/mediators. The final
child retains every remaining comparison, universal property, negative admission
and complete publication requirement. Distinct prerequisite sets are allocated
as these separate units, so a narrow input can precede an unrelated later
algorithm without closing the whole version. All three children and every
cumulative per-port obligation remain necessary for full version completion.
Only an expressly required per-port extension widens a domain; a later carrier
class does not extend every earlier operation. Whole-source transport still
requires every called operation to be guaranteed on every admitted source input.

Every unit uses its exact authenticated task assignment under feature010
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch),
with the actual mathematical statement/proof workflow. The private unit check
is `just test-commit`; the complete-version outgoing-ref check is `just test-push`.
Focused Lean commands run through the admitted `just test-file` producer and
required independent kernel replay; no new runner, signature/body registry or
status ledger is introduced. New definitions update existing M9/M11 definition,
corpus and All.lean references. Exact typed public identities and checked Lean
bodies remain authoritative; no Name/type/provider heuristic or private native
constructor recipe supplies an operation.

### Unit 060: T060

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T060 Deliver every fixed public input/object/constructor result of `031-bil-wform@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BilWform.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T180](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 061: T061

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T060](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T061 Deliver every fixed action/map/mediator/component of `031-bil-wform@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BilWform.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T181](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 062: T062

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T061](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T062 Prove every fixed remaining law/comparison/admission and publish the whole `031-bil-wform@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BilWform.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T039; native `031-bil-wform` T001, T002, T003. Milestone requires T060, T061, T062 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [009 T182](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 063: T063

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T060](../003-arithmetic-lattice-foundations/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T063 Deliver every fixed public input/object/constructor result of `031-bil-wform@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BilWform.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01), [031-bil-wform-A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05), [031-bil-wform-A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T180](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 064: T064

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T063](../003-arithmetic-lattice-foundations/tasks.md); [003 T061](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T064 Deliver every fixed action/map/mediator/component of `031-bil-wform@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BilWform.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01), [031-bil-wform-A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05), [031-bil-wform-A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T181](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 065: T065

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [031-bil-wform version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilWform.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T064](../003-arithmetic-lattice-foundations/tasks.md); [003 T062](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T065 Prove every fixed remaining law/comparison/admission and publish the whole `031-bil-wform@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BilWform.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01), [031-bil-wform-A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05), [031-bil-wform-A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T074; native `031-bil-wform` T004, T005, T006. Milestone requires T063, T064, T065 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [009 T182](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 066: T066

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04,A05,A06. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T066 Deliver every fixed public input/object/constructor result of `032-bilin-module@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BilinModule.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T180](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 067: T067

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T066](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T067 Deliver every fixed action/map/mediator/component of `032-bilin-module@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T181](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 068: T068

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T067](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T068 Prove every fixed remaining law/comparison/admission and publish the whole `032-bilin-module@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T040; native `032-bilin-module` T001, T002, T003. Milestone requires T066, T067, T068 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [009 T182](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 069: T069

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T066](../003-arithmetic-lattice-foundations/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04,A05,A06. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T069 Deliver every fixed public input/object/constructor result of `032-bilin-module@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BilinModule.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T180](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 070: T070

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T069](../003-arithmetic-lattice-foundations/tasks.md); [003 T067](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T070 Deliver every fixed action/map/mediator/component of `032-bilin-module@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T181](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 071: T071

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T070](../003-arithmetic-lattice-foundations/tasks.md); [003 T068](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T071 Prove every fixed remaining law/comparison/admission and publish the whole `032-bilin-module@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T075; native `032-bilin-module` T004, T005, T006. Milestone requires T069, T070, T071 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [009 T182](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 072: T072

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T069](../003-arithmetic-lattice-foundations/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04,A05,A06. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T072 Deliver every fixed public input/object/constructor result of `032-bilin-module@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BilinModule.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T180](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 073: T073

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T072](../003-arithmetic-lattice-foundations/tasks.md); [003 T070](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T073 Deliver every fixed action/map/mediator/component of `032-bilin-module@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [009 T181](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 074: T074

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [032-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T073](../003-arithmetic-lattice-foundations/tasks.md); [003 T071](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T074 Prove every fixed remaining law/comparison/admission and publish the whole `032-bilin-module@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BilinModule.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02), [032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04), [032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T122; native `032-bilin-module` T007, T008, T009. Milestone requires T072, T073, T074 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [009 T182](../009-algebraic-category-catalogue/tasks.md), the selected-closed-module-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 075: T075

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T179](../009-algebraic-category-catalogue/tasks.md) for A04; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T075 Deliver every fixed public input/object/constructor result of `033-arrows-bilin-module@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T066](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 076: T076

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T075](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T076 Deliver every fixed action/map/mediator/component of `033-arrows-bilin-module@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T067](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 077: T077

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T076](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T077 Prove every fixed remaining law/comparison/admission and publish the whole `033-arrows-bilin-module@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T041; native `033-arrows-bilin-module` T001, T002, T003. Milestone requires T075, T076, T077 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 078: T078

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T075](../003-arithmetic-lattice-foundations/tasks.md); [009 T179](../009-algebraic-category-catalogue/tasks.md) for A04; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T078 Deliver every fixed public input/object/constructor result of `033-arrows-bilin-module@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T066](../003-arithmetic-lattice-foundations/tasks.md); [003 T069](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 079: T079

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T078](../003-arithmetic-lattice-foundations/tasks.md); [003 T076](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T079 Deliver every fixed action/map/mediator/component of `033-arrows-bilin-module@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T067](../003-arithmetic-lattice-foundations/tasks.md); [003 T070](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 080: T080

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T079](../003-arithmetic-lattice-foundations/tasks.md); [003 T077](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T080 Prove every fixed remaining law/comparison/admission and publish the whole `033-arrows-bilin-module@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T072; native `033-arrows-bilin-module` T004, T005, T006. Milestone requires T078, T079, T080 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 081: T081

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T078](../003-arithmetic-lattice-foundations/tasks.md); [009 T179](../009-algebraic-category-catalogue/tasks.md) for A04; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T081 Deliver every fixed public input/object/constructor result of `033-arrows-bilin-module@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T066](../003-arithmetic-lattice-foundations/tasks.md); [003 T069](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 082: T082

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T081](../003-arithmetic-lattice-foundations/tasks.md); [003 T079](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T082 Deliver every fixed action/map/mediator/component of `033-arrows-bilin-module@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Actual formal declaration prerequisites: [003 T067](../003-arithmetic-lattice-foundations/tasks.md); [003 T070](../003-arithmetic-lattice-foundations/tasks.md). These publish the exact reused source telescope/body and are not new native primitive-provider requirements.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 083: T083

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [033-arrows-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T082](../003-arithmetic-lattice-foundations/tasks.md); [003 T080](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T083 Prove every fixed remaining law/comparison/admission and publish the whole `033-arrows-bilin-module@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02), [033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03), [033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06), [033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T123; native `033-arrows-bilin-module` T007, T008, T009. Milestone requires T081, T082, T083 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 084: T084

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T084 Deliver every fixed public input/object/constructor result of `034-integral-lattice@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 085: T085

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T084](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T085 Deliver every fixed action/map/mediator/component of `034-integral-lattice@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 086: T086

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T085](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T086 Prove every fixed remaining law/comparison/admission and publish the whole `034-integral-lattice@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T042; native `034-integral-lattice` T001, T002, T003. Milestone requires T084, T085, T086 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 087: T087

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T084](../003-arithmetic-lattice-foundations/tasks.md); [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T087 Deliver every fixed public input/object/constructor result of `034-integral-lattice@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 088: T088

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T087](../003-arithmetic-lattice-foundations/tasks.md); [003 T085](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T088 Deliver every fixed action/map/mediator/component of `034-integral-lattice@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 089: T089

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T088](../003-arithmetic-lattice-foundations/tasks.md); [003 T086](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T089 Prove every fixed remaining law/comparison/admission and publish the whole `034-integral-lattice@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T084; native `034-integral-lattice` T004, T005, T006. Milestone requires T087, T088, T089 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 090: T090

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T087](../003-arithmetic-lattice-foundations/tasks.md); [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T090 Deliver every fixed public input/object/constructor result of `034-integral-lattice@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 091: T091

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T090](../003-arithmetic-lattice-foundations/tasks.md); [003 T088](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T091 Deliver every fixed action/map/mediator/component of `034-integral-lattice@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 092: T092

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [034-integral-lattice version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T091](../003-arithmetic-lattice-foundations/tasks.md); [003 T089](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T092 Prove every fixed remaining law/comparison/admission and publish the whole `034-integral-lattice@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T115; native `034-integral-lattice` T007, T008, T009. Milestone requires T090, T091, T092 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 093: T093

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T093 Deliver every fixed public input/object/constructor result of `050-subobjects-bilin-module@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 094: T094

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T093](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T094 Deliver every fixed action/map/mediator/component of `050-subobjects-bilin-module@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 095: T095

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T094](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T095 Prove every fixed remaining law/comparison/admission and publish the whole `050-subobjects-bilin-module@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T066; native `050-subobjects-bilin-module` T001, T002, T003. Milestone requires T093, T094, T095 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 096: T096

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T093](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T096 Deliver every fixed public input/object/constructor result of `050-subobjects-bilin-module@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 097: T097

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T096](../003-arithmetic-lattice-foundations/tasks.md); [003 T094](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T097 Deliver every fixed action/map/mediator/component of `050-subobjects-bilin-module@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 098: T098

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T097](../003-arithmetic-lattice-foundations/tasks.md); [003 T095](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T098 Prove every fixed remaining law/comparison/admission and publish the whole `050-subobjects-bilin-module@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T092; native `050-subobjects-bilin-module` T004, T005, T006. Milestone requires T096, T097, T098 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 099: T099

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [003 T096](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T099 Deliver every fixed public input/object/constructor result of `050-subobjects-bilin-module@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 100: T100

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T099](../003-arithmetic-lattice-foundations/tasks.md); [003 T097](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T100 Deliver every fixed action/map/mediator/component of `050-subobjects-bilin-module@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 101: T101

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Binding scope:** [050-subobjects-bilin-module version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [003 T100](../003-arithmetic-lattice-foundations/tasks.md); [003 T098](../003-arithmetic-lattice-foundations/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T101 Prove every fixed remaining law/comparison/admission and publish the whole `050-subobjects-bilin-module@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T126; native `050-subobjects-bilin-module` T007, T008, T009. Milestone requires T099, T100, T101 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T001 | [003 T060, T061, T062](../003-arithmetic-lattice-foundations/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T075, T076, T077](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [003 T093, T094, T095](../003-arithmetic-lattice-foundations/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T002 | [003 T060, T061, T062](../003-arithmetic-lattice-foundations/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md) |
| T003 | [003 T060, T061, T062](../003-arithmetic-lattice-foundations/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T075, T076, T077](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T093, T094, T095](../003-arithmetic-lattice-foundations/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T004 | [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T006 | [003 T060, T061, T062](../003-arithmetic-lattice-foundations/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T007 | [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T075, T076, T077](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md); [003 T093, T094, T095](../003-arithmetic-lattice-foundations/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T008 | [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md) |
| T010 | [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md) |
| T023 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T027 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T033 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T034 | [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T040 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T043 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T044 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T053 | [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T054 | [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md) |
| T055 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T056 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T058 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T059 | [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |


## Complete selected declaration producers

### Unit 102: T102, T103, T104

Paths: LeanCategories/Modules/Bilinear/**, LeanCategories/Catalogue/Semantics/Modules/Bilinear/**, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete interface:** Basic bilinear and formed evaluation/restriction APIs. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-bilinear-inputs); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T102 Deliver the complete lawful input/object interface: Bil_R(M,N;W):=M→ₗ[R]N→ₗ[R]W with its existing inclusion/application/admission/evidence. Variable-value formed object is(M,W,b); fixed-value object is(M,b) at W. Their public underlying/value projections return exactly M,W. A formed arrow is(f,α) with α(b(x,y))=b′(f(x),f(y)); the fixed-value case has α=id_W. All lawful object/map types retain their actual source definitions.
  Exact domain: Every commutative R and R-modules M,N,W with selected bilinear b:M→ₗ[R]M→ₗ[R]W, fixed or variable value as explicitly typed. Computational admission: the selected exact finite coordinate/form parameters needed by Sets3 A52 and initial BilWForm/BilinModule selectors. No nondegeneracy, lattice dual, discriminant, full cokernel or integral-form algorithm is imposed. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedBilinearInputs.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Constructors.lean`. Private unit check: `just test-commit`.

- [ ] T103 Deliver all public actions and checked bodies: pairing_b(x,y)=b(x)(y); formMap_b:1→Bil_R(M,M;W) is the constant b; quadratic_b(x)=b(x)(x). For selected submodule N≤M with i:N↪M, restrictedPairing(x,y)=b(i x)(i y). Application and admission return the same actual bilinear map, requiring additivity/scalar linearity in each argument. Publish the actual checked body for each exact public family, with full parameter types and equality to the existing source definition.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedBilinearInputs.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Actions.lean`. Private unit check: `just test-commit`.

- [ ] T104 Prove and publish the complete interface: For all x,x′,y,y′,r, pairing is additive/scalar-linear in each argument; formMap evaluates to b; quadratic is the diagonal composite; restriction commutes with the actual inclusion on both inputs. For every formed map(f,α), α(pairing_b(x,y))=pairing_b′(f x,f y); identity/composition preserve this equation. The fixed-value embedding(f,id_W) and carrier comparison retain their actual natural components. Reject a supplied function failing either linearity or formed compatibility, even if its carrier dimensions agree. No lattice or full formed-category version gates these basic selectors.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedBilinearInputs.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Release.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.
