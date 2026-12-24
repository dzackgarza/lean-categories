# schubert-polynomials: Schubert, key and Grothendieck polynomials
objects: The polynomial ring R[x_1,x_2,…] over a commutative ring with its bases indexed by finitely supported permutations of the positive integers or weak compositions; action of divided differences.
morphisms: R[S_∞]-equivariant or basis-preserving maps; stabilization S_n ⊂ S_{n+1}.
kind: chosen
paired-with: the polynomial ring without these bases
equality: Coordinates in a basis or as polynomials.
forgets-to: 022.polynomial-ring
parallel-routes: none

### schubert-polynomials.schubert
kind: constructor
statement: S_w = ∂_{w^{-1}w_0}(x_1^{n-1}…x_{n-1}), stable in n; Z-basis; product structure constants ≥ 0; double versions S_w(x;y); Billey-Jockusch-Stanley, pipe dreams; scalar product.
as-functor: Representatives of Schubert classes in H^*(Fl_n).
why: none
origin: native
compute: divided differences
engines: Sage: sage.combinat.schubert_polynomial {SchubertPolynomialRing, SchubertPolynomial_class} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/schubert_polynomial.html), sage.combinat.schubert_polynomial SchubertPolynomial_class.{divided_difference, expand, multiply_variable, scalar_product}; Macaulay2: schubertPolynomial (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MatrixSchubert.m2), doubleSchubertPolynomial, pipeDreams
formal: new
needs: permutations.permutation 022.polynomial-ring
test: S_{s_i} = x_1+…+x_i; not: S_w is symmetric for every w.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.schubert_polynomial *

### schubert-polynomials.divided-differences
kind: map
statement: ∂_i f = (f-s_if)/(x_i-x_{i+1}), isobaric π_if = ∂_i(x_if), π~_i = π_i-1; nil-Coxeter and 0-Hecke actions. Operators satisfy the braid relations, so ∂_w is defined for every permutation w.
as-functor: Linear over invariants of s_i; natural in R.
why: none
origin: native
compute: exact division
engines: Sage: sage.combinat.key_polynomial {divided_difference, isobaric_divided_difference, isobaric_divided_difference_bar} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/key_polynomial.html)
formal: new from MvPolynomial.rename (action of permutations on variables)
needs: hecke-algebras.nil-coxeter
test: ∂_i² = 0, π_i² = π_i; not: ∂_i(fg) = ∂_i(f)g+f∂_i(g).
from: cap:combinatorics.enumeration-and-structures

### schubert-polynomials.key-and-atoms
kind: constructor
statement: κ_α = π_w x^{λ}, atoms with π~; Demazure characters of type A; key expansion of Schubert polynomials positive; Demazure crystals.
as-functor: Bases indexed by weak compositions.
why: none
origin: native
compute: operators
engines: Sage: sage.combinat.key_polynomial {KeyPolynomialBasis, AtomPolynomialBasis, KeyPolynomial} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/key_polynomial.html), sage.combinat.key_polynomial KeyPolynomialBasis.from_schubert_polynomial
formal: new
needs: schubert-polynomials.divided-differences
test: κ_{(0,1)} = x_1+x_2; not: κ products are key positive.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.key_polynomial *

### schubert-polynomials.grothendieck
kind: constructor
statement: G_w by π-type operators ∂_i((1-x_{i+1})f) (β-version), K-theory classes, lowest degree part S_w; double; top degree and regularity. Expansion in Schubert polynomials has signs alternating with the degree; products expand with signs alternating in the same way.
as-functor: Specialization β = 0 gives S_w.
why: none
origin: native
compute: direct
engines: Macaulay2: grothendieckPolynomial (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MatrixSchubert.m2)
formal: new
needs: schubert-polynomials.divided-differences
test: G_{s_1} = x_1; not: G_w is homogeneous.
from: none

### schubert-polynomials.stanley-stable
kind: functor
statement: F_w = lim S_{1^m×w}: Stanley symmetric function; reduced words count = coefficient of x_1…x_ℓ; stable Grothendieck G_w; affine Stanley.
as-functor: Map of graded coalgebras from the dual of the nil-Coxeter algebra to Sym: ΔF_w = Σ F_u⊗F_v over w = uv with ℓ(w) = ℓ(u)+ℓ(v). Not multiplicative for Schubert polynomials: 𝔖_{s_1}² = 𝔖_{312} but F_{s_1}² = s_2+s_11 ≠ F_{312}.
why: none
origin: native
compute: factorization of w
engines: Sage: sage.categories.weyl_groups WeylGroups.ElementMethods.{stanley_symmetric_function, stanley_symmetric_function_as_polynomial} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/weyl_groups.html)
formal: new
needs: schubert-polynomials.schubert symmetric-functions.ring
test: F_{w_0}, S_3 = s_21; not: F_w = s_λ for every w.
from: op:weyl_groups:WeylGroups.ElementMethods.stanley_symmetric_function op:weyl_groups:WeylGroups.ElementMethods.stanley_symmetric_function_as_polynomial
