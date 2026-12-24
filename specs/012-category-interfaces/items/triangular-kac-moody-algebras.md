# triangular-kac-moody-algebras: Lie algebras with a chosen triangular decomposition
objects: A Lie algebra g over a field K of characteristic 0 with subalgebras n⁻, h, n⁺, h abelian and acting diagonalizably, g = n⁻ ⊕ h ⊕ n⁺, simple generators e_i ∈ n⁺, f_i ∈ n⁻ (i ∈ I) of weights ±α_i generating n^±, and the anti-involution τ exchanging e_i and f_i and fixing h.
morphisms: Homomorphisms mapping e_i, f_i to e_{φ(i)}, f_{φ(i)} for an injection φ of index sets and h into h.
kind: chosen
paired-with: kac-moody-algebras; triangular-kac-moody-algebras.forget-triangular
equality: Elements as in g; two triangular decompositions of the same g are equal when the subalgebras and generators agree.
forgets-to: triangular-kac-moody-algebras.forget-triangular triangular-kac-moody-algebras.to-cartan-datum
parallel-routes: none

### triangular-kac-moody-algebras.forget-triangular
kind: functor
statement: Forgets h, n^± and the generators.
as-functor: Faithful functor to Lie_K with values in kac-moody-algebras when the matrix is a generalized Cartan matrix; not full: inner automorphisms move h.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html)
formal: new
needs: kac-moody-algebras.inclusion
test: (sl_2, standard) and (sl_2, e and f exchanged with h ↦ -h) have the same image; not: the functor is full.
from: cat:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras cat:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.FiniteDimensional; Sage names of the same operation: categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.FiniteDimensional

### triangular-kac-moody-algebras.to-cartan-datum
kind: functor
statement: For α_i linearly independent, α_i([e_i,f_i]) ≠ 0 and ad e_i, ad f_i locally nilpotent: sends g to the generalized Cartan matrix a_ij = α_j([e_i,f_i]) after normalizing α_i([e_i,f_i]) = 2, indexed by I.
as-functor: Functor to the groupoid of generalized Cartan matrices on isomorphisms; inverse to kac-moody-algebras.from-gcm up to isomorphism when h is a minimal realization and no nonzero ideal of g meets h in 0.
why: α_i([e_i,f_i]) ≠ 0: in a Heisenberg algebra with derivation [e,f] is central and the diagonal entry is 0; locally nilpotent: the contragredient algebra of any complex matrix with diagonal 2 has such a decomposition, with a_ij not a nonpositive integer
origin: native
compute: evaluate roots on coroots
engines: Sage: sage.categories.kac_moody_algebras KacMoodyAlgebras.ParentMethods.cartan_type (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kac_moody_algebras.html); Oscar: cartan_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: mathlib RootPairing.Base.cartanMatrix
needs: triangular-kac-moody-algebras.triangular-decomposition cartan-types.generalized-cartan-matrix
test: standard sl_3 gives (2,-1;-1,2); not: g and its image under a permutation of I give equal matrices for type B2.
from: op:kac_moody_algebras:KacMoodyAlgebras.ParentMethods.cartan_type

### triangular-kac-moody-algebras.triangular-decomposition
kind: method
statement: The three projections of g onto n⁻, h, n⁺, and the induced isomorphism of vector spaces U(g) ≅ U(n⁻)⊗U(h)⊗U(n⁺) by multiplication. A basis element of g lies in exactly one part.
as-functor: Natural decomposition of triangular-kac-moody-algebras.forget-triangular as functor to vector spaces.
why: none
origin: native
compute: weights of a homogeneous element; read off
engines: Sage: sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.ElementMethods.part (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html)
formal: new
needs: triangular-kac-moody-algebras.forget-triangular lie-algebras-with-basis.pbw-basis
test: f + 2h has zero n⁺ part; not: n⁺ ⊕ n⁻ is a subalgebra of sl_2.
from: op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.ElementMethods.part

### triangular-kac-moody-algebras.chevalley-generators
kind: map
statement: The families e, f: I → g and h_i = [e_i,f_i].
as-functor: Elements of g indexed by I: maps from the discrete set I to the underlying set of g; natural for the morphisms of this category.
why: none
origin: native
compute: lookup
engines: Sage: sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.ParentMethods.{e, f} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html); GAP: ChevalleyBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: new, for mathlib Matrix.ToLieAlgebra
needs: triangular-kac-moody-algebras.triangular-decomposition
test: [h_i,e_i] = 2e_i; not: [e_i,f_j] = h_i for i ≠ j.
from: op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.ParentMethods.e op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.ParentMethods.f

### triangular-kac-moody-algebras.transpose
kind: map
statement: The linear map τ: g → g with τ(e_i) = f_i, τ(f_i) = e_i, τ|_h = id and τ[x,y] = [τy,τx]; it extends to an anti-automorphism of U(g). ω = -τ is the Chevalley involution.
as-functor: Natural involution of the functor to vector spaces; an isomorphism g ≅ g^op in this category.
why: none
origin: native
compute: by weight, on brackets of generators
engines: Sage: sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.FiniteDimensional.ElementMethods.transpose (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html), sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.FiniteDimensional.ParentMethods.transpose
formal: new ; mathlib RootPairing.GeckConstruction.ωConj (finite type only: the conjugation exchanging e_i and f_i)
needs: triangular-kac-moody-algebras.chevalley-generators
test: on gl_n matrices τ is the matrix transpose; not: τ is a homomorphism of Lie algebras for sl_2.
from: op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.FiniteDimensional.ElementMethods.transpose op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.FiniteDimensional.ParentMethods.transpose cap:algebras.lie-enveloping-and-center; Sage names of the same operation: algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasisSemisimpleLieAlgebra.transpose

### triangular-kac-moody-algebras.weyl-group-of
kind: method
statement: Under the hypotheses of triangular-kac-moody-algebras.to-cartan-datum: the group generated by r_i(λ) = λ - λ(h_i)α_i on h*, with chosen generators r_i, a Coxeter system with m_ij = 2,3,4,6,∞ for a_ij a_ji = 0,1,2,3,≥4.
as-functor: Functor to coxeter-systems on isomorphisms.
why: the hypotheses make a_ij integers ≤ 0 for i ≠ j; otherwise r_ir_j can have other orders
origin: derived triangular-kac-moody-algebras.to-cartan-datum weyl-groups.from-root-datum
compute: matrices acting on h*
engines: Sage: sage.categories.kac_moody_algebras KacMoodyAlgebras.ParentMethods.weyl_group (https://doc.sagemath.org/html/en/reference/categories/sage/categories/kac_moody_algebras.html)
formal: mathlib RootPairing.weylGroup (of a root pairing, so with the real roots as given data), CartanMatrix.Realisation.weylGroup (from simple roots and coroots, finite type) ; new for the group of an arbitrary generalized Cartan matrix and its Coxeter system
needs: triangular-kac-moody-algebras.to-cartan-datum weyl-groups.from-root-datum
test: the Weyl group of affine sl_2 is infinite dihedral; not: that of sl_3 has order 8.
from: op:kac_moody_algebras:KacMoodyAlgebras.ParentMethods.weyl_group
