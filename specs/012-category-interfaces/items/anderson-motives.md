# anderson-motives: Anderson motives
objects: For A = F_q[T] and an A-field γ: A → K: finitely generated free K[T]-modules M with a map τ_M: M → M that is semilinear for the Frobenius of K, T-linear, and becomes an isomorphism after inverting T − γ(T); effective when τ_M is defined on M as stated, general when allowed into M[1/(T−γ(T))].
morphisms: K[T]-linear maps commuting with τ; saturated sub and quotient motives.
kind: existence
paired-with: a K[T]-basis with the matrix of τ
equality: Equality of module with τ; isomorphism is by base change P^{-1}·Φ·σ(P).
forgets-to: 025.free over K[T]
parallel-routes: modules over K[T]{τ}, ore-modules.ore-module

### anderson-motives.motive
kind: constructor
statement: From a matrix over K[T] with determinant a unit times a power of T − γ(T); base, A-field, characteristic, function ring, Ore polynomial ring K[T]{τ} and its variable; rank over K[T].
as-functor: Full subcategory of modules over the twisted polynomial ring.
why: finite rank over K[T], so finite matrices
origin: native
compute: determinant valuation at T − γ(T)
engines: Sage: sage.rings.function_field.drinfeld_modules.anderson_motive AndersonMotive (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.anderson_motive AndersonMotive_general, sage.categories.anderson_motives AndersonMotives.ParentMethods.{base, A_field, characteristic, function_ring, ore_polring, ore_variable} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/anderson_motives.html)
formal: new
needs: ore-modules.object 025.free
test: the Carlitz motive is K[T] with matrix (T − γ(T)); not: the matrix (T²+1) over K = F_q(T) defines a motive.
from: cat:anderson_motives:AndersonMotives cat:anderson_motives:AndersonMotives.ParentMethods op:anderson_motives:AndersonMotives.A_field op:anderson_motives:AndersonMotives.Endsets op:anderson_motives:AndersonMotives.Homsets op:anderson_motives:AndersonMotives.ParentMethods.A_field op:anderson_motives:AndersonMotives.ParentMethods.base op:anderson_motives:AndersonMotives.ParentMethods.characteristic op:anderson_motives:AndersonMotives.ParentMethods.function_ring op:anderson_motives:AndersonMotives.ParentMethods.ore_polring op:anderson_motives:AndersonMotives.ParentMethods.ore_variable op:anderson_motives:AndersonMotives.base op:anderson_motives:AndersonMotives.characteristic op:anderson_motives:AndersonMotives.divisor op:anderson_motives:AndersonMotives.function_ring op:anderson_motives:AndersonMotives.object op:anderson_motives:AndersonMotives.ore_polring op:anderson_motives:AndersonMotives.super_categories cap:recon-anderson-motives.documented-source-families; Sage names of the same operation: categories.anderson_motives AndersonMotives.* categories.anderson_motives AndersonMotives rings.function_field.drinfeld_modules.anderson_motive *

### anderson-motives.hodge-pink-weights
kind: method
statement: Elementary divisors of the linearized τ at T − γ(T) give Hodge–Pink weights; effectivity; r and d = dim M/τM K-span as rank and dimension.
as-functor: Additive under direct sum, dual changes sign.
why: local ring at T − γ(T) is a PID so that Smith form exists
origin: native
compute: Smith form of the matrix locally
engines: Sage: sage.rings.function_field.drinfeld_modules.anderson_motive AndersonMotive_general.{hodge_pink_weights, is_effective} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules)
formal: new
needs: anderson-motives.motive matrices-r.smith-form
test: the Carlitz motive has the single weight 1; not: effective motives have a negative weight.
from: cap:recon-anderson-motives.documented-source-families

### anderson-motives.tensor-operations
kind: functor
statement: Direct sum, tensor product, dual, Tate twists by powers of the Carlitz motive, Hom, exterior powers as K[T]-modules with diagonal τ.
as-functor: Closed symmetric monoidal structure, F_q[T]-linear, and F_q(T)-linear up to isogeny.
why: duals need finite rank
origin: native
compute: Kronecker products of matrices
engines: none
formal: new
needs: anderson-motives.motive 025.tensor 025.dual
test: tensor powers of the Carlitz motive have rank 1 and weight n; not: the dual of an effective motive of positive weight is effective.
from: none

### anderson-motives.morphisms
kind: functor
statement: Hom groups as A-modules, kernel, image, saturated submotives and quotients, characteristic polynomial of an endomorphism, isomorphism test.
as-functor: A-linear additive category, abelian up to isogeny.
why: finite rank; quotients by unsaturated submodules have torsion
origin: native
compute: solve P·Φ = Ψ·σ(P)
engines: Sage: sage.rings.function_field.drinfeld_modules.anderson_motive {AndersonMotiveMorphism, AndersonMotive_homspace, AndersonSubMotive, AndersonQuotientMotive} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.anderson_motive AndersonMotiveMorphism.characteristic_polynomial
formal: new
needs: anderson-motives.motive
test: the image of a morphism is τ-stable; not: every K[T]-submodule is a submotive.
from: cap:recon-anderson-motives.documented-source-families

### anderson-motives.from-drinfeld
kind: functor
statement: Contravariant functor φ ↦ M(φ) = K{τ} with T acting on the right by φ_T; rank r over K[T] with basis 1, τ, …, τ^{r−1}; fully faithful with image the motives free of rank 1 over K{τ}.
as-functor: (Drinfeld modules)^op → Anderson motives.
why: K perfect is needed for some converse statements; the functor exists for all K
origin: native
compute: companion matrix from the coefficients of φ_T
engines: Sage: sage.rings.function_field.drinfeld_modules.anderson_motive {AndersonMotive_drinfeld, DrinfeldToAnderson, AndersonToDrinfeld} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule.anderson_motive, sage.rings.function_field.drinfeld_modules.morphism DrinfeldModuleMorphism.anderson_motive
formal: new
needs: anderson-motives.motive drinfeld-modules.drinfeld-module
test: a rank r Drinfeld module gives a motive of rank r and dimension 1; not: every Anderson motive comes from a Drinfeld module.
from: cap:recon-anderson-motives.documented-source-families cap:recon-drinfeld-modules.documented-source-families
