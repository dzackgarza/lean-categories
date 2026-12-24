# lie-conformal-algebras: Lie conformal algebras and λ-bracket algebras
objects: Let R be a commutative ring. A λ-bracket algebra is an R[T]-module V with an R-linear family of products a_(n)b (n ≥ 0), a_(n)b = 0 for n large, written [a_λ b] = Σ_n (λ^n/n!) a_(n)b with divided powers as formal symbols, such that (Ta)_(n)b = -n a_(n-1)b and T is a derivation. It is a Lie conformal algebra when skew-symmetry [a_λ b] = -[b_{-λ-T} a] and the Jacobi identity [a_λ[b_μ c]] = [[a_λ b]_{λ+μ} c] + [b_μ[a_λ c]] hold.
morphisms: R[T]-linear maps f with f(a_(n)b) = f(a)_(n) f(b) for all n.
kind: both-none
paired-with: none; chosen R[T]-generators are lie-conformal-algebras.freely-generated; a chosen grading is lie-conformal-algebras.graded
equality: Elements: equality in the R[T]-module; morphisms: equality on R[T]-generators.
forgets-to: lie-conformal-algebras.forget-to-modules
parallel-routes: none

### lie-conformal-algebras.forget-to-modules
kind: functor
statement: Sends V to its R[T]-module; faithful and conservative.
as-functor: Functor from Lie conformal algebras to modules over R[T].
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.lambda_bracket_algebras LambdaBracketAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras.html), sage.categories.lie_conformal_algebras LieConformalAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_conformal_algebras.html)
formal: new structure on a module over Polynomial R
needs: 025.forget-to-sets
test: the Virasoro conformal algebra goes to R[T] ⊕ R with T acting by 0 on R; not: the functor is full.
from: cat:finitely_generated_lambda_bracket_algebras:FinitelyGeneratedLambdaBracketAlgebras cat:finitely_generated_lie_conformal_algebras:FinitelyGeneratedLieConformalAlgebras cat:lambda_bracket_algebras:LambdaBracketAlgebras cat:lambda_bracket_algebras_with_basis:LambdaBracketAlgebrasWithBasis cat:lie_conformal_algebras:LieConformalAlgebras cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis op:lambda_bracket_algebras:LambdaBracketAlgebras.SubcategoryMethods.FinitelyGenerated op:lambda_bracket_algebras:LambdaBracketAlgebras.SubcategoryMethods.FinitelyGeneratedAsLambdaBracketAlgebra; Sage names of the same operation: categories.lambda_bracket_algebras_with_basis LambdaBracketAlgebrasWithBasis categories.lie_conformal_algebras_with_basis LieConformalAlgebrasWithBasis categories.finitely_generated_lambda_bracket_algebras FinitelyGeneratedLambdaBracketAlgebras categories.finitely_generated_lie_conformal_algebras FinitelyGeneratedLieConformalAlgebras categories.lambda_bracket_algebras LambdaBracketAlgebras.SubcategoryMethods.{FinitelyGenerated, FinitelyGeneratedAsLambdaBracketAlgebra}

### lie-conformal-algebras.lambda-bracket
kind: method
statement: For a,b ∈ V the polynomial [a_λ b] ∈ R[λ]_{div} ⊗ V, equivalently the finitely supported family (a_(n)b)_{n≥0}; sesquilinearity [Ta_λ b] = -λ[a_λ b], [a_λ Tb] = (λ+T)[a_λ b].
as-functor: Natural transformation of the underlying modules, V ⊗ V ⇒ V[λ]; preserved by homomorphisms by definition.
why: finite support of the family (a_(n)b) is locality, an axiom, and makes the bracket polynomial in λ
origin: native
compute: V with computable R[T]-module and brackets of generators given; sesquilinear expansion
engines: Sage: sage.categories.lambda_bracket_algebras LambdaBracketAlgebras.ElementMethods.{bracket, nproduct} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras.html), sage.algebras.lie_conformal_algebras.lie_conformal_algebra_element LCAStructureCoefficientsElement (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/lie_conformal_algebra_element.html)
formal: new Finsupp-valued bilinear map
needs: lie-conformal-algebras.forget-to-modules
test: for the Virasoro algebra [L_λ L] = TL + 2λL + (λ³/12)·c; not: L_(1)L = L (it is 2L).
from: op:lambda_bracket_algebras:LambdaBracketAlgebras.ElementMethods.bracket op:lambda_bracket_algebras:LambdaBracketAlgebras.ElementMethods.nproduct cap:algebras.lie-conformal-structure

### lie-conformal-algebras.translation
kind: map
statement: T: V → V, the action of the polynomial variable; it is a derivation of all products: T(a_(n)b) = (Ta)_(n)b + a_(n)(Tb).
as-functor: Natural endomorphism of the forgetful functor to R-modules.
why: none
origin: native
compute: one module operation
engines: Sage: sage.categories.lambda_bracket_algebras LambdaBracketAlgebras.ElementMethods.T (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras.html), sage.algebras.lie_conformal_algebras.lie_conformal_algebra_element LCAWithGeneratorsElement.{T, is_monomial} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/lie_conformal_algebra_element.html)
formal: new
needs: lie-conformal-algebras.forget-to-modules
test: (TL)_(1)L = -L_(0)L = -TL in the Virasoro algebra; not: T commutes with every product in the sense T(a_(n)b) = a_(n)(Tb).
from: op:lambda_bracket_algebras:LambdaBracketAlgebras.ElementMethods.T cap:algebras.lie-conformal-structure

### lie-conformal-algebras.from-structure-coefficients
kind: constructor
statement: Given a free R[T]-module on a set of generators, central torsion elements, and brackets [a_λ b] of ordered pairs of generators, there is at most one λ-bracket extending them by sesquilinearity; it is a Lie conformal algebra exactly when skew-symmetry and Jacobi hold for generators.
as-functor: Bijection between admissible tables and Lie conformal algebras with chosen generators.
why: finitely many: computability only
origin: native
compute: finitely many generators for the check of the identities; the extension itself for every set with decidable equality
engines: Sage: sage.algebras.lie_conformal_algebras.lie_conformal_algebra LieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/lie_conformal_algebra.html), sage.algebras.lie_conformal_algebras.lie_conformal_algebra_with_structure_coefs LieConformalAlgebraWithStructureCoefficients.structure_coefficients (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/lie_conformal_algebra_with_structure_coefs.html)
formal: new
needs: lie-conformal-algebras.lambda-bracket
test: the table [L_λ L] = TL + 2λL is admissible; not: the table [L_λ L] = TL + λL is admissible (skew-symmetry fails).
from: op:lambda_bracket_algebras_with_basis:LambdaBracketAlgebrasWithBasis.ElementMethods.index cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.lie_conformal_algebra_with_structure_coefs LieConformalAlgebraWithStructureCoefficients algebras.lie_conformal_algebras.lie_conformal_algebra_with_basis LieConformalAlgebraWithBasis categories.lambda_bracket_algebras_with_basis LambdaBracketAlgebrasWithBasis.ElementMethods.index

### lie-conformal-algebras.freely-generated
kind: constructor
statement: A Lie conformal algebra with a chosen set of generators G such that V = R[T]⊗span(G) ⊕ Z with Z spanned by central elements killed by T.
as-functor: Chosen data; functor to Lie conformal algebras forgetting G and Z.
why: none
origin: native
compute: no computation; projection of an element to its generator components
engines: Sage: sage.algebras.lie_conformal_algebras.freely_generated_lie_conformal_algebra FreelyGeneratedLieConformalAlgebra.{central_elements, lie_conformal_algebra_generators} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/freely_generated_lie_conformal_algebra.html), sage.algebras.lie_conformal_algebras.finitely_freely_generated_lca FinitelyFreelyGeneratedLCA.central_elements (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/finitely_freely_generated_lca.html), sage.categories.finitely_generated_lambda_bracket_algebras FinitelyGeneratedLambdaBracketAlgebras.ParentMethods.{gen, ngens} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finitely_generated_lambda_bracket_algebras.html)
formal: new
needs: lie-conformal-algebras.from-structure-coefficients
test: the Virasoro algebra has G = {L}, Z = R·c; not: a Lie conformal algebra with nonzero T-torsion elements outside the centre exists over a field of characteristic 0.
from: cat:lambda_bracket_algebras_with_basis:LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra op:finitely_generated_lambda_bracket_algebras:FinitelyGeneratedLambdaBracketAlgebras.ParentMethods.gen op:finitely_generated_lambda_bracket_algebras:FinitelyGeneratedLambdaBracketAlgebras.ParentMethods.ngens cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.finitely_freely_generated_lca FinitelyFreelyGeneratedLCA algebras.lie_conformal_algebras.freely_generated_lie_conformal_algebra FreelyGeneratedLieConformalAlgebra categories.lie_conformal_algebras_with_basis LieConformalAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra categories.lambda_bracket_algebras_with_basis LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra

### lie-conformal-algebras.ideal-quotient
kind: universal
statement: An R[T]-submodule I with v_(n)i ∈ I for all v, n is an ideal; V/I has a unique structure making V → V/I a homomorphism, universal for homomorphisms killing I.
as-functor: Quotients in the category, created on R[T]-modules. The ideal generated by a set is the least one containing it.
why: none
origin: native
compute: finitely generated V over R[T] with R a computable field; saturate under products with generators
engines: Sage: sage.categories.lambda_bracket_algebras LambdaBracketAlgebras.ParentMethods.ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras.html)
formal: new
needs: lie-conformal-algebras.lambda-bracket 025.quotient
test: Virasoro modulo (c) has [L_λ L] = TL + 2λL; not: R[T]·TL + R·c is an ideal of the Virasoro algebra over Q.
from: op:lambda_bracket_algebras:LambdaBracketAlgebras.ParentMethods.ideal

### lie-conformal-algebras.annihilation-and-loop-lie-algebra
kind: functor
statement: Lie(V) = V[t,t^-1]/(T + d/dt)V[t,t^-1] with [a t^m, b t^n] = Σ_j binom(m,j) (a_(j)b) t^{m+n-j} is a Lie algebra; it is the algebra of Fourier modes a_{(m)} = a t^m.
as-functor: Functor from Lie conformal algebras to Lie_R; V/TV with bracket a_(0)b is a quotient functor of the same kind.
why: none
origin: native
compute: V freely generated; normal form of modes by moving T
engines: none
formal: new
needs: lie-conformal-algebras.lambda-bracket lie-algebras.forget-to-modules
test: for the Virasoro conformal algebra over Q, Lie(V) is lie-algebras.virasoro with central element c t^-1; not: Lie(V) is finite dimensional for V free of rank 1.
from: none

### lie-conformal-algebras.abelian
kind: constructor
statement: Every R[T]-module V with [a_λ b] = 0; the functor R[T]-Mod → Lie conformal algebras is fully faithful with left adjoint V ↦ V/(submodule generated by all products).
as-functor: Fully faithful functor with left adjoint (abelianization).
why: none
origin: native
compute: no computation
engines: Sage: sage.algebras.lie_conformal_algebras.abelian_lie_conformal_algebra AbelianLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/abelian_lie_conformal_algebra.html)
formal: new
needs: lie-conformal-algebras.forget-to-modules
test: the abelianization of the Virasoro algebra over Q is 0, since L_(1)L = 2L and L_(3)L = c/2; not: the abelianization of Vir over Q is Q[T].
from: cap:algebras.lie-conformal-structure

### lie-conformal-algebras.virasoro
kind: constructor
statement: R[T]·L ⊕ R·c with [L_λ L] = TL + 2λL + (λ³/12) c over a Q-algebra R; in divided powers L_(0)L = TL, L_(1)L = 2L, L_(3)L = c/2.
as-functor: Object natural in the base ring.
why: Q-algebra: coefficient 1/2 in L_(3)L; over rings where 2 is not invertible rescale c
origin: native
compute: all computable R
engines: Sage: sage.algebras.lie_conformal_algebras.virasoro_lie_conformal_algebra VirasoroLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/virasoro_lie_conformal_algebra.html)
formal: new
needs: lie-conformal-algebras.from-structure-coefficients
test: L_(3)L = c/2; not: L_(2)L ≠ 0.
from: cap:algebras.lie-conformal-structure

### lie-conformal-algebras.current-affine
kind: constructor
statement: For a Lie algebra g over R with an invariant symmetric form (,), Cur(g) = R[T]⊗g ⊕ R·K with [a_λ b] = [a,b] + λ(a,b)K, K central. For g simple with the normalized form this is the affine Lie conformal algebra.
as-functor: Functor from Lie algebras with invariant form (homomorphisms that are isometries) to Lie conformal algebras.
why: none
origin: native
compute: g with computable bracket and form
engines: Sage: sage.algebras.lie_conformal_algebras.affine_lie_conformal_algebra AffineLieConformalAlgebra.cartan_type (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/affine_lie_conformal_algebra.html)
formal: new for the conformal algebra ; mathlib LieAlgebra.LoopAlgebra.twoCocycleOfBilinear (the 2-cocycle on the loop algebra of g, for the comparison with the affine Lie algebra)
needs: lie-conformal-algebras.from-structure-coefficients lie-algebras.bracket
test: for sl_2, e_(0)f = h and e_(1)f = K; not: e_(1)e = K.
from: cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.affine_lie_conformal_algebra AffineLieConformalAlgebra

### lie-conformal-algebras.free-bosons
kind: constructor
statement: For an R-module M with symmetric bilinear form B, R[T]⊗M ⊕ R·K with [a_λ b] = λ B(a,b) K: lie-conformal-algebras.current-affine of the abelian Lie algebra M.
as-functor: Functor from symmetric bilinear modules with isometries.
why: none
origin: derived lie-conformal-algebras.current-affine lie-algebras.is-abelian
compute: computable M, B
engines: Sage: sage.algebras.lie_conformal_algebras.free_bosons_lie_conformal_algebra FreeBosonsLieConformalAlgebra.gram_matrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/free_bosons_lie_conformal_algebra.html)
formal: new
needs: lie-conformal-algebras.current-affine
test: for rank 1 and B = (1), α_(1)α = K; not: α_(0)α ≠ 0.
from: cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.free_bosons_lie_conformal_algebra FreeBosonsLieConformalAlgebra

### lie-conformal-algebras.weyl-beta-gamma
kind: constructor
statement: For an R-module M with alternating form ω, R[T]⊗M ⊕ R·K with [a_λ b] = ω(a,b)K (λ-degree 0); for M = R^{2n} with standard ω it is the Weyl (βγ, bosonic ghost) algebra; a grading with deg β + deg γ = 1 is extra data.
as-functor: Functor from alternating bilinear modules with isometries.
why: none
origin: native
compute: computable M, ω
engines: Sage: sage.algebras.lie_conformal_algebras.weyl_lie_conformal_algebra WeylLieConformalAlgebra.gram_matrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/weyl_lie_conformal_algebra.html), sage.algebras.lie_conformal_algebras.bosonic_ghosts_lie_conformal_algebra BosonicGhostsLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/bosonic_ghosts_lie_conformal_algebra.html)
formal: new
needs: lie-conformal-algebras.from-structure-coefficients
test: β_(0)γ = K = -γ_(0)β; not: β_(1)γ = K.
from: cap:algebras.lie-conformal-structure; Sage names of the same operation: algebras.lie_conformal_algebras.weyl_lie_conformal_algebra WeylLieConformalAlgebra

### lie-conformal-algebras.graded
kind: constructor
statement: An H-grading: V = ⊕ V_Δ (Δ in an additive group containing Z) with T V_Δ ⊆ V_{Δ+1} and a_(n)b of weight Δ_a + Δ_b - n - 1. It is chosen data; morphisms preserve weights.
as-functor: Functor forgetting the grading, to Lie conformal algebras.
why: none
origin: native
compute: homogeneous generators with given weights; check of the table
engines: Sage: sage.algebras.lie_conformal_algebras.graded_lie_conformal_algebra GradedLieConformalAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_conformal_algebras/graded_lie_conformal_algebra.html), sage.categories.graded_lie_conformal_algebras GradedLieConformalAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/graded_lie_conformal_algebras.html), sage.categories.lambda_bracket_algebras_with_basis LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Graded.ParentMethods.degree_on_basis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras_with_basis.html)
formal: new
needs: lie-conformal-algebras.lambda-bracket
test: L has weight 2 and c weight 0 in the Virasoro algebra; not: T preserves weights.
from: cat:finitely_generated_lambda_bracket_algebras:FinitelyGeneratedLambdaBracketAlgebras.Graded cat:finitely_generated_lie_conformal_algebras:FinitelyGeneratedLieConformalAlgebras.Graded cat:graded_lie_conformal_algebras:GradedLieConformalAlgebras cat:lambda_bracket_algebras_with_basis:LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Graded cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Graded cat:lie_conformal_algebras_with_basis:LieConformalAlgebrasWithBasis.Graded op:lambda_bracket_algebras_with_basis:LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Graded.ParentMethods.degree_on_basis cap:algebras.lie-conformal-structure; Sage names of the same operation: categories.finitely_generated_lambda_bracket_algebras FinitelyGeneratedLambdaBracketAlgebras.Graded categories.finitely_generated_lie_conformal_algebras FinitelyGeneratedLieConformalAlgebras.Graded categories.lie_conformal_algebras_with_basis LieConformalAlgebrasWithBasis.{Graded, FinitelyGeneratedAsLambdaBracketAlgebra.Graded} categories.lambda_bracket_algebras_with_basis LambdaBracketAlgebrasWithBasis.FinitelyGeneratedAsLambdaBracketAlgebra.Graded
