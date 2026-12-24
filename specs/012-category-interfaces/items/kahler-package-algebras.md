# kahler-package-algebras: Graded algebras with the Kähler package
objects: (A,deg,K) with A = ⊕_{k=0}^rA^k finite-dimensional graded commutative over ℚ or ℝ (or finite free over ℤ), A⁰ = scalars, deg: A^r ≅ scalars, K ⊂ A¹_ℝ nonempty open convex cone of Lefschetz elements
morphisms: graded algebra isomorphisms preserving deg and K
kind: chosen
paired-with: none
equality: of elements by normal forms
forgets-to: kahler-package-algebras.to-graded-algebras
parallel-routes: none


### kahler-package-algebras.kahler-algebra
kind: constructor
statement: Poincaré duality: A^k×A^{r−k} → A^r perfect; hard Lefschetz: ω^{r−2k}: A^k ≅ A^{r−k}; Hodge–Riemann: (−1)^kdeg(a·ω^{r−2k}·a) > 0 on primitive a ≠ 0, for all ω ∈ K, k ≤ r/2.
as-functor: Full subcategory of graded algebras with degree map.
why: finite-dimensional: definition
origin: native
compute: Presented algebras: Gröbner bases, signatures.
engines: Sage: KahlerAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kahler_algebras.html)
formal: new (graded algebra predicates)
needs: 075.forget-to-modules 034.signature
test: H^{2*}(ℙ^r,ℝ). not: H^{2*}(S²×S⁴,ℝ) satisfies hard Lefschetz.
from: cat:kahler_algebras:KahlerAlgebras

### kahler-package-algebras.to-graded-algebras
kind: functor
statement: (A,deg,K) ↦ A.
as-functor: Forgetful, faithful.
why: none
origin: native
compute: Identity.
engines: none
formal: new (forgetful)
needs: kahler-package-algebras.kahler-algebra 078.object
test: ℝ[h]/h^{r+1}. not: full.
from:  ; category structure

### kahler-package-algebras.poincare-pairing
kind: method
statement: (a,b) ↦ deg(ab): A^k×A^{r−k} → scalars, perfect, symmetric; Gram matrix; dual basis.
as-functor: Natural for isomorphisms.
why: none
origin: native
compute: Multiplication table.
engines: Sage: KahlerAlgebras.ParentMethods.poincare_pairing (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kahler_algebras.html)
formal: new from LinearMap.IsPerfPair and LinearMap.BilinForm.dualBasis
needs: kahler-package-algebras.kahler-algebra 031.formed
test: ℙ²: h·h = 1. not: A^k×A^k → A^{2k} is perfect for every k.
from: op:kahler_algebras:KahlerAlgebras.ParentMethods.poincare_pairing

### kahler-package-algebras.lefschetz-element
kind: method
statement: ω ∈ K; Lefschetz decomposition A^k = ⊕_iω^iP^{k−i} over i with max(0,2k−r) ≤ i ≤ k, P^j = ker(ω^{r−2j+1} on A^j) for j ≤ r/2; sl_2-action.
as-functor: Chosen datum; the decomposition depends on ω.
why: none
origin: native
compute: Kernels.
engines: Sage: KahlerAlgebras.ParentMethods.lefschetz_element (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kahler_algebras.html)
formal: new (.kahler-algebra)
needs: kahler-package-algebras.kahler-algebra 025.kernel
test: Projective toric: any ample class. not: every nonzero element of A¹ is Lefschetz.
from: op:kahler_algebras:KahlerAlgebras.ParentMethods.lefschetz_element

### kahler-package-algebras.hodge-riemann-form
kind: method
statement: Q_ω(a) = (−1)^kdeg(a·a·ω^{r−2k}) on A^k: quadratic form, signature Σ_{j≤k}(−1)^{k−j}(b_j−b_{j−1}); k = 1: hyperbolic form of signature (b_1−1,1) for Q.
as-functor: Functor to quadratic spaces.
why: none
origin: native
compute: Gram matrix.
engines: Sage: KahlerAlgebras.ParentMethods.hodge_riemann_relations (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kahler_algebras.html)
formal: new from sigPos and sigNeg (signature of a real quadratic form)
needs: kahler-package-algebras.lefschetz-element quadratic-spaces.signature
test: ℙ¹×ℙ¹, k = 1: (1,1). not: Q_ω positive definite on A^k.
from: op:kahler_algebras:KahlerAlgebras.ParentMethods.hodge_riemann_relations

### kahler-package-algebras.instances
kind: constructor
statement: ⊕_pH^{p,p}(X)∩H^{2p}(X,ℝ) for X smooth projective over ℂ; H^{2*}(X_Σ,ℝ) for Σ projective simplicial; Chow rings of loopless matroids with the cone of strictly submodular functions (Adiprasito–Huh–Katz).
as-functor: On isomorphisms of varieties preserving the ample cone, of fans, and of matroids. Pullback along other morphisms is a map of graded algebras which need not preserve deg and K.
why: none
origin: native
compute: Presentations.
engines: Oscar: chow_ring, augmented_chow_ring (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/Combinatorics/matroids.md)
formal: new (theorem inputs)
needs: kahler-package-algebras.kahler-algebra toric-varieties.chow-ring
test: Chow ring of U_{3,3}. not: Chow ring of a nonprojective complete Σ always has a Lefschetz cone from ample classes.
from: cat:kahler_algebras:KahlerAlgebras
