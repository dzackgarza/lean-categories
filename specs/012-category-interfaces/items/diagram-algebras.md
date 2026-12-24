# diagram-algebras: Diagram algebras
objects: For a commutative ring R, a parameter δ ∈ R and k ∈ ½N: the free R-module on a set of (k,k)-diagrams (set partitions of k top and k bottom nodes) closed under stacking, with product x·y = δ^{number of removed components}(x∘y). Chosen data: δ and the diagram basis.
morphisms: R-algebra homomorphisms sending diagrams to δ-power multiples of diagrams or inclusions of sub-diagram algebras; base change.
kind: chosen
paired-with: none
equality: Coordinates in the diagram basis.
forgets-to: diagram-algebras.forget-to-algebras
parallel-routes: none

### diagram-algebras.forget-to-algebras
kind: functor
statement: Underlying associative algebra with unit k vertical lines; all k together are the endomorphism algebras of an R-linear monoidal category (partition category) with objects N, self-dual.
as-functor: Functor to algebras; inclusion P_k → P_{k+1} adds a vertical line.
why: none
origin: native
compute: stacking by union-find
engines: Sage: sage.combinat.diagram_algebras {DiagramAlgebra, PartitionAlgebra} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras AbstractPartitionDiagram.compose, sage.combinat.diagram_algebras DiagramAlgebra.Element.{diagrams, diagram}
formal: new from 075.free-algebra and set-partitions.set-partition
needs: 075.free-algebra set-partitions.set-partition
test: P_1(δ) = R[e]/(e²-δe); not: the product of two diagrams is always a diagram without a scalar.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras AbstractPartitionDiagram* combinat.diagram_algebras DiagramAlgebra* combinat.diagram_algebras DiagramBasis* combinat.diagram_algebras UnitDiagramMixin*

### diagram-algebras.partition-algebra
kind: constructor
statement: P_k(δ), all set partitions of 2k nodes, rank the Bell number B(2k); P_{k-1/2} ⊂ P_k where k and k' are in one block, rank B(2k-1). Generators s_i, e_i, a_i/b_i style half-generators, σ_i.
as-functor: Tower P_0 ⊂ P_{1/2} ⊂ P_1 ⊂ …
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras PartitionAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras PartitionAlgebra.{s, e, a, sigma}, sage.combinat.partition_algebra {SetPartitionsAk, PartitionAlgebra_ak} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition_algebra.html), sage.combinat.diagram_algebras {PartitionDiagram, PartitionDiagrams, partition_diagrams}
formal: new from diagram-algebras.forget-to-algebras
needs: diagram-algebras.forget-to-algebras
test: rank P_2 = 15; not: rank P_{3/2} = 4 (it is 5).
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:algebras.set-partition-algebras cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras PartitionAlgebra* combinat.partition_algebra *

### diagram-algebras.orbit-basis
kind: map
statement: Basis x_π with d_π = Σ_{ρ coarser or equal to π} x_ρ; change of basis by Möbius inversion in the partition lattice; product structure constants are falling factorials of δ - |blocks|.
as-functor: Natural for the inclusion of the tower.
why: none
origin: native
compute: Möbius inversion
engines: Sage: sage.combinat.diagram_algebras OrbitBasis (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras PartitionAlgebra.orbit_basis, sage.combinat.diagram_algebras PartitionAlgebra.Element.to_orbit_basis, sage.combinat.diagram_algebras OrbitBasis.Element.to_diagram_basis
formal: new from diagram-algebras.partition-algebra and set-partitions.refinement-order
needs: diagram-algebras.partition-algebra set-partitions.refinement-order
test: for k = 1, e·e = δe in the diagram basis; not: for k = 2 the unit is a single orbit basis element.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras OrbitBasis*

### diagram-algebras.brauer-algebra
kind: constructor
statement: B_k(δ): perfect matchings of 2k nodes, rank (2k-1)!!; subalgebra of P_k(δ); contains R[S_k], ideal of diagrams with fewer through strands; decomposition of a diagram into (top arcs, bottom arcs, permutation).
as-functor: Quotient B_k → R[S_k] by the ideal of diagrams with horizontal arcs.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras BrauerAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras BrauerDiagram.{involution_permutation_triple, bijection_on_free_nodes, perm, is_elementary_symmetric}, sage.combinat.diagram_algebras {BrauerDiagrams, brauer_diagrams, to_Brauer_partition}, sage.combinat.diagram_algebras BrauerDiagrams.{symmetric_diagrams, from_involution_permutation_triple}
formal: new from diagram-algebras.partition-algebra
needs: diagram-algebras.partition-algebra
test: rank B_3 = 15; not: B_2(0) over Q is semisimple.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras Brauer*

### diagram-algebras.temperley-lieb
kind: constructor
statement: TL_k(δ): non-crossing perfect matchings, rank Catalan C_k; generators e_i with e_i² = δe_i, e_ie_{i±1}e_i = e_i, far commutation. Quotient of the Hecke algebra H_k(q) with δ = ±(q+q^-1). Half diagrams and defects index cell modules.
as-functor: Endomorphisms in the Temperley-Lieb category.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras TemperleyLiebAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras {TemperleyLiebDiagram, TemperleyLiebDiagrams, HalfTemperleyLiebDiagrams, temperley_lieb_diagrams}, sage.combinat.diagram_algebras HalfTemperleyLiebDiagrams.Element.defects
formal: new from diagram-algebras.brauer-algebra and hecke-algebras.iwahori-hecke
needs: diagram-algebras.brauer-algebra hecke-algebras.iwahori-hecke
test: rank TL_4 = 14; not: e_1e_2e_1 = e_2.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras TemperleyLieb* combinat.diagram_algebras HalfTemperleyLieb*

### diagram-algebras.planar-algebra
kind: constructor
statement: Planar partition algebra: planar set partitions, rank C_{2k}; isomorphic to TL_{2k}(√δ) after adjoining √δ (up to normalizing diagrams).
as-functor: Subalgebra of P_k(δ).
why: √δ in R and invertible for the rescaled isomorphism
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras {PlanarAlgebra, PlanarDiagram, PlanarDiagrams, planar_diagrams, is_planar} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html)
formal: new from diagram-algebras.temperley-lieb
needs: diagram-algebras.temperley-lieb
test: rank for k = 2 is 14; not: it contains the transposition s_1.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:algebras.potts-representation cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.diagram_algebras Planar* combinat.diagram_algebras *

### diagram-algebras.rook-type-submonoids
kind: constructor
statement: Other diagram-closed families: rook (blocks of size ≤ 2, singletons allowed, vertical pairs), planar rook, ideal diagrams, uniform block; each half-integer variant.
as-functor: Subalgebras of P_k(δ).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.partition_algebra {SetPartitionsRk, SetPartitionsPRk, SetPartitionsIk, SetPartitionsBk, SetPartitionsTk, SetPartitionsPk, SetPartitionsSk} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/partition_algebra.html), sage.combinat.diagram_algebras {IdealDiagram, IdealDiagrams, SubPartitionAlgebra} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html)
formal: new from diagram-algebras.partition-algebra
needs: diagram-algebras.partition-algebra
test: rook diagrams for k = 2 number 7; not: ideal diagrams include the identity.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:algebras.set-partition-algebras cap:combinatorics.enumeration-and-structures

### diagram-algebras.propagating-ideal
kind: method
statement: Propagating number pn(d) = number of blocks meeting both rows; pn(xy) ≤ min; ideals I_r spanned by pn ≤ r, I_{k-1} = propagating ideal, P_k/I_{k-1} ≅ R[S_k].
as-functor: Filtration by two-sided ideals, natural in the tower.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras {PropagatingIdeal, propagating_number} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras AbstractPartitionDiagram.propagating_number
formal: new from diagram-algebras.partition-algebra
needs: diagram-algebras.partition-algebra
test: pn(e_1) = 0 for k = 1; not: pn(xy) = min(pn x, pn y).
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures

### diagram-algebras.jucys-murphy
kind: method
statement: Commuting elements L_{1/2}, L_1, L_{3/2}, … (Halverson-Ram, Enyang recursion) of P_k and of B_k, acting on seminormal bases by contents δ-|…| or c(box).
as-functor: Compatible with tower inclusions.
why: none
origin: native
compute: recursion
engines: Sage: sage.combinat.diagram_algebras PartitionAlgebra.jucys_murphy_element (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras BrauerAlgebra.jucys_murphy
formal: new from diagram-algebras.partition-algebra
needs: diagram-algebras.partition-algebra
test: they commute pairwise; not: each is central in P_k.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures

### diagram-algebras.potts-representation
kind: functor
statement: P_k(n) → End_R(V^{⊗k}), V = R^n with permutation action of S_n; image = End_{S_n}(V^{⊗k}) over any commutative R; injective iff n ≥ 2k (R nonzero). Half-integer: End_{S_{n-1}} of V^{⊗k-1}⊗v_n.
as-functor: Schur-Weyl functor from the partition category to permutation modules.
why: n ≥ 2k: the orbit basis elements with more than n blocks act by 0
origin: native
compute: direct matrices
engines: Sage: sage.combinat.diagram_algebras PottsRepresentation (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras PottsRepresentation.{representation_matrix, symmetric_group, number_of_colors}, sage.combinat.diagram_algebras PartitionAlgebra.potts_representation
formal: new from diagram-algebras.orbit-basis and 025.tensor
needs: diagram-algebras.orbit-basis 025.tensor
test: n = 2, k = 1 is injective; not: n = 2, k = 2 is injective.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:algebras.potts-representation cap:combinatorics.enumeration-and-structures

### diagram-algebras.brauer-schur-weyl
kind: functor
statement: B_k(n) → End_{O_n}(V^{⊗k}), B_k(-2m) → End_{Sp_{2m}}, TL_k(q+q^-1) → End_{U_q(sl_2)}(V^{⊗k}): surjective over an infinite field (char ≠ 2 for O_n); TL injective always; Brauer injective iff n ≥ k (orthogonal), m ≥ k (symplectic).
as-functor: Representations of the diagram categories.
why: infinite field: invariants of the group of rational points could be larger over small fields
origin: native
compute: direct matrices
engines: Sage: sage.combinat.diagram_algebras BrauerAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html)
formal: new from diagram-algebras.brauer-algebra and diagram-algebras.temperley-lieb
needs: diagram-algebras.brauer-algebra diagram-algebras.temperley-lieb
test: B_2(2) acts faithfully on V^{⊗2}, dim V = 2; not: B_2(1) acts faithfully on K^{⊗2}.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures

### diagram-algebras.cellular-and-semisimple
kind: decision
statement: Each algebra above is cellular with cells by through strands and partitions; Gram determinants of cell forms decide semisimplicity: over C, P_k(δ) is semisimple iff δ ∉ {0,1,…,2k-2}; TL_k(q+q^-1) iff [j]_q ≠ 0 for 2 ≤ j ≤ k, or δ = 0 and k is odd.
as-functor: Property of (k,δ).
why: field: semisimple; characteristic 0 for the stated sets
origin: native
compute: Gram matrices
engines: Sage: sage.algebras.cellular_basis CellularBasis (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/cellular_basis.html); Oscar: gram_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/CliffordAlgOrd/src/CliffordAlgebra.jl)
formal: mathlib IsSemisimpleRing
needs: diagram-algebras.propagating-ideal
test: P_1(0) is not semisimple; not: P_2(2) is semisimple.
from: cap:algebras.cellular-basis cap:algebras.specialized-noncommutative; Sage names of the same operation: algebras.cellular_basis *

### diagram-algebras.blob-algebra
kind: constructor
statement: Blob algebra (type B Temperley-Lieb): TL diagrams with blobs on strands exposed to the left wall, parameters δ, δ', γ; rank binom(2n,n); quotient of the type B Hecke algebra.
as-functor: Object in (n, parameters).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.blob_algebra {BlobAlgebra, BlobDiagram, BlobDiagrams} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/blob_algebra.html), sage.combinat.blob_algebra BlobDiagram.temperley_lieb_diagram
formal: new from diagram-algebras.temperley-lieb
needs: diagram-algebras.temperley-lieb
test: rank for n = 2 is 6; not: blobbed and unblobbed loops have equal value.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.blob_algebra *

### diagram-algebras.dual-and-symmetric
kind: map
statement: Reflection d ↦ d* exchanging top and bottom is an algebra anti-involution fixing generators; trace tr(d) = δ^{components of the closure}; Markov property for TL.
as-functor: Natural for towers.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.diagram_algebras AbstractPartitionDiagram.dual (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/diagram_algebras.html), sage.combinat.diagram_algebras PartitionAlgebra.Element.dual
formal: new from diagram-algebras.partition-algebra
needs: diagram-algebras.partition-algebra
test: (xy)* = y*x*; not: tr(1) = 1.
from: cap:algebras.diagram-algebras cap:algebras.diagram-and-partition cap:combinatorics.enumeration-and-structures

### diagram-algebras.birman-murakami-wenzl
kind: constructor
statement: Birman-Murakami-Wenzl algebra: tangles modulo Kauffman relations with parameters r, q, rank (2k-1)!!, deforming B_k; G_i cubic: (G_i-r^-1)(G_i-q)(G_i+q^-1) = 0.
as-functor: Quotient of the braid group algebra; degenerates to B_k as q → 1.
why: q-q^-1 invertible: definition of E_i from G_i
origin: native
compute: basis of lifted Brauer diagrams
engines: none
formal: new from diagram-algebras.brauer-algebra and hecke-algebras.iwahori-hecke
needs: diagram-algebras.brauer-algebra hecke-algebras.iwahori-hecke
test: k = 2 has rank 3; not: it is a quotient of the Iwahori-Hecke algebra H_k(q).
from: none
