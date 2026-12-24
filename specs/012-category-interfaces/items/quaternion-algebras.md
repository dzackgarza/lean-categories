# quaternion-algebras: quaternion algebras over a commutative ring R, with parameters (chosen) and as Azumaya algebras of degree 2 (property); orders and ideals over Dedekind domains
objects: R-algebras Q with an involution x↦x̄ such that x+x̄, xx̄∈R, locally free of rank 4 and Azumaya; parametrized version (a,b,c): i²=a+bi, j²=c, ji=bj−ij
morphisms: R-algebra maps (they commute with the involution); for parameters, no condition on i,j
kind: existence (paired with the chosen parametrization)
paired-with: quaternion-algebras.from-parameters
equality: coordinates in 1,i,j,ij; isomorphism of algebras separate from equality of parameters
forgets-to: quaternion-algebras.forget-to-algebras quaternion-algebras.forget-to-quadratic-modules
parallel-routes: Quat→Ass→Mod and Quat→QuadMod(N)→Mod: cell quaternion-algebras.module-cell (identities)

### quaternion-algebras.from-parameters
kind: constructor
statement: For a,b,c∈R the algebra with basis 1,i,j,k, k=ij, i²=a+bi, j²=c, ji=bj−k. Classical (a,c) is b=0. Associative and unital for all a,b,c and all R; Azumaya iff c(b²+4a)∈R^×. For 2∈R^× b can be made 0. Maps to B: elements i,j∈B with the three relations.
as-functor: functor on triples; R^3⊇open set→Quat(R), natural in R.
why: c(b²+4a)∈R^× only for the Azumaya property: (0,0,0) is a degenerate algebra with radical
origin: native
compute: 16 structure constants
engines: Sage: QuaternionAlgebra, invariants (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; GAP: QuaternionAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: quaternion_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl) ; SymPy: Quaternion (https://github.com/sympy/sympy/blob/master/sympy/algebras/quaternion.py)
formal: mathlib QuaternionAlgebra, QuaternionAlgebra.Basis, QuaternionAlgebra.lift
needs: algebras-with-basis.from-structure-constants 075.presentation
test: (−1,−1) over ℝ is ℍ ; not: characteristic 2 is covered by b=0 ((a,0,c) over 𝔽₂ is commutative)
from: cap:algebras.quaternion cap:quaternions.coordinates; Mathlib/Algebra/Quaternion.lean

### quaternion-algebras.forget-to-algebras
kind: functor
statement: Q↦Q as an algebra; the involution is determined by the algebra (when 1 extends to a basis locally), so the functor is fully faithful.
as-functor: Quat(R)→Ass_R.
why: 1 part of a basis: otherwise x̄ is not determined
origin: native
compute: identity
engines: none
formal: mathlib QuaternionAlgebra
needs: quaternion-algebras.from-parameters 075.hom 075.involution
test: (1,1)↦M_2(R) for 2∈R^× ; not: parameters are determined by Q
from: survey

### quaternion-algebras.forget-to-quadratic-modules
kind: functor
statement: Q↦(Q,N) and (Q⁰,N), Q⁰=ker Trd, rank 4 and 3 quadratic modules.
as-functor: Quat(R)→QuadMod_R on isomorphisms (algebra maps are isometries onto the image).
why: none
origin: native
compute: diagonal form ⟨1,−a,−c,ac⟩ for b=0
engines: Sage: inner_product_matrix, gram_matrix, ternary_quadratic_form (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py)
formal: new from QuadraticMap ; mathlib QuaternionAlgebra.star_mul_eq_coe (x̄x is a scalar)
needs: quaternion-algebras.reduced-norm quadratic-modules.quadratic-map
test: ℍ: sum of four squares ; not: N is additive
from: cap:algebras.quaternion

### quaternion-algebras.module-cell
kind: cell
statement: The two routes to R-modules agree by identity components.
as-functor: natural isomorphism.
why: none
origin: native
compute: identity
engines: none
formal: new from the common carrier
needs: quaternion-algebras.forget-to-algebras quaternion-algebras.forget-to-quadratic-modules 075.forget-to-modules
test: rank 4 both ways ; not: the cell is conjugation
from: survey

### quaternion-algebras.coordinates
kind: method
statement: q=x+yi+zj+wk, coordinates (x,y,z,w)∈R⁴; q∈R iff y=z=w=0; scalar and vector part (2∈R^×): q=Trd(q)/2+q⁰. Finite lists ↔ 4×n matrices over R, column j the coordinates of q_j; over ℚ with common denominator d: integer matrix M and d.
as-functor: linear isomorphism Q≅R⁴ depending on i,j.
why: 2∈R^× for scalar part by half the trace
origin: native
compute: direct
engines: Sage: basis_matrix, coefficient_tuple (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; SymPy: scalar_part, vector_part (https://github.com/sympy/sympy/blob/master/sympy/algebras/quaternion.py)
formal: mathlib QuaternionAlgebra.basisOneIJK
needs: quaternion-algebras.from-parameters 056.coordinates
test: 1/2+i/3 ↦ (3,2,0,0)ᵗ, d=6 ; not: the coordinates are independent of i,j
from: cap:quaternions.coordinates cap:quaternions.scalar-membership cap:quaternions.rational-coordinate-transport

### quaternion-algebras.conjugation
kind: functor
statement: x̄: 1̄=1, ī=b−i, j̄=−j, k̄=−k; R-linear, involutive, \overline{pq}=q̄p̄; unique involution with x+x̄, xx̄∈R. For b=0: negate y,z,w.
as-functor: natural anti-automorphism of every Q in Quat(R): Q≅Q^{op}.
why: rank 4 Azumaya gives uniqueness (Trd is intrinsic)
origin: native
compute: four coordinates
engines: Sage: conjugate (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra_element.pyx) ; Hecke: standard_involution, conjugate (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl)
formal: mathlib QuaternionAlgebra (star structure)
needs: quaternion-algebras.from-parameters 075.involution 075.opposite
test: \overline{ij}=j̄ī ; not: conjugation is an automorphism
from: cap:quaternions.conjugation

### quaternion-algebras.reduced-trace
kind: functor
statement: Trd(q)=q+q̄=2x+by; R-linear, Trd(pq)=Trd(qp); base change compatible; =semisimple-algebras.reduced-norm-trace.
as-functor: natural linear form Q→R.
why: none
origin: derived quaternion-algebras.forget-to-algebras semisimple-algebras.reduced-norm-trace
compute: 2x+by
engines: Sage: reduced_trace (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra_element.pyx) ; Hecke: trred (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl)
formal: mathlib QuaternionAlgebra.self_add_star' (parametrized version) ; new for linearity as a form, Trd(pq)=Trd(qp) and the general Q
needs: quaternion-algebras.conjugation semisimple-algebras.reduced-norm-trace
test: Trd(1)=2 ; not: Trd is the regular trace (that is 2Trd)
from: cap:quaternions.reduced-trace

### quaternion-algebras.reduced-norm
kind: functor
statement: N(q)=qq̄=x²+bxy−ay²−c(z²+bzw−aw²); N(pq)=N(p)N(q), quadratic form with polar form Trd(pq̄); q unit iff N(q)∈R^×, q^{-1}=q̄/N(q).
as-functor: monoid map (Q,·)→(R,·), natural.
why: none
origin: native
compute: as displayed
engines: Sage: reduced_norm (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra_element.pyx) ; Hecke: normred (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl) ; SymPy: norm, inverse (https://github.com/sympy/sympy/blob/master/sympy/algebras/quaternion.py)
formal: mathlib Quaternion.normSq (a = c = -1, b = 0) ; new for general parameters
needs: quaternion-algebras.conjugation semisimple-algebras.reduced-norm-trace
test: N(1+i)=2 for a=−1,b=0 ; not: N(p+q)=N(p)+N(q)
from: cap:quaternions.reduced-norm

### quaternion-algebras.reduced-characteristic-polynomial
kind: method
statement: X²−Trd(q)X+N(q), annihilates q; for q∉R over a field it is the minimal polynomial; R[q] is commutative.
as-functor: natural Q→R[X]_{monic,2}.
why: field for minimality: over ℤ/4, q=2i is annihilated by X² and by 2X
origin: native
compute: from trace and norm
engines: Sage: reduced_characteristic_polynomial (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra_element.pyx) ; Hecke: reduced_charpoly (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl)
formal: new ; mathlib QuaternionAlgebra.self_add_star', QuaternionAlgebra.star_mul_eq_coe (trace and norm as scalars, which give the equation)
needs: quaternion-algebras.reduced-trace quaternion-algebras.reduced-norm
test: i: X²−bX−a ; not: X²−Trd X+N is minimal for q∈R
from: cap:quaternions.reduced-characteristic-polynomial

### quaternion-algebras.regular-representation
kind: functor
statement: L_q:Q→Q left, R_q right multiplication; matrices 4×4 on coordinate columns; q↦[L_q] is an algebra map to M_4(R), q↦[R_q] an anti-homomorphism; det L_q=N(q)², tr L_q=2Trd(q).
as-functor: Q→End_R(Q).
why: none
origin: derived quaternion-algebras.forget-to-algebras 075.left-regular-representation
compute: 16 entries
engines: Sage: matrix (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra_element.pyx) ; SymPy: product_matrix_left, product_matrix_right (https://github.com/sympy/sympy/blob/master/sympy/algebras/quaternion.py) ; Hecke: representation_matrix (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl)
formal: mathlib Algebra.lmul, LinearMap.toMatrix
needs: quaternion-algebras.forget-to-algebras quaternion-algebras.coordinates 075.left-regular-representation
test: [L_{pq}]=[L_p][L_q] ; not: [R_{pq}]=[R_p][R_q]
from: cap:quaternions.regular-representation

### quaternion-algebras.trace-pairing
kind: functor
statement: (p,q)=Trd(p̄q)=Trd(pq̄): symmetric, equals the polar form of N, N(p+q)−N(p)−N(q); determinant (c(b²+4a))² in the basis 1,i,j,k. Different pairing Trd(pq), determinant −(c(b²+4a))².
as-functor: natural symmetric bilinear form.
why: none
origin: native
compute: Gram matrix: b=0: diag(2,−2a,−2c,2ac)
engines: Sage: inner_product_matrix, pair (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py)
formal: mathlib QuadraticMap.polarBilin (of any quadratic form) ; new for the norm form and its determinant
needs: quaternion-algebras.reduced-trace quaternion-algebras.reduced-norm
test: (i,i)=2N(i) ; not: Trd(p̄q)=Trd(pq)
from: cap:quaternions.trace-pairing

### quaternion-algebras.splitting
kind: decision
statement: Over a field k: Q≅M_2(k) or Q is a division ring. For char≠2: (a,c) split iff N isotropic iff N|_{Q⁰} isotropic iff ax²+cy²=z² has a nontrivial solution iff a is a norm from k(√c). Isomorphism Q≅Q' iff trace zero norm forms are isometric.
as-functor: class in Br(k)[2].
why: field: over R=k×k with D/k a division quaternion algebra, M_2(k)×D is Azumaya of rank 4 and neither
origin: native
compute: local symbols over number fields; conic solving gives an explicit isomorphism with M_2
engines: Sage: is_division_algebra, is_matrix_ring, is_isomorphic, ramified_places, discriminant (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; Hecke: is_split (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgCyc.jl) ; Hecke: isomorphism (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgQuat.jl) ; Hecke: ramified_infinite_places (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl)
formal: new from QuaternionAlgebra and Matrix
needs: quaternion-algebras.reduced-norm semisimple-algebras.brauer-group
test: (1,c)≅M_2(k) ; not: Q≅Q' implies equal parameters ((−1,−1)≅(−1,−2) over ℚ)
from: cap:algebras.quaternion

### quaternion-algebras.hilbert-ramification
kind: theorem
statement: Over a number field K, Q is ramified at a finite set of places of even cardinality, any such set (no complex places) occurs, and the set determines Q up to isomorphism; finite part gives the discriminant ideal.
as-functor: Br(K)[2]⊆⊕_vℤ/2.
why: number field: class field theory
origin: native
compute: Hilbert symbols (a,c)_v
engines: Sage: ramified_places, ramified_primes, discriminant (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; Hecke: discriminant (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/Order.jl)
formal: new from local fields
needs: quaternion-algebras.splitting
test: (−1,−1)_ℚ: {2,∞} ; not: a quaternion algebra ramified exactly at one place exists
from: cap:algebras.quaternion

### quaternion-algebras.rotations
kind: comparison
statement: Q^×→SO(Q⁰,N), q↦(v↦qvq^{-1}), over a field char≠2 surjective with kernel k^×; pairs (p,q) with N(p)=N(q), v↦pvq^{-1}, give SO(Q,N). For ℍ: unit quaternions→SO(3) with kernel ±1; coordinates by axis and angle, Euler angles, rotation matrix.
as-functor: Q^×/k^×≅SO(Q⁰).
why: char≠2: Q⊥ splitting Q=k⊕Q⁰ fails in characteristic 2
origin: native
compute: matrix of conjugation; the inverse by formulas up to sign
engines: SymPy: to_rotation_matrix, from_rotation_matrix, from_axis_angle, to_axis_angle, from_euler, to_euler, rotate_point (https://github.com/sympy/sympy/blob/master/sympy/algebras/quaternion.py)
formal: new from Quaternion and Matrix.specialOrthogonalGroup
needs: quaternion-algebras.forget-to-quadratic-modules quaternion-algebras.conjugation 075.clifford-spin-group
test: i: rotation by π about the i axis ; not: the unit quaternion of a rotation is unique
from: survey

### quaternion-algebras.quadratic-calculus
kind: constructor
statement: Q as Clifford algebra: Q=Cl(⟨a⟩⊥⟨c⟩) for b=0, and Q≅Cl^0 of a ternary form; every quadratic étale S/R with c∈R^×: Q=S⊕Sj, j²=c, js=s̄j.
as-functor: from (S,c) to Quat(R); cyclic algebra of degree 2.
why: c∈R^×, S étale for Azumaya
origin: native
compute: direct
engines: Sage: clifford_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/clifford_algebra.py) ; Sage: quaternion_algebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py)
formal: mathlib CliffordAlgebraQuaternion.equiv (b = 0) ; new for the even algebra of a ternary form and étale S/R
needs: quaternion-algebras.from-parameters 075.clifford-algebra 075.clifford-even-subalgebra semisimple-algebras.crossed-product
test: Cl(−x²−y²)=ℍ ; not: every rank 4 algebra with involution is of this form
from: survey; Mathlib/LinearAlgebra/CliffordAlgebra/Equivs.lean

### quaternion-algebras.orders
kind: constructor
statement: R Dedekind with fraction field K, Q/K quaternion algebra: order O, finitely generated over R with KO=Q, 1∈O, closed under product; every element integral. Reduced discriminant; maximal, Eichler (intersection of two maximal), hereditary orders. From generators: closure of a lattice.
as-functor: orders ordered by inclusion, compatible with localization.
why: R Dedekind: lattices are projective; finitely generated: integral closure of ℤ in Q is not a ring
origin: native
compute: Hermite forms of basis matrices
engines: Sage: quaternion_order, maximal_order, order_with_level, is_maximal, discriminant (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; Hecke: maximal_order, is_eichler (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Ramification.jl)
formal: new from Submodule and IsIntegral
needs: quaternion-algebras.coordinates semisimple-algebras.maximal-orders matrices-r.hermite-form
test: Hurwitz order for (−1,−1)_ℚ ; not: ℤ⟨i,j⟩ is maximal there
from: cap:algebras.quaternion

### quaternion-algebras.ideals-and-classes
kind: method
statement: Lattices I⊆Q with left and right orders O_L(I), O_R(I); I invertible iff locally principal; product, conjugate, inverse Ī/N(I), norm N(I); left/right equivalence I=Jα; class set finite over number rings; theta series of N/N(I); Brandt matrices.
as-functor: groupoid with objects orders (or maximal orders) and morphisms invertible ideals: composition is the product of compatible ideals.
why: compatible O_R(I)=O_L(J) for multiplicativity of norms
origin: native
compute: short vectors in definite forms; class numbers by mass formula
engines: Sage: fractional_ideal, left_order, right_order, is_left_equivalent, is_right_equivalent, is_principal, minimal_element, theta_series, cyclic_right_subideals, pushforward, pullback, isomorphism_to, primitive_decomposition (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quatalg/quaternion_algebra.py) ; Hecke: is_principal (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAssAbsOrd/PIP.jl)
formal: new from Submodule products
needs: quaternion-algebras.orders 077.invertible-and-picard
test: Hurwitz order: class number 1 ; not: N(IJ)=N(I)N(J) for all lattices
from: cap:algebras.quaternion
