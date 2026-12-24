# presented-groups: Groups with chosen generators and relators
objects: pairs (X,R) with X a set and R⊆F_Grp(X); the group is ⟨X|R⟩=F_Grp(X)/⟨⟨R⟩⟩
morphisms: homomorphisms ⟨X|R⟩→⟨Y|S⟩, given by words f(x) with f(r)=1 for r∈R, words identified when equal in ⟨Y|S⟩
kind: chosen
paired-with: 013-groups by presented-groups.realize; finite presentability is existence of finite X,R
equality: elements: semidecidable for finite (X,R), undecidable in general (Novikov, Boone); isomorphism and triviality undecidable (Adian, Rabin)
forgets-to: presented-groups.realize generated-groups.forget-to-groups
parallel-routes: to groups by presented-groups.realize and through generated-groups: cell presented-groups.generated-cell (identity components)

### presented-groups.presentation
kind: constructor
statement: From X and R form ⟨X|R⟩ with x↦[x]; the coequalizer of F(R)⇉F(X), r↦r, r↦1.
as-functor: object part.
why: none
origin: native
compute: all; finite lists of relators for algorithms
engines: GAP: FactorGroupFpGroupByRels, FreeGroupOfFpGroup, RelatorsOfFpGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpfp.gd) ; Sage: FinitelyPresentedGroup (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; Sage: relations (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: FpGroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: fp_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl) ; Oscar: relators (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib PresentedGroup, PresentedGroup.toGroup (universal property)
needs: 013.free-group 013.quotient 040.normal-closure
test: ⟨a,b|a²,b²,(ab)³⟩≅S₃. not: X embeds in ⟨X|R⟩ always.
from: api:013-A10 leaf:013-r10 m:groups:FinitelyPresentedGroup m:groups:FinitelyPresentedGroupElement cap:groups.finitely-presented

### presented-groups.realize
kind: functor
statement: (X,R)↦⟨X|R⟩.
as-functor: equivalence of categories to Grp; each G has the presentation on U(G) with its product relations.
why: none
origin: native
compute: all
engines: none
formal: mathlib PresentedGroup.of
needs: presented-groups.presentation
test: ⟨a|⟩=ℤ. not: presentations are invariant.
from: api:013-A10 leaf:013-r10

### presented-groups.generated-cell
kind: cell
statement: (X,R)↦(⟨X|R⟩,X,[−])↦⟨X|R⟩ equals presented-groups.realize.
as-functor: identity 2-cell.
why: none
origin: derived presented-groups.realize generated-groups.forget-to-groups
compute: all
engines: none
formal: mathlib PresentedGroup.closure_range_of
needs: presented-groups.realize generated-groups.generated-group generated-groups.forget-to-groups
test: generators are [x]. not: relators are kept by generated-groups.
from: ; route comparison

### presented-groups.lift
kind: universal
statement: Hom_Grp(⟨X|R⟩,G)≅{a: X→U(G) : ã(r)=1 for r∈R}.
as-functor: the functor G↦solutions of R in G is representable by ⟨X|R⟩.
why: finite R and decidable equality in G to test (computability).
origin: native
compute: evaluation
engines: GAP: GroupHomomorphismByImages (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghom.gd) ; SymPy: homomorphism (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/homomorphisms.py) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: mathlib PresentedGroup.toGroup
needs: presented-groups.presentation 013.free-adjunction
test: S₃→ℤ/2, a,b↦1. not: a↦(123) extends from ⟨a|a²⟩.
from: api:013-A10 leaf:013-r10 m:groups:epimorphisms

### presented-groups.decision-limits
kind: theorem
statement: No algorithm decides, for all finite (X,R): w=1; triviality, finiteness, commutativity, freeness, isomorphism (each Markov property). There is one finite presentation with undecidable word problem and ones with decidable word and undecidable conjugacy problem. Semidecidable: w=1, triviality, isomorphism. Decidable: existence of a surjection onto a given finite group.
as-functor: statement on composites of presented-groups.realize with decisions.
why: these are limits for the entries word problem, order, isomorphism (computability).
origin: native
compute: none for the full category; the subcategories finite, abelian, free, one-relator, automatic, polycyclic, small cancellation have algorithms
engines: none
formal: new
needs: presented-groups.realize
test: for one-relator presentations the word problem is decidable (Magnus). not: enumeration of cosets reports infinite order by itself.
from: ; Novikov 1955, Boone 1958, Adian 1955, Rabin 1958

### presented-groups.coset-enumeration
kind: method
statement: For finite (X,R) and words generating H: the action table of G on H\G, right cosets, of finite index m, i.e. the homomorphism G→S_m.
as-functor: chosen enumeration of 040.cosets for (⟨X|R⟩,H).
why: finite index: necessary and sufficient for termination of the Todd–Coxeter procedure with a fair strategy (computability).
origin: derived presented-groups.realize 040.cosets
compute: Todd–Coxeter HLT, Felsch; no bound on time computable from the input
engines: GAP: CosetTable (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: CosetTableFromGensAndRels (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpfp.gd) ; GAP: FactorCosetAction (https://github.com/gap-system/gap/blob/v4.14.0/lib/factgrp.gd) ; SymPy: coset_enumeration_r, coset_enumeration_c (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/coset_table.py) ; Sage: cosets (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: lean-categories LeanCategories/ForMathlib/CosetTable.lean (a checked table on k points proves index ≤ k, with equality iff the named cosets are distinct) ; new the enumeration that finds the table
needs: presented-groups.presentation 040.cosets 074.g-set
test: ⟨a,b|a²,b²,(ab)³⟩ over ⟨a⟩ gives 3 cosets. not: it halts for H=1 in ℤ.
from: cap:groups.presentation-coset-enumeration api:040-A11 leaf:040-r11 api:013-A17 leaf:013-r17

### presented-groups.order-and-permutation-image
kind: method
statement: |⟨X|R⟩|=index of 1; a faithful permutation or pc copy when finite.
as-functor: composite with 013.order.
why: finite group for termination (computability).
origin: derived presented-groups.realize 013.order
compute: coset enumeration over a cyclic subgroup; abelian invariants show infinity when a zero occurs
engines: GAP: Size (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; GAP: IsomorphismPermGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: order (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; Sage: as_permutation_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: order (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: isomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: new
needs: presented-groups.coset-enumeration
test: ⟨a,b|a³,b³,(ab)²⟩ has order 12. not: finiteness is decidable.
from: m:groups:as_permutation_group cap:groups.finitely-presented

### presented-groups.rewriting
kind: method
statement: Monoid presentation on X⊔X^{-1} with xx^{-1}→1; Knuth–Bendix completion, normal forms, equality.
as-functor: ⟨X|R⟩ as presented monoid.
why: finite complete system (computability).
origin: derived presented-groups.realize presented-monoids.knuth-bendix
compute: polycyclic, small cancellation, many Coxeter presentations
engines: GAP: IsomorphismFpMonoid (https://github.com/gap-system/gap/blob/v4.14.0/lib/fpmon.gd) ; GAP: KnuthBendixRewritingSystem (https://github.com/gap-system/gap/blob/v4.14.0/lib/kbsemi.gd) ; GAP kbmag: KBMAGRewritingSystem (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd) ; Sage: rewriting_system, RewritingSystem (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: make_confluent (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: new
needs: presented-monoids.knuth-bendix presented-monoids.normal-form
test: ⟨a,b|ab=ba⟩ has a complete system on a^{±},b^{±}. not: a solvable word problem gives a finite complete system.
from: ; owner presented-monoids

### presented-groups.automatic-structure
kind: method
statement: Word acceptor and multiplier automata for (G,X): decide equality, finiteness, order, growth; word-hyperbolic groups are automatic and Dehn's algorithm solves the word problem.
as-functor: extra data on (G,X).
why: the property is needed: the Heisenberg group is not automatic (truth).
origin: native
compute: search by Knuth–Bendix with verification of axioms
engines: GAP kbmag: AutomaticStructure, WordAcceptor, GeneralMultiplier (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd)
formal: new
needs: presented-groups.rewriting
test: ℤ², braid groups, hyperbolic groups. not: SL₃(ℤ) is automatic.
from: ; Epstein et al.

### presented-groups.tietze
kind: method
statement: Moves: add or remove a consequence relator; add x with x=w or remove such x. Two finite presentations define isomorphic groups iff a finite sequence links them; each sequence gives an isomorphism.
as-functor: isomorphisms in the category; words as lists of nonzero integers (letter i for x_i, −i for its inverse).
why: none
origin: native
compute: applying moves; heuristic simplification
engines: GAP: SimplifiedFpGroup, PresentationFpGroup, TzGo (https://github.com/gap-system/gap/blob/v4.14.0/lib/tietze.gd) ; Sage: simplified, simplification_isomorphism, Tietze (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: simplify_presentation (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py) ; Oscar: simplified_fp_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: new
needs: presented-groups.lift
test: ⟨a,b|b=a²⟩→⟨a|⟩. not: simplification finds the trivial presentation whenever the group is trivial.
from: m:groups:Tietze m:groups:simplified m:groups:simplification_isomorphism m:groups:sorted_presentation m:groups:tuple

### presented-groups.abelian-invariants
kind: method
statement: ⟨X|R⟩^{ab}=ℤ^{(X)}/⟨exponent sums of r⟩; invariants by Smith form.
as-functor: 013.abelianization∘presented-groups.realize.
why: finite X,R (computability).
origin: derived presented-groups.realize 013.abelianization
compute: all finite presentations
engines: GAP: AbelianInvariants (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: abelian_invariants, abelianization_map (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py) ; SymPy: abelian_invariants (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: new
needs: 013.abelianization matrices-r.smith-form
test: ⟨a,b|a²,b³⟩: ℤ/6. not: invariants (0,0) force G=ℤ².
from: m:groups:abelian_invariants m:groups:abelianization_map m:groups:abelianization_to_algebra

### presented-groups.reidemeister-schreier
kind: method
statement: From (X,R) and H of finite index with Schreier transversal T: generators γ(t,x), relators trt^{-1} rewritten; the inclusion H→G by words.
as-functor: pullback of a presentation along finite coverings of the presentation complex.
why: finite index for a finite result (computability).
origin: native
compute: from the coset table; then presented-groups.tietze
engines: GAP: PresentationSubgroupRrs, PresentationNormalClosureRrs (https://github.com/gap-system/gap/blob/v4.14.0/lib/sgpres.gd) ; GAP: IsomorphismFpGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; SymPy: reidemeister_presentation, subgroup (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: mathlib Subgroup.closure_mul_image_eq (Schreier's lemma: the elements γ(t,x) generate H) ; new the rewritten relators and the resulting presentation
needs: presented-groups.coset-enumeration generated-groups.schreier-lemma
test: the kernel of ⟨a,b|a²,b²⟩→ℤ/2, a,b↦1, is ℤ. not: finitely generated subgroups of finitely presented groups are finitely presented.
from: ; Mathlib has only the generator part

### presented-groups.low-index-subgroups
kind: method
statement: All conjugacy classes of subgroups H with [G:H]≤n; equivalently transitive actions of degree ≤n, surjections to finite groups.
as-functor: set of isomorphism classes of transitive G-sets.
why: finitely generated: F(ℕ) has infinitely many subgroups of index 2 (truth); finite R for the search (computability).
origin: native
compute: backtrack on partial coset tables (Sims)
engines: GAP: LowIndexSubgroupsFpGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grpfp.gd) ; GAP: GQuotients (https://github.com/gap-system/gap/blob/v4.14.0/lib/morpheus.gd) ; Oscar: low_index_subgroup_classes (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; SymPy: low_index_subgroups (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/fp_groups.py)
formal: lean-categories LeanCategories/Algebra/SubgroupFiniteness.lean (a finitely generated group has finitely many subgroups of each finite index, by actions on Fin m) ; new the enumeration up to conjugacy
needs: presented-groups.coset-enumeration 074.cosets-as-g-sets
test: F₂ has 3 subgroups of index 2. not: ℤ has 2 subgroups of index 3.
from: ; Sims

### presented-groups.p-and-nilpotent-quotients
kind: method
statement: Largest quotient of p-class c, of nilpotency class c, solvable quotients of given shape, with epimorphism to a pc group.
as-functor: ⟨X|R⟩→G/P_{c+1}(G), G/γ_{c+1}(G).
why: finite X (computability).
origin: derived presented-groups.realize 040.lower-central-series
compute: p-covering and collection; all finite presentations and each c
engines: GAP: PQuotient, EpimorphismPGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/pquot.gd) ; GAP: EpimorphismSolvableQuotient, SolvableQuotient (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppcfp.gd) ; GAP anupq: Pq (https://github.com/gap-packages/anupq/blob/cb0223247a04/lib/anupq.gd) ; GAP nq: NilpotentQuotient, NqEpimorphismNilpotentQuotient (https://github.com/gap-packages/nq/blob/c98b426de452/gap/nq.gd)
formal: mathlib Subgroup.lowerCentralSeries (the subgroup γ_{c+1}) ; new the universal property of the quotients and the lower exponent-p series and the computation from (X,R)
needs: 040.lower-central-series 040.p-central-and-jennings-series polycyclic-groups.pc-group
test: F₂/γ_3 is the Heisenberg group over ℤ. not: a group with trivial nilpotent quotients is trivial.
from: ; Macdonald, Newman, O'Brien, Nickel

### presented-groups.one-relator
kind: theorem
statement: ⟨X|r⟩: Freiheitssatz (letters omitting one letter of cyclically reduced r generate freely), decidable word problem, torsion only from r=s^m.
as-functor: subcategory with |R|=1.
why: one relator (truth: fails for two).
origin: native
compute: Magnus rewriting through HNN extensions
engines: none
formal: new
needs: presented-groups.presentation 013.hnn-extension
test: a generates freely in ⟨a,b|[a,b]⟩. not: b²=1 in ⟨a,b|a²b²⟩.
from: ; Magnus

### presented-groups.alexander-matrix
kind: method
statement: (∂r_i/∂x_j) in ℤ[G], or in ℤ[G^{ab}] after abelianization; the relation module resolution ℤ[G]^R→ℤ[G]^X→ℤ[G]→ℤ is exact.
as-functor: (X,R)↦chain complex of the universal cover of the presentation 2-complex.
why: finite X,R for a finite matrix (computability).
origin: native
compute: over ℤ[ℤ^n] Laurent polynomials for free G^{ab}; with torsion in the group algebra
engines: Sage: alexander_matrix, abelian_alexander_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py)
formal: lean-categories LeanCategories/Topology/CayleyComplexData.lean (index sets of the cells of the Cayley complex) ; new Fox derivatives and the chain complex and its exactness
needs: 013.fox-derivative presented-groups.abelian-invariants 076.monoid-algebra
test: ⟨a,b|aba=bab⟩: entries give t²−t+1 up to units. not: the matrix itself is an invariant of G.
from: m:groups:alexander_matrix m:groups:abelian_alexander_matrix

### presented-groups.characteristic-varieties
kind: method
statement: V_k={ρ∈Hom(G,𝕂^×): dim H^1(G;𝕂_ρ)≥k}, zero sets of the elementary ideals of the abelianized Alexander matrix away from ρ=1.
as-functor: G↦closed subschemes of the character torus, contravariant for isomorphisms.
why: finitely generated for finite dimension; algebraically closed 𝕂 for point description (truth).
origin: native
compute: minors and primary decomposition
engines: Sage: characteristic_varieties (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented.py)
formal: new
needs: presented-groups.alexander-matrix 088.characters
test: F₂: V_1 is the whole torus. not: V_1(ℤ²) is the whole torus (it is {1}).
from: m:groups:characteristic_varieties

### presented-groups.cohomology-from-presentation
kind: method
statement: H^1, H_1 and the Hopf formula for H_2; aspherical presentations (one-relator without proper power, small cancellation) give full resolutions.
as-functor: truncation of 013.classifying-space-invariants.
why: asphericity for degrees >2 (truth).
origin: native
compute: linear algebra for coefficients of finite rank with given action
engines: GAP hap: ResolutionAsphericalPresentation (https://github.com/gap-packages/hap/blob/cdbd12785b7d/lib/hap.gd)
formal: mathlib groupHomology ; new for the formulas from a presentation
needs: presented-groups.alexander-matrix 013.classifying-space-invariants
test: the torus relator [a,b] is aspherical. not: ⟨a|a²⟩ is.
from: ; Lyndon

### presented-groups.product-presentations
kind: comparison
statement: ⟨X|R⟩∗⟨Y|S⟩=⟨X⊔Y|R⊔S⟩; × adds [x,y]; semidirect N⋊H adds hnh^{-1}=h·n; extensions add relators with kernel words; amalgams and HNN as in 013; pushouts add f(a)=g(a).
as-functor: presented-groups.realize carries these to the colimits and products of Grp.
why: finitely many generators for finite outputs (computability).
origin: native
compute: all
engines: GAP: DirectProduct, FreeProduct (https://github.com/gap-system/gap/blob/v4.14.0/lib/gprd.gd) ; Sage: direct_product, semidirect_product (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py)
formal: mathlib PresentedGroup.coprodPresentations (free product), HNNExtension, Monoid.PushoutI ; new presentations of direct and semidirect products and extensions and amalgams
needs: presented-groups.realize 013.coproduct 013.colimit operator-groups.semidirect
test: ℤ²=⟨a,b|[a,b]⟩. not: ∏_ℕℤ is generated by the factor generators.
from: api:013-A13 leaf:013-r13 api:013-A15 leaf:013-r15

### presented-groups.named-presentations
kind: constructor
statement: Cyclic ⟨a|a^n⟩; dihedral ⟨a,b|a^n,b²,(ab)²⟩; dicyclic ⟨a,b|a^{2n},b²a^{-n},b^{-1}aba⟩, n=2 quaternion; symmetric (Coxeter); alternating (Carmichael); Klein four; binary dihedral; discrete Heisenberg over ℤ or ℤ/p; finitely generated abelian; cactus.
as-functor: functions from parameters; with isomorphisms to the permutation and matrix models.
why: none
origin: native
compute: all parameters in range (n≥1; alternating n≥3)
engines: Sage: CyclicPresentation, DihedralPresentation, DiCyclicPresentation, SymmetricPresentation, AlternatingPresentation, KleinFourPresentation, QuaternionPresentation, BinaryDihedralPresentation, FinitelyGeneratedHeisenbergPresentation, FinitelyGeneratedAbelianPresentation, CactusPresentation (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/finitely_presented_named.py) ; GAP: DicyclicGroup, DihedralGroup (https://github.com/gap-system/gap/blob/v4.14.0/grp/basic.gd)
formal: mathlib DihedralGroup (the group), QuaternionGroup (the group), CoxeterMatrix.A (with CoxeterMatrix.Group) ; new the presentations and their isomorphisms with the models
needs: presented-groups.presentation
test: dihedral n=4 has order 8. not: ⟨a,b|a⁴,b²,(ab)²⟩≅Q₈.
from: cap:groups.named-presentations m:groups:CyclicPresentation m:groups:DihedralPresentation m:groups:DiCyclicPresentation m:groups:SymmetricPresentation m:groups:AlternatingPresentation m:groups:KleinFourPresentation m:groups:QuaternionPresentation m:groups:BinaryDihedralPresentation m:groups:FinitelyGeneratedHeisenbergPresentation m:groups:FinitelyGeneratedAbelianPresentation m:groups:CactusPresentation

### presented-groups.presentation-from-group
kind: method
statement: From a group with solved word problem and generators a finite presentation: finite groups by stabilizer chain or composition series; polycyclic by relative relations.
as-functor: section of presented-groups.realize on objects, chosen; natural for no nontrivial maps.
why: finite presentability: ℤ/2≀ℤ has none (truth).
origin: native
compute: finite groups; polycyclic; ℤ-matrix groups SL_n(ℤ) by known theorems
engines: GAP: IsomorphismFpGroup, IsomorphismFpGroupByGenerators (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: as_finitely_presented_group (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: presentation, strong_presentation (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py) ; Oscar: isomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/homomorphisms.jl)
formal: mathlib Group.IsFinitelyPresented (the predicate), Group.IsFinitelyPresented.instOfFinite (existence for finite groups), Group.Presentation.presentedGroupEquiv ; new the computation and polycyclic groups
needs: presented-groups.realize generated-groups.to-presentation-surjection
test: S₃ on (12),(23): a²,b²,(ab)³. not: each finitely generated group is finitely presented.
from: m:groups:as_finitely_presented_group
