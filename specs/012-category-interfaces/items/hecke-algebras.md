# hecke-algebras: Hecke-type algebras of Coxeter systems and reflection groups
objects: For a Coxeter system (W,S) (or a presented complex reflection group) and a commutative ring R with parameters (constant on conjugacy classes of generators): the quotient of the group algebra of the braid group R[B] by polynomial relations P_s(T_s) = 0. The Iwahori-Hecke algebra has (T_s-q_{1,s})(T_s-q_{2,s}) = 0. Chosen data: S and the parameters.
morphisms: Homomorphisms of R-algebras sending T_s to T_{φ(s)} for maps φ of generating sets preserving m and parameters; base change along ring maps preserving parameters.
kind: chosen
paired-with: none
equality: Elements: coordinates in the basis T_w; decidable for decidable R. Isomorphism of specializations (e.g. with the group algebra) is a theorem about parameters.
forgets-to: hecke-algebras.forget-to-algebras
parallel-routes: none

### hecke-algebras.forget-to-algebras
kind: functor
statement: The underlying associative R-algebra; as an R-module free on (T_w)_{w∈W} for Iwahori-Hecke algebras with any parameters.
as-functor: Functor to associative algebras.
why: none
origin: native
compute: no computation
engines: Sage: sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/iwahori_hecke_algebra.html)
formal: new (existence of the algebra; lean-categories LeanCategories/ForMathlib/HeckeGenericAlgebraData.lean has GenericAlgebraData, the multiplication on the free module on W as data)
needs: 075.free-algebra
test: for W = S_3 the rank is 6; not: the rank depends on the parameters.
from: cap:algebras.hecke-families

### hecke-algebras.iwahori-hecke
kind: constructor
statement: H(W;q_1,q_2) with T_wT_s = T_{ws} if ws > w and (q_1+q_2)T_w - q_1q_2T_{ws} otherwise. At q_1 = 1, q_2 = -1 it is R[W].
as-functor: Functor in (W,S), R and the parameters; parabolic inclusions give subalgebras H(W_J) over which H is free.
why: finitely generated: computability only
origin: native
compute: W finitely generated; multiplication along reduced words
engines: Sage: sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra.{T, coxeter_group, coxeter_type, q1, q2} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/iwahori_hecke_algebra.html), sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra; Chevie.jl: hecke (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/HeckeAlgebras.jl), Tbasis (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/Algebras.jl)
formal: lean-categories LeanCategories/ForMathlib/HeckeGenericAlgebraData.lean (GenericAlgebraData: the rules for the multiplication as data, a_s = q_1+q_2, b_s = −q_1q_2) ; new for existence, uniqueness and the case R[W]
needs: hecke-algebras.forget-to-algebras coxeter-systems.reduced-words
test: for q_1q_2 invertible T_s^-1 = (T_s - q_1 - q_2)/(-q_1q_2); not: T_s² = 1 for q_1 = q ≠ 1, q_2 = -1.
from: cap:algebras.hecke-families; Sage names of the same operation: algebras.iwahori_hecke_algebra *

### hecke-algebras.involutions
kind: map
statement: For q_1q_2 invertible: the bar involution T_w ↦ T_{w^-1}^-1, semilinear for an involution of R with q_i ↦ q_i^-1 (v ↦ v^-1 for the parameters v², -1), the anti-involution T_w ↦ T_{w^-1}, the Goldman involution T_s ↦ q_1q_2T_s^-1, which exchanges the eigenvalues q_1 and q_2, commuting pairwise.
as-functor: Natural automorphisms or anti-automorphisms, semilinear for the bar.
why: none
origin: native
compute: along reduced words
engines: Sage: sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/iwahori_hecke_algebra.html)
formal: new
needs: hecke-algebras.iwahori-hecke
test: bar(T_s) = T_s^-1; not: bar fixes T_s for generic parameters.
from: cap:algebras.hecke-families

### hecke-algebras.kazhdan-lusztig-basis
kind: method
statement: For parameters v², -1 over Z[v,v^-1]: the unique bar-invariant basis C'_w = v^{-ℓ(w)} Σ_{y≤w}P_{y,w}(v²)T_y, P_{w,w} = 1, deg P_{y,w} ≤ (ℓ(w)-ℓ(y)-1)/2 for y < w; and the dual form C_w. Analogous bases A, B, and for unequal parameters with an order.
as-functor: Functor on isomorphisms and parabolic inclusions; P_{y,w} for w in W_J equals the one computed in W_J.
why: none
origin: native
compute: recursion with mu-coefficients; finite intervals
engines: Sage: sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra.{C, Cp, A, B} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/iwahori_hecke_algebra.html), sage.combinat.kazhdan_lusztig KazhdanLusztigPolynomial.* (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/kazhdan_lusztig.html); Chevie.jl: Cpbasis (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/KL.jl), KLPol
formal: new
needs: hecke-algebras.involutions coxeter-groups.bruhat-order
test: in S_4, P_{s_2,s_2s_1s_3s_2} = 1+q; not: P_{y,w} = 1 for all y ≤ w in S_4.
from: cap:algebras.hecke-families cap:combinatorics.enumeration-and-structures

### hecke-algebras.zero-hecke
kind: constructor
statement: q_1 = 1 (or -1), q_2 = 0: the monoid algebra of the 0-Hecke monoid (W,∗), π_s² = π_s. For finite W over a field its simple modules are one-dimensional, indexed by subsets of S; it is not semisimple when some m(s,t) ≥ 3.
as-functor: Specialization; functor to monoid algebras.
why: finite W: classification of simple modules
origin: derived hecke-algebras.iwahori-hecke coxeter-systems.demazure-product
compute: direct
engines: Sage: sage.categories.coxeter_groups CoxeterGroups.ParentMethods.demazure_product (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_groups.html), sage.combinat.symmetric_group_representations * (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_representations.html)
formal: new (MonoidAlgebra of (W,∗))
needs: hecke-algebras.iwahori-hecke coxeter-systems.demazure-product
test: for S_3 there are 4 simple modules; not: the 0-Hecke algebra of S_3 is semisimple.
from: op:coxeter_groups:CoxeterGroups.ParentMethods.demazure_product cap:combinatorics.enumeration-and-structures

### hecke-algebras.nil-coxeter
kind: constructor
statement: q_1 = q_2 = 0: u_s² = 0; basis u_w with u_vu_w = u_{vw} if lengths add and 0 otherwise. Fomin-Stanley homogeneous elements h_k (sums over cyclically decreasing or Pieri elements) and k-Schur operators live here for affine type A.
as-functor: Functor in (W,S); acts by divided differences on polynomials.
why: none
origin: derived hecke-algebras.iwahori-hecke coxeter-systems.length
compute: direct
engines: Sage: sage.algebras.nil_coxeter_algebra NilCoxeterAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/nil_coxeter_algebra.html), sage.algebras.nil_coxeter_algebra NilCoxeterAlgebra.*
formal: new
needs: hecke-algebras.iwahori-hecke weyl-groups.pieri-factors
test: u_1u_2u_1 = u_2u_1u_2 ≠ 0; not: u_1u_2u_1u_2 ≠ 0 in type A2.
from: cap:algebras.hecke-families

### hecke-algebras.affine-nil-temperley-lieb
kind: constructor
statement: Type A_{n-1}^(1): generators a_0..a_{n-1}, a_i² = 0, a_ia_{i±1}a_i = 0, a_ia_j = a_ja_i for non-adjacent; quotient of the affine nil-Coxeter algebra with basis fully commutative elements.
as-functor: Object for each n ≥ 3; quotient functor from hecke-algebras.nil-coxeter.
why: n ≥ 3: for n = 2 the diagram has an edge of infinite label
origin: native
compute: reduced words up to commutation
engines: Sage: sage.algebras.affine_nil_temperley_lieb AffineNilTemperleyLiebTypeA (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/affine_nil_temperley_lieb.html), sage.algebras.affine_nil_temperley_lieb AffineNilTemperleyLiebTypeA.*
formal: new
needs: hecke-algebras.nil-coxeter coxeter-systems.fully-commutative
test: a_1a_2a_1 = 0; not: the algebra has finite rank for n = 3.
from: cap:algebras.hecke-families

### hecke-algebras.yokonuma
kind: constructor
statement: Y_{d,n}(q): generators g_1..g_{n-1} (braid relations), commuting t_1..t_n with t_i^d = 1, g_it_j = t_{s_i(j)}g_i, g_i² = 1 + (q-q^-1)e_ig_i, e_i = (1/d)Σ_s t_i^st_{i+1}^{-s}; basis t^a g_w, rank d^n n!. Generalized to Weyl groups acting on a torus of order-d elements.
as-functor: Functor in the ring; for d = 1 it is hecke-algebras.iwahori-hecke of S_n.
why: d invertible in R: the idempotents e_i
origin: native
compute: direct
engines: Sage: sage.algebras.yokonuma_hecke_algebra YokonumaHeckeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/yokonuma_hecke_algebra.html), sage.algebras.yokonuma_hecke_algebra YokonumaHeckeAlgebra*
formal: new
needs: hecke-algebras.iwahori-hecke
test: e_i² = e_i; not: Y_{2,2} has rank 4 (it is 8).
from: cap:algebras.hecke-families

### hecke-algebras.ariki-koike
kind: constructor
statement: Cyclotomic Hecke algebra of G(r,1,n): T_0,..,T_{n-1}, Π(T_0-u_i) = 0, (T_i-q)(T_i+1) = 0, T_0T_1T_0T_1 = T_1T_0T_1T_0, braid relations. For q invertible it is free of rank r^n n!, with basis L_1^{a_1}…L_n^{a_n}T_w; Jucys-Murphy elements L_i = q^{1-i}T_{i-1}…T_0…T_{i-1} commute.
as-functor: Functor in ring and parameters; at q = 1, u_i = ζ^i it is the group algebra of G(r,1,n).
why: none
origin: native
compute: direct in the LT basis
engines: Sage: sage.algebras.hecke_algebras.ariki_koike_algebra ArikiKoikeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hecke_algebras/ariki_koike_algebra.html), sage.algebras.hecke_algebras.ariki_koike_algebra ArikiKoikeAlgebra.*; Chevie.jl: hecke (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/HeckeAlgebras.jl)
formal: new
needs: hecke-algebras.iwahori-hecke complex-reflection-groups.coloured-permutations
test: r = 2, n = 2 has rank 8; not: L_1 and L_2 do not commute.
from: cap:algebras.ariki-koike-specht

### hecke-algebras.specht-modules
kind: constructor
statement: For a multipartition λ of n the Specht module S^λ with basis standard tableaux of shape λ; T_i acts by a 2×2 (seminormal or Murphy/Dipper-James) rule and L_i with triangular content eigenvalues. For semisimple parameters these are all irreducibles.
as-functor: Family of modules, compatible with parameters; restriction to n-1 has a filtration by removing nodes.
why: semisimple parameters: at roots of unity Specht modules can be reducible; seminormal form needs contents to separate
origin: native
compute: direct
engines: Sage: sage.algebras.hecke_algebras.ariki_koike_specht_modules SpechtModule (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hecke_algebras/ariki_koike_specht_modules.html), sage.combinat.tableau_tuple StandardTableaux* (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau_tuple.html), sage.combinat.specht_module * (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/specht_module.html)
formal: new
needs: hecke-algebras.ariki-koike young-tableaux.standard
test: for r = 1, λ = (2,1) the rank is 2; not: S^{(2,1)} is irreducible for the group algebra of S_3 over F_3.
from: cap:algebras.ariki-koike-specht cap:combinatorics.enumeration-and-structures; Sage names of the same operation: algebras.hecke_algebras.ariki_koike_specht_modules *

### hecke-algebras.jucys-murphy
kind: method
statement: For type A the elements L_k = Σ_{i<k} (i k)-type (q-analogue) generate a commutative subalgebra; symmetric polynomials in them are central, and generically give the whole centre.
as-functor: Homomorphism from R[x_1..x_n]^{S_n} to the centre.
why: generic: over an arbitrary ring the centre is still spanned by symmetric polynomials for q=1 over Z (Farahat-Higman), for general q this is a theorem of Francis-Graham
origin: native
compute: direct
engines: Sage: sage.algebras.iwahori_hecke_algebra IwahoriHeckeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/iwahori_hecke_algebra.html), sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.jucys_murphy (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html)
formal: new
needs: hecke-algebras.iwahori-hecke
test: for S_3, (12) and (13)+(23) commute; not: (13)+(23) is central in Q[S_3].
from: cap:algebras.hecke-families cap:combinatorics.enumeration-and-structures

### hecke-algebras.centre-and-characters
kind: method
statement: Geck-Pfeiffer: for finite W, T_w and T_{w'} have equal character values for w,w' of minimal length in one conjugacy class; class polynomials f_{w,C} express T_w modulo commutators; the centre has the dual basis z_C. Schur elements s_χ and generic degrees come from the trace τ(T_w) = δ_{w,1}.
as-functor: Character table over Q(v) specializing to that of W.
why: finite W: minimal length representatives in finite classes
origin: native
compute: finite W: tables or recursion
engines: Chevie.jl: CharTable (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/Algebras.jl), schur_elements (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/HeckeAlgebras.jl)
formal: new
needs: hecke-algebras.iwahori-hecke weyl-groups.conjugacy-and-characters
test: the index character of H(S_3) has T_w ↦ q^{ℓ(w)}; not: τ(T_s²) = 0 for q ≠ 0.
from: cap:algebras.hecke-families

### hecke-algebras.cubic-hecke
kind: constructor
statement: R[B_n]/(s_1³ - us_1² + vs_1 - w) with w invertible, for n ≤ 5 free of the rank |G| of the finite quotient (n = 2,3,4,5: 3, 24, 648, 155520, groups Z/3, G_4, G_25, G_32), over Z[u,v,w^{±1}] or its splitting ring Z[a,b,c^±..]; with Markov traces.
as-functor: Functor in the parameter ring; quotient map from the braid group algebra; mirror involution s_i ↦ s_i^-1 over u ↦ v/w, v ↦ u/w, w ↦ 1/w.
why: n ≤ 5: for n ≥ 6 the quotient braid group B_n/<s³> is infinite (Coxeter)
origin: native
compute: n ≤ 4 with explicit basis (Marin); irreducible matrix representations over the splitting ring
engines: Sage: sage.algebras.hecke_algebras.cubic_hecke_algebra CubicHeckeAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hecke_algebras/cubic_hecke_algebra.html), sage.algebras.hecke_algebras.cubic_hecke_algebra CubicHeckeAlgebra.*; Chevie.jl: hecke (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/HeckeAlgebras.jl)
formal: new
needs: complex-reflection-groups.presentation coxeter-systems.braid-group
test: for n = 3 the rank is 24; not: for n = 2 the rank is 2.
from: cap:algebras.cubic-hecke; Sage names of the same operation: algebras.hecke_algebras.cubic_hecke_algebra * algebras.hecke_algebras.cubic_hecke_base_ring * algebras.hecke_algebras.cubic_hecke_matrix_rep *

### hecke-algebras.markov-trace
kind: method
statement: A family of R-linear traces tr_n on the type A_{n-1} algebras H_n, tr_1(1) = 1, tr_{n+1}(x) = tr_n(x) and tr_{n+1}(xT_n) = z tr_n(x) for x ∈ H_n; it exists uniquely over Z[q^±,z] (Ocneanu; q_1 = q, q_2 = -1). Then tr_{n+1}(xT_n^-1) = q^-1(z+1-q) tr_n(x), and rescaling by the exponent sum and the number of strands makes both stabilizations agree and gives the HOMFLY polynomial of a braid closure.
as-functor: Natural family for inclusions H_n ⊆ H_{n+1}.
why: none
origin: native
compute: recursion on n
engines: Sage: sage.algebras.hecke_algebras.cubic_hecke_algebra CubicHeckeAlgebra.characters (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/hecke_algebras/cubic_hecke_algebra.html), sage.groups.braid Braid.markov_trace (https://github.com/sagemath/sage/tree/10.9/src/sage/groups)
formal: new
needs: hecke-algebras.iwahori-hecke coxeter-systems.braid-group
test: tr(T_1) = z tr(1); not: tr(T_1T_2) = z for n = 3 (it is z²).
from: cap:algebras.cubic-hecke cap:groups.artin-and-braid

### hecke-algebras.is-semisimple
kind: decision
statement: Over a field, H(W) for finite W is semisimple iff no Schur element vanishes; for S_n with parameters q ≠ 0, -1 iff [n]_q! ≠ 0; Ariki's criterion for the Ariki-Koike algebra with q ≠ 0: Π_{i=1}^n(1+q+…+q^{i-1})·Π_{i<j}Π_{|d|<n}(q^du_i-u_j) ≠ 0.
as-functor: Property of the specialization; open condition on parameters.
why: finite W: finite-dimensional algebra; field: semisimplicity by Schur elements
origin: native
compute: exact arithmetic
engines: Chevie.jl: schur_elements (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/HeckeAlgebras.jl)
formal: mathlib IsSemisimpleRing (the notion only) ; new for the three criteria
needs: hecke-algebras.centre-and-characters
test: H(S_3) at q = -1 is not semisimple; not: H(S_3) over Q at q = 2 is not semisimple.
from: none

### hecke-algebras.decomposition-numbers
kind: method
statement: For e-restricted (Kleshchev) λ the simple module D^λ = S^λ/rad; d_{λμ} = [S^λ:D^μ]. In characteristic 0 they are values at v = 1 of canonical basis coefficients of the Fock space (Ariki).
as-functor: Matrix of the decomposition map between Grothendieck groups.
why: characteristic 0 for the canonical basis statement; positive characteristic differs by adjustment matrices
origin: native
compute: LLT algorithm
engines: Sage: sage.algebras.quantum_groups.fock_space FockSpace (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/fock_space.html)
formal: new
needs: hecke-algebras.specht-modules quantum-groups.fock-space
test: for e = 3, n = 3 the module S^{(2,1)} has two composition factors; not: the decomposition matrix of S_3 at e = 3 is the identity.
from: cap:algebras.fock-space cap:algebras.quantum-groups-and-representations

### hecke-algebras.double-affine
kind: constructor
statement: The double affine Hecke algebra: generated by H(W_0;t), group algebras of X and Y lattices with Bernstein-Lusztig cross relations, parameters q,t; the polynomial representation on K[X] by Demazure-Lusztig operators is faithful for generic q.
as-functor: Functor on based affine data; X,Y duality is an anti-isomorphism to the dual datum.
why: generic q: faithfulness fails at roots of unity
origin: native
compute: PBW basis X^λT_wY^μ
engines: Sage: sage.combinat.root_system.hecke_algebra_representation HeckeAlgebraRepresentation (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/hecke_algebra_representation.html)
formal: new
needs: weyl-characters.demazure-lusztig-operators affine-weyl-groups.translations
test: for t = 1, T_w = w and Y^λ acts by q-shifts; not: X^λ and Y^μ commute.
from: cap:combinatorics.enumeration-and-structures

### hecke-algebras.bernstein-presentation
kind: comparison
statement: For W_e = P' ⋊ W_0, parameters q, −1 with a chosen invertible q^{1/2}: H(W_e) = H(W_a) ⋊ Ω has elements θ_λ (λ ∈ P') with θ_λ = q^{−ℓ(t_λ)/2}T_{t_λ} for dominant λ and θ_{λ+μ} = θ_λθ_μ; {θ_λT_w : w ∈ W_0} is a basis, and θ_λT_s − T_sθ_{sλ} = (q−1)(θ_λ − θ_{sλ})/(1 − θ_{−α^∨}) for the simple coroot α^∨ of s. Over Z[q^{±1/2}] the centre is R[P']^{W_0}.
as-functor: On isomorphisms of (based root datum, P') and base change of (R,q^{1/2}); R[P'] → H is a natural algebra map.
why: equal parameters: unequal ones change the relation when α takes only even values on P'
origin: native
compute: rewriting to the basis θ_λT_w
engines: Sage: sage.combinat.root_system.hecke_algebra_representation HeckeAlgebraRepresentation.Y (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/hecke_algebra_representation.html)
formal: new
needs: hecke-algebras.iwahori-hecke affine-weyl-groups.translations affine-weyl-groups.fundamental-group-omega
test: for A1 and λ = α^∨, θ_λT_1 − T_1θ_{−λ} = (q−1)(θ_λ+1); not: θ_λ = q^{−ℓ(t_λ)/2}T_{t_λ} for every λ.
from: none

### hecke-algebras.left-cell-module
kind: constructor
statement: H the Hecke algebra of (W,S) over ℤ[v,v^{−1}] with the basis C'_w; x ≤_L y is the preorder generated by "C'_x occurs in C'_sC'_y for some s∈S". For a left cell Γ let H_{≤Γ} be the span of the C'_x with x≤_L y for y∈Γ, and H_{<Γ} the span of those x∉Γ among them. Both are left ideals, and the left cell module H_{≤Γ}/H_{<Γ} is free with basis the classes of C'_w, w∈Γ. The action is C'_sC'_w=(v+v^{−1})C'_w if sw<w, and C'_{sw}+Σ_{z<w, sz<z}μ(z,w)C'_z if sw>w, where terms outside Γ are 0 in the quotient. Right cells give right modules and two-sided cells give bimodules.
as-functor: natural for isomorphisms of Coxeter systems; the modules are the subquotients of the filtration of H by the left ideals H_{≤Γ}.
why: none
origin: derived hecke-algebras.kazhdan-lusztig-basis coxeter-systems.kazhdan-lusztig-cells
compute: for finite W the W-graph: the descent sets and the numbers μ(z,w) on Γ
engines: Chevie.jl: LeftCell, representation (https://github.com/jmichel7/Chevie.jl/blob/dfbb4cef4f148d6c271613a22cc807833ea45f34/src/KL.jl)
formal: lean-categories LeanCategories.Hecke.leftCellModuleCarrierBy (the quotient of the two spans as a scalar module, for a family and a preorder given as arguments) ; new for C'_w, ≤_L, the left ideals, the action and the basis
needs: hecke-algebras.kazhdan-lusztig-basis coxeter-systems.kazhdan-lusztig-cells 025.quotient
test: for S_3 with S={s,t} and Γ={t,st}: C'_s[C'_t]=[C'_{st}] and C'_t[C'_{st}]=[C'_t]; the four left cell modules have ranks 1+2+2+1=6. not: the span of C'_t and C'_{st} is a left ideal (C'_tC'_{st}=C'_{tst}+C'_t).
from: ; lean-categories #241

### hecke-algebras.parabolic-kazhdan-lusztig
kind: map
statement: (W,S) a Coxeter system, J ⊆ S, W^J the minimal length representatives of W/W_J. For each of the two characters T_s ↦ u of the Hecke algebra of W_J, u ∈ {−1,q}, the induced module has a bar involution and a unique bar-invariant basis, with polynomials P^{J,u}_{x,w} ∈ ℤ[q], x ≤ w in W^J (Deodhar). P^{J,q}_{x,w} = Σ_{z∈W_J}(−1)^{ℓ(z)}P_{xz,w}, a finite sum because P_{xz,w} = 0 unless xz ≤ w; for finite W_J with longest element w_J, P^{J,−1}_{x,w} = P_{xw_J,ww_J}. For J = ∅ both are P_{x,w}.
as-functor: Transition matrix between two bases of an induced module; for J ⊆ J' the projections W^J → W^{J'} relate the modules.
why: W_J finite only for the second formula, w_J does not exist otherwise; the definition holds for all J
origin: native
compute: W with solvable word problem, by the recursion for the bar-invariant basis on the finite interval below w
engines: Sage: CoxeterGroup.parabolic_kazhdan_lusztig_polynomial (https://github.com/sagemath/sage/blob/10.9/src/sage/libs/coxeter3/coxeter_group.py), the alternating sum; Coxeter3 (https://github.com/tscrim/coxeter3)
formal: new
needs: hecke-algebras.kazhdan-lusztig-basis coxeter-systems.parabolic-factorization coxeter-groups.bruhat-order
test: type A_3, J = {1,3}, x = s_2, w = s_2s_1s_3s_2: P^{J,q}_{x,w} = q and P^{J,−1}_{x,w} = 1. not: the two families agree for all J.
from: m:tail-rep:parabolic_kazhdan_lusztig
