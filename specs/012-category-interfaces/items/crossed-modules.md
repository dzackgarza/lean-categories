# crossed-modules: Crossed modules of groups
objects: a homomorphism ∂: M→P and an action of P on the group M with ∂(^pm)=p∂(m)p^{-1} and ^{∂(m)}m'=mm'm^{-1}
morphisms: pairs (μ,ρ) with ∂'μ=ρ∂ and μ(^pm)=^{ρ(p)}μ(m)
kind: chosen
paired-with: none
equality: components; weak equivalence (isomorphism on π₁,π₂) is a further notion
forgets-to: crossed-modules.to-arrows crossed-modules.to-operator-groups
parallel-routes: to Grp by M, through crossed-modules.to-arrows and through crossed-modules.to-operator-groups: cell crossed-modules.to-operator-groups (identity components); to Grp by M and by P: two functors, joined by the non-invertible transformation ∂.

### crossed-modules.crossed-module
kind: constructor
statement: (∂: M→P, action). Examples N⊲P; P-module with ∂=0; G→Aut(G); central extensions.
as-functor: object part.
why: none
origin: native
compute: both laws on generators
engines: GAP xmod: XModByBoundaryAndAction, XModByNormalSubgroup, XModByAutomorphismGroup, XModByCentralExtension (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2obj.gd) ; GAP hap: CrossedModuleByNormalSubgroup (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/SimplicialGroups/hapbar.gd)
formal: lean-categories LeanCategories/Homological/CrossedModule.lean (the structure: boundary, action, both Peiffer identities) ; new for the examples and morphisms
needs: operator-groups.a-group 039.arrow
test: V₄→S₄. not: S₃→1 (M must be abelian).
from: ; Whitehead 1949

### crossed-modules.to-arrows
kind: functor
statement: forget the action.
as-functor: XMod→Arr(Grp).
why: none
origin: native
compute: all
engines: none
formal: new
needs: crossed-modules.crossed-module 039.arrow
test: ∂ has normal image. not: ∂ determines the action.
from: ; underlying arrow

### crossed-modules.to-operator-groups
kind: functor
statement: (∂:M→P)↦(P, M as a P-group); (μ,ρ)↦(ρ,μ), μ equivariant along ρ. For fixed P a functor from crossed P-modules to P-groups.
as-functor: XMod→total category of groups with operators (pairs (P,M)); faithful, not full: morphisms must also commute with ∂.
why: none
origin: native
compute: forget ∂
engines: GAP xmod: XModAction (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2obj.gd)
formal: new
needs: crossed-modules.crossed-module operator-groups.a-group
test: N⊴G ↦ N with conjugation by G. not: the P-group M determines ∂ (M abelian with trivial action, P abelian: every homomorphism is allowed).
from: ; Brown–Higgins–Sivera, Nonabelian algebraic topology 2.2

### crossed-modules.homotopy-groups
kind: functor
statement: π₁=P/∂M, π₂=ker ∂, an abelian group with π₁-action, central in M; invariant in H^3(π₁,π₂).
as-functor: XMod→pairs (group, module); equivalences classify homotopy 2-types.
why: none
origin: native
compute: finite
engines: GAP xmod: KernelCokernelXMod (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2obj.gd)
formal: lean-categories LeanCategories/Homological/CrossedModuleEquivalence.lean:33 (four-term extension bundled with a crossed module), LeanCategories/Homological/FourTermCrossedExtension.lean:220 (three-cochain of such an extension) ; new for the functors and the class in H^3 of a crossed module
needs: crossed-modules.crossed-module 013.quotient 013.kernel
test: G→Aut(G): Out(G), Z(G). not: π₂ is nonabelian for some M.
from: ; Mac Lane–Whitehead

### crossed-modules.cat1-equivalence
kind: comparison
statement: M→P ↦ groupoid object in Grp: M⋊P⇉P, s(m,p)=p, t(m,p)=∂(m)p; equivalence XMod≃strict 2-groups≃cat¹-groups.
as-functor: equivalence of categories.
why: none
origin: native
compute: all
engines: GAP xmod: Cat1GroupOfXMod, XModOfCat1Group (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2obj.gd) ; GAP hap: CatOneGroupByCrossedModule, CrossedModuleByCatOneGroup (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/SimplicialGroups/hapbar.gd)
formal: new
needs: crossed-modules.crossed-module operator-groups.semidirect
test: N⊲P gives the equivalence relation of cosets. not: each internal graph in Grp is a groupoid.
from: ; Brown–Spencer

### crossed-modules.free-and-colimits
kind: universal
statement: Free crossed module on a: S→U(P); pullback and induced crossed modules along P→Q; Peiffer quotient of a precrossed module; π₂ of a presentation complex = ker of the free one on relators.
as-functor: left adjoints to forgetful functors XMod_P→Set/U(P), to P-precrossed modules.
why: none
origin: native
compute: finite cases; presentations of the induced module
engines: GAP xmod: XModByPeifferQuotient, XModByPullback, PeifferSubgroupPreXMod (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2obj.gd)
formal: new
needs: crossed-modules.crossed-module presented-groups.presentation 013.free-group
test: identities among relations. not: the free crossed module on S is F(S).
from: ; Brown–Higgins

### crossed-modules.actor
kind: method
statement: Derivations χ: P→M, Whitehead group of regular ones, Norrie actor: crossed module W→Aut(∂), analogue of G→Aut(G).
as-functor: Core(XMod)→crossed squares.
why: finite (computability).
origin: native
compute: small finite cases
engines: GAP xmod: ActorXMod, WhiteheadXMod, XModCentre (https://github.com/gap-packages/xmod/blob/58271199084d/lib/gp2act.gd)
formal: new
needs: crossed-modules.crossed-module operator-groups.crossed-homomorphisms 024.automorphism-group
test: the actor of 1→P is 1→Aut(P). not: each derivation is regular.
from: ; Norrie
