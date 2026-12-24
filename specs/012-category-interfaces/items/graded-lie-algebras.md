# graded-lie-algebras: Lie algebras with a chosen grading
objects: A Lie algebra L over R, an additive commutative monoid Γ (Z by default) and a chosen decomposition L = ⊕_{γ∈Γ} L_γ into submodules with [L_γ, L_δ] ⊆ L_{γ+δ}. No finiteness of the components is assumed.
morphisms: Lie homomorphisms f with f(L_γ) ⊆ L'_γ for the same Γ.
kind: chosen
paired-with: lie-algebras (with "there exists a nontrivial grading" as the existence property); graded-lie-algebras.forget-grading
equality: Elements as in L; two gradings on L are equal when all components are equal as submodules.
forgets-to: graded-lie-algebras.forget-grading graded-lie-algebras.forget-to-graded-modules
parallel-routes: graded-lie-algebras.forget-grading then lie-algebras.forget-to-modules, and graded-lie-algebras.forget-to-graded-modules then forgetting the grading: cell graded-lie-algebras.grading-square with identity components

### graded-lie-algebras.forget-grading
kind: functor
statement: Sends (L, (L_γ)) to L. It is faithful, not full; it has a right adjoint sending L to L ⊗ R[Γ] graded by Γ.
as-functor: Functor from Γ-graded Lie algebras to Lie_R.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.graded_lie_algebras GradedLieAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/graded_lie_algebras.html), sage.categories.graded_lie_algebras_with_basis GradedLieAlgebrasWithBasis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/graded_lie_algebras_with_basis.html), sage.categories.finite_dimensional_graded_lie_algebras_with_basis FiniteDimensionalGradedLieAlgebrasWithBasis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_graded_lie_algebras_with_basis.html)
formal: mathlib GradedLieAlgebra, DirectSum.decomposeLieEquiv ; new for the functor and its right adjoint
needs: lie-algebras.forget-to-modules
test: sl_2(Q) graded by e:1, h:0, f:-1 goes to sl_2(Q); not: every Lie homomorphism between graded algebras preserves degrees.
from: cat:finite_dimensional_graded_lie_algebras_with_basis:FiniteDimensionalGradedLieAlgebrasWithBasis cat:graded_lie_algebras:GradedLieAlgebras cat:graded_lie_algebras_with_basis:GradedLieAlgebrasWithBasis

### graded-lie-algebras.forget-to-graded-modules
kind: functor
statement: Sends (L,(L_γ)) to the family of modules (L_γ)_γ; exact and faithful.
as-functor: Functor to the category R-Mod^Γ of families.
why: none
origin: native
compute: no computation
engines: GAP: Grading (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd); Sage: sage.categories.graded_lie_algebras GradedLieAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/graded_lie_algebras.html)
formal: mathlib DirectSum.Decomposition
needs: 025.direct-sum
test: for sl_2 with the grading by ad(h)/2 the family has ranks 1,1,1 in degrees -1,0,1; not: its degree 2 component is nonzero.
from: cat:graded_lie_algebras:GradedLieAlgebras

### graded-lie-algebras.grading-square
kind: cell
statement: The underlying R-module of L is canonically the direct sum of the components; the 2-cell between the two routes to R-Mod has as component the isomorphism ⊕ L_γ → L given by addition.
as-functor: Natural isomorphism of functors from Γ-graded Lie algebras to R-Mod.
why: none
origin: native
compute: sum of finitely many components
engines: none
formal: mathlib DirectSum.decomposeLinearEquiv
needs: graded-lie-algebras.forget-grading graded-lie-algebras.forget-to-graded-modules
test: the component at sl_2 sends (af, bh, ce) to af + bh + ce; not: it is an isomorphism for an arbitrary family of submodules.
from: none

### graded-lie-algebras.homogeneous-component
kind: method
statement: For γ ∈ Γ the submodule L_γ and the projection L → L_γ; an element is homogeneous of degree γ if it lies in L_γ; 0 is homogeneous of every degree.
as-functor: For each γ a functor to R-Mod, exact; the projections are natural.
why: none
origin: native
compute: decidable when the projections are computable; read coordinates in a homogeneous basis
engines: Sage: sage.categories.finite_dimensional_graded_lie_algebras_with_basis FiniteDimensionalGradedLieAlgebrasWithBasis.ParentMethods.homogeneous_component_as_submodule (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_graded_lie_algebras_with_basis.html), sage.categories.finite_dimensional_graded_lie_algebras_with_basis FiniteDimensionalGradedLieAlgebrasWithBasis.Stratified.ParentMethods.degree_on_basis
formal: mathlib DirectSum.decompose
needs: graded-lie-algebras.forget-to-graded-modules
test: e + h in sl_2 is not homogeneous; not: the bracket of homogeneous elements of degrees 1 and 1 has degree 1.
from: op:finite_dimensional_graded_lie_algebras_with_basis:FiniteDimensionalGradedLieAlgebrasWithBasis.ParentMethods.homogeneous_component_as_submodule op:finite_dimensional_graded_lie_algebras_with_basis:FiniteDimensionalGradedLieAlgebrasWithBasis.Stratified.ParentMethods.degree_on_basis

### graded-lie-algebras.from-derivation
kind: constructor
statement: A diagonalizable derivation D of L over a ring R with eigenvalues in a subgroup Γ of (R,+) whose differences are units or zero gives L_γ = ker(D-γ); conversely, a grading with a homomorphism χ: Γ → (R,+) gives D = χ(γ) on L_γ.
as-functor: Equivalence between Γ-gradings, for Γ embedded in a field of characteristic 0, and diagonalizable derivations with eigenvalues in Γ.
why: units: over Z eigenspaces for 0 and 2 need not span, as (1,1) in Z² shows
origin: native
compute: L of finite rank over a computable field; eigenspaces of D
engines: GAP: Grading (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: mathlib LieDerivation.ofGrading | new converse, uses LieDerivation and Module.End.eigenspace
needs: lie-algebras.derivations
test: ad(h) on sl_2(Q) gives the Z-grading with degrees -2, 0, 2; not: ad(e) gives a grading of sl_2(Q).
from: none

### graded-lie-algebras.semisimple-automorphism-gradings
kind: method
statement: Let L be a finite-dimensional simple Lie algebra over an algebraically closed field of characteristic 0. Z/m-gradings correspond to automorphisms of order dividing m (after a choice of primitive m-th root ζ, L_k = ker(σ-ζ^k)); inner classes are given by Kac labels on the affine diagram.
as-functor: Bijection between conjugacy classes, for the group Aut(L).
why: algebraically closed of characteristic 0: over Q an automorphism of order 3 need not be diagonalizable
origin: native
compute: all finite Cartan types and m; Kac coordinates
engines: GAP SLA: FiniteOrderInnerAutomorphisms (https://github.com/gap-packages/sla/blob/71d8ca36dc9f5d60ce28acc451417f48962a0792/gap/autom.gd), FiniteOrderOuterAutomorphisms, KacDiagram
formal: new
needs: lie-algebras.simple-decomposition cartan-types.affinization
test: sl_2 has two gradings mod 2 up to conjugacy: the trivial one and one with ranks 1,2; not: E8 has only finitely many conjugacy classes of finite order automorphisms.
from: none

### graded-lie-algebras.nilpotent-orbits
kind: method
statement: For a split semisimple L over an algebraically closed field of characteristic 0, adjoint orbits of nilpotent elements correspond to conjugacy classes of sl_2-triples (e,h,f) with e ≠ 0 plus the zero orbit, and are finite in number; each is determined by the weighted Dynkin diagram α_i(h) ∈ {0,1,2} of the dominant h.
as-functor: Set-valued functor on Core of such algebras; the closure order makes it a finite poset.
why: algebraically closed of characteristic 0: over R an orbit splits into several; Jacobson-Morozov fails in small characteristic
origin: native
compute: every finite Cartan type; tables or sl_2-triples; for classical types partitions
engines: GAP SLA: NilpotentOrbits (https://github.com/gap-packages/sla/blob/71d8ca36dc9f5d60ce28acc451417f48962a0792/gap/nilporb.gd), SL2Triple, SignatureTable, WeightedDynkinDiagram, NilpotentOrbit; GAP: FindSl2 (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib IsSl2Triple (the notion of triple only) ; new for the correspondence with orbits, finiteness and weighted diagrams
needs: lie-algebras.is-semisimple
test: sl_n has as many nilpotent orbits as n has partitions; not: G2 has 4 nilpotent orbits (it has 5).
from: none

### graded-lie-algebras.stratified
kind: decision
statement: A graded Lie algebra L = ⊕_{k≥1} L_k is stratified when it is generated by L_1 as a Lie algebra; then L_{k+1} = [L_1, L_k]. If moreover L_k = 0 for large k it is nilpotent (a Carnot algebra).
as-functor: Full subcategory of N_{≥1}-graded Lie algebras.
why: none
origin: native
compute: L of finite rank over a computable field; compare [L_1,L_k] with L_{k+1}
engines: Sage: sage.categories.graded_lie_algebras GradedLieAlgebras.{Stratified, SubcategoryMethods.Stratified} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/graded_lie_algebras.html), sage.categories.graded_lie_algebras GradedLieAlgebras.Stratified.FiniteDimensional, sage.categories.finite_dimensional_graded_lie_algebras_with_basis FiniteDimensionalGradedLieAlgebrasWithBasis.Stratified (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_graded_lie_algebras_with_basis.html)
formal: new (condition on mathlib GradedLieAlgebra with LieSubalgebra.lieSpan)
needs: graded-lie-algebras.homogeneous-component lie-algebras.subalgebra
test: the free nilpotent algebra with generators in degree 1 is stratified; not: the Heisenberg algebra graded with p in degree 1, q in degree 2, z in degree 3 is stratified.
from: cat:finite_dimensional_graded_lie_algebras_with_basis:FiniteDimensionalGradedLieAlgebrasWithBasis.Stratified cat:graded_lie_algebras:GradedLieAlgebras.Stratified cat:graded_lie_algebras:GradedLieAlgebras.Stratified.FiniteDimensional op:graded_lie_algebras:GradedLieAlgebras.SubcategoryMethods.Stratified

### graded-lie-algebras.associated-graded
kind: functor
statement: For a Lie algebra with a filtration F_1 ⊇ F_2 ⊇ … satisfying [F_i,F_j] ⊆ F_{i+j}, gr L = ⊕ F_i/F_{i+1} with induced bracket is an N_{≥1}-graded Lie algebra; for the lower central series it is stratified.
as-functor: Functor from filtered Lie algebras to graded Lie algebras.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID; quotient modules
engines: GAP: LieLowerCentralSeries (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: new
needs: lie-algebras.lower-central-series graded-lie-algebras.stratified
test: gr of the Heisenberg algebra for its lower central series is isomorphic to it; not: gr L ≅ L for sl_2(Q) (gr sl_2(Q) = 0).
from: none

### graded-lie-algebras.regrade
kind: functor
statement: For a homomorphism φ: Γ → Δ of commutative monoids, φ_!(L)_δ = ⊕_{φ(γ)=δ} L_γ with the same bracket is a Δ-graded Lie algebra, and φ^*(M)_γ = M_{φ(γ)} with the bracket of M is a Γ-graded one; φ_! is left adjoint to φ^*.
as-functor: φ_! and φ^* are functors for degree-preserving homomorphisms, with (ψφ)_! ≅ ψ_!φ_! and (ψφ)^* ≅ φ^*ψ^*.
why: none
origin: native
compute: φ computable and L with finitely many non-zero components for listing φ_!(L)_δ
engines: none
formal: new
needs: graded-lie-algebras.forget-to-graded-modules
test: sl_2 with e, h, f in degrees 1, 0, −1 reduced mod 2 has components of dimension 1 and 2; Δ = 0 is the functor forgetting the grading; not: φ_!(L) determines the Γ-grading of L.
from: none
