# 013-groups: Groups
objects: monoids in which every element has a two-sided inverse
morphisms: maps preserving products; they preserve 1 and inverses
kind: both-none
paired-with: none; chosen generators form generated-groups, chosen generators and relations presented-groups, a chosen faithful action permutation-groups, a chosen polycyclic sequence polycyclic-groups
equality: elements: equality of the set, undecidable for finite presentations; morphisms: on a generating set; isomorphism: decidable for finite groups, undecidable for finite presentations; subgroups: see 040-subobjects-groups
forgets-to: 013.forget-to-monoids 013.to-inverse-semigroups 013.forget-to-sets
parallel-routes: to semigroups through monoids and through inverse semigroups: cell 013.semigroup-cell (identity components)

### 013.group
kind: constructor
statement: A set G with associative m, unit u and j with x·j(x)=1=j(x)·x; j and u are determined by m.
as-functor: object part; group objects of (Set,×).
why: none
origin: native
compute: finite tables: a nonempty finite semigroup is a group iff all rows and columns are permutations
engines: GAP: GroupByMultiplicationTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grptbl.gd) ; GAP: IsGroupAsSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semigrp.gd)
formal: mathlib GrpCat.of
needs: 012.monoid 012.is-unit
test: the units {1,3,5,7} mod 8 form a group. not: (ℕ,+) does.
from: api:013-A01 leaf:013-r01 cat:groups:Groups cat:finite_groups:FiniteGroups m:groups:Group m:groups:FiniteGroup

### 013.homomorphism
kind: constructor
statement: f: U(G)→U(H) with f(xy)=f(x)f(y); on a group given by generators a map of generators extends iff it satisfies the relations.
as-functor: morphisms; Hom_Grp(G,H)=Hom_Mag(G,H).
why: a finite presentation or finite order of the source for checking (computability).
origin: native
compute: finite source: product relations or a presentation; permutation source: Schreier relations
engines: GAP: GroupHomomorphismByImages, GroupHomomorphismByFunction (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; Sage: GroupMorphismWithGensImages (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: homomorphism (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib MonoidHom.mk'
needs: 013.group 010.is-homomorphism
test: x↦x² is a homomorphism on ℤ/6. not: on S₃.
from: api:013-A01 leaf:013-r01 api:013-A10 leaf:013-r10 m:groups:GroupMorphismWithGensImages

### 013.forget-to-monoids
kind: functor
statement: inclusion Grp→Mon; fully faithful, replete, with left adjoint 012.group-completion and right adjoint 012.units.
as-functor: creates all limits and all colimits.
why: none
origin: native
compute: all
engines: none
formal: mathlib GrpCat.hasForgetToMonCat
needs: 013.group 012.monoid
test: a monoid isomorphic to a group is a group. not: each submonoid of a group is in the image (ℕ⊂ℤ).
from: api:013-A03 leaf:013-r03

### 013.to-inverse-semigroups
kind: functor
statement: Grp→InvSemigrp, G↦(G,·) with x'=x^{-1}; the image is the inverse semigroups with exactly one idempotent.
as-functor: fully faithful and replete, since a semigroup homomorphism between groups preserves 1 and inverses; right adjoint of inverse-semigroups.group-reflection, so it creates limits.
why: none
origin: native
compute: all; the converse test is that the only idempotent is the unit
engines: GAP: IsGroupAsSemigroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/semigrp.gd)
formal: new full inclusion
needs: 013.group inverse-semigroups.inverse-semigroup
test: Hom(ℤ/2,ℤ/3) has one element in both categories. not: the partial bijections {∅,id} of a point are in the image.
from: ; Howie, chapter 5

### 013.semigroup-cell
kind: cell
statement: Grp→Mon→Semigrp and Grp→InvSemigrp→Semigrp agree with identity components.
as-functor: invertible 2-cell of functors Grp→Semigrp.
why: none
origin: derived 013.forget-to-monoids 012.forget-to-semigroups
compute: all
engines: none
formal: new CategoryTheory.Iso.refl
needs: 013.forget-to-monoids 012.forget-to-semigroups 013.to-inverse-semigroups inverse-semigroups.forget-to-semigroups
test: the group inverse equals the inverse-semigroup inverse. not: the monoid (ℤ,·) lifts to both routes.
from: ; route comparison

### 013.forget-to-sets
kind: functor
statement: U: Grp→Set; monadic, represented by (ℤ,+)=F_Grp(1), conservative.
as-functor: creates limits and filtered colimits.
why: none
origin: derived 013.forget-to-monoids 012.forget-to-sets
compute: all
engines: none
formal: mathlib GrpCat.forget_createsLimit
needs: 012.forget-to-sets
test: U(G)≅Hom(ℤ,G). not: U preserves pushouts.
from: api:013-A03 leaf:013-r03 m:groups:list m:groups:cardinality ; elements of a group are points of U(G)

### 013.inverse
kind: method
statement: j_G: U(G)→U(G), j²=id, j(xy)=j(y)j(x); j: G→G^op is an isomorphism of groups.
as-functor: natural automorphism of U; natural isomorphism id⇒op of functors on Grp.
why: none
origin: native
compute: all
engines: GAP: Inverse (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: inverse (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_element.pyx) ; SymPy: invert (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py)
formal: mathlib MulEquiv.inv'
needs: 013.group 010.opposite
test: (xy)^{-1}=y^{-1}x^{-1}. not: j is an endomorphism of S₃.
from: api:013-A03 leaf:013-r03 m:groups:inverse

### 013.zpow
kind: method
statement: x^n for n∈ℤ; the unique homomorphism ℤ→G with 1↦x; x^{m+n}=x^m x^n, (x^m)^n=x^{mn}.
as-functor: natural in G; the counit of 013.free-adjunction for one generator.
why: none
origin: derived 013.forget-to-sets 013.free-adjunction
compute: all, O(log|n|) products
engines: GAP: POW (https://github.com/gap-system/gap/blob/v4.14.0/lib/relation.gd) ; Sage: multiple (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/generic.py)
formal: mathlib zpowersHom
needs: 013.inverse 012.power 013.free-adjunction
test: in S₃, (123)^{-2}=(123). not: (xy)^{-1}=x^{-1}y^{-1} always.
from: api:013-A09 leaf:013-r09

### 013.trivial-group
kind: universal
statement: The group 1 is initial and terminal; Hom(G,H) has the trivial homomorphism.
as-functor: zero object, zero morphisms.
why: none
origin: native
compute: all
engines: GAP: TrivialGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; GAP: IsTrivial (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: is_trivial (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib GrpCat.isZero_of_subsingleton, MonoidHom.one_apply
needs: 013.group 012.limit
test: F_Grp(∅)=1. not: the empty set is a group.
from: api:013-A04 leaf:013-r04 m:groups:is_trivial

### 013.standard-groups
kind: constructor
statement: Additive ℤ and ℤ/n in multiplicative notation; Sym(X) of all bijections of a set X (functor Core(Set)→Grp); the finitary FSym(X); Aut_C(A); M^× of a monoid. ℤ/nℤ as quotient and as residue ring addition are isomorphic by 1̄↦1.
as-functor: each a functor on the stated input category with isomorphisms as morphisms, M^× on Mon.
why: finite X for listing Sym(X) (computability).
origin: native
compute: Sym(X) on X with decidable equality, by functions with inverse; FSym(X) by finite support
engines: GAP: CyclicGroup, SymmetricGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd) ; Sage: SymmetricGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup_named.py) ; Oscar: cyclic_group, symmetric_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_constructors.jl)
formal: mathlib Equiv.Perm ; Int.quotientZMultiplesNatEquivZMod
needs: 013.group 012.units 012.endomorphism-monoid
test: |Sym({1,2,3})|=6. not: ℤ/2×ℤ/2 is ℤ/4.
from: api:013-A02 leaf:013-r02 api:013-A06 leaf:013-r06

### 013.conjugation
kind: method
statement: c_g(x)=gxg^{-1}; c: G→Aut(G) is a homomorphism with kernel Z(G) and image Inn(G).
as-functor: map U(G)×U(G)→U(G), natural in G; g is a natural isomorphism f⇒c_g∘f between functors BK→BG for f: K→G.
why: none
origin: native
compute: all
engines: GAP: ConjugateGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: ConjugatorAutomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; Sage: conjugate (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib MulAut.conj
needs: 013.inverse
test: (12)(123)(12)=(132). not: right conjugation g^{-1}xg defines a left action.
from: m:groups:conjugate ; inner automorphisms

### 013.limit
kind: theorem
statement: U creates limits: G×H, ∏G_i, equalizer {x: f(x)=g(x)}⊆A, pullback {(x,y): f(x)=g(y)}, inverse limits. An equalizer is a subgroup, normal only in special cases.
as-functor: right adjoint property.
why: finite groups or generated subgroups of finite index for producing generators: F×_Q F with F free of finite rank is finitely generated only if Q is finitely presented (computability).
origin: derived 013.forget-to-monoids 012.limit
compute: finite groups; polycyclic groups; membership test in all computable cases
engines: GAP: DirectProduct, SubdirectProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; GAP: Embedding, Projection (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: direct_product (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: cartesian_product (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/sets_cat.py)
formal: mathlib GrpCat.forget_createsLimit
needs: 012.limit
test: ℤ/4×_{ℤ/2}ℤ/4 has 8 elements. not: every equalizer is normal (id and c_g on S₃ give a centralizer of order 2).
from: api:013-A05 leaf:013-r05 api:013-A11 leaf:013-r11 api:013-A13 leaf:013-r13 m:groups:direct_product cat:groups:Groups.CartesianProducts op:groups:Groups.CartesianProducts.ParentMethods.group_generators op:groups:Groups.CartesianProducts.ParentMethods.order ; order of a finite product is the product of orders by 005

### 013.kernel
kind: universal
statement: ker f={x: f(x)=1}→G, the equalizer of f and the trivial map; a homomorphism h with fh trivial factors uniquely. ker f=1 iff f injective; fibres of f are empty or cosets of ker f.
as-functor: Arr(Grp)→Grp, right adjoint to G↦(G→1); its subobject version is 039-arrows-groups.kernel.
why: finite, polycyclic or free source with finite target for generators: kernels of maps F₂×F₂→ℤ can fail to be finitely presented, kernels of nonzero maps F₂→ℤ are not finitely generated (computability).
origin: native
compute: finite groups by orbit-stabilizer or base change; finite index by Reidemeister–Schreier
engines: GAP: Kernel (https://github.com/gap-system/gap/blob/v4.14.0/lib/overload.g) ; Sage: kernel (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_morphism.py) ; SymPy: kernel (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib MonoidHom.ker
needs: 013.limit 013.trivial-group
test: ker(sign)=A₃. not: each subgroup is a kernel.
from: api:013-A04 leaf:013-r04 m:groups:kernel cap:groups.semidirect-products-and-kernels

### 013.image
kind: universal
statement: f factors as G↠f(G)↪H with G/ker f≅f(G); surjections are the regular epimorphisms, injections the monomorphisms.
as-functor: (regular epi, mono) factorization, functorial on Arr(Grp).
why: none
origin: derived 013.forget-to-monoids 010.image
compute: generators of the image are images of generators; membership as in the target
engines: GAP: Image, ImagesSource (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: image (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_morphism.py) ; SymPy: image (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py) ; Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib QuotientGroup.quotientKerEquivRange
needs: 013.kernel 010.image 013.quotient
test: im(sign_3)={±1}. not: im f is normal in H.
from: api:013-A11 leaf:013-r11 m:groups:image

### 013.quotient
kind: universal
statement: For N normal in G the set G/N with (xN)(yN)=xyN; Hom(G/N,H)≅{f: f(N)=1}. Congruences on G correspond to normal subgroups by ~↦[1].
as-functor: G/−: pairs (G,N) with f(N)⊆N' → Grp; left adjoint of H↦(H,1).
why: N normal: cosets of ⟨(12)⟩ in S₃ have no product (truth); decidable membership in N for equality (computability).
origin: derived 013.forget-to-monoids 010.quotient
compute: finite groups by coset action or pc quotient; presentations by adding relators
engines: GAP: FactorGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: NaturalHomomorphismByNormalSubgroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; Sage: quotient (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: mathlib QuotientGroup.lift
needs: 010.quotient 010.congruence
test: S₄/V₄≅S₃. not: G/N embeds in G as a subgroup for all N (ℤ/2 of ℤ).
from: api:013-A17 leaf:013-r17 m:groups:quotient m:groups:cover m:groups:natural_homomorphism

### 013.epimorphism-theorem
kind: theorem
statement: Epimorphisms of Grp are the surjective homomorphisms, monomorphisms the injective ones; Grp is balanced, regular, protomodular.
as-functor: statement on Arr(Grp).
why: none
origin: native
compute: finite or finitely generated target: image equals target
engines: GAP: IsSurjective, IsInjective (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd)
formal: mathlib GrpCat.epi_iff_surjective, GrpCat.mono_iff_injective ; new for balanced, regular and protomodular
needs: 013.image 013.amalgam
test: every epimorphism is a cokernel of its kernel. not: the same holds in Mon (ℕ→ℤ is epi).
from: ; Schreier

### 013.coproduct
kind: universal
statement: ∗G_i with reduced alternating words; injections are injective; [f_i] unique for f_i: G_i→H. For presentations the disjoint union.
as-functor: left adjoint to the diagonal; F(S⊔T)=F(S)∗F(T).
why: decidable equality with 1 in each G_i (computability).
origin: derived 013.forget-to-monoids 012.coproduct
compute: all families of computable groups; conjugacy and membership of factor subgroups reduce to the factors
engines: GAP: FreeProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; GAP: Embedding (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd)
formal: mathlib Monoid.Coprod.lift ; Monoid.CoprodI.Word
needs: 012.coproduct
test: ℤ/2∗ℤ/2 is infinite dihedral. not: G∗H=G×H.
from: api:013-A13 leaf:013-r13

### 013.amalgam
kind: universal
statement: Pushout of H↪G_i: G_1∗_H G_2. With transversals of H in G_i each element is uniquely h·t_1⋯t_n with t_k≠1 from alternating transversals; the G_i embed and G_1∩G_2=H.
as-functor: pushout in Grp of a span of monomorphisms.
why: injective H→G_i for the normal form: for H=ℤ→1 the pushout kills the image (truth); decidable membership in H and computable transversal (computability).
origin: native
compute: normal forms, equality, under the last hypothesis; other pushouts as presentations
engines: none
formal: mathlib Monoid.PushoutI.homEquiv (universal property, for any family of maps H→G_i), Monoid.PushoutI.of_injective, Monoid.PushoutI.inf_of_range_eq_base_range, Monoid.PushoutI.NormalWord.equiv (normal forms for a transversal)
needs: 013.coproduct 040.transversal
test: ℤ/4∗_{ℤ/2}ℤ/6≅SL₂(ℤ). not: a pushout of finite groups is finite.
from: ; Mathlib/GroupTheory/PushoutI.lean

### 013.hnn-extension
kind: universal
statement: For φ: A≅B between subgroups of G: G∗_φ=⟨G,t | tat^{-1}=φ(a)⟩; Britton: a word g_0t^{e_1}g_1⋯ with no pinch tat^{-1} (a∈A) or t^{-1}bt (b∈B) and n≥1 is nontrivial; G embeds.
as-functor: universal homomorphism to K with element k conjugating f|_A to fφ (a coinserter in groupoids).
why: decidable membership in A,B and computable φ, φ^{-1} for reduction (computability).
origin: native
compute: Britton reduction
engines: none
formal: mathlib HNNExtension.of_injective
needs: 013.coproduct 040.subgroup
test: BS(1,2)=⟨a,t|tat^{-1}=a²⟩ contains ℤ[1/2]. not: t has finite order.
from: ; Mathlib/GroupTheory/HNNExtension.lean

### 013.colimit
kind: universal
statement: coeq(f,g: A⇉B)=B/⟨⟨f(a)g(a)^{-1} : a∈A⟩⟩, a∈generators suffices; with coproducts gives all colimits.
as-functor: left adjoint of constant diagrams; agrees with colimits in Mon.
why: finitely generated A for finitely many relators (computability); equality in the result is undecidable in general.
origin: derived 013.forget-to-monoids 012.colimit
compute: output a presentation; a group with solved word problem when the target is finite, abelian or polycyclic
engines: GAP: NormalClosure, FactorGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Oscar: quo (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: new
needs: 013.quotient 013.coproduct 040.normal-closure
test: coeq(id,c_{(12)}: S₃→S₃)=ℤ/2. not: B/im(f g^{-1}) is a group for all pairs.
from: api:013-A15 leaf:013-r15

### 013.filtered-colimit
kind: theorem
statement: Filtered colimits are formed on underlying sets; G=colim of its finitely generated subgroups; e.g. FSym(ℕ)=⋃S_n.
as-functor: created by U.
why: none
origin: derived 013.forget-to-monoids 010.colimit
compute: elements at stages; equality is semidecidable if maps are not injective
engines: none
formal: mathlib GrpCat.FilteredColimits.colimitCoconeIsColimit, GrpCat.FilteredColimits.forget_preservesFilteredColimits ; new for G as the colimit of its finitely generated subgroups
needs: 010.colimit
test: ⋃ℤ/p^n is the Prüfer group. not: U preserves all colimits.
from: ; Mathlib/Algebra/Category/Grp/FilteredColimits.lean

### 013.free-group
kind: functor
statement: F_Grp(S): reduced words in S⊔S^{-1}; product is concatenation with free reduction; F(k) relabels and reduces.
as-functor: Set→Grp.
why: none
origin: native
compute: all S with decidable equality; reduction linear
engines: GAP: FreeGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpfree.gd) ; Sage: FreeGroup, syllables (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/free_group.py) ; SymPy: free_group (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/free_groups.py) ; Oscar: free_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/group_constructors.jl)
formal: mathlib FreeGroup
needs: 013.group 012.free-monoid
test: F(1)≅ℤ. not: F(2) has centre ≠1.
from: api:013-A10 leaf:013-r10 op:groups:Groups.free m:groups:FreeGroup m:groups:FreeGroup_class m:groups:FreeGroupElement m:groups:is_FreeGroup m:groups:syllables cap:groups.free-and-indexed

### 013.free-adjunction
kind: universal
statement: Hom_Grp(F(S),G)≅Hom_Set(S,U(G)), unit s↦s, counit evaluation of reduced words.
as-functor: F_Grp⊣U.
why: none
origin: native
compute: all
engines: GAP: GroupHomomorphismByImages (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; GAP: MappedWord (https://github.com/gap-system/gap/blob/v4.14.0/lib/word.gd)
formal: mathlib FreeGroup.lift
needs: 013.free-group
test: s↦(12),t↦(23) gives a surjection F₂→S₃. not: generators can have relations prescribed.
from: api:013-A10 leaf:013-r10 m:groups:gens m:groups:gen

### 013.free-group-element-methods
kind: method
statement: Length, cyclic reduction w=u v u^{-1} with v cyclically reduced, root and exponent (w=r^n with n maximal, w≠1), exponent sums (abelianization), leading syllable.
as-functor: length is invariant under signed permutations of S, not under Aut(F(S)).
why: w≠1 for root (truth).
origin: native
compute: linear; pattern matching for conjugacy
engines: GAP: ExponentSumWord (https://github.com/gap-system/gap/blob/v4.14.0/lib/wordass.gd) ; GAP FGA: CyclicallyReducedWord (https://github.com/gap-packages/FGA/blob/fda8ae65b8ae/lib/FreeGrps.gd) ; SymPy: is_cyclically_reduced, cyclic_reduction (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/free_groups.py)
formal: mathlib FreeGroup.IsReduced ; FreeGroup.reduceCyclically
needs: 013.free-group
test: abab=(ab)² has root ab. not: a²b² is a proper power.
from: m:groups:exponents m:groups:word_problem ; exponents of a word

### 013.fox-derivative
kind: method
statement: ∂/∂s: F(S)→ℤ[F(S)] with ∂s'/∂s=δ, ∂(uv)=∂u+u∂v; the matrix of a homomorphism F(S)→F(T); fundamental formula w-1=Σ∂w/∂s·(s-1).
as-functor: universal derivation: Ω of F(S) is the augmentation ideal, free on s-1.
why: none
origin: native
compute: all words
engines: Sage: fox_derivative (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/free_group.py) ; GAP hap: ResolutionAsphericalPresentation (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd)
formal: new
needs: 013.free-group 076.monoid-algebra
test: ∂(aba^{-1})/∂a=1-aba^{-1}. not: ∂(uv)=∂u·v+u·∂v.
from: m:groups:fox_derivative m:groups:algebra

### 013.nielsen-schreier
kind: theorem
statement: Subgroups of free groups are free; if [F(S):H]=m is finite and |S|=k then rank H=1+m(k-1). Finitely generated subgroups are given by Stallings graphs.
as-functor: functor from finitely generated subgroups of F(S) to pointed folded S-graphs, an equivalence of posets.
why: finitely generated H for a finite graph: [F₂,F₂] has infinite rank (truth).
origin: native
compute: folding; membership, intersection, index, basis, generic expression
engines: GAP FGA: FreeGeneratorsOfGroup, RankOfFreeGroup (https://github.com/gap-packages/FGA/blob/fda8ae65b8ae/lib/FreeGrps.gd)
formal: mathlib Subgroup.isFreeGroupOfIsFreeGroup
needs: 013.free-group 040.subgroup
test: index 2 in F₂ gives rank 3. not: rank H≤rank F.
from: m:groups:rank ; Mathlib/GroupTheory/FreeGroup/NielsenSchreier.lean

### 013.automorphisms-of-free-group
kind: theorem
statement: For finite S, Aut(F(S)) is generated by the Nielsen moves (permute, invert, s↦st); Whitehead's algorithm decides whether two words are in one orbit; F(S) is Hopfian.
as-functor: description of Aut at F(S).
why: finite S: F(ℕ) is not Hopfian (truth).
origin: native
compute: finite S
engines: GAP FGA: AutomorphismGroup (https://github.com/gap-packages/FGA/blob/fda8ae65b8ae/lib/AutGrp.gi)
formal: new
needs: 013.free-group 024.automorphism-group
test: (a,b)↦(ab,b) is an automorphism. not: (a,b)↦(a²,b) is.
from: ; Magnus, Karrass, Solitar

### 013.abelianization
kind: functor
statement: G^ab=G/[G,G] with q_G: G→G^ab; f^ab q_G=q_H f; each map to an abelian group factors uniquely.
as-functor: left adjoint of 088.forget-to-groups; preserves colimits.
why: finitely generated for a decomposition (computability).
origin: native
compute: presentation: relation matrix; finite groups: derived subgroup
engines: GAP: AbelianInvariants (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; GAP: MaximalAbelianQuotient (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: abelianization_map, abelian_invariants (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: abelian_invariants (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: maximal_abelian_quotient (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl)
formal: mathlib Group.Abelianization.lift
needs: 013.quotient 040.derived-subgroup
test: S_n^ab=ℤ/2 for n≥2. not: (−)^ab preserves injections (A₃→S₃).
from: api:013-A14 leaf:013-r14 m:groups:abelianization_map m:groups:abelianization_to_algebra m:groups:abelian_invariants

### 013.commutator
kind: method
statement: [x,y]=xyx^{-1}y^{-1}; [x,y]=1 iff xy=yx; iterated commutators and Hall–Witt identity. GAP uses x^{-1}y^{-1}xy=[x^{-1},y^{-1}].
as-functor: natural map U×U⇒U.
why: none
origin: native
compute: all
engines: GAP: Comm (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; GAP: LeftNormedComm (https://github.com/gap-system/gap/blob/v4.14.0/lib/nilpquot.gi) ; Sage: commutator (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib commutatorElement
needs: 013.inverse
test: [(12),(13)] is a 3-cycle. not: products of commutators are commutators in all groups.
from: m:groups:commutator

### 013.conjugacy-classes
kind: functor
statement: Cl(G)=U(G)/conjugation, the orbit set; G→Cl(G); f induces Cl(f). Class of x ↔ G/C_G(x).
as-functor: Grp→Set, equal to isomorphism classes of functors Bℤ→BG.
why: finite G for listing (computability).
origin: native
compute: finite: random search with centralizers, by lifting through the radical; free groups by cyclic words
engines: GAP: ConjugacyClasses (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; GAP: ConjugacyClass (https://github.com/gap-system/gap/blob/v4.14.0/lib/clas.gd) ; GAP: Representative (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: conjugacy_classes, conjugacy_classes_representatives (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: conjugacy_classes (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; SymPy: conjugacy_classes (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib ConjClasses.map
needs: 013.conjugation 074.orbits
test: |Cl(S₄)|=5. not: Cl(G) is a group.
from: op:groups:Groups.ParentMethods.conjugacy_class op:groups:Groups.ElementMethods.conjugacy_class op:finite_groups:FiniteGroups.ParentMethods.conjugacy_classes op:finite_groups:FiniteGroups.ParentMethods.conjugacy_classes_representatives m:groups:conjugacy_class m:groups:conjugacy_classes m:groups:conjugacy_classes_representatives m:groups:conjugacy_classes_iterator cap:groups.conjugacy-and-class-functions

### 013.is-conjugate
kind: decision
statement: x~y iff ∃g gxg^{-1}=y; the set of such g is empty or a coset of C_G(x); likewise for tuples and subgroups.
as-functor: fibre of 013.conjugacy-classes; the transporter 074.transporter for conjugation.
why: finite, polycyclic, free, braid groups for decision; undecidable for finite presentations even with solvable word problem (computability).
origin: native
compute: partition backtrack; cyclic words; summit sets
engines: GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd) ; GAP: IsConjugate (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: are_conjugate, representative_action (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: is_conjugate (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/libgap_wrapper.pyx)
formal: mathlib isConj_iff
needs: 013.conjugacy-classes 074.transporter
test: (12)(34)~(13)(24) in A₄. not: (123)~(132) in A₄.
from: m:groups:are_conjugate m:groups:representative_action

### 013.element-order
kind: method
statement: o(x)=|⟨x⟩|; conjugation invariant; the map ℤ→G factors through ℤ/o(x)≅⟨x⟩.
as-functor: 012.order restricted.
why: a bound for o(x): the order problem is undecidable for finite presentations (computability).
origin: derived 013.forget-to-monoids 012.order
compute: finite; matrices over number fields by eigenvalue bounds; polycyclic
engines: GAP: Order (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; Sage: order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: order (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib isOfFinOrder_iff_pow_eq_one
needs: 012.order
test: o((12)(345))=6. not: elements of finite order form a subgroup in each group.
from: m:groups:order

### 013.exponent
kind: method
statement: exp(G)=least n>0 with x^n=1 for all x, or 0; for finite G it divides |G| and has the same primes.
as-functor: invariant; exp of a subgroup or quotient divides exp(G) when nonzero.
why: finite G or a presentation class for computation (computability).
origin: native
compute: lcm of orders of class representatives
engines: GAP: Exponent (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Sage: exponent (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: exponent (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Monoid.exponent
needs: 013.element-order
test: exp(S₃)=6. not: S₃ has an element of order exp(S₃).
from: m:groups:exponent

### 013.torsion
kind: method
statement: Tors(G)={x: o(x)<∞}; torsion group: Tors=G; torsion-free: Tors=1. For nilpotent G it is a subgroup.
as-functor: functor Grp→Set_*; subgroup-valued on nilpotent groups.
why: nilpotent for the subgroup property: infinite dihedral group (truth).
origin: native
compute: polycyclic nilpotent groups; free groups: trivial
engines: GAP polycyclic: TorsionSubgroup, IsTorsionFree (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/pcpgrp/torsion.gd)
formal: mathlib IsMulTorsion, IsMulTorsionFree, CommGroup.torsion ; new for the subgroup of torsion elements of a nilpotent group
needs: 013.element-order
test: products of torsion groups of bounded exponent are torsion. not: Tors(ℤ/2∗ℤ/2) is a subgroup.
from: ; Mathlib/GroupTheory/Torsion.lean

### 013.is-abelian
kind: decision
statement: xy=yx for all x,y; enough on generators; iff [G,G]=1 iff Z(G)=G.
as-functor: image of 088.forget-to-groups.
why: generators with decidable equality; undecidable for finite presentations (computability).
origin: derived 013.forget-to-monoids 010.is-commutative
compute: finitely generated with solvable word problem
engines: GAP: IsAbelian (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Sage: is_abelian, is_commutative (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_abelian (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/GModule.jl) ; SymPy: is_abelian (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib IsMulCommutative
needs: 010.is-commutative 013.commutator
test: groups of order p² are abelian. not: a group with abelian proper subgroups is abelian (S₃).
from: api:013-A08 leaf:013-r08 m:groups:is_abelian m:groups:is_commutative ; commutativity decision

### 013.is-cyclic
kind: decision
statement: G=⟨x⟩ for some x; then G≅ℤ or ℤ/n. Finite G is cyclic iff exp(G)=|G| and G abelian.
as-functor: full subcategory closed under subgroups and quotients.
why: finite or abelian with invariants (computability).
origin: native
compute: finite; finitely generated abelian
engines: GAP: IsCyclic (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Sage: is_cyclic (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: is_cyclic (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib IsCyclic
needs: 013.zpow 013.exponent
test: ℤ/2×ℤ/3 is cyclic. not: a group with all proper subgroups cyclic is cyclic.
from: m:groups:is_cyclic

### 013.order
kind: method
statement: |G|, the cardinal of U(G).
as-functor: composite Core(Grp)→Core(Set)→cardinals.
why: finiteness undecidable for finite presentations (computability).
origin: derived 013.forget-to-sets 002.cardinality
compute: stabilizer chain; pc relative orders; coset enumeration
engines: GAP: Size (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP: Order (https://github.com/gap-system/gap/blob/v4.14.0/lib/arith.gd) ; GAP: IsFinite (https://github.com/gap-system/gap/blob/v4.14.0/lib/clas.gd) ; Sage: order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/affine_gps/affine_group.py) ; Sage: is_finite (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/cubic_braid.py) ; SymPy: order (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: order (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/GaloisCohomology.jl) ; Oscar: is_finite (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Brueckner.jl)
formal: mathlib Nat.card
needs: 013.forget-to-sets 002.cardinality 005.cardinality
test: |S₅|=120. not: infinite groups have |G|=0 as a cardinal.
from: api:013-A08 leaf:013-r08 m:groups:is_finite op:finite_groups:FiniteGroups.ParentMethods.cardinality

### 013.is-simple
kind: decision
statement: G≠1 and the only normal subgroups are 1 and G; iff nontrivial homomorphisms out of G are injective and G≠1.
as-functor: property of objects.
why: finite G for decision (computability).
origin: native
compute: finite: order and composition factors; normal closures of class representatives
engines: GAP: IsSimpleGroup, IsAlmostSimpleGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: IsomorphismTypeInfoFiniteSimpleGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ctbl.gd) ; Sage: is_simple (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_simple (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib IsSimpleGroup
needs: 040.normal-subgroup
test: A₅ is simple. not: A₄ is.
from: m:groups:is_simple m:groups:isomorphism_type_info_simple_group

### 013.is-perfect
kind: decision
statement: [G,G]=G, iff G^ab=1, iff no nontrivial map to an abelian group.
as-functor: coreflective full subcategory, coreflector the perfect radical.
why: finitely presented suffices for decision: G^ab is computed from the relation matrix (computability).
origin: native
compute: finitely presented and finite
engines: GAP: IsPerfectGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_perfect (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_perfect (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Group.IsPerfect, Group.subsingleton_abelianization_iff_isPerfect ; new for the perfect radical and the coreflection
needs: 013.abelianization
test: SL₂(𝔽₅) is perfect. not: perfect groups are simple.
from: m:groups:is_perfect

### 013.is-solvable
kind: decision
statement: The derived series reaches 1; closed under subgroups, quotients, extensions; derived length is the number of steps.
as-functor: Serre-type class (closed under extensions).
why: finite, polycyclic or linear over ℚ given by generators for decision (computability).
origin: native
compute: finite: composition factors of prime order
engines: GAP: IsSolvableGroup, DerivedLength (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_solvable (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: is_solvable (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: is_solvable (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Group.IsSolvable
needs: 040.derived-series
test: S₄ has derived length 3. not: A₅ is solvable.
from: m:groups:is_solvable

### 013.is-nilpotent
kind: decision
statement: The lower central series reaches 1, iff the upper reaches G; same length c. Closed under subgroups, quotients, finite products; central extensions.
as-functor: full subcategory.
why: finite G for the criterion G=∏G_p over its Sylow subgroups: the direct sum over n of 2-groups of class n is a 2-group and is not nilpotent (truth); finite or polycyclic for decision (computability).
origin: native
compute: finite; polycyclic; nilpotent quotients of presentations
engines: GAP: IsNilpotentGroup, NilpotencyClassOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_nilpotent (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: is_nilpotent (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib Group.IsNilpotent, Subgroup.nilpotent_iff_lowerCentralSeries, Subgroup.lowerCentralSeries_length_eq_nilpotencyClass, Subgroup.isNilpotent, Group.nilpotent_quotient_of_nilpotent, Group.isNilpotent_prod, Subgroup.isNilpotent_of_ker_le_center
needs: 040.lower-central-series 040.upper-central-series
test: D₈ has class 2. not: extensions of nilpotent groups are nilpotent (S₃).
from: m:groups:is_nilpotent

### 013.is-supersolvable
kind: decision
statement: A finite series of subgroups normal in G with cyclic factors.
as-functor: full subcategory closed under subgroups, quotients, finite products.
why: finite or polycyclic for decision (computability).
origin: native
compute: finite: all chief factors have prime order
engines: GAP: IsSupersolvableGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_supersolvable (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: 013.is-solvable 040.normal-subgroup
test: S₃ is supersolvable. not: A₄ is.
from: m:groups:is_supersolvable

### 013.is-polycyclic
kind: decision
statement: A finite subnormal series with cyclic factors; equivalently solvable with all subgroups finitely generated.
as-functor: full subcategory closed under subgroups, quotients, extensions; image of polycyclic-groups.forget-to-groups.
why: finite G for decision: equal to solvable (computability).
origin: native
compute: finite groups; subgroups of a group with chosen polycyclic sequence
engines: GAP: IsPolycyclicGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: is_polycyclic (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: new
needs: 013.is-solvable
test: the Heisenberg group over ℤ is polycyclic. not: ℤ/2≀ℤ is.
from: m:groups:is_polycyclic

### 013.residually-finite
kind: decision
statement: For each x≠1 a homomorphism to a finite group with f(x)≠1; iff G embeds in its profinite completion.
as-functor: full subcategory closed under subgroups, products, coproducts.
why: finitely presented and residually finite gives a decidable word problem (computability).
origin: native
compute: free, polycyclic, finitely generated linear groups in characteristic 0 are; no decision for presentations
engines: none
formal: mathlib Group.ResiduallyFinite, Group.residuallyFinite_of_forall_exists_finite_monoidHom, ProfiniteGrp.ProfiniteCompletion.etaFn_injective_iff_residuallyFinite, Group.instResiduallyFiniteSubtypeMemSubgroup, Group.instResiduallyFiniteProd (binary products) ; new for infinite products and coproducts
needs: 013.quotient 013.order
test: free groups are. not: BS(2,3) is.
from: ; Malcev

### 013.hom-set
kind: method
statement: Hom(G,H) with evaluation, pre- and postcomposition; H acts by conjugation, and Hom(G,H)/H=isomorphism classes of functors BG→BH. For G=⟨X|R⟩ it is the set of solutions of R in H^X.
as-functor: Grp^op×Grp→Set.
why: G finitely generated and H finite for listing (computability).
origin: native
compute: that case, up to conjugacy by backtracking on class representatives
engines: GAP: AllHomomorphismClasses, AllHomomorphisms (https://github.com/gap-system/gap/blob/v4.14.0/lib/teaching.g) ; GAP: GQuotients, IsomorphicSubgroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd) ; Sage: epimorphisms (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/braid.py)
formal: mathlib MonoidHom.comp
needs: 013.homomorphism 010.hom-set 001.hom-set
test: |Hom(ℤ²,S₃)|=18. not: Hom(G,H) is a group by pointwise product for all H.
from: api:013-A12 leaf:013-r12 m:groups:epimorphisms

### 013.isomorphism
kind: method
statement: Iso(G,H), an Aut(H)-Aut(G)-bitorsor or empty; is-isomorphic decides nonemptiness.
as-functor: Core(Grp)^op×Core(Grp)→Set.
why: finite, finitely generated abelian or polycyclic; undecidable for finite presentations (Adian–Rabin) (computability).
origin: native
compute: finite: invariants then search on generators; p-groups by standard presentation
engines: GAP: IsomorphismGroups (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd) ; Sage: is_isomorphic, isomorphism_to (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: is_isomorphic (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl) ; SymPy: group_isomorphism (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py)
formal: mathlib MulEquiv
needs: 013.hom-set 010.is-isomorphic
test: S₃≅GL₂(𝔽₂). not: D₈≅Q₈.
from: api:013-A07 leaf:013-r07 m:groups:is_isomorphic m:groups:isomorphism_to

### 013.cayley-theorem
kind: theorem
statement: λ: G→Sym(U(G)), λ_g(x)=gx is an injective homomorphism; image commutes with the right regular image, and each is the centralizer of the other.
as-functor: faithful action on U(G), for isomorphisms of G natural.
why: finite G for a finite degree (truth).
origin: native
compute: finite
engines: GAP: RegularActionHomomorphism (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd)
formal: mathlib Equiv.Perm.subgroupOfMulAction (every faithful action; for G on itself the left regular one) ; new for the right regular image as the centralizer
needs: 013.standard-groups 074.regular-action
test: Q₈ embeds in S₈. not: |G| is the least degree for all G.
from: m:groups:as_permutation_group m:groups:as_permutation m:groups:permutation_group

### 013.group-from-smaller-data
kind: constructor
statement: A semigroup with a left unit e and x' with x'x=e for each x is a group. A nonempty set with x/y satisfying x/x=y/y, x/(y/y)=x, (x/x)/(y/z)=z/y, (x/z)/(y/z)=x/y is a group with xy=x/((y/y)/y).
as-functor: isomorphism of categories of algebras.
why: none
origin: native
compute: verification of finite tables
engines: none
formal: mathlib Group.ofLeftAxioms (left unit and left inverses) ; new for the axioms in terms of division
needs: 013.group quasigroups.associative-is-group
test: ex=x and x'x=e suffice. not: a left unit and right inverses suffice.
from: ; Mathlib/Algebra/Group/MinimalAxioms.lean

### 013.classifying-space-invariants
kind: comparison
statement: H_n(G;ℤ)=H_n(BG): H_1=G^ab, H_2=Schur multiplier M(G); for G=F/R, H_2=(R∩[F,F])/[F,R] (Hopf). Module coefficients are owned by 084-group-modules.
as-functor: Grp→Ab, homotopy invariant: conjugations act trivially.
why: finite G or a finite-type resolution (computability).
origin: native
compute: finite: resolutions by contracting homotopy, p-parts from Sylow; polycyclic and nilpotent
engines: GAP: AbelianInvariantsMultiplier, SchurCover (https://github.com/gap-system/gap/blob/v4.14.0/lib/schur.gd) ; GAP hap: GroupHomology, ResolutionFiniteGroup, PrimePartDerivedFunctor (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd) ; Sage: homology, cohomology, homology_part, cohomology_part, poincare_series (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib groupHomology.H1AddEquivOfIsTrivial (H_1) ; new for Hopf's formula and the comparison with BG
needs: 012.nerve 013.abelianization
test: H_2((ℤ/2)²)=ℤ/2. not: H_2(G)=0 for every finite group.
from: m:groups:cohomology m:groups:cohomology_part m:groups:homology m:groups:homology_part m:groups:poincare_series

### 013.schur-cover
kind: method
statement: A stem extension 1→M(G)→E→G→1 (kernel central and in [E,E]) with kernel M(G); exists for each G, unique up to isoclinism, unique for perfect G (universal central extension).
as-functor: functorial on perfect groups only.
why: perfect for universality: (ℤ/2)² has covers D₈ and Q₈ (truth); finite for computation (computability).
origin: native
compute: finite; from a presentation
engines: GAP: SchurCover, EpimorphismSchurCover (https://github.com/gap-system/gap/blob/v4.14.0/lib/schur.gd)
formal: new
needs: 013.classifying-space-invariants 040.center
test: SL₂(𝔽₅) covers A₅. not: A₅×ℤ/2→A₅ is a Schur cover (it is not a stem extension).
from: ; Karpilovsky

### 013.wreath-product
kind: constructor
statement: For H acting on a set X: G≀_X H=G^{(X)}⋊H (finite support) or G^X⋊H; acts on Y×X (imprimitive) and Y^X (product action) when G acts on Y.
as-functor: functor in G; in (H,X) for isomorphisms of X.
why: finite X makes the two versions equal (truth).
origin: native
compute: finite; lamplighter by pairs of finitely supported function and h
engines: GAP: WreathProduct, WreathProductProductAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; GAP: KernelOfMultiplicativeGeneralMapping (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapphomo.gd) ; Oscar: wreath_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/directproducts.jl)
formal: mathlib RegularWreathProduct (H acting on itself, all functions H→G), RegularWreathProduct.instMulActionProd (its imprimitive action), SemidirectProduct ; new for H acting on a set X, finite support and the product action
needs: operator-groups.semidirect 001.finitely-supported-functions
test: |ℤ/2≀ℤ/3|=24. not: G≀H is abelian for abelian G,H≠1.
from: op:groups:Groups.example ; Kaloujnine–Krasner embedding of extensions

### 013.delooping
kind: comparison
statement: BG has objects one point and arrows G; Grp→Groupoids is fully faithful onto the groupoids with one object; every connected groupoid with a chosen object x is equivalent to B(Aut(x)). G-objects in a category C are functors BG→C.
as-functor: 012.delooping restricted to groups; its natural transformations are conjugations.
why: none
origin: derived 013.forget-to-monoids 012.delooping
compute: all
engines: none
formal: mathlib CategoryTheory.SingleObj.groupoid, CategoryTheory.SingleObj.mapHom ; new for the statement on connected groupoids
needs: 012.delooping
test: Fun(BG,Set) is 074. not: an equivalence BG≃BH gives G=H.
from: ; Mathlib/CategoryTheory/SingleObj.lean
