# 039-arrows-groups: Homomorphisms of groups as objects
objects: homomorphisms f: G→H
morphisms: pairs (a,b) with g a=b f
kind: both-none
paired-with: none
equality: morphisms: equality of both components
forgets-to: 039.domain-codomain
parallel-routes: to Grp by domain and codomain: two functors 039.domain-codomain 039.kernel

### 039.arrow
kind: constructor
statement: f: G→H as an object and a commuting square as morphism.
as-functor: Arr(Grp)=Fun([1],Grp); full on squares.
why: none
origin: native
compute: commutation is tested on generators of the domain
engines: none
formal: mathlib CategoryTheory.Arrow.mk
needs: 013.homomorphism
test: (id,q): (G→G)→(G→G/N) is a square. not: each pair (a,b) is.
from: api:039-A01 leaf:039-r01

### 039.domain-codomain
kind: functor
statement: dom, cod: Arr(Grp)→Grp and the natural transformation dom⇒cod with component f.
as-functor: both preserve limits and colimits; cod⊣(G↦id_G)⊣dom.
why: none
origin: native
compute: all
engines: none
formal: mathlib CategoryTheory.Arrow.leftFunc ; CategoryTheory.Arrow.rightFunc
needs: 039.arrow
test: cod(a,b)=b. not: dom(f)=cod(f) implies f=id.
from: api:039-A02 leaf:039-r02

### 039.kernel
kind: functor
statement: f↦(ker f↪G); a square restricts to kernels.
as-functor: Arr(Grp)→Sub(Grp), values normal.
why: none
origin: native
compute: as 013.kernel
engines: GAP: Kernel (https://github.com/gap-system/gap/blob/v4.14.0/lib/overload.g)
formal: mathlib MonoidHom.ker
needs: 039.arrow 013.kernel 040.normal-subgroup
test: for (id,q) the map 1→N. not: an injective pair (a,b) induces a surjection on kernels.
from: api:039-A02 leaf:039-r02 api:039-A03 leaf:039-r03 api:039-A04 leaf:039-r04

### 039.image
kind: functor
statement: f↦(im f↪H) with G/ker f≅im f natural in squares.
as-functor: Arr(Grp)→Sub(Grp), left adjoint of the inclusion of monomorphisms.
why: none
origin: native
compute: as 013.image
engines: GAP: Image (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd)
formal: mathlib QuotientGroup.quotientKerEquivRange
needs: 039.arrow 013.image 040.inclusion
test: im(sign)={±1}. not: im commutes with kernels in general.
from: api:039-A03 leaf:039-r03 api:039-A04 leaf:039-r04

### 039.fibre
kind: method
statement: f^{-1}(h): empty or a left and right coset of ker f; a lift is a point of it; for h∈im f lifts form a torsor under ker f.
as-functor: functor on pairs (f,h).
why: membership in im f must be decidable and generators of G map to known elements (computability).
origin: native
compute: express h as a word in f(generators) and lift the word
engines: GAP: PreImagesRepresentative, PreImagesElm (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/experimental/GModule/src/Cohomology.jl)
formal: mathlib MonoidHom.fiberEquivKer
needs: 039.kernel 040.membership 086.torsor
test: 3 elements of S₃ map to -1 under sign. not: f^{-1}(h) is a subgroup for h≠1.
from: api:039-A05 leaf:039-r05 api:039-A03 leaf:039-r03

### 039.cokernel-and-exactness
kind: method
statement: coker f=H/⟨⟨im f⟩⟩; G→H→K is exact at H if im=ker. Snake sequence for maps of short exact sequences: ker a→ker b→ker c→coker a→coker b→coker c, valid if im a, im b are normal.
as-functor: coker is left adjoint of H↦(1→H).
why: normal images for exactness at the right end (truth).
origin: native
compute: as 013.quotient
engines: none
formal: new
needs: 039.image 040.normal-closure 013.quotient
test: coker(A₃→S₃)=ℤ/2. not: coker f=1 implies f surjective.
from: ; homological algebra in Grp

### 039.limits-colimits
kind: theorem
statement: Arr(Grp) has limits and colimits, formed componentwise; ker preserves limits.
as-functor: functor category.
why: none
origin: derived 039.domain-codomain 013.limit
compute: componentwise by 013
engines: none
formal: mathlib CategoryTheory.Limits.evaluationJointlyReflectsLimits
needs: 039.domain-codomain 013.limit 013.colimit
test: f×g has kernel ker f×ker g. not: ker preserves coproducts.
from: ; pointwise limits
