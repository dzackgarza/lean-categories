# overconvergent-modular-forms: Overconvergent modular forms and weight space
objects: Pairs (κ,r) with κ a p-adic weight character Z_p^× → C_p^× and r a radius; the Banach module M_κ^†(r) of sections on the locus of X_0(p) where the Hasse invariant has valuation at most r.
morphisms: Restriction to smaller radius, Hecke operators, multiplication by forms.
kind: chosen
paired-with: orthonormal basis depends on a parameter for X_0(p)
equality: Equality of q-expansions with p-adic precision stated separately.
forgets-to: none
parallel-routes: classical p-stabilized forms embed

### overconvergent-modular-forms.weight-space
kind: constructor
statement: Continuous characters of Z_p^× with values in a p-adic field: algebraic z ↦ z^kχ(z), arbitrary by components and value at 1+p, evaluation, Teichmüller type; p-adic L-value and Eisenstein family.
as-functor: Representable rigid group of characters, p−1 discs for odd p.
why: compactness of Z_p^× with topological generators
origin: native
compute: value on a topological generator
engines: Sage: sage.modular.overconvergent.weightspace {WeightSpace_constructor, WeightCharacter, AlgebraicWeight, ArbitraryWeight} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/overconvergent), sage.modular.overconvergent.weightspace WeightCharacter.{pAdicEisensteinSeries, Lvalue}
formal: new
needs: dirichlet-characters.character
test: z^k and z^{k'} are p-adically close when k ≡ k' mod (p−1)p^n; not: every p-adic weight is algebraic.
from: cap:modfrm.overconvergent-modular-forms; Sage names of the same operation: modular.overconvergent.weightspace *

### overconvergent-modular-forms.forms
kind: constructor
statement: For X_0(p) of genus 0 (p = 2,3,5,7,13): power series in a Hauptmodul multiple converging on the r-region, times an Eisenstein factor for the weight; q-expansion, coordinates, valuation.
as-functor: Banach space, compact restriction maps in r.
why: genus zero gives the explicit basis; the general definition does not need it
origin: native
compute: multiply series with precision tracking
engines: Sage: sage.modular.overconvergent.genus0 {OverconvergentModularForms, OverconvergentModularFormsSpace, OverconvergentModularFormElement} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/overconvergent), sage.modular.overconvergent.genus0 OverconvergentModularFormElement.{q_expansion, slope, r_ord, gexp}
formal: new
needs: overconvergent-modular-forms.weight-space modular-forms.q-expansion
test: restriction to a smaller radius is injective with dense image; not: every p-adic modular form is overconvergent.
from: cap:modfrm.overconvergent-modular-forms; Sage names of the same operation: modular.overconvergent.genus0 *

### overconvergent-modular-forms.u-operator
kind: method
statement: U_p improves the radius and is compact; matrix by recurrence, characteristic power series det(1−XU_p), slopes, finite slope eigenfunctions; classicality below k−1 (Coleman); Lauder's algorithm in higher level by Katz expansions.
as-functor: Spectral theory of compact operators, continuous in κ.
why: compactness replaces finite dimension: finitely many eigenvalues with slope below each bound
origin: native
compute: truncated matrix with proven precision
engines: Sage: sage.modular.overconvergent.genus0 OverconvergentModularFormsSpace.{hecke_matrix, slopes, eigenfunctions, recurrence_matrix, cps_u} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/overconvergent), sage.modular.overconvergent.hecke_series {hecke_series, katz_expansions, higher_level_UpGj}
formal: new
needs: overconvergent-modular-forms.forms
test: the ordinary dimension is constant in families of weights in a disc; not: an overconvergent eigenform of slope k−1 is always classical.
from: cap:modfrm.overconvergent-modular-forms; Sage names of the same operation: modular.overconvergent.hecke_series *
