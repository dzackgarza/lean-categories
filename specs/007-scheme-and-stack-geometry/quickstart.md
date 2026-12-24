# Quickstart: validate scheme and stack geometry

Run from the repository root. Each `just test-file` command takes one repository-relative file, ends
with exit code 0 and prints no warning.

## 1. Universal properties (US1)

```sh
just test-file LeanCategories/AlgebraicGeometry/BlowupTests.lean
just test-file LeanCategories/AlgebraicGeometry/CoversTests.lean
just test-file LeanCategories/AlgebraicGeometry/FiniteQuotientTests.lean
just test-file LeanCategories/Schemes/MinimalResolutionTests.lean
```

The universal property of the blowup is applied to $\mathbb A^2_k$ at the origin; the identity of
$\mathbb A^2_k$ has no factorization through it.

## 2. Stack conditions (US2, US3, US4)

```sh
just test-file LeanCategories/AlgebraicGeometry/Stacks/QuotientTests.lean
just test-file LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean
just test-file LeanCategories/AlgebraicGeometry/Stacks/StableCurvesTests.lean
```

The stack conditions of $BG$, $[X/G]$, the KSBA fibred category and $\overline{\mathcal M}_{g,n}$ are
theorems; `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound`.

## 3. Invalid placements

```sh
just test-file LeanCategories/AlgebraicGeometry/Pairs/StableTests.lean
just test-file LeanCategories/AlgebraicGeometry/Pairs/LogPairTests.lean
just test-file LeanCategories/AlgebraicGeometry/Stacks/ModuliTests.lean
```

A pair that is not slc is not stable, a pair whose $K_X + \Delta$ is not $\mathbb Q$-Cartier is not a
log pair, and $BG$ for a finite group $G \ne 1$ has no fine moduli scheme.

## 4. The whole library

`just test-push` and `just test-ci` pass.
