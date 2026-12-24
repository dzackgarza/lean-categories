# nilpotent-lie-algebras: Nilpotent Lie algebras
objects: A Lie algebra L over R for which some step k has L^{k+1} = 0 in the lower central series L^1 = L, L^{i+1} = [L,L^i]. The step is the least such k; no finite rank is assumed.
morphisms: All homomorphisms of Lie algebras (full subcategory of lie-algebras).
kind: existence
paired-with: none; a chosen presentation is nilpotent-lie-algebras.from-presentation
equality: As in lie-algebras; for finite-dimensional algebras over a field of characteristic not 2 of dimension at most 6 isomorphism is decided by the classification.
forgets-to: nilpotent-lie-algebras.inclusion
parallel-routes: none

### nilpotent-lie-algebras.inclusion
kind: functor
statement: The full inclusion Nilp_R → Lie_R; closed under subobjects, quotients, finite products and central extensions, not under general extensions.
as-functor: Fully faithful functor. For each fixed k the subcategory of step ≤ k is reflective with reflector L ↦ L/L^{k+1}.
why: finite products: ∏ of algebras of steps 1,2,3,… is not nilpotent
origin: native
compute: no computation
engines: Sage: sage.categories.finite_dimensional_nilpotent_lie_algebras_with_basis FiniteDimensionalNilpotentLieAlgebrasWithBasis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_nilpotent_lie_algebras_with_basis.html)
formal: mathlib LieRing.IsNilpotent, Function.Injective.lieAlgebra_isNilpotent (subobjects), Function.Surjective.lieAlgebra_isNilpotent (quotients), LieAlgebra.nilpotent_of_nilpotent_quotient (central extensions) ; new the reflector L ↦ L/L^{k+1}
needs: lie-algebras.is-nilpotent
test: the reflection of the free Lie algebra on x,y to step ≤ 2 is the Heisenberg algebra; not: the extension of Q by Q with nonzero action is nilpotent.
from: cat:finite_dimensional_nilpotent_lie_algebras_with_basis:FiniteDimensionalNilpotentLieAlgebrasWithBasis

### nilpotent-lie-algebras.free-nilpotent
kind: universal
statement: For a set X and k ≥ 1, F_k(X) = F(X)/F(X)^{k+1}: every map from X to a Lie algebra of step ≤ k extends to exactly one homomorphism. It is a free module with basis the Lyndon words of length ≤ k for a chosen total order on X and is stratified.
as-functor: Left adjoint to the forgetful functor from algebras of step ≤ k to sets.
why: total order on X: chosen data for the basis; the algebra itself does not depend on it
origin: derived lie-algebras.free lie-algebras.quotient
compute: X with decidable total order; Lyndon or Hall basis truncated at k
engines: Sage: sage.algebras.lie_algebras.nilpotent_lie_algebra FreeNilpotentLieAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/nilpotent_lie_algebra.html); GAP: NilpotentQuotientOfFpLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib FreeLieAlgebra, FreeLieAlgebra.lift (universal property before the quotient), LieModule.lowerCentralSeries ; new the quotient, its universal property and the basis of Lyndon words
needs: lie-algebras.free lie-algebras.lower-central-series
test: on 2 generators with k = 3 the dimension is 5; not: it is 4.
from: cap:algebras.lie-standard-families

### nilpotent-lie-algebras.from-presentation
kind: constructor
statement: A nilpotent Lie algebra given by a basis x_1..x_n and brackets [x_i,x_j] ∈ span(x_{max(i,j)+1},…,x_n) satisfying Jacobi; every finite-dimensional nilpotent algebra over a field has such a basis (refine the lower central series).
as-functor: Chosen data over nilpotent-lie-algebras.inclusion: functor from such based algebras to Nilp_R.
why: finite-dimensional over a field: the refinement uses a flag of ideals of finite length
origin: native
compute: finite n; check of Jacobi and triangularity
engines: Sage: sage.algebras.lie_algebras.nilpotent_lie_algebra NilpotentLieAlgebra_dense (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/nilpotent_lie_algebra.html)
formal: new
needs: lie-algebras-with-basis.from-structure-constants
test: [x1,x2] = x3 gives the Heisenberg algebra; not: [x1,x2] = x2 is of this form.
from: cap:algebras.lie-standard-families

### nilpotent-lie-algebras.lie-group
kind: functor
statement: For L nilpotent over a Q-algebra K, the set L with x * y = z(x,y), the Baker-Campbell-Hausdorff series (a finite sum), is a nilpotent group G(L) of the same step with exp: L → G(L) the identity map. L ↦ G(L) is an equivalence of categories between nilpotent Lie algebras over Q and uniquely divisible (rational) nilpotent groups, inverse log.
as-functor: Functor Nilp_K → groups; the underlying set functor of G(L) is that of L.
why: Q-algebra: denominators in the series; nilpotent: finiteness of the sum
origin: native
compute: every nilpotent L of known step with computable bracket; BCH up to that step
engines: Sage: sage.categories.finite_dimensional_nilpotent_lie_algebras_with_basis FiniteDimensionalNilpotentLieAlgebrasWithBasis.ParentMethods.lie_group (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_nilpotent_lie_algebras_with_basis.html), sage.categories.lie_algebras LieAlgebras.ParentMethods.lie_group (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html)
formal: new
needs: lie-algebras.baker-campbell-hausdorff
test: for the Heisenberg algebra over Q, G(L) is the group of unitriangular 3×3 matrices; not: G(L) is abelian for the Heisenberg algebra.
from: cap:groups.nilpotent-lie op:finite_dimensional_nilpotent_lie_algebras_with_basis:FiniteDimensionalNilpotentLieAlgebrasWithBasis.ParentMethods.lie_group op:lie_algebras:LieAlgebras.ParentMethods.lie_group

### nilpotent-lie-algebras.engel-theorem
kind: theorem
statement: A Lie algebra L that is Noetherian as an R-module is nilpotent if and only if ad(x) is nilpotent for every x. If a Lie algebra of nilpotent endomorphisms acts on a Noetherian nonzero module V, some nonzero v ∈ V is killed by it.
as-functor: Characterization of the full subcategory inside Noetherian Lie algebras.
why: Noetherian: an infinite direct sum of nilpotent algebras of unbounded step has all ad(x) nilpotent and is not nilpotent
origin: native
compute: test on a generating set is not enough; use the lower central series
engines: none
formal: mathlib LieAlgebra.isEngelian_of_isNoetherian
needs: lie-algebras.adjoint-action
test: strictly upper triangular matrices satisfy the criterion; not: it suffices that ad(x) is nilpotent for x in a basis (e, f, h+e-f are ad-nilpotent and form a basis of sl_2(Q)).
from: none

### nilpotent-lie-algebras.classification-low-dimension
kind: theorem
statement: Over any field there are, up to isomorphism, 1, 1, 2, 3, 9 nilpotent Lie algebras of dimensions 1, 2, 3, 4, 5; in dimension 6 over a field K of characteristic not 2 there are 26 + 4·|K*/(K*)²|, so 34 over the real numbers and 30 over the complex numbers.
as-functor: Finite list of objects of nilpotent-lie-algebras.inclusion per dimension up to 5.
why: characteristic not 2 (dimension 6): further algebras appear in characteristic 2, and square classes no longer parametrize the families
origin: native
compute: recognize an algebra by invariants and an explicit change of basis
engines: GAP LieAlgDB: NilpotentLieAlgebra, LieAlgebraIdentification (https://github.com/gap-packages/liealgdb)
formal: new
needs: nilpotent-lie-algebras.from-presentation
test: dimension 4 has exactly 3: abelian, Heisenberg ⊕ Q, and the step 3 filiform one; not: dimension 3 has 3 nilpotent algebras.
from: none
