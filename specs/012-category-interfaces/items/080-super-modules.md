# 080-super-modules: super modules (ℤ/2-graded modules with the Koszul sign) over a commutative ring R
objects: M=M_0⊕M_1 (even and odd part); R itself is even
morphisms: parity preserving R-linear maps; parity reversing maps are elements of the internal Hom, not morphisms
kind: chosen (the ℤ/2-grading is data)
paired-with: none
equality: componentwise
forgets-to: 080.forget-to-modules 080.forget-to-graded-modules
parallel-routes: none for modules; as symmetric monoidal categories (SMod_R,⊗,super swap) and (GrMod_R^{ℤ/2},⊗,plain swap) are different structures on one monoidal category: two functors 080.forget-to-graded-modules 080.parity-from-grading

### 080.object
kind: constructor
statement: A pair (M_0,M_1); if 2∈R^×, equivalently a module with an involution ε, M_0=ker(ε−1), M_1=ker(ε+1). R^{p|q}=R^p⊕ΠR^q.
as-functor: SMod_R=GrMod_R^{ℤ/2} as a category.
why: 2∈R^× for involutions: over 𝔽₂ the swap on 𝔽₂² has ker(ε−1)=ker(ε+1)
origin: native
compute: components stored; homogeneous basis when free
engines: Sage: even_component, odd_component, is_super_homogeneous (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_modules_with_basis.py)
formal: new from CategoryTheory.GradedObject (ZMod 2)
needs: 078.object
test: R^{1|1} ; not: over 𝔽₂ an involution on M is a ℤ/2-grading
from: con:Super api:080-A01 leaf:080-r01 cat:super_modules:SuperModules cat:super_modules_with_basis:SuperModulesWithBasis op:super_modules_with_basis:SuperModulesWithBasis.ElementMethods.even_component op:super_modules_with_basis:SuperModulesWithBasis.ElementMethods.odd_component

### 080.forget-to-modules
kind: functor
statement: (M_0,M_1)↦M_0⊕M_1; exact, faithful, monoidal; not symmetric monoidal for the super swap.
as-functor: SMod_R→Mod_R; both adjoints equal M↦(M,M).
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib CategoryTheory.GradedObject.total, CategoryTheory.GradedObject.instFaithfulTotal (faithful) ; new for exactness and the monoidal structure
needs: 080.object 078.forget-to-modules
test: R^{p|q}↦R^{p+q} ; not: it carries the super swap to the plain swap
from: api:080-A01

### 080.forget-to-graded-modules
kind: functor
statement: The identity on objects and maps to 078 with I=ℤ/2; it forgets the choice of symmetry.
as-functor: monoidal isomorphism SMod_R→GrMod_R^{ℤ/2}.
why: none
origin: native
compute: identity
engines: none
formal: mathlib CategoryTheory.GradedObject (the category for I=ℤ/2), CategoryTheory.GradedObject.symmetricCategory (the symmetry without sign) ; new for the super symmetry, hence for the functor
needs: 080.object 078.object
test: M_1 is evaluation at 1 ; not: it is braided for the plain swap
from: api:080-A01

### 080.parity-from-grading
kind: functor
statement: For p:I→ℤ/2 a monoid homomorphism, M↦(⊕_{p(i)=0}M_i,⊕_{p(i)=1}M_i); for the Koszul symmetry defined by p it is a symmetric monoidal functor. The parity of a ℤ-grading and an independent ℤ/2-grading (weight and parity) may both be present; then the total sign rule must be stated.
as-functor: p_!:GrMod_R^I→SMod_R, 078.change-of-grading along p.
why: none
origin: derived 080.object 078.change-of-grading
compute: regrouping
engines: none
formal: mathlib CategoryTheory.GradedObject.map, CategoryTheory.GradedObject.mapObj (the regrading along p) ; new for the symmetric monoidal structure with the Koszul symmetry
needs: 080.object 078.change-of-grading 078.koszul-symmetry
test: chain complex ↦ even and odd chains ; not: every ℤ-graded object is given the sign rule by reduction mod 2 (𝔽₂[x], or the plain swap on ℤ-graded modules)
from: api:080-A01 leaf:080-r01

### 080.parity-of-element
kind: method
statement: x is even if x∈M_0, odd if x∈M_1, homogeneous if either; |x|∈ℤ/2 is defined for homogeneous x≠0. x=x_0+x_1.
as-functor: natural decomposition.
why: none
origin: derived 080.forget-to-graded-modules 078.homogeneous-elements
compute: from the components
engines: Sage: is_even, is_odd, is_even_odd (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_modules.py) ; Sage: is_super_homogeneous (https://github.com/sagemath/sage/blob/develop/src/sage/categories/super_modules_with_basis.py)
formal: mathlib DirectSum.decompose
needs: 080.forget-to-graded-modules 078.homogeneous-elements
test: e₁+f₁∈R^{1|1} is not homogeneous ; not: 0 has a unique parity
from: op:super_modules:SuperModules.ElementMethods.is_even op:super_modules:SuperModules.ElementMethods.is_odd op:super_modules:SuperModules.ElementMethods.is_even_odd op:super_modules_with_basis:SuperModulesWithBasis.ElementMethods.is_even_odd op:super_modules_with_basis:SuperModulesWithBasis.ElementMethods.is_super_homogeneous

### 080.tensor-and-symmetry
kind: functor
statement: (M⊗N)_k=⊕_{i+j=k}M_i⊗N_j, τ(x⊗y)=(−1)^{|x||y|}y⊗x, unit R^{1|0}; for homogeneous linear f,g: (f⊗g)(x⊗y)=(−1)^{|g||x|}f(x)⊗g(y).
as-functor: symmetric monoidal category SMod_R; τ²=1.
why: none
origin: native
compute: sign from parities
engines: none
formal: mathlib CategoryTheory.GradedObject.Monoidal.tensorObj, CategoryTheory.GradedObject.Monoidal.braiding (without the sign) ; new for the sign rule
needs: 080.object 078.tensor 078.koszul-symmetry
test: R^{0|1}⊗R^{0|1}=R^{1|0} with τ=−1 ; not: τ is the plain swap
from: cat:signed_tensor:SignedTensorProductFunctor op:signed_tensor:SignedTensorProductsCategory.SignedTensorProducts op:signed_tensor:SignedTensorProductsCategory.base con:SignedTensorProducts api:080-A02 leaf:080-r02 cat:super_modules:SuperModules

### 080.symmetry
kind: cell
statement: τ_{M,N}:M⊗N→N⊗M natural, satisfying the hexagon and τ_{N,M}τ_{M,N}=1; for a permutation π and homogeneous x_i, the action on x₁⊗…⊗x_n has sign Π_{i<j,π(i)>π(j)}(−1)^{|x_i||x_j|}.
as-functor: structure 2-cell of the symmetric monoidal category; the plain swap is a different 2-cell with the same source and target.
why: none
origin: native
compute: count inversions among odd elements
engines: none
formal: mathlib CategoryTheory.GradedObject.Monoidal.braiding (without the sign) ; new for the sign rule
needs: 080.tensor-and-symmetry
test: the two composites (12)(23)(12) and (23)(12)(23) agree ; not: τ and the plain swap are identified by a natural monoidal automorphism of id for 2≠0
from: api:080-A02

### 080.parity-shift
kind: functor
statement: (ΠM)_i=M_{i+1}; ΠM≅R^{0|1}⊗M (left) and M⊗R^{0|1} (right), the two differing by the sign (−1)^{|x|}. Π²≅id. Odd maps M→N are even maps M→ΠN.
as-functor: Π:SMod_R→SMod_R, an involution up to isomorphism.
why: none
origin: native
compute: exchange components
engines: none
formal: new from CategoryTheory.GradedObject shift
needs: 080.tensor-and-symmetry 078.shift
test: ΠR^{p|q}≅R^{q|p} ; not: Π is monoidal
from: api:080-A01

### 080.internal-hom
kind: functor
statement: Hom(M,N)_0=parity preserving, Hom(M,N)_1=parity reversing maps; block form [[A,B],[C,D]] with A,D even, B,C odd for free M,N. Evaluation f⊗x↦f(x); dual M^∨=Hom(M,R). Hom(L⊗M,N)≅Hom(L,Hom(M,N)).
as-functor: closed structure of SMod_R; underlying module is Hom_R(M,N).
why: none
origin: native
compute: block matrices
engines: none
formal: new from CategoryTheory.GradedObject and LinearMap
needs: 080.tensor-and-symmetry 078.internal-hom
test: End(R^{1|1})_1 is free of rank 2 ; not: odd maps are morphisms of SMod_R
from: api:080-A02

### 080.supertrace
kind: method
statement: For M finitely generated projective in each parity, str:End(M)→R, str(f)=tr(f|M_0)−tr(f|M_1) on even f, 0 on odd f; str([f,g])=0 for the supercommutator. sdim M=str(1)∈R, equal to (rk M_0−rk M_1)·1 when the ranks are constant.
as-functor: the categorical trace R→M⊗M^∨→τ M^∨⊗M→R.
why: finitely generated projective: dualizability; without it the coevaluation does not exist
origin: native
compute: traces of the diagonal blocks
engines: none
formal: mathlib LinearMap.trace
needs: 080.internal-hom 080.symmetry 025.dual
test: sdim R^{1|1}=0 ; not: str(1)=tr(1)
from: api:080-A02

### 080.berezinian
kind: method
statement: For an even automorphism of the free module M⊗Λ, M=R^{p|q}, with matrix [[A,B],[C,D]] over a supercommutative ring Λ, Ber=det(A−BD^{-1}C)det(D)^{-1}∈Λ_0^×; Ber(XY)=Ber(X)Ber(Y).
as-functor: group homomorphism GL_{p|q}(Λ)→Λ_0^×, natural in Λ.
why: entries A,D in Λ_0 (commutative), B,C in Λ_1; X invertible iff A and D are (nilpotent off-diagonal products)
origin: native
compute: determinants over the commutative ring Λ_0
engines: none
formal: new from Matrix.det_fromBlocks₂₂ over the commutative ring Λ_0
needs: 080.internal-hom super-algebras.object super-algebras.supercommutative
test: diag(a|d) has Ber=a/d ; not: Ber(X)=det(X) for q>0
from: survey; Manin

### 080.super-symmetric-and-exterior
kind: functor
statement: Sym(M)=T(M)/(x⊗y−(−1)^{|x||y|}y⊗x, x⊗x for x odd)≅Sym(M_0)⊗Λ(M_1); with relations x∧y=−(−1)^{|x||y|}y∧x, x∧x=0 for x even, the exterior algebra is Λ(M_0)⊗Sym(M_1).
as-functor: left adjoint SMod_R→strictly supercommutative algebras for Sym.
why: none
origin: native
compute: monomials: odd variables at most once
engines: Sage: ExteriorAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/clifford_algebra.py) ; Sage: GradedCommutativeAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/commutative_dga.py)
formal: mathlib ExteriorAlgebra, SymmetricAlgebra
needs: 080.tensor-and-symmetry 035.symmetric-algebra 075.exterior-algebra
test: Sym(R^{0|q})=Λ(R^q) ; not: Sym(M) with only the sign relation has x²=0 for odd x when 2 is not invertible
from: survey

### 080.change-of-rings
kind: functor
statement: For R→S: S⊗_RM componentwise, left adjoint to restriction; symmetric monoidal.
as-functor: SMod_R→SMod_S.
why: none
origin: native
compute: componentwise
engines: none
formal: mathlib ModuleCat.extendScalars (ungraded, commutative rings) ; new for the graded functor and its symmetry
needs: 080.object 080.symmetry 025.extension-of-scalars
test: 𝔽₂⊗ℤ^{1|1}=𝔽₂^{1|1} where τ is the plain swap ; not: base change reflects the parity (over 𝔽₂ the symmetry forgets it)
from: api:080-A03 leaf:080-r03
