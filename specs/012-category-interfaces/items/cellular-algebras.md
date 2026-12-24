# cellular-algebras: algebras with a cell datum (Graham–Lehrer)
objects: (A,Λ,T,C,ι): an associative unital R-algebra A, a finite poset Λ, finite sets T(λ), an R-basis C^λ_{st} (λ∈Λ, s,t∈T(λ)), and the linear map ι:C^λ_{st}↦C^λ_{ts} an anti-automorphism, with aC^λ_{st}≡Σ_u r_a(u,s)C^λ_{ut} modulo A^{<λ}, where r_a(u,s) does not depend on t
morphisms: algebra isomorphisms carrying the datum to the datum; all algebra maps of the underlying algebras are available after cellular-algebras.forget-to-based-algebras
kind: chosen
paired-with: "A admits a cell datum" as a property of 075; functor cellular-algebras.forget-to-based-algebras followed by algebras-with-basis.forget-to-algebras
equality: elements: coordinates in C; cell data: equality of (Λ,T,C); an algebra may have several nonisomorphic cell data
forgets-to: cellular-algebras.forget-to-based-algebras
parallel-routes: none

### cellular-algebras.cell-datum
kind: constructor
statement: The data and axioms of the header, for a finite poset Λ. A^{<λ}=span{C^μ_{xy}:μ<λ} is a two-sided ideal, as is A^{≤λ}. The basis is indexed by the disjoint union of the cells T(λ)×T(λ).
as-functor: groupoid of cellular algebras.
why: finite Λ and T(λ): Graham–Lehrer theory uses finite rank for the classification of simple modules; the definition of the ideals A^{<λ} does not
origin: native
compute: axioms are a finite check on products b·C^λ_{st}
engines: Sage: CellularBasis, cell_poset, cell_module_indices, product_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/cellular_basis.py)
formal: new (data on Module.Basis indexed by a sigma type)
needs: algebras-with-basis.from-structure-constants 008.poset
test: M_n(R): Λ one point, C_{st}=E_{st}, ι transpose ; not: the cells of a cell datum are subalgebras
from: cat:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.SubcategoryMethods.Cellular op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cell_poset op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cell_module_indices op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cells op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cellular_basis; Graham–Lehrer 1996

### cellular-algebras.forget-to-based-algebras
kind: functor
statement: (A,Λ,T,C,ι)↦(A,⊔T(λ)²,C); the original basis of A is related to C by a change of basis.
as-functor: cellular algebras→algebras-with-basis.
why: none
origin: native
compute: identity on data; conversion by the change of basis matrix
engines: Sage: CellularBasis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/cellular_basis.py)
formal: new projection of the bundled structure
needs: cellular-algebras.cell-datum algebras-with-basis.change-of-basis
test: ℚ[S₃] has cellular basis of size 1+4+1 ; not: a basis determines Λ
from: survey

### cellular-algebras.cellular-involution
kind: map
statement: ι is an R-linear anti-automorphism with ι²=1, ι(C^λ_{st})=C^λ_{ts}; it preserves every A^{≤λ}.
as-functor: an isomorphism A→A^op in 075, natural for isomorphisms of cell data.
why: none
origin: native
compute: permutation of basis indices
engines: Sage: cellular_involution (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py)
formal: new from 075.opposite and the basis involution
needs: cellular-algebras.cell-datum 075.involution
test: on M_n(R) it is transpose ; not: ι is an algebra homomorphism for noncommutative A
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ElementMethods.cellular_involution op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cellular_involution

### cellular-algebras.cell-module
kind: constructor
statement: W(λ)=free module on (C_s)_{s∈T(λ)} with aC_s=Σ_u r_a(u,s)C_u, a left A-module; A^{≤λ}/A^{<λ}≅W(λ)⊗_R W(λ)^ι as A-bimodules, W(λ)^ι the right module through ι.
as-functor: Λ→ objects of Mod_A; compatible with base change of R.
why: none
origin: native
compute: read from products a·C^λ_{st} for one fixed t
engines: Sage: cell_module (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; Sage: CellModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/cell_module.py)
formal: new from the structure functions r_a
needs: cellular-algebras.cell-datum 075.modules-over 077.object
test: for ℚ[S₃] and λ=(2,1), rank W=2 ; not: W(λ) is simple for every cellular algebra
from: m:based:CellModule m:based:cellular_algebra op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.cell_module

### cellular-algebras.cell-form
kind: method
statement: The bilinear form Φ_λ on W(λ) with C^λ_{ss'}C^λ_{t't}≡Φ_λ(C_{s'},C_{t'})C^λ_{st} mod A^{<λ}; it is symmetric and Φ(ax,y)=Φ(x,ι(a)y). Over a field, L(λ)=W(λ)/rad Φ_λ is 0 or absolutely simple, and {L(λ):Φ_λ≠0} represents the simple modules.
as-functor: an invariant of cell data, commuting with base change.
why: field: over ℤ the form 2 on a rank one W has zero radical while the module over 𝔽₂ is killed
origin: native
compute: Gram matrices, ranks over the field
engines: Sage: simple_module_parameterization (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py) ; Sage: nonzero_bilinear_form (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/cell_module.py)
formal: new from cellular-algebras.cell-module
needs: cellular-algebras.cell-module cellular-algebras.cellular-involution
test: R[t]/(t²) over a field with C¹=1, C⁰=t: Φ₀=0, Φ₁≠0, one simple module ; not: every λ∈Λ gives a nonzero simple module
from: m:based:SimpleModule m:based:bilinear_form m:based:radical_basis m:based:simple_module op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.ParentMethods.simple_module_parameterization

### cellular-algebras.decomposition-matrix
kind: method
statement: Over a field, d_{λμ}=[W(λ):L(μ)] for Φ_μ≠0. d_{μμ}=1 and d_{λμ}≠0 implies λ≤μ, since C^μ acts as zero on W(λ) otherwise; the Cartan matrix is DᵗD. A is semisimple iff all Φ_λ are nondegenerate.
as-functor: invariant of (A, cell datum) over a field.
why: field: composition multiplicities need finite length
origin: native
compute: composition series of W(λ) by the MeatAxe
engines: Sage: radical, simple_module (https://github.com/sagemath/sage/blob/develop/src/sage/modules/with_basis/cell_module.py) ; GAP: MTX.CompositionFactors (https://github.com/gap-system/gap/blob/master/lib/meataxe.gi)
formal: new from Jordan–Hölder multiplicities of cell modules
needs: cellular-algebras.cell-form finite-dimensional-algebras.cartan-matrix 
test: for 𝔽₃[S₃] the Cartan matrix is [[2,1],[1,2]]=DᵗD with D of size 3×2 ; not: D is square in general
from: survey

### cellular-algebras.tensor-product
kind: constructor
statement: For cell data on A and B, A⊗_R B has the datum Λ_A×Λ_B with product order, T(λ,μ)=T(λ)×T(μ), basis C⊗C', involution ι⊗ι'. W(λ,μ)=W(λ)⊗W(μ), Φ=Φ_λ⊗Φ_μ.
as-functor: symmetric monoidal structure on the groupoid of cellular algebras.
why: none
origin: native
compute: product of index sets
engines: Sage: cell_poset, cell_module_indices, cellular_involution (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py)
formal: new from cellular-algebras.cell-datum and algebras-with-basis tensor basis
needs: cellular-algebras.cell-datum cellular-algebras.cell-form algebras-with-basis.tensor-basis 008.product
test: M_m⊗M_n: one cell of size mn ; not: Λ is the disjoint union (that is the datum of A×B)
from: cat:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.TensorProducts op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.TensorProducts.ParentMethods.cell_poset op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.TensorProducts.ParentMethods.cell_module_indices op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.Cellular.TensorProducts.ParentMethods.cellular_involution
