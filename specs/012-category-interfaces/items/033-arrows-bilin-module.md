# 033-arrows-bilin-module: Arrows of fixed-value bilinear forms
objects: form maps f: B → C in BilinModule(R,W)
morphisms: commuting squares (a,b) of form maps with g∘a = b∘f
kind: both-none
paired-with: none
equality: of squares componentwise; of arrows as linear maps between equal objects; isomorphism of arrows is a pair of isometries; decidable as in 032
forgets-to: 033.source 033.target 033.to-module-arrows 033.to-variable-value-arrows
parallel-routes: to-module-arrows against to-variable-value-arrows followed by carriers: cell 033.carrier-comparison (identity components)


### 033.arrow
kind: constructor
statement: For a form map f: B → C the object f of Arr(BilinModule(R,W)); a morphism f → g is a pair (a,b) of form maps with g a = b f.
as-functor: Functor category BilinModule(R,W)^{0→1}.
why: none
origin: native
compute: Check one equation of linear maps on generators.
engines: none
formal: mathlib CategoryTheory.Arrow
needs: 032.hom
test: Every f has the morphism (id_B,f): id_B → f. not: every pair of linear maps making the square commute is a morphism.
from: api:033-A01 leaf:033-r01 api:033-A07 leaf:033-r07

### 033.source
kind: functor
statement: Source and target functors Arr(C) → C and the identity-arrow functor C → Arr(C), id left adjoint of source and right adjoint of target: target ⊣ id ⊣ source.
as-functor: Evaluation of the functor category at 0 and 1, for C = BilinModule(R,W).
why: none
origin: native
compute: Projection.
engines: none
formal: mathlib CategoryTheory.Arrow.leftFunc ; new for the identity-arrow functor and the two adjunctions
needs: 033.arrow
test: source(⟨1⟩ → ⟨1,1⟩) = ⟨1⟩. not: source ⊣ id.
from: api:033-A01 leaf:033-r01

### 033.target
kind: functor
statement: The functor Arr(C) → C, f ↦ codomain, (a,b) ↦ b, for C = BilinModule(R,W); target ⊣ id.
as-functor: Evaluation at 1.
why: none
origin: native
compute: Projection.
engines: none
formal: mathlib CategoryTheory.Arrow.rightFunc ; new for the adjunction
needs: 033.arrow
test: target(⟨1⟩ → ⟨1,1⟩) = ⟨1,1⟩. not: target preserves binary products of arrows (they do not exist in general).
from: api:033-A01 leaf:033-r01

### 033.to-module-arrows
kind: functor
statement: Arr(U): Arr(BilinModule(R,W)) → Arr(Mod_R), applying 032.forget to objects and squares; faithful.
as-functor: Arr is a 2-functor Cat → Cat; this is Arr(032.forget).
why: none
origin: derived 032.forget 033.arrow
compute: Projection.
engines: none
formal: mathlib CategoryTheory.Functor.mapArrow
needs: 032.forget 033.arrow
test: It sends ⟨1⟩ → ⟨1,1⟩ to e_1: ℤ → ℤ². not: it is full.
from: api:033-A02 leaf:033-r02

### 033.to-variable-value-arrows
kind: functor
statement: Arr(FV): Arr(BilinModule(R,W)) → Arr(BilWForm(R)), f ↦ (f,id_W).
as-functor: Arr applied to 032.fixed-value.
why: none
origin: derived 032.fixed-value 033.arrow
compute: Relabelling.
engines: none
formal: mathlib CategoryTheory.Functor.mapArrow
needs: 032.fixed-value 033.arrow
test: The image of ⟨1⟩ → ⟨1,1⟩ has value component id_ℤ. not: its essential image is all arrows with invertible carrier.
from: api:033-A02 leaf:033-r02

### 033.carrier-comparison
kind: cell
statement: Arr(Carrier)∘Arr(FV) = Arr(U), with identity components on source and target modules.
as-functor: Arr applied to the 2-cell 032.forget-carrier.
why: none
origin: derived 032.forget-carrier 033.arrow
compute: Identity.
engines: none
formal: mathlib CategoryTheory.Functor.mapArrowFunctor (applied to the comparison 032.forget-carrier)
needs: 032.forget-carrier 033.to-module-arrows 033.to-variable-value-arrows
test: On id_⟨1⟩ both routes give id_ℤ. not: Arr(Value)∘Arr(FV) gives the same functor.
from: api:033-A02 leaf:033-r02

### 033.lift-mono
kind: universal
statement: For U = 032.forget, B and a mono i: K → U(B) in Mod_R: the data B' = (K,i^*b), j: B' → B, s: U(B') → K, t: K → U(B') with st = id, ts = id, U(j) = i s. For Y, g: U(Y) → K, f: Y → B with U(f) = i g there is a unique h: Y → B' with s U(h) = g, j h = f.
as-functor: Functor from pairs (B, subobject of U(B)) to Arr(BilinModule(R,W)); cartesian lift of the discrete fibration U.
why: none
origin: native
compute: Restriction of a form.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.Kernels.forgetMonoLift, CasCatalogue.MonoLift.factor_hom, CasCatalogue.MonoLift.factor_map, CasCatalogue.MonoLift.factor_unique
needs: 032.restriction 028.submodule
test: For 2ℤ ≤ ℤ with form xy the lift is ⟨4⟩ on the generator 2. not: h exists for f with image not in K.
from: api:033-A03 leaf:033-r03

### 033.kernel-lift
kind: universal
statement: For a linear map f: U(B) → N the lift of ker f ↪ U(B): (ker f, b restricted). For a form map f: B → C the restricted form on ker f is 0.
as-functor: Composite of the kernel functor on Arr(Mod_R) with 033.lift-mono.
why: none
origin: derived 033.lift-mono 025.kernel
compute: Kernel, then restriction.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.ModuleKernelRestriction.ordinaryKernelRestriction, CasCatalogue.Modules.Bilinear.Valued.ModuleKernelRestriction.ordinaryKernelInclusion (any linear map), CasCatalogue.Modules.Bilinear.Valued.Kernels.formedKernel, CasCatalogue.Modules.Bilinear.Valued.Kernels.formedKernelInclusion (a form map) ; new for the vanishing of the form on the kernel of a form map
needs: 033.lift-mono 025.kernel
test: For x_1+x_2: ℤ² → ℤ and dot, the lift is ⟨2⟩. not: this lift has zero form.
from: api:033-A04 leaf:033-r04

### 033.image-factorization
kind: universal
statement: A form map f: B → C factors as B ↠ B/ker f ≅ im f ↪ C, where im f has the restricted form of C and B/ker f the descended form; the comparison is an isometry. The factorization is orthogonal: (surjective, injective) form maps.
as-functor: Functor Arr(BilinModule(R,W)) → composable pairs, created by U.
why: none
origin: native
compute: Image and kernel of a linear map; any R with solvable linear systems.
engines: none
formal: new (image factorization in Mod_R and 032.quotient-descent)
needs: 032.quotient-descent 032.restriction 025.image
test: diag(1,0) → ⟨1⟩ by x_1 has image ⟨1⟩. not: im f carries more than one form making both factors form maps.
from: api:033-A05 leaf:033-r05 api:033-A11 leaf:033-r11

### 033.change-functors
kind: functor
statement: Arr(CV_α) and Arr(BC_q): Arr(BilinModule(R,W)) → Arr(BilinModule(R,W')), respectively → Arr(BilinModule(S,S⊗W)), on arrows and squares.
as-functor: Arr applied to 032.change-value and 032.base-change.
why: none
origin: derived 032.change-value 032.base-change 033.arrow
compute: Componentwise.
engines: none
formal: mathlib CategoryTheory.Functor.mapArrow
needs: 032.change-value 032.base-change 033.arrow
test: ⟨1⟩ → ⟨1,1⟩ over ℤ becomes ⟨1⟩ → ⟨1,1⟩ over 𝔽_3. not: Arr(BC_q) preserves monos for all q: 2: ⟨4⟩ → ⟨1⟩ becomes 0 over 𝔽_2.
from: api:033-A06 leaf:033-r06 api:033-A07 leaf:033-r07

### 033.lift-change-value
kind: universal
statement: For F = CV_α, B and a mono i: K → F(B): B' = 032.pulled-back(α,B,i), j: B' → B, s: F(B') → K, t inverse, F(j) = i s; for f: Y → B, g: F(Y) → K with F(f) = i g the unique h with j h = f, s F(h) = g.
as-functor: Cartesian lift along CV_α, functorial in (B,i).
why: none
origin: derived 032.pulled-back 033.arrow
compute: Restriction.
engines: none
formal: lean-categories CasCatalogue.Modules.Bilinear.Valued.ChangeValueLifts.pulledBack
needs: 032.pulled-back 033.lift-mono
test: For α: ℤ → ℤ/2, B = ⟨1⟩, K = 2ℤ with zero form, B' = ⟨4⟩. not: j is an isometry.
from: api:033-A08 leaf:033-r08

### 033.lift-composition
kind: cell
statement: For U: C → D, V: D → E with lifts, the lift of i: K ↪ VU(X) along VU is the lift k of the lift j of i; the comparison is s∘V(a): VU(X') → K, the inverse is V(b)∘t, and mediators compose. It agrees with the direct lift along VU by a unique isomorphism over X.
as-functor: Invertible 2-cell between the two lift functors for composite discrete fibrations.
why: none
origin: native
compute: Composition of the two comparison maps.
engines: none
formal: lean-categories CasCatalogue.MonoLift.comp, CasCatalogue.MonoLift.computation_comp_forward, CasCatalogue.MonoLift.computation_comp_backward, CasCatalogue.MonoLift.factor_comp ; new for the comparison with a direct lift along VU
needs: 033.lift-mono 033.lift-change-value
test: For CV_α followed by U the two lifts of 2ℤ ≤ ⟨1⟩ are equal to ⟨4⟩. not: the comparison is an identity for arbitrary chosen lifts.
from: api:033-A09 leaf:033-r09 api:033-A07 leaf:033-r07

### 033.lift-transport
kind: comparison
statement: For a mono i: K ↪ U(B): CV_α of the lift is the lift in CV_α(B) (equality). For q: R → S flat, BC_q of the lift is the lift of S⊗i; for general q the map S⊗K → S⊗U(B) need not be injective and only the pulled-back form on S⊗K is defined.
as-functor: Natural transformations of lift functors, invertible in the stated cases.
why: flat: truth, i = 2: ℤ → ℤ and q: ℤ → 𝔽_2 gives S⊗i = 0
origin: native
compute: Compare restricted tables.
engines: none
formal: new (flat base change of monomorphisms)
needs: 033.lift-mono 033.change-functors 031.radical-base-change
test: For ℤ → ℚ and 2ℤ ≤ ⟨1⟩ the lift becomes ⟨4⟩ ≅ ⟨1⟩ over ℚ. not: it holds as a statement about submodules over 𝔽_2.
from: api:033-A10 leaf:033-r10
