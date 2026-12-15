# Research: Catalogue inputs for the computer-algebra roadmap

Each entry gives the decision, the reason from the mathematics and the sources, and the
alternative that the reason excludes. Evidence of the present state is in the issues #182 to #200
(read at `main` `443fba9`), #201 to #211 (read at `f009120`) and #212 to #225 (read at `fc549ba`).

## D1 (#193): owners of the arithmetic operations

- **Decision**: `·` at `cat.magmas`; `+` at `cat.additive_magmas`; `1` and $x^k$ at
  `cat.monoids`; `0` at `cat.additive_monoids`; inverse at `cat.groups`; negation and
  subtraction at `cat.additive_groups`. Every other row is a `refines` restriction.
  $\mathbf{AddGrp} \to \mathbf{Grp}$ is not structural.
- **Reason**: a magma is $\operatorname{Op}_2(\mathbf{Set})$ and each later stage adds structure
  (`FOUNDATIONS.md` Def. 12.1-12.3). The unit first exists in the registered tower at monoids;
  Mathlib has no bundled category of unital magmas. A structural functor sends an object to its
  underlying object (`Reg/Entry.lean`, `FunctorEntry.structural`); $\mathbf{AddGrp} \to
  \mathbf{Grp}$ renames the operation, so on it `·` would denote `+`.
- **Excluded**: separate unrestricted rows at monoids, semirings and rings (three owners of `·`).

## D2 (#200): the cycle through subobjects

- **Decision**: one invertible cell $\mathrm{dom} \circ \mathrm{whole} \cong 1$ with identity
  components; a validator rule that every structural cycle has a cell to the identity.
- **Reason**: every route from a set to `Sets` through `Subobjects(Sets)` is $(\mathrm{dom} \circ
  \mathrm{whole})^n$, which the one cell identifies with $1$. The reverse composite is not the
  identity: $\emptyset \subseteq \{0\}$ goes to $\emptyset \subseteq \emptyset$.

## D3 (#185, #190): references to existing rows

- **Decision**: `ComputationRef.application (object)` and `ComputationRef.binder (binder)`, each
  resolving to the field of the existing row.
- **Reason**: constitution M7 keeps one field per meaning. A second morphism row would copy the
  declaration that `ObjectEntry.application` and `BinderEntry.operation` hold.

## D4 (#183): which written elements carry evidence

- **Decision**: a numeral carries no evidence; an admission into a domain does. The position
  $k$ of $\operatorname{Fin} n$ is an admission with evidence $k < n$ (D24); ring numerals carry
  none.
- **Reason**: the numeral $k$ of $\mathbb{Z}/n$ is the image of $k$ under $\mathbb{Z} \to
  \mathbb{Z}/n$, total (Mathlib `ZMod.natCast_self`); `finPoint (n k) (h : k < n)`
  (`Sem/Foundation/Morphisms.lean:30`) is an element of a subobject of $\mathbb N$. Audit
  LC-183-F01.
- **Procedures**: decision procedures of this library (`meta` procedures, LC-18): $<$ on
  $\mathbb{N}$ by `Nat.decLt`; totality and distinct arguments of a graph literal by decidable
  quantification over a `Fintype` domain; closing of a literal statement by `DecidableEq` of the
  literal type. A procedure that fails leaves the instance unsettled.

## D5 (#191): power-object maps

- **Decision**: five morphism rows for membership, extent inclusion, image, inverse image and
  arbitrary-stage transpose. The existing `pow.sets` references these rows and the checked
  direct/preimage adjunction; the extent carrier remains the existing subtype. No second registry.
- **Reason**: Mac Lane–Moerdijk IV.1 defines the power object by the natural bijection at every
  stage; the global form is its case $S=1$. Direct-image membership reflection fails for a
  noninjective constant map; use inverse image for the membership law. Preserve the existing
  covariant `fun.sets.power_set`. Reuse the pinned Mathlib `Set.preimage`, `Set.image_subset_iff`,
  `Set.image_univ`, `Set.rangeFactorization` and `Set.rangeFactorization_eq` and the existing
  selected-subobjects section. Source search and comparative UniMath power-object precedent:
  [T012 evidence](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7452166072).
  Exact types and acceptance: FR-005, T013.

## D6 (#186, #194): the generating levels of numerals

- **Decision**: `0` at additive monoids; $k \in \mathbb{N}$ at the coslice
  $\mathbb{N}/\mathbf{AddMon}$; semiring and ring numerals are restrictions.
- **Reason**: LC-15 makes a numeral the image under a universal map. The zero monoid is initial
  in $\mathbf{AddMon}$ and gives only $0$. An object of $\mathbb{N}/\mathbf{AddMon}$ is an additive
  monoid with a chosen element (the image of $1$), and $\mathbb{N}$ is initial there; Mathlib
  `AddMonoidWithOne` with `Nat.cast` is the same structure. The coslice uses the registered
  constructor `ctor.coslice`, so no new kind of category is needed.
- **Excluded**: numerals at semirings as the owner (the structure that generates them is smaller).

## D7 (#184): one authority for written names

- **Decision**: `name` stays the function-call form; an optional structured `notation` carries
  only the other forms; the index is projected from the rows.
- **Reason**: audit LC-184-F01 shows that `name` already holds `abs`, `sqrt`, `derivative`.

## D8 (#198): Spec needs the opposite category

- **Decision**: register `ctor.opposite`; Spec is a functor on `opposite(cat.commutative_rings)`.
- **Reason**: `Catalogue/Syntax.lean` has no opposite expression (its constructors are atom,
  construct, familyApp, familyTotal, classifierTotal, refine, opaque); Spec is contravariant
  (Hartshorne II.2; Mathlib `Scheme.Spec : CommRingCatᵒᵖ ⥤ Scheme`). A constructor fits the
  existing `construct` expression.

## D9 (#188): reading rules carry their data

- **Decision**: a reading rule has typed source, typed target, the selected map, and an
  identification theorem. The whole-subset reading requires a declared inclusion.
- **Reason**: audit LC-188-F01: the images of $i_0, i_1 : 1 \to \{0, 1\}$ differ, so $X$ and $Y$
  alone do not fix the subset.

## D10 (#192): the parameter is a morphism of `ModuleCat R`

- **Decision**: `f : W ⟶ W'` in `ModuleCat R`, through $\mathbf{CRing} \to \mathbf{Ring}$.
- **Reason**: `FOUNDATIONS.md` Def. 15.5 states change of values on module morphisms; the
  admission `admitLinear` exists for these homs (`Sem/Modules/LinearMaps.lean`).

## D11 (#187): names of shape objects

- **Decision**: Mathlib's constructor names; $0, \dots, n-1$ for `Fin n`.
- **Reason**: the shapes are Mathlib inductive types; their constructor names are their
  mathematical labels, and a declared name removes the dependence on constructor order.

## D12 (#197): property and structure classifiers

- **Decision**: a refinement declaration only for property classifiers; a validator refuses one
  for a structure classifier.
- **Reason**: for a property the fibre is a subsingleton and $\tilde{X} = \langle X, h \rangle$ is
  unique up to unique isomorphism (`ObjectProperty.FullSubcategory`); for a structure the fibre
  has many points and an existence proof selects none (`FOUNDATIONS.md` Def. 46.3).

## D13 (#196): constructor roles

- **Decision**: a `ConstructorRole` per constructor with its universal data; the core inclusion,
  the slice forget and the coslice forget are structural; $\mathrm{dom}$, $\mathrm{cod}$, the
  projection of elements and evaluation are not.
- **Reason**: a structural functor sends an object to its underlying object. A core object and a
  slice or coslice object have an underlying object of $C$; an arrow has two ends and no
  underlying object; the projection of a category of elements is a fibration projection, which
  `FunctorEntry.structural` excludes.

## D14 (#182): result kinds

- **Decision**: every operation row states `fixed` or `choice`. The `fixed` example with
  `Classical.choice` is `fun.modules.rank`.
- **Reason**: `Module.rank` is a supremum of cardinals of linearly independent families, a
  prescribed value whose definition depends on `Classical.choice`. The task confirms the axiom
  dependence with `#print axioms` in its test module. Generators and bases are fibres
  (`FOUNDATIONS.md` Def. 73.2-73.6, Def. 46.3).

## D15 (#199): subtraction of ℕ

- **Decision**: $a - b$ on $\mathbb{N}$ is declared on the domain $b \le a$ with an admission.
- **Reason**: LC-14 forbids the truncated subtraction (`Nat.sub` is total by truncation).

## D16 (#195): unbounded semilattices and names

- **Decision**: categories of join- and meet-semilattices without bounds in `ForMathlib`, after
  the search; ids `cat.preorders`, `cat.join_semilattices`, `cat.meet_semilattices`,
  `cat.order_lattices`, `cat.bounded_order_lattices`; keep `cat.partial_orders` and
  `cat.linear_orders`; delete `cat.partially_ordered_sets` and `cat.totally_ordered_sets`.
- **Reason**: $(\mathbb{Z}, \max)$ has no bottom, so Mathlib `SemilatSupCat` (with $\bot$) does
  not contain it. Mathlib `Lat` is already unbounded. The prefix `order_` keeps "lattice" for the
  form lattices of this library. The pair `cat.partial_orders`, `cat.linear_orders` has the
  structural functors, the relations and the named orders (#195).

## D17 (#204): the inclusion of a refinement is derived

- **Decision**: `SemanticState.structuralEdges` derives the edge $\mathrm{refine}(B, c) \to B$ from
  each category row with a `refine` expression, as it derives the forget of a classifier total;
  a functor row equal to it is refused.
- **Reason**: a refinement is a full subcategory of its base (objects of $B$ with evidence for
  $c$), so its inclusion is determined by the expression. One rule covers the seven refinements
  and every later one.
- **Excluded**: one functor row for each refinement, which states again what the expression says.

## D18 (#202): schemes reach sets through topological spaces

- **Decision**: register the category of topological spaces (Mathlib `TopCat`) with its structural
  forget, and $\mathbf{Sch} \to \mathbf{Top}$ as a structural row.
- **Reason**: the underlying set of a scheme is the set of points of its underlying space; a
  structural row is immediate, so the composite is not one row.
- **Excluded**: one row $\mathbf{Sch} \to \mathbf{Set}$, which hides the topological space that a
  later operation on schemes reads.

## D19 (#207): modules over commutative rings as modules over rings

- **Decision**: one structural row from `cat.modules_over_rings_ext` to `cat.modules_total` over
  $\mathbf{CRing} \to \mathbf{Ring}$, acting on maps by the transpose of the
  extension-restriction adjunction.
- **Reason**: the two Grothendieck constructions have the same objects over a commutative ring,
  and the adjunction $S \otimes_R - \dashv f^{*}$ identifies their maps; the functor keeps the
  underlying module.
- **Excluded**: a second registration of modules over commutative rings with restriction of
  scalars, which would give one object two categories with no comparison.

## D20 (#201, #208, #209, #210): forgetful functors that Lean already declares

- **Decision**: register the existing declarations `crystalsToSets`, `CuspObject.lattice`,
  `definiteForget`, `indefiniteForget` and the three full-subcategory inclusions as structural rows;
  `cat.crystals` becomes a category that is not opaque.
- **Reason**: each declaration sends an object to its underlying object; only the registry row is
  missing.
- **Excluded**: new declarations for these functors.

## D21 (#215): radical, multiset and explicitly selected branch

The historical exact computation selected the principal complex power
$z^{1/2}$ with $\arg z\in(-\pi,\pi]$ (and zero separately); hence for
$-4$ it returned $2i$. That example is preserved as an explicitly
selected principal-branch computation, not as the default interpretation.
The owner requirement in [cas-dsl#28](https://github.com/dzackgarza/cas-dsl/issues/28#issuecomment-7709955782)
and the recovered evidence there require the distinct interfaces fixed by
[A58](../010-public-api-functorial-transport/api-obligations.md#001-sets-a58); the
earlier notebook recorded a selected branch, not a multiset default.

Mathlib's `NNReal.sqrt` is the inverse order isomorphism to squaring,
with `NNReal.sq_sqrt` and `NNReal.sqrt_sq`. Its coercion to `Real.sqrt`
is `Real.coe_sqrt`, which justifies the nonnegative restriction, not the
totalized function's admission on all reals. The latter remains a separate
continuous map. `Complex.cpow_ofNat_inv_pow` proves the square equation for
the explicit principal power, and the branch predicate is checked using
`Complex.cpow_def_of_ne_zero`, `Complex.log_re`, `Complex.log_im`,
`Complex.exp_re`, `Complex.exp_im`, the `arg` range `(-π, π]` and the
real trigonometric sign lemmas. The complex multiset comes
from `Polynomial.roots` of `X²−C z`; factoring by any actual square root
`w` gives `(X−C w)(X−C(-w))`, so `Polynomial.roots_mul` and
`roots_X_sub_C` give the two roots including multiplicity two at zero.

The recovered root multiplicity domain is independent of the domain
hypothesis of Polynomial.roots: Polynomial.le_rootMultiplicity_iff
and Polynomial.rootMultiplicity_pos apply to a nonzero polynomial
over a commutative ring. The finite-support multiset is the sum over
the finite root support of the replicated points. Equality of counts
with Polynomial.count_roots proves the comparison on an integral
domain. See [A44](../010-public-api-functorial-transport/api-obligations.md#001-sets-a44).
For finite non-domain rings, e.g. ℤ/8, the same multiplicity statement
is not bounded by the number of distinct roots of a polynomial over a field.
No claim of an enumeration on arbitrary infinite coefficient rings is made.

## D22 (#213): the factorization uses the normalized factors

- **Decision**: the factorization of $a \neq 0$ in a unique factorization domain with a
  normalization is the unit $u$ and the multiset `normalizedFactors a`, with $a = u \cdot \prod$.
- **Reason**: irreducible factors are unique only up to units; the normalization chooses one
  representative of each class (on $\mathbb{Z}$, $|x|$), so the multiset is a function of $a$ and
  the unit is determined. This is the form of the polynomial factorization row
  `mor.sets.polynomial_factorization` (a unit and a multiset of factors).
- **Excluded**: a multiset of irreducible factors with no normalization, which is defined only up to
  units and so is no function of $a$.

## D23 (#217): a linear map from a formula is a function with its linearity proof

- **Decision**: the row takes a function $R^n \to R^m$ given by the formula and a proof of
  `IsLinearMap`, and gives the `LinearMap`; a procedure proves linearity for a formula linear in its
  binders, and refutes it otherwise or leaves it unsettled.
- **Reason**: linearity is a property of the function, not of its written form; M5 asks for domain
  evidence, and `IsLinearMap` is that evidence. The matrix rows (`mor.modules.matrix_linear_map`)
  stay the owners of a map given by a matrix; `LinearMap.toMatrix'` relates the two.
- **Excluded**: reading a formula into a matrix by its syntax, which is a second source of meaning
  for the same map (M7).

## D24 (FR-004, FR-051): the position of `Fin n` is an admission, not a numeral

- **Decision**: `obj.sets.fin` carries the inclusion $\operatorname{Fin} n \hookrightarrow
  \mathbb N$ (`Fin.val`), the admission `finPoint n k h` and the evidence procedure for $k < n$
  (`ObjectEntry.inclusion`, `.admission`, `.evidence`). The numeral row `num.sets.fin` is deleted.
  The numeral kind names only images of the map out of an initial object; the clause of the
  `NumeralEntry` docstring that calls the points of `Fin n` numerals is deleted.
- **Reason**: LC-15 gives an object numerals only through the unique map out of the initial
  object of its category, and $\operatorname{Fin} n$ in $\mathbf{Set}$ has none; LC-14 forms an
  element of a domain by its admission with evidence. The schema already holds the three fields.
- **Excluded**: widening the numeral kind to named points with evidence, which would give
  `Fin n` a meaning of numerals that LC-15 denies it.
- **Source**: COMPLAINTS.md, "Catalogue review of bd31fe3", item 2; `CONTRIBUTING.md` LC-14,
  LC-15; `Reg/Entry.lean`, `ObjectEntry`.

## D25 (FR-051): constructions generic in the category

- **Decision**: $\operatorname{Aut} : \operatorname{Core}(\mathcal C) \to \mathbf{Grp}$ and
  $\operatorname{Stab}_U : \operatorname{Core}(\int U) \to \operatorname{Sub}(\mathbf{Grp})$ are
  registered once as constructions with a category parameter (a `ConstructionEntry` whose
  parameter kind is a category), with a method shape that resolves at the receiver's own category
  and is never pulled back along a structural functor. The per-category functor rows of
  `Sem/Algebra/Automorphisms.lean` become applications of the one construction.
- **Reason**: for a group $G$, $\operatorname{Aut}_{\mathbf{Grp}}(G) \neq \operatorname{Aut}_{\mathbf{Set}}(UG)$,
  and $O(L) \neq GL(L)$ for a lattice; inheritance along a structural functor changes the
  construction. [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 2.4 defines the automorphism object for
  every category.
- **Source**: COMPLAINTS.md, "Non-inherited constructions (`Aut`, `Stab`) have no method
  presentation"; [FOUNDATIONS.md](../../FOUNDATIONS.md) Def. 2.4, 2.5.

## D26 (FR-051): an object row identified with a functor value

- **Decision**: `obj.sets.units` cites, in `ObjectEntry.functorPresentation`, the identification
  `Automorphisms.units_underlying` of $M^\times$ with the underlying set of
  $(-)^\times(M)$ along `fun.monoids.units`; `mor.sets.units_inverse` cites `units_inverse` as its
  comparison with group inversion. Where `ObjectFunctorPresentation` does not admit a value under a
  composite $U \circ F$, the field is extended to it; no second field is added.
- **Source**: COMPLAINTS.md, "An object row cannot be identified with a functor value (`Units` and
  `(−)ˣ`)"; constitution M7.

## D27 (FR-051): the scope of the totality gate

- **Decision**: `Reg/Totality.lean` keeps its check of this repository's definitions and adds a
  registered table of Mathlib functions that totalize off their domain, seeded with
  `Polynomial.roots` (at $0$), `UniqueFactorizationMonoid.normalizedFactors` (at $0$),
  `Nat.primeFactors` (at $0$), `Nat.factorization` (at $0$), `Matrix.rank` (over the zero ring) and
  `taylorCoeffWithin` (its field inverse). A row whose declaration unfolds to a function of the
  table on a domain wider than its domain is refused. Every review that finds a further one adds it
  to the table. The gate's docstring states what it does not check; reviewers check the rest
  (constitution M10).
- **Source**: COMPLAINTS.md, "Catalogue review of bd31fe3", item 3; `CONTRIBUTING.md` LC-14;
  constitution M5, M7.

## D28 (FR-049): the evidence procedures added

- **Decision**: primes by a Pratt certificate (factor $p - 1$, a witness $a$, Mathlib
  `lucas_primality`, powers by `Nat.pow_mod`); units by the characterizations of Mathlib
  (`Polynomial.isUnit_iff_coeff_isUnit_isNilpotent`, `Prod.isUnit_iff`, `Pi.isUnit_iff`, the norm
  of $\mathbb Z[i]$, `Matrix.isUnit_iff_isUnit_det` after transposes, products and diagonals);
  real nonzero values by certified interval bounds after the search of constitution M8 for an
  existing interval procedure; polynomial expressions by `polynomial_nf` and by the leading
  coefficient outside $\ker f$ (`Polynomial.degree_map_eq_of_leadingCoeff_ne_zero`); piecewise
  continuity by the pasting lemma `Continuous.if_le` and removable quotients by their extension,
  with $\log$, $\sqrt{\ }$ and $\arctan$ added to the registered class on their domains.
- **Source**: COMPLAINTS.md, "Membership evidence (LC-18)", items 1–5.

## D29 (FR-047 to FR-052): position in the task list

- **Decision**: the import of the two test modules (FR-052) is in Phase 1, because a test module
  outside the build is no evidence for any later task. The other COMPLAINTS.md items have no
  kernel upstream task; their phases follow the scaffolding phases and precede the milestone.
- **Source**: constitution E2, M3; the execution-order rule of [tasks.md](tasks.md).
