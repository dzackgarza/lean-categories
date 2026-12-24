# lie-algebras: Lie algebras over a commutative ring
objects: A commutative ring R and an R-module L with an R-bilinear map [ , ]: L × L → L such that [x,x] = 0 for every x and [x,[y,z]] + [y,[z,x]] + [z,[x,y]] = 0. No basis, no finiteness and no field hypothesis is part of the object.
morphisms: R-linear maps f: L → L' with f([x,y]) = [f x, f y]. The base ring is fixed; change of base is the functor lie-algebras.base-change.
kind: both-none
paired-with: none; a chosen module basis is the separate category lie-algebras-with-basis, with functor lie-algebras-with-basis.forget-basis; a chosen grading is graded-lie-algebras
equality: Elements: equality of the module L. Morphisms: equal on a generating set of the Lie algebra (lie-algebras.equality-of-maps). Subalgebras and ideals: mutual containment of submodules. Isomorphism of Lie algebras is a separate question (lie-algebras.is-isomorphic-finite-dimensional).
forgets-to: lie-algebras.forget-to-modules
parallel-routes: none

### lie-algebras.forget-to-modules
kind: functor
statement: U: Lie_R → R-Mod sends (L,[ , ]) to its R-module L and a homomorphism to its linear map. U is faithful and reflects isomorphisms; it is not full, because a linear map need not preserve brackets.
as-functor: Functor from Lie algebras over R to modules over R; on arrows it forgets that the map preserves the bracket.
why: none
origin: native
compute: any Lie algebra; no computation, the underlying module data are read off
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.{module, from_vector} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.lie_algebras LieAlgebras.ElementMethods.to_vector, sage.categories.lie_algebras LieAlgebras, sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.from_vector (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: mathlib LieHom.toLinearMap
needs: 025.forget-to-sets
test: U applied to the identity of sl_2(Q) is the identity of Q^3; not: every linear endomorphism of sl_2(Q) is U of a Lie homomorphism (multiplication by 2 is not).
from: cat:lie_algebras:LieAlgebras op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.from_vector op:lie_algebras:LieAlgebras.ElementMethods.to_vector op:lie_algebras:LieAlgebras.ParentMethods.from_vector op:lie_algebras:LieAlgebras.ParentMethods.module

### lie-algebras.bracket
kind: method
statement: For a Lie algebra L the bracket is the R-linear map β: L ⊗_R L → L, x ⊗ y ↦ [x,y]; it factors through the exterior square Λ²L because [x,x] = 0. For subspaces A, B of L the product space [A,B] is the submodule spanned by all [a,b].
as-functor: Natural transformation β: Λ² ∘ U ⇒ U of functors Lie_R → R-Mod; naturality is preservation of brackets.
why: none
origin: native
compute: any L whose module operations are computable and whose bracket is given on generators; bilinear expansion
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.bracket (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.lie_algebras LieAlgebras.ElementMethods.bracket, sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.product_space (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.lie_algebra_element StructureCoefficientsElement.bracket (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/lie_algebra_element.html); Oscar: bracket (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl); GAP: ProductSpace (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: mathlib LieModule.toModuleHom, LieSubmodule.lieIdeal_oper_eq_span (the bracket as a linear map on the tensor product, and the span form of the product of an ideal with a Lie submodule) ; new (the factorisation through the exterior square and the product of two arbitrary submodules)
needs: 025.tensor lie-algebras.forget-to-modules
test: in sl_2(Q), [e,f] = h and [f,e] = -h; not: [e,f] = [f,e].
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.product_space op:lie_algebras:LieAlgebras.ElementMethods.bracket op:lie_algebras:LieAlgebras.ParentMethods.bracket cap:algebras.lie-core-and-structure-coefficients cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.lie_algebra_element * algebras.lie_algebras.heisenberg HeisenbergAlgebra_abstract.bracket_on_basis

### lie-algebras.from-associative-algebra
kind: functor
statement: For an associative unital R-algebra A, the module A with [a,b] = ab - ba is a Lie algebra A^-. The Jacobi identity follows from associativity.
as-functor: Functor Alg_R → Lie_R, A ↦ A^-, sending an algebra homomorphism to the same linear map. Its composite with lie-algebras.forget-to-modules equals 075.forget-to-modules.
why: none
origin: native
compute: any A with computable multiplication; two products and one difference
engines: Sage: sage.algebras.lie_algebras.lie_algebra LieAlgebraFromAssociative.associative_algebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/lie_algebra.html), sage.algebras.lie_algebras.lie_algebra {LieAlgebra, LieAlgebraFromAssociative, MatrixLieAlgebraFromAssociative}; GAP: LieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd), LieObject (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/liefam.gd); Oscar: lie_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl)
formal: mathlib LieRing.ofAssociativeRing
needs: 075.forget-to-modules
test: in M_2(Q)^-, [E_12,E_21] = E_11 - E_22; not: A^- is abelian only if A is a field (every commutative algebra gives an abelian A^-).
from: cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.lie_algebra_element LieObject

### lie-algebras.universal-enveloping-algebra
kind: universal
statement: U(L) = T(L)/(x⊗y - y⊗x - [x,y]) with the Lie map ι: L → U(L)^-. For every associative algebra A and Lie map φ: L → A^- there is exactly one algebra map φ̂: U(L) → A with φ̂ ι = φ.
as-functor: Functor U: Lie_R → Alg_R left adjoint to lie-algebras.from-associative-algebra; ι is the unit. A Lie map f induces U(f) sending ι(x) to ι(f x).
why: none
origin: native
compute: computable when L is a free module with a known ordered basis and structure constants (then ordered monomials are normal forms); otherwise a presentation only
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.{universal_enveloping_algebra, lift} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.lie_algebras LieAlgebras.ElementMethods.lift, sage.categories.lie_algebras LiftMorphism, sage.algebras.lie_algebras.lie_algebra LiftMorphismToAssociative.{preimage, section} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/lie_algebra.html); GAP: UniversalEnvelopingAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gi); Oscar: universal_enveloping_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: mathlib UniversalEnvelopingAlgebra, UniversalEnvelopingAlgebra.lift, UniversalEnvelopingAlgebra.lift_unique, UniversalEnvelopingAlgebra.hom_ext
needs: lie-algebras.from-associative-algebra 075.free-algebra
test: U of the abelian Lie algebra Q^2 is the polynomial ring Q[x,y]; not: U(sl_2(Q)) is commutative.
from: cat:lie_algebras:LiftMorphism op:lie_algebras:LieAlgebras.ElementMethods.lift op:lie_algebras:LieAlgebras.ParentMethods.lift op:lie_algebras:LieAlgebras.ParentMethods.universal_enveloping_algebra cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.lie_algebra LieAlgebraFromAssociative.Element.lift_associative

### lie-algebras.enveloping-hopf-structure
kind: map
statement: The Lie maps x ↦ x⊗1 + 1⊗x, x ↦ 0 and x ↦ -x extend by lie-algebras.universal-enveloping-algebra to algebra maps Δ: U(L) → U(L)⊗U(L), ε: U(L) → R and an anti-automorphism S; they make U(L) a cocommutative Hopf algebra.
as-functor: Lifts U: Lie_R → Alg_R to a functor from Lie algebras to cocommutative Hopf algebras over R; a Lie map gives a Hopf algebra map.
why: none
origin: native
compute: whenever multiplication in U(L) is computable; multiplicative extension from L
engines: Sage: sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html)
formal: new built from UniversalEnvelopingAlgebra.lift and the tensor product of algebras
needs: lie-algebras.universal-enveloping-algebra 025.tensor
test: Δ(xy) = xy⊗1 + x⊗y + y⊗x + 1⊗xy for x,y in L; not: S(xy) = xy for all x,y in L (S(xy) = yx).
from: cap:algebras.lie-enveloping-and-center

### lie-algebras.free
kind: universal
statement: For a set X the free Lie algebra F(X) over R with X → F(X): every map from X to a Lie algebra L extends to exactly one Lie homomorphism F(X) → L. F(X) is a free R-module, and is the Lie subalgebra of the free associative algebra generated by X.
as-functor: Functor Set → Lie_R left adjoint to the composite of lie-algebras.forget-to-modules and 025.forget-to-sets; functorial for every map of sets.
why: none
origin: native
compute: X any set with decidable equality; Lyndon or Hall words give a basis, brackets rewritten to it
engines: Sage: sage.algebras.lie_algebras.free_lie_algebra FreeLieAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/free_lie_algebra.html), sage.algebras.lie_algebras.free_lie_algebra FreeLieAlgebra.{Hall, Lyndon, lie_algebra_generators}; GAP: FreeLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib FreeLieAlgebra, FreeLieAlgebra.lift, FreeLieAlgebra.lift_unique, FreeLieAlgebra.universalEnvelopingEquivFreeAlgebra (the universal property, and the enveloping algebra is the free associative algebra) ; new (freeness as a module and the embedding into the free associative algebra)
needs: lie-algebras.forget-to-modules 075.free-algebra
test: F({x}) is the abelian Lie algebra R of rank 1; not: F({x,y}) over Q has finite rank.
from: cap:algebras.lie-core-and-structure-coefficients cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.lie_algebra {FinitelyGeneratedLieAlgebra, InfinitelyGeneratedLieAlgebra, LieAlgebraWithGenerators} algebras.lie_algebras.lie_algebra_element {FreeLieAlgebraElement, LieBracket, LieGenerator, GradedLieBracket, LyndonBracket}

### lie-algebras.free-forgetful-adjunction
kind: universal
statement: For X a set and L a Lie algebra the restriction map Hom_Lie(F(X), L) → Hom_Set(X, L) is a bijection; the inverse evaluates a bracket word at the chosen elements of L.
as-functor: Natural isomorphism of functors Set^op × Lie_R → Set; unit X → F(X), counit F(L) → L evaluation of formal brackets.
why: none
origin: native
compute: evaluation is computable whenever the bracket of L is; induction on the bracket word
engines: Sage: sage.algebras.lie_algebras.morphism LieAlgebraMorphism_from_generators (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/morphism.html)
formal: mathlib FreeLieAlgebra.lift, FreeLieAlgebra.hom_ext (the bijection for each set and Lie algebra)
needs: lie-algebras.free
test: the map F({x,y}) → sl_2(Q) with x ↦ e, y ↦ f is surjective; not: it is injective.
from: cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.morphism {LieAlgebraHomset, LieAlgebraHomomorphism_im_gens} algebras.lie_algebras.morphism LieAlgebraHomomorphism_im_gens.{base_map, im_gens}

### lie-algebras.hom-from-presentation
kind: constructor
statement: Let L = F(X)/I with I the ideal generated by relators r_j, and let g: X → L' be a map. If the induced map F(X) → L' kills every r_j, there is exactly one homomorphism L → L' extending g; otherwise there is none.
as-functor: Mediator of the quotient lie-algebras.quotient applied to the free object; natural in L' for post-composition with homomorphisms.
why: finitely many relators: computability only, the statement holds for all sets of relators
origin: native
compute: finitely many generators and relators and decidable equality in L'; evaluate each relator
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.morphism (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/AlgebraicStatistics/src/DiscreteGraphicalModels.jl), is_welldefined (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebraHom.jl); GAP: AlgebraHomomorphismByImages (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alghom.gd)
formal: mathlib FreeLieAlgebra.lift, LieSubmodule.instHasQuotient
needs: lie-algebras.free-forgetful-adjunction lie-algebras.quotient
test: for L = <h,e | [h,e] = 2e>, h ↦ h, e ↦ e defines a map to sl_2(Q); not: h ↦ e, e ↦ h does.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.morphism cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.lie_algebra_element LieAlgebraElementWrapper

### lie-algebras.subalgebra
kind: constructor
statement: For a subset S of L the Lie subalgebra <S> is the smallest submodule containing S and closed under the bracket, with its inclusion into L. A map M → L factors through <S> exactly when its image lies in <S>.
as-functor: Closure operator on the subset lattice of L; a homomorphism f: L → L' satisfies f(<S>) = <f(S)>, so it is natural for all homomorphisms.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID: iterate brackets of generators until the span is stable
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.subalgebra (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.subalgebra (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.subalgebra LieSubalgebra_finite_dimensional_with_basis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/subalgebra.html); Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Morphisms/simplified_complexes.jl); GAP: Subalgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: mathlib LieSubalgebra.lieSpan, LieSubalgebra.lieSpan_le
needs: 028.submodule
test: in sl_2(Q), <{e,f}> is all of sl_2; not: <{e,h}> is all of sl_2 (it has dimension 2).
from: cat:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.Subobjects op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.subalgebra op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.Subobjects.ParentMethods.ambient op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.Subobjects.ParentMethods.basis_matrix op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.Subobjects.ParentMethods.reduce op:lie_algebras:LieAlgebras.ParentMethods.subalgebra cap:algebras.lie-core-and-structure-coefficients; Sage names of the same operation: algebras.lie_algebras.subalgebra LieSubalgebra_finite_dimensional_with_basis.{basis_matrix, from_vector, leading_monomials, lie_algebra_generators, module} categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.Subobjects.ParentMethods.{ambient, basis_matrix, reduce} algebras.lie_algebras.lie_algebra_element LieSubalgebraElementWrapper

### lie-algebras.ideal
kind: constructor
statement: For a subset S of L the ideal (S) is the smallest submodule containing S with [L,(S)] ⊆ (S). Ideals form a complete modular lattice under sum and intersection.
as-functor: For a surjective homomorphism f, f((S)) = (f(S)); for an arbitrary f only f((S)) ⊆ (f(S)), so the operation is functorial for surjections.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID; saturate under ad of generators
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: ideal (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/DerivedPushforward.jl); GAP: Ideal (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ideal.gd)
formal: mathlib LieSubmodule.lieSpan, LieSubmodule.lieSpan_le, LieSubmodule.instIsModularLattice (Lie submodules of a Lie module; ideals are the Lie submodules of the algebra itself)
needs: lie-algebras.subalgebra
test: in the Heisenberg algebra over Q the ideal ([p,q]) has dimension 1; not: the ideal (p) there has dimension 1 (it is spanned by p and z).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.ideal op:lie_algebras:LieAlgebras.ParentMethods.ideal

### lie-algebras.is-ideal
kind: decision
statement: A submodule I ⊆ L is an ideal when [x,i] ∈ I for all x ∈ L, i ∈ I. Every ideal is a subalgebra; the converse fails.
as-functor: Truth value on the lattice of submodules of L, stable under preimages along every homomorphism and under images along surjections.
why: finitely generated: computability only
origin: native
compute: submodule membership decidable and L, I finitely generated modules; test brackets of generators
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.is_ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.subalgebra LieSubalgebra_finite_dimensional_with_basis.is_ideal (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/subalgebra.html); GAP: IsIdeal (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ideal.gd)
formal: mathlib LieIdeal, LieIdeal.toLieSubalgebra
needs: lie-algebras.bracket
test: the diagonal scalar matrices form an ideal of gl_2(Q); not: the upper triangular matrices form an ideal of gl_2(Q).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_ideal op:lie_algebras:LieAlgebras.ParentMethods.is_ideal cap:algebras.lie-core-and-structure-coefficients

### lie-algebras.kernel
kind: universal
statement: For f: L → L' the kernel {x : f x = 0} is an ideal of L and is the pullback of f along 0 → L'. Every map g: M → L with f g = 0 factors uniquely through it.
as-functor: Limit in Lie_R; created by lie-algebras.forget-to-modules, so it is computed on modules. Functor on the arrow category of Lie_R.
why: none
origin: derived lie-algebras.forget-to-modules 025.kernel
compute: as 025.kernel
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.ideal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Morphisms/simplified_complexes.jl)
formal: mathlib LieHom.ker (the kernel as an ideal) ; new (the universal property as a pullback along zero)
needs: 025.kernel
test: the kernel of the trace gl_2(Q) → Q is sl_2(Q); not: the kernel of ad: gl_2(Q) → gl(gl_2(Q)) is 0.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.ideal

### lie-algebras.image
kind: method
statement: For f: L → L' the image f(L) is a Lie subalgebra of L'; it is an ideal when f is surjective, and it need not be an ideal otherwise. f factors as L → L/ker f ≅ f(L) → L'.
as-functor: Functor on the arrow category of Lie_R to subobjects; the regular epi-mono factorization of Lie_R.
why: none
origin: derived lie-algebras.forget-to-modules 025.image
compute: as 025.image
engines: Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/FiniteRingUnits/src/Map.jl); GAP: Image (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd)
formal: mathlib LieHom.range, LieHom.quotKerEquivRange, LieHom.isIdealMorphism_of_surjective
needs: 025.image lie-algebras.quotient
test: the image of ad on the Heisenberg algebra over Q is abelian of dimension 2; not: the image of the inclusion of upper triangular matrices in gl_2(Q) is an ideal.
from: none

### lie-algebras.quotient
kind: universal
statement: For an ideal I of L the module L/I has exactly one bracket making p: L → L/I a homomorphism. Every homomorphism f: L → M with f(I) = 0 factors uniquely as f̄ p.
as-functor: Functor from pairs (L,I) with maps f, f(I) ⊆ I', to Lie_R; the underlying module is 025.quotient.
why: none
origin: native
compute: as 025.quotient; reduce representatives modulo I
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.quotient (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.quotient LieQuotient_finite_dimensional_with_basis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/quotient.html), sage.algebras.lie_algebras.quotient LieQuotient_finite_dimensional_with_basis.{defining_ideal, from_vector}
formal: mathlib LieSubmodule.Quotient.mk_bracket, LieHom.quotKerEquivRange (the bracket on the quotient by an ideal and the first isomorphism theorem) ; lean-categories LeanCategories/Homological/FreeLieCentralExtension.lean:49 (descent of a homomorphism to the quotient)
needs: 025.quotient lie-algebras.is-ideal
test: gl_2(Q)/Q·1 is isomorphic to sl_2(Q); not: gl_2(F_2)/F_2·1 is isomorphic to sl_2(F_2).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.quotient cap:algebras.lie-core-and-structure-coefficients

### lie-algebras.product
kind: universal
statement: For a family (L_i) of any size the product module ∏ L_i with componentwise bracket and the projections is the product in Lie_R; the submodule of finitely supported families is a subalgebra ⊕ L_i, whose summands commute.
as-functor: Limit in Lie_R, created by lie-algebras.forget-to-modules. ⊕ L_i is functorial in families of homomorphisms but is not the coproduct.
why: none beyond a base ring R; finite support distinguishes the direct sum from the product
origin: derived lie-algebras.forget-to-modules 025.product
compute: componentwise, for a family indexed by a computable set
engines: GAP: DirectSumOfAlgebras (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd); Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Objects/DirectSum.jl)
formal: mathlib LieHom.prod, DirectSum.lieAlgebra, DirectSum.lieAlgebraComponent (binary products and direct sums of families) ; new (products of infinite families)
needs: 025.product 025.direct-sum
test: in sl_2(Q) × sl_2(Q), [(e,0),(0,f)] = 0; not: the inclusions make L × L the coproduct of L with itself.
from: none

### lie-algebras.coproduct
kind: universal
statement: The free product L * M: a Lie algebra with maps from L and M such that every pair of homomorphisms to a Lie algebra N extends to exactly one homomorphism. It is F(L ⊔ M) modulo the relations of L and of M, and U(L * M) is the coproduct of U(L) and U(M) in associative algebras.
as-functor: Colimit in Lie_R of arbitrary families; Lie_R is cocomplete. Functorial in both arguments.
why: none
origin: native
compute: as a presentation always; normal forms when L and M have ordered bases
engines: none
formal: new quotient of FreeLieAlgebra on the disjoint union
needs: lie-algebras.free lie-algebras.quotient lie-algebras.universal-enveloping-algebra
test: the coproduct of two rank one abelian Lie algebras over Q is the free Lie algebra on two generators; not: it is abelian.
from: none

### lie-algebras.semidirect-product
kind: constructor
statement: Given a homomorphism θ: M → Der(L), the module L ⊕ M with [(x,m),(y,n)] = ([x,y] + θ(m)y - θ(n)x, [m,n]) is a Lie algebra with split extension 0 → L → L ⋊ M → M → 0; every extension with a chosen splitting homomorphism M → E is isomorphic to one of these.
as-functor: Functor from triples (L,M,θ) with equivariant pairs of maps to extensions with chosen splitting homomorphism; an equivalence of categories.
why: none
origin: native
compute: whenever brackets and θ are computable; the displayed formula
engines: GAP: SemidirectProduct (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/gprd.gd)
formal: mathlib LieAlgebra.SemiDirectSum, LieAlgebra.SemiDirectSum.inr, LieAlgebra.SemiDirectSum.projr (the algebra with its maps) ; new (every split extension is isomorphic to one of these)
needs: lie-algebras.derivations
test: the 2-dimensional nonabelian Lie algebra over Q is Q ⋊ Q with θ(1) = 1; not: a semidirect product with θ ≠ 0 and M ≠ 0 can be abelian.
from: cap:algebras.lie-standard-families

### lie-algebras.extension-class
kind: comparison
statement: For an abelian Lie algebra A with an L-module structure, extensions 0 → A → E → L → 0 inducing this action and split as R-modules are classified up to equivalence by H²(L,A) of lie-modules.cohomology; central extensions are the case of trivial action.
as-functor: Natural isomorphism in the pair (L,A) between extension classes (pullback in L, pushout in A) and H².
why: split as R-modules: over R = Z the extension 0 → Z → Z → Z/2 → 0 of abelian Lie algebras is not described by a cocycle L × L → A alone
origin: native
compute: L of finite rank over a computable field or PID; cocycle c(x,y) = [s x, s y] - s[x,y] for a linear section s
engines: GAP: LieCoboundaryOperator (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd)
formal: mathlib LieAlgebra.Extension, LieAlgebra.Extension.ofTwoCocycle, LieAlgebra.Extension.twoCocycleOf, LieModule.Cohomology.twoCocycle (extensions and the 2-cocycle constructions in both directions) ; lean-categories LeanCategories/Homological/LieExtensionClasses.lean:36, LeanCategories/Homological/LieExtensionClasses.lean:102 (equivalence classes of extensions) ; new (the bijection with second cohomology)
needs: lie-modules.cohomology lie-algebras.quotient
test: the Heisenberg algebra is the central extension of Q^2 by Q with cocycle c(p,q) = 1; not: H²(Q^2,Q) for the trivial action is 0.
from: none

### lie-algebras.base-change
kind: functor
statement: For a ring map R → S the module S ⊗_R L with [s⊗x, t⊗y] = st ⊗ [x,y] is a Lie algebra over S; it is left adjoint to restriction of scalars Lie_S → Lie_R.
as-functor: Functor Lie_R → Lie_S over the functor 025.extension-of-scalars, so forgetting to modules commutes with it strictly up to the canonical isomorphism.
why: none
origin: native
compute: whenever 025.extension-of-scalars is computable
engines: Oscar: change_base_ring (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/DerivedPushforward.jl); Sage: sage.algebras.lie_algebras.lie_algebra LieAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/lie_algebra.html)
formal: mathlib LieAlgebra.ExtendScalars.instLieAlgebra, LieAlgebra.ExtendScalars.bracket_tmul, LieAlgebra.RestrictScalars.lieAlgebra (the two constructions) ; new (the adjunction)
needs: 025.extension-of-scalars 025.restriction-of-scalars
test: C ⊗_R su(2) is isomorphic to sl_2(C); not: su(2) is isomorphic to sl_2(R).
from: cap:algebras.lie-core-and-structure-coefficients

### lie-algebras.adjoint-action
kind: map
statement: ad: L → gl(L) = End_R(L)^-, ad(x)(y) = [x,y], is a homomorphism of Lie algebras with kernel the centre and image inside Der(L). In a chosen basis ad(x) is the matrix lie-algebras-with-basis.adjoint-matrix.
as-functor: Component at L of a natural family for isomorphisms of L only: End_R(L) is not functorial for general homomorphisms.
why: none
origin: native
compute: any L with computable bracket
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.adjoint_matrix (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.subalgebra LieSubalgebra_finite_dimensional_with_basis.Element.adjoint_matrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/subalgebra.html); Oscar: adjoint_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: AdjointMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.ad, LieAlgebra.ad_ker_eq_self_module_ker, LieDerivation.ad
needs: lie-algebras.from-associative-algebra lie-algebras.bracket
test: ad(h) on sl_2(Q) has eigenvalues 2, 0, -2; not: ad is injective on the Heisenberg algebra.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ElementMethods.adjoint_matrix cap:algebras.lie-core-and-structure-coefficients

### lie-algebras.derivations
kind: method
statement: Der(L) = {D ∈ End_R(L) : D[x,y] = [Dx,y] + [x,Dy]} is a Lie subalgebra of gl(L); the inner derivations ad(L) form an ideal in it, and Der(L)/ad(L) = H¹(L,L).
as-functor: Functor on Core(Lie_R): an isomorphism φ acts by D ↦ φDφ^-1.
why: none
origin: native
compute: L of finite rank over a computable field or PID; solve the linear system on structure constants
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{derivations_basis, inner_derivations_basis} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: Derivations (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieDerivation, LieDerivation.ad ; new for the first cohomology
needs: lie-algebras.adjoint-action
test: Der(sl_2(Q)) has dimension 3 and all derivations are inner; not: every derivation of an abelian Lie algebra of rank 1 is inner.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.derivations_basis op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.inner_derivations_basis

### lie-algebras.center
kind: method
statement: Z(L) = {x : [x,y] = 0 for all y ∈ L}, the kernel of lie-algebras.adjoint-action. It is an ideal and an abelian Lie algebra.
as-functor: Functorial for surjective homomorphisms and in particular on Core(Lie_R); a general homomorphism does not map centre to centre.
why: none
origin: native
compute: L finitely generated as a Lie algebra and as a module over a computable field or PID; common kernel of ad of generators
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.center (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: center (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: LieCenter (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.center
needs: lie-algebras.adjoint-action lie-algebras.kernel
test: Z(gl_n(Q)) is the scalar matrices, of dimension 1; not: Z(sl_2(F_2)) = 0.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.center

### lie-algebras.centralizer
kind: method
statement: For a subset S ⊆ L the centralizer C_L(S) = {x : [x,s] = 0 for all s ∈ S} is a subalgebra; it is an ideal when S is an ideal. C_L(S) = C_L of the submodule spanned by S.
as-functor: Order-reversing map from subsets of L to subalgebras of L, equivariant under automorphisms.
why: none
origin: native
compute: finitely many elements of S up to span, over a computable field or PID; intersection of kernels of ad(s)
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{centralizer, centralizer_basis} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: centralizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: LieCentralizer (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: new kernel of the restriction of LieAlgebra.ad to the span of S
needs: lie-algebras.center
test: C(h) in sl_2(Q) is Q·h; not: C(e) in sl_2(Q) is 0.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.centralizer op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.centralizer_basis

### lie-algebras.normalizer
kind: method
statement: For a submodule S ⊆ L the normalizer N_L(S) = {x : [x,S] ⊆ S} is a subalgebra. If S is a subalgebra, N_L(S) is the largest subalgebra containing S as an ideal.
as-functor: Map from submodules of L to subalgebras of L, equivariant under automorphisms; not monotone in S.
why: none
origin: native
compute: S and L finitely generated over a computable field or PID; linear system modulo S
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{normalizer, normalizer_basis} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: normalizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebraIdeal.jl); GAP: LieNormalizer (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieSubalgebra.normalizer, LieSubalgebra.ideal_in_normalizer, LieSubalgebra.exists_nested_lieIdeal_ofLe_normalizer (for a subalgebra) ; new (the normalizer of an arbitrary submodule)
needs: lie-algebras.is-ideal
test: the normalizer in sl_2(Q) of Q·e is the span of e and h; not: the normalizer of Q·h in sl_2(Q) is all of sl_2.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.normalizer op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.normalizer_basis

### lie-algebras.derived-series
kind: method
statement: D⁰L = L, D^{k+1}L = [D^kL, D^kL], a decreasing sequence of ideals; D¹L is the derived subalgebra and L/D¹L is the abelianization, the left adjoint of the inclusion of modules (with zero bracket) into Lie_R.
as-functor: Each D^k is a subfunctor of the identity of Lie_R: f(D^kL) ⊆ D^kL', with equality for f surjective.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID; product spaces until stable
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{derived_series, derived_subalgebra} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.affine_lie_algebra AffineLieAlgebra.derived_series (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/affine_lie_algebra.html); Oscar: derived_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl), derived_series; GAP: LieDerivedSubalgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd), LieDerivedSeries
formal: mathlib LieAlgebra.derivedSeries, LieAlgebra.abelian_iff_derived_one_eq_bot ; new (abelianization as a left adjoint)
needs: lie-algebras.bracket lie-algebras.quotient
test: for upper triangular 2×2 matrices over Q the dimensions are 3, 1, 0; not: D¹(gl_2(Q)) = gl_2(Q).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.derived_series op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.derived_subalgebra cap:algebras.lie-standard-families

### lie-algebras.lower-central-series
kind: method
statement: L¹ = L, L^{k+1} = [L, L^k], a decreasing sequence of ideals with [L^i, L^j] ⊆ L^{i+j}. The associated graded module ⊕ L^k/L^{k+1} is a graded Lie algebra.
as-functor: Subfunctors of the identity of Lie_R, with equality on images of surjections; the associated graded is a functor to graded-lie-algebras.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.lower_central_series (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: lower_central_series (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: LieLowerCentralSeries (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieModule.lowerCentralSeries
needs: lie-algebras.bracket
test: for strictly upper triangular 3×3 matrices over Q the dimensions are 3, 1, 0; not: for the 2-dimensional nonabelian Lie algebra the series reaches 0.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.lower_central_series

### lie-algebras.upper-central-series
kind: method
statement: Z_0 = 0 and Z_{k+1}/Z_k = Z(L/Z_k), an increasing sequence of ideals; its union (continued through limit ordinals when L is not Noetherian) is the hypercentre.
as-functor: Functorial on Core(Lie_R) and for surjections (f(Z_k L) ⊆ Z_k L').
why: Noetherian: computability only; without it the series may need transfinite steps
origin: native
compute: L finitely generated as a module over a computable field or PID; the series stabilizes by the ascending chain condition
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{upper_central_series, hypercenter} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: LieUpperCentralSeries (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieSubmodule.ucs, LieSubmodule.gc_lcs_ucs (finite steps) ; new (the hypercentre and the limit steps)
needs: lie-algebras.center lie-algebras.quotient
test: the Heisenberg algebra has Z_1 of dimension 1 and Z_2 of dimension 3; not: the hypercentre of sl_2(Q) is nonzero.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.hypercenter op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.upper_central_series

### lie-algebras.is-abelian
kind: decision
statement: L is abelian when [x,y] = 0 for all x,y, equivalently Z(L) = L, equivalently D¹L = 0. The full subcategory of abelian Lie algebras is isomorphic to R-Mod.
as-functor: Characterizes a full reflective subcategory; closed under subobjects, quotients and products.
why: finitely many generators: computability only
origin: native
compute: L given by finitely many Lie generators and decidable equality; test brackets of generators
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.{is_abelian, is_commutative} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_abelian (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: IsLieAbelian (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Oscar: is_abelian (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/GModule.jl)
formal: mathlib IsLieAbelian, LieAlgebra.abelian_iff_derived_one_eq_bot ; new (the isomorphism of the abelian Lie algebras with the modules)
needs: lie-algebras.derived-series
test: every Lie algebra of rank 1 is abelian; not: every Lie algebra of rank 2 is abelian.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_abelian op:lie_algebras:LieAlgebras.ParentMethods.is_abelian op:lie_algebras:LieAlgebras.ParentMethods.is_commutative cap:algebras.lie-core-and-structure-coefficients cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.abelian * algebras.lie_algebras.lie_algebra LieAlgebraFromAssociative.is_abelian algebras.lie_algebras.abelian {AbelianLieAlgebra, InfiniteDimensionalAbelianLieAlgebra} algebras.lie_algebras.free_lie_algebra FreeLieBasis_abstract.is_abelian algebras.lie_algebras.examples abelian

### lie-algebras.is-nilpotent
kind: decision
statement: L is nilpotent when L^{k+1} = 0 for some k; the least such k is its step (nilpotency class). Subalgebras, quotients and finite products of nilpotent Lie algebras are nilpotent; extensions in general are not.
as-functor: Full subcategory nilpotent-lie-algebras; the step is an isomorphism invariant with values in the natural numbers.
why: finite products: an infinite product of nilpotent algebras of unbounded step is not nilpotent
origin: native
compute: L finitely generated as a module over a computable field or PID
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.is_nilpotent (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.lie_algebras LieAlgebras.Nilpotent.ParentMethods.{is_nilpotent, step}, sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_nilpotent (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: IsLieNilpotent (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieRing.IsNilpotent, LieModule.nilpotencyLength, Function.Injective.lieAlgebra_isNilpotent, Function.Surjective.lieAlgebra_isNilpotent
needs: lie-algebras.lower-central-series
test: the Heisenberg algebra has step 2; not: the 2-dimensional nonabelian Lie algebra is nilpotent.
from: cat:lie_algebras:LieAlgebras.Nilpotent op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_nilpotent op:finite_dimensional_nilpotent_lie_algebras_with_basis:FiniteDimensionalNilpotentLieAlgebrasWithBasis.ParentMethods.is_nilpotent op:finite_dimensional_nilpotent_lie_algebras_with_basis:FiniteDimensionalNilpotentLieAlgebrasWithBasis.ParentMethods.step op:lie_algebras:LieAlgebras.Nilpotent.ParentMethods.is_nilpotent op:lie_algebras:LieAlgebras.Nilpotent.ParentMethods.step op:lie_algebras:LieAlgebras.ParentMethods.is_nilpotent op:lie_algebras:LieAlgebras.SubcategoryMethods.Nilpotent cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.affine_lie_algebra AffineLieAlgebra.is_nilpotent categories.finite_dimensional_nilpotent_lie_algebras_with_basis FiniteDimensionalNilpotentLieAlgebrasWithBasis.ParentMethods.{is_nilpotent, step} categories.lie_algebras LieAlgebras.{Nilpotent, SubcategoryMethods.Nilpotent}

### lie-algebras.is-solvable
kind: decision
statement: L is solvable when D^kL = 0 for some k. Subalgebras, quotients and extensions of solvable Lie algebras are solvable; nilpotent implies solvable.
as-functor: Full subcategory of Lie_R closed under subobjects, quotients and extensions.
why: none
origin: native
compute: L finitely generated as a module over a computable field or PID; derived series
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.is_solvable (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_solvable (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: IsLieSolvable (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Oscar: is_solvable (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: mathlib LieAlgebra.IsSolvable, Function.Injective.lieAlgebra_isSolvable, Function.Surjective.lieAlgebra_isSolvable, LieAlgebra.isSolvable_of_isSolvable_ideal_quotient
needs: lie-algebras.derived-series
test: upper triangular n×n matrices over Q are solvable; not: sl_2(Q) is solvable (over F_2 it is, being nilpotent).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_solvable op:lie_algebras:LieAlgebras.ParentMethods.is_solvable

### lie-algebras.solvable-radical
kind: method
statement: If L is Noetherian as an R-module, L has a largest solvable ideal rad(L); then L/rad(L) has zero radical.
as-functor: Functorial for surjective homomorphisms with f(rad L) ⊆ rad L'; an ideal invariant under automorphisms.
why: Noetherian: an infinite direct sum of solvable ideals of unbounded derived length is not solvable, so no largest solvable ideal exists there
origin: native
compute: finite-dimensional over a computable field; in characteristic 0 it is the orthogonal of [L,L] for the Killing form, in characteristic p iterated radicals
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{solvable_radical, solvable_radical_basis} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: LieSolvableRadical (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.radical, LieAlgebra.radicalIsSolvable, LieAlgebra.LieIdeal.solvable_iff_le_radical ; new (the quotient by the radical has zero radical)
needs: lie-algebras.is-solvable lie-algebras.killing-form
test: rad(gl_2(Q)) is the scalar matrices; not: rad(gl_2(Q)) = 0.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.solvable_radical op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.solvable_radical_basis

### lie-algebras.nilradical
kind: method
statement: If L is Noetherian as an R-module, the sum of all nilpotent ideals is nilpotent and is the nilradical N(L) ⊆ rad(L). For L finite-dimensional over a field of characteristic 0, [L, rad L] ⊆ N(L).
as-functor: Invariant under automorphisms; for a surjection f, f(N(L)) ⊆ N(L').
why: Noetherian: for infinite sums of nilpotent ideals of unbounded step the sum is not nilpotent; characteristic 0 for the last inclusion: it fails for some modules in characteristic p
origin: native
compute: finite-dimensional over a computable field; elements of rad(L) with nilpotent ad, by the associative algebra generated by ad(L)
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{nilradical, nilradical_basis} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: LieNilRadical (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.maxNilpotentIdeal, LieAlgebra.maxNilpotentIdealIsNilpotent, LieAlgebra.maxNilpotentIdeal_le_radical ; new [L, rad L] ⊆ N(L) in characteristic 0
needs: lie-algebras.solvable-radical lie-algebras.is-nilpotent
test: the nilradical of upper triangular 2×2 matrices over Q is spanned by E_12 and the identity; not: it equals the whole algebra.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.nilradical op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.nilradical_basis

### lie-algebras.killing-form
kind: method
statement: If L is a finitely generated projective R-module, κ(x,y) = tr(ad x ad y) is a symmetric bilinear form with κ([x,y],z) = κ(x,[y,z]). More generally each finitely generated projective module V gives the trace form of lie-modules.trace-form.
as-functor: Element of the module of invariant symmetric bilinear forms, natural for isomorphisms: a functor Core(such Lie algebras) → bilinear modules (032).
why: finitely generated projective: without it the trace of an endomorphism is not defined
origin: native
compute: computable over any computable ring in a finite projective presentation; trace of a product of matrices
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.killing_form (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.categories.lie_algebras LieAlgebras.ElementMethods.killing_form, sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{killing_form, killing_form_matrix, killing_matrix} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.classical_lie_algebra LieAlgebraChevalleyBasis.{killing_form, killing_form_matrix} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html); GAP: KillingMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib killingForm, LieModule.traceForm_comm, LieModule.traceForm_apply_lie_apply
needs: lie-algebras.adjoint-action
test: in sl_2(Q), κ(h,h) = 8, κ(e,f) = 4; not: κ is nonzero on the Heisenberg algebra.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.killing_form op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.killing_form_matrix op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.killing_matrix op:lie_algebras:LieAlgebras.ElementMethods.killing_form op:lie_algebras:LieAlgebras.ParentMethods.killing_form cap:algebras.lie-standard-families

### lie-algebras.is-semisimple
kind: decision
statement: A finite-dimensional Lie algebra over a field of characteristic 0 is semisimple when rad(L) = 0, equivalently its Killing form is nondegenerate (Cartan's criterion), equivalently L is a finite product of simple nonabelian ideals.
as-functor: Full subcategory of Lie_K closed under quotients, ideals and finite products.
why: characteristic 0: psl_3 over F_3 is simple but its Killing form is 0; finite dimension: the trace form needs it
origin: native
compute: over a computable field of characteristic 0; determinant of the Killing matrix
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_semisimple (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); Oscar: is_semisimple (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl), is_simple (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/FiniteRingUnits/src/Ktheory.jl); GAP: SemiSimpleType (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.IsSemisimple | mathlib LieAlgebra.hasTrivialRadical_iff_isKilling
needs: lie-algebras.killing-form lie-algebras.solvable-radical
test: sl_2(Q) is semisimple; not: gl_2(Q) is semisimple.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.is_semisimple

### lie-algebras.simple-decomposition
kind: theorem
statement: A semisimple finite-dimensional Lie algebra over a field of characteristic 0 is the direct product of its minimal ideals, each simple; the set of these ideals is uniquely determined by L, and every ideal is a sum of some of them.
as-functor: Functor from Core of semisimple Lie algebras to finite sets (the set of simple ideals).
why: characteristic 0 and finite dimension: used through nondegeneracy of the Killing form; sl_2 over F_2 is nilpotent, hence no product of simple algebras
origin: native
compute: over a computable field with factorization; decompose via the centroid or a split Cartan subalgebra
engines: GAP: DirectSumDecomposition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd); Oscar: root_system_type (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/test/WeylGroup-test.jl)
formal: mathlib LieAlgebra.IsSemisimple.booleanGenerators, LieAlgebra.IsSemisimple.isSimple_of_isAtom
needs: lie-algebras.is-semisimple
test: so_4(C) has exactly two simple ideals; not: so_4(R) for the Lorentz form of signature (3,1) has two simple ideals (it is simple over R).
from: none

### lie-algebras.levi-decomposition
kind: theorem
statement: For a finite-dimensional Lie algebra L over a field of characteristic 0 there is a semisimple subalgebra S with L = rad(L) ⋊ S; any two such S are conjugate under exp(ad N(L)) for the nilradical N(L).
as-functor: Existence statement; the choice of S is not functorial. The set of Levi subalgebras is a homogeneous space for the unipotent group above.
why: characteristic 0: over F_p there are finite-dimensional L for which the extension by rad(L) does not split; finite dimension: Weyl's theorem is used
origin: native
compute: over a computable field of characteristic 0; lift a complement through the derived series of rad(L) by linear equations
engines: GAP: LeviMalcevDecomposition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: new uses LieAlgebra.radical and vanishing of H² (lie-modules.whitehead-lemmas)
needs: lie-algebras.solvable-radical lie-algebras.semidirect-product lie-modules.whitehead-lemmas
test: gl_2(Q) = Q·1 ⋊ sl_2(Q); not: the Levi subalgebra of the affine algebra Q² ⋊ sl_2(Q) is unique.
from: none

### lie-algebras.cartan-subalgebra
kind: constructor
statement: A Cartan subalgebra is a nilpotent self-normalizing subalgebra. Over an infinite field every finite-dimensional L has one, the zero generalized eigenspace L_0(ad x) of any regular element x.
as-functor: Existence statement; over an algebraically closed field of characteristic 0 all Cartan subalgebras are conjugate, but there is no functorial choice.
why: infinite field: regular elements may fail to exist over small finite fields; finite dimension: an infinite-dimensional algebra need not have a regular element
origin: native
compute: over a computable infinite field; search for x with minimal Fitting-null dimension
engines: Oscar: cartan_subalgebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl), engel_subalgebra, any_non_ad_nilpotent_element; GAP: CartanSubalgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieSubalgebra.IsCartanSubalgebra, LieAlgebra.exists_isCartanSubalgebra_engel
needs: lie-algebras.normalizer lie-algebras.is-nilpotent
test: the diagonal trace zero matrices form a Cartan subalgebra of sl_n(Q); not: Q·e is a Cartan subalgebra of sl_2(Q).
from: none

### lie-algebras.root-space-decomposition
kind: method
statement: Let L be finite dimensional over a field K of characteristic 0 with nondegenerate Killing form and H a splitting Cartan subalgebra. Then L = H ⊕ ⊕_{α∈Φ} L_α with L_α = {x : [h,x] = α(h)x}, dim L_α = 1, and Φ ⊂ H* is a reduced root system.
as-functor: Functor from Core of split pairs (L,H) to the groupoid of root systems (root-systems.object).
why: splitting: over R, so(3) has no real roots for any Cartan subalgebra; characteristic 0 and nondegeneracy: otherwise root spaces may have dimension above 1
origin: native
compute: over a computable field where the eigenvalues lie; simultaneous eigenspaces of ad(H)
engines: GAP: RootSystem (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd) ; Oscar: root_system (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/BasisLieHighestWeight/src/BirationalSequence.jl), chevalley_basis (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl)
formal: mathlib LieAlgebra.IsKilling.rootSystem, LieAlgebra.IsKilling.finrank_rootSpace_eq_one
needs: lie-algebras.cartan-subalgebra lie-algebras.killing-form
test: sl_3(Q) has 6 roots, each root space of dimension 1; not: gl_2(Q) has H of dimension equal to the rank of its root system.
from: cap:algebras.lie-standard-families

### lie-algebras.from-cartan-matrix
kind: constructor
statement: For an integer matrix A = (a_ij) of finite Cartan type the Serre presentation (generators e_i, f_i, h_i; [h_i,h_j]=0, [e_i,f_j]=δ_ij h_i, [h_i,e_j]=a_ij e_j, [h_i,f_j]=-a_ij f_j, (ad e_i)^{1-a_ij}e_j = 0 and likewise f) defines over a field of characteristic 0 the split semisimple Lie algebra with that Cartan matrix.
as-functor: Functor from the groupoid of finite Cartan matrices (simultaneous permutations) to Core(Lie_K); inverse up to isomorphism to taking the Cartan matrix of a based split algebra.
why: finite type: for other matrices the presentation gives an infinite-dimensional algebra, see kac-moody-algebras.from-gcm; characteristic 0: the Serre relations do not suffice in small characteristic
origin: native
compute: every finite Cartan matrix; Chevalley basis with explicit signs
engines: Sage: sage.algebras.lie_algebras.classical_lie_algebra LieAlgebraChevalleyBasis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html), sage.algebras.lie_algebras.classical_lie_algebra LieAlgebraChevalleyBasis.lie_algebra_generators; GAP: SimpleLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Oscar: lie_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl)
formal: mathlib Matrix.ToLieAlgebra
needs: lie-algebras.free lie-algebras.quotient cartan-types.cartan-matrix
test: the matrix (2) gives sl_2(Q), and type G2 gives dimension 14; not: type B2 and type A2 give algebras of the same dimension.
from: cat:lie_algebras:LieAlgebras.FiniteDimensional cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.classical_lie_algebra {LieAlgebraChevalleyBasis_simply_laced, LieAlgebraChevalleyBasis_simply_laced.asymmetry_function}

### lie-algebras.classical-families
kind: constructor
statement: For a commutative ring R: gl_n(R) = M_n(R)^-, sl_n(R) trace zero matrices, and for a bilinear form given by a matrix B the algebra {x : xᵀB + Bx = 0}, which gives so_n (B symmetric) and sp_{2n} (B alternating).
as-functor: Each is a functor in R (base change of free modules of finite rank); so and sp are functorial in isometries of the form.
why: finite n: matrices of finite size; for an infinite index set the algebras of finitely supported matrices are a different construction
origin: native
compute: all computable R and n; explicit matrices
engines: Sage: sage.algebras.lie_algebras.classical_lie_algebra {gl, sl, so, sp} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html), sage.algebras.lie_algebras.examples {sl, so, sp} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html); Oscar: general_linear_lie_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LinearLieAlgebra.jl), special_linear_lie_algebra, special_orthogonal_lie_algebra, symplectic_lie_algebra; GAP: FullMatrixLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd), SimpleLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieAlgebra.SpecialLinear.sl, LieAlgebra.Orthogonal.so, LieAlgebra.Symplectic.sp, skewAdjointMatricesLieSubalgebra
needs: lie-algebras.from-associative-algebra
test: dim so_5(Q) = dim sp_4(Q) = 10; not: dim sl_n(Q) = n².
from: cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.classical_lie_algebra * algebras.lie_algebras.classical_lie_algebra ClassicalMatrixLieAlgebra algebras.lie_algebras.classical_lie_algebra gl.Element

### lie-algebras.exceptional-matrix-algebras
kind: constructor
statement: Over a field K of characteristic 0 the split simple Lie algebras of types G2, F4, E6, E7, E8 realized as subalgebras of gl_N(K) with N = 7, 26, 27, 56, 248, of dimensions 14, 52, 78, 133, 248.
as-functor: Values of lie-algebras.from-cartan-matrix together with a faithful minimal representation; a map from five constants to pairs (L, L → gl_N).
why: characteristic 0: in characteristic 2 or 3 some of these algebras are not simple
origin: native
compute: all computable fields of characteristic 0; explicit generators
engines: Sage: sage.algebras.lie_algebras.classical_lie_algebra {ExceptionalMatrixLieAlgebra, e6, e7, e8, f4, g2} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html); GAP: SimpleLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd); Oscar: lie_algebra (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl)
formal: mathlib CartanMatrix.E
needs: lie-algebras.from-cartan-matrix
test: the derivation algebra of the split octonions over Q is the 14-dimensional g2; not: f4 embeds in gl_7(Q) nontrivially.
from: cap:algebras.lie-standard-families

### lie-algebras.compact-real-form
kind: constructor
statement: For a complex semisimple Lie algebra with Chevalley basis the real span of i h_j, x_α - x_{-α}, i(x_α + x_{-α}) is a real Lie algebra whose complexification is the given one and whose Killing form is negative definite; it is unique up to isomorphism.
as-functor: Functor on Core of complex semisimple algebras up to conjugacy: the form is unique up to inner automorphism, not canonical.
why: semisimple: a real algebra with negative definite Killing form is semisimple of compact type; an abelian algebra has Killing form 0
origin: native
compute: every finite Cartan type; explicit basis
engines: Sage: sage.algebras.lie_algebras.classical_lie_algebra MatrixCompactRealForm (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/classical_lie_algebra.html), sage.algebras.lie_algebras.examples {su, cross_product} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html)
formal: new uses killingForm and real structures
needs: lie-algebras.from-cartan-matrix lie-algebras.base-change lie-algebras.killing-form
test: su(2) is R³ with the cross product; not: sl_2(R) has negative definite Killing form.
from: cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.classical_lie_algebra MatrixCompactRealForm.{term, Element.monomial_coefficients}

### lie-algebras.heisenberg
kind: constructor
statement: For an R-module V with alternating form ω: V × V → R the module V ⊕ R·z with [(v,s),(w,t)] = ω(v,w) z is a Lie algebra; for V free on p_i, q_i (i ∈ I, any set I) and ω(p_i,q_j) = δ_ij it is the Heisenberg algebra of rank |I|.
as-functor: Functor from alternating bilinear modules with isometric maps to Lie_R.
why: none
origin: native
compute: every computable (V,ω), I any set with decidable equality
engines: Sage: sage.algebras.lie_algebras.heisenberg {HeisenbergAlgebra, HeisenbergAlgebra_fd, InfiniteHeisenbergAlgebra, HeisenbergAlgebra_matrix} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/heisenberg.html), sage.algebras.lie_algebras.heisenberg HeisenbergAlgebra_abstract.{p, q, z, step}, sage.algebras.lie_algebras.examples Heisenberg (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html)
formal: new (instance of LieAlgebra.Extension.ofTwoCocycle for an alternating form and trivial coefficients)
needs: lie-algebras.extension-class
test: the rank 1 Heisenberg algebra over Q is the algebra of strictly upper triangular 3×3 matrices; not: its centre has dimension 2.
from: cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.heisenberg * algebras.lie_algebras.heisenberg {HeisenbergAlgebra_fd.lie_algebra_generators, HeisenbergAlgebra_matrix.Element.monomial_coefficients}

### lie-algebras.triangular-matrix-algebras
kind: constructor
statement: b_n(R) of upper triangular and n_n(R) of strictly upper triangular n×n matrices are subalgebras of gl_n(R), with n_n = [b_n,b_n] whenever n ≥ 1; b_n is solvable and n_n is nilpotent, of step exactly n-1 for R ≠ 0.
as-functor: Functors in the ring R. For a flag of free modules, the stabilizer of the flag is the coordinate-free form.
why: finite n: a flag of finite length is needed for nilpotency
origin: native
compute: all n and computable R
engines: Sage: sage.algebras.lie_algebras.examples {upper_triangular_matrices, strictly_upper_triangular_matrices} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html)
formal: mathlib Matrix.BlockTriangular
needs: lie-algebras.classical-families lie-algebras.derived-series
test: dim n_4(Q) = 6 and its step is 3; not: b_2(Q) is nilpotent.
from: cap:algebras.lie-standard-families

### lie-algebras.three-dimensional
kind: constructor
statement: For a,b,c,d ∈ R the free module on X,Y,Z with [X,Y] = aZ + dY, [Y,Z] = bX, [Z,X] = cY + dZ is a Lie algebra; over an algebraically closed field of characteristic not 2 the 3-dimensional algebras are, by dim L': 0 abelian; 1 Heisenberg or (nonabelian of dimension 2) ⊕ K; 2 K ⋉ K² with the generator acting as diag(1,μ), μ ≠ 0 up to μ ↦ μ^-1, or as a 2×2 Jordan block with eigenvalue 1; 3 sl_2.
as-functor: Function from parameter tuples to objects of Lie_R with a chosen basis; isomorphism classes are the invariant.
why: algebraically closed and characteristic not 2: over R there are both sl_2(R) and so_3 with 3-dimensional derived algebra
origin: native
compute: all computable parameters; the Jacobi identity holds identically
engines: Sage: sage.algebras.lie_algebras.examples {three_dimensional, three_dimensional_by_rank} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html)
formal: new structure constants verified by a polynomial identity
needs: lie-algebras-with-basis.from-structure-constants
test: a = b = c = 1, d = 0 over R gives the cross product algebra; not: every choice of parameters gives a semisimple algebra.
from: cap:algebras.lie-standard-families

### lie-algebras.vector-fields-on-torus
kind: constructor
statement: For a commutative ring R the module with basis d_n (n ∈ Z) and [d_m,d_n] = (m-n) d_{m+n} is the Lie algebra of derivations -t^{n+1} d/dt of R[t,t^-1]. Over a field of characteristic p the quotient version with n ∈ Z/p is the p-dimensional Witt algebra.
as-functor: Object of Lie_R natural in R; the map to Der(R[t,t^-1]) is a homomorphism.
why: characteristic p for the finite version: m-n must be well defined in R for m,n modulo p
origin: native
compute: all computable R
engines: Sage: sage.algebras.lie_algebras.virasoro {LieAlgebraRegularVectorFields, WittLieAlgebra_charp} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/virasoro.html), sage.algebras.lie_algebras.examples {regular_vector_fields, pwitt} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/examples.html)
formal: new (the Witt algebra; Mathlib has only LieDerivation, the Lie algebra of derivations of a Lie algebra, and Derivation with its bracket)
needs: lie-algebras.derivations
test: d_{-1}, d_0, d_1 span a copy of sl_2(Q); not: this algebra over Q is finitely generated as a module.
from: cap:algebras.lie-modules-and-representations cap:algebras.lie-standard-families; Sage names of the same operation: algebras.lie_algebras.virasoro LieAlgebraRegularVectorFields.{bracket_on_basis, lie_algebra_generators}

### lie-algebras.virasoro
kind: constructor
statement: The universal central extension 0 → K·c → Vir → W → 0 of lie-algebras.vector-fields-on-torus over a field of characteristic 0: [d_m,d_n] = (m-n) d_{m+n} + δ_{m+n,0} (m³-m)/12 c. H²(W,K) is one-dimensional.
as-functor: Universal object among central extensions of the perfect algebra W; unique up to unique isomorphism over W.
why: characteristic 0: the coefficient 1/12 and perfectness of W are used
origin: native
compute: all computable fields of characteristic 0
engines: Sage: sage.algebras.lie_algebras.virasoro VirasoroAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/virasoro.html), sage.algebras.lie_algebras.virasoro VirasoroAlgebra.{c, d}
formal: new central extension of the Witt algebra by a 2-cocycle
needs: lie-algebras.vector-fields-on-torus lie-algebras.universal-central-extension
test: [d_2,d_{-2}] = 4 d_0 + c/2; not: [d_1,d_{-1}] has a nonzero c component.
from: cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.virasoro *

### lie-algebras.universal-central-extension
kind: universal
statement: A perfect Lie algebra L over R (L = [L,L]) has a central extension p: L̂ → L with L̂ perfect that maps uniquely to every central extension of L; if L is a free R-module, its kernel is H_2(L,R).
as-functor: Functor on perfect Lie algebras; initial object of the category of central extensions of L.
why: perfect: for abelian L ≠ 0 no universal central extension exists (split extensions L × A admit several maps); free module: identification of the kernel with Chevalley-Eilenberg homology
origin: native
compute: L of finite rank over a computable field; H_2 by lie-modules.homology
engines: none
formal: lean-categories LeanCategories/Homological/FreeLieCentralExtension.lean:89, LeanCategories/Homological/FreeLieCentralExtension.lean:109 (the central cover and the perfect cover from a free presentation) ; new (the universal property and the kernel as second homology)
needs: lie-modules.homology lie-algebras.extension-class
test: sl_2(Q) is its own universal central extension; not: the same holds for sl_2(Q)⊗Q[t,t^-1] (its kernel has dimension 1).
from: none

### lie-algebras.loop-algebra
kind: functor
statement: For a Lie algebra L over R and a commutative R-algebra A the module L ⊗_R A with [x⊗a, y⊗b] = [x,y]⊗ab is a Lie algebra over A; for A = R[t,t^-1] it is the loop algebra of L.
as-functor: Functor Lie_R × CommAlg_R → Lie_R; restriction to R of lie-algebras.base-change along R → A.
why: none
origin: derived lie-algebras.base-change 025.restriction-of-scalars
compute: whenever L and A are computable
engines: Sage: sage.algebras.lie_algebras.affine_lie_algebra UntwistedAffineLieAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/affine_lie_algebra.html)
formal: mathlib LieAlgebra.LoopAlgebra.toFinsupp (the loop algebra is AddMonoidAlgebra R A ⊗[R] L)
needs: lie-algebras.base-change
test: in the loop algebra of sl_2(Q), [e⊗t, f⊗t^-1] = h⊗1; not: the loop algebra of sl_2(Q) has nonzero centre.
from: cap:algebras.lie-standard-families

### lie-algebras.onsager
kind: constructor
statement: Over a commutative ring R in which 2 is invertible, the free module on A_m (m ∈ Z) and G_m (m ≥ 1) with [A_m,A_n] = G_{m-n} (G_{-m} = -G_m), [G_m,A_n] = 2A_{n+m} - 2A_{n-m}, [G_m,G_n] = 0. It is the fixed subalgebra of the loop algebra of sl_2 under a Chevalley type involution.
as-functor: Object of Lie_R; the embedding into sl_2 ⊗ R[t,t^-1] is a homomorphism natural in R.
why: 2 invertible: identification with the fixed subalgebra divides by 2
origin: native
compute: all computable R
engines: Sage: sage.algebras.lie_algebras.onsager OnsagerAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/onsager.html), sage.algebras.lie_algebras.onsager OnsagerAlgebra.{alternating_central_extension, bracket_on_basis, lie_algebra_generators, quantum_group}, sage.algebras.lie_algebras.onsager {OnsagerAlgebraACE, QuantumOnsagerAlgebra}
formal: new subalgebra of the loop algebra
needs: lie-algebras.loop-algebra
test: [A_0,[A_0,[A_0,A_1]]] = 4 [A_0,A_1], where [A_0,A_1] = -G_1; not: A_0 and A_1 commute.
from: cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.onsager OnsagerAlgebraACE.projection algebras.lie_algebras.onsager QuantumOnsagerAlgebra.{c, lie_algebra, q}

### lie-algebras.symplectic-derivations
kind: constructor
statement: For g ≥ 1 and H = R^{2g} with the standard symplectic form, the Lie algebra ⊕_{w≥0} Sym^{w+2}(H) with the Poisson bracket of the form; its element F acts on Sym(H) as the derivation {F, - }, and the part w = 0 is sp_{2g} when 2 is invertible.
as-functor: Functor from symplectic modules with isometries to Lie algebras graded by w.
why: rank 2g: a symplectic module of finite rank has even rank
origin: native
compute: all g and computable R; Poisson bracket of polynomials
engines: Sage: sage.algebras.lie_algebras.symplectic_derivation SymplecticDerivationLieAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/symplectic_derivation.html), sage.algebras.lie_algebras.symplectic_derivation SymplecticDerivationLieAlgebra.bracket_on_basis
formal: new Poisson bracket on MvPolynomial
needs: lie-algebras.derivations
test: for g = 1, {a³, b³} is a nonzero multiple of a²b²; not: the bracket of two cubic elements is cubic.
from: cap:algebras.lie-modules-and-representations

### lie-algebras.rank-two-heisenberg-virasoro
kind: constructor
statement: The Lie algebra over a field K of characteristic 0 with basis t^a, E(a) for a ∈ Z²∖{0} and central K_1,..,K_4, [t^a,t^b] = 0, [t^a,E(b)] = det(b,a) t^{a+b} + δ_{a+b,0}(a_1K_1 + a_2K_2), [E(a),E(b)] = det(b,a) E(a+b) + δ_{a+b,0}(a_1K_3 + a_2K_4).
as-functor: Object of Lie_K with an action of SL_2(Z) by change of the index lattice combined with the induced action on K_1..K_4.
why: characteristic 0: standing hypothesis of the source family; the formula defines a Lie algebra whenever the cocycle identity holds
origin: native
compute: all computable K
engines: Sage: sage.algebras.lie_algebras.rank_two_heisenberg_virasoro RankTwoHeisenbergVirasoro (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/rank_two_heisenberg_virasoro.html), sage.algebras.lie_algebras.rank_two_heisenberg_virasoro RankTwoHeisenbergVirasoro.{E, K, t, bracket_on_basis}
formal: new structure constants on Finsupp
needs: lie-algebras.extension-class
test: [t^(1,0), E(0,1)] = -t^(1,1); not: [t^a, t^b] can be nonzero.
from: cap:algebras.lie-modules-and-representations

### lie-algebras.exponential
kind: method
statement: Let K be a Q-algebra and x ∈ L. If ad(x) is nilpotent, exp(ad x) = Σ ad(x)^k/k! is an automorphism of L; for L nilpotent, exp: L → G(L) is the bijection onto the group of nilpotent-lie-algebras.lie-group.
as-functor: For homomorphisms f, f∘exp(ad x) = exp(ad f(x))∘f; natural for every homomorphism on elements with nilpotent ad.
why: Q-algebra: the denominators k! must be invertible; ad-nilpotent: otherwise the sum is infinite and needs a topology
origin: native
compute: x with ad(x) nilpotent of known index; finite sum
engines: Sage: sage.categories.lie_algebras LieAlgebras.ElementMethods.exp (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html); Oscar: is_ad_nilpotent (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl)
formal: mathlib LieDerivation.exp (the automorphism of a nilpotent derivation over a rational algebra; apply it to the inner derivation of the element) ; new (the exponential map of a nilpotent Lie algebra to its group)
needs: lie-algebras.adjoint-action
test: exp(ad e) h = h - 2e in sl_2(Q); not: exp(ad e) h = h.
from: op:lie_algebras:LieAlgebras.ElementMethods.exp

### lie-algebras.baker-campbell-hausdorff
kind: method
statement: In the degree completion of the free Lie algebra over Q on x,y the element z = log(e^x e^y) = x + y + ½[x,y] + 1/12([x,[x,y]] + [y,[y,x]]) + … lies in the Lie algebra. Its homogeneous components z_n(x,y) can be evaluated in every Lie algebra over a Q-algebra.
as-functor: Each z_n is a natural transformation U×U ⇒ U of set-valued functors on Lie algebras over Q-algebras.
why: Q-algebra: z_n has denominators
origin: native
compute: every n; recursion on n (Dynkin or Varadarajan formula)
engines: Sage: sage.algebras.lie_algebras.bch bch_iterator (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/bch.html), sage.categories.lie_algebras LieAlgebras.ParentMethods.bch (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html)
formal: new log of a product in the completed UniversalEnvelopingAlgebra
needs: lie-algebras.free lie-algebras.exponential
test: in a Lie algebra of step 2, z = x + y + ½[x,y]; not: z(x,y) = z(y,x) in general.
from: op:lie_algebras:LieAlgebras.ParentMethods.bch cap:algebras.baker-campbell-hausdorff cap:algebras.letterplace-bch

### lie-algebras.equality-of-maps
kind: decision
statement: Two homomorphisms f,g: L → M are equal when f(x) = g(x) for all x in a set generating L as a Lie algebra: the equalizer of f and g is a subalgebra.
as-functor: Truth value on the hom set; uses the equalizer in Lie_R, created by the forgetful functor.
why: finitely many: computability only
origin: native
compute: finitely many Lie generators of L and decidable equality in M
engines: Sage: sage.algebras.lie_algebras.morphism LieAlgebraHomomorphism_im_gens.im_gens (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/morphism.html)
formal: mathlib LieHom.ext, LieSubalgebra.lieSpan_induction (equality on all elements, and the induction over the generated subalgebra) ; new (equality from generators, the equalizer as a subalgebra)
needs: lie-algebras.subalgebra
test: two maps from sl_2(Q) agreeing on e and f are equal; not: two maps from sl_2(Q) agreeing on e are equal.
from: cap:algebras.lie-core-and-structure-coefficients

### lie-algebras.is-isomorphic-finite-dimensional
kind: decision
statement: For Lie algebras of finite dimension over a field, L ≅ M means there is a bijective homomorphism. After choosing bases it is the solvability of a polynomial system in the matrix entries together with an inverse determinant.
as-functor: Truth value on pairs of objects; an isomorphism is data and is returned separately from the truth value.
why: finite dimension: the system must have finitely many unknowns
origin: native
compute: over finite fields, algebraically closed computable fields and real closed fields (Gröbner bases or quantifier elimination); for split semisimple algebras by comparing Cartan types; over Q no general algorithm is claimed
engines: Oscar: root_system_type (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/test/WeylGroup-test.jl); GAP: SemiSimpleType (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib LieEquiv (the notion of isomorphism) ; new (the decision by a polynomial system)
needs: lie-algebras.root-space-decomposition lie-algebras-with-basis.from-structure-constants
test: sl_2(C) and so_3(C) are isomorphic; not: sl_2(R) and so_3(R) are isomorphic.
from: none

### lie-algebras.universal-commutative-algebra
kind: universal
statement: For Lie algebras L, free of finite rank as a module with basis x_1..x_n, and any M there is a commutative algebra A(L,M) and a homomorphism M → L ⊗ A(L,M) through which every homomorphism M → L ⊗ C, C a commutative algebra, factors by exactly one algebra map A(L,M) → C.
as-functor: Left adjoint of C ↦ L ⊗ C as functor from commutative algebras to Lie algebras; functorial in M covariantly.
why: finite rank of L: the functor L ⊗ - preserves infinite products only then, which the adjoint needs
origin: native
compute: L and M of finite rank over a computable ring; polynomial ring on x_{is} modulo the quadratic relations from structure constants
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.{universal_commutative_algebra, universal_polynomials} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: new quotient of MvPolynomial; adjoint to extension of scalars
needs: lie-algebras.base-change 035.free-commutative-algebra
test: for L abelian of rank 1 and M abelian and free of rank m the algebra is the polynomial ring in m variables; not: A(L,L) = R for every L.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.universal_commutative_algebra op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.universal_polynomials

### lie-algebras.invariant-ring-of-enveloping-algebra
kind: method
statement: Z(U(L)), the centre of the universal enveloping algebra, equals the L-invariants of U(L) for the adjoint action. For L split semisimple over a field of characteristic 0 of rank r it is a polynomial ring in r generators of degrees d_1..d_r (Harish-Chandra, Chevalley).
as-functor: Functor on Core(Lie_R) to commutative algebras; for general maps the centre is not functorial.
why: split semisimple and characteristic 0: for the polynomial description; the abelian algebra has centre U(L) itself
origin: native
compute: degree by degree for L of finite rank; for semisimple L from invariants of the Weyl group
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.center_universal_enveloping_algebra (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.algebras.lie_algebras.center_uea CenterUEA (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/center_uea.html), sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis.center (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html)
formal: mathlib Subalgebra.center
needs: lie-algebras.universal-enveloping-algebra
test: Z(U(sl_2(Q))) = Q[Ω] with Ω the Casimir element of degree 2; not: Z(U(sl_3(Q))) is generated by one element.
from: op:lie_algebras:LieAlgebras.ParentMethods.center_universal_enveloping_algebra cap:algebras.lie-enveloping-and-center; Sage names of the same operation: algebras.lie_algebras.center_uea {SimpleLieCenterIndices, CenterIndices.lift_on_basis}

### lie-algebras.pullback
kind: universal
statement: For homomorphisms f: L → N and g: M → N the submodule {(x,y) : f(x) = g(y)} of L × M is a Lie subalgebra and, with its projections, the pullback in Lie_R.
as-functor: Limit in Lie_R, functorial in cospans, created by lie-algebras.forget-to-modules.
why: none
origin: derived lie-algebras.forget-to-modules 025.pullback
compute: kernel of (x,y) ↦ f(x) − g(y) by linear algebra for finitely generated modules over a computable field or PID
engines: none
formal: new LieSubalgebra of the product
needs: lie-algebras.forget-to-modules 025.pullback lie-algebras.product
test: for N = 0 it is L × M; not: the pullback of two inclusions of ideals I, J ⊆ L is I + J.
from: none

### lie-algebras.restricted-structure
kind: constructor
statement: Over a commutative ring R of prime characteristic p, a p-map on L: x ↦ x^[p] with ad(x^[p]) = ad(x)^p, (ax)^[p] = a^p x^[p] and (x+y)^[p] = x^[p] + y^[p] + Σ_{i=1}^{p−1} s_i(x,y), Jacobson's Lie polynomials. Over a field, one exists iff ad(e_i)^p is inner for each member of a basis (Jacobson), with prescribed values e_i^[p]; two p-maps differ by a p-semilinear map L → Z(L).
as-functor: Chosen structure; restricted homomorphisms commute with p-maps; associative algebras with x ↦ x^p give a functor to restricted Lie algebras.
why: characteristic p: the formula for (x+y)^p − x^p − y^p is a Lie polynomial only there; a field: a basis
origin: native
compute: finite-dimensional over a computable field; linear systems for ad(e_i)^p
engines: GAP: IsRestrictedLieAlgebra, PthPowerImages, PthPowerImage (https://docs.gap-system.org/doc/ref/chap64_mj.html)
formal: new
needs: lie-algebras.adjoint-action lie-algebras.center lie-algebras.from-associative-algebra
test: gl_n(F_p) with the p-th power of matrices; not: every 3-dimensional Lie algebra over F_p has a p-map (F_p acting on F_p² by a Jordan block with eigenvalue 1 has none).
from: none
