# symmetric-group-representations: Representations of symmetric groups with combinatorial models
objects: Left R[S_n]-modules over a commutative ring R, with the chosen chain S_1 ⊂ S_2 ⊂ … and chosen indexing by partitions of n; models with distinguished bases.
morphisms: R[S_n]-linear maps.
kind: chosen
paired-with: arbitrary modules over the group algebra (025.from-action)
equality: Over a field of characteristic 0: equality of characters decides isomorphism.
forgets-to: 025.from-action
parallel-routes: none

### symmetric-group-representations.permutation-modules
kind: constructor
statement: M^λ = R[S_n/S_λ] with basis tabloids of shape λ; Hom(M^λ,M^μ) has basis double cosets = non-negative integer matrices with row sums λ, column sums μ; character h_λ.
as-functor: Functor on compositions with refinement maps.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.tabloid_module (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.specht_module TabloidModule (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/specht_module.html)
formal: mathlib Representation.ofMulAction (permutation module of a set with group action) ; new for tabloids and the basis of Hom(M^λ,M^μ)
needs: young-tableaux.tabloids 025.from-action
test: rank n!/Πλ_i!; not: M^λ is irreducible for λ = (n-1,1).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.specht_module *

### symmetric-group-representations.specht-module
kind: constructor
statement: S^λ ⊆ M^λ spanned by polytabloids e_T = Σ_{σ∈C(T)}sgn(σ)σ{T}; Z-free with basis standard T; Specht modules of arbitrary diagrams of cells; Garnir straightening; dual S^{λ*} ≅ S^{λ'}⊗sgn.
as-functor: Compatible with base change; restriction to S_{n-1} filtered by S^{λ-corner}.
why: none
origin: native
compute: integral matrices
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{specht_module, specht_module_dimension} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.diagram Diagram.{specht_module, specht_module_dimension} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram.html); Macaulay2: spechtPolynomials (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SpechtModule.m2), straighteningAlgorithm
formal: new from YoungDiagram (shapes)
needs: symmetric-group-representations.permutation-modules young-tableaux.standard
test: rank S^{(2,1)} = 2; not: S^{(2)} and S^{(1,1)} are non-isomorphic over F_2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram *

### symmetric-group-representations.irreducibles
kind: theorem
statement: Over a field of characteristic 0 the S^λ are the irreducibles, all defined over Q; over characteristic p, D^λ = S^λ/(S^λ∩S^{λ⊥}) ≠ 0 iff λ is p-regular, and these are all the irreducibles.
as-functor: Bijection of (p-regular) partitions with isomorphism classes.
why: field: simple modules; p-regular labels
origin: native
compute: rank of the Gram matrix
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{simple_module, simple_module_dimension, simple_module_parameterization} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.specht_module SimpleModule (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/specht_module.html); GAP: CharacterTable (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ctbl.gd)
formal: new
needs: symmetric-group-representations.specht-module
test: F_2, n = 3: two irreducibles, of dimensions 1 and 2; not: dim D^λ = dim S^λ always.
from: cap:combinatorics.enumeration-and-structures

### symmetric-group-representations.young-idempotents
kind: method
statement: Row and column sums a_T, b_T, Young symmetrizers c_T = a_Tb_T with c_T² = (n!/f^λ)c_T; central orthogonal idempotents ε^λ = (f^λ/n!)Σχ^λ(σ^{-1})σ; p-block and ladder idempotents.
as-functor: Decomposition of the algebra; natural for S_n conjugation.
why: n! invertible for ε^λ; block idempotents are defined over local rings
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{young_symmetrizer, central_orthogonal_idempotent, central_orthogonal_idempotents, ladder_idempotent} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.symmetric_group_algebra {a, b, e, e_hat, kappa}
formal: new
needs: symmetric-group-representations.irreducibles
test: Σε^λ = 1; not: Young symmetrizers of different standard tableaux of one shape are orthogonal for all n.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.symmetric_group_algebra {a, b, e, e_hat, kappa, pi_ik, seminormal_test}

### symmetric-group-representations.seminormal-and-orthogonal
kind: constructor
statement: Young seminormal, natural and orthogonal matrices on standard tableaux, using axial distances; orthogonal form over R with square roots; seminormal matrix units ε_ik; diagonalizes Jucys-Murphy elements.
as-functor: Compatible with S_1 ⊂ … ⊂ S_n (Gelfand-Tsetlin basis); unique up to scaling.
why: contents separate standard tableaux: characteristic 0 or > n
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{seminormal_basis, epsilon_ik} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.symmetric_group_representations {SymmetricGroupRepresentation, SymmetricGroupRepresentations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_representations.html); Oscar: irreducible_modules (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/GModule.jl)
formal: new
needs: symmetric-group-representations.irreducibles
test: s_i has eigenvalues ±1; not: the seminormal form is defined over Z.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.symmetric_group_representations * combinat.symmetric_group_algebra epsilon* combinat.symmetric_group_algebra e_ik

### symmetric-group-representations.cellular-bases
kind: constructor
statement: Murphy basis x_{st} and Kazhdan-Lusztig basis C'_w ↔ (P,Q) as cellular bases of R[S_n], cells by dominance order; cell modules ≅ Specht (dual) modules.
as-functor: Object of the category of cellular algebras; base change.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{murphy_basis, murphy_basis_element, kazhdan_lusztig_cellular_basis, kazhdan_lusztig_basis_element, cell_module, cell_module_indices, cell_poset} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html), sage.combinat.symmetric_group_algebra {MurphyBasis, KLCellularBasis, SGACellularBasis}
formal: new from lean-categories LeanCategories.Hecke.leftCellModuleCarrier (cell module of a supplied basis and preorder, definition)
needs: young-tableaux.rsk hecke-algebras.kazhdan-lusztig-basis integer-partitions.dominance-order
test: unit is x_{tt} for λ = (1^n); not: the two bases are equal for n ≥ 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.symmetric_group_algebra *CellularBasis* combinat.symmetric_group_algebra MurphyBasis*

### symmetric-group-representations.fourier-transform
kind: functor
statement: R[S_n] ≅ ⊕_λ M_{f^λ}(R) by the seminormal or unitary representation matrices; inverse; Plancherel. The inverse sends (M_λ) to the function w ↦ (1/n!)Σ_λ f^λ·tr(ρ_λ(w^{-1})M_λ).
as-functor: Algebra isomorphism; depends on chosen matrices.
why: n! invertible
origin: native
compute: n!×n! matrix
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.dft (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html)
formal: mathlib IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed (existence for a semisimple algebra over an algebraically closed field) ; new for the isomorphism by representation matrices, its inverse and Plancherel
needs: symmetric-group-representations.seminormal-and-orthogonal
test: Σ(f^λ)² = n!; not: it exists over Z.
from: cap:combinatorics.enumeration-and-structures

### symmetric-group-representations.restriction-maps
kind: functor
statement: Inclusions S_m → S_n, retractions (plain, direct product, Okounkov-Vershik) R[S_n] → R[S_m], left and right action products; monomial from smaller permutation.
as-functor: Inclusions are algebra maps; retractions are linear, bimodule maps over R[S_m], not algebra maps in general.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{canonical_embedding, retract_plain, retract_direct_product, retract_okounkov_vershik, left_action_product, right_action_product, monomial_from_smaller_permutation} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html)
formal: mathlib Equiv.Perm.extendDomainHom, MonoidAlgebra.mapDomainRingHom (inclusion S_m → S_n and the induced ring map) ; new for the retractions
needs: 025.restriction-of-scalars 025.extension-of-scalars
test: retract∘embedding = id for the plain one; not: the retractions are multiplicative.
from: cap:combinatorics.enumeration-and-structures

### symmetric-group-representations.frobenius-characteristic
kind: functor
statement: ch: ⊕R(S_n) → Sym, [S^λ] ↦ s_λ; induction product ↦ product, restriction ↦ coproduct, inner tensor ↦ Kronecker product, wreath induction ↦ plethysm; isometry.
as-functor: Isomorphism of graded self-dual Hopf rings.
why: characteristic 0 coefficients field
origin: native
compute: finite
engines: Sage: sage.combinat.sf.sfa SymmetricFunctionsBases.ParentMethods (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html); Macaulay2: toS (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SchurRings.m2)
formal: new from Rep.ind and Representation.char_orthonormal
needs: symmetric-group-representations.irreducibles symmetric-functions.schur-basis
test: ch(sgn_n) = e_n; not: the inner tensor product corresponds to s_λs_μ.
from: cap:combinatorics.enumeration-and-structures

### symmetric-group-representations.garsia-procesi
kind: constructor
statement: R_μ = Q[x_1..x_n]/I_μ (Tanisaki ideal), graded S_n-module, graded characteristic the modified Hall-Littlewood function; cohomology of a Springer fibre; coinvariant algebra for μ = (1^n).
as-functor: Order-reversing in dominance: R_μ ↠ R_ν for ν ≥ μ.
why: none
origin: native
compute: finite linear algebra
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.garsia_procesi_module (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html)
formal: new
needs: symmetric-functions.hall-littlewood
test: dim R_μ = n!/Πμ_i!; not: R_μ is irreducible for μ = (2,1).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.garsia_procesi_module

### symmetric-group-representations.shuffling-elements
kind: method
statement: Binary unshuffle sums, Reiner-Saliola-Welker random-to-random elements R_k (commuting), semi-RSW elements; eigenvalues are integers for RSW.
as-functor: Elements of the group algebra; act on every module.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.symmetric_group_algebra SymmetricGroupAlgebra_n.{rsw_shuffling_element, semi_rsw_element, binary_unshuffle_sum} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/symmetric_group_algebra.html)
formal: new
needs: symmetric-group-representations.fourier-transform
test: the R_k commute with each other; not: they are central.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.symmetric_group_algebra *

### symmetric-group-representations.projective-representations
kind: method
statement: Schur double covers of S_n and A_n for n ≥ 4; irreducible spin characters of S_n indexed by strict partitions λ of n, one if n-ℓ(λ) is even and two associate ones if it is odd; Schur Q-functions as characteristic.
as-functor: Modules over a twisted group algebra.
why: n ≥ 4: for n ≤ 3 the Schur multiplier is trivial; it is Z/2 for S_n and A_n with n ≥ 4, except Z/6 for A_6 and A_7
origin: native
compute: character tables
engines: GAP: SchurCoverOfSymmetricGroup (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/schursym.gd), BasicSpinRepresentationOfSymmetricGroup
formal: new
needs: symmetric-group-representations.frobenius-characteristic
test: basic spin representation of S_n has dimension 2^{⌊(n-1)/2⌋}; not: spin characters are characters of S_n.
from: none

### symmetric-group-representations.wreath-product-characters
kind: constructor
statement: G a finite group, G_n = G≀S_n = G^n⋊S_n, over ℂ. Conjugacy classes of G_n ↔ families of partitions (ρ(c)) over the classes c of G with Σ|ρ(c)| = n, by the cycle products of (g,σ). Irreducibles ↔ families λ = (λ(χ)) over χ ∈ Irr G with Σ|λ(χ)| = n. ⊕_nR(G_n) ≅ ⊗_χSym as graded Hopf algebras, X^λ ↦ ∏_χ s_{λ(χ)} in the variables with p_r(χ) = Σ_c |Z_G(c)|^{−1}χ(c)p_r(c); X^λ on the class ρ is the coefficient given by pairing with ∏_c p_{ρ(c)}(c). dim X^λ = n!∏_χ f^{λ(χ)}(dim χ)^{|λ(χ)|}/|λ(χ)|!.
as-functor: Group homomorphisms G → G' induce restriction maps; the isomorphism of Hopf algebras is natural for them.
why: finite G for finitely many classes; characteristic 0 for semisimplicity: for p | n!|G| there are fewer irreducibles than classes
origin: native
compute: exact from the character table of G, with values in its character field
engines: Sage: symmetrica.kranztafel for G = S_m (https://github.com/sagemath/sage/blob/10.9/src/sage/libs/symmetrica/sc.pxi); GAP: CharacterTableWreathSymmetric (https://docs.gap-system.org/doc/ref/chap71.html)
formal: new
needs: symmetric-group-representations.frobenius-characteristic 013.wreath-product symmetric-functions.schur-basis
test: S_2≀S_2 has 5 classes and irreducible dimensions 1,1,1,1,2. not: S_2≀S_3 has 9 classes (it has 10).
from: m:tail-misc:wreath_characters
