# quantum-group-representations: Representations of quantum groups
objects: Left U_q(g)-modules V that are weight modules of type 1 (K_μ acts on V_λ by q^{(μ|λ)}); integrable when E_i, F_i act locally nilpotently.
morphisms: U_q(g)-linear maps.
kind: existence
paired-with: modules with a chosen weight basis given by the matrices of E_i, F_i: quantum-group-representations.from-crystal-data
equality: Elements as in modules; isomorphism of finite-dimensional modules is decided by the character in finite type for q not a root of unity.
forgets-to: 075.forget-to-modules
parallel-routes: none

### quantum-group-representations.action
kind: method
statement: e_i, f_i, K_i^{±1} acting on elements; the action of any element of U_q(g).
as-functor: Module structure; natural for homomorphisms.
why: none
origin: native
compute: matrices on basis
engines: Sage: sage.categories.quantum_group_representations QuantumGroupRepresentations.WithBasis.ElementMethods.{e, f, K} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/quantum_group_representations.html), sage.algebras.quantum_groups.representations QuantumGroupRepresentation (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/representations.html)
formal: new
needs: quantum-groups.generators-and-triangular
test: K_iE_iv = q^{(α_i|α_i)}E_iK_iv; not: E_iF_i = F_iE_i on every module.
from: cat:quantum_group_representations:QuantumGroupRepresentations cat:quantum_group_representations:QuantumGroupRepresentations.ParentMethods cat:quantum_group_representations:QuantumGroupRepresentations.TensorProducts cat:quantum_group_representations:QuantumGroupRepresentations.TensorProducts.ParentMethods cat:quantum_group_representations:QuantumGroupRepresentations.WithBasis cat:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ElementMethods cat:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ParentMethods cat:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts cat:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts.ParentMethods op:quantum_group_representations:QuantumGroupRepresentations.ParentMethods.cartan_type op:quantum_group_representations:QuantumGroupRepresentations.ParentMethods.index_set op:quantum_group_representations:QuantumGroupRepresentations.ParentMethods.q op:quantum_group_representations:QuantumGroupRepresentations.TensorProducts.ParentMethods.cartan_type op:quantum_group_representations:QuantumGroupRepresentations.TensorProducts.extra_super_categories op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ElementMethods.K op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ElementMethods.e op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ElementMethods.f op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ParentMethods.tensor op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts.ParentMethods.K_on_basis op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts.ParentMethods.e_on_basis op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts.ParentMethods.f_on_basis op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.TensorProducts.extra_super_categories op:quantum_group_representations:QuantumGroupRepresentations.example op:quantum_group_representations:QuantumGroupRepresentations.super_categories cap:algebras.quantum-group-representations cap:algebras.quantum-groups-and-representations; Sage names of the same operation: categories.quantum_group_representations * algebras.quantum_groups.representations QuantumGroupRepresentation*

### quantum-group-representations.from-crystal-data
kind: constructor
statement: Modules with an explicit basis: minuscule V(λ) with crystal basis and coefficients 1, adjoint module V(θ) with quantum corrections on zero weight vectors, cyclic extension of these to affine U_q' with E_0, F_0 depending on a spectral parameter.
as-functor: One object per minuscule or (quasi)minuscule weight.
why: minuscule: coefficients 1 satisfy the relations because all strings have length ≤ 1
origin: native
compute: direct
engines: Sage: sage.algebras.quantum_groups.representations {MinusculeRepresentation, AdjointRepresentation, CyclicRepresentation} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/representations.html)
formal: new
needs: quantum-group-representations.action highest-weight-crystals.highest-weight-crystal
test: dim of the adjoint module of sl_3 is 8; not: V(2Λ_1) of sl_2 is minuscule.
from: cap:algebras.quantum-group-representations cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.representations *

### quantum-group-representations.highest-weight-module
kind: constructor
statement: V(λ), λ dominant integral, over a field: the unique simple type 1 module of highest weight λ; it has the same character as for g in finite type for q not a root of unity, and in symmetrizable type for q transcendental over the prime field Q; also the Verma module M(λ) and submodule generated by a vector.
as-functor: λ ↦ V(λ); V(λ+μ) is the component of V(λ)⊗V(μ) generated by v_λ⊗v_μ.
why: q not a root of unity: at roots of unity simple modules are smaller
origin: native
compute: finite type
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap {HighestWeightModule, HighestWeightSubmodule} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html), sage.algebras.quantum_groups.quantum_group_gap QuantumGroup.highest_weight_module; GAP QuaGroup: HighestWeightModule (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gi), HWModuleByGenerator (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/qea.gd), HWModuleByTensorProduct, MinusculeModule (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/fastmod.gd)
formal: new
needs: quantum-group-representations.action
test: dim V(ρ) = 2^{|Φ+|}; not: M(0) is finite-dimensional.
from: cap:algebras.quantum-group cap:algebras.quantum-group-modules cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap HighestWeight* algebras.quantum_groups.quantum_group_gap QuaGroup*

### quantum-group-representations.tensor-product
kind: functor
statement: V⊗W with action through Δ; associative; unit is the trivial module; left dual through the antipode. Finite type, q not a root of unity, V and W finite-dimensional: decomposition into V(ν) by highest weight vectors.
as-functor: Monoidal bifunctor; braided by quantum-groups.r-matrix on finite-dimensional modules in finite type.
why: q not a root of unity and finite-dimensional: otherwise V⊗W need not be a sum of simple modules
origin: native
compute: finite-dimensional
engines: Sage: sage.categories.quantum_group_representations QuantumGroupRepresentations.TensorProducts (https://doc.sagemath.org/html/en/reference/categories/sage/categories/quantum_group_representations.html), sage.categories.quantum_group_representations QuantumGroupRepresentations.WithBasis.ParentMethods.tensor, sage.algebras.quantum_groups.quantum_group_gap TensorProductOfHighestWeightModules (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html), sage.algebras.quantum_groups.quantum_group_gap TensorProductOfHighestWeightModules.{highest_weight_decomposition, highest_weight_vectors}; GAP QuaGroup: TensorPower (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/tensor.gd), IsomorphismOfTensorModules (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/rmat.gd), DualSpace
formal: new
needs: quantum-group-representations.action 025.tensor
test: V(1)⊗V(1) = V(2)⊕V(0) for sl_2; not: the flip v⊗w ↦ w⊗v is linear over U_q.
from: cat:quantum_group_representations:QuantumGroupRepresentations.TensorProducts op:quantum_group_representations:QuantumGroupRepresentations.WithBasis.ParentMethods.tensor cap:algebras.quantum-group-modules cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap TensorProductOfHighestWeightModules*

### quantum-group-representations.crystal-basis
kind: functor
statement: For integrable V over Q(q): Kashiwara operators e~_i, f~_i on V, a crystal lattice L over the local ring at q = 0 (or ∞) and basis B of L/qL; exists and is unique up to isomorphism for V(λ); passage V ↦ B is monoidal.
as-functor: Functor from pairs (V,(L,B)), with the linear maps f such that f(L) ⊆ L' and the induced map sends B into B' ∪ {0}, to crystals; not a functor on all module maps.
why: integrable: strings are finite; generic q
origin: native
compute: finite type
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap QuantumGroupModule.{crystal_basis, crystal_graph} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html), sage.algebras.quantum_groups.quantum_group_gap {CrystalGraphVertex, QuantumGroupModule, QuaGroupModuleElement}, sage.algebras.quantum_groups.quantum_group_gap QuaGroupModuleElement.{e_tilde, f_tilde}; GAP QuaGroup: CrystalBasis (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gd), CrystalGraph (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/paths.gd), CrystalVectors, Ealpha, Falpha
formal: new
needs: quantum-group-representations.highest-weight-module crystals.tensor-product
test: the crystal of V(λ)⊗V(μ) is the tensor product of crystals; not: f~_i = f_i on V.
from: cap:algebras.quantum-group-modules cap:algebras.quantum-groups-and-representations; Sage names of the same operation: algebras.quantum_groups.quantum_group_gap QuantumGroupModule* algebras.quantum_groups.quantum_group_gap CrystalGraphVertex*

### quantum-group-representations.canonical-basis-of-module
kind: method
statement: Global basis G(b), b ∈ B(λ), bar-invariant, lifting the crystal basis: images of the canonical basis elements that do not kill v_λ.
as-functor: Compatible with projections V(λ+μ) → pieces only through filtration, not exactly.
why: none
origin: native
compute: finite type
engines: GAP QuaGroup: CanonicalBasis (https://github.com/gap-packages/quagroup/blob/b7588a48e6457f26511a9b68e3d42d5f3d18dc34/gap/canbas.gi)
formal: new
needs: quantum-group-representations.crystal-basis quantum-groups.canonical-basis
test: number of basis elements is dim V(λ); not: it is multiplicative under tensor products.
from: none

### quantum-group-representations.bilinear-form
kind: method
statement: The contravariant (Shapovalov) form on V(λ): (v_λ,v_λ) = 1, (f_iu,v) = (u,e_iv) with the anti-involution fixed; radical of the form on the Verma module is the maximal submodule.
as-functor: Natural for isomorphisms; canonical bases are almost orthonormal.
why: none
origin: native
compute: weight by weight
engines: none
formal: new
needs: quantum-group-representations.highest-weight-module
test: nondegenerate on V(λ); not: nondegenerate on every Verma module.
from: none

### quantum-group-representations.complete-reducibility
kind: theorem
statement: Over a field, finite type, q not a root of unity: every finite-dimensional type 1 module is a direct sum of simple modules V(λ), λ dominant integral; the multiplicities are determined by the character, and Hom(V(λ),V(μ)) = 0 for λ ≠ μ and the scalars for λ = μ.
as-functor: The category of finite-dimensional type 1 modules is semisimple; its Grothendieck ring is Z[P]^W by the character.
why: q not a root of unity: for sl_2 at a primitive 3rd root of unity the Weyl module of highest weight 3 is indecomposable and not simple
origin: native
compute: finite-dimensional modules; highest weight vectors as the common kernel of the E_i
engines: Sage: sage.algebras.quantum_groups.quantum_group_gap TensorProductOfHighestWeightModules.highest_weight_decomposition (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/quantum_groups/quantum_group_gap.html)
formal: new
needs: quantum-group-representations.highest-weight-module quantum-group-representations.tensor-product
test: V(1)⊗V(1)⊗V(1) = V(3)⊕V(1)⊕V(1) for sl_2; not: the Verma module M(0) of sl_2 is a direct sum of simple modules.
from: review: Jantzen, Lectures on Quantum Groups, ch. 5
