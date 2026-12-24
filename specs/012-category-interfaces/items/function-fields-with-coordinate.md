# function-fields-with-coordinate: Function fields with chosen coordinate and generator
objects: (K/k,x,y): x∈K transcendental, K=k(x)(y); equivalently an irreducible f∈k(x)[y] monic in y. The rational case is K=k(x), y absent
morphisms: k-embeddings; φ is recorded by φ(x),φ(y) with f^φ(φ(x),φ(y))=0
kind: chosen
paired-with: function-fields; functor function-fields-with-coordinate.forget-coordinate
equality: same f; k(x) with coordinates x and 1/x are different isomorphic objects
forgets-to: function-fields-with-coordinate.forget-coordinate
parallel-routes: finite and infinite places depend on x: two partitions of the same set for x and 1/x, no natural cell.

### function-fields-with-coordinate.forget-coordinate
kind: functor
statement: (K/k,x,y)↦K/k. An equivalence onto function fields admitting such x,y.
as-functor: Fully faithful by definition of morphisms; surjective when k is perfect.
why: k perfect gives a separating x and a primitive y; for K=k(x)(finite inseparable) towers replace a single y
origin: native
compute: nothing to compute
engines: none
formal: new
needs: function-fields.is-function-field 023.primitive-element
test: k(x),x and k(x),1/x have the same image; not: x is determined by K.
from: cap:function-fields.function-fields

### function-fields-with-coordinate.defining-equation
kind: constructor
statement: f(x,y)∈k[x][y], irreducible over k(x), of degree n=[K:k(x)]; K=k(x)[y]/(f). Elements: Σ_{i<n}c_i(x)y^i, inverse by xgcd over k(x). Towers: iterate.
as-functor: Bijection between objects over k and irreducible monic polynomials over k(x).
why: irreducible over k(x); absolutely irreducible iff k_0=k (char 0)
origin: native
compute: polynomial arithmetic mod f over k(x)
engines: Sage: FunctionFieldExtensionFactory (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/constructor.py) ; Hecke: function_field (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl)
formal: mathlib AdjoinRoot ; RatFunc
needs: 023.simple-extension 023.fraction-field function-fields-with-coordinate.forget-coordinate
test: y²=x³+1: y^{-1}=y/(x³+1); not: y²=x² defines a field.
from: cap:function-fields.function-fields m:rings:function_field

### function-fields-with-coordinate.finite-and-infinite-orders
kind: constructor
statement: O_fin=integral closure of k[x], O_∞=integral closure of k[1/x]_{(1/x)}; bases over these PIDs of length n. Places over x finite ↔ Max(O_fin), infinite ↔ Max(O_∞).
as-functor: Depends on x; D↦(ideal of O_fin, ideal of O_∞) is an isomorphism from Div(K) onto pairs of fractional ideals.
why: K/k(x) finite: k[x] and k[1/x]_{(1/x)} are Nagata rings, so the integral closures are finite modules also for K/k(x) inseparable; x transcendental over k
origin: native
compute: Round 2 or normalisation over k[x]
engines: Sage: maximal_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py), maximal_order_infinite, equation_order (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py) ; Hecke: finite_maximal_order, infinite_maximal_order (https://github.com/thofma/Hecke.jl/blob/master/src/FunField/Divisor.jl)
formal: mathlib FunctionField.ringOfIntegers (O_fin), IsIntegralClosure.module_free (free over the PID, separable case), RatFunc.inftyValuation (the valuation of k(x) at infinity) ; new for O_∞ and the places over x
needs: function-fields-with-coordinate.defining-equation function-fields.orders-and-ideals
test: k(x): k[x] and k[1/x]_{(1/x)}; not: O_fin∩O_∞ is larger than k_0.
from: cap:function-fields.ideals-orders-and-places

### function-fields-with-coordinate.rational-function-field
kind: constructor
statement: k(x): f=p/q coprime, q monic; deg f=deg p−deg q=−v_∞(f); [k(x):k(f)]=max(deg p,deg q) for f∉k; Aut_k k(x)=PGL_2(k). Lüroth: k⊊F⊆k(x) ⇒ F=k(g).
as-functor: k↦k(x) is a functor on Fields.
why: one variable: in three variables over ℂ the analogue of Lüroth fails
origin: native
compute: gcd in k[x]; decomposition by factoring p(x)q(y)−p(y)q(x)
engines: Sage: FunctionFieldFactory (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/constructor.py) ; AbstractAlgebra: rational_function_field (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/RationalFunctionField.jl) ; SymPy: decompose (https://github.com/sympy/sympy/blob/master/sympy/polys/polytools.py)
formal: mathlib RatFunc
needs: 023.fraction-field normalized-gcd-domains.fraction-canonical-form
test: k(x²,x³)=k(x); not: [k(x):k(x²+1/x)]=2 (it is 3).
from: cap:function-fields.function-fields

### function-fields-with-coordinate.derivation-by-coordinate
kind: map
statement: For x separating the unique derivation D with D(x)=1, D|_k=0; D(y)=−f_x/f_y. Higher (Hasse) derivatives D^{(i)} with x^n↦C(n,i)x^{n−i}.
as-functor: Basis of the one-dimensional K-space Der_k(K); changes by dx/dx'.
why: separating: otherwise f_y(y)=0
origin: native
compute: implicit differentiation
engines: Sage: derivation (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/commutative_rings.py), higher_derivation (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/function_field/function_field_polymod.py) ; AbstractAlgebra: derivative (https://github.com/Nemocas/AbstractAlgebra.jl/blob/master/src/Fraction.jl)
formal: mathlib Differential.uniqueDifferentialAlgebraFiniteDimensional (unique extension of a derivation, characteristic 0), Polynomial.hasseDeriv (on polynomials) ; new for separable x in characteristic p, D(y) = −f_x/f_y and Hasse derivatives on the function field
needs: function-fields.differentials function-fields-with-coordinate.defining-equation
test: y²=x³+1: D(y)=3x²/(2y); not: D depends only on K.
from: cap:function-fields.function-fields
