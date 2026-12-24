# highest-weight-crystals: Regular and highest weight crystals
objects: Regular (seminormal) crystals: ε_i(b) = max{k : e_i^kb ≠ 0} and φ_i(b) = max{k : f_i^kb ≠ 0}, both finite, and each restriction to a rank-two finite subsystem is a crystal of an integrable module. Highest weight objects have a unique element u killed by all e_i that generates; B(∞) is the non-regular highest weight crystal of the negative half.
morphisms: Crystal morphisms (crystals.*); between connected highest weight regular crystals they are 0 or isomorphisms.
kind: existence
paired-with: none; the generating element of maximal weight is unique, hence not extra data
equality: Isomorphism: B(λ) ≅ B(μ) iff λ = μ for dominant λ, μ.
forgets-to: highest-weight-crystals.forget-to-crystals
parallel-routes: none

### highest-weight-crystals.forget-to-crystals
kind: functor
statement: The underlying crystal; full subcategory of crystals, closed under ⊕, ⊗ and duals for regular crystals. Closure under ⊗ of components of B(λ)'s is the integrable category O^int in symmetrizable type.
as-functor: Fully faithful monoidal functor.
why: none
origin: native
compute: no computation
engines: Sage: sage.categories.regular_crystals RegularCrystals (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html), sage.categories.highest_weight_crystals HighestWeightCrystals (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html), sage.categories.classical_crystals ClassicalCrystals (https://doc.sagemath.org/html/en/reference/categories/sage/categories/classical_crystals.html)
formal: new (lean-categories LeanCategories.Exceptional.Mathlib.Crystal has e_i and f_i without weights)
needs: crystals.forget-to-sets
test: B(1)⊗B(1) is regular; not: B(∞) is regular.
from: cat:classical_crystals:ClassicalCrystals cat:classical_crystals:ClassicalCrystals.ElementMethods cat:classical_crystals:ClassicalCrystals.ParentMethods cat:classical_crystals:ClassicalCrystals.TensorProducts cat:highest_weight_crystals:HighestWeightCrystals cat:highest_weight_crystals:HighestWeightCrystals.ElementMethods cat:highest_weight_crystals:HighestWeightCrystals.ParentMethods cat:highest_weight_crystals:HighestWeightCrystals.TensorProducts cat:highest_weight_crystals:HighestWeightCrystals.TensorProducts.ParentMethods cat:regular_crystals:RegularCrystals cat:regular_crystals:RegularCrystals.TensorProducts op:classical_crystals:ClassicalCrystals.ElementMethods.lusztig_involution op:classical_crystals:ClassicalCrystals.ParentMethods.cardinality op:classical_crystals:ClassicalCrystals.ParentMethods.character op:classical_crystals:ClassicalCrystals.ParentMethods.demazure_character op:classical_crystals:ClassicalCrystals.TensorProducts.extra_super_categories op:classical_crystals:ClassicalCrystals.additional_structure op:classical_crystals:ClassicalCrystals.example op:classical_crystals:ClassicalCrystals.super_categories op:highest_weight_crystals:HighestWeightCrystals.ElementMethods.string_parameters op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.digraph op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vector op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vectors op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.lowest_weight_vectors op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.q_dimension op:highest_weight_crystals:HighestWeightCrystals.TensorProducts.ParentMethods.highest_weight_vectors op:highest_weight_crystals:HighestWeightCrystals.TensorProducts.ParentMethods.highest_weight_vectors_iterator op:highest_weight_crystals:HighestWeightCrystals.TensorProducts.extra_super_categories op:highest_weight_crystals:HighestWeightCrystals.additional_structure op:highest_weight_crystals:HighestWeightCrystals.example op:highest_weight_crystals:HighestWeightCrystals.super_categories; Sage names of the same operation: categories.classical_crystals ClassicalCrystals.* categories.regular_crystals RegularCrystals.TensorProducts categories.highest_weight_crystals HighestWeightCrystals.*

### highest-weight-crystals.highest-weight-crystal
kind: constructor
statement: B(λ) for dominant integral λ: the crystal basis of the integrable U_q(g)-module V(λ), unique up to isomorphism; finite iff A is of finite type (or λ is supported off the non-finite components).
as-functor: Dominant weights → isomorphism classes; Λ ↦ B(λ), with B(λ+μ) the top component of B(λ)⊗B(μ).
why: every symmetrizable Kac-Moody type is allowed; finite type decides finiteness of B(λ) only
origin: native
compute: choice of any realization below
engines: Sage: sage.combinat.crystals.highest_weight_crystals {HighestWeightCrystal, FiniteDimensionalHighestWeightCrystal_TypeE} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/highest_weight_crystals.html); GAP QuaGroup: CrystalGraph (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/paths.gd), HighestWeightModule (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gi)
formal: new
needs: crystals.tensor-product
test: |B(ρ)| = 2^{|Φ+|} in finite type; not: B(λ) is finite for affine type and λ ≠ 0 of positive level.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.highest_weight_crystals *

### highest-weight-crystals.highest-weight-elements
kind: method
statement: Elements with e_ib = 0 for all i (or for i in a subset J, giving the branching to the Levi subsystem), lowest weight elements, and the path e_{i_1}…e_{i_k} from b to them.
as-functor: Regular crystals → sets; a functor on strict morphisms not vanishing; B ≅ ⊔ B(wt u).
why: termination of the climb: weights bounded above
origin: native
compute: iterate e_i; for tensor products test ε_i(b) ≤ φ_i of the prefix
engines: Sage: sage.categories.highest_weight_crystals HighestWeightCrystals.ParentMethods.{highest_weight_vectors, highest_weight_vector, lowest_weight_vectors} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html), sage.categories.highest_weight_crystals HighestWeightCrystals.ElementMethods, sage.categories.crystals Crystals.ElementMethods.{is_highest_weight, is_lowest_weight, to_highest_weight} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html)
formal: new
needs: crystals.connected-components
test: u_λ⊗b is highest weight iff ε_i(b) ≤ <α_i^∨,λ> for all i; not: every element of highest weight of a tensor product has the form u⊗u'.
from: cat:highest_weight_crystals:HighestWeightCrystals.ElementMethods op:classical_crystals:ClassicalCrystals.ElementMethods.lusztig_involution op:crystals:Crystals.ElementMethods.is_highest_weight op:crystals:Crystals.ElementMethods.is_lowest_weight op:crystals:Crystals.ElementMethods.to_highest_weight op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vector op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vectors op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.lowest_weight_vectors; Sage names of the same operation: categories.classical_crystals ClassicalCrystals.ElementMethods.*

### highest-weight-crystals.weyl-action
kind: map
statement: Kashiwara's action of W on a regular crystal: s_ib = f_i^{<α_i^∨,wt b>}b if the pairing is ≥ 0 and e_i^{-<…>}b otherwise; the braid relations hold.
as-functor: Functor from regular crystals to W-sets over P.
why: none
origin: native
compute: one element
engines: Sage: sage.categories.crystals Crystals.ElementMethods.s (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html)
formal: new MulAction of the Coxeter group
needs: crystals.string-operations weyl-groups.reflection-action
test: wt(s_ib) = s_iwt(b); not: s_i commutes with f_j for all j.
from: op:crystals:Crystals.ElementMethods.s

### highest-weight-crystals.demazure-crystal
kind: constructor
statement: B_w(λ) = f_{i_1}^*…f_{i_k}^*u_λ for a reduced word of w, independent of the word; characters given by Demazure operators. Opposite version with e_i. For B(∞) too.
as-functor: Monotone map from (W, Bruhat order) to subsets of B(λ).
why: none
origin: native
compute: finite since w has finite length
engines: Sage: sage.categories.regular_crystals RegularCrystals.ParentMethods.{demazure_subcrystal, demazure_operator} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html), sage.categories.classical_crystals ClassicalCrystals.ParentMethods.demazure_character (https://doc.sagemath.org/html/en/reference/categories/sage/categories/classical_crystals.html), sage.categories.regular_crystals RegularCrystals.ElementMethods.demazure_operator_simple
formal: new
needs: crystals.string-operations weyl-characters.demazure-operators
test: B_{w_0}(λ) = B(λ) in finite type; not: B_w(λ) is stable under all f_i.
from: op:classical_crystals:ClassicalCrystals.ParentMethods.demazure_character op:regular_crystals:RegularCrystals.ElementMethods.demazure_operator_simple op:regular_crystals:RegularCrystals.ParentMethods.demazure_operator op:regular_crystals:RegularCrystals.ParentMethods.demazure_subcrystal op:regular_crystals:RegularCrystals.ParentMethods.dual_equivalence_graph; Sage names of the same operation: categories.regular_crystals RegularCrystals.ParentMethods.*

### highest-weight-crystals.is-regular-stembridge
kind: decision
statement: For simply laced types a coloured digraph is the crystal graph of an integrable highest weight representation iff it satisfies Stembridge's local axioms on ΔE, ΔF for pairs i ≠ j; the statistics Δ_iδ(x,j), Δ_iε, ∇ are computed at each vertex.
as-functor: Property of coloured digraphs, invariant under isomorphism.
why: simply laced: for doubly laced types the axioms differ (Sternberg, Danilov-Karzanov-Koshevoy)
origin: native
compute: finite graphs
engines: Sage: sage.categories.regular_crystals RegularCrystals.ElementMethods.{stembridgeDelta_depth, stembridgeDelta_rise, stembridgeDel_depth, stembridgeDel_rise, stembridgeTriple} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html), sage.categories.regular_crystals RegularCrystals
formal: new
needs: crystals.crystal-graph
test: it holds for every B(λ) of type A; not: any graph whose strings are finite satisfies it.
from: cat:regular_crystals:RegularCrystals op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDel_depth op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDel_rise op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDelta_depth op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDelta_rise op:regular_crystals:RegularCrystals.ElementMethods.stembridgeTriple

### highest-weight-crystals.lusztig-involution
kind: map
statement: On B(λ) of finite type the unique involution * with wt(b*) = w_0wt(b), e_ib ↦ f_{i*}b*, exchanging highest and lowest elements (Schützenberger evacuation in type A). Commutor: B⊗B' → B'⊗B, b⊗b' ↦ (b'*⊗b*)* .
as-functor: Natural involution on finite regular crystals of finite type; the commutor makes them a coboundary category, not a braided one.
why: finite type: w_0 exists
origin: native
compute: go to the highest weight and back
engines: Sage: sage.categories.classical_crystals ClassicalCrystals.ElementMethods.lusztig_involution (https://doc.sagemath.org/html/en/reference/categories/sage/categories/classical_crystals.html)
formal: new
needs: highest-weight-crystals.highest-weight-elements
test: involution squares to the identity; not: the commutor satisfies the Yang-Baxter equation.
from: op:classical_crystals:ClassicalCrystals.ElementMethods.lusztig_involution

### highest-weight-crystals.isomorphism-by-highest-weight
kind: comparison
statement: Unique isomorphism between two realizations of B(λ) (tableaux, paths, monomials, alcove paths, rigged configurations) through common words of lowering operators.
as-functor: Natural isomorphism between realization functors.
why: none
origin: derived crystals.crystal-morphism-from-generators highest-weight-crystals.highest-weight-elements
compute: one element at a time
engines: Sage: sage.categories.crystals Crystals.ParentMethods.crystal_morphism (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.combinat.crystals.alcove_path compare_graphs (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/alcove_path.html)
formal: new
needs: crystals.crystal-morphism-from-generators
test: the bijection between tableaux and rigged configurations is one instance; not: B(Λ_1) ≅ B(Λ_2) for sl_3.
from: cat:highest_weight_crystals:HighestWeightCrystalHomset cat:highest_weight_crystals:HighestWeightCrystalMorphism op:crystals:Crystals.ParentMethods.crystal_morphism cap:combinatorics.enumeration-and-structures

### highest-weight-crystals.letters
kind: constructor
statement: Vector and minuscule or adjoint fundamental crystals as posets of letters: types A_n (1..n+1), B_n, C_n, D_n (barred letters, 0 for B), E6 (27 letters and dual), E7 (56), G2 (7), and spin crystals of B_n, D_n as sign vectors.
as-functor: One object for each type; dual letters give duals.
why: none
origin: native
compute: table
engines: Sage: sage.combinat.crystals.letters {CrystalOfLetters, ClassicalCrystalOfLetters} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/letters.html), sage.combinat.crystals.spins {CrystalOfSpins, CrystalOfSpinsPlus, CrystalOfSpinsMinus, Spin} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/spins.html)
formal: new
needs: highest-weight-crystals.highest-weight-crystal
test: |E7 letters| = 56; not: the B_n vector crystal has 2n letters.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.letters * combinat.crystals.spins * combinat.crystals.fast_crystals *

### highest-weight-crystals.tableaux-model
kind: constructor
statement: Classical types: B(λ) as Kashiwara-Nakashima tableaux of shape λ embedded in B(vector)^{⊗|λ|} (with a spin column); in type A semistandard tableaux with the reading word, e_i, f_i by the bracketing rule.
as-functor: Embedding into a tensor power by a reading word; independent of the admissible reading.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.tensor_product {CrystalOfTableaux, CrystalOfWords} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product.html), sage.combinat.crystals.tensor_product_element CrystalOfTableauxElement.{to_tableau, shape, promotion, promotion_inverse} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product_element.html)
formal: mathlib SemistandardYoungTableau (the set, type A), SemistandardYoungTableau.highestWeight; new the operators, the reading word and the other types
needs: crystals.tensor-product highest-weight-crystals.letters young-tableaux.semistandard
test: type A_2, λ = (2,1) gives 8 tableaux; not: for type C_2 all semistandard tableaux in 4 letters of a shape occur.
from: cap:combinatorics.enumeration-and-structures

### highest-weight-crystals.littelmann-paths
kind: constructor
statement: Piecewise linear paths π:[0,1] → P⊗Q with root operators; paths generated from a dominant path ending at λ form B(λ); LS paths come from the straight path and are pairs (chain in W/W_λ, rationals).
as-functor: Concatenation of paths is the tensor product.
why: none
origin: native
compute: rational arithmetic along the path
engines: Sage: sage.combinat.crystals.littelmann_path {CrystalOfLSPaths, InfinityCrystalOfLSPaths} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/littelmann_path.html), sage.combinat.crystals.littelmann_path CrystalOfLSPaths.Element.{endpoint, reflect_step, split_step, compress}
formal: new
needs: highest-weight-crystals.highest-weight-crystal
test: number of LS paths of shape λ equals dim V(λ); not: every path with endpoint λ generates B(λ).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.littelmann_path CrystalOfLSPaths* combinat.crystals.littelmann_path InfinityCrystalOfLSPaths* combinat.crystals.littelmann_path positively_parallel_weights

### highest-weight-crystals.alcove-paths
kind: constructor
statement: Lenart-Postnikov: subsets J of positions of a λ-chain of roots with the saturated Bruhat chain (or quantum Bruhat graph) condition; operators by a signature on folded positions; also for B(∞) by a colimit.
as-functor: Model depends on the λ-chain; Yang-Baxter moves give isomorphisms.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.alcove_path {CrystalOfAlcovePaths, InfinityCrystalOfAlcovePaths, RootsWithHeight} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/alcove_path.html)
formal: new
needs: highest-weight-crystals.highest-weight-crystal coxeter-groups.bruhat-order
test: for minuscule λ admissible subsets correspond to W/W_λ; not: all subsets J are admissible.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.alcove_path *

### highest-weight-crystals.monomial-crystals
kind: constructor
statement: Nakajima monomials ΠY_i(k)^{y_i(k)} with chosen c = (c_ij), c_ij + c_ji = 1; a highest weight monomial of weight λ generates B(λ) (Kashiwara, Nakajima); modified version for B(∞).
as-functor: Product of monomials is compatible with weights, not with tensor products in general.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.monomial_crystals {CrystalOfNakajimaMonomials, InfinityCrystalOfNakajimaMonomials, NakajimaMonomial} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/monomial_crystals.html)
formal: new
needs: highest-weight-crystals.highest-weight-crystal
test: Y_1(0) for sl_2 gives {Y_1(0), Y_1(1)^-1}; not: every monomial of dominant weight is a highest weight element.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.monomial_crystals *

### highest-weight-crystals.infinity-crystal
kind: constructor
statement: B(∞): crystal of U_q^-(g), highest weight element of weight 0, all f_i injective, φ_i = ε_i+<α_i^∨,wt>. Models: marginally large tableaux, polyhedral realization in Z^∞ for an infinite word, multisegments in affine A, generalized Young walls. The projection B(∞)⊗R_λ → B(λ).
as-functor: Colimit of B(λ) as λ → ∞, with inclusions of T_{-λ}⊗B(λ).
why: none
origin: native
compute: truncated to a depth
engines: Sage: sage.combinat.crystals.infinity_crystals {InfinityCrystalOfTableaux, InfinityCrystalOfTableauxTypeD} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/infinity_crystals.html), sage.combinat.crystals.polyhedral_realization InfinityCrystalAsPolyhedralRealization (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/polyhedral_realization.html), sage.combinat.crystals.multisegments InfinityCrystalOfMultisegments (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/multisegments.html), sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html)
formal: new
needs: crystals.elementary-crystals crystals.tensor-product
test: weight multiplicities are Kostant partition numbers in finite type; not: f_i^k u = 0 for some k.
from: cat:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.infinity_crystals InfinityCrystalOfTableaux* combinat.crystals.polyhedral_realization * combinat.crystals.multisegments *

### highest-weight-crystals.star-involution
kind: map
statement: Kashiwara's involution * on B(∞), from the antiautomorphism of U_q^-; gives a second structure e_i* = *e_i*, and the jump jump_i(b) = ε_i(b)+ε_i*(b)+<α_i^∨,wt b> ≥ 0. B(λ) = {b : ε_i*(b) ≤ <α_i^∨,λ>}.
as-functor: Involution of the set, not a crystal morphism.
why: none
origin: native
compute: finite type via PBW data
engines: Sage: sage.combinat.crystals.star_crystal StarCrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/star_crystal.html), sage.combinat.crystals.pbw_crystal PBWCrystalElement.star (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/pbw_crystal.html)
formal: new
needs: highest-weight-crystals.infinity-crystal
test: * preserves weight; not: * commutes with every f_i.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.star_crystal *

### highest-weight-crystals.pbw-lusztig-data
kind: constructor
statement: Finite type: for a reduced word i of w_0, B(∞) ≅ N^{|Φ+|} (Lusztig datum); changing words by braid moves uses tropical Plücker relations, e.g. (a,b,c) ↦ (b+c-min(a,c), min(a,c), a+b-min(a,c)).
as-functor: Functor from the groupoid of reduced words to sets of data.
why: finite type: longest element
origin: native
compute: piecewise linear maps
engines: Sage: sage.combinat.crystals.pbw_crystal PBWCrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/pbw_crystal.html), sage.combinat.crystals.pbw_datum {PBWData, PBWDatum, compute_new_lusztig_datum, tropical_plucker_relation, enhance_braid_move_chain} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/pbw_datum.html), sage.combinat.crystals.mv_polytopes {MVPolytopes, MVPolytope} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/mv_polytopes.html)
formal: new
needs: highest-weight-crystals.infinity-crystal coxeter-systems.reduced-words
test: the braid move is an involution for A_2; not: the datum is independent of the word.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.pbw_datum * combinat.crystals.pbw_crystal *

### highest-weight-crystals.mv-polytopes
kind: constructor
statement: The Mirković-Vilonen polytope of b ∈ B(∞): convex hull in the root lattice of the vertices μ_w obtained by summing roots with Lusztig data along initial segments of all reduced words.
as-functor: Bijection of B(∞) with MV polytopes; weight is the difference of top and bottom vertices.
why: finite type
origin: derived highest-weight-crystals.pbw-lusztig-data
compute: finite type with all commutation classes, or edge data
engines: Sage: sage.combinat.crystals.mv_polytopes MVPolytope.polytope (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/mv_polytopes.html), sage.combinat.crystals.mv_polytopes MVPolytopes
formal: new
needs: highest-weight-crystals.pbw-lusztig-data
test: in type A_1 it is a segment of length n; not: every lattice polytope with edges along roots is MV for type A_2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.mv_polytopes *

### highest-weight-crystals.young-walls
kind: constructor
statement: Generalized Young walls for affine A_n^(1): coloured walls with proper condition form B(∞); reduced ones with a column condition for λ form B(λ).
as-functor: One realization, isomorphic by highest-weight-crystals.isomorphism-by-highest-weight.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.generalized_young_walls {InfinityCrystalOfGeneralizedYoungWalls, CrystalOfGeneralizedYoungWalls, GeneralizedYoungWall} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/generalized_young_walls.html)
formal: new
needs: highest-weight-crystals.infinity-crystal
test: the empty wall is the highest weight element; not: all walls lie in B(λ).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.generalized_young_walls *

### highest-weight-crystals.factorization-crystals
kind: constructor
statement: Type A crystals on affine factorizations of an affine permutation into cyclically decreasing factors (Morse-Schilling), on k-tableaux, and on decreasing factorizations of fully commutative elements in the 0-Hecke monoid; the character is a Stanley or Grothendieck function.
as-functor: For fixed w and number of factors n gives a regular crystal of type A_{n-1} when a letter is avoided.
why: affine case: one residue x not used, else operators are not defined on all factors
origin: native
compute: bracketing on adjacent factors
engines: Sage: sage.combinat.crystals.affine_factorization {AffineFactorizationCrystal, FactorizationToTableaux, affine_factorizations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/affine_factorization.html), sage.combinat.crystals.fully_commutative_stable_grothendieck {FullyCommutativeStableGrothendieckCrystal, DecreasingHeckeFactorizations} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/fully_commutative_stable_grothendieck.html)
formal: new
needs: crystals.operators coxeter-systems.demazure-product symmetric-functions.schur-basis
test: coefficients in the Schur basis count highest weight factorizations; not: every permutation gives a connected crystal.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.affine_factorization * combinat.crystals.fully_commutative_stable_grothendieck *

### highest-weight-crystals.tensor-multiplicity
kind: method
statement: c^ν_{λμ} = #{b ∈ B(μ) : u_λ⊗b highest weight of weight ν}; branching to Levi J by J-highest elements.
as-functor: Coefficients of ⊗ on isomorphism classes; lax for restriction functors.
why: none
origin: derived highest-weight-crystals.highest-weight-elements
compute: finite type, or truncated affine
engines: Sage: sage.categories.highest_weight_crystals HighestWeightCrystals.ParentMethods.highest_weight_vectors (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html); Oscar: tensor_product_decomposition (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl)
formal: new
needs: highest-weight-crystals.highest-weight-elements
test: for sl_2: B(1)⊗B(1) = B(2)⊔B(0); not: c^ν_{λμ} ≤ 1 always.
from: op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vectors
