# 050-subobjects-bilin-module: Subobjects of fixed-value bilinear forms
objects: injective form maps j: K → B in BilinModule(R,W)
morphisms: commuting squares of form maps; for fixed B, inclusions K → K' over B, so each fibre is a preorder
kind: both-none
paired-with: none
equality: of subobjects of a fixed B is mutual inclusion, i.e. equality of images; isomorphism over B is unique; decidable for finitely generated submodules over a ring with solvable linear systems
forgets-to: 050.domain 050.inclusion 050.to-module-subobjects
parallel-routes: domain against source after inclusion: cell 050.domain-comparison (identity)


### 050.subobject
kind: constructor
statement: For an injective form map j: K → B the object (j). The monos of BilinModule(R,W) are exactly the injective form maps.
as-functor: Full subcategory of Arr(BilinModule(R,W)) on monos.
why: none
origin: native
compute: Injectivity: kernel zero.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.subobjectsBilinCategory ; new for monos = injective form maps
needs: 033.arrow 033.kernel-lift
test: ⟨4⟩ → ⟨1⟩, x ↦ 2x is a subobject. not: diag(1,0) → ⟨1⟩, x ↦ x_1 is one.
from: api:050-A01 leaf:050-r01

### 050.domain
kind: functor
statement: (j: K → B) ↦ K, and the inclusion of the category into Arr(BilinModule(R,W)).
as-functor: Restriction of 033.source to monos.
why: none
origin: derived 050.inclusion 033.source
compute: Projection.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.subobjectsBilinDomainDeclaration
needs: 050.subobject 033.source
test: domain(⟨4⟩ → ⟨1⟩) = ⟨4⟩. not: domain is injective on objects over fixed B: 2ℤ and its image under −1 coincide but ℤe_1, ℤe_2 ≤ ⟨1,1⟩ share the domain ⟨1⟩.
from: api:050-A01 leaf:050-r01 api:050-A03 leaf:050-r03

### 050.inclusion
kind: functor
statement: The full inclusion Subobjects(BilinModule(R,W)) → Arr(BilinModule(R,W)).
as-functor: Fully faithful functor; its left adjoint sends f to its image by 033.image-factorization.
why: none
origin: native
compute: Identity on data.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.subobjectsBilinInclusionDeclaration
needs: 050.subobject 033.image-factorization
test: The reflection of diag(1,0) → ⟨1⟩ is id_⟨1⟩. not: the inclusion has a right adjoint equal to this reflection.
from: api:050-A01 leaf:050-r01 api:050-A03 leaf:050-r03

### 050.domain-comparison
kind: cell
statement: domain = 033.source ∘ inclusion with identity components.
as-functor: Invertible 2-cell of functors to BilinModule(R,W).
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: 050.domain 050.inclusion
test: At ⟨4⟩ → ⟨1⟩ the component is id. not: domain = 033.target ∘ inclusion.
from: api:050-A01 leaf:050-r01

### 050.to-module-subobjects
kind: comparison
statement: For fixed B, S ↦ (S, restricted form) is an isomorphism of posets from submodules of U(B) to subobjects of B, with inverse the image.
as-functor: Equivalence Subobjects(BilinModule(R,W))_B ≅ Subobjects(Mod_R)_{U(B)}, natural in B under pullback.
why: none
origin: native
compute: Restriction and image.
engines: Sage: FreeQuadraticModule_generic_pid.span (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html)
formal: mathlib ModuleCat.subobjectModule (subobjects of a module are its submodules) ; lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.forgetMonoLift (restriction of the form) ; new for the order isomorphism with subobjects of B
needs: 050.subobject 033.lift-mono 028.submodule
test: The subobjects of ⟨1⟩ over ℤ are nℤ, n ≥ 0. not: non-isometric subobjects correspond to one submodule.
from: api:050-A02 leaf:050-r02 api:050-A05 leaf:050-r05 m:forms:zero_submodule m:forms:sublattice

### 050.meet-join
kind: universal
statement: In the poset of subobjects of B: meet = intersection, join = sum, bottom 0, top B, arbitrary meets and joins, each with the restricted form. The lattice is modular.
as-functor: Transport of the complete lattice of submodules along 050.to-module-subobjects.
why: none
origin: derived 050.to-module-subobjects 028.submodule
compute: Intersection by a kernel, sum by concatenation of generators.
engines: Hecke: intersect (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib Submodule.completeLattice, Submodule.instIsModularLattice (transported along 050.to-module-subobjects)
needs: 050.to-module-subobjects 028.submodule
test: In ⟨1⟩: 4ℤ ∧ 6ℤ = 12ℤ, 4ℤ ∨ 6ℤ = 2ℤ. not: the join of orthogonal S,T is S ⊥ T always (needs S ∩ T = 0; isotropic lines meet themselves).
from: api:050-A05 leaf:050-r05

### 050.inverse-image
kind: universal
statement: For a form map f: B → C and T ≤ C: f⁻¹(T) with the restricted form of B, the pullback square; for S ≤ B the image f(S) with the restricted form of C. f(S) ≤ T iff S ≤ f⁻¹(T).
as-functor: Adjoint pair of monotone maps between the posets of subobjects, functorial in f.
why: none
origin: native
compute: Preimage: kernel of B → C/T; image: generators.
engines: none
formal: mathlib Submodule.comap, Submodule.map, Submodule.gc_map_comap ; new for the pullback square of form maps
needs: 050.to-module-subobjects 033.image-factorization
test: For 2: ⟨4⟩ → ⟨1⟩, f⁻¹(6ℤ) = 3ℤ. not: f(f⁻¹(T)) = T for T = 3ℤ here.
from: api:050-A06 leaf:050-r06

### 050.orthogonal-lift
kind: universal
statement: For S ≤ B the subobject S^⊥ (left and right versions) lifted with restricted form, with S ≤ (S^{⊥L})^{⊥R} and (S+T)^⊥ = S^⊥ ∩ T^⊥.
as-functor: Order-reversing maps on each fibre; transport of 032.orthogonal-complement along 050.to-module-subobjects.
why: none
origin: derived 032.orthogonal-complement 050.to-module-subobjects
compute: Kernel.
engines: none
formal: mathlib LinearMap.BilinForm.orthogonal
needs: 032.orthogonal-complement 050.meet-join
test: In ⟨1,1⟩, (ℤ(1,1))^⊥ = ℤ(1,−1). not: (S∩T)^⊥ = S^⊥ + T^⊥ over ℤ: S = ℤ(1,1), T = ℤ(1,−1) give ℤ² and index 2.
from: api:050-A06 leaf:050-r06 api:050-A04 leaf:050-r04

### 050.change-lifts
kind: comparison
statement: CV_α and flat BC_q carry subobjects to subobjects and commute with restriction; BC_q for flat q commutes with finite meets, joins, inverse images and, for S finitely generated, with orthogonal complements.
as-functor: Lattice homomorphisms Sub(B) → Sub(BC_q B), natural in B.
why: flat: truth, 2ℤ ≤ ℤ along ℤ → 𝔽_2 stops being a subobject; S finitely generated: truth, for q: R → R' the map R'⊗Hom(S,W) → Hom(R'⊗S,R'⊗W) must be injective, which holds for finitely generated S and flat q
origin: native
compute: Extension of generators.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.changeValueMonoLift (CV_α) ; mathlib Submodule.baseChange, Submodule.baseChange_sup, Submodule.baseChange_comap (flat) ; new for finite meets, orthogonal complements and the lift of BC_q to subobjects
needs: 050.meet-join 050.orthogonal-lift 033.lift-transport
test: Over ℤ → ℚ, 2ℤ ≤ ⟨1⟩ becomes the top. not: BC to ℚ is injective on subobjects.
from: api:050-A03 leaf:050-r03 api:050-A04 leaf:050-r04

### 050.saturation
kind: universal
statement: For R a domain with fraction field K and S ≤ M: S^sat = {x ∈ M : rx ∈ S for some r ≠ 0} = M ∩ KS for M torsion-free, with restricted form. It is the least saturated submodule containing S; S^sat/S is the torsion of M/S. For W torsion-free, S^{⊥} is saturated.
as-functor: Closure operator on the poset of submodules, natural for injective form maps with torsion-free cokernel.
why: domain: truth, over ℤ/6 the elements killed by a nonzero scalar are not closed under addition: 2, 3 are killed and 5 = 2+3 is not
origin: native
compute: Over a PID by Smith form; over Dedekind domains by pseudo-bases; over Noetherian domains by ideal quotients.
engines: Hecke: primitive_closure (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: PureLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib Submodule.torsion (the torsion of the quotient)
needs: 050.to-module-subobjects 028.submodule
test: sat(ℤ(2,4)) = ℤ(1,2). not: S^{⊥⊥} = S for unsaturated S.
from: api:050-A04 leaf:050-r04 ; spec 003 FR-012 saturation

### 050.isotropic
kind: decision
statement: A subobject S of B is totally isotropic iff its restricted form is 0, equivalently S ≤ S^{⊥R}. An element x is isotropic iff b(x,x) = 0; for symmetric b with no 2-torsion in W, S is totally isotropic iff all its elements are isotropic.
as-functor: Subfunctor of the subobject functor, stable under inverse images along injective form maps.
why: no 2-torsion: truth, over 𝔽_2 with matrix [[0,1],[1,0]] all elements are isotropic and the plane is not
origin: native
compute: Finite table on generators.
engines: none
formal: mathlib LinearMap.BilinForm.orthogonal (S ≤ S^⊥)
needs: 050.orthogonal-lift
test: ℤe in U is totally isotropic. not: U is, though generated by isotropic elements e,f.
from: api:050-A05 leaf:050-r05 m:forms:is_isotropic
