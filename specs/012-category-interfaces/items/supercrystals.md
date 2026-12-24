# supercrystals: Crystals for Lie superalgebras
objects: Chosen data: a super Cartan datum gl(m|n) (Benkart-Kang-Kashiwara), or the queer superalgebra q(n), or a Kac module datum: a set B with e_i, f_i for even simple roots as in crystals, and odd operators e_0, f_0 (gl) or e_{-1}, f_{-1} (queer) with f_0² = 0.
morphisms: Maps commuting with weight and all (even and odd) operators, 0 ↦ 0.
kind: chosen
paired-with: none
equality: Elements; for gl(m|n) polynomial representations, components of tensor powers of the vector crystal are decided by hook shapes.
forgets-to: supercrystals.forget-to-even-crystals
parallel-routes: none

### supercrystals.forget-to-even-crystals
kind: functor
statement: Restriction to the even part: crystals of gl_m × gl_n, or gl_n.
as-functor: Monoidal functor.
why: none
origin: native
compute: none
engines: Sage: sage.categories.supercrystals {SuperCrystals, SuperCrystals.Finite} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/supercrystals.html), sage.categories.regular_supercrystals RegularSuperCrystals (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_supercrystals.html), sage.combinat.crystals.letters CrystalOfBKKLetters (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/letters.html)
formal: new
needs: crystals.forget-to-sets
test: a connected gl(1|1) crystal of size 2 has trivial even operators; not: the functor reflects connectedness.
from: cat:regular_supercrystals:RegularSuperCrystals cat:regular_supercrystals:RegularSuperCrystals.ElementMethods cat:regular_supercrystals:RegularSuperCrystals.TensorProducts cat:supercrystals:SuperCrystals cat:supercrystals:SuperCrystals.Finite cat:supercrystals:SuperCrystals.Finite.ElementMethods cat:supercrystals:SuperCrystals.Finite.ParentMethods cat:supercrystals:SuperCrystals.ParentMethods cat:supercrystals:SuperCrystals.TensorProducts op:regular_supercrystals:RegularSuperCrystals.ElementMethods.epsilon op:regular_supercrystals:RegularSuperCrystals.ElementMethods.phi op:regular_supercrystals:RegularSuperCrystals.TensorProducts.extra_super_categories op:regular_supercrystals:RegularSuperCrystals.super_categories op:supercrystals:SuperCrystals.Finite.ElementMethods.is_genuine_highest_weight op:supercrystals:SuperCrystals.Finite.ElementMethods.is_genuine_lowest_weight op:supercrystals:SuperCrystals.Finite.ParentMethods.character op:supercrystals:SuperCrystals.Finite.ParentMethods.connected_components op:supercrystals:SuperCrystals.Finite.ParentMethods.digraph op:supercrystals:SuperCrystals.Finite.ParentMethods.genuine_highest_weight_vectors op:supercrystals:SuperCrystals.Finite.ParentMethods.genuine_lowest_weight_vectors op:supercrystals:SuperCrystals.Finite.ParentMethods.highest_weight_vectors op:supercrystals:SuperCrystals.Finite.ParentMethods.lowest_weight_vectors op:supercrystals:SuperCrystals.ParentMethods.tensor op:supercrystals:SuperCrystals.TensorProducts.extra_super_categories op:supercrystals:SuperCrystals.super_categories cap:combinatorics.enumeration-and-structures; Sage names of the same operation: categories.supercrystals * categories.regular_supercrystals *

### supercrystals.tensor-product
kind: functor
statement: Even operators by the usual rule; f_0(b⊗b') = f_0b⊗b' if <h_0,wt b> ≠ 0 and b⊗f_0b' otherwise (BKK convention). For q(n) (Grantcharov et al.), f_{-1}(b⊗b') = f_{-1}b⊗b' if wt_1(b') = wt_2(b') = 0 and b⊗f_{-1}b' otherwise.
as-functor: Associative bifunctor for strict morphisms.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.tensor_product {FullTensorProductOfSuperCrystals, FullTensorProductOfQueerSuperCrystals} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product.html), sage.combinat.crystals.tensor_product_element {TensorProductOfSuperCrystalsElement, TensorProductOfQueerSuperCrystalsElement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product_element.html)
formal: new
needs: supercrystals.forget-to-even-crystals
test: f_0² = 0 on all tensor powers; not: f_0 has strings of length 2.
from: cap:combinatorics.enumeration-and-structures

### supercrystals.bkk-tableaux
kind: constructor
statement: For a hook partition λ (λ_{m+1} ≤ n): semistandard super tableaux with even letters strict in columns and odd letters strict in rows; the crystal of the irreducible polynomial gl(m|n)-module; connected, with genuine highest weight elements among fake ones.
as-functor: Object per hook shape; the character is the hook Schur function.
why: none
origin: native
compute: finite
engines: Sage: sage.combinat.crystals.bkk_crystals CrystalOfBKKTableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/bkk_crystals.html), sage.combinat.crystals.bkk_crystals CrystalOfBKKTableaux.genuine_highest_weight_vectors
formal: new
needs: supercrystals.tensor-product
test: for gl(1|1), λ = (2) gives 2 tableaux; not: only one element is killed by all e_i in general.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.bkk_crystals *

### supercrystals.queer-tableaux
kind: constructor
statement: For a strict partition λ with ℓ(λ) ≤ n: crystal of the irreducible polynomial q(n)-module as semistandard decomposition tableaux; unique highest weight element for all (even and conjugated odd) operators e_i, e_{-i}; the character of the crystal is the Schur P-polynomial P_λ(x_1..x_n), that of the module is 2^{⌈ℓ(λ)/2⌉}P_λ. Also the dual B(-∞) version.
as-functor: Object per strict partition.
why: strict partitions with at most n parts: other shapes give no irreducible polynomial q(n)-module
origin: native
compute: finite
engines: Sage: sage.combinat.crystals.tensor_product CrystalOfQueerTableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product.html), sage.combinat.crystals.letters CrystalOfQueerLetters (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/letters.html), sage.combinat.crystals.infinity_crystals DualInfinityQueerCrystalOfTableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/infinity_crystals.html), sage.combinat.crystals.tensor_product_element InfinityQueerCrystalOfTableauxElement (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product_element.html)
formal: new
needs: supercrystals.tensor-product symmetric-functions.schur-basis
test: λ = (1), q(n): n elements; not: λ = (1,1) is allowed.
from: cat:regular_supercrystals:RegularSuperCrystals cat:regular_supercrystals:RegularSuperCrystals.ElementMethods cat:regular_supercrystals:RegularSuperCrystals.TensorProducts op:regular_supercrystals:RegularSuperCrystals.ElementMethods.epsilon op:regular_supercrystals:RegularSuperCrystals.ElementMethods.phi op:regular_supercrystals:RegularSuperCrystals.TensorProducts.extra_super_categories op:regular_supercrystals:RegularSuperCrystals.super_categories cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.infinity_crystals DualInfinityQueerCrystalOfTableaux* categories.regular_supercrystals *

### supercrystals.kac-module-crystal
kind: constructor
statement: K(λ) for gl(m|n) and dominant (λ,μ): subsets of the odd negative roots tensored with the even crystal B(λ)⊗B(μ); the generic typical case is the irreducible module.
as-functor: Object per even dominant weight.
why: none
origin: native
compute: finite: 2^{mn}·|B(λ)||B(μ)|
engines: Sage: sage.combinat.crystals.kac_modules {CrystalOfKacModule, CrystalOfOddNegativeRoots} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/kac_modules.html)
formal: new
needs: supercrystals.forget-to-even-crystals
test: size for gl(1|1) is 2; not: the module is irreducible for every weight.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.kac_modules *

### supercrystals.character
kind: method
statement: Sum of e^{wt b}; hook Schur functions and Schur P-functions are the two families.
as-functor: Semiring homomorphism on isomorphism classes.
why: none
origin: native
compute: finite
engines: Sage: sage.categories.supercrystals SuperCrystals.Finite.ParentMethods.{character, connected_components, digraph, genuine_highest_weight_vectors} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/supercrystals.html)
formal: new
needs: supercrystals.tensor-product
test: ch(B⊗B') = ch(B)ch(B'); not: ch is invariant under exchanging even with odd letters.
from: op:supercrystals:SuperCrystals.Finite.ParentMethods.character op:supercrystals:SuperCrystals.Finite.ParentMethods.connected_components op:supercrystals:SuperCrystals.Finite.ParentMethods.digraph op:supercrystals:SuperCrystals.Finite.ParentMethods.genuine_highest_weight_vectors
