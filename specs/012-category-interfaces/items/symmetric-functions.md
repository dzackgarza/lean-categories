# symmetric-functions: Symmetric functions
objects: Sym_R for a commutative ring R: series of bounded degree in countably many variables invariant under permutations; Sym_n in n variables is the quotient by e_{n+1}, e_{n+2}, …. Bases and parameters (q, t, Jack α, level k) are chosen data.
morphisms: Graded Hopf algebra maps; base change R → R'; restriction to n variables.
kind: existence
paired-with: a basis indexed by partitions
equality: Coordinates in one basis.
forgets-to: 035.forget-to-commutative-rings 035.forget-to-modules
parallel-routes: none

### symmetric-functions.ring
kind: constructor
statement: Sym_R = R[e_1,e_2,…]: graded, connected self-dual Hopf algebra, limit of R[x_1..x_n]^{S_n}; expansion in variables, symmetric polynomial to Sym, coproduct f(x,y), antipode (-1)^nω.
as-functor: Functor in R; represents the big Witt vectors.
why: none
origin: native
compute: degreewise
engines: Sage: sage.combinat.sf.sf SymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sf.html), sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{expand, skew_by} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html), sage.combinat.sf.sf SymmetricFunctions.from_polynomial; Macaulay2: symmetricRing (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2)
formal: mathlib MvPolynomial.symmetricSubalgebra, MvPolynomial.esymmAlgEquiv, MvPolynomial.mul_esymm_eq_sum (finitely many variables) ; new (the ring in countably many variables and its Hopf structure)
needs: 035.free-commutative-algebra integer-partitions.partition
test: Δh_n = Σh_i⊗h_{n-i}; not: Sym_n → R[x] is surjective.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.sf * combinat.sf.sfa * combinat.sf.dual * combinat.sf.multiplicative * combinat.sf.orthotriang *

### symmetric-functions.classical-bases
kind: constructor
statement: m_λ, e_λ, h_λ, forgotten f_λ over Z; p_λ basis over Q; Witt basis with Π(1-w_nz^n)^{-1} = Σh_nz^n; conversions with Kostka and character matrices; ω exchanges e and h.
as-functor: Each a natural isomorphism with the free module on partitions.
why: p_λ needs Q ⊆ R
origin: native
compute: degree d matrices
engines: Sage: sage.combinat.sf.sf SymmetricFunctions.{monomial, elementary, homogeneous, powersum, forgotten, witt} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sf.html), sage.combinat.sf.monomial SymmetricFunctionAlgebra_monomial (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/monomial.html), sage.combinat.sf.powersum SymmetricFunctionAlgebra_power (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/powersum.html), sage.combinat.sf.elementary SymmetricFunctionAlgebra_elementary (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/elementary.html), sage.combinat.sf.homogeneous SymmetricFunctionAlgebra_homogeneous (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/homogeneous.html), sage.combinat.sf.witt SymmetricFunctionAlgebra_witt (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/witt.html); Macaulay2: toE (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2), toH, toP
formal: mathlib MvPolynomial.esymm | mathlib MvPolynomial.hsymm | mathlib MvPolynomial.psum | mathlib MvPolynomial.msymm
needs: symmetric-functions.ring
test: h_2 = e_1²-e_2; not: p_λ is a Z-basis.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.monomial * combinat.sf.elementary * combinat.sf.homogeneous * combinat.sf.powersum * combinat.sf.witt * combinat.sf.classical *

### symmetric-functions.schur-basis
kind: constructor
statement: s_λ = det(h_{λ_i-i+j}) = Σ_{SSYT}x^T; orthonormal for the Hall form; product by LR rule; skew s_{λ/μ}; Pieri, Murnaghan-Nakayama; orthogonal and symplectic character bases.
as-functor: Irreducible polynomial characters of GL and of S_n.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.sf.schur SymmetricFunctionAlgebra_schur (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/schur.html), sage.combinat.sf.sf SymmetricFunctions.{schur, orthogonal, symplectic} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sf.html), sage.combinat.sf.sfa SymmetricFunctionsBases.ParentMethods.skew_schur (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html); Oscar: schur_polynomial (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/schur_polynomials.jl); Macaulay2: schurRing (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2), toS
formal: new
needs: symmetric-functions.classical-bases young-tableaux.semistandard
test: s_1² = s_2+s_11; not: s_λs_μ = s_{λ+μ}.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.schur * combinat.sf.orthogonal * combinat.sf.symplectic *

### symmetric-functions.hall-form
kind: method
statement: <h_λ,m_μ> = δ; deformations <p_λ,p_μ> = δz_λΠ(1-q^{λ_i})/(1-t^{λ_i}) (Hall-Littlewood q = 0, Jack limit α^{ℓ}z_λ, zonal α = 2); skewing f^⊥ adjoint to multiplication; dual bases.
as-functor: Hopf pairing.
why: coefficients: ℚ(q,t) for the deformations, since 1−t^{λ_i} is a denominator; the undeformed form is over ℤ
origin: native
compute: direct
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{scalar, scalar_t, scalar_qt, scalar_jack, skew_by} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html), sage.combinat.sf.sfa zee
formal: new
needs: symmetric-functions.classical-bases
test: <s_λ,s_μ> = δ; not: <e_λ,m_μ> = δ.
from: cap:combinatorics.enumeration-and-structures

### symmetric-functions.hall-littlewood
kind: constructor
statement: P_λ(x;t), Q_λ, Q'_λ; Kostka-Foulkes K_{λμ}(t) = Σt^{charge}; t = 0 Schur, t = 1 monomial.
as-functor: Basis over Z[t]; specialization in t.
why: none
origin: native
compute: triangularity or charge
engines: Sage: sage.combinat.sf.hall_littlewood HallLittlewood (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/hall_littlewood.html), sage.combinat.sf.kfpoly {KostkaFoulkesPolynomial, kfpoly, schur_to_hl} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/kfpoly.html)
formal: new
needs: symmetric-functions.schur-basis symmetric-functions.hall-form
test: K_{(3),(1,1,1)}(t) = t³; not: K_{λμ}(1) = 1 always.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.hall_littlewood * combinat.sf.kfpoly *

### symmetric-functions.jack-and-macdonald
kind: constructor
statement: Jack P, J, Q (parameter α), zonal; Macdonald P, Q, J, H, H~ with K~_{λμ}(q,t); Pieri with arm-leg factors; nabla ∇H~_μ = t^{n(μ)}q^{n(μ')}H~_μ, theta operators; creation; Abreu-Nigro.
as-functor: Bases over Q(q,t) or Q(α); specializations q = t, q = 0.
why: generic parameters: denominators
origin: native
compute: orthogonalization or combinatorial formula
engines: Sage: sage.combinat.sf.macdonald {Macdonald, qt_kostka} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/macdonald.html), sage.combinat.sf.jack Jack (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/jack.html), sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{nabla, theta, theta_qt, omega_qt} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html)
formal: new
needs: symmetric-functions.hall-form symmetric-functions.schur-basis
test: P_λ(q,q) = s_λ; not: ∇ is multiplicative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.macdonald * combinat.sf.jack * combinat.sf.abreu_nigro * combinat.sf.ns_macdonald *

### symmetric-functions.k-schur-and-llt
kind: constructor
statement: Level k: k-bounded subspace with k-Schur s^{(k)}_λ(t), k-split, homogeneous; dual quotient with dual k-Schur, affine Schur; K-theoretic versions; LLT spin and cospin polynomials of a ribbon or tuple.
as-functor: Inclusions of levels; quotient dual to subspace.
why: none
origin: native
compute: recursion
engines: Sage: sage.combinat.sf.new_kschur {KBoundedSubspace, kSchur, K_kSchur} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/new_kschur.html), sage.combinat.sf.k_dual KBoundedQuotient (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/k_dual.html), sage.combinat.sf.llt LLT_class (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/llt.html)
formal: new
needs: symmetric-functions.schur-basis integer-partitions.k-schur-operations young-tableaux.ribbon-and-kstrong
test: s^{(k)}_λ = s_λ for hook length of (1,1) ≤ k; not: s^{(k)}_λ = s_λ for every k-bounded λ.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.new_kschur * combinat.sf.k_dual * combinat.sf.llt *

### symmetric-functions.plethysm
kind: method
statement: f[g]: p_k[g] = Adams ψ^k g, ring map in f; inner plethysm; frobenius and verschiebung; λ-ring structure on Sym_R for λ-ring R; coefficients raised by variables rule stated per variable.
as-functor: Monoid of plethysms acts on λ-rings: Sym is the free λ-ring on one generator.
why: base variables: ψ^k acts on chosen parameters q,t by powers, not on rationals
origin: native
compute: in the p basis
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{plethysm, inner_plethysm, adams_operator, verschiebung} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html); Macaulay2: plethysm (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2)
formal: new
needs: symmetric-functions.classical-bases
test: h_2[h_2] = s_4+s_22; not: f[g+h] = f[g]+f[h].
from: cap:combinatorics.enumeration-and-structures

### symmetric-functions.kronecker-and-reduced
kind: method
statement: Inner product s_λ*s_μ (p_λ*p_μ = δz_λp_λ), internal coproduct f(xy), reduced Kronecker product, arithmetic product, irreducible S_n character bases s~, induced trivial characters h~, rook bases, left-padded product, Hecke characters.
as-functor: Commutative product on each Sym^n ≅ class functions of S_n.
why: none
origin: native
compute: character tables
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{itensor, internal_coproduct, reduced_kronecker_product, arithmetic_product, left_padded_kronecker_product} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html), sage.combinat.sf.character {IrreducibleCharacterBasis, InducedTrivialCharacterBasis} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/character.html), sage.combinat.sf.hecke HeckeCharacter (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/hecke.html); Macaulay2: internalProduct (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2)
formal: new
needs: symmetric-functions.schur-basis symmetric-group-representations.frobenius-characteristic
test: s_21*s_21 = s_3+s_21+s_111; not: the unit of * is s_{1^n}.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.sf.character * combinat.sf.hecke *

### symmetric-functions.specializations
kind: method
statement: Principal (stable) x_i = q^{i-1}, exponential, evaluation at permutation eigenvalues, evaluation in n variables, restrict degree, lengths, parts; hook content formula.
as-functor: Ring homomorphisms Sym → R', a representable functor.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{principal_specialization, exponential_specialization, eval_at_permutation_roots, restrict_degree, restrict_partition_lengths} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html)
formal: new
needs: symmetric-functions.ring
test: s_λ(1^n) = Π(n+c)/h; not: the exponential specialization is defined over Z.
from: cap:combinatorics.enumeration-and-structures

### symmetric-functions.operators-and-positivity
kind: method
statement: Bernstein and Hall-Littlewood creation operators, ∂/∂p_1, is-Schur-positive test, Gessel-Reutenauer, Lehrer-Solomon, Shareshian-Wachs Eulerian, characters to Frobenius image; gcd and factorization in the polynomial ring.
as-functor: Linear endomorphisms of the graded module.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionAlgebra_generic_Element.{bernstein_creation_operator, hl_creation_operator, derivative_with_respect_to_p1, is_schur_positive, character_to_frobenius_image} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html), sage.combinat.sf.sfa SymmetricFunctionsBases.ParentMethods.{gessel_reutenauer, lehrer_solomon, Eulerian, carlitz_shareshian_wachs}
formal: new
needs: symmetric-functions.schur-basis
test: s_λ = B_{λ_1}…B_{λ_k}1; not: p_n is Schur positive.
from: cap:combinatorics.enumeration-and-structures
