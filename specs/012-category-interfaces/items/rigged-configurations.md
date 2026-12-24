# rigged-configurations: Rigged configurations
objects: Chosen data: a (affine or symmetrizable) Cartan type and either a multiplicity array L_i^{(a)} (tensor product of KR crystals) or a dominant weight λ or ∞. Object: the set RC of sequences (ν^(a))_a of partitions with integer riggings on rows, rigging x of a row of length i at node a satisfying x ≤ p_i^(a) (vacancy number), carrying the crystal structure of Schilling.
morphisms: Crystal isomorphisms commuting with the bijection data; permutations of the array L act by identity on configurations.
kind: chosen
paired-with: none
equality: Equality of multisets of (row length, rigging) at each node.
forgets-to: rigged-configurations.forget-to-crystals
parallel-routes: none

### rigged-configurations.forget-to-crystals
kind: functor
statement: The crystal with, for x the smallest rigging of ν^(a): e_a is 0 if x ≥ 0 (or ν^(a) is empty), else removes a box from the shortest row with rigging x and gives it rigging x+1; f_a adds a box to the longest row with rigging x if x ≤ 0 (a new row of length 1 if all riggings are positive or there are none) and gives it rigging x-1 (new row: -1), 0 if a rigging then exceeds its vacancy number. All other colabels p_i^(a)-x are kept. This is for simply laced a; other types by the virtual embedding.
as-functor: Functor to crystals (affine, or B(λ), or B(∞)).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.rigged_configurations.rc_crystal {CrystalOfRiggedConfigurations, CrystalOfNonSimplyLacedRC} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rc_crystal.html), sage.combinat.rigged_configurations.rc_infinity {InfinityCrystalOfRiggedConfigurations, InfinityCrystalOfNonSimplyLacedRC} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rc_infinity.html), sage.combinat.rigged_configurations.rigged_configuration_element RiggedConfigurationElement.{e, f, epsilon, phi} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configuration_element.html)
formal: new
needs: highest-weight-crystals.highest-weight-crystal
test: the empty configuration is the generator of B(∞); not: riggings of B(∞) are non-negative.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.rc_crystal * combinat.rigged_configurations.rc_infinity * combinat.rigged_configurations.rigged_configuration_element RC* combinat.rigged_configurations.rigged_configuration_element RiggedConfigurationElement*

### rigged-configurations.configurations
kind: method
statement: Admissible configurations for (L,λ): Σ_i i m_i^(a)α_a = Σ i L_i^(a)Λ_a - λ with all vacancy numbers p_i^(a) = Σ_j min(i,j)L_j^(a) - Σ_b (α_a|α_b) Σ_j min(i,j)m_j^(b) ≥ 0 in simply laced type; the other types are the aligned subsets under crystals.virtualization.
as-functor: Function of (L,λ).
why: none
origin: native
compute: finite search or rigged-configurations.kleber-tree
engines: Sage: sage.combinat.rigged_configurations.rigged_configurations RiggedConfigurations (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configurations.html), sage.combinat.rigged_configurations.rigged_configuration_element RiggedConfigurationElement.{vacancy_number, partition_rigging_lists, nu} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configuration_element.html), sage.combinat.rigged_configurations.rigged_partition RiggedPartition (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_partition.html)
formal: new
needs: integer-partitions.partition cartan-types.generalized-cartan-matrix
test: for L empty and λ = 0 there is one configuration; not: vacancy numbers can be negative for a highest weight element.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.rigged_partition * combinat.rigged_configurations.rigged_configurations *

### rigged-configurations.kleber-tree
kind: constructor
statement: Rooted tree of dominant weights whose paths from the root of weight Σ iL_i^(a)Λ_a encode the admissible configurations (simply laced); virtual tree for the other types.
as-functor: Bijection between nodes (with multiplicity) and configurations.
why: simply laced; other types via folding
origin: native
compute: finite tree
engines: Sage: sage.combinat.rigged_configurations.kleber_tree {KleberTree, VirtualKleberTree, KleberTreeTypeA2Even, KleberTreeNode} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/kleber_tree.html)
formal: new
needs: rigged-configurations.configurations
test: the root corresponds to the empty configuration; not: every dominant weight below the root occurs.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.kleber_tree *

### rigged-configurations.fermionic-formula
kind: method
statement: M(L,λ;q) = Σ_ν q^{cc(ν)} Π_{a,i} [p_i^(a)+m_i^(a) choose m_i^(a)]_q, sum over admissible configurations; equals the one-dimensional sum X in every case where rigged-configurations.bijection is proved to preserve the statistic.
as-functor: Function of (L,λ).
why: none
origin: derived rigged-configurations.configurations
compute: finite sum
engines: Sage: sage.combinat.rigged_configurations.rigged_configurations RiggedConfigurations.fermionic_formula (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configurations.html)
formal: new
needs: rigged-configurations.configurations affine-crystals.one-dimensional-sums
test: at q = 1 it counts classically highest weight elements; not: M depends on the order of the factors.
from: cap:combinatorics.enumeration-and-structures

### rigged-configurations.charge-cocharge
kind: method
statement: cc(ν,J) = ½Σ(α_a|α_b)min(i,j)m_i^(a)m_j^(b) (suitably scaled in non-simply-laced types) + Σ riggings; charge from complementary riggings.
as-functor: Classical-crystal invariant function; matches energy under the bijection.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.rigged_configurations.rigged_configuration_element {KRRCSimplyLacedElement, KRRCNonSimplyLacedElement} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configuration_element.html), sage.combinat.rigged_configurations.rigged_configuration_element KRRCSimplyLacedElement.{charge, cocharge}
formal: new
needs: rigged-configurations.configurations affine-crystals.energy-function
test: cocharge of the empty configuration is 0; not: cocharge changes under f_a for a ≠ 0.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.rigged_configuration_element KRRC*

### rigged-configurations.bijection
kind: comparison
statement: Φ: ⊗B^{r_i,s_i} → RC(L) (Kerov-Kirillov-Reshetikhin): remove boxes left to right by finding singular strings of increasing length; inverse by adding boxes. An affine crystal isomorphism; sends D to cocharge after complementing riggings, and the R-matrix to the identity.
as-functor: Isomorphism of affine crystals, natural for reordering factors.
why: types: proved for non-exceptional affine types and for column or minuscule cases in E types; asserted only where the algorithm is defined
origin: native
compute: direct algorithm per type
engines: Sage: sage.combinat.rigged_configurations.bijection {KRTToRCBijection, RCToKRTBijection} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/bijection.html), sage.combinat.rigged_configurations.rigged_configuration_element KRRiggedConfigurationElement.to_tensor_product_of_kirillov_reshetikhin_tableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configuration_element.html), sage.combinat.rigged_configurations.tensor_product_kr_tableaux_element TensorProductOfKirillovReshetikhinTableauxElement.to_rigged_configuration (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/tensor_product_kr_tableaux_element.html), sage.combinat.rigged_configurations.tensor_product_kr_tableaux TensorProductOfKirillovReshetikhinTableaux (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/tensor_product_kr_tableaux.html)
formal: new
needs: rigged-configurations.forget-to-crystals affine-crystals.kirillov-reshetikhin
test: the R-matrix becomes the identity; not: Φ commutes with reversing the factors without changing riggings.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.bij_* * combinat.rigged_configurations.tensor_product_kr_tableaux * combinat.rigged_configurations.tensor_product_kr_tableaux_element *

### rigged-configurations.splitting-operations
kind: map
statement: Left-box, left-split, right-split, left-column-box, complement-rigging on configurations corresponding to B^{r,s} → B^{r,1}⊗B^{r,s-1} etc.; complementation corresponds to the Lusztig involution on the tensor product.
as-functor: Strict classical embeddings (left operations); complementation is an involution.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.rigged_configurations.rigged_configuration_element KRRiggedConfigurationElement.{left_box, left_split, left_column_box, right_split, right_column_box, complement_rigging} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/rigged_configuration_element.html), sage.combinat.rigged_configurations.tensor_product_kr_tableaux_element TensorProductOfKirillovReshetikhinTableauxElement.{left_split, right_split, lusztig_involution} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/tensor_product_kr_tableaux_element.html)
formal: new
needs: rigged-configurations.bijection
test: complementing twice is the identity; not: left-split changes the classical weight.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.rigged_configuration_element KRRiggedConfigurationElement*

### rigged-configurations.infinity-to-tableaux
kind: comparison
statement: Isomorphism RC(∞) ≅ marginally large tableaux B(∞) in types A, B, C, D, G, and projection RC(∞) → RC(λ) restricting vacancy numbers.
as-functor: Isomorphism of crystals.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.rigged_configurations.bij_infinity {FromTableauIsomorphism, FromRCIsomorphism} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rigged_configurations/bij_infinity.html)
formal: new
needs: rigged-configurations.forget-to-crystals highest-weight-crystals.infinity-crystal
test: it sends generator to generator; not: it preserves rows of tableaux as rows of partitions.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rigged_configurations.bij_infinity *
