# crystals: Crystals of a Cartan datum
objects: For a chosen Cartan datum (A, weight lattice P, simple roots α_i, coroots α_i^∨): a set B with wt: B → P, ε_i, φ_i: B → Z ∪ {-∞} and partial maps e_i, f_i: B → B ⊔ {0} with φ_i = ε_i + <α_i^∨, wt>, wt(e_ib) = wt(b)+α_i, ε_i(e_ib) = ε_i(b)-1, e_ib = b' iff b = f_ib', and e_i, f_i zero where φ_i = -∞ (Kashiwara). B may be infinite.
morphisms: Crystal morphisms B → B': maps B ⊔ {0} → B' ⊔ {0} preserving 0 that preserve wt, ε, φ where the image is non-zero and commute with e_i, f_i when both ends are non-zero; strict if they commute always; embeddings are injective.
kind: chosen
paired-with: crystals up to isomorphism; the underlying coloured digraph is crystals.crystal-graph
equality: Elements as in the underlying set; isomorphism of connected highest weight crystals is decided by the highest weight.
forgets-to: crystals.forget-to-sets crystals.crystal-graph
parallel-routes: none

### crystals.forget-to-sets
kind: functor
statement: B ↦ B ⊔ {0} as pointed set; strict morphisms that never vanish give a map B → B'.
as-functor: Functor to pointed sets.
why: none
origin: native
compute: any B with computable operators
engines: Sage: sage.categories.crystals {Crystals, CrystalHomset, CrystalMorphism} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals Crystals.MorphismMethods
formal: lean-categories LeanCategories.Exceptional.Mathlib.crystalsToSets (only sets with partial operators indexed by ℕ, to Set) ; new for crystals with weights and the functor to pointed sets
needs: 001.map
test: a one-element crystal T_λ has e_i = f_i = 0; not: every morphism of crystals is injective.
from: cat:crystals:CrystalHomset cat:crystals:CrystalMorphism cat:crystals:Crystals cat:crystals:Crystals.MorphismMethods

### crystals.operators
kind: method
statement: e_i, f_i, ε_i, φ_i, wt, and the classical weight; Epsilon = Σε_iΛ_i and Phi = Σφ_iΛ_i.
as-functor: Structure maps, natural for morphisms by definition.
why: none
origin: native
compute: one element
engines: Sage: sage.categories.crystals Crystals.ElementMethods.{e, f, epsilon, phi, weight, Epsilon, Phi, cartan_type, index_set} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals Crystals.ParentMethods.{weight_lattice_realization, Lambda, cartan_type, index_set}
formal: lean-categories LeanCategories.Exceptional.Mathlib.Crystal (e_i, f_i as partial maps, without axioms) ; new for ε_i, φ_i, wt and the axioms
needs: root-systems.weight-lattice
test: φ_i(b)-ε_i(b) = <α_i^∨,wt b>; not: ε_i(f_ib) = ε_i(b).
from: op:crystals:Crystals.ElementMethods.Epsilon op:crystals:Crystals.ElementMethods.Phi op:crystals:Crystals.ElementMethods.all_paths_to_highest_weight op:crystals:Crystals.ElementMethods.cartan_type op:crystals:Crystals.ElementMethods.e op:crystals:Crystals.ElementMethods.e_string op:crystals:Crystals.ElementMethods.epsilon op:crystals:Crystals.ElementMethods.f op:crystals:Crystals.ElementMethods.f_string op:crystals:Crystals.ElementMethods.index_set op:crystals:Crystals.ElementMethods.is_highest_weight op:crystals:Crystals.ElementMethods.is_lowest_weight op:crystals:Crystals.ElementMethods.phi op:crystals:Crystals.ElementMethods.phi_minus_epsilon op:crystals:Crystals.ElementMethods.s op:crystals:Crystals.ElementMethods.subcrystal op:crystals:Crystals.ElementMethods.tensor op:crystals:Crystals.ElementMethods.to_highest_weight op:crystals:Crystals.ElementMethods.to_lowest_weight op:crystals:Crystals.ElementMethods.weight op:crystals:Crystals.ParentMethods.Lambda op:crystals:Crystals.ParentMethods.an_element op:crystals:Crystals.ParentMethods.cartan_type op:crystals:Crystals.ParentMethods.connected_components op:crystals:Crystals.ParentMethods.connected_components_generators op:crystals:Crystals.ParentMethods.crystal_morphism op:crystals:Crystals.ParentMethods.digraph op:crystals:Crystals.ParentMethods.direct_sum op:crystals:Crystals.ParentMethods.dot_tex op:crystals:Crystals.ParentMethods.index_set op:crystals:Crystals.ParentMethods.is_connected op:crystals:Crystals.ParentMethods.latex_file op:crystals:Crystals.ParentMethods.metapost op:crystals:Crystals.ParentMethods.number_of_connected_components op:crystals:Crystals.ParentMethods.plot op:crystals:Crystals.ParentMethods.plot3d op:crystals:Crystals.ParentMethods.subcrystal op:crystals:Crystals.ParentMethods.tensor op:crystals:Crystals.ParentMethods.weight_lattice_realization cap:combinatorics.enumeration-and-structures; Sage names of the same operation: categories.crystals Crystals.ElementMethods.* categories.crystals Crystals.ParentMethods.* combinat.crystals.crystals *

### crystals.string-operations
kind: method
statement: e_i^max, f_i^max, words f_{i_1}^{a_1}…f_{i_k}^{a_k}, i-strings {f_i^kb}, and the string parametrization of b along a reduced word.
as-functor: Compatible with strict isomorphisms.
why: termination of e_i^max needs ε_i(b) finite and equal to the maximal power (seminormality)
origin: derived crystals.operators
compute: iteration
engines: Sage: sage.categories.crystals Crystals.ElementMethods.{e_string, f_string, s} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals Crystals.ElementMethods.{to_highest_weight, to_lowest_weight, all_paths_to_highest_weight}, sage.categories.highest_weight_crystals HighestWeightCrystals.ElementMethods.string_parameters (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html), sage.categories.regular_crystals RegularCrystals.ElementMethods.demazure_operator_simple (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html)
formal: new
needs: crystals.operators
test: in the sl_2 crystal with 3 elements e^2f^2 fixes the top; not: f_i^max exists in every crystal.
from: cat:regular_crystals:RegularCrystals.ElementMethods cat:regular_crystals:RegularCrystals.MorphismMethods cat:regular_crystals:RegularCrystals.ParentMethods cat:regular_crystals:RegularCrystals.TensorProducts op:crystals:Crystals.ElementMethods.all_paths_to_highest_weight op:crystals:Crystals.ElementMethods.e_string op:crystals:Crystals.ElementMethods.f_string op:crystals:Crystals.ElementMethods.s op:crystals:Crystals.ElementMethods.to_highest_weight op:crystals:Crystals.ElementMethods.to_lowest_weight op:highest_weight_crystals:HighestWeightCrystals.ElementMethods.string_parameters op:regular_crystals:RegularCrystals.ElementMethods.demazure_operator_simple op:regular_crystals:RegularCrystals.ElementMethods.dual_equivalence_class op:regular_crystals:RegularCrystals.ElementMethods.epsilon op:regular_crystals:RegularCrystals.ElementMethods.phi op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDel_depth op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDel_rise op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDelta_depth op:regular_crystals:RegularCrystals.ElementMethods.stembridgeDelta_rise op:regular_crystals:RegularCrystals.ElementMethods.stembridgeTriple op:regular_crystals:RegularCrystals.ElementMethods.weight op:regular_crystals:RegularCrystals.MorphismMethods.is_isomorphism op:regular_crystals:RegularCrystals.ParentMethods.demazure_operator op:regular_crystals:RegularCrystals.ParentMethods.demazure_subcrystal op:regular_crystals:RegularCrystals.ParentMethods.dual_equivalence_graph op:regular_crystals:RegularCrystals.TensorProducts.extra_super_categories op:regular_crystals:RegularCrystals.additional_structure op:regular_crystals:RegularCrystals.example op:regular_crystals:RegularCrystals.super_categories; Sage names of the same operation: categories.regular_crystals RegularCrystals.*

### crystals.crystal-graph
kind: functor
statement: The I-coloured digraph with edge b → f_ib of colour i. Connected components; B is recovered from the graph and one weight per component when B is seminormal.
as-functor: Functor from crystals with strict isomorphisms onto components to coloured digraphs.
why: none
origin: derived crystals.operators
compute: finite pieces by breadth-first search from given elements; depth-bounded for infinite crystals
engines: Sage: sage.categories.crystals Crystals.ParentMethods.{digraph, metapost, dot_tex} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.highest_weight_crystals HighestWeightCrystals.ParentMethods.digraph (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html); GAP QuaGroup: CrystalGraph (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/paths.gd)
formal: new Quiver with labelled arrows
needs: crystals.operators
test: adjacent vertices differ by α_i in weight; not: a vertex has two outgoing i-arrows.
from: cat:finite_crystals:FiniteCrystals cat:finite_crystals:FiniteCrystals.TensorProducts op:crystals:Crystals.ParentMethods.digraph op:crystals:Crystals.ParentMethods.dot_tex op:crystals:Crystals.ParentMethods.metapost op:finite_crystals:FiniteCrystals.TensorProducts.extra_super_categories op:finite_crystals:FiniteCrystals.example op:finite_crystals:FiniteCrystals.extra_super_categories op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.digraph; Sage names of the same operation: categories.finite_crystals * categories.crystals Crystals.Finite

### crystals.connected-components
kind: decision
statement: Decomposition of B into connected components, each generated from any element by the e_i, f_i; for regular crystals each finite component has a unique highest weight element.
as-functor: Functor to sets; B is the disjoint union of its components.
why: finite for termination
origin: derived crystals.crystal-graph graphs.connected-components
compute: finite B, or by listing highest weight elements
engines: Sage: sage.categories.finite_crystals FiniteCrystals (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_crystals.html), sage.categories.regular_crystals RegularCrystals.ParentMethods (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html), sage.categories.highest_weight_crystals HighestWeightCrystals.ParentMethods.{highest_weight_vectors, lowest_weight_vectors, connected_components_generators} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html), sage.categories.crystals Crystals.ParentMethods.{connected_components, number_of_connected_components} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html)
formal: new
needs: crystals.crystal-graph graphs.connected-components
test: B(1)⊗B(1) for sl_2 has 2 components; not: it is connected.
from: cat:finite_crystals:FiniteCrystals cat:regular_crystals:RegularCrystals.ParentMethods op:crystals:Crystals.ParentMethods.connected_components op:crystals:Crystals.ParentMethods.number_of_connected_components op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.highest_weight_vectors op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.lowest_weight_vectors

### crystals.direct-sum
kind: universal
statement: Disjoint union of crystals over one Cartan datum, with componentwise structure.
as-functor: Coproduct for strict and for ordinary morphisms.
why: none
origin: native
compute: any family with computable members
engines: Sage: sage.combinat.crystals.direct_sum {DirectSumOfCrystals, DirectSumOfCrystals.Element} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/direct_sum.html), sage.categories.crystals Crystals.ParentMethods.direct_sum (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html)
formal: new Sigma
needs: crystals.forget-to-sets
test: character is additive; not: the direct sum of two connected crystals is connected.
from: op:crystals:Crystals.ParentMethods.direct_sum cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.direct_sum *

### crystals.tensor-product
kind: functor
statement: B⊗B' on the set B×B' with wt additive and f_i(b⊗b') = f_ib⊗b' if φ_i(b) > ε_i(b'), b⊗f_ib' otherwise (Kashiwara convention; Sage's default is the opposite order). Associative; the unit is the one-element crystal of weight 0.
as-functor: Bifunctor for strict morphisms; monoidal category, not symmetric by swapping factors.
why: none
origin: native
compute: signature rule: cancel +/- pairs along the tensor word
engines: Sage: sage.categories.crystals Crystals.ParentMethods.tensor (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals Crystals.TensorProducts, sage.combinat.crystals.tensor_product {TensorProductOfCrystals, TensorProductOfCrystalsWithGenerators, FullTensorProductOfCrystals, FullTensorProductOfRegularCrystals, CrystalOfWords} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/tensor_product.html)
formal: new
needs: crystals.operators
test: ε_i(b⊗b') = max(ε_i(b), ε_i(b')-<α_i^∨,wt b>); not: b⊗b' ↦ b'⊗b is a crystal isomorphism.
from: op:crystals:Crystals.SubcategoryMethods.TensorProducts cat:crystals:Crystals.TensorProducts op:crystals:Crystals.ParentMethods.tensor cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.tensor_product * combinat.crystals.tensor_product_element *

### crystals.elementary-crystals
kind: constructor
statement: T_λ (one element, ε = φ = -∞, e = f = 0), C (one element, all functions 0), B_i = {b_i(n) : n ∈ Z} with φ_i = n, ε_i = -n and -∞ for j ≠ i, and R_λ with ε_i = -<α_i^∨,λ>, φ_i = 0.
as-functor: T: P → crystals is monoidal: T_λ⊗T_μ ≅ T_{λ+μ}.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.crystals.elementary_crystals {ElementaryCrystal, TCrystal, RCrystal, ComponentCrystal, AbstractSingleCrystalElement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/elementary_crystals.html)
formal: new
needs: crystals.tensor-product
test: f_ib_i(n) = b_i(n-1); not: B_i is a regular crystal.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.elementary_crystals *

### crystals.subcrystal
kind: constructor
statement: A subset closed under the operators that stay inside, or generated by given elements under chosen index sets and weight bound; with e_i, f_i set to 0 when leaving. The inclusion is an embedding, strict iff the subset is a union of components.
as-functor: Functor on subsets to crystals over the given B.
why: none
origin: native
compute: breadth-first with a membership test
engines: Sage: sage.categories.crystals Crystals.ParentMethods.subcrystal (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.combinat.crystals.subcrystal Subcrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/subcrystal.html)
formal: new
needs: crystals.crystal-graph
test: a Demazure crystal is a subcrystal; not: every inclusion of a subset is strict.
from: op:crystals:Crystals.ParentMethods.subcrystal cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.subcrystal *

### crystals.induced-structure
kind: constructor
statement: Transport of a crystal structure along an injection Φ: X → B whose image is closed under operators, or along a surjection B → X compatible with the operators.
as-functor: Functor on sets over or under B.
why: none
origin: native
compute: computable Φ with computable inverse
engines: Sage: sage.combinat.crystals.induced_structure {InducedCrystal, InducedFromCrystal} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/induced_structure.html)
formal: new Equiv transport
needs: crystals.operators 001.map
test: transport along the identity returns B; not: an arbitrary injection carries a structure without the closure condition.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.induced_structure *

### crystals.virtualization
kind: constructor
statement: For a diagram folding σ: I^ → I with scaling factors γ_i: a crystal B of the folded type realized in B^ of the unfolded type by f_i^v = Π_{j∈σ^{-1}(i)}f_j^{γ_i}; requires alignment ε_j(b) = γ_iε_i^v(b) for j over i.
as-functor: Functor from aligned subsets of B^ to crystals of the folded type; compatible with tensor products.
why: none
origin: native
compute: operators of B^
engines: Sage: sage.combinat.crystals.virtual_crystal VirtualCrystal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/virtual_crystal.html), sage.categories.crystals Crystals.MorphismMethods.{is_isomorphism, is_embedding, is_strict} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals CrystalMorphism.{virtualization, scaling_factors}
formal: new
needs: crystals.tensor-product cartan-types.folding
test: C_n embeds in A_{2n-1} with γ = (1,…,1,2); not: f_i^v = f_j for a single j in an orbit of size 2.
from: cat:crystals:CrystalMorphism cat:crystals:CrystalMorphismByGenerators op:crystals:CrystalMorphism.cartan_type op:crystals:CrystalMorphism.is_injective op:crystals:CrystalMorphism.is_surjective op:crystals:CrystalMorphism.scaling_factors op:crystals:CrystalMorphism.virtualization op:crystals:CrystalMorphismByGenerators.im_gens op:crystals:CrystalMorphismByGenerators.image op:crystals:CrystalMorphismByGenerators.to_module_generator op:crystals:Crystals.MorphismMethods.is_embedding op:crystals:Crystals.MorphismMethods.is_isomorphism op:crystals:Crystals.MorphismMethods.is_strict cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.virtual_crystal * categories.crystals CrystalMorphism*

### crystals.crystal-morphism-from-generators
kind: constructor
statement: The unique crystal morphism with given images of generators of the components (highest weight elements), when it exists; tested for injectivity, surjectivity, strictness.
as-functor: Hom(B(λ),B') ↔ highest weight elements of weight λ of regular B' (plus 0).
why: the bijection needs B' regular
origin: native
compute: finite B or depth-bounded
engines: Sage: sage.categories.crystals Crystals.ParentMethods.{crystal_morphism, _Hom_} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/crystals.html), sage.categories.crystals CrystalMorphismByGenerators, sage.categories.classical_crystals ClassicalCrystals.ParentMethods (https://doc.sagemath.org/html/en/reference/categories/sage/categories/classical_crystals.html)
formal: new
needs: crystals.operators highest-weight-crystals.highest-weight-crystal
test: End of a connected B(λ) as strict non-zero maps is {id}; not: B(1) → B(1)⊗B(1) has a non-zero strict morphism for sl_2.
from: cat:classical_crystals:ClassicalCrystals.ParentMethods cat:crystals:CrystalMorphismByGenerators op:crystals:CrystalMorphismByGenerators.im_gens op:crystals:CrystalMorphismByGenerators.image op:crystals:CrystalMorphismByGenerators.to_module_generator op:crystals:Crystals.ParentMethods.crystal_morphism; Sage names of the same operation: categories.crystals CrystalMorphismByGenerators.*

### crystals.character
kind: method
statement: ch B = Σ_be^{wt b} for B with finite weight multiplicities; for regular crystals of finite type it is Weyl-invariant and determines B up to isomorphism.
as-functor: Semiring homomorphism from isomorphism classes (⊕,⊗) to the character ring.
why: finite weight multiplicities: the sum
origin: native
compute: finite B; truncated for highest weight affine crystals
engines: Sage: sage.categories.classical_crystals ClassicalCrystals.ParentMethods.{character, demazure_character} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/classical_crystals.html), sage.categories.highest_weight_crystals HighestWeightCrystals.ParentMethods.q_dimension (https://doc.sagemath.org/html/en/reference/categories/sage/categories/highest_weight_crystals.html)
formal: new
needs: crystals.direct-sum crystals.tensor-product weyl-characters.weight-ring
test: ch(B⊗B') = ch B ch B'; not: ch determines B without regularity.
from: op:classical_crystals:ClassicalCrystals.ParentMethods.character op:classical_crystals:ClassicalCrystals.ParentMethods.demazure_character op:highest_weight_crystals:HighestWeightCrystals.ParentMethods.q_dimension

### crystals.dual
kind: functor
statement: B^∨ = {b^∨} with wt(b^∨) = -wt(b), ε and φ exchanged, f_i(b^∨) = (e_ib)^∨. (B⊗B')^∨ ≅ B'^∨⊗B^∨.
as-functor: Covariant functor for strict morphisms, ψ^∨(b^∨) = ψ(b)^∨; involutive; reverses the order of tensor factors.
why: none
origin: native
compute: one element
engines: Sage: sage.categories.regular_crystals RegularCrystals.ParentMethods (https://doc.sagemath.org/html/en/reference/categories/sage/categories/regular_crystals.html), sage.combinat.crystals.littelmann_path CrystalOfLSPaths.Element.dualize (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/crystals/littelmann_path.html)
formal: new
needs: crystals.tensor-product
test: the dual of B(λ) in finite type is B(-w_0λ); not: B ≅ B^∨ for the vector crystal of sl_3.
from: cat:regular_crystals:RegularCrystals.ParentMethods cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.crystals.letters CrystalOfLetters
