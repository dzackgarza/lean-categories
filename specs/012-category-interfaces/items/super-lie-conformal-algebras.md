# super-lie-conformal-algebras: Super Lie conformal algebras
objects: A Z/2-graded R[T]-module V = V_0 ⊕ V_1 with T even, λ-products respecting parity, sesquilinearity as in lie-conformal-algebras, [a_λ b] = -(-1)^{p(a)p(b)}[b_{-λ-T} a] and [a_λ[b_μ c]] = [[a_λ b]_{λ+μ} c] + (-1)^{p(a)p(b)}[b_μ[a_λ c]].
morphisms: Even R[T]-linear maps preserving all products.
kind: chosen
paired-with: lie-conformal-algebras (the case V_1 = 0); super-lie-conformal-algebras.from-even
equality: Elements as in the R[T]-module; parity of a homogeneous nonzero element is well defined.
forgets-to: super-lie-conformal-algebras.forget-to-super-modules super-lie-conformal-algebras.even-part
parallel-routes: none

### super-lie-conformal-algebras.forget-to-super-modules
kind: functor
statement: Sends V to its Z/2-graded R[T]-module.
as-functor: Faithful functor to Z/2-graded modules over R[T].
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.super_lie_conformal_algebras SuperLieConformalAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/super_lie_conformal_algebras.html)
formal: new
needs: 025.direct-sum
test: the Neveu-Schwarz algebra has even rank 1 and odd rank 1 over R[T] modulo c; not: morphisms may exchange even and odd parts.
from: cat:finitely_generated_lie_conformal_algebras:FinitelyGeneratedLieConformalAlgebras.Super cat:finitely_generated_lie_conformal_algebras:FinitelyGeneratedLieConformalAlgebras.Super.Graded cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Super cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Super.Graded cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.Super cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.Super.Graded cat:super_lie_conformal_algebras:SuperLieConformalAlgebras cat:super_lie_conformal_algebras:SuperLieConformalAlgebras.Graded op:graded_lie_conformal_algebras:GradedLieConformalAlgebrasCategory.Super; Sage names of the same operation: categories.lie_conformal_algebras_with_basis LieConformalAlgebrasWithBasis.{Super, FinitelyGeneratedAsLambdaBracketAlgebra.Super} categories.finitely_generated_lie_conformal_algebras FinitelyGeneratedLieConformalAlgebras.Super categories.lie_conformal_algebras_with_basis LieConformalAlgebrasWithBasis.{Super.Graded, FinitelyGeneratedAsLambdaBracketAlgebra.Super.Graded} categories.super_lie_conformal_algebras SuperLieConformalAlgebras.Graded categories.finitely_generated_lie_conformal_algebras FinitelyGeneratedLieConformalAlgebras.Super.Graded categories.graded_lie_conformal_algebras GradedLieConformalAlgebrasCategory.Super

### super-lie-conformal-algebras.from-even
kind: functor
statement: The inclusion of Lie conformal algebras as objects with V_1 = 0; its right adjoint is super-lie-conformal-algebras.even-part. Brackets and derivation are unchanged, and all sign factors in the axioms become 1.
as-functor: Fully faithful functor.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.super_lie_conformal_algebras SuperLieConformalAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/super_lie_conformal_algebras.html)
formal: new
needs: lie-conformal-algebras.lambda-bracket
test: the Virasoro algebra is in the image; not: the free fermion algebra is in the image.
from: cat:super_lie_conformal_algebras:SuperLieConformalAlgebras

### super-lie-conformal-algebras.even-part
kind: functor
statement: V ↦ V_0, which is a Lie conformal algebra; Hom(from-even W, V) ≅ Hom(W, V_0).
as-functor: Right adjoint of super-lie-conformal-algebras.from-even.
why: none
origin: native
compute: projection to even components
engines: Sage: sage.categories.super_lie_conformal_algebras SuperLieConformalAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/super_lie_conformal_algebras.html)
formal: new
needs: super-lie-conformal-algebras.from-even
test: the even part of the N=2 algebra has generators L, J and c; not: the even part contains G^+.
from: cat:super_lie_conformal_algebras:SuperLieConformalAlgebras

### super-lie-conformal-algebras.parity
kind: method
statement: For a homogeneous nonzero element the class in Z/2; p(Ta) = p(a), p(a_(n)b) = p(a)+p(b) when nonzero.
as-functor: Defined on homogeneous elements: a natural map from the disjoint union of V_0∖0 and V_1∖0 to Z/2.
why: none
origin: native
compute: decidable from coordinates in homogeneous generators
engines: Sage: sage.categories.super_lie_conformal_algebras SuperLieConformalAlgebras.ElementMethods.is_even_odd (https://doc.sagemath.org/html/en/reference/categories/sage/categories/super_lie_conformal_algebras.html), sage.categories.lie_conformal_algebras LieConformalAlgebras.ElementMethods.is_even_odd (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_conformal_algebras.html)
formal: new
needs: super-lie-conformal-algebras.forget-to-super-modules
test: G in the Neveu-Schwarz algebra is odd and G_(0)G is even; not: 0 has a well-defined parity.
from: op:lie_conformal_algebras:LieConformalAlgebras.ElementMethods.is_even_odd op:super_lie_conformal_algebras:SuperLieConformalAlgebras.ElementMethods.is_even_odd

### super-lie-conformal-algebras.free-fermions
kind: constructor
statement: For an R-module M with symmetric form B, placed in odd degree, R[T]⊗M ⊕ R·K with [a_λ b] = B(a,b)K; for M = R^{2n} with hyperbolic B it is the charged fermion (bc, fermionic ghost) algebra.
as-functor: Functor from symmetric bilinear modules with isometries.
why: none
origin: native
compute: computable M, B
engines: Sage: sage.algebras.lie_conformal_algebras.free_fermions_lie_conformal_algebra FreeFermionsLieConformalAlgebra.gram_matrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/free_fermions_lie_conformal_algebra.html), sage.algebras.lie_conformal_algebras.fermionic_ghosts_lie_conformal_algebra FermionicGhostsLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/fermionic_ghosts_lie_conformal_algebra.html)
formal: new
needs: super-lie-conformal-algebras.forget-to-super-modules
test: b_(0)c = K = c_(0)b; not: b_(0)c = -c_(0)b with K ≠ 0.
from: cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.free_fermions_lie_conformal_algebra FreeFermionsLieConformalAlgebra

### super-lie-conformal-algebras.neveu-schwarz
kind: constructor
statement: Over a Q-algebra: Virasoro L, c together with odd G, [L_λ G] = (T + 3λ/2)G, [G_λ G] = 2L + (λ²/3)c. The even part is the Virasoro algebra.
as-functor: Object natural in the base ring.
why: Q-algebra: the coefficients 3/2 and 1/3
origin: native
compute: all computable Q-algebras
engines: Sage: sage.algebras.lie_conformal_algebras.neveu_schwarz_lie_conformal_algebra NeveuSchwarzLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/neveu_schwarz_lie_conformal_algebra.html)
formal: new
needs: super-lie-conformal-algebras.even-part lie-conformal-algebras.virasoro
test: G_(2)G = 2c/3; not: G_(1)G ≠ 0.
from: cap:algebras.lie-conformal-structure

### super-lie-conformal-algebras.n2
kind: constructor
statement: Over a Q-algebra: even L, J, c and odd G^+, G^- with [L_λ J] = (T+λ)J, [L_λ G^±] = (T + 3λ/2)G^±, [J_λ G^±] = ±G^±, [J_λ J] = (λ/3)c, [G^+_λ G^-] = L + (½T + λ)J + (λ²/6)c, [G^±_λ G^±] = 0.
as-functor: Object natural in the base ring; the symmetry G^+ ↔ G^-, J ↦ -J is an automorphism.
why: Q-algebra: denominators 2, 3, 6
origin: native
compute: all computable Q-algebras
engines: Sage: sage.algebras.lie_conformal_algebras.n2_lie_conformal_algebra N2LieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/n2_lie_conformal_algebra.html)
formal: new
needs: lie-conformal-algebras.virasoro super-lie-conformal-algebras.parity
test: J_(1)J = c/3; not: G^+_(0)G^+ ≠ 0.
from: cap:algebras.lie-conformal-structure
