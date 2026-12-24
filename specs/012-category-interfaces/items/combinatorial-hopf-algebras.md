# combinatorial-hopf-algebras: Combinatorial Hopf algebras
objects: Graded connected Hopf algebras H = ⊕H_n over a commutative ring R with H_0 = R and each H_n free of finite rank, with a chosen character ζ: H → R where stated (Aguiar-Bergeron-Sottile). The bases are additional chosen data with an indexing species.
morphisms: Graded Hopf algebra homomorphisms preserving ζ.
kind: chosen
paired-with: the same without ζ: graded connected Hopf algebras (076-bialgebras-and-hopf-algebras)
equality: Coordinates in a chosen basis degree by degree.
forgets-to: combinatorial-hopf-algebras.graded-dual
parallel-routes: none

### combinatorial-hopf-algebras.universal-character
kind: theorem
statement: QSym with ζ(f) = f(1,0,0,…) is terminal: each (H,ζ) has a unique ζ-preserving morphism H → QSym; cocommutative H factors through Sym.
as-functor: Terminal object; h ↦ Σ_α ζ_α(h)M_α.
why: none
origin: native
compute: degreewise
engines: Sage: sage.combinat.ncsf_qsym.qsym QuasiSymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/qsym.html)
formal: new from combinatorial-hopf-algebras.quasisymmetric-functions and symmetric-functions.ring
needs: combinatorial-hopf-algebras.quasisymmetric-functions symmetric-functions.ring
test: the chromatic symmetric function arises from graphs; not: Sym is terminal among all H.
from: cap:combinatorics.enumeration-and-structures

### combinatorial-hopf-algebras.graded-dual
kind: functor
statement: H ↦ H^∘ = ⊕Hom_R(H_n,R), exchanging product and coproduct; pairings Sym self-dual, QSym/NSym, FQSym self-dual, WQSym/WQSym*, NCSym/NCSym*, shuffle/tensor.
as-functor: Contravariant equivalence on objects with finite free pieces.
why: finite rank in each degree
origin: native
compute: degreewise transposes
engines: Sage: sage.combinat.ncsf_qsym.generic_basis_code BasesOfQSymOrNCSF.ParentMethods.{duality_pairing, duality_pairing_matrix} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/generic_basis_code.html), sage.combinat.ncsf_qsym.ncsf NonCommutativeSymmetricFunctions.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/ncsf.html)
formal: new from 025.dual
needs: 025.dual
test: <xy,f> = <x⊗y,Δf>; not: H is always self-dual.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ncsf_qsym.generic_basis_code *

### combinatorial-hopf-algebras.quasisymmetric-functions
kind: constructor
statement: QSym: bounded-degree power series with coefficients of x_{i_1}^{a_1}…x_{i_k}^{a_k} (i_1<…<i_k) depending only on (a_1,…,a_k); basis M_α, fundamental F_α = Σ_{β finer} M_β, Essential, quasisymmetric Schur, dual immaculate, ψ, φ (over Q), Hazewinkel λ polynomial generators over Z.
as-functor: Functor in R; rank 2^{n-1} for n ≥ 1; polynomial algebra over Z.
why: none
origin: native
compute: quasi-shuffle product
engines: Sage: sage.combinat.ncsf_qsym.qsym QuasiSymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/qsym.html), sage.combinat.ncsf_qsym.qsym QuasiSymmetricFunctions.{Monomial, Fundamental, Essential, HazewinkelLambda, Quasisymmetric_Schur, Young_Quasisymmetric_Schur, dualImmaculate, phi, psi}, sage.combinat.ncsf_qsym.combinatorics {number_of_fCT, number_of_SSRCT, compositions_order} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/combinatorics.html)
formal: new from compositions.composition
needs: compositions.composition
test: M_1² = 2M_11+M_2; not: F_α F_β = F_{αβ}.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ncsf_qsym.qsym * combinat.ncsf_qsym.combinatorics *

### combinatorial-hopf-algebras.noncommutative-symmetric-functions
kind: constructor
statement: NSym = R<S_1,S_2,…>, ΔS_n = ΣS_i⊗S_{n-i}; bases S, elementary Λ, ribbon R, power sums Ψ, Φ (over Q), Zassenhaus, immaculate, monomial; characteristic to the descent algebra with internal product.
as-functor: Free associative Hopf algebra; functor in R.
why: none
origin: native
compute: free algebra
engines: Sage: sage.combinat.ncsf_qsym.ncsf NonCommutativeSymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/ncsf.html), sage.combinat.ncsf_qsym.ncsf NonCommutativeSymmetricFunctions.{Complete, Elementary, Ribbon, Phi, Psi, Immaculate, Monomial, Zassenhaus_left, Zassenhaus_right}
formal: new from 075.free-algebra and compositions.refinement-order
needs: 075.free-algebra compositions.refinement-order
test: R_1R_1 = R_2+R_11; not: NSym is commutative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ncsf_qsym.ncsf * algebras.zassenhaus* *

### combinatorial-hopf-algebras.to-and-from-sym
kind: functor
statement: NSym ↠ Sym (S_n ↦ h_n) and Sym ↪ QSym, dual to each other; is-symmetric test on QSym; Frobenius and Verschiebung, Adams operations λ^n, internal product/coproduct.
as-functor: Hopf morphisms natural in R.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.ncsf_qsym.qsym QuasiSymmetricFunctions.Bases.ElementMethods.{is_symmetric, to_symmetric_function, adams_operator, internal_coproduct} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/qsym.html), sage.combinat.ncsf_qsym.ncsf NonCommutativeSymmetricFunctions.Bases.ElementMethods.{to_symmetric_function, verschiebung, left_padded_kronecker_product} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/ncsf.html)
formal: new from combinatorial-hopf-algebras.graded-dual and symmetric-functions.ring
needs: combinatorial-hopf-algebras.graded-dual symmetric-functions.ring
test: M_21+M_12 is symmetric; not: F_21 is symmetric.
from: cap:combinatorics.enumeration-and-structures

### combinatorial-hopf-algebras.involutions
kind: map
statement: ψ, ρ (star), ω = ψρ on compositions (complement, reversal, conjugate) extended to QSym, NSym, FQSym, WQSym; each is an algebra or coalgebra (anti)automorphism as stated per case; antipode S(F_α) = (-1)^{|α|}F_{α^t}.
as-functor: Natural in R; compatible with duality.
why: none
origin: native
compute: on bases
engines: Sage: sage.combinat.ncsf_qsym.qsym QuasiSymmetricFunctions.Bases.ElementMethods.{psi_involution, star_involution, omega_involution} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/qsym.html), sage.combinat.fqsym FQSymBases.ElementMethods.{psi_involution, star_involution, omega_involution} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/fqsym.html), sage.combinat.chas.wqsym WQSymBases.ElementMethods.{algebraic_complement, coalgebraic_complement, star_involution} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/chas/wqsym.html)
formal: new from combinatorial-hopf-algebras.quasisymmetric-functions and combinatorial-hopf-algebras.noncommutative-symmetric-functions
needs: combinatorial-hopf-algebras.quasisymmetric-functions combinatorial-hopf-algebras.noncommutative-symmetric-functions
test: they generate a Klein four-group; not: S = id on QSym.
from: cap:combinatorics.enumeration-and-structures

### combinatorial-hopf-algebras.malvenuto-reutenauer
kind: constructor
statement: FQSym: basis F_w, w ∈ ⊔S_n; product of F: shifted shuffles; coproduct: deconcatenation and standardization; dual basis G_w = F_{w^-1}; M basis by weak order Möbius inversion; dendriform; with maps to QSym (F_w ↦ F_{Des w}) and from NSym.
as-functor: Self-dual graded Hopf algebra; functor in R.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.fqsym FreeQuasisymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/fqsym.html), sage.combinat.fqsym FreeQuasisymmetricFunctions.{F, G, M}, sage.combinat.fqsym FQSymBases.ElementMethods.{to_qsym, to_symmetric_group_algebra, to_wqsym}
formal: new from permutations.permutation
needs: permutations.permutation
test: F_1F_1 = F_12+F_21; not: it is commutative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.fqsym *

### combinatorial-hopf-algebras.packed-words
kind: constructor
statement: WQSym: basis M_u for packed words (ordered set partitions), monomial quasi-symmetric in non-commuting variables; Cone, Characteristic, strongly coarser and finer bases; rank the ordered Bell numbers; maps to QSym and from FQSym.
as-functor: Graded Hopf algebra; functor in R.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.chas.wqsym WordQuasiSymmetricFunctions (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/chas/wqsym.html), sage.combinat.chas.wqsym WordQuasiSymmetricFunctions.{Monomial, Characteristic, Cone, StronglyCoarser, StronglyFiner}
formal: new from set-partitions.ordered-set-partition
needs: set-partitions.ordered-set-partition
test: ranks 1,1,3,13; not: rank 3 in degree 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.chas.wqsym *

### combinatorial-hopf-algebras.poirier-reutenauer
kind: constructor
statement: FSym: basis standard tableaux, F_T = Σ_{P(w)=T}F_w = Σ_{Q(w)=T}G_w in FQSym (G_w = F_{w^{-1}}), product by jeu de taquin; quotient to Sym by shape (F_T ↦ s_λ) and dual map to QSym.
as-functor: Sub-Hopf algebra of FQSym.
why: none
origin: native
compute: RSK
engines: Sage: sage.combinat.chas.fsym {FreeSymmetricFunctions, FreeSymmetricFunctions_Dual, ascent_set, descent_set, descent_composition, standardize} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/chas/fsym.html), sage.combinat.chas.fsym FreeSymmetricFunctions.Fundamental.Element.{to_fqsym, to_symmetric_function}
formal: new from combinatorial-hopf-algebras.malvenuto-reutenauer and young-tableaux.rsk
needs: combinatorial-hopf-algebras.malvenuto-reutenauer young-tableaux.rsk
test: rank in degree 3 is 4; not: rank in degree 3 is 3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.chas.fsym *

### combinatorial-hopf-algebras.loday-ronco
kind: constructor
statement: PBT: basis planar binary trees, F_t = Σ of permutations with (decreasing) binary search tree t; free dendriform algebra on one generator plus unit; quotient or sub of FQSym through sylvester classes; Tamari order gives M basis.
as-functor: Self-dual up to isomorphism.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.free_dendriform_algebra FreeDendriformAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_dendriform_algebra.html)
formal: new from combinatorial-hopf-algebras.malvenuto-reutenauer and binary-trees.tamari-lattice
needs: combinatorial-hopf-algebras.malvenuto-reutenauer binary-trees.tamari-lattice
test: ranks 1,1,2,5,14; not: rank in degree 3 is 6.
from: cap:algebras.free-dendriform-algebra cap:algebras.free-operadic-families cap:combinatorics.enumeration-and-structures

### combinatorial-hopf-algebras.rooted-tree-algebras
kind: constructor
statement: Grossman-Larson algebra on rooted forests (product: graft children in all ways) and its graded dual, the Connes-Kreimer algebra (polynomial on rooted trees, coproduct by admissible cuts), decorated versions.
as-functor: Functors in the set of decorations; H_CK has a universal property for Hochschild 1-cocycles B_+.
why: none
origin: native
compute: degreewise
engines: Sage: sage.combinat.grossman_larson_algebras GrossmanLarsonAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/grossman_larson_algebras.html)
formal: new from rooted-trees.rooted-tree and operadic-free-algebras.enveloping-algebra
needs: rooted-trees.rooted-tree operadic-free-algebras.enveloping-algebra
test: Δ(ladder_2) = l_2⊗1+l_1⊗l_1+1⊗l_2; not: Connes-Kreimer is cocommutative.
from: cap:algebras.free-operadic-families cap:algebras.grossman-larson cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.grossman_larson_algebras *

### combinatorial-hopf-algebras.shuffle-algebra
kind: constructor
statement: Sh(X): words with shuffle product, deconcatenation, antipode (-1)^n reversal; graded dual of the free algebra for finite X; over Q a polynomial algebra on Lyndon words (Radford).
as-functor: Functor in sets X (or modules V, as T^c(V)).
why: Q ⊆ R for Radford's theorem; finite X only for the duality
origin: native
compute: direct
engines: Sage: sage.algebras.shuffle_algebra ShuffleAlgebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/shuffle_algebra.html)
formal: lean-categories LeanCategories/Homological/HochschildShuffleElements.lean (the (p,q)-shuffles and their signed sum in the integral group ring of S_{p+q}) ; new for the algebra Sh(X), from words.lyndon-words
needs: words.lyndon-words
test: a⧢b = ab+ba; not: over Z it is generated by Lyndon words.
from: cap:algebras.quantum-coordinate-yangian-shuffle cap:algebras.shuffle-algebra; Sage names of the same operation: algebras.shuffle_algebra ShuffleAlgebra*

### combinatorial-hopf-algebras.dual-pbw-basis
kind: map
statement: For totally ordered X: basis S_w of Sh(X) dual to the PBW basis of the free algebra from the Lyndon basis: S_{xu} = xS_u for Lyndon xu, and S_w = (1/Πi_k!)S_{l_1}^{i_1}…S_{l_n}^{i_n}.
as-functor: Depends on the order of X; triangular against words.
why: Q ⊆ R: factorials
origin: native
compute: recursion
engines: Sage: sage.algebras.shuffle_algebra DualPBWBasis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/shuffle_algebra.html), sage.algebras.shuffle_algebra DualPBWBasis.{expansion, expansion_on_basis}, sage.algebras.shuffle_algebra ShuffleAlgebra.to_dual_pbw_element
formal: new from combinatorial-hopf-algebras.shuffle-algebra and lie-algebras-with-basis.lyndon-hall-basis
needs: combinatorial-hopf-algebras.shuffle-algebra lie-algebras-with-basis.lyndon-hall-basis
test: S_{aa} = ½ a⧢a = aa; not: S_w = w for every w.
from: cap:algebras.dual-pbw-basis cap:algebras.quantum-coordinate-yangian-shuffle cap:algebras.shuffle-algebra; Sage names of the same operation: algebras.shuffle_algebra DualPBWBasis*

### combinatorial-hopf-algebras.descent-algebra
kind: constructor
statement: Solomon: Σ_n ⊆ Z[S_n] spanned by D_I = Σ_{Des w = I}w; basis B_α with B_αB_β = Σ over matrices with row sums α, column sums β; anti-isomorphic to NSym_n with internal product; I idempotent basis (Garsia-Reutenauer) over Q. Same for every finite Coxeter group.
as-functor: Functor on finite Coxeter systems and isomorphisms; homomorphism to the class functions w ↦ parabolic permutation characters with nilpotent kernel over Q.
why: finite Coxeter group
origin: native
compute: direct
engines: Sage: sage.combinat.descent_algebra DescentAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/descent_algebra.html), sage.combinat.descent_algebra DescentAlgebra.{B, D, I}, sage.combinat.descent_algebra DescentAlgebra.I.idempotent, sage.combinat.descent_algebra DescentAlgebra.B.to_nsym, sage.categories.coxeter_group_algebras CoxeterGroupAlgebras.ParentMethods (https://doc.sagemath.org/html/en/reference/categories/sage/categories/coxeter_group_algebras.html)
formal: new from combinatorial-hopf-algebras.noncommutative-symmetric-functions and coxeter-systems.descents
needs: combinatorial-hopf-algebras.noncommutative-symmetric-functions coxeter-systems.descents
test: rank for S_n is 2^{n-1}; not: it is commutative for S_4.
from: cat:coxeter_group_algebras:CoxeterGroupAlgebras.ParentMethods cap:algebras.descent-algebra cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.descent_algebra *

### combinatorial-hopf-algebras.antipode
kind: method
statement: S by Takeuchi's formula S = Σ(-1)^k m^{(k-1)}(id-ηε)^{⊗k}Δ^{(k-1)}, finite in each degree by connectedness; cancellation-free formulas in each example.
as-functor: Unique; every bialgebra morphism of connected graded bialgebras preserves it.
why: connected grading makes the sum finite in each degree; without it an antipode may fail to exist
origin: native
compute: degreewise
engines: Sage: sage.combinat.ncsf_qsym.generic_basis_code BasesOfQSymOrNCSF (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ncsf_qsym/generic_basis_code.html)
formal: mathlib HopfAlgebra (an antipode as part of the structure), AlgHom.antipode_id_cancel (inverse of the identity for convolution, commutative case) ; new for Takeuchi's formula, the existence for connected graded bialgebras and the cancellation-free formulas
needs: combinatorial-hopf-algebras.quasisymmetric-functions combinatorial-hopf-algebras.malvenuto-reutenauer
test: S(M_1) = -M_1; not: S² = id on FQSym.
from: cap:combinatorics.enumeration-and-structures

### combinatorial-hopf-algebras.posets-and-graphs
kind: constructor
statement: Hopf algebras of posets (disjoint union, order ideal coproduct), graphs (Schmitt), matroids (restriction-contraction), generalized permutahedra; with characters giving P-partition and chromatic (quasi)symmetric functions.
as-functor: Functors from species in the category of finite sets with bijections (Fock functors).
why: none
origin: native
compute: direct
engines: Sage: sage.graphs.graph Graph.chromatic_symmetric_function (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/graph.html), sage.graphs.graph Graph.chromatic_quasisymmetric_function
formal: new from combinatorial-hopf-algebras.universal-character and graphs.graph and 008.poset
needs: combinatorial-hopf-algebras.universal-character graphs.graph 008.poset
test: the antipode of graphs counts acyclic orientations; not: the matroid algebra is cocommutative.
from: cap:graphs.remaining-algorithms

### combinatorial-hopf-algebras.shifting-operators
kind: constructor
statement: Partition shifting algebra: operators s_γ, γ ∈ Z^∞ of finite support, acting on symmetric functions on "Schur functions with integer index"; raising operators R_ij = shift by e_i-e_j; action s_{γ}: s_λ ↦ s_{λ+γ} with straightening.
as-functor: Module over the group algebra of finitely supported integer sequences acting on indices, not an algebra action on Sym.
why: finite support of γ keeps the index sequence eventually zero
origin: native
compute: direct
engines: Sage: sage.combinat.partition_shifting_algebras {ShiftingOperatorAlgebra, ShiftingSequenceSpace} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition_shifting_algebras.html)
formal: new from symmetric-functions.schur-basis
needs: symmetric-functions.schur-basis
test: s_λ = Π_{i<j}(1-R_ij)h_λ; not: R_ij is well defined on elements of Sym.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.partition_shifting_algebras *
