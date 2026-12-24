# cartan-types: Cartan matrices, Dynkin and Coxeter diagrams
objects: A set I with one of three kinds of matrix data: a generalized Cartan matrix (a_ii = 2, a_ij ∈ Z_{≤0} for i≠j, a_ij = 0 iff a_ji = 0, each row finitely supported); a Coxeter matrix (m_ii = 1, m_ij = m_ji ∈ {2,3,…,∞}); or a Dynkin diagram, the same information as a labelled graph. I may be infinite.
morphisms: Bijections of index sets preserving the matrix; more generally inclusions of full subdiagrams.
kind: chosen
paired-with: root-systems (the matrix up to bijection is an invariant there); based-root-systems.cartan-matrix
equality: Equality of matrices on the same I; isomorphism = existence of a relabelling, decidable for finite I. Types X_n are names of isomorphism classes, not objects.
forgets-to: cartan-types.to-coxeter-matrix cartan-types.to-dynkin-diagram
parallel-routes: none

### cartan-types.generalized-cartan-matrix
kind: constructor
statement: An integer matrix on I × I with a_ii = 2, a_ij ≤ 0 for i ≠ j and a_ij = 0 ⟺ a_ji = 0; it is symmetrizable if DA is symmetric for a positive diagonal D.
as-functor: Objects of this category; relabelling along a bijection I → J is the action on arrows.
why: finite I: computability only
origin: native
compute: finite I: check entries; symmetrizer by propagation along a spanning forest and check on cycles
engines: Sage: sage.combinat.root_system.cartan_matrix CartanMatrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.cartan_matrix is_generalized_cartan_matrix, sage.combinat.root_system.cartan_matrix CartanMatrix.{cartan_matrix, relabel, row_with_indices, column_with_indices, matrix_space, symmetrizer, symmetrized_matrix}; Oscar: is_cartan_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/AbstractLieAlgebra.jl), cartan_symmetrizer (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/CartanMatrix.jl), cartan_bilinear_form
formal: new integer Matrix with the three conditions; CartanMatrix.E and its siblings are examples in Mathlib
needs: matrices-r.matrix
test: (2,-1;-3,2) has symmetrizer (3,1); not: (2,0;-1,2) is a generalized Cartan matrix.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.cartan_type * combinat.root_system.dynkin_diagram * combinat.root_system.cartan_type CartanType_crystallographic.{cartan_matrix, symmetrizer} combinat.root_system.cartan_type CartanTypeFactory.*

### cartan-types.cartan-matrix
kind: constructor
statement: The Cartan matrices of finite type: A_n (n≥1), B_n (n≥2), C_n (n≥3), D_n (n≥4), E6, E7, E8, F4, G2 and block sums; characterized among generalized Cartan matrices on finite index sets as those that are symmetrizable with positive definite symmetrization.
as-functor: Function from names of types to objects; block sum is the coproduct of index sets.
why: positive definiteness of the symmetrization is what makes the type finite
origin: native
compute: name → matrix by the standard numbering (Bourbaki); recognition by graph isomorphism
engines: Sage: sage.combinat.root_system.cartan_type CartanType_abstract.{type, subtype, relabel} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.type_reducible CartanType.{component_types, type} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_reducible.html); Oscar: cartan_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebra.jl); GAP: SimpleLieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib CartanMatrix.A, CartanMatrix.B, CartanMatrix.C, CartanMatrix.D, CartanMatrix.E, CartanMatrix.F₄, CartanMatrix.G₂ ; new for the characterization
needs: cartan-types.generalized-cartan-matrix
test: det A_n = n+1, det E8 = 1; not: B3 and C3 are the same up to relabelling.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* CartanType* combinat.root_system.cartan_type {CartanType_standard, CartanType_finite, CartanType_simple, CartanType_simply_laced, CartanType_standard_affine, CartanType_standard_finite, CartanType_standard_untwisted_affine, CartanType_decorator}

### cartan-types.to-coxeter-matrix
kind: functor
statement: m_ij = 2,3,4,6,∞ according to a_ij a_ji = 0,1,2,3,≥4. Transposed matrices have the same image.
as-functor: Functor from generalized Cartan matrices to Coxeter matrices, faithful on arrows, not injective on objects.
why: none
origin: native
compute: finite I: one pass over entries
engines: Sage: sage.combinat.root_system.cartan_matrix CartanMatrix.{coxeter_matrix, coxeter_diagram} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.cartan_type CartanType_abstract.{coxeter_matrix, coxeter_diagram, coxeter_type} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.coxeter_matrix CoxeterMatrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_matrix.html); Oscar: coxeter_from_cartan_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/CoxeterGroup.jl)
formal: mathlib Matrix.IsGeneralizedCartan, CoxeterMatrix (source and target; the entry ∞ is written 0) ; lean-categories LeanCategories.Algebra.coxeterGraphOfCartanMatrix (the products a_ij a_ji) ; new for the map to Coxeter matrices
needs: cartan-types.generalized-cartan-matrix cartan-types.coxeter-matrix
test: B3 and C3 have the same Coxeter matrix; not: G2 has m_12 = 4.
from: cap:combinatorics.enumeration-and-structures

### cartan-types.coxeter-matrix
kind: constructor
statement: A symmetric matrix on I with m_ii = 1 and m_ij ∈ {2,3,…,∞} for i≠j, equivalently the Coxeter diagram: edges {i,j} labelled m_ij when m_ij ≥ 3. Its bilinear form is B(e_i,e_j) = -cos(π/m_ij), with -1 (or any value ≤ -1, chosen data) for ∞.
as-functor: Object; the form is a functor to real symmetric bilinear modules with chosen basis.
why: none
origin: native
compute: finite I; entries of B in a real cyclotomic field
engines: Sage: sage.combinat.root_system.coxeter_matrix CoxeterMatrix.{coxeter_matrix, coxeter_graph, bilinear_form, relabel, coxeter_type} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_matrix.html), sage.combinat.root_system.coxeter_matrix {check_coxeter_matrix, coxeter_matrix_as_function}, sage.combinat.root_system.coxeter_type CoxeterType.{bilinear_form, coxeter_matrix, coxeter_graph} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_type.html); Oscar: coxeter_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/CoxeterGroup.jl)
formal: mathlib CoxeterMatrix
needs: matrices-r.matrix
test: H3 has entries 5, 3, 2; not: a Coxeter matrix may have m_12 = 1.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.coxeter_type CoxeterTypeFromCartanType.* combinat.root_system.coxeter_matrix CoxeterMatrix.samples combinat.root_system.coxeter_type CoxeterType.samples

### cartan-types.to-dynkin-diagram
kind: functor
statement: The Dynkin diagram of (a_ij): vertices I, a directed edge i → j with label -a_ij for each a_ij ≠ 0, i ≠ j. This is an isomorphism of categories with weighted digraphs satisfying the matrix conditions.
as-functor: Isomorphism onto a full subcategory of weighted digraphs on bijections.
why: none
origin: native
compute: finite I
engines: Sage: sage.combinat.root_system.dynkin_diagram DynkinDiagram (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/dynkin_diagram.html), sage.combinat.root_system.dynkin_diagram DynkinDiagram_class.{add_edge, cartan_matrix, row, column, symmetrizer, relabel, coxeter_diagram, dynkin_diagram}, sage.combinat.root_system.cartan_matrix CartanMatrix.dynkin_diagram (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.cartan_type CartanType_crystallographic.dynkin_diagram (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html); Oscar: show_dynkin_diagram (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/DynkinDiagram.jl)
formal: lean-categories LeanCategories.Algebra.dynkinEdgeMultiplicity, LeanCategories.Algebra.dynkinAdjacent, LeanCategories.Algebra.dynkinArrowToward (edges, multiplicities and arrows) ; new for the category of weighted digraphs and the isomorphism
needs: cartan-types.generalized-cartan-matrix
test: A2 has two opposite edges of label 1; not: the diagram of B2 is symmetric under exchanging its vertices with labels kept.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.dynkin_diagram precheck

### cartan-types.dual
kind: functor
statement: A ↦ Aᵀ, an involution; it exchanges B_n and C_n and fixes A, D, E, F4, G2 up to relabelling; on affine types it exchanges the untwisted non-simply-laced types with the twisted types other than A_{2l}^{(2)}, and fixes the simply laced ones and A_{2l}^{(2)} up to relabelling.
as-functor: Involutive automorphism of the category of generalized Cartan matrices.
why: none
origin: native
compute: transposition
engines: Sage: sage.combinat.root_system.cartan_matrix CartanMatrix.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.cartan_type CartanType_abstract.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.dynkin_diagram DynkinDiagram_class.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/dynkin_diagram.html), sage.combinat.root_system.type_dual CartanType.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_dual.html)
formal: mathlib Matrix.transpose
needs: cartan-types.generalized-cartan-matrix
test: the dual of B3 is C3; not: the dual of G2 is equal to G2 without relabelling.
from: cap:combinatorics.enumeration-and-structures

### cartan-types.finite-type-classification
kind: theorem
statement: A connected Coxeter matrix on a finite set has positive definite form exactly for A_n, B_n=C_n, D_n, E6, E7, E8, F4, H3, H4, I_2(m) (m ≥ 5); the crystallographic ones (m_ij ∈ {2,3,4,6,∞}) are those from generalized Cartan matrices.
as-functor: Bijection between isomorphism classes of connected positive definite diagrams and the list.
why: finite set: an infinite connected diagram such as A_∞ is locally finite but has infinite Coxeter group
origin: native
compute: recognition by graph isomorphism with the list
engines: Sage: sage.combinat.root_system.coxeter_matrix recognize_coxeter_type_from_matrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_matrix.html), sage.combinat.root_system.cartan_matrix find_cartan_type_from_matrix (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.coxeter_matrix CoxeterMatrix.{is_affine, is_crystallographic, is_irreducible, is_simply_laced}, sage.combinat.root_system.coxeter_type CoxeterType.{is_affine, is_crystallographic, is_simply_laced} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/coxeter_type.html); Oscar: cartan_type (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/CartanMatrix.jl), is_cartan_type (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/DynkinDiagram.jl)
formal: mathlib Matrix.IsFiniteCartan, CartanMatrix.DynkinType, Matrix.HasDynkinType (the statement in the crystallographic case), Matrix.IsFiniteCartan.hasDynkinType_addLeaf_A (the case of a leaf attached to A_n), CoxeterMatrix.H₃, CoxeterMatrix.H₄, CoxeterMatrix.I (the matrices of the other types) ; new for the classification
needs: cartan-types.coxeter-matrix
test: the 4-cycle with all labels 3 is affine, not finite; not: the path with labels 5,3,3,3 is finite.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.cartan_type CartanType_abstract.{is_affine, is_atomic, is_compound, is_crystallographic, is_implemented, is_irreducible, is_reducible, is_simply_laced} combinat.root_system.type_* CartanType*.is_* combinat.root_system.dynkin_diagram DynkinDiagram_class.{is_affine, is_crystallographic, is_irreducible} combinat.root_system.coxeter_type CoxeterTypeFromCartanType.is_*

### cartan-types.affinization
kind: constructor
statement: For a finite connected type, adding the vertex 0 with α_0 = -θ (θ the highest root) gives the untwisted affine matrix X^(1); the affine matrices are exactly these and the twisted ones. For affine A the positive primitive vectors a, c with A a = 0, cᵀA = 0 are the marks and comarks; special nodes are those with diagram A minus the node of the classical type and mark 1.
as-functor: Functor on the groupoid of connected finite types; the classical type (remove 0) is a retraction.
why: finite connected type is needed for a unique highest root
origin: native
compute: finite list or integer kernel of the matrix
engines: Sage: sage.combinat.root_system.cartan_type CartanType_standard_finite.affine (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.cartan_type CartanType_affine.{classical, basic_untwisted, special_node, special_nodes, row_annihilator, col_annihilator, c, translation_factors, other_affinization, is_untwisted_affine}, sage.categories.affine_weyl_groups AffineWeylGroups.ParentMethods.special_node (https://doc.sagemath.org/html/en/reference/categories/sage/categories/affine_weyl_groups.html)
formal: lean-categories LeanCategories.Lattices.Valued.AffineADEType.negativeGramMatrix, LeanCategories.Lattices.Valued.AffineADEType.marks (tables of the simply laced untwisted types) ; new for the construction from the highest root, comarks, twisted types and special nodes
needs: cartan-types.cartan-matrix based-root-systems.highest-root
test: for G2^(1) the marks are 1,2,3; not: E8^(1) has more than one special node.
from: op:affine_weyl_groups:AffineWeylGroups.ParentMethods.special_node cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* CartanType*.{classical, basic_untwisted, special_node, affine, is_untwisted_affine}

### cartan-types.folding
kind: constructor
statement: An automorphism σ of a simply laced diagram X̃ whose orbits contain no edges gives the folded diagram on orbits, together with scaling factors γ_i; every nontwisted finite or affine diagram X arises as a folding of a simply laced one (B_n from D_{n+1}, C_n from A_{2n-1}, F4 from E6, G2 from D4).
as-functor: Chosen data (X̃, orbits, γ); a functor to diagrams on pairs with σ-equivariant bijections.
why: no edges inside orbits: the flip of A_{2n} has an orbit with an edge and gives type BC instead
origin: native
compute: finite I
engines: Sage: sage.combinat.root_system.type_folded CartanTypeFolded.{folding_of, folding_orbit, scaling_factors, cartan_type} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_folded.html), sage.combinat.root_system.cartan_type CartanType_abstract.as_folding (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html)
formal: new
needs: cartan-types.cartan-matrix
test: the triality of D4 folds it to G2; not: E8 has a nontrivial folding.
from: cap:combinatorics.enumeration-and-structures

### cartan-types.subdiagram-and-components
kind: constructor
statement: For J ⊆ I the restriction A_J; I decomposes uniquely into connected components and A is the block sum of the restrictions. The principal submatrices are all A_J.
as-functor: Subobject functor: inclusion of full subdiagrams; components give a functor to sets.
why: none
origin: native
compute: finite I; graph search
engines: Sage: sage.combinat.root_system.cartan_matrix CartanMatrix.{subtype, principal_submatrices} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html), sage.combinat.root_system.dynkin_diagram DynkinDiagram_class.subtype (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/dynkin_diagram.html), sage.combinat.root_system.type_marked CartanType.marked_nodes (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_marked.html), sage.combinat.root_system.cartan_type CartanType_abstract.marked_nodes (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.type_marked CartanType_*; Oscar: irreducible_factors (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/WeylGroup.jl)
formal: mathlib Matrix.IsGeneralizedCartan.submatrix ; lean-categories LeanCategories.Algebra.IsFiniteTypeCartanMatrix.isFiniteTypeSubdiagram ; new for the decomposition into components
needs: cartan-types.generalized-cartan-matrix graphs.connected-components
test: removing the central node of D4 gives A1×A1×A1; not: every subdiagram of E8 is connected.
from: cap:combinatorics.enumeration-and-structures

### cartan-types.coxeter-numbers
kind: method
statement: For a connected finite type: h = number of roots divided by rank = 1 + height of the highest root; dual Coxeter number h^∨ = 1 + height of the coroot of θ. Opposition involution i ↦ i* with α_{i*} = -w_0 α_i.
as-functor: Integer invariants and a natural involution of I on the groupoid of finite types.
why: finite connected type is needed for the highest root and for w_0
origin: native
compute: table or from positive roots
engines: Sage: sage.combinat.root_system.cartan_type CartanType_standard_finite.{coxeter_number, dual_coxeter_number, opposition_automorphism} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.root_system RootSystem.{coxeter_number, dual_coxeter_number} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.cartan_type CartanType_crystallographic.index_set_bipartition
formal: new, from RootPairing.Base.height
needs: cartan-types.cartan-matrix based-root-systems.highest-root
test: for G2, h = 6, h^∨ = 4; not: h = h^∨ for B3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* CartanType.{coxeter_number, dual_coxeter_number}

### cartan-types.infinite-type
kind: constructor
statement: The locally finite connected infinite diagrams A_∞ (indexed by N), A_{+∞}^{-∞} (indexed by Z), B_∞, C_∞, D_∞ : unions of finite types; every finite subdiagram is of finite type.
as-functor: Filtered colimits of finite type matrices along inclusions of subdiagrams.
why: locally finite diagram, so that every element of the root lattice involves a finite type subdiagram
origin: native
compute: row-finite: entries are computable for each pair
engines: Sage: sage.combinat.root_system.type_A_infinity CartanType (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_A_infinity.html), sage.combinat.root_system.type_A_infinity CartanType.{dual, is_affine, is_crystallographic, is_simply_laced, is_untwisted_affine, type}
formal: new
needs: cartan-types.generalized-cartan-matrix
test: for index set Z each row has exactly three nonzero entries; not: the index set of a generalized Cartan matrix is finite.
from: cap:combinatorics.enumeration-and-structures

### cartan-types.super-type
kind: constructor
statement: For the general linear superalgebra gl(m|n): index set {-m+1..n-1} with Cartan matrix having one isotropic odd node (diagonal entry 0) and otherwise type A entries with opposite signs on the two sides; queer type Q_n with underlying A_{n-1} data.
as-functor: Objects of an enlarged category of matrices with parity function I → Z/2.
why: none
origin: native
compute: explicit
engines: Sage: sage.combinat.root_system.type_super_A CartanType (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_super_A.html), sage.combinat.root_system.type_super_A CartanType.{cartan_matrix, dual, dynkin_diagram, symmetrizer, relabel, root_system, type, is_affine, is_irreducible}, sage.combinat.root_system.type_Q CartanType (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_Q.html), sage.combinat.root_system.dynkin_diagram DynkinDiagram_class.odd_isotropic_roots (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/dynkin_diagram.html)
formal: new
needs: cartan-types.generalized-cartan-matrix
test: for gl(1|1) the matrix is (0); not: it is a generalized Cartan matrix in the sense of a_ii = 2.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_Q CartanType.* combinat.root_system.cartan_type SuperCartanType_standard

### cartan-types.mutation-type-and-names
kind: decision
statement: Two matrices on finite index sets are isomorphic when a bijection carries one to the other; the name of a finite or affine type together with a bijection to the standard numbering is an answer with certificate.
as-functor: Truth value on pairs; the set of isomorphisms, when non-empty, is a torsor under diagram automorphisms.
why: finite: search must terminate
origin: native
compute: graph isomorphism of labelled digraphs
engines: Oscar: cartan_type_with_ordering (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/CartanMatrix.jl); Sage: sage.combinat.root_system.cartan_matrix CartanMatrix.cartan_type (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html)
formal: mathlib CartanMatrix.DynkinType, Matrix.IsOfDynkinType (a relabelling to the standard matrix of a finite type exists) ; new for the affine types and the decision
needs: cartan-types.to-dynkin-diagram
test: D3 ≅ A3 with the bijection sending the central node to node 2; not: B4 ≅ C4.
from: cap:combinatorics.enumeration-and-structures
