# Research: decisions of manifolds, Hodge theory and period constructions

Each decision settles a choice that #40 lists as unresolved, or a point of #9 and #109, and names
its source.

## D1. The requirement is definitional; position in the work order

**Decision**: Every object has its objects, morphisms and at least one proved theorem. Torelli
theorems, surjectivity and extension of period maps, the finite generation of the ring of
modular forms, Cartan's theorem that $\Gamma\backslash\Omega_T$ is a normal complex space and the
semitoroidal comparison of arXiv:2312.03638 Thm. 1.1 are not requirements, are not stated, and
no axiom stands for them. The feature is a consumer intake of the research programme (stages 1
and 3) under constitution M9 and runs in the repository-wide definition-first Spec Kit order; a declaration that a task needs and that a task of another feature owns (a pending corpus unit of 002, an owner row of 003) is done first, at once, by that owning task, which keeps its place and ID.

**Source**: #1, north star (decision record 2, R1); #40, rules; constitution M9, M11; 002 research
D9. **Supersedes**: the comment of 2026-09-04 on #40 that made a corpus-version amendment a
prerequisite.

## D2. Manifolds and the truncation of the period domain

**Decision**: Complex manifolds are Mathlib `IsManifold 𝓘(ℂ, E) ⊤ M` in the categories of 002
T124. $\Omega_T$ is the set-level domain of 003 T037 with its complex-manifold structure as an
open subset of the smooth quadric; the space of oriented positive-definite real 2-planes in
$T_{\mathbb R}$ is a comparison theorem.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 61.3; #40, Mathlib reuse comment; #1,
coordinator default 5 of the touchstone audit (set-level core, analytic layer here).

## D3. The quotient object

**Decision**: The quotient of $\Omega_T$ by an arithmetic $\Gamma \subseteq O(T)$ is the quotient
stack $[\Omega_T/\Gamma]$ on the site of complex analytic spaces of 002 T125. $\Gamma$ may exchange the
two components; then $[\Omega_T/\Gamma] \simeq [\Omega^+/(\Gamma \cap O^+(T))]$. This case occurs for
the Coble target: the reflection in a vector of norm $2$ exchanges the components. The coarse quotient
is the locally ringed space of $\Gamma$-invariant holomorphic functions on the orbit space.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 34.4, 61.4; #1, foundations-compliance
record (the quotient stack is primary); #40, unresolved choices.

## D4. Hodge data and polarization

**Decision**: A polarized variation of Hodge structure of weight $n$ on a complex manifold $B$ is a
local system $\mathbb V_{\mathbb Z}$ of finitely generated free abelian groups, a holomorphic
decreasing filtration $\mathcal F^\bullet$ of $\mathbb V \otimes \mathcal O_B$ satisfying Griffiths
transversality $\nabla \mathcal F^p \subseteq \mathcal F^{p-1} \otimes \Omega^1_B$, fibrewise a pure
Hodge structure, and a flat polarization. Type-IV period domains use positive isotropic lines for
the intersection form (003 D22). With the convention $i^{p-q}\psi(x, \bar x) > 0$ for $x \ne 0$ of type
$(p,q)$ the polarization is therefore $\psi = -(\,,)$: at type $(2,0)$ one has $i^2 = -1$ and
$(\omega, \bar\omega) > 0$, and at type $(1,1)$ the form is negative definite. The source is
Carlson–Müller-Stach–Peters, *Period Mappings and Period Domains*, chapters 1 and 4.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 61.1, 61.2; 003 research D22; #40, Hodge
branch; constitution M2.

## D5. The period construction and markings

**Decision**: The period construction is a morphism of analytic stacks from the moduli stack of
the family to $[\Omega_T/\Gamma]$, induced by the Hodge filtration; $\Gamma$ is the image of the
monodromy representation in $O(T)$, or a larger arithmetic group. For a marked family (a trivialization of the local system by
$T$) the target is $\Omega_T$. The worked example is the morphism from a base into the monodromy
quotient of a period domain. arXiv:1607.05984 (Di Natale and Holstein, *The global derived period
map*) constructs it for derived stacks; this feature declares the classical truncation
$B \to [\Omega_T/\Gamma]$ only.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 61.5; #40, unresolved choices (marked or
unmarked, quotient level, categorical level) and its cited example.

## D6. The Coble target

**Decision**: $T_{\mathrm{Co}} = U(2) \perp E_8(2) \perp \langle 2 \rangle$ with $E_8$ negative
definite, and $\Gamma_{\mathrm{Co}} = O(T_{\mathrm{Co}})$. The source is Dolgachev and Kondō,
arXiv:1201.6093 (Izv. Math. 77:3, 2013), §3, equations (3.6) and (3.7). Its Prop. 3.2 is not proved
by its cited argument and is not used. The repository already declares the lattice as `cobleLattice`
with `cobleFiniteLattice_integralSignature`, and the group as `cobleGammaCo` with
`cobleGammaCo_eq_top`; task T008 adds the determinant, the discriminant group and the comparison with
$I_{2,9}(2)$. The derivation below is an independent check of the value from the geometry of a Coble
surface with one boundary curve.

Derivation. Let $S$ be the surface of 007 research D8, $\operatorname{Pic}(S) \cong I_{1,10}$, and let
$q : X \to S$ be the double cover branched along $C \in |{-2K_S}|$; $X$ is a K3 surface. The
invariant lattice is $q^*\operatorname{Pic}(S) \cong I_{1,10}(2)$. It contains the class of the
ramification curve $\tilde C$, because $2\tilde C = q^*C = -2q^*K_S$ and $H^2(X, \mathbb Z)$ is
torsion free. The lattice $T_{\mathrm{Co}}$ is its orthogonal complement in the unimodular lattice
$H^2(X, \mathbb Z)$ of signature $(3,19)$.

Consistency of the value, computed exactly:

| Invariant | $T_{\mathrm{Co}}$ | Invariant lattice $I_{1,10}(2)$ | Condition |
| --- | --- | --- | --- |
| rank | $2 + 8 + 1 = 11$ | $11$ | sum $22$ |
| signature | $(1,1) + (0,8) + (1,0) = (2,9)$ | $(1,10)$ | sum $(3,19)$ |
| determinant | $(-4) \cdot 2^8 \cdot 2 = -2^{11}$ | $2^{11}$ | equal absolute values |
| discriminant group | $(\mathbb Z/2)^{11}$ | $(\mathbb Z/2)^{11}$ | isomorphic |
| signature mod $8$ | $-7 \equiv 1$ | $-9 \equiv -1$ | opposite, as for forms $q$ and $-q$ |

The scaled lattice $T_{\mathrm{Co}}(\tfrac12) = U \perp E_8 \perp \langle 1 \rangle$ is odd and
unimodular of signature $(2,9)$, hence isomorphic to $I_{2,9}$, so
$T_{\mathrm{Co}} \cong I_{2,9}(2)$ and $O(T_{\mathrm{Co}}) = O(I_{2,9})$. For the
$2$-elementary invariant lattice with $r = a = 11$ the fixed curve of the involution has genus
$(22 - r - a)/2 = 0$ and $(r - a)/2 = 0$ further rational components, which is the single curve
$\tilde C$. The same lattice is the orthogonal complement of $\delta = e - f$, $\delta^2 = -2$, in
$U \perp U(2) \perp E_8(2)$. The dimension of the period domain is $11 - 2 = 9$. The reflection in
the generator of $\langle 2 \rangle$ lies in $O(T_{\mathrm{Co}})$ and exchanges the components of
$\Omega_{T_{\mathrm{Co}}}$, so the target is $[\Omega^+/O^+(T_{\mathrm{Co}})]$ up to equivalence.
An even unimodular lattice scaled by $2$ is not a possible value: signature $(2,9)$ admits no even
unimodular lattice.

**Source**: #40, issue question (stage 1); #1, list of ambiguities (the Dolgachev–Kondō precedent);
constitution M2.

## D7. The Baily–Borel compactification

**Decision**: The rational boundary components of a Type-IV quotient are the $\Gamma$-orbits of
primitive isotropic lines ($0$-dimensional cusps) and planes ($1$-dimensional cusps), ordered by
inclusion. The Baily–Borel compactification is the Proj of the graded ring of $\Gamma$-modular forms
on $\Omega_T$; its projectivity is the theorem of Baily–Borel and is not a requirement.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 62.1 ([@LZ16, §3.1]); #40, scavenged targets.

## D8. Semifans and semitoroidal compactifications

**Decision**: The axiom list of a semifan and the semitoroidal compactification are those of
Looijenga, *Compactifications defined by arrangements II* (arXiv:math/0201218v2), which feature 002
T117 (#162) already formalizes for the semifan arrangement; this feature consumes T117's owner and
states the compactification. The axioms are those of its §6. The cones of a semifan need not be
polyhedral.

**Source**: [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 58.5, Rem. 62.7, Rem. 65.6; #9, settled
semitoroidal rulings; 002 T117.

## D9. Lattices from surfaces and their examples

**Decision**: $H^2(X, \mathbb Z)$ is the cohomology of $X(\mathbb C)$ with the analytic topology. The
declaration `SchemeIntegralH2Data` of `Topology/NeronSeveriCohomologyData.lean` uses the Zariski
space of the scheme, whose singular cohomology vanishes in positive degrees when the scheme is
irreducible; task T538 corrects it. $H^2(X, \mathbb Z)/\mathrm{torsion}$ carries the cup product; $\operatorname{NS}(X)$ is
the image of $\operatorname{Pic}(X)$ under the first Chern class, with the intersection form of
002 T049; the transcendental lattice is $\operatorname{NS}(X)^\perp$, of signature
$(2p_g, h^{1,1} - \rho)$ by the Hodge index theorem. The examples are
$\mathbb P^1 \times \mathbb P^1$ ($U$, with the factor swap acting by exchanging the two isotropic
generators) and the blowup of $\mathbb P^2$ at $k$ points ($I_{1,k}$, odd). The Mordell–Weil
lattice uses Shioda's height pairing (Shioda, *On the Mordell–Weil lattices*, Comment. Math. Univ. St. Pauli 39 (1990), 211–240), with the
rational elliptic surface whose fibres are irreducible: $\operatorname{NS}(X) = I_{1,9}$, the trivial
lattice spanned by the zero section $O$ and a fibre $F$ has Gram matrix
$\begin{pmatrix} -1 & 1 \\ 1 & 0 \end{pmatrix}$, its orthogonal complement is $E_8$ (negative
definite, Conv. 64.9), and the Mordell–Weil lattice is $E_8(-1)$.

**Source**: #109, targets and the geometry-to-lattice contract; FOUNDATIONS Conv. 64.9; constitution
M2.
