# local-rings: Local rings and local morphisms
objects: commutative rings R with exactly one maximal ideal m_R; the residue field is κ(R)=R/m_R
morphisms: ring morphisms φ:R→S with φ(m_R)⊆m_S; equivalently φ^{-1}(S^×)=R^×
kind: existence
paired-with: both-none; m_R is determined by R
equality: isomorphism of rings; every ring isomorphism is local
forgets-to: local-rings.to-commutative-rings local-rings.residue-field
parallel-routes: to fields by R↦κ(R), and to commutative rings by inclusion; the quotient maps R→κ(R) form a non-invertible 2-cell between the inclusion and κ.

### local-rings.is-local
kind: decision
statement: R is local iff R≠0 and the non-units form an ideal, iff for each a, a or 1−a is a unit. For R=A/I: iff exactly one maximal ideal of A contains I.
as-functor: Subcategory of commutative rings, not full; closed under quotients ≠0 and filtered colimits with local maps.
why: 0 has no maximal ideal; ℤ/6 has two
origin: native
compute: finite rings: no idempotents except 0,1; Artinian affine algebras: primary decomposition; localisations by construction
engines: Oscar: is_local (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-localizations.jl) ; Singular: ring (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib IsLocalRing, IsLocalRing.nonunits_add, IsLocalRing.of_nonunits_add, IsLocalRing.of_isUnit_or_isUnit_one_sub_self, IsLocalRing.of_unique_max_ideal, IsLocalRing.maximal_ideal_unique
needs: 020.is-unit 047.is-maximal
test: ℤ/8 and ℤ_(2) are local; not: ℤ/12 is local.
from: Mathlib RingTheory/LocalRing/Defs ; survey 4.2

### local-rings.local-hom
kind: constructor
statement: Hom_loc(R,S)⊆Hom(R,S): those φ with φ(r)∈S^× ⇒ r∈R^×. Composites and identities are local. Surjections between local rings are local.
as-functor: The subcategory has fewer arrows: for S a field, local maps R→S are those with kernel m_R.
why: ℤ_(p)→ℚ is not local; Mathlib states locality for monoid maps
origin: native
compute: φ(m_R)⊆m_S on generators of m_R
engines: none
formal: mathlib IsLocalHom ; IsLocalRing.local_hom_tfae
needs: local-rings.is-local 022.to-rings
test: ℤ_(5)→F5 is local; not: ℤ_(5)→ℚ is local.
from: Mathlib RingTheory/LocalRing/RingHom/Basic

### local-rings.to-commutative-rings
kind: functor
statement: The inclusion LocalRings→CommRings, faithful, not full, conservative.
as-functor: Not reflective; the localisation R↦R_p depends on the chosen p.
why: none
origin: native
compute: nothing to compute
engines: none
formal: lean-categories LeanCategories.Algebra.localRingIncl (the full inclusion, with all ring maps), LeanCategories.Algebra.LocalRingHomProperty (local homomorphisms as a property of morphisms) ; new for the category with local homomorphisms only (a CategoryTheory.WideSubcategory) and conservativity
needs: local-rings.local-hom
test: ℤ_(p)→ℚ is in the target and not in the image; not: the inclusion is full.
from: Mathlib AlgebraicGeometry/Stalks

### local-rings.residue-field
kind: functor
statement: κ(R)=R/m_R; a local φ induces κ(φ):κ(R)→κ(S), injective.
as-functor: Functor LocalRings→Fields, left adjoint to the inclusion Fields→LocalRings.
why: local: ℤ_(p)→ℚ induces no map F_p→ℚ
origin: derived 022.quotient
compute: reduce modulo m_R
engines: Hecke: residue_field (https://github.com/thofma/Hecke.jl/blob/master/src/NumFieldOrd/NfOrd/ResidueField.jl) ; Oscar: residue_field (https://github.com/oscar-system/Oscar.jl/blob/master/src/TropicalGeometry/semiring_map.jl)
formal: mathlib IsLocalRing.ResidueField, IsLocalRing.ResidueField.map, IsLocalRing.ResidueField.map_id, IsLocalRing.ResidueField.map_comp
needs: local-rings.local-hom 023.is-field 022.quotient
test: κ(ℤ_(p))=F_p; not: κ(k[[x]])=k((x)).
from: Mathlib RingTheory/LocalRing/ResidueField/Defs

### local-rings.from-prime
kind: comparison
statement: For a prime p of commutative A, A_p is local with maximal ideal pA_p and residue field Frac(A/p). For φ:A→B and q⊂B prime, p=φ^{-1}(q): A_p→B_q is local. Units of A_p: a/s with a∉p.
as-functor: Functor from pairs (A,p), arrows φ with φ^{-1}(q)=p.
why: φ^{-1}(q)=p, not just φ(p)⊆q: ℤ→ℚ with p=(2), q=(0)
origin: native
compute: numerators and denominators; ideal membership in p
engines: Oscar: localization (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/localization_interface.jl) ; Sage: Localization (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/localization.py)
formal: mathlib Localization.AtPrime, Localization.localRingHom, Localization.isLocalHom_localRingHom, Localization.AtPrime.map_eq_maximalIdeal, IsLocalization.AtPrime.isUnit_mk'_iff, Ideal.ResidueField (the residue field, which is a fraction field of A/p by an instance)
needs: local-rings.local-hom 022.localization-at-prime 022.residue-field
test: κ(ℤ[x]_{(x)})=ℚ; not: ℤ[x]_{(x)} has residue field ℤ.
from: Mathlib RingTheory/Localization/AtPrime

### local-rings.nakayama
kind: theorem
statement: For M finitely generated over R local: mM=M implies M=0; elements generate M iff their classes generate M/mM; μ(M)=dim_κ M/mM. Finitely generated projective modules are free.
as-functor: M↦M/mM is conservative on finitely generated modules for zero objects and reflects surjections.
why: finitely generated: ℚ over ℤ_(p) has pℚ=ℚ
origin: native
compute: linear algebra over κ
engines: Macaulay2: mingens (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Oscar: minimal_generating_set (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyQuo.jl) ; Singular: minbase (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib Submodule.eq_bot_of_le_smul_of_le_jacobson ; Module.free_of_flat_of_isLocalRing
needs: local-rings.is-local 058.finitely-generated 020.jacobson-radical
test: (2,x)⊂ℤ[x]_{(2,x)} needs 2 generators; not: m=m² implies m=0 without finite generation.
from: Mathlib RingTheory/Nakayama

### local-rings.tangent-and-embedding-dimension
kind: map
statement: Cotangent space m/m² over κ; embedding dimension e=dim_κ m/m²≥dim R for Noetherian R; R is regular iff e=dim R. Regular local rings are UFDs.
as-functor: m/m² is a functor LocalRings→modules over residue fields; a local map gives m_R/m_R²→m_S/m_S².
why: Noetherian for finiteness of e and e≥dim
origin: native
compute: Jacobian matrix at the point: e=n−rank J for a rational point of an affine variety
engines: Oscar: is_smooth (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/RationalPoint/AffineRationalPoint.jl) ; Macaulay2: singularLocus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/) ; Singular: slocus (https://www.singular.uni-kl.de/Manual/4-3-2/index.htm)
formal: mathlib IsLocalRing.CotangentSpace
needs: local-rings.nakayama 022.krull-dimension
test: k[x,y]_{0}/(y²−x³): e=2>1=dim, not regular; not: ℤ_(p) has e=0.
from: Mathlib RingTheory/Ideal/Cotangent

### local-rings.henselian
kind: decision
statement: R is Henselian if for monic f∈R[x] and a_0∈κ with f̄(a_0)=0, f̄'(a_0)≠0 there is a∈R with f(a)=0, ā=a_0; then a is unique. Complete local rings are Henselian. The Henselisation R→R^h is universal among local maps to Henselian rings.
as-functor: Reflective subcategory of LocalRings with local maps.
why: simple root: x²−3 over ℤ_2 has the double root 1 mod 2 and no root
origin: native
compute: Newton iteration to any precision in complete rings; algebraic elements for R^h
engines: Hecke: hensel_lift (https://github.com/thofma/Hecke.jl/blob/master/src/Misc/Poly.jl) ; PARI: polhensellift (https://pari.math.u-bordeaux.fr/dochtml/html-stable/) ; Sage: hensel_lift (https://github.com/sagemath/sage/blob/10.9/src/sage/rings/polynomial/polynomial_element_generic.py)
formal: mathlib HenselianLocalRing, HenselianRing (relative to an ideal), IsAdicComplete.henselianRing (complete rings) ; new for uniqueness of the root and the henselization
needs: local-rings.residue-field 022.completion
test: x²+1 has a root in ℤ_5 lifting 2; not: ℤ_(5) is Henselian.
from: Mathlib RingTheory/Henselian
