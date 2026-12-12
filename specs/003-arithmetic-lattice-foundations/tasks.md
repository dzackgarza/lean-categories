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

The following unchecked tasks are separately assignable mathematical interface
deliveries. They refine the broader owners named in
[the complete domain map](../010-public-api-functorial-transport/downstream-owners.md).
Use the exact authenticated assignments in
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch).
No old checkbox is reinterpreted as proving a new requirement. Every version has
three exact child IDs: public constructors/results; morphism and derived-body
actions with the laws needed for their types; and remaining laws, comparisons
and checked publication. All three share the complete version requirements,
preserving each port's actual admitted domain. A later version extends an earlier
port only where its specification explicitly requires that extension; admitting
more carrier objects does not extend every old port to those objects. The version
scope is the complete collection of these per-port obligations, not their
Cartesian product with all version carriers. In particular, a finite-only port
does not become available on arbitrary infinite sets. A transport C→D may use a
port only when its preconditions hold on every admitted input of C; otherwise
restrict its source to the corresponding declared subcategory. A partial-method
fallback cannot establish whole-source transport. The children form one tightly
coupled commit unit.
A version is complete only when all three children and every cumulative API row
satisfy acceptance on that row's precise admitted domain.
Derived interfaces use the existing normalized computation derivation publication:
the checked Lean body and whole-family proof are the executable source. Exact
ordered slots and registered public computational heads retain their owners;
the common consumer validates public-call closure and grounded availability.
Each address retains its exact tagged reference. A bare head requires unique
authoritative identity or an applicable upstream identity/comparison; unresolved
aliases use the existing exact-reference typed slots, including whole lawful
families where needed. Equal Names/types and provider order cannot choose an
address; an unaddressed ambiguity is rejected before native invocation.
Authority comes from the existing typed publication, not the number of currently
loaded matching Names; adding an alias cannot reinterpret a published call.
Required comparison components are genuine morphism families in their actual
target categories. Publish their exact existing-interface morphism references,
checked bodies and laws while retaining the owning cell; a derived constructor
path is not permission for native execution. A whole higher cell is not relabeled
as a morphism of the base category. The map/release children deliver any missing
component families before a consumer uses them.
A declaration name alone, a new bespoke leaf port or a second body registry does
not complete this obligation.

A child reuses the actual declarations of its listed owners. It does not import
an umbrella task's unrelated domain or scheduler dependencies. For example,
finite topology is independent of schemes; finite actions are independent of
arbitrary presented-group delivery; the selected module/power domains are
independent of a full non-PID splitting or Clifford/differential-graded programme.
Missing mathematical prerequisites are completed at their actual declaration
owner as part of the child's specified closure. Cross-category co-development
named in the map is coordinated at those exact receiving tasks, with their
actual public declarations shared; a mutually required declaration is not turned
into an impossible pair of whole-task completion prerequisites.

All these later CAS-directed tasks follow cas-dsl feature 001 T172. The small
pre-gate closure is owned separately by feature 010; reusing it does not close a
full category version. Each child requires a separately assigned implementer in
lean-categories, independent mathematical source/reuse review and required Lean
checks. The native implementer receives the resulting formal pin and public
declarations; native code and expected native answers do not define their meaning.

Each literal Unit below is one attributable commit. The private unit recipe is
`just test-commit`, applied to its actual staged scope through the existing hook.
The complete version release is that unit's milestone; its private push recipe
is `just test-push` through the actual outgoing-ref hook. These existing recipes
do not replace the task's mathematical acceptance or independent source review.
Commit/push identities and command results are recorded privately in the owning
native run, never as a replacement for delivered declarations. No new checker or
status ledger is introduced.

Every unit below also binds its actual focused Lean acceptance module and three
named assertion groups, with the complete source API rows numbered A01 onward.
These are planned source files/check declarations at the existing Catalogue
semantic-test boundary, not additional mathematical models or a registry of
signatures. Reuse the definitions and proofs at the listed mathematical owners.
At the mathematical statement stage, materialize the exact propositions and
dependent type assertions fixed by those rows in the named module; obtain the
required independent statement acceptance before allocating proof or executable
implementation work. The allocation names that module, its exact fully qualified
proposition/check, the row's complete source hypotheses and the accepted plan pin.
An assertion-group name is not itself a proposition: its members must have the
actual general Lean types fixed by the rows, including universe/domain conditions,
not a constant True, a declaration-existence test or an easier selected example.
The constructor group checks every row's public input telescope and prescribed
object/constructor values; the map group checks its actual law-bearing actions
and full-family derivation equality; the release group checks all remaining
equations, universal properties, naturality, comparisons and separating cases,
then resolves and applies the released exact references. The focused command
executes those checks in Lean. Preserve the complete admitted domain of each port.
These assertions are independent public semantic expectations, not a copy of
implementation internals. The existing commit/push hooks are additional gates.
Run each displayed Lean selector through the existing admitted producer, using
`just test-file <module>` or the already admitted equivalent; it is not permission
to start an unadmitted Lean process. Mathematical proof delivery also retains
independent kernel replay through native Lake's `--paranoid` option at the bound
target, as required by the statement/proof workflow. Any new declaration updates
its existing foundational-definition or corpus-mapping row and All.lean import;
these are the current M9/M11 obligations, not another inventory.

### Unit 60: T060, T061, T062

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.bil_wform@0`.** Domain: Actual variable-value bilinear forms over Q and Z on the selected finite-dimensional/free modules; retain carrier and selected value module (which need not be the scalar ring), form map and actual form-preserving morphisms. Use fam.bil_wform, fun.bil_wform.carrier, obj.bil_wform.formed/integral_form and mor.bil_wform.from_module_maps, together with the actual pairing and carrier/value maps registered in Modules/Bilinear/Valued/Constructions. Co-develop the ordinary module and selected form interfaces.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T002, T003, T006](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T060 Complete every public object/result and constructor of `cat.bil_wform@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T061 Complete the morphisms and derived public-call bodies of `cat.bil_wform@0`.
  Use T060's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T062 Complete all remaining laws, comparisons and checked release of `cat.bil_wform@0`.
  Require T060 and T061. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T039; lean-cas-dsl-leaves 031-bil-wform T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 63: T063, T064, T065

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.bil_wform@1`.** Domain: Extend to the admitted integral root-lattice forms, metric dual and discriminant, actual to_dual and to_discriminant maps, and cokernel with its projection and mediating map. Use obj.bil_wform.metric_dual/discriminant/cokernel, mor.bil_wform.to_metric_dual/to_discriminant/cokernel_projection/cokernel_desc and the declared cokernel port. Include actual selected quotient/subobject and invariant maps, not merely determinant or cardinality. The required dual/nondegeneracy and integral hypotheses come from the formal declarations. Execute the selected formed-cokernel control with both component projections and two distinct factors.

Binding scope for every child: [all version-1 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T062](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T002, T003, T004, T006, T007, T053](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T063 Complete every public object/result and constructor of `cat.bil_wform@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T064 Complete the morphisms and derived public-call bodies of `cat.bil_wform@1`.
  Use T063's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T065 Complete all remaining laws, comparisons and checked release of `cat.bil_wform@1`.
  Require T063 and T064. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilWform.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T074; lean-cas-dsl-leaves 031-bil-wform T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 66: T066, T067, T068

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.bilin_module@0`.** Domain: Selected finite-dimensional rational modules M and W, actual bilinear map M x M -> W and morphisms preserving that fixed W (their images in BilWForm(R) have value map id_W). Execute the independent fixed-value quotient and radical control and reject its one-sided relation before the integral formed quotient consumers. The native lift must work on finite-dimensional rational modules without enumerating their points. Use fam.bilin_module, obj.bilin_module.bilinear_form, fun.bilin_module.forget/fixed_value and actual declared pairing/formed-map interfaces.

Binding scope for every child: [all version-0 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T002, T003, T007, T008](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T066 Complete every public object/result and constructor of `cat.bilin_module@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T067 Complete the morphisms and derived public-call bodies of `cat.bilin_module@0`.
  Use T066's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T068 Complete all remaining laws, comparisons and checked release of `cat.bilin_module@0`.
  Require T066 and T067. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T040; lean-cas-dsl-leaves 032-bilin-module T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 69: T069, T070, T071

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.bilin_module@1`.** Domain: Extend to the full selected change-value/base-change and composed-lift interfaces (fun.bilin_module.change_value/base_change, lift.bilin_module.change_value_restriction and the actual registered lift plans). Retain actual preceding output objects/maps, all dependent scalar/value parameters, comparisons, and nonzero factorization mediators. For the declared rational degenerate-plane workload all 22 bindings and both full lift continuations use their actual outputs; no generic square is replaced by a canonical zero representative. Develop with the corresponding arrow/subobject versions and ordinary exact module maps.

Binding scope for every child: [all version-1 domain clauses and its 13 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`. Assertion members cover A01–A13 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T068](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T002, T003, T007, T008](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T069 Complete every public object/result and constructor of `cat.bilin_module@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T070 Complete the morphisms and derived public-call bodies of `cat.bilin_module@1`.
  Use T069's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T071 Complete all remaining laws, comparisons and checked release of `cat.bilin_module@1`.
  Require T069 and T070. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T075; lean-cas-dsl-leaves 032-bilin-module T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 72: T072, T073, T074

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.bilin_module@2`.** Domain: The #8 formed-module operations for actual integral submodules, including degenerate restrictions, radicals, orthogonal complements, orthogonal sum, scaling and the fixed-value quotient by the supplied totally isotropic relation on its selected perpendicular, including nonsaturated relations. The radical of the restriction may strictly contain the relation. Retain the actual orthogonal inclusion, factor of the relation, quotient projection and compatible-map descent; do not saturate the relation or require primitivity for a formed quotient.

Binding scope for every child: [all version-2 domain clauses and its 15 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`. Assertion members cover A01–A15 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T071](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T002, T003, T004, T007, T008, T053](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T072 Complete every public object/result and constructor of `cat.bilin_module@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T073 Complete the morphisms and derived public-call bodies of `cat.bilin_module@2`.
  Use T072's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T074 Complete all remaining laws, comparisons and checked release of `cat.bilin_module@2`.
  Require T072 and T073. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BilinModule.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T122; lean-cas-dsl-leaves 032-bilin-module T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 75: T075, T076, T077

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_bilin_module@0`.** Domain: Actual arrows between the selected rational formed modules and commutative squares preserving their pairing compatibility. Use the registered arrow constructor and its action along fun.bilin_module.forget and fixed_value. Retain actual carrier maps, fixed value module and endpoints, and the induced square for ordinary-kernel restriction. Execute the fixed-value quotient and rejection controls of BilinModule@0 with the actual selected kernel/quotient comparison and mediator.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T007](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T075 Complete every public object/result and constructor of `cat.arrows_bilin_module@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T076 Complete the morphisms and derived public-call bodies of `cat.arrows_bilin_module@0`.
  Use T075's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T077 Complete all remaining laws, comparisons and checked release of `cat.arrows_bilin_module@0`.
  Require T075 and T076. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T041; lean-cas-dsl-leaves 033-arrows-bilin-module T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 78: T078, T079, T080

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_bilin_module@1`.** Domain: Actual arrow actions for BilinModule@1 change-value/base-change and full composed lifts, with all dependent maps, inverses and compatibility from the previous stage. Use the declared arrow functor actions and the actual selected factorization maps. The full source-comparison and prescribed-stage continuations exercise the same retained maps.

Binding scope for every child: [all version-1 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T077](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T007](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T078 Complete every public object/result and constructor of `cat.arrows_bilin_module@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T079 Complete the morphisms and derived public-call bodies of `cat.arrows_bilin_module@1`.
  Use T078's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T080 Complete all remaining laws, comparisons and checked release of `cat.arrows_bilin_module@1`.
  Require T078 and T079. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T072; lean-cas-dsl-leaves 033-arrows-bilin-module T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 81: T081, T082, T083

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_bilin_module@2`.** Domain: The #8 formed restriction, quotient/orthogonal maps and their actual comparison/lift data, including degenerate subobjects used in cusp reductions. In isotropic-quotient-v2.cas, retain the factor of the given relation through the actual orthogonal inclusion, the fixed-value projection and the compatible-map descent. The two selected quotients need not be isomorphic even when their perpendiculars are.

Binding scope for every child: [all version-2 domain clauses and its 11 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`. Assertion members cover A01–A11 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T080](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T004, T007, T053](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T081 Complete every public object/result and constructor of `cat.arrows_bilin_module@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T082 Complete the morphisms and derived public-call bodies of `cat.arrows_bilin_module@2`.
  Use T081's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T083 Complete all remaining laws, comparisons and checked release of `cat.arrows_bilin_module@2`.
  Require T081 and T082. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T123; lean-cas-dsl-leaves 033-arrows-bilin-module T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 84: T084, T085, T086

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.integral_lattice@0`.** Domain: The selected A_n integral lattice objects (the existing named A_n construction is registered at BilWForm; expose the corresponding integral-lattice object if needed) and registered E8 integral lattice objects on their selected free integer modules and Gram/form data, including rank, actual form and underlying module maps. Use fam.integral_lattice, fun.integral_lattice.forget_form, the actual integral lattice constructors and their selected comparisons. Co-develop BilWForm/BilinModule and ordinary integer module interfaces. Return actual lattice values and maps, not rank alone.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T060, T062](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T004, T006, T007, T034](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T084 Complete every public object/result and constructor of `cat.integral_lattice@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T085 Complete the morphisms and derived public-call bodies of `cat.integral_lattice@0`.
  Use T084's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T086 Complete all remaining laws, comparisons and checked release of `cat.integral_lattice@0`.
  Require T084 and T085. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T042; lean-cas-dsl-leaves 034-integral-lattice T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 87: T087, T088, T089

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.integral_lattice@1`.** Domain: The selected dual/discriminant and quotient continuations through BilWForm@1 and actual formed-module/lattice comparisons. Preserve the supplied form, defining inclusion, ambient and quotient map; compute exact integer elementary divisors and invariants on the actual input. The further finite discriminant and gluing domain is Version 2. The selected negative A₂ control in formed-cokernel-v1.cas uses its actual dual element G⁻¹e₁, quotient projection, value map and pairing. The nonzero value -2/3 mod ℤ differs from +2/3 mod ℤ.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T086](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T060, T062](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T004, T006, T007, T034, T053](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T087 Complete every public object/result and constructor of `cat.integral_lattice@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T088 Complete the morphisms and derived public-call bodies of `cat.integral_lattice@1`.
  Use T087's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T089 Complete all remaining laws, comparisons and checked release of `cat.integral_lattice@1`.
  Require T087 and T088. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T084; lean-cas-dsl-leaves 034-integral-lattice T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 90: T090, T091, T092

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.integral_lattice@2`.** Domain: Research consumers, after the baseline. Recover #8, using the original lattice spec and numbered fixtures, not a finite-definite-only surrogate. The stated gluing, isometry, discriminant and submodule operations serve the actual U(3), swap, Dawes complement/glue and Sterk cusp requirements. Retain the 75 invariant-lattice and 128 definite-class requirements with their actual root and glue inclusions. A lattice reduction of a primitive totally isotropic submodule P↪L uses the literal fixed-value quotient P^⊥/P with its actual perpendicular, relation factor and projection, then the finite-free nondegenerate lattice refinement.

Binding scope for every child: [all version-2 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T089](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T060, T062](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T004, T006, T007, T010, T023, T027, T033, T034, T040, T043, T044, T053, T054, T055, T056, T058, T059](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T090 Complete every public object/result and constructor of `cat.integral_lattice@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T091 Complete the morphisms and derived public-call bodies of `cat.integral_lattice@2`.
  Use T090's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T092 Complete all remaining laws, comparisons and checked release of `cat.integral_lattice@2`.
  Require T090 and T091. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T115; lean-cas-dsl-leaves 034-integral-lattice T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 93: T093, T094, T095

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_bilin_module@0`.** Domain: Modules/Bilinear/Valued/Kernels: actual formed-module subobject with selected inclusion, underlying module subobject and restricted form, fun.subobjects_bilin_module.domain and inclusion. Develop with actual BilinModule and arrow/lift interfaces using ordinary kernel/image foundations. Retain defining maps and witnesses.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T007](../003-arithmetic-lattice-foundations/tasks.md).

- [ ] T093 Complete every public object/result and constructor of `cat.subobjects_bilin_module@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T094 Complete the morphisms and derived public-call bodies of `cat.subobjects_bilin_module@0`.
  Use T093's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T095 Complete all remaining laws, comparisons and checked release of `cat.subobjects_bilin_module@0`.
  Require T093 and T094. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T066; lean-cas-dsl-leaves 050-subobjects-bilin-module T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 96: T096, T097, T098

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_bilin_module@1`.** Domain: Extend the selected formed subobjects to the actual successive change-value and restriction lifts of BilinModule@1. Retain every selected inclusion, ambient, pairing and underlying module map through the full prescribed continuations.

Binding scope for every child: [all version-1 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T095](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T007](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T096 Complete every public object/result and constructor of `cat.subobjects_bilin_module@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T097 Complete the morphisms and derived public-call bodies of `cat.subobjects_bilin_module@1`.
  Use T096's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T098 Complete all remaining laws, comparisons and checked release of `cat.subobjects_bilin_module@1`.
  Require T096 and T097. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T092; lean-cas-dsl-leaves 050-subobjects-bilin-module T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 99: T099, T100, T101

Paths: LeanCategories/Lattices/**, LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/003-arithmetic-lattice-foundations/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_bilin_module@2`.** Domain: The #8 actual restricted forms, including degenerate isotropic lines, invariant sublattice and orthogonal complement, and their induced quotient and comparison maps. Use the underlying module inclusion and the selected form. In isotropic-quotient-v2.cas the perpendicular of ℤe and of 2ℤe is the same submodule of U(2)⊥⟨2⟩, but the actual relation inclusions through it differ. Retain each supplied relation, its mono factor and the fixed-value quotient; no saturation as a side effect of computing the orthogonal kernel.

Binding scope for every child: [all version-2 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [003 T098](../003-arithmetic-lattice-foundations/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T052](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T001, T003, T004, T007, T053](../003-arithmetic-lattice-foundations/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T099 Complete every public object/result and constructor of `cat.subobjects_bilin_module@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T100 Complete the morphisms and derived public-call bodies of `cat.subobjects_bilin_module@2`.
  Use T099's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T101 Complete all remaining laws, comparisons and checked release of `cat.subobjects_bilin_module@2`.
  Require T099 and T100. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T126; lean-cas-dsl-leaves 050-subobjects-bilin-module T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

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
