# local-components: Local components of newforms
objects: Pairs (f,p) with f a newform and p a prime; the irreducible smooth representation π_{f,p} of GL_2(Q_p) over the coefficient field with a chosen square root of p for unitary normalization when needed.
morphisms: Isomorphisms of smooth representations; Galois conjugation of coefficients; twists by characters.
kind: existence
paired-with: a cuspidal type (K,ρ) or characters inducing it
equality: Isomorphism of representations.
forgets-to: none
parallel-routes: two-dimensional Weil–Deligne representations of Q_p

### local-components.smooth-characters
kind: constructor
statement: Smooth characters of K^× for K = Q_p or a quadratic extension with values in a field, by values on generators of K^×/(1+𝔭^c); conductor, level, restriction to Q_p^×, composition with the norm, norm character, Galois conjugate, extension.
as-functor: Hom_{cts}(−,E^×) contravariant in K by norm and inclusion.
why: finitely many generators because K^×/(1+𝔭^c) is finitely generated
origin: native
compute: discrete logarithm in the unit quotient
engines: Sage: sage.modular.local_comp.smoothchar {SmoothCharacterGroupQp, SmoothCharacterGroupUnramifiedQuadratic, SmoothCharacterGroupRamifiedQuadratic} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/local_comp), sage.modular.local_comp.smoothchar SmoothCharacterGeneric.{level, restrict_to_Qp, galois_conjugate}, sage.modular.local_comp.smoothchar SmoothCharacterGroupGeneric.{compose_with_norm, norm_character, discrete_log}
formal: new
needs: dirichlet-characters.character
test: a smooth character is trivial on some 1+𝔭^c; not: every smooth character is unitary.
from: cap:modfrm.local-components-of-modular-forms; Sage names of the same operation: modular.local_comp.smoothchar *

### local-components.classification
kind: decision
statement: Type of π_{f,p}: principal series (unramified or ramified) with two characters, special (twist of Steinberg), supercuspidal; conductor exponent equals v_p(N) for the newform; central character; twist-minimality.
as-functor: Isomorphism invariant.
why: the coefficient field is a finite extension
origin: native
compute: compare a_p, v_p(N) and v_p(cond χ), minimal twist
engines: Sage: sage.modular.local_comp.local_comp LocalComponent (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/local_comp), sage.modular.local_comp.local_comp LocalComponentBase.{species, conductor, central_character, twist_factor}, sage.modular.local_comp.local_comp {UnramifiedPrincipalSeries, PrimitiveSpecial, PrimitiveSupercuspidal, ImprimitiveLocalComponent}, sage.modular.local_comp.local_comp UnramifiedPrincipalSeries.satake_polynomial, sage.modular.local_comp.local_comp PrincipalSeries.{characters, check_tempered}
formal: new
needs: local-components.smooth-characters modular-forms.newforms
test: p ∥ N with trivial character gives a special representation; not: p² | N always gives a supercuspidal.
from: cap:modfrm.local-components-of-modular-forms; Sage names of the same operation: modular.local_comp.local_comp *

### local-components.type-space
kind: method
statement: For a minimal newform the finite-dimensional representation of the maximal compact (mod centre) subgroup on cohomology at full level p^r, its character and matching with characters of a quadratic extension (admissible pair).
as-functor: From minimal newforms to finite group representations.
why: finite dimension: representation of GL_2(Z/p^r)
origin: native
compute: modular symbols for Γ_H type groups, lifts from SL_2(Z/N)
engines: Sage: sage.modular.local_comp.type_space TypeSpace (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/local_comp), sage.modular.local_comp.type_space TypeSpace.{rho, is_minimal, minimal_twist, eigensymbol_subspace}, sage.modular.local_comp.liftings {lift_to_gamma1, lift_matrix_to_sl2z}
formal: new
needs: local-components.classification modular-symbols.modular-symbols
test: for odd p every supercuspidal of GL_2(Q_p) comes from an admissible pair; not: this holds for p = 2.
from: cap:modfrm.local-components-of-modular-forms; Sage names of the same operation: modular.local_comp.type_space * modular.local_comp.liftings *
