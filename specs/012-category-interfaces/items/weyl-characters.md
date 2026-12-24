# weyl-characters: Character rings of root data
objects: For a based root datum with weight lattice X, a group algebra K[X] = ⊕ K e^λ (weight ring) with the action of W, and its subring of invariants, the character ring, with basis of irreducible characters χ_λ, λ dominant. The object is the pair (K[X], K[X]^W) with chosen base.
morphisms: Ring homomorphisms induced by maps of root data; restriction (branching) is contravariant in the group.
kind: chosen
paired-with: root-systems (the ring K[X]^W does not depend on Δ, its basis indexing does)
equality: Equality of finitely supported functions on X; isomorphism of representations is equality of characters in characteristic 0.
forgets-to: weyl-characters.weight-ring
parallel-routes: none

### weyl-characters.object
kind: constructor
statement: K[X]^W with basis χ_λ given by the Weyl formula χ_λ = Σ_w ε(w)e^{w(λ+ρ)} / Σ_w ε(w)e^{wρ}; for simply connected semisimple type it is a polynomial ring in the χ_{ω_i}.
as-functor: Functor from root data (contravariant in homomorphisms of reductive groups) to commutative rings; isomorphic to the representation ring.
why: finite Weyl group: the numerator is a finite sum; infinite W needs a completion, weyl-characters.weyl-kac-formula
origin: native
compute: all finite Cartan types
engines: Sage: sage.combinat.root_system.weyl_characters WeylCharacterRing (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html), sage.combinat.root_system.weyl_characters WeylCharacterRing.{char_from_weights, lift_on_basis, irr_repr, adjoint_representation}, sage.combinat.root_system.weyl_characters WeylCharacterRing.Element.{highest_weight, multiplicity, is_irreducible}; Oscar: character (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/BasisLieHighestWeight/src/ModuleData.jl)
formal: lean-categories LeanCategories.Algebra.weylFunctionCoefficientData (coefficients of the Weyl denominator, definition) ; new for invariants of AddMonoidAlgebra under a finite group and the characters χ_λ
needs: based-root-systems.weyl-vector weyl-characters.weight-ring
test: for A1, χ_2 = e^2 + 1 + e^-2 (weights in units of ω); not: χ_λ = Σ over the W-orbit of λ in general.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_characters WeylCharacterRing.{highest_root, simple_coroots, dynkin_diagram, extended_dynkin_diagram, level, affine_reflect, dot_reduce}

### weyl-characters.weight-ring
kind: functor
statement: K[X] with W acting by e^λ ↦ e^{wλ}; the character of a finite-dimensional weight module is Σ dim V_μ e^μ, additive on exact sequences and multiplicative on tensor products.
as-functor: Functor from abelian groups X to rings; the character is a natural ring homomorphism from the Grothendieck ring.
why: finite-dimensional weight spaces with finitely many weights make the character an element of K[X]
origin: native
compute: any X with decidable equality
engines: Sage: sage.combinat.root_system.weyl_characters WeightRing (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html), sage.combinat.root_system.weyl_characters WeightRing.{space, wt_repr, weyl_character_ring, fundamental_weights, simple_roots, positive_roots}, sage.combinat.root_system.weyl_characters WeightRing.Element.{character, scale, shift, weyl_group_action}, sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.Algebras (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realization_algebras Algebras.ElementMethods.{acted_upon, expand} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realization_algebras.html)
formal: mathlib AddMonoidAlgebra ; lean-categories LeanCategories.Algebra.formalCharacterData (Σ dim V_μ e^μ, definition) ; new for the action of W and additivity and multiplicativity
needs: based-root-systems.weight-action
test: e^λ·e^μ = e^{λ+μ}; not: the weight ring of a rank 1 lattice is a polynomial ring (it is Laurent polynomials).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weyl_characters * combinat.root_system.root_lattice_realization_algebras Algebras.ParentMethods.{classical, q_project, q_project_on_basis}

### weyl-characters.weight-multiplicities
kind: method
statement: The multiplicity of μ in χ_λ, given recursively by Freudenthal: (|λ+ρ|²-|μ+ρ|²) m_μ = 2 Σ_{α>0,k>0} (μ+kα,α) m_{μ+kα}.
as-functor: Function on pairs (λ,μ), W-invariant in μ.
why: finite type: used for positive definiteness; the affine version needs α with multiplicities
origin: native
compute: finite; recursion on dominant weights below λ
engines: Sage: sage.combinat.root_system.weyl_characters irreducible_character_freudenthal (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html), sage.combinat.root_system.weyl_characters WeylCharacterRing.Element.weight_multiplicities; Oscar: dominant_character (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl), dominant_weights; GAP: DominantCharacter (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd), DominantWeights
formal: new from lean-categories LeanCategories.Algebra.weightMultiplicity (dim V_μ, definition)
needs: weyl-characters.object root-systems.scalar-product
test: the zero weight of the adjoint character of A2 has multiplicity 2; not: every weight multiplicity of A2 characters is 1.
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.product
kind: method
statement: χ_λχ_μ = Σ_ν c^ν_{λμ}χ_ν with nonnegative integers c, computed by Brauer-Klimyk: Σ_{κ} m_λ(κ) ε(w)χ_{w·(μ+κ)}, w chosen so that the index is dominant, the term being 0 if μ+κ is fixed by a dot reflection.
as-functor: The multiplication of the ring; corresponds to tensor product of modules.
why: none
origin: native
compute: finite types
engines: Sage: sage.combinat.root_system.weyl_characters WeylCharacterRing (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html); Oscar: tensor_product_decomposition (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl); GAP: DecomposeTensorProduct (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd)
formal: new
needs: weyl-characters.weight-multiplicities based-root-systems.weight-action
test: for A1, χ_1χ_1 = χ_2 + χ_0; not: χ_1χ_1 = χ_2.
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.inner-product-and-duality
kind: method
statement: (χ_λ,χ_μ) = δ_{λμ}, the bilinear form (f,g) = coefficient of χ_0 in f·g*, with χ_λ* = χ_{-w_0λ}. The Frobenius-Schur indicator of χ_λ is 0 if χ_λ ≠ χ_λ*, else (-1)^{<λ,2ρ^∨>}.
as-functor: * is a ring involution natural in the root datum.
why: none
origin: native
compute: finite types
engines: Sage: sage.combinat.root_system.weyl_characters WeylCharacterRing.Element.{dual, inner_product, frobenius_schur_indicator, invariant_degree} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html)
formal: new
needs: weyl-characters.product
test: for A1 the indicator of χ_1 is -1; not: χ_{ω_1} of A2 is self-dual.
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.lambda-operations
kind: method
statement: For K = Z: Adams operations ψ^k(e^λ) = e^{kλ}, symmetric powers h_k and exterior powers e_k defined by Newton's identities; they make the character ring a special λ-ring.
as-functor: Natural operations on λ-rings; ψ^k are ring homomorphisms commuting with restriction.
why: K = Z: Newton's identities divide by k, which is exact on characters but not defined over a ring such as F_p
origin: native
compute: finite; Newton recursion with exact division
engines: Sage: sage.combinat.root_system.weyl_characters WeylCharacterRing.Element.{adams_operator, symmetric_power, exterior_power, symmetric_square, exterior_square} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html)
formal: new
needs: weyl-characters.weight-ring
test: Λ²(χ_{ω_1}) = χ_{ω_2} in A3; not: Sym²(χ_1) for A1 has dimension 4.
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.branching
kind: functor
statement: A homomorphism of reductive groups H → G induces on weights X_G → X_H and restriction K[X_G]^{W_G} → K[X_H]^{W_H}; the coefficients are branching multiplicities. Levi, symmetric, extended (remove a node of the extended diagram), tensor, triality, plethysm rules are values of this one functor.
as-functor: Contravariant functor from reductive groups with maximal tori to rings.
why: none
origin: native
compute: a weight map given by a matrix; apply and re-expand in irreducibles
engines: Sage: sage.combinat.root_system.branching_rules {branch_weyl_character, branching_rule, branching_rule_from_plethysm, maximal_subgroups} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/branching_rules.html), sage.combinat.root_system.branching_rules BranchingRule.{Rtype, Stype, branch, describe}, sage.combinat.root_system.weyl_characters WeylCharacterRing.Element.branch (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html), sage.combinat.root_system.weyl_characters WeylCharacterRing.{maximal_subgroup, maximal_subgroups}
formal: new from AddMonoidAlgebra.mapDomainRingHom (the ring map induced by X_G → X_H)
needs: weyl-characters.object weyl-characters.weight-multiplicities
test: restricting χ_{ω_1} of A2 to A1 gives χ_1 + χ_0; not: restriction sends irreducible characters to irreducible ones.
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.demazure-operators
kind: method
statement: On K[X]: ∂_i f = (f - s_i f)/(1 - e^{-α_i}) type divided differences, π_i f = (f - e^{-α_i}s_i f)/(1 - e^{-α_i}); π_i² = π_i and braid relations hold, so π_w is defined; π_{w_0}e^λ = χ_λ and π_w e^λ is the Demazure character for λ dominant.
as-functor: Representation of the 0-Hecke algebra on K[X], natural for based root data.
why: w_0 needs a finite Weyl group: for infinite W there is no longest element
origin: native
compute: apply along a reduced word; exact division
engines: Sage: sage.combinat.root_system.root_lattice_realization_algebras Algebras.ParentMethods.{demazure_operators, divided_difference_on_basis, isobaric_divided_difference_on_basis} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realization_algebras.html), sage.combinat.root_system.weyl_characters WeightRing.Element.demazure (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html), sage.combinat.root_system.weyl_characters WeylCharacterRing.demazure_character; Oscar: demazure_operator (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl), demazure_character
formal: new
needs: weyl-characters.weight-ring hecke-algebras.zero-hecke
test: for A1, π(e^1) = e^1 + e^-1; not: ∂_i = π_i (on 1 they give 0 and 1).
from: cap:combinatorics.enumeration-and-structures

### weyl-characters.demazure-lusztig-operators
kind: method
statement: T_i = (q_1+q_2)π_i - q_2 s_i on K(q)[X] satisfy (T_i - q_1)(T_i - q_2) = 0 and braid relations; with affine i = 0 they give the polynomial representation of the double affine Hecke algebra.
as-functor: Representation of hecke-algebras.iwahori-hecke on the weight ring.
why: none
origin: native
compute: generic parameters; exact division
engines: Sage: sage.combinat.root_system.root_lattice_realization_algebras Algebras.ParentMethods.{demazure_lusztig_operators, demazure_lusztig_operator_on_basis, demazure_lusztig_operators_on_classical, twisted_demazure_lusztig_operators} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realization_algebras.html), sage.combinat.root_system.weyl_characters WeightRing.Element.demazure_lusztig (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weyl_characters.html)
formal: new
needs: weyl-characters.demazure-operators hecke-algebras.iwahori-hecke
test: for q_1 = 1, q_2 = 0 the operator is π_i; not: T_i² = 1 for generic parameters.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_lattice_realization_algebras Algebras.ParentMethods.{T0_check_on_basis, demazure_lusztig_operator_on_classical_on_basis, twisted_demazure_lusztig_operator_on_basis}

### weyl-characters.nonsymmetric-macdonald
kind: method
statement: The joint eigenvectors E_μ (μ ∈ X) of Cherednik's commuting operators Y^λ in the polynomial representation over Q(q,t), normalized with coefficient 1 at e^μ; W-symmetrization of E_λ gives the symmetric Macdonald polynomials P_λ, which specialize to χ_λ at t = q.
as-functor: Functions of (based affine datum, μ); natural for diagram isomorphisms fixing node 0.
why: generic q,t: eigenvalues of Y must separate weights
origin: native
compute: finite types; intertwiners along a reduced word or solving triangular systems
engines: Sage: sage.combinat.root_system.non_symmetric_macdonald_polynomials NonSymmetricMacdonaldPolynomials (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/non_symmetric_macdonald_polynomials.html), sage.combinat.root_system.non_symmetric_macdonald_polynomials NonSymmetricMacdonaldPolynomials.{symmetric_macdonald_polynomial, Y, eigenvalue_experimental, seed, twist}, sage.combinat.root_system.hecke_algebra_representation CherednikOperatorsEigenvectors.{Y, eigenvalue, eigenvalues, recursion} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/hecke_algebra_representation.html)
formal: new
needs: weyl-characters.demazure-lusztig-operators
test: E_0 = 1; not: every E_μ is W-invariant.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.hecke_algebra_representation * combinat.root_system.non_symmetric_macdonald_polynomials NonSymmetricMacdonaldPolynomials.* combinat.sf.ns_macdonald *

### weyl-characters.weyl-kac-formula
kind: theorem
statement: For symmetrizable g(A) and λ dominant integral, ch L(λ) = Σ_w ε(w)e^{w(λ+ρ)-ρ} / Π_{α>0}(1-e^{-α})^{mult α} in the completed group algebra of formal characters with support below finitely many weights.
as-functor: Function from dominant integral weights to the completed ring; multiplicative under tensor products.
why: symmetrizable: the proof uses the Casimir operator of the invariant form; dominant integral: gives integrable modules
origin: native
compute: each weight space: finite computation; recursion of Freudenthal-Kac
engines: Sage: sage.combinat.root_system.integrable_representations IntegrableRepresentation (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/integrable_representations.html), sage.combinat.root_system.integrable_representations IntegrableRepresentation.{m, mult, highest_weight, level, weight_lattice, root_lattice, to_dominant}
formal: new
needs: kac-moody-algebras.root-multiplicities weyl-characters.object
test: for λ = 0 it gives the denominator identity; not: L(Λ_0) of A1^(1) is finite dimensional.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.integrable_representations IntegrableRepresentation.{from_weight, to_weight, s, coxeter_number, dual_coxeter_number}

### weyl-characters.string-functions
kind: method
statement: For affine g and dominant λ of level k the maximal weights P(λ)^max mod δ and for each the string function c^λ_μ = e^{-m δ} Σ_n mult(μ-nδ)q^n; modular characteristic m_{λ,μ} = |λ+ρ|²/2(k+h^∨) - |ρ|²/2h^∨ - |μ|²/2k. With this factor string functions are modular forms of weight -rank/2 for a congruence group.
as-functor: Finite family of q-series indexed by dominant maximal weights.
why: affine and level k > 0: the denominators; finitely many dominant maximal weights
origin: native
compute: to any order in q
engines: Sage: sage.combinat.root_system.integrable_representations IntegrableRepresentation.{string, strings, dominant_maximal_weights, modular_characteristic, branch, print_strings} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/integrable_representations.html)
formal: new
needs: weyl-characters.weyl-kac-formula
test: for Λ_0 of A1^(1) the string is Π(1-q^n)^{-1}: 1,1,2,3,5,7; not: the string of Λ_0 is constant.
from: cap:combinatorics.enumeration-and-structures
