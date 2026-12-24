# super-algebras: associative unital super algebras over a commutative ring R
objects: an algebra A=A_0⊕A_1 with A_iA_j⊆A_{i+j}; equivalently a monoid in SMod_R (080)
morphisms: parity preserving algebra maps
kind: chosen (the grading is data)
paired-with: none
equality: componentwise
forgets-to: super-algebras.forget-to-algebras super-algebras.forget-to-super-modules
parallel-routes: SAlg→Ass_R→Mod_R and SAlg→SMod_R→Mod_R: cell super-algebras.module-cell; two commutator Lie structures: two functors super-algebras.supercommutator 075.commutator-lie-algebra

### super-algebras.object
kind: constructor
statement: The data of the header; 1∈A_0. If 2∈R^×, an algebra with an involutive automorphism. Any ℤ-graded algebra gives one by parity of degree.
as-functor: Mon(SMod_R); 080.parity-from-grading lifts to GrAlg_R^ℤ→SAlg_R.
why: none
origin: native
compute: parity on a generating set, relations homogeneous
engines: Sage: SuperAlgebras (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_algebras.py) ; Sage: even_component (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_modules_with_basis.py)
formal: mathlib GradedAlgebra (with ZMod 2)
needs: 080.tensor-and-symmetry graded-algebras.object
test: Cl(q) by word parity ; not: odd elements form a subalgebra
from: api:080-A03 leaf:080-r03 cat:super_algebras:SuperAlgebras cat:super_algebras_with_basis:SuperAlgebrasWithBasis

### super-algebras.forget-to-algebras
kind: functor
statement: A↦A_0⊕A_1 with its product.
as-functor: SAlg_R→Ass_R, faithful.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib GradedAlgebra
needs: super-algebras.object 075.hom
test: End(R^{1|1})↦M_2(R) ; not: A⊗̂B↦A⊗B
from: api:080-A03

### super-algebras.forget-to-super-modules
kind: functor
statement: A↦(A_0,A_1).
as-functor: SAlg_R→SMod_R; left adjoint T(M).
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib GradedAlgebra
needs: super-algebras.object 080.object
test: Λ(R)=R^{1|1} ; not: full
from: api:080-A03

### super-algebras.module-cell
kind: cell
statement: 075.forget-to-modules∘super-algebras.forget-to-algebras=080.forget-to-modules∘super-algebras.forget-to-super-modules, identity components.
as-functor: natural isomorphism.
why: none
origin: native
compute: identity
engines: none
formal: new from the common carrier
needs: super-algebras.forget-to-algebras super-algebras.forget-to-super-modules 075.forget-to-modules 080.forget-to-modules
test: e+f has the same underlying vector on both routes ; not: the cell is the grade involution
from: survey

### super-algebras.signed-tensor-product
kind: functor
statement: A⊗̂B: (a⊗b)(c⊗d)=(−1)^{|b||c|}ac⊗bd, unit 1⊗1; swap a⊗b↦(−1)^{|a||b|}b⊗a is an isomorphism A⊗̂B≅B⊗̂A.
as-functor: symmetric monoidal structure on SAlg_R; coproduct in supercommutative algebras.
why: none
origin: derived super-algebras.object graded-algebras.signed-tensor-product
compute: basis products with sign
engines: Sage: tensor, SignedTensorProducts (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_algebras.py)
formal: mathlib GradedTensorProduct
needs: super-algebras.object graded-algebras.signed-tensor-product
test: Cl(q)⊗̂Cl(q')≅Cl(q⊥q') ; not: Λ(R)⊗Λ(R) with unsigned product is Λ(R²) for 2≠0
from: cat:super_algebras:SuperAlgebras.SignedTensorProducts cat:super_algebras_with_basis:SuperAlgebrasWithBasis.SignedTensorProducts op:super_algebras:SuperAlgebras.ParentMethods.tensor

### super-algebras.supercommutator
kind: functor
statement: [a,b]=ab−(−1)^{|a||b|}ba, extended bilinearly from homogeneous components; satisfies super antisymmetry and super Jacobi, so A becomes a Lie superalgebra. For A purely even it is the commutator.
as-functor: SAlg_R→LieSuperalgebras over R; right adjoint to the enveloping superalgebra.
why: none
origin: native
compute: decompose, four products
engines: Sage: supercommutator (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_algebras_with_basis.py)
formal: new from GradedAlgebra multiplication
needs: super-algebras.object 080.symmetry
test: [x,x]=2x² for x odd ; not: [x,x]=0 for all x
from: op:super_algebras_with_basis:SuperAlgebrasWithBasis.ElementMethods.supercommutator

### super-algebras.supercommutative
kind: decision
statement: ab=(−1)^{|a||b|}ba for homogeneous a,b; strictly if also a²=0 for a odd. Supercommutativity gives 2a²=0 only.
as-functor: full subcategories; ⊗̂ is the coproduct in both.
why: strict version separately, because over 𝔽₂ the polynomial ring 𝔽₂[x], x odd, is supercommutative
origin: native
compute: homogeneous generators
engines: Sage: SupercommutativeAlgebras (https://github.com/sagemath/sage/blob/develop/src/sage/categories/supercommutative_algebras.py)
formal: lean-categories LeanCategories/Algebra/GradedRingData.lean:57 (IsGradedCommutative, grading by ℕ) ; new for the grading by ℤ/2 and strictness
needs: super-algebras.object super-algebras.signed-tensor-product
test: Λ(M) strictly supercommutative ; not: x²=0 for every odd x in every supercommutative algebra
from: cat:supercommutative_algebras:SupercommutativeAlgebras cat:supercommutative_algebras:SupercommutativeAlgebras.SignedTensorProducts cat:supercommutative_algebras:SupercommutativeAlgebras.WithBasis op:algebras:Algebras.SubcategoryMethods.Supercommutative op:super_algebras:SuperAlgebras.SubcategoryMethods.Supercommutative

### super-algebras.supercenter
kind: method
statement: Z(A)=⊕_i{a∈A_i: ab=(−1)^{|a||b|}ba for homogeneous b}; differs from the center of the underlying algebra. Super opposite A^{sop}: a·b=(−1)^{|a||b|}ba. Left super A-modules = right A^{sop}-modules with signs.
as-functor: Z on isomorphisms only; (−)^{sop} covariant involution.
why: none
origin: native
compute: linear system
engines: none
formal: new, for mathlib Subalgebra.center of the underlying algebra
needs: super-algebras.supercommutator 075.center
test: supercenter of Λ(R^n) is all of Λ(R^n) ; not: the center of Λ(k²), char k≠2, is all of it (contains 1,e₁e₂ only)
from: survey

### super-algebras.parity-associated-graded
kind: method
statement: A ℤ/2-grading is not a filtration (ℤ/2 is not an ordered monoid): gr of A as a super algebra means gr of a separate ℕ-filtration whose steps are super submodules, e.g. word length; gr(A) is then a super algebra. For a super algebra already graded, gr(A)=A.
as-functor: gr:filtered super algebras→graded super algebras.
why: none
origin: derived super-algebras.object filtered-algebras.associated-graded-algebra
compute: leading terms with parity
engines: Sage: graded_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_algebras.py) ; Sage: graded_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_algebras_with_basis.py)
formal: new from filtered-algebras.associated-graded-algebra
needs: super-algebras.object filtered-algebras.associated-graded-algebra
test: gr Cl(q)=Λ(M) with word parity ; not: gr Cl(q)≅Cl(q) for q≠0
from: op:super_algebras:SuperAlgebras.ParentMethods.graded_algebra op:super_algebras_with_basis:SuperAlgebrasWithBasis.ParentMethods.graded_algebra

### super-algebras.super-hopf-algebra
kind: constructor
statement: A Hopf algebra object in (SMod_R,⊗,τ): Δ:H→H⊗̂H an algebra map for the signed product, ε, antipode S with m(S⊗1)Δ=ηε, S(ab)=(−1)^{|a||b|}S(b)S(a). Graded dual when finite projective in each degree.
as-functor: Hopf(SMod_R); R even recovers 076.
why: finite projective for the dual: H^∨⊗H^∨→(H⊗H)^∨ must be an isomorphism
origin: native
compute: structure constants with signs
engines: Sage: SuperHopfAlgebrasWithBasis, antipode (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_hopf_algebras_with_basis.py) ; Sage: SteenrodAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/steenrod/steenrod_algebra.py)
formal: new CategoryTheory.Hopf in the super symmetric monoidal category
needs: super-algebras.signed-tensor-product 080.symmetry 076.antipode coalgebras-r.super-coalgebra
test: Λ(M) with x primitive, S(x)=−x ; not: Λ(R) with x primitive is a Hopf algebra for the unsigned tensor product when 2≠0 (Δ(x)²=2x⊗x)
from: cat:hopf_algebras:HopfAlgebras.Super cat:bialgebras:Bialgebras.Super op:hopf_algebras:HopfAlgebras.Super.ElementMethods.antipode op:hopf_algebras:HopfAlgebras.Super.dual cat:super_hopf_algebras_with_basis:SuperHopfAlgebrasWithBasis op:super_hopf_algebras_with_basis:SuperHopfAlgebrasWithBasis.ParentMethods.antipode

### super-algebras.bosonization
kind: theorem
statement: For 2∈R^× and a super Hopf algebra H, H⋊R[ℤ/2]=H⊗R[ℤ/2] with gh=(−1)^{|h|}hg, Δ(h)=Σh₁g^{|h₂|}⊗h₂ is an ordinary Hopf algebra, and super H-modules are its modules.
as-functor: super Hopf→Hopf, H↦H#R[ℤ/2].
why: 2∈R^×: modules over R[ℤ/2] are ℤ/2-gradings only then
origin: native
compute: formulas on homogeneous elements
engines: none
formal: new from super-algebras.super-hopf-algebra and 076.module-algebra-smash
needs: super-algebras.super-hopf-algebra 076.module-algebra-smash
test: Λ(k) gives Sweedler's 4-dimensional algebra ; not: H↦underlying algebra with the same Δ is Hopf
from: survey; Majid

### super-algebras.super-central-simple
kind: method
statement: Over a field k, char k≠2, finite-dimensional super algebras simple with supercenter k are End(V)⊗̂D with D a super division algebra; classes form the Brauer–Wall group; Clifford algebras of nondegenerate q give a homomorphism from the Witt group.
as-functor: BW:Field^{≠2}→Ab.
why: finite dimension: the Weyl algebra (purely even) is simple with center k and not of this form; char k≠2: in characteristic 2 the polar form is alternating, so nondegenerate q in odd rank do not exist
origin: native
compute: type of A_0 center, dimension mod squares and a Brauer class
engines: none
formal: mathlib CliffordAlgebra.gradedAlgebra, GradedTensorProduct (ingredients) ; new for the Brauer–Wall group
needs: super-algebras.supercenter super-algebras.signed-tensor-product semisimple-algebras.brauer-group 075.clifford-algebra
test: BW(ℝ)≅ℤ/8 by Cl_{0,1} ; not: BW(ℂ)=0 (it is ℤ/2)
from: survey; Wall, Lam
