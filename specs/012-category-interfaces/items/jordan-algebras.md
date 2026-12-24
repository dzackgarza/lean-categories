# jordan-algebras: Jordan algebras
objects: Modules J over a commutative ring R with 2 ∈ R^× and a commutative bilinear product with (xy)(xx) = x(y(xx)); unital or not. Without 1/2 the correct notion is a quadratic Jordan algebra (operator U_x), kept as jordan-algebras.quadratic.
morphisms: R-linear maps preserving the product.
kind: existence
paired-with: none
equality: Elements by coordinates; isomorphism over a field through trace form invariants in the reduced simple case.
forgets-to: magmatic-algebras.forget-to-modules 025.forget-to-sets
parallel-routes: none

### jordan-algebras.is-jordan
kind: decision
statement: For a commutative algebra given by structure constants, test the linearized identity on basis quadruples: Σ_cyc over (x,z,w) of ((xz)y)w - (xz)(yw) = 0.
as-functor: Property; closed under products, quotients, subalgebras, flat base change.
why: finite basis for the finite test; 6 invertible for equivalence of the linearized and original identities
origin: native
compute: finite rank
engines: Sage: sage.algebras.jordan_algebra JordanAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/jordan_algebra.html)
formal: mathlib IsCommJordan, two_nsmul_lie_lmul_lmul_add_add_eq_zero (the linearized identity)
needs: 025.forget-to-sets
test: symmetric matrices satisfy it; not: every commutative algebra is Jordan.
from: cap:algebras.jordan cap:algebras.jordan-algebra

### jordan-algebras.special
kind: functor
statement: A ↦ A^+, x∘y = ½(xy+yx), from associative algebras; J is special if it embeds in some A^+. Hermitian elements of an algebra with involution form a Jordan subalgebra.
as-functor: Functor from associative algebras; its left adjoint is the universal special envelope.
why: 2 invertible
origin: native
compute: direct
engines: Sage: sage.algebras.jordan_algebra SpecialJordanAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/jordan_algebra.html)
formal: mathlib SymAlg, SymAlg.instIsCommJordan; new the special envelope and the property of being special
needs: 075.forget-to-modules
test: M_n(R)^+ has unit 1; not: the exceptional 27-dimensional algebra is special.
from: cap:algebras.jordan cap:algebras.jordan-algebra; Sage names of the same operation: algebras.jordan_algebra SpecialJordanAlgebra*

### jordan-algebras.from-bilinear-form
kind: constructor
statement: R⊕V with (a,u)(b,v) = (ab+B(u,v), av+bu) for a symmetric bilinear form B; bar (a,u) ↦ (a,-u), norm a²-B(u,u), trace 2a; satisfies x²-tr(x)x+N(x) = 0.
as-functor: Functor from modules with symmetric bilinear form and isometries.
why: none
origin: native
compute: direct
engines: Sage: sage.algebras.jordan_algebra JordanAlgebraSymmetricBilinear (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/jordan_algebra.html), sage.algebras.jordan_algebra JordanAlgebraSymmetricBilinear.Element.{bar, norm, trace}
formal: new from jordan-algebras.is-jordan
needs: jordan-algebras.is-jordan
test: it embeds in the Clifford algebra; not: N(xy) = N(x)N(y).
from: cap:algebras.jordan cap:algebras.jordan-algebra; Sage names of the same operation: algebras.jordan_algebra *

### jordan-algebras.exceptional
kind: constructor
statement: Albert algebra: 3×3 Hermitian matrices over an octonion algebra, rank 27, with cubic norm, trace, sharp; automorphism group scheme of type F4, norm similarities E6.
as-functor: Functor from octonion algebras and diagonal γ ∈ (R^×)³.
why: none
origin: native
compute: direct
engines: Sage: sage.algebras.jordan_algebra ExceptionalJordanAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/jordan_algebra.html); GAP: OctaveAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: new from jordan-algebras.is-jordan (lean-categories LeanCategories/Algebra/SplitOctonionData.lean has the split octonion algebra)
needs: jordan-algebras.is-jordan
test: the cubic x³-T(x)x²+S(x)x-N(x) = 0 holds; not: it is associative.
from: cap:algebras.jordan cap:algebras.jordan-algebra

### jordan-algebras.multiplication-operators
kind: method
statement: L_x, U_x = 2L_x²-L_{x²}, {x,y,z} = triple product, with U_{U_xy} = U_xU_yU_x; invertible elements x^{-1} = U_x^{-1}x; isotope J^{(u)}. The operators U_x determine the quadratic Jordan structure, also over rings where 2 is not invertible.
as-functor: J → End_R(J), natural for isomorphisms.
why: none
origin: native
compute: linear algebra
engines: none
formal: new from jordan-algebras.is-jordan
needs: jordan-algebras.is-jordan
test: U_xy = xyx in A^+; not: L_xL_y = L_{xy}.
from: none

### jordan-algebras.quadratic
kind: constructor
statement: Quadratic Jordan algebra over any R: a module with U: J → End(J) quadratic, unit 1, U_1 = id, U_{U_xy} = U_xU_yU_x, V-identity, holding after every base change; equivalent to the linear notion when 2 is invertible.
as-functor: Equivalence of categories over Z[1/2]-algebras.
why: none
origin: native
compute: finite rank
engines: none
formal: new from jordan-algebras.multiplication-operators
needs: jordan-algebras.multiplication-operators
test: A with U_xy = xyx in characteristic 2; not: the linear product determines U in characteristic 2.
from: none

### jordan-algebras.peirce-decomposition
kind: method
statement: For an idempotent e: J = J_1(e)⊕J_{1/2}(e)⊕J_0(e), eigenspaces of L_e, with J_1J_0 = 0, J_{1/2}² ⊆ J_0+J_1; complete orthogonal systems give a symmetric grading.
as-functor: Functor on pairs (J,e).
why: 2 invertible
origin: native
compute: linear algebra
engines: none
formal: new from jordan-algebras.multiplication-operators
needs: jordan-algebras.multiplication-operators
test: for e = E_11 in M_2^+ dimensions are 1,2,1; not: J_{1/2} is a subalgebra always.
from: none

### jordan-algebras.tits-kantor-koecher
kind: functor
statement: TKK(J) = J ⊕ Str_0(J) ⊕ J^- with 3-grading: Lie algebra from J with sl_2-triple; Der(J), structure algebra Str(J) = L(J)⊕Der(J).
as-functor: Functor on isomorphisms (surjections); inverse on Lie algebras graded by a short sl_2.
why: none
origin: native
compute: finite rank
engines: none
formal: new from jordan-algebras.multiplication-operators and lie-algebras.derivations
needs: jordan-algebras.multiplication-operators lie-algebras.derivations
test: Albert algebra gives E7; not: it is functorial for all homomorphisms of J.
from: none

### jordan-algebras.classification
kind: theorem
statement: Finite-dimensional simple Jordan algebras over an algebraically closed field of characteristic ≠ 2: M_n^+, symmetric, symplectic-symmetric matrices, spin factors of nondegenerate forms (dim ≥ 3), the field itself, and the Albert algebra.
as-functor: Bijection with isomorphism classes with small coincidences.
why: algebraically closed and finite-dimensional
origin: native
compute: invariants: dimension, degree
engines: none
formal: new from jordan-algebras.special and jordan-algebras.from-bilinear-form and jordan-algebras.exceptional
needs: jordan-algebras.special jordan-algebras.from-bilinear-form jordan-algebras.exceptional
test: symmetric 2×2 matrices are a spin factor; not: there are infinitely many exceptional simple ones over C.
from: none
