# Quickstart: validate manifolds, Hodge theory and period constructions

Run from the repository root. Each `just test-file` command takes one repository-relative file, ends
with exit code 0 and prints no warning.

## 1. The period domain and its quotient (US1)

```sh
just test-file LeanCategories/Geometry/TypeIVDomainTests.lean
just test-file LeanCategories/Analytic/ArithmeticQuotientTests.lean
```

For $T = U \perp U$ a component of $\Omega_T$ is biholomorphic to $\mathbb H \times \mathbb H$; a
stabilizer survives in the stack and is lost in the coarse quotient.

## 2. The period map (US2)

```sh
just test-file LeanCategories/Geometry/PeriodMapTests.lean
just test-file LeanCategories/Lattices/Valued/CoblePeriodTargetTests.lean
```

The period map of a pulled-back variation is isomorphic to the composite with the base map. The
Coble target has dimension $9$.

## 3. Compactifications and degenerations (US3, US4)

```sh
just test-file LeanCategories/Analytic/BailyBorelTests.lean
just test-file LeanCategories/Analytic/ToroidalTests.lean
just test-file LeanCategories/Geometry/KulikovDegenerationTests.lean
```

$O^+(U \perp U \perp E_8)$ has one cusp of each dimension; the total charge of the tetrahedron example
is $24$.

## 4. Lattices of a surface (US5)

```sh
just test-file LeanCategories/Geometry/SurfaceLatticesTests.lean
just test-file LeanCategories/Geometry/MordellWeilTests.lean
```

$\mathbb P^1 \times \mathbb P^1$ gives $U$, $\operatorname{Bl}_k \mathbb P^2$ gives $I_{1,k}$, and the
rational elliptic surface with irreducible fibres gives the Mordell–Weil lattice $E_8(-1)$.

## 5. The whole library

`just test-push` and `just test-ci` pass.
