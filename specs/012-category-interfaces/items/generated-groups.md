# generated-groups: Groups with chosen generators
objects: triples (G,S,a) with a: S→U(G) whose image generates G; S any set; equivalently surjections F_Grp(S)→G
morphisms: group homomorphisms G→H (no condition on generators); the wide subcategory of label-preserving maps is (G,S,a)→(H,T,b) with k: S→T and f a=b k
kind: chosen
paired-with: 010.finitely-generated groups when S is finite: existence only
equality: elements: in G; morphisms: on S; two generating families are different objects over one G
forgets-to: generated-groups.forget-to-groups generated-groups.to-presentation-surjection
parallel-routes: to sets by S and by U(G): two functors generated-groups.labels generated-groups.forget-to-groups

### generated-groups.generated-group
kind: constructor
statement: (G,S,a) with ⟨a(S)⟩=G.
as-functor: object part.
why: none
origin: native
compute: given a family in any G take the generated subgroup with it
engines: GAP: GroupWithGenerators, GeneratorsOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: gens, ngens (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Sage: group_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/cactus_group.py) ; Oscar: gens (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl) ; SymPy: generators (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Group.Generators
needs: 013.group 040.generated
test: (S₃,{(12),(123)}). not: ({1}⊂ℤ,2).
from: op:groups:Groups.ParentMethods.group_generators m:groups:group_generators m:groups:gens m:groups:ngens m:groups:gen

### generated-groups.forget-to-groups
kind: functor
statement: (G,S,a)↦G; equivalence of categories on all homomorphisms since each G has the family S=U(G).
as-functor: fully faithful and essentially surjective.
why: none
origin: native
compute: all
engines: none
formal: new
needs: generated-groups.generated-group
test: homomorphisms are the same. not: S is determined by G.
from: ; chosen versus existing generators

### generated-groups.labels
kind: functor
statement: (G,S,a)↦S on label-preserving morphisms.
as-functor: functor from the wide subcategory to Set.
why: none
origin: native
compute: all
engines: none
formal: new
needs: generated-groups.generated-group
test: a: S→U(G) is natural there. not: conjugation by g preserves labels.
from: ; generator families

### generated-groups.to-presentation-surjection
kind: functor
statement: π: F_Grp(S)→G with kernel the relation subgroup; words evaluate to elements.
as-functor: label-preserving morphisms → squares in Arr(Grp).
why: none
origin: native
compute: evaluation of words
engines: GAP: EpimorphismFromFreeGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/ghomfp.gd) ; GAP: MappedWord (https://github.com/gap-system/gap/blob/v4.14.0/lib/word.gd) ; Oscar: epimorphism_from_free_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/sub.jl) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group_gap.py)
formal: mathlib Group.Generators.lift, Group.Generators.lift_surjective
needs: generated-groups.generated-group 013.free-adjunction 013.kernel
test: for ℤ/3 with one generator ker π=⟨a³⟩. not: π is injective for ℤ² on 2 generators.
from: api:013-A16 leaf:013-r16 api:013-A10 leaf:013-r10

### generated-groups.factorization
kind: method
statement: A word in S⊔S^{-1} with given value g; the set of all is a coset of ker π; with finite S a shortest word and the word length |g|_S.
as-functor: section of π on underlying sets; no homomorphism.
why: membership and order bounds; shortest words for finite S by search in the Cayley graph (computability: NP-hard for permutation groups).
origin: native
compute: stabilizer chain with words; breadth-first search
engines: GAP: Factorization (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP: PreImagesRepresentative (https://github.com/gap-system/gap/blob/v4.14.0/lib/mapping.gd) ; Sage: word_problem (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/abelian_gps/abelian_group.py) ; SymPy: generator_product (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Group.Generators.wordLength, Group.Generators.IsGeodesic, Group.Generators.exists_isGeodesic; new a function that chooses the word, and the coset description
needs: generated-groups.to-presentation-surjection 040.membership
test: (13)=(12)(23)(12). not: the shortest word is unique.
from: m:groups:word_problem cap:groups.order-and-membership

### generated-groups.cayley-graph
kind: functor
statement: Vertices U(G), edges g→ga(s) labelled s; G acts by left translation freely; connected (as undirected graph) since S generates.
as-functor: label-preserving category→labelled graphs with G-action.
why: finite S for local finiteness (truth).
origin: native
compute: balls of any radius with a solved word problem
engines: Sage: cayley_graph (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/semigroups.py)
formal: mathlib Quiver.SchreierGraph (a labelled quiver for a monoid that acts on V), SimpleGraph.mulCayley (the undirected graph without labels); new the free action of G and connectedness
needs: generated-groups.generated-group 074.free
test: S₃ on {(12),(123)} has 6 vertices, 12 arrows. not: isomorphic Cayley graphs give isomorphic groups.
from: ; Mathlib/GroupTheory/Schreier.lean neighbourhood, quiver version

### generated-groups.growth
kind: method
statement: β(n)=|{g: |g|_S≤n}|, growth type up to linear rescaling independent of finite S; polynomial iff virtually nilpotent (Gromov).
as-functor: invariant of (G,S), type an invariant of G.
why: finite S: otherwise β=∞ (truth).
origin: native
compute: automatic groups: rational series from the word acceptor; nilpotent groups: degree Σi·rank(γ_i/γ_{i+1})
engines: GAP kbmag: GrowthFunction (https://github.com/gap-packages/kbmag/blob/833e92bb75cb/gap/kbsmg.gd) ; GAP: GrowthFunctionOfGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: new (from mathlib Group.Generators.wordLength)
needs: generated-groups.factorization
test: ℤ²: β(n)=2n²+2n+1. not: F₂ has polynomial growth.
from: ; Bass, Gromov

### generated-groups.minimal-generators
kind: method
statement: d(G)=least |S|; a minimal generating set (irredundant) and one of least size; for p-groups d(G)=dim G/Φ(G) (Burnside).
as-functor: d: Core(Grp)→cardinals, decreasing under quotients.
why: finite G for computation (computability); finite p-group for the basis theorem that all irredundant generating sets have size d(G) (truth: ℤ/6 has {1} and {2,3}).
origin: native
compute: finite groups through chief series
engines: GAP: MinimalGeneratingSet, SmallGeneratingSet, RankPGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; Sage: minimal_generating_set, gens_small (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; Oscar: minimal_size_generating_set, small_generating_set (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/GAPGroups.jl)
formal: mathlib Group.rank (finitely generated G), frattini_nongenerating; new the theorem of Burnside for p-groups
needs: generated-groups.generated-group 040.frattini
test: d(S_n)=2 for n≥3. not: subgroups H satisfy d(H)≤d(G).
from: m:groups:minimal_generating_set m:groups:gens_small

### generated-groups.schreier-lemma
kind: theorem
statement: For H≤G with right transversal T∋1 (G=⊔Ht), \overline{g}∈T the representative of Hg: H is generated by ts\overline{ts}^{-1}, t∈T,s∈S; hence d(H)≤1+[G:H](d(G)−1) for finite index.
as-functor: (G,S)×(H,T)→generated group (H,T×S).
why: finite index for finite output (computability).
origin: native
compute: with coset action
engines: SymPy: schreier_sims (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: mathlib Subgroup.closure_mul_image_eq, Subgroup.rank_le_index_mul_rank (d(H) ≤ [G:H]·d(G)); new the bound 1+[G:H](d(G)−1)
needs: generated-groups.generated-group 040.transversal
test: index 2 in F₂: 3 generators. not: infinite index subgroups of finitely generated groups are finitely generated.
from: ; Mathlib/GroupTheory/Schreier.lean

### generated-groups.random-elements
kind: method
statement: Product replacement and random subproducts give sequences of elements of G; no exact uniformity; with a stabilizer chain or pc sequence uniform sampling.
as-functor: Markov kernel on U(G) given (G,S) and a random source; not a function.
why: finite G for uniform distribution (truth).
origin: native
compute: finite
engines: GAP: PseudoRandom, Random (https://github.com/gap-system/gap/blob/v4.14.0/lib/coll.gd) ; Sage: random_element (https://github.com/sagemath/sage/blob/10.9/src/sage/groups/perm_gps/permgroup.py) ; SymPy: random_pr (https://github.com/sympy/sympy/blob/1.14.0/sympy/combinatorics/perm_groups.py)
formal: new
needs: generated-groups.generated-group 005.cardinality
test: uniform on S₃ gives probability 1/6. not: product replacement is exactly uniform.
from: m:groups:random_element

### generated-groups.finitely-generated
kind: decision
statement: G has a finite generating family; no family is chosen. The full subcategory of these groups is the essential image of the finite families under generated-groups.forget-to-groups. It is closed under quotients, extensions and subgroups of finite index, and not under subgroups.
as-functor: isomorphism-invariant property of groups; inherited along surjections.
why: finite index: the commutator subgroup of a free group on two letters has infinite index and is not finitely generated (truth).
origin: native
compute: not computable: a multiplication program does not reveal generators. A listed finite family is a proof.
engines: none
formal: mathlib Group.FG, Group.fg_iff_nonempty_finite_generators
needs: generated-groups.generated-group 040.subgroup
test: ℚ is not finitely generated. not: the commutator subgroup of the free group on two letters is finitely generated.
from: ; Mathlib GroupTheory/Finiteness
