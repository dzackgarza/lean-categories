# rational-lattices: Lattices in a quadratic space, with fractional values
objects: (V,b,L) with R a domain, K = Frac(R), V a finite-dimensional K-space with nondegenerate symmetric b: V×V → K, and L ⊂ V a finitely generated projective R-submodule with KL = V; values b(L,L) need not lie in R
morphisms: K-linear isometric embeddings g: V → V' with g(L) ⊆ L'; for fixed ambient (V,b), inclusions L ⊆ L'
kind: both-none
paired-with: 034-integral-lattice for lattices of integral scale; functor 034.to-rational-lattices
equality: of lattices in a fixed V as submodules (rational-lattices.equal); isometry of objects; genus as a third relation (lattice-genera); equality is decidable when R has effective ideal arithmetic
forgets-to: rational-lattices.ambient rational-lattices.to-modules
parallel-routes: none


### rational-lattices.lattice
kind: constructor
statement: From (V,b) and generators v_1,…,v_m spanning V, or a pseudo-basis (a_i,x_i) with L = ⊕ a_i x_i, a_i fractional ideals (R Dedekind), the lattice L.
as-functor: Covariant for isometries of V; the poset Lat(V) of lattices in V is directed under inclusion.
why: finitely generated and projective: truth, ℚ ⊂ ℚ is an R-submodule spanning V whose dual is 0
origin: native
compute: Hermite form over a PID, pseudo-Hermite form over Dedekind domains.
engines: Hecke: lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: LatticeWithBasis (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Sage: FreeQuadraticModule_generic_pid.span (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module.html)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat (the abstract lattice) ; new for lattices in a space and pseudo-bases
needs: quadratic-spaces.space 058.finitely-generated
test: ℤ + ½ℤ = ½ℤ in ⟨1⟩. not: ℤ[½] is a ℤ-lattice in ℚ.
from: m:forms:span_of_basis m:forms:ambient_module ; spec 003 FR-002 presentations

### rational-lattices.ambient
kind: functor
statement: (V,b,L) ↦ (V,b); each fibre over (V,b) is the poset Lat(V).
as-functor: Functor to quadratic spaces over K; an isometry g: V → V' acts on fibres by L ↦ g(L), an isomorphism of posets.
why: none
origin: native
compute: Projection.
engines: Hecke: ambient_space (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (projection)
needs: rational-lattices.lattice quadratic-spaces.space
test: L and 2L have the same ambient. not: the ambient determines L up to isometry.
from: m:forms:ambient_vector_space

### rational-lattices.to-modules
kind: functor
statement: (V,b,L) ↦ L ∈ Mod_R, faithful.
as-functor: rational-lattices → finitely generated projective R-modules.
why: none
origin: native
compute: Projection.
engines: none
formal: new (projection)
needs: rational-lattices.lattice
test: A1^# ↦ ℤ. not: full.
from:  ; category structure

### rational-lattices.equal
kind: decision
statement: L = M in V iff L ⊆ M and M ⊆ L; L ⊆ M iff each generator of L has coordinates in R relative to M.
as-functor: Equality in the poset Lat(V).
why: none
origin: native
compute: Canonical (pseudo-)Hermite forms.
engines: Hecke: is_sublattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib Submodule.span_le (inclusion checked on generators), Submodule
needs: rational-lattices.lattice
test: ℤ(1,1)+ℤ(1,−1) = D2. not: isometric lattices of the same V are equal.
from:  ; submodule equality

### rational-lattices.sum
kind: universal
statement: L+M and L∩M are lattices in V (R Dedekind), the join and meet of Lat(V); (L+M)^# = L^#∩M^#, (L∩M)^# = L^#+M^#.
as-functor: Lattice operations, natural for isometries of V.
why: Dedekind: truth, over k[x,y] intersections of finitely generated projectives in V are reflexive, and sums need not be projective (xR+yR)
origin: native
compute: (Pseudo-)Hermite form of stacked generators.
engines: Hecke: intersect (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: mathlib Submodule.mem_inf, Submodule.mem_sup ; new for lattices and their duals
needs: rational-lattices.lattice rational-lattices.dual
test: 4ℤ+6ℤ = 2ℤ. not: (L+M)^# = L^#+M^#.
from: m:forms:sum_by_coefficients_with ; spec 003 lattice algebra

### rational-lattices.dual
kind: universal
statement: L^# = {x ∈ V : b(x,L) ⊆ R}; for a fractional ideal I, L^{#I} = {x : b(x,L) ⊆ I} = I L^#, the I-valued metric dual. L^## = L; L ⊆ M ⇒ M^# ⊆ L^#; (L⊥M)^# = L^#⊥M^#.
as-functor: Order-reversing involution of Lat(V), natural for isometries.
why: projective: truth, L^## is the reflexive hull in general
origin: native
compute: Inverse Gram matrix scaled by I.
engines: Hecke: dual (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: Dual (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.fractionalIdealDual (integral lattices) ; new for lattices in a space and the rules
needs: rational-lattices.lattice 032.riesz-element
test: (2ℤ)^# = ½ℤ in ⟨1⟩. not: L ↦ L^# preserves inclusions.
from: m:forms:discrec m:forms:reciprocal ; spec 003 FR-005 value-lattice dual L^{#I}

### rational-lattices.dual-localization
kind: cell
statement: For a localization or completion R → R', R'⊗L^# = (R'⊗L)^# in V' = K'⊗V, by the canonical map; also K⊗L^# = V.
as-functor: Invertible natural transformation between duality after base change and base change after duality.
why: flat over R: truth, along ℤ → 𝔽_2 no ambient exists
origin: native
compute: Same inverse matrix.
engines: none
formal: mathlib LinearMap.BilinForm.dualSubmodule, IsBaseChange.dual (the dual lattice; base change of the dual of a finite free module) ; new for the comparison in V' over a Dedekind domain
needs: rational-lattices.dual rational-lattices.localize
test: At p = 3, A1^#⊗ℤ_3 = A1⊗ℤ_3. not: at p = 2 also.
from:  ; spec 003 FR-015

### rational-lattices.i-modular
kind: decision
statement: L is I-modular iff L = L^{#I} for a fractional ideal I ≠ 0; then scale(L) = I and vol(L) = I^n. Unimodular is I = R.
as-functor: Full subcategory, closed under ⊥ for fixed I.
why: none
origin: native
compute: Compare dual with I⁻¹L.
engines: Hecke: is_modular (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.IsFractionalIModular
needs: rational-lattices.dual rational-lattices.scale
test: A1 is 2-modular: 2·A1^# = A1. not: A2 is 3-modular (d = 3 ≠ 9).
from:  ; spec 003 FR-005 I-modularity

### rational-lattices.relative-discriminant
kind: universal
statement: For L with b(L,L) ⊆ I, A_L^I = L^{#I}/L with form ([x],[y]) ↦ b(x,y) ∈ K/I and, if N(L) ⊆ 2I, the refinement x ↦ N(x) ∈ K/2I. It is the I-valued defect of λ_b: L → Hom(L,I).
as-functor: Functor Core(I-integral lattices) → torsion R-modules with K/I-valued forms; for I = R it is 034.discriminant-bilinear-form.
why: none
origin: native
compute: Smith or pseudo-Smith form of the relation module.
engines: Hecke: discriminant_group (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.discriminantBilinObject (I = R) ; new for a fractional ideal I
needs: rational-lattices.dual 031.left-defect
test: A1 with I = 2ℤ has A^I = 0. not: A_L^I is independent of I.
from:  ; spec 003 FR-005 relative discriminant A_L^I

### rational-lattices.scale
kind: method
statement: 𝔰(L) = b(L,L)R, 𝔫(L) = N(L)R + 2𝔰(L) (the ideal generated by norms), 𝔳(L) = Λ^n b value ideal, fractional ideals with 2𝔰 ⊆ 𝔫 ⊆ 𝔰 and 𝔳 ⊆ 𝔰^n. 𝔰(L⊥M) = 𝔰(L)+𝔰(M), 𝔫 likewise, 𝔳 multiplicative.
as-functor: Functors Core(rational-lattices) → poset of fractional ideals; L ⊆ M gives 𝔰(L) ⊆ 𝔰(M).
why: none
origin: native
compute: gcd of Gram entries and diagonal.
engines: Hecke: scale, norm, volume (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: Scale, Content (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.scaleIdeal, LeanCategories.Lattices.Valued.normIdeal (integral lattices) ; new for fractional ideals and the volume ideal
needs: rational-lattices.lattice 047.ideal
test: A2: 𝔰 = ℤ, 𝔫 = 2ℤ, 𝔳 = 3ℤ. not: 𝔫 = 𝔰 for even unimodular lattices.
from: m:forms:content m:forms:gcd ; spec 003 FR-018 scale, norm, volume

### rational-lattices.integral
kind: decision
statement: L is integral iff 𝔰(L) ⊆ R iff L ⊆ L^#; even iff 𝔫(L) ⊆ 2R. A nonzero multiple L(r) is integral for some r ∈ R.
as-functor: Full subcategory with functor to IntegralLattice(R), inverse of 034.to-rational-lattices.
why: none
origin: native
compute: Denominators.
engines: Hecke: is_integral (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: IsIntegral (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.isIIntegral_iff_scaleIdeal_le, LeanCategories.Lattices.Valued.isIEven_iff_normIdeal_le (integral lattices) ; new for lattices in a quadratic space
needs: rational-lattices.scale
test: A2^#(3) is integral. not: A2^# is.
from: m:forms:has_integral_Gram_matrix m:forms:is_adjoint

### rational-lattices.scale-space
kind: functor
statement: L^a: the same module in (V, ab) for a ∈ K^×; and 𝔞L ⊂ V for a fractional ideal 𝔞. (𝔞L)^# = 𝔞⁻¹L^#, 𝔰(𝔞L) = 𝔞²𝔰(L), 𝔳(𝔞L) = 𝔞^{2n}𝔳(L), (L^a)^# = a⁻¹L^#, 𝔳(L^a) = a^n𝔳(L), (aR)L ≅ L^{a²} by x ↦ a⁻¹x.
as-functor: Actions of K^× and of the monoid of fractional ideals on Core(rational-lattices).
why: none
origin: native
compute: Scale basis or Gram matrix.
engines: Hecke: rescale (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: ScaledLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.scaleLattice_pairing, LeanCategories.Lattices.Valued.scaleIdeal (scaled form and scale ideal of an integral lattice) ; new for rational lattices, 𝔞L and the formulas for duals and volumes
needs: rational-lattices.scale rational-lattices.dual
test: 2·A1 ≅ A1(4). not: 𝔞L is free whenever L is.
from: m:forms:scale_by_factor m:forms:divide_variable m:forms:multiply_variable ; spec 003 FR-032 twist and ideal multiple laws

### rational-lattices.index
kind: method
statement: For L, M in V the fractional ideal [M:L] with 𝔳(L) = [M:L]²𝔳(M); for L ⊆ M over ℤ it is generated by |M/L|, in general it is the Fitting ideal of M/L. [M:N] = [M:L][L:N].
as-functor: Functor from the codiscrete groupoid on Lat(V) to fractional ideals.
why: Dedekind: truth, invertibility of the index ideal
origin: native
compute: Determinant of a transition matrix.
engines: Magma: Index (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib AddSubgroup.relIndex, ZLattice.covolume_div_covolume_eq_relIndex (index for R = ℤ and L ⊆ M) ; new for the fractional ideal [M:L] over a Dedekind domain
needs: rational-lattices.scale rational-lattices.equal
test: [ℤ²:D2] = 2ℤ. not: M/L is determined by the index.
from:  ; spec 003 FR-010

### rational-lattices.determinant-class
kind: method
statement: For R Dedekind L ≅ R^{n−1} ⊕ 𝔩 with Steinitz class [𝔩] = [Λ^nL] ∈ Cl(R) ≅ Pic(R); L is free iff the class is trivial. [L⊕M] = [L]+[M], [L^#] = −[L] and 2[𝔩] = [𝔳(L)] in Cl(R).
as-functor: Monoidal functor Core(rational-lattices) → Pic(R), L ↦ Λ^nL.
why: Dedekind: truth, projective modules of rank ≥ 2 over higher-dimensional rings need not split off R
origin: native
compute: Pseudo-basis, product of coefficient ideals.
engines: Hecke: pseudo_basis (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.steinitzClass, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.steinitzClass_eq_of_iso ; new for the classification and the sum formula
needs: rational-lattices.lattice rational-lattices.scale 032.determinant-line
test: R = ℤ[√−5], 𝔩 = (2,1+√−5): L = R⊕𝔩 is not free, 𝔩⊕𝔩 ≅ R². not: every lattice over ℤ[√−5] has a basis.
from:  ; spec 003 FR-010, FR-011 Steinitz class, witness (2,1+√−5)

### rational-lattices.localize
kind: functor
statement: For a maximal ideal 𝔭 (or any localization or completion R → R_𝔭) L_𝔭 = R_𝔭⊗L ⊂ V_𝔭. L = ∩_𝔭 L_𝔭 in V, and L_𝔭 = M_𝔭 for all but finitely many 𝔭.
as-functor: Functor to local-lattices for each 𝔭; an isomorphism of posets Lat(V) ≅ {(L_𝔭) : L_𝔭 = M_𝔭 for almost all 𝔭} for a fixed M.
why: Dedekind: truth, over higher-dimensional rings the families over maximal ideals are not finitely supported
origin: native
compute: Gram matrix over the local ring.
engines: Hecke: local_basis_matrix (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: mathlib Localization.AtPrime
needs: rational-lattices.lattice rational-lattices.sum
test: D2 and ℤ² agree at every odd p. not: L ≅ M locally everywhere implies L ≅ M.
from:  ; spec 003 FR-015 places

### rational-lattices.local-modification
kind: universal
statement: Given L, a prime 𝔭 and a lattice M' ⊂ V_𝔭, the unique lattice M ⊂ V with M_𝔭 = M' and M_𝔮 = L_𝔮 for 𝔮 ≠ 𝔭.
as-functor: Fibre of rational-lattices.localize; natural for isometries of V.
why: Dedekind: truth, as rational-lattices.localize
origin: native
compute: Combine 𝔭^k L ⊆ M ⊆ 𝔭^{−k}L.
engines: Sage: local_modification (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Magma: LocalModification (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib Submodule.eq_of_localization₀_maximal (uniqueness, for localizations) ; new for existence and for completions
needs: rational-lattices.localize
test: Modifying ℤ² at 2 to D2⊗ℤ_2 gives D2. not: the modification changes L at 3.
from: m:forms:local_modification

### rational-lattices.neighbours
kind: universal
statement: For 𝔭 a prime, L and M in V are 𝔭-neighbours iff L/(L∩M) ≅ R/𝔭 ≅ M/(L∩M). For L with L_𝔭 unimodular (even if 𝔭|2) the neighbours with the same local type correspond to isotropic lines ℓ in the quadric of L/𝔭L: M = L_ℓ + 𝔭⁻¹x, x a lift of ℓ with N(x) ∈ 2𝔭².
as-functor: A symmetric relation on Lat(V), O(V)-equivariant.
why: 𝔭 with L_𝔭 unimodular (bijection): truth, for degenerate reductions singular points give several or no neighbours
origin: native
compute: Enumerate isotropic lines over R/𝔭 up to O(L).
engines: Sage: TernaryQF.find_p_neighbor_from_vec, QuadraticForm.neighbor_iteration, QuadraticForm.orbits_lines_mod_p (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/ternary_qf.html); Hecke: _neighbours (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ZGenusRep.jl); Magma: Neighbour, Neighbours, NeighbourClosure (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (overlattices of index 𝔭 sublattices)
needs: rational-lattices.localize rational-lattices.local-modification rational-lattices.index
test: The 2-neighbours of ℤ^8 with respect to (1^8) include E8. not: neighbours are always isometric.
from: m:forms:find_p_neighbor_from_vec m:forms:find_primitive_p_divisible_vector__next m:forms:find_primitive_p_divisible_vector__random m:forms:neighbor_iteration m:forms:orbits_lines_mod_p

### rational-lattices.maximal
kind: universal
statement: For a fractional ideal 𝔞, L ⊂ V with ½𝔫(L) ⊆ 𝔞 is 𝔞-maximal iff no larger lattice in V satisfies this. Each such L is contained in an 𝔞-maximal one; all 𝔞-maximal lattices in V form one genus.
as-functor: Subset of Lat(V) stable under O(V).
why: Dedekind with K global (one genus): truth, relies on Hensel's lemma at each completion
origin: native
compute: Prime by prime, adjoining isotropic vectors.
engines: Hecke: maximal_integral_lattice, is_maximal_integral (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new from lean-categories LeanCategories.Lattices.Valued.normIdeal and LeanCategories.Lattices.Valued.Overlattice.lattice (finitely many overlattices above L)
needs: rational-lattices.scale rational-lattices.localize
test: E8 is maximal for 𝔞 = ℤ. not: D8 is.
from: m:forms:maximal_overlattice

### rational-lattices.real-space-lattice
kind: comparison
statement: For R = ℤ and V_ℝ positive definite, L is a discrete cocompact subgroup of V_ℝ with covolume √(det G); conversely a ℤ-lattice in a Euclidean space with rational Gram matrix is a rational lattice.
as-functor: Functor from definite rational lattices to discrete subgroups of Euclidean spaces.
why: positive definite: truth, covolume uses the Euclidean measure (for indefinite forms |det G|^{1/2} with the form's measure)
origin: native
compute: det G exact.
engines: none
formal: mathlib IsZLattice, ZLattice.covolume, ZLattice.covolume_eq_det_inv (lattice in ℝ^ι and covolume as a determinant) ; new for √(det G) and the converse for rational Gram matrices
needs: rational-lattices.lattice 034.determinant
test: covol(A2) = √3. not: covol(L^#) = covol(L).
from:  ; spec 003 covolume, ZLattice comparison
