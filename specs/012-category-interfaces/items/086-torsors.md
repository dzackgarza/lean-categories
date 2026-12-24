# 086-torsors: Torsors
objects: for a group G: G-sets X≠∅ with G×X→X×X, (g,x)↦(x,gx) bijective
morphisms: equivariant maps, all invertible
kind: existence
paired-with: torsors with a chosen point; that category is equivalent to the terminal category by 086.trivialization
equality: any two torsors of one G are isomorphic, by |G| many isomorphisms; none is canonical
forgets-to: 086.forget-to-g-sets
parallel-routes: none

### 086.torsor
kind: constructor
statement: Nonempty X with free transitive G-action; examples G itself, fibres of a surjection A→B of groups as torsors under the kernel, ordered bases of a free module of rank n over a commutative ring under GL_n, affine lines.
as-functor: full subgroupoid of G-Set on objects isomorphic to the regular one.
why: nonempty: ∅ satisfies the bijection too (truth).
origin: native
compute: X with computable transporter
engines: GAP: IsRegular (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: mathlib Torsor
needs: 074.g-set 074.transitivity
test: {x∈ℤ: x≡1 mod 2} is a 2ℤ-torsor. not: S₃ acting on 3 points is.
from: api:086-A01 leaf:086-r01

### 086.forget-to-g-sets
kind: functor
statement: Tors(G)→G-Set, fully faithful.
as-functor: image: regular transitive G-sets.
why: none
origin: native
compute: all
engines: none
formal: new full subcategory of the category of 074.g-set on the objects with a Torsor structure
needs: 086.torsor 074.g-set
test: a G-set isomorphic to a torsor is one. not: products of G-torsors are G-torsors.
from: api:086-A01 leaf:086-r01

### 086.transporter
kind: method
statement: τ(x,y)∈G with τ(x,y)x=y; τ(x,x)=1, τ(y,z)τ(x,y)=τ(x,z), τ(gx,hy)=hτ(x,y)g^{-1}, τ(fx,fy)=τ(x,y).
as-functor: X×X→U(G), natural for torsor maps.
why: none
origin: derived 086.forget-to-g-sets 074.transporter
compute: 074.transporter
engines: GAP: RepresentativeAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/oprt.gd)
formal: mathlib Torsor (p₁ /ₛ p₂ is the element taking p₂ to p₁), sdiv_smul, sdiv_self, sdiv_mul_sdiv_cancel ; new for τ(gx,hy)=hτ(x,y)g⁻¹ in one formula and for τ(fx,fy)=τ(x,y)
needs: 086.torsor 074.transporter 086.forget-to-g-sets
test: in ℤ+1/2: τ(1/2,5/2)=2. not: τ(x,y)=τ(y,x).
from: api:086-A02 leaf:086-r02 api:086-A03 leaf:086-r03

### 086.trivialization
kind: theorem
statement: A point x gives G≅X, g↦gx, inverse τ(x,−); pairs (X,x) form a category equivalent to a point; Aut_G(X)≅G^op via x, canonically the inner form.
as-functor: pointed torsors→terminal category is an equivalence; the forgetful functor to Tors(G) is not full.
why: none
origin: native
compute: all
engines: none
formal: mathlib AffineEquiv.vaddConst (affine case)
needs: 086.transporter
test: changing x to hx changes the isomorphism by right multiplication by h. not: a torsor has a distinguished point.
from: api:086-A02 leaf:086-r02

### 086.morphisms
kind: method
statement: Hom_G(X,Y)≅Y by f↦f(x); each f is invertible; Hom_G(X,Y) is an Aut(Y)-torsor.
as-functor: Tors(G) is a connected groupoid equivalent to BG^{op-as-group}≅BG.
why: none
origin: native
compute: f(gx)=gf(x)
engines: none
formal: mathlib MulActionHom, Equiv.smulConst (G≃X by a point) ; new for Hom_G(X,Y)≅Y, the inverse and the Aut(Y)-torsor
needs: 086.trivialization
test: |Hom_G(X,Y)|=|G|. not: constant maps are morphisms for G≠1.
from: api:086-A03 leaf:086-r03

### 086.iso-bitorsor
kind: constructor
statement: For objects A,B of a category with an isomorphism: Iso(A,B) is a right Aut(A)-torsor and left Aut(B)-torsor with commuting actions. In general an (H,G)-bitorsor.
as-functor: Core(C)^op×Core(C)→sets with commuting actions, a bitorsor at (A,B) with A≅B; composition Iso(B,C)×Iso(A,B)→Iso(A,C) factors through an isomorphism from the contracted product over Aut(B).
why: Iso(A,B)≠∅ (truth).
origin: native
compute: one isomorphism and generators of Aut
engines: none
formal: mathlib CategoryTheory.Iso.trans (the two actions), CategoryTheory.Aut ; new for the torsor and bitorsor structures
needs: 086.torsor 012.endomorphism-monoid
test: linear orders on a 3-set form an S₃-torsor. not: left and right transporters agree.
from: api:024-A05 leaf:024-r05

### 086.contracted-product
kind: functor
statement: For f: G→H, X×^G H=H×_G X=(H×X)/((hf(g),x)~(h,gx)), an H-torsor; for abelian G, X∧Y gives Tors(G) a symmetric 2-group structure with inverse X with inverted action.
as-functor: Tors(G)→Tors(H); 074.restriction left adjoint applied.
why: abelian G for the product X∧Y (truth).
origin: derived 086.forget-to-g-sets 074.restriction
compute: all by a point of X
engines: none
formal: new quotient of H×X by MulAction.orbitRel
needs: 074.restriction 086.morphisms
test: X∧X^{-1}≅G canonically. not: X∧Y is defined for left torsors of S₃ inside left torsors.
from: ; Giraud

### 086.twisted-forms
kind: comparison
statement: For a set or group B and a G-torsor X with G acting on B: the twist X×^G B, isomorphic to B after choosing x∈X; over a base object these are classified by operator-groups.nonabelian-h1.
as-functor: Tors(G)→forms of B.
why: none
origin: native
compute: all
engines: none
formal: new
needs: 086.contracted-product
test: over a point all twists are isomorphic to B. not: the isomorphism X×^G B≅B is independent of the chosen x∈X.
from: ; Serre, Cohomologie galoisienne
