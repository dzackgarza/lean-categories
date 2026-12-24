# artin-groups: Artin groups with chosen Coxeter matrix
objects: a set S with symmetric m: S×S→{1,2,…,∞}, m(s,t)=1 iff s=t; the group A(m)=⟨S | sts⋯=tst⋯ (m(s,t) letters each), m(s,t)<∞⟩
morphisms: isomorphisms of Coxeter matrices on the parameter side; on groups all homomorphisms
kind: chosen
paired-with: 013-groups; that a group is an Artin group is existence of such data
equality: elements: decidable for spherical type (finite Coxeter group), right-angled, FC and large types; no algorithm is known for all m
forgets-to: artin-groups.to-presented-groups artin-groups.coxeter-quotient
parallel-routes: from matrices to groups by A and by W: two functors artin-groups.to-presented-groups artin-groups.coxeter-quotient

### artin-groups.to-presented-groups
kind: functor
statement: m↦(S; braid relators).
as-functor: Coxeter matrices with isomorphisms→presented groups; for inclusions S'⊆S with restricted m, A(m')→A(m) is injective (van der Lek).
why: none
origin: native
compute: finite S
engines: Sage: ArtinGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/artin.py)
formal: new
needs: presented-groups.presentation
test: |S|=1 gives ℤ. not: A(m) has torsion for spherical m.
from: cap:groups.artin-and-braid

### artin-groups.coxeter-quotient
kind: functor
statement: A(m)→W(m) adding s²=1; kernel the pure Artin group; set section W→A(m) by reduced words, w↦w̃ (Matsumoto).
as-functor: natural in m. W(m) is owned by the reflection group category.
why: reduced words for the section: it is not multiplicative (truth).
origin: native
compute: words modulo s²
engines: Sage: coxeter_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/artin.py) ; Sage: permutation (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py)
formal: new ; mathlib CoxeterSystem.lift (universal property of W(m) only)
needs: artin-groups.to-presented-groups
test: B₃→S₃. not: the section is a homomorphism.
from: cap:groups.artin-and-braid m:groups:coxeter_matrix

### artin-groups.garside-normal-form
kind: method
statement: Spherical m: Δ=lift of the longest element; x=Δ^k s_1⋯s_l with s_i simple, s_i the left gcd of Δ and the rest; the positive monoid embeds with lattice divisibility.
as-functor: chosen section of words→A(m), canonical.
why: finite W: otherwise no Δ exists (truth).
origin: native
compute: quadratic in word length for fixed m
engines: Sage: left_normal_form (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/artin.py) ; Sage: is_periodic, super_summit_set (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py)
formal: new
needs: artin-groups.to-presented-groups 012.localization 021.gcd-lcm
test: B₃: Δ=aba, Δ² central. not: Δ is central in B₃.
from: cap:groups.artin-and-braid

### artin-groups.braid-group
kind: constructor
statement: B_n=A of type A_{n−1}=mapping classes of the disc with n punctures fixing the boundary=π₁ of unordered configurations of n points in ℂ; centre ⟨Δ²⟩ for n≥3.
as-functor: n↦B_n, inclusions B_n→B_{n+1}, products B_m×B_n→B_{m+n}: braided monoidal category.
why: none
origin: native
compute: all n; words by strand crossings
engines: Sage: BraidGroup, Braid (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py)
formal: new
needs: artin-groups.to-presented-groups
test: B₂≅ℤ. not: B₃ is abelian.
from: cap:groups.artin-and-braid

### artin-groups.braid-actions
kind: method
statement: Artin action on F_n: σ_i: x_i↦x_ix_{i+1}x_i^{-1}, x_{i+1}↦x_i, faithful; permutation; Burau representation over ℤ[t^±], LKB representation (faithful); Dynnikov coordinates on ℤ^{2n−4}.
as-functor: homomorphisms B_n→Aut(F_n), S_n, GL.
why: none
origin: native
compute: all n; equality by the action on F_n
engines: Sage: burau_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/artin.py) ; Sage: LKB_matrix, strands, mirror_image, tropical_coordinates (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py)
formal: new
needs: artin-groups.braid-group 013.automorphisms-of-free-group
test: x_1x_2 is fixed for n=2. not: Burau is faithful for n=5.
from: cap:groups.artin-and-braid

### artin-groups.braid-conjugacy
kind: decision
statement: Conjugacy by super summit or ultra summit sets; roots, centralizers; reducible, periodic, pseudo-Anosov type.
as-functor: 013.is-conjugate restricted.
why: spherical type (computability).
origin: derived artin-groups.to-presented-groups 013.is-conjugate
compute: finite summit sets, possibly exponential
engines: Sage: conjugating_braid, is_conjugated, ultra_summit_set, thurston_type (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py) ; Sage: centralizer (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: artin-groups.garside-normal-form 013.is-conjugate
test: σ_1~σ_2 in B₃. not: σ_1~σ_1^{-1}.
from: cap:groups.artin-and-braid ; closures and link polynomials belong to the knots category

### artin-groups.right-angled
kind: constructor
statement: For a graph Γ: G_Γ=⟨V|[v,w] for edges {v,w}⟩; torsion-free, trace-monoid normal form over V⊔V^{-1}; for finite Γ linear over ℤ, with H^*(G_Γ)=exterior face algebra of the clique complex.
as-functor: Graphs with maps sending edges to edges or points→Grp.
why: finite Γ: only for linearity over ℤ and for the exterior face algebra
origin: native
compute: all graphs with decidable adjacency
engines: Sage: RightAngledArtinGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/raag.py) ; GAP hap: ResolutionArtinGroup (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd)
formal: new
needs: artin-groups.to-presented-groups presented-monoids.trace-normal-forms
test: no edges: free group; complete: ℤ^V. not: subgroups of G_Γ are of this form.
from: cap:groups.cactus-and-raag

### artin-groups.cactus-group
kind: constructor
statement: J_n: generators s_{pq}, 1≤p<q≤n, s²=1, disjoint intervals commute, s_{pq}s_{kl}=s_{p+q−l,p+q−k}s_{pq} for [k,l]⊆[p,q]; J_n→S_n reversing intervals; pure subgroup.
as-functor: n↦J_n; not an Artin group; owned here as a companion presentation.
why: none
origin: native
compute: normal form by embedding in a geometric representation
engines: Sage: CactusGroup, PureCactusGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/cactus_group.py)
formal: new
needs: presented-groups.presentation 013.kernel
test: J₂=ℤ/2. not: J₃ is finite.
from: cap:groups.cactus-and-raag

### artin-groups.cubic-braid
kind: constructor
statement: B_n/⟨σ_i³⟩ finite for n≤5: orders 1,3,24,648,155520; quotients of B_n for larger n with extra relations; Coxeter, Assion types.
as-functor: quotient functors of n.
why: n≤5 for finiteness (truth, Coxeter).
origin: native
compute: permutation, matrix and reflection-group realizations
engines: Sage: CubicBraidGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/cubic_braid.py)
formal: new
needs: artin-groups.braid-group presented-groups.order-and-permutation-image
test: n=3 gives SL₂(𝔽₃). not: n=6 is finite.
from: cap:groups.cubic-braid

### artin-groups.cyclic-sliding
kind: method
statement: G a spherical Artin group with Garside element Δ, x = Δ^p x_1⋯x_r in left normal form, r ≥ 1, τ(y) = Δ^{-1}yΔ. Preferred prefix 𝔭(x) = τ^{−p}(x_1) ∧ x_r^{−1}Δ (left gcd); cyclic sliding 𝔰(x) = 𝔭(x)^{−1}x𝔭(x); for r = 0 let 𝔰(x) = x. The trajectory x, 𝔰(x), 𝔰²(x), … becomes periodic. Set of sliding circuits SC(x) = {y conjugate to x : 𝔰^k(y) = y for some k ≥ 1}: finite, nonempty, contained in the super summit set; x, y are conjugate iff SC(x) = SC(y). x is rigid iff 𝔭(x) = 1. Rigidity number: largest i such that x_1,…,x_i are the first i factors of the normal form of x·τ^{−p}(x_1); it is r iff x is rigid.
as-functor: 𝔰 is a self-map of each conjugacy class over the class set, so x ↦ SC(x) factors through conjugacy classes.
why: spherical type: Δ and the finite lattice of simple elements exist only there
origin: native
compute: left gcds of simple elements; SC(x) by closing one circuit under conjugation by simple elements that stay in SC(x); the size can be exponential in the number of strands
engines: Sage: Braid.{cyclic_slidings, sliding_circuits, trajectory, rigidity} (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py) with libbraiding (https://github.com/sagemath/sage/blob/10.9/src/sage/libs/braiding.pyx)
formal: new
needs: artin-groups.garside-normal-form artin-groups.braid-conjugacy 013.is-conjugate
test: in B_3: SC(σ_1) = {σ_1,σ_2}, and σ_1 is rigid. not: SC(σ_1) is the whole conjugacy class, which is infinite.
from: m:groups:braid_cyclic_sliding
