# drinfeld-modules: Drinfeld modules
objects: Fix A = F_q[T] and an A-field γ: A → K. Objects are F_q-algebra maps φ: A → K{τ} (τx = x^qτ) with constant term γ and φ(A) ⊄ K; the general version takes A the ring of functions regular outside one closed point of a curve over F_q.
morphisms: u ∈ K{τ} with uφ_a = ψ_au for all a; isogenies are the non-zero ones.
kind: existence
paired-with: φ_T as an Ore polynomial for A = F_q[T] determines φ
equality: Equality of φ; isomorphism over K or over K̄ is weaker.
forgets-to: 025.forget-to-abelian-groups (functor of points on K-algebras)
parallel-routes: rank r A-lattices over C_∞; Anderson motives of dimension one (contravariant)

### drinfeld-modules.drinfeld-module
kind: constructor
statement: From coefficients γ(T), g_1,…,g_r of φ_T, with g_r ≠ 0; the Ore polynomial ring K{τ}, base morphism, characteristic as kernel of γ, function ring, values φ_a, rank and height, coefficient list.
as-functor: Objects of the fibre over (K,γ); restriction along A-field maps.
why: K may be any field over F_q; rank is finite since φ_T is a polynomial
origin: native
compute: Ore polynomial arithmetic
engines: Sage: sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule.{rank, height, coefficients, coefficient, gen}, sage.categories.drinfeld_modules DrinfeldModules.ParentMethods.{base, base_morphism, characteristic, constant_coefficient, function_ring, ore_polring, ore_variable, A_field, base_over_constants_field} (https://doc.sagemath.org/html/en/reference/categories/sage/categories/drinfeld_modules.html)
formal: new ; mathlib SkewPolynomial (the ring K{τ} for the Frobenius action)
needs: ore-modules.object
test: the Carlitz module φ_T = γ(T)+τ has rank 1; not: φ_T = γ(T) defines a Drinfeld module.
from: cat:drinfeld_modules:DrinfeldModules cat:drinfeld_modules:DrinfeldModules.ParentMethods op:drinfeld_modules:DrinfeldModules.A_field op:drinfeld_modules:DrinfeldModules.Endsets op:drinfeld_modules:DrinfeldModules.Homsets op:drinfeld_modules:DrinfeldModules.ParentMethods.A_field op:drinfeld_modules:DrinfeldModules.ParentMethods.base op:drinfeld_modules:DrinfeldModules.ParentMethods.base_morphism op:drinfeld_modules:DrinfeldModules.ParentMethods.base_over_constants_field op:drinfeld_modules:DrinfeldModules.ParentMethods.characteristic op:drinfeld_modules:DrinfeldModules.ParentMethods.constant_coefficient op:drinfeld_modules:DrinfeldModules.ParentMethods.function_ring op:drinfeld_modules:DrinfeldModules.ParentMethods.ore_polring op:drinfeld_modules:DrinfeldModules.ParentMethods.ore_variable op:drinfeld_modules:DrinfeldModules.base_morphism op:drinfeld_modules:DrinfeldModules.base_over_constants_field op:drinfeld_modules:DrinfeldModules.characteristic op:drinfeld_modules:DrinfeldModules.constant_coefficient op:drinfeld_modules:DrinfeldModules.function_ring op:drinfeld_modules:DrinfeldModules.object op:drinfeld_modules:DrinfeldModules.ore_polring op:drinfeld_modules:DrinfeldModules.random_object op:drinfeld_modules:DrinfeldModules.super_categories cap:recon-drinfeld-modules.documented-source-families; Sage names of the same operation: categories.drinfeld_modules DrinfeldModules.* categories.drinfeld_modules DrinfeldModules rings.function_field.drinfeld_modules.drinfeld_module *

### drinfeld-modules.action
kind: functor
statement: For a K-algebra L the A-module structure on L given by a·x = φ_a(x), torsion φ[a](L), extension of the base, structure as F_q-linear endomorphisms.
as-functor: From K-algebras to A-modules; from Drinfeld modules to functors.
why: torsion φ[a](K̄) is finite: isomorphic to (A/a)^r for a prime to the characteristic
origin: native
compute: evaluate additive polynomials
engines: Sage: sage.rings.function_field.drinfeld_modules.action DrinfeldModuleAction (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule.{action, scalar_multiplication}
formal: new
needs: drinfeld-modules.drinfeld-module 025.from-action
test: φ[T] of the Carlitz module over K̄ of generic characteristic is one-dimensional over F_q; not: φ[a] has q^{r·deg a} points when a is divisible by the characteristic.
from: cap:recon-drinfeld-modules.documented-source-families; Sage names of the same operation: rings.function_field.drinfeld_modules.action *

### drinfeld-modules.morphisms
kind: functor
statement: Hom_K(φ,ψ) as an A-module, isogenies with kernel, dual isogeny, norm, characteristic polynomial, composition, inverse, left lcm and right gcd, basis over F_q[τ^n] for finite K, quotient by a finite subgroup (Vélu type).
as-functor: A-linear category; zero unless ranks are equal.
why: Hom is a finitely generated projective A-module of rank at most r²; bases for finite K computed degreewise
origin: native
compute: linear algebra on Ore coefficients
engines: Sage: sage.rings.function_field.drinfeld_modules.homset DrinfeldModuleHomset (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.homset DrinfeldModuleHomset.{basis, random_element, basis_over_frobenius}, sage.rings.function_field.drinfeld_modules.morphism DrinfeldModuleMorphism, sage.rings.function_field.drinfeld_modules.morphism DrinfeldModuleMorphism.{is_isogeny, is_isomorphism, dual_isogeny, norm, characteristic_polynomial, ore_polynomial, left_lcm, right_gcd}, sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule.{hom, velu}
formal: new
needs: drinfeld-modules.drinfeld-module 025.hom-module
test: for each isogeny u there is v with vu = φ_a, a ≠ 0; not: modules of different rank can be isogenous.
from: cap:recon-drinfeld-modules.documented-source-families; Sage names of the same operation: rings.function_field.drinfeld_modules.homset * rings.function_field.drinfeld_modules.morphism *

### drinfeld-modules.isomorphism-invariants
kind: decision
statement: φ ≅ ψ over K via u ∈ K^× with g_i(ψ) = u^{1−q^i}·g_i(φ) up to convention; j = g_1^{q+1}/g_2 in rank 2, basic j-invariants and jk-invariants in rank r; automorphism group order.
as-functor: Coarse moduli point.
why: K̄ needed for completeness of j-invariants
origin: native
compute: gcd of exponents and root extraction in K
engines: Sage: sage.rings.function_field.drinfeld_modules.drinfeld_module DrinfeldModule.{is_isomorphic, j_invariant, jk_invariants, basic_j_invariants, basic_j_invariant_parameters, automorphism_group_order} (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules)
formal: new
needs: drinfeld-modules.morphisms
test: over K̄ rank 2 modules are classified by j; not: over any K equal j implies isomorphic over K.
from: cap:recon-drinfeld-modules.documented-source-families

### drinfeld-modules.finite-fields
kind: method
statement: K finite: Frobenius endomorphism τ^{[K:F_q]}, its characteristic polynomial of degree r over A, norm and trace, isogeny test by equality of these polynomials, ordinary and supersingular, inverse image of an Ore polynomial in φ(A).
as-functor: Isogeny invariant (Gekeler, Yu).
why: finite K gives a Frobenius endomorphism
origin: native
compute: motive or crystalline style matrices
engines: Sage: sage.rings.function_field.drinfeld_modules.drinfeld_module_finite DrinfeldModule_finite (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.drinfeld_module_finite DrinfeldModule_finite.{frobenius_charpoly, frobenius_norm, frobenius_trace, is_isogenous, is_supersingular, is_ordinary, invert}
formal: new
needs: drinfeld-modules.morphisms
test: for rank 1 the polynomial is X − Frobenius element in A; not: isogenous modules are isomorphic.
from: cap:recon-drinfeld-modules.documented-source-families; Sage names of the same operation: rings.function_field.drinfeld_modules.drinfeld_module_finite *

### drinfeld-modules.exponential-and-logarithm
kind: method
statement: For K complete of generic characteristic: unique F_q-linear exp_φ = z + … with exp(az) = φ_a(exp z), logarithm as compositional inverse, period lattice, Goss polynomials, class polynomial over F_q(T) (Taelman).
as-functor: Uniformization: equivalence of rank r lattices in C_∞ with Drinfeld modules over C_∞.
why: generic characteristic is needed so that γ(T)^{q^i} − γ(T) is invertible
origin: native
compute: recursion on coefficients
engines: Sage: sage.rings.function_field.drinfeld_modules.drinfeld_module_charzero DrinfeldModule_charzero (https://github.com/sagemath/sage/tree/10.9/src/sage/rings/function_field/drinfeld_modules), sage.rings.function_field.drinfeld_modules.drinfeld_module_charzero DrinfeldModule_charzero.{exponential, logarithm, goss_polynomial}, sage.rings.function_field.drinfeld_modules.drinfeld_module_charzero DrinfeldModule_rational.class_polynomial
formal: new
needs: drinfeld-modules.action power-series-rings.composition
test: for Carlitz the coefficient of z^q in exp is 1/(T^q − T); not: exp_φ is a polynomial.
from: cap:recon-drinfeld-modules.documented-source-families; Sage names of the same operation: rings.function_field.drinfeld_modules.drinfeld_module_charzero *

### drinfeld-modules.carlitz-arithmetic
kind: map
statement: A = 𝔽_q[T], C the Carlitz module C_T = T+τ. D_0 = 1, D_j = (T^{q^j}−T)D_{j−1}^q; L_0 = 1, L_j = (T^{q^j}−T)L_{j−1}. exp_C(z) = Σz^{q^j}/D_j, log_C(z) = Σ(−1)^j z^{q^j}/L_j. Carlitz factorial for n = Σc_jq^j with 0 ≤ c_j < q: Π(n) = ∏D_j^{c_j}. Bernoulli–Carlitz numbers BC_n ∈ 𝔽_q(T): z/exp_C(z) = ΣBC_n z^n/Π(n); BC_n = 0 unless q−1 divides n; for n ≥ 1 divisible by q−1, Σ_{a∈A monic} a^{−n} = π̃^n·BC_n/Π(n) with π̃ a generator of the period lattice (Carlitz). The numbers BC_n/Π(n) do not depend on a choice of normalization of Π.
as-functor: Functions ℕ → 𝔽_q(T), natural for automorphisms T ↦ T+c of A (c ∈ 𝔽_q); for T ↦ aT they change by the twist of C.
why: finite constant field: q enters the definition; over an infinite field A has infinitely many monic elements of each degree and the sum has no meaning
origin: native
compute: exact in 𝔽_q(T): inversion of a power series to order n; log_C as compositional inverse
engines: Sage: carlitz_factorial, carlitz_bernoulli, carlitz_exponential, carlitz_logarithm (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/drinfeld_modules/carlitz_module.py); there the factorial uses D_{j+1} in place of D_j and BC_n is scaled by the same factor
formal: new
needs: drinfeld-modules.exponential-and-logarithm finite-fields.frobenius power-series-rings.inverse-of-series
test: q = 3: Π(3) = T³−T and BC_2 = −1/(T³−T). not: BC_3 ≠ 0.
from: m:tail-rep:carlitz_factorial
