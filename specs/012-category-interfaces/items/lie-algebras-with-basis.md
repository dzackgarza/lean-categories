# lie-algebras-with-basis: Lie algebras with a chosen basis
objects: A Lie algebra L over a commutative ring R whose module is free, together with a chosen basis b: I → L indexed by a set I; the bracket is then the family of structure constants c_ij^k with [b_i,b_j] = Σ_k c_ij^k b_k, finitely supported in k.
morphisms: Two categories share these objects: homomorphisms of the underlying Lie algebras (the basis is only used for coordinates), and based maps sending basis vectors to basis vectors. lie-algebras-with-basis.forget-basis is defined on both; structure constants are invariant only for the second.
kind: chosen
paired-with: lie-algebras; lie-algebras-with-basis.forget-basis
equality: Elements: equality of coordinates, decidable when equality in R is. Objects with the same constants are equal as based algebras; isomorphism forgetting the basis is lie-algebras.is-isomorphic-finite-dimensional.
forgets-to: lie-algebras-with-basis.forget-basis lie-algebras-with-basis.forget-to-based-modules
parallel-routes: lie-algebras-with-basis.forget-basis followed by lie-algebras.forget-to-modules, and lie-algebras-with-basis.forget-to-based-modules followed by forgetting the basis: cell lie-algebras-with-basis.forgetful-square, whose components are identities of the underlying module

### lie-algebras-with-basis.forget-basis
kind: functor
statement: Sends (L,b) to L and a homomorphism to itself. It is full and faithful for all homomorphisms, and its essential image is the Lie algebras that are free modules.
as-functor: Functor from based Lie algebras (all homomorphisms) to Lie_R.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras_with_basis.html)
formal: new projection of the pair (LieAlgebra, Module.Basis)
needs: lie-algebras.forget-to-modules
test: the two based algebras (sl_2, (e,f,h)) and (sl_2, (f,e,h)) have the same image; not: every Lie algebra over Z is in the essential image (Z/2 with zero bracket is not).
from: cat:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis op:lie_algebras_with_basis:LieAlgebrasWithBasis.ParentMethods.dimension cat:lie_algebras_with_basis:LieAlgebrasWithBasis

### lie-algebras-with-basis.forget-to-based-modules
kind: functor
statement: Sends (L,b) to the module of L with the basis b, forgetting the bracket. Coordinates x ↦ (x_i) are those of the based module.
as-functor: Functor from based Lie algebras to based modules (054), identity on underlying sets and on the index set.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis.ParentMethods.{module, from_vector} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras_with_basis.html), sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis.ElementMethods.to_vector, sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.to_vector (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: mathlib Module.Basis, Module.Basis.repr (target objects and coordinates) ; new for the functor
needs: 054.basis 056.coordinates
test: the coordinates of [e,f] in (e,h,f) are (0,1,0); not: the coordinates of an element are the same in every basis.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.to_vector op:lie_algebras_with_basis:LieAlgebrasWithBasis.ElementMethods.to_vector op:lie_algebras_with_basis:LieAlgebrasWithBasis.ParentMethods.from_vector op:lie_algebras_with_basis:LieAlgebrasWithBasis.ParentMethods.module cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.lie_algebra_element StructureCoefficientsElement.to_vector algebras.lie_algebras.structure_coefficients LieAlgebraWithStructureCoefficients.{from_vector, module, term} algebras.lie_algebras.lie_algebra {LieAlgebra.term, LieAlgebra.get_order, LieAlgebraFromAssociative.Element.monomial_coefficients} algebras.lie_algebras.lie_algebra_element LieSubalgebraElementWrapper.monomial_coefficients

### lie-algebras-with-basis.forgetful-square
kind: cell
statement: The two functors based Lie algebras → R-Mod, forgetting the basis first or the bracket first, are equal on objects and arrows; the invertible 2-cell between them has identity components.
as-functor: Natural isomorphism lie-algebras.forget-to-modules ∘ lie-algebras-with-basis.forget-basis ≅ (forget basis) ∘ lie-algebras-with-basis.forget-to-based-modules.
why: none
origin: native
compute: identity maps; no computation
engines: none
formal: new reflexivity of the underlying module
needs: lie-algebras-with-basis.forget-basis lie-algebras-with-basis.forget-to-based-modules
test: for sl_2 with basis (e,h,f) both routes give Q³ with identity component; not: the component at sl_2 may be chosen to be multiplication by 2 and stay the declared cell.
from: none

### lie-algebras-with-basis.from-structure-constants
kind: constructor
statement: A family c_ij^k in R, finitely supported in k, defines a Lie algebra on the free module on I with [b_i,b_j] = Σ c_ij^k b_k if and only if c_ii^k = 0, c_ij^k = -c_ji^k and Σ_l (c_ij^l c_lk^m + c_jk^l c_li^m + c_ki^l c_lj^m) = 0 for all i,j,k,m.
as-functor: Bijection between such families and based Lie algebras with index set I; functorial for bijections of I and for ring maps R → S.
why: finitely supported in k: a sum of infinitely many basis vectors is not an element of a free module
origin: native
compute: I with decidable equality; the conditions are decidable for finite I and decidable equality in R
engines: Sage: sage.algebras.lie_algebras.structure_coefficients LieAlgebraWithStructureCoefficients (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/structure_coefficients.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.structure_coefficients (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.structure_coefficients LieAlgebraWithStructureCoefficients.structure_coefficients, sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis.ParentMethods.bracket_on_basis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras_with_basis.html); GAP: LieAlgebraByStructureConstants (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd), TestJacobi; Oscar: lie_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl), structure_constant_table
formal: new LieRing instance on Finsupp from an identity of structure constants
needs: lie-algebras.bracket 054.basis
test: c_12^3 = 1, c_21^3 = -1, others 0 gives the Heisenberg algebra; not: c_12^3 = c_21^3 = 1 over Q defines a Lie algebra.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.structure_coefficients op:lie_algebras_with_basis:LieAlgebrasWithBasis.ParentMethods.bracket_on_basis cap:algebras.lie-core-and-structure-coefficients

### lie-algebras-with-basis.adjoint-matrix
kind: map
statement: For I finite and x ∈ L the matrix ad(x)_{kj} = coefficient of b_k in [x,b_j], acting on column vectors. x ↦ matrix is a homomorphism L → gl_I(R).
as-functor: lie-algebras.adjoint-action followed by the comparison End(L) ≅ Mat_I(R) for the chosen basis; conjugated by the base change matrix when the basis changes.
why: finite I: a matrix has finite index sets in matrices-r
origin: derived lie-algebras-with-basis.forget-basis lie-algebras.adjoint-action
compute: finite I, computable R
engines: Oscar: adjoint_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: AdjointMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.adjoint_matrix (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: mathlib LieAlgebra.ad, LinearMap.toMatrix
needs: lie-algebras.adjoint-action matrices-r.matrix
test: in sl_2 with basis (e,h,f), ad(h) = diag(2,0,-2); not: ad(h) = diag(1,0,-1).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.adjoint_matrix

### lie-algebras-with-basis.pbw-basis
kind: theorem
statement: Poincaré-Birkhoff-Witt: if L has basis (b_i) with I totally ordered, the ordered monomials b_{i_1}···b_{i_k}, i_1 ≤ … ≤ i_k, form a basis of U(L); in particular L → U(L) is injective and gr U(L) ≅ Sym(L).
as-functor: Natural isomorphism Sym(L) ≅ gr U(L) of functors on Lie algebras that are free modules; the monomial basis itself is natural only for order-preserving based maps.
why: free module: for general R-modules L the map L → U(L) can fail to be injective; total order on I: chosen data that defines "ordered monomial"
origin: native
compute: I computable with computable order; straightening b_j b_i = b_i b_j + [b_j,b_i]
engines: Sage: sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis.ParentMethods.pbw_basis (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras_with_basis.html), sage.categories.lie_algebras_with_basis LieAlgebrasWithBasis.ElementMethods.lift, sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis.lie_algebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html), sage.algebras.lie_algebras.free_lie_algebra FreeLieAlgebra.Lyndon.pbw_basis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/free_lie_algebra.html); GAP: UniversalEnvelopingAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gi); Oscar: universal_enveloping_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: lean-categories LeanCategories/Algebra/PBWFiltrationData.lean (pbwFiltrationData, PBWGradedPieceData: only the filtration of U(L) and its graded pieces) ; new for the theorem: basis of UniversalEnvelopingAlgebra indexed by Multiset I
needs: lie-algebras.universal-enveloping-algebra
test: in U(sl_2), f·e = e·f - h; not: the monomials e·f and f·e are both basis elements for the order e < h < f.
from: op:lie_algebras_with_basis:LieAlgebrasWithBasis.ElementMethods.lift op:lie_algebras_with_basis:LieAlgebrasWithBasis.ParentMethods.pbw_basis cap:algebras.lie-enveloping-and-center cap:algebras.lie-standard-families

### lie-algebras-with-basis.casimir-element
kind: method
statement: Let κ be a nondegenerate invariant symmetric form on L with finite basis b_i and dual basis b^i. The element Ω = Σ b_i b^i ∈ U(L) is central and does not depend on the basis; for finite-dimensional semisimple L in characteristic 0 the Killing form is the default choice. Higher elements of order k come from trace tensors.
as-functor: Element of lie-algebras.invariant-ring-of-enveloping-algebra depending on (L,κ); natural for isometric isomorphisms.
why: finite basis: the sum must be finite; nondegenerate: dual basis exists
origin: native
compute: finite I over a computable field or when the Gram matrix is invertible
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.casimir_element (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis.casimir_element (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html)
formal: lean-categories LeanCategories/Algebra/CasimirData.lean (casimirElementFromDualFamilies: the sum for given families) ; new for centrality, independence of the basis and higher elements
needs: lie-algebras.killing-form lie-algebras-with-basis.pbw-basis
test: for the trace form of sl_2, Ω = ef + fe + h²/2; not: ef + fe is central in U(sl_2(Q)).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.casimir_element cap:algebras.lie-enveloping-and-center

### lie-algebras-with-basis.lyndon-hall-basis
kind: theorem
statement: For a totally ordered set X the standard bracketings of Lyndon words on X form a basis of the free Lie algebra F(X) over every R; so does every Hall set. In degree n for |X| = m there are (1/n) Σ_{d|n} μ(d) m^{n/d} basis elements.
as-functor: Section of lie-algebras-with-basis.forget-basis on free Lie algebras of ordered sets; natural for order isomorphisms only.
why: finite m: only for the counting formula, which counts words
origin: native
compute: X with decidable total order; Duval factorization and standard factorization; Hall sets recursively
engines: Sage: sage.algebras.lie_algebras.free_lie_algebra FreeLieAlgebraBases (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/free_lie_algebra.html), sage.algebras.lie_algebras.free_lie_algebra is_lyndon, sage.algebras.lie_algebras.free_lie_algebra FreeLieBasis_abstract.graded_dimension, sage.algebras.lie_algebras.free_lie_algebra FreeLieAlgebra.Hall.graded_basis
formal: new basis of FreeLieAlgebra
needs: lie-algebras.free
test: for |X| = 2 the dimensions in degrees 1 to 5 are 2, 1, 2, 3, 6; not: the dimension in degree 4 is 4.
from: cap:algebras.lie-core-and-structure-coefficients cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.lie_algebra_element LieBracket.to_word

### lie-algebras-with-basis.as-associative-structure
kind: functor
statement: The bracket of a based Lie algebra of finite rank read as the multiplication of a non-associative algebra on the same based module: the functor to based magmatic algebras that forgets the identities of the bracket.
as-functor: Functor from based Lie algebras to based non-associative R-algebras, fully faithful on homomorphisms.
why: finite rank: in the source the target category has finite bases; the functor exists for every I
origin: native
compute: no computation
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.as_finite_dimensional_algebra (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: mathlib LieRing.toNonUnitalNonAssocRing (the bracket as multiplication on the same group) ; new for the functor on based algebras
needs: lie-algebras-with-basis.from-structure-constants
test: in the algebra from sl_2, e·e = 0 and e·f = h; not: that algebra is associative.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.as_finite_dimensional_algebra

### lie-algebras-with-basis.standard-bases-of-families
kind: constructor
statement: Chosen bases of the named families: matrix units E_ij of gl_n; E_ij (i≠j), E_ii - E_{i+1,i+1} of sl_n; p_i, q_i, z of Heisenberg algebras; d_n (and c) of Witt and Virasoro algebras; Chevalley generators and root vectors of split semisimple algebras.
as-functor: Objects of based Lie algebras lying over lie-algebras.classical-families, lie-algebras.heisenberg, lie-algebras.virasoro and lie-algebras.from-cartan-matrix.
why: finite n: matrix units for finite matrices
origin: native
compute: all cases; explicit structure constants
engines: Sage: sage.algebras.lie_algebras.classical_lie_algebra ClassicalMatrixLieAlgebra.{e, f, h, epsilon, simple_root, highest_root_basis_elt, cartan_type} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html); Oscar: chevalley_basis (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl); GAP: ChevalleyBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: new, for mathlib LieAlgebra.IsKilling.rootSystem in the split semisimple case
needs: lie-algebras.classical-families lie-algebras.heisenberg lie-algebras.from-cartan-matrix
test: the based algebra sl_3 has 8 basis elements; not: E_11, E_22, E_33 are part of the basis of sl_3.
from: cap:algebras.lie-standard-families
