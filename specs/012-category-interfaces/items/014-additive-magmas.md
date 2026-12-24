# 014-additive-magmas: Additive magmas
objects: sets X with an operation a: X×X→X written x+y; no law
morphisms: maps with f(x+y)=f(x)+f(y)
kind: both-none
paired-with: none; equivalent to 010-magmas by 014.multiplicative
equality: as in 010-magmas after 014.multiplicative
forgets-to: 014.forget-to-sets 014.multiplicative
parallel-routes: to sets directly and through magmas: cell 014.carrier-cell (identity components)

### 014.additive-magma
kind: constructor
statement: A set X and a map a: X×X→X. The sign + records a role: for a set with two operations the additive and the multiplicative magma are different objects.
as-functor: object part.
why: none
origin: native
compute: all; tables for finite X
engines: Sage: AdditiveMagmas (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py) ; GAP declares additive magmas in lib/addmagma.gd (https://github.com/gap-system/gap/blob/v4.14.0/lib/addmagma.gd)
formal: mathlib AddMagmaCat
needs: 010.magma
test: (ℤ,+) and (ℤ,−). not: (ℤ,+)=(ℤ,·) as structures on ℤ.
from: api:014-A01 leaf:014-r01 cat:additive_magmas:AdditiveMagmas

### 014.forget-to-sets
kind: functor
statement: (X,a)↦X.
as-functor: faithful, monadic, creates limits and filtered colimits.
why: none
origin: native
compute: all
engines: none
formal: mathlib AddMagmaCat.forgetReflectsIsos (the forgetful functor of AddMagmaCat)
needs: 014.additive-magma 010.forget-to-sets
test: U(A×B)=U(A)×U(B). not: it is full.
from: api:014-A01 leaf:014-r01

### 014.multiplicative
kind: functor
statement: Mult: AddMag→Mag, (X,+)↦(X,·) with x·y=x+y, identity on maps; inverse Add: (X,·)↦(X,+).
as-functor: isomorphism of categories, Mult∘Add=id, Add∘Mult=id.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib Multiplicative.mul ; Additive.add
needs: 014.additive-magma 010.magma
test: Mult(ℤ,+) has product 2·3=5. not: Mult(ℤ,+) is (ℤ,·).
from: m:groups:product api:014-A05 leaf:014-r05 api:014-A02 leaf:014-r02 m:groups:GroupExp m:groups:GroupExpElement m:groups:GroupExp_Class ; the exponential functor of Sage in the general case

### 014.carrier-cell
kind: cell
statement: U_{Mag}∘Mult=U_{AddMag}; components identities x↦x.
as-functor: invertible 2-cell natural in homomorphisms.
why: none
origin: derived 014.multiplicative 010.forget-to-sets
compute: all
engines: none
formal: mathlib Multiplicative.toAdd
needs: 014.multiplicative 014.forget-to-sets 010.forget-to-sets
test: the component at (ℤ,+) sends 3 to 3. not: exponentiation x↦e^x is this component.
from: ; route comparison

### 014.add
kind: map
statement: a_A: U(A)×U(A)→U(A), (x,y)↦x+y.
as-functor: natural transformation U×U⇒U.
why: none
origin: derived 014.multiplicative 010.op
compute: all
engines: Sage: summation (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py)
formal: mathlib toAdd_mul
needs: 014.multiplicative 010.op
test: 2+2=4. not: + is commutative in each additive magma.
from: api:014-A02 leaf:014-r02 api:014-A03 leaf:014-r03 op:additive_magmas:AdditiveMagmas.ParentMethods.summation

### 014.derived-interface
kind: comparison
statement: Every item of 010-magmas transports along 014.multiplicative: products, equalizers, all limits and colimits, sub-magmas and generation, congruences and quotients, free additive magma on S with unit and extension, isomorphism test, table.
as-functor: a functor or natural transformation F on Mag gives F∘Mult; adjoints and limits are preserved by an isomorphism of categories.
why: none
origin: derived 014.multiplicative 010.limit
compute: as the item of 010
engines: none
formal: new by transport of structure along 014.multiplicative ; the pieces for additive magmas from mathlib AddMagmaCat, FreeAddMagma.lift, AddCon.Quotient
needs: 014.multiplicative 010.limit 010.colimit 010.free-adjunction 010.quotient 010.generated-submagma
test: the free additive magma on {x} contains x+(x+x)≠(x+x)+x. not: an additional choice is needed for these operations.
from: api:014-A04 leaf:014-r04 api:014-A05 leaf:014-r05 cat:additive_magmas:AdditiveMagmas.CartesianProducts cat:additive_magmas:AdditiveMagmas.AdditiveCommutative.CartesianProducts

### 014.commutative-associative
kind: decision
statement: x+y=y+x for all x,y; (x+y)+z=x+(y+z) for all x,y,z. Each gives a full subcategory; the second is 015.
as-functor: preimages of 010.is-commutative and 010.is-associative.
why: finite X or finite generation for associative commutativity for decision (computability).
origin: derived 014.multiplicative 010.is-commutative
compute: finite tables
engines: Sage: AdditiveCommutative, AdditiveAssociative (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py)
formal: mathlib AddCommMagma
needs: 010.is-commutative 010.is-associative 014.multiplicative
test: (ℤ,−) is neither. not: commutativity implies associativity.
from: cat:additive_magmas:AdditiveMagmas.AdditiveCommutative op:additive_magmas:AdditiveMagmas.SubcategoryMethods.AdditiveCommutative

### 014.unital
kind: method
statement: An additive magma with 0+x=x=x+0; 0 is unique; homomorphisms of unital additive magmas preserve 0. Products have zero (0_i).
as-functor: category AddUMag≅UMag; the inclusion of its morphisms in those of AddMag is not full.
why: none
origin: derived 014.multiplicative unital-magmas.unital-magma
compute: finite tables
engines: Sage: AdditiveUnital, zero (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/additive_magmas.py)
formal: mathlib AddZeroClass
needs: unital-magmas.unital-magma unital-magmas.one 014.multiplicative
test: (ℕ,+) has 0. not: x↦(x,0) preserves the neutral element for (ℕ,+)→(ℕ,+)×({0,1},·), whose neutral element is (0,1).
from: cat:additive_magmas:AdditiveMagmas.AdditiveUnital op:additive_magmas:AdditiveMagmas.SubcategoryMethods.AdditiveUnital op:additive_magmas:AdditiveMagmas.AdditiveUnital.ParentMethods.zero op:additive_magmas:AdditiveMagmas.AdditiveUnital.CartesianProducts.ParentMethods.zero op:additive_magmas:AdditiveMagmas.AdditiveUnital.WithRealizations.ParentMethods.zero cat:additive_magmas:AdditiveMagmas.AdditiveUnital.CartesianProducts cat:additive_magmas:AdditiveMagmas.AdditiveUnital.AdditiveInverse.CartesianProducts

### 014.pointwise-hom
kind: method
statement: Map(S,B) is an additive magma by (f+g)(x)=f(x)+g(x), with zero the constant 0. Hom(A,B) is closed under + iff (b+b')+(c+c')=(b+c)+(b'+c') on the relevant values; it holds for all A when B is medial.
as-functor: 010.medial-hom-structure transported; Map(S,−) is a functor AddMag→AddMag.
why: medial B: for B the free additive magma on one generator, id+id is not a homomorphism (truth).
origin: derived 014.multiplicative 010.medial-hom-structure
compute: pointwise
engines: none
formal: mathlib MonoidHom.mul_apply (to_additive; commutative case)
needs: 010.medial-hom-structure 014.multiplicative
test: Hom((ℤ,+),(ℤ,+))≅ℤ under pointwise +. not: Hom(A,B) is closed under + for each additive magma B.
from: op:additive_magmas:AdditiveMagmas.AdditiveUnital.Homsets.ParentMethods.zero cat:additive_magmas:AdditiveMagmas.AdditiveUnital.Homsets cat:additive_monoids:AdditiveMonoids.Homsets
