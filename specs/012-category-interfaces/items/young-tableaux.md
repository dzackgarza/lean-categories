# young-tableaux: Young tableaux
objects: Fillings of a (skew, shifted, or tuple) diagram by a totally ordered alphabet: chosen data of shape and entries. Semistandard: rows weakly, columns strictly increasing; standard: bijective with [n].
morphisms: Jeu de taquin equivalences (plactic), restriction to intervals of entries, and transposition of standard tableaux.
kind: chosen
paired-with: none
equality: Same shape and entries.
forgets-to: integer-partitions.partition words.word
parallel-routes: none

### young-tableaux.tableau
kind: constructor
statement: From rows, from shape and reading word, from chain of shapes, expression; row and column reading words; restriction, entries, weight, conjugate, 180° rotation; predicates for row, column increasing or strict.
as-functor: Chains in Young's lattice ↔ standard and semistandard tableaux.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.tableau {Tableau, Tableaux, from_chain, from_shape_and_word} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.combinat.tableau Tableau.{shape, weight, to_word_by_row, to_word_by_column, to_chain, conjugate, restrict, is_semistandard, is_standard}; Oscar: young_tableau (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/tableaux.jl); Macaulay2: readingWord (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SpechtModule.m2)
formal: mathlib YoungDiagram, YoungDiagram.transpose, SemistandardYoungTableau (straight shape, entries natural numbers) ; new (skew, shifted and tuple shapes, reading words, other alphabets)
needs: integer-partitions.young-lattice
test: rows (1,2),(3): word 312; not: conjugate of semistandard is semistandard.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.tableau *

### young-tableaux.standard
kind: constructor
statement: SYT(λ): maximal chains ∅ → λ; count n!/Πh; descents, major index; Bruhat or dominance order; next; uniform random by hook walk; row standard ones; for skew, tuple shapes too.
as-functor: Functor to paths of Young's graph; residue sequences.
why: none
origin: native
compute: hook formula, enumeration
engines: Sage: sage.combinat.tableau {StandardTableaux, StandardTableau, RowStandardTableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.combinat.tableau StandardTableau.{promotion, standard_descents, standard_major_index, dominates}, sage.combinat.tableau_tuple {StandardTableauTuples, TableauTuple} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau_tuple.html); Oscar: standard_tableaux (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/tableaux.jl), number_of_standard_tableaux; Macaulay2: standardTableaux (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SpechtModule.m2)
formal: new
needs: young-tableaux.tableau integer-partitions.cells-arms-legs-hooks
test: f^{(2,2)} = 2; not: f^{(3,2)} = 6 (it is 5).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.tableau_tuple *

### young-tableaux.semistandard
kind: constructor
statement: SSYT(λ,μ), counts Kostka K_{λμ}; with entries ≤ n count by hook content formula; bijection with Gelfand-Tsetlin patterns; enumeration by weight.
as-functor: Weight function; symmetric in μ (Bender-Knuth).
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.tableau {SemistandardTableaux, SemistandardTableau} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.combinat.sf.sfa zee (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/sf/sfa.html), sage.combinat.tableau Tableau.{to_Gelfand_Tsetlin_pattern, bender_knuth_involution}; Oscar: semistandard_tableaux (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/tableaux.jl)
formal: mathlib SemistandardYoungTableau (the type for one shape) ; new (weights, counts and the bijection with patterns)
needs: young-tableaux.tableau
test: K_{(2,1),(1,1,1)} = 2; not: K_{λμ} ≠ 0 implies μ ⊵ λ.
from: cap:combinatorics.enumeration-and-structures

### young-tableaux.skew-tableaux
kind: constructor
statement: Fillings of λ/μ, ribbons, standard, semistandard; chains μ → λ; rectification by slides; conversion to words; count by determinant (Aitken).
as-functor: Intervals of Young's lattice.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.skew_tableau {SkewTableau, SkewTableaux, SemistandardSkewTableaux, StandardSkewTableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/skew_tableau.html), sage.combinat.skew_tableau SkewTableau.{rectify, slide, backward_slide, to_chain}, sage.combinat.ribbon_shaped_tableau {RibbonShapedTableau, StandardRibbonShapedTableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ribbon_shaped_tableau.html)
formal: new
needs: young-tableaux.tableau integer-partitions.skew-partition
test: rectification does not depend on the order of slides; not: rectification preserves shape.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.skew_tableau * combinat.ribbon_shaped_tableau *

### young-tableaux.rsk
kind: map
statement: Bijection between N-matrices (generalized biwords) and pairs (P,Q) of SSYT of the same shape; inverse; S_n case; dual RSK, coRSK, Burge, Hecke, super, star, Edelman-Greene insertions as variants; shape by Greene's theorem.
as-functor: Natural for restriction to intervals of letters; transposing the matrix exchanges P and Q.
why: none
origin: native
compute: insertion
engines: Sage: sage.combinat.rsk {RSK, RSK_inverse, RuleRSK, RuleDualRSK, RuleCoRSK, RuleHecke, RuleSuperRSK, RuleStar} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rsk.html), sage.combinat.tableau Tableau.{schensted_insert, bump, insert_word} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.combinat.permutation Permutation.{robinson_schensted, left_tableau, right_tableau} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/permutation.html); Oscar: schensted (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/EnumerativeCombinatorics/tableaux.jl)
formal: new
needs: young-tableaux.semistandard permutations.permutation
test: Σ(f^λ)² = n!; not: P(σ) determines σ.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.rsk *

### young-tableaux.edelman-greene
kind: map
statement: Coxeter-Knuth insertion: reduced words of w ↔ pairs (P increasing with reduced reading word of w, Q standard); for w_0 all staircase standard tableaux; coefficients of Stanley functions.
as-functor: Bijection natural for w; fibres of P are Coxeter-Knuth classes.
why: none
origin: native
compute: insertion
engines: Sage: sage.combinat.rsk RuleEG (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/rsk.html)
formal: new
needs: young-tableaux.rsk permutations.reduced-words
test: w_0 ∈ S_4 has 16 = f^{(3,2,1)} reduced words; not: every w has one P-tableau.
from: cap:combinatorics.enumeration-and-structures

### young-tableaux.plactic
kind: constructor
statement: Knuth relations yzx ≡ yxz (x<y≤z), xzy ≡ zxy (x≤y<z); plactic monoid ≅ SSYT with insertion product; jeu de taquin; cocharge, catabolism, atoms, keys.
as-functor: Quotient of the free monoid; functor on order-preserving injections of alphabets.
why: none
origin: native
compute: insertion
engines: Sage: sage.combinat.tableau Tableau.{slide_multiply, bump_multiply, charge, cocharge, catabolism, atom, left_key_tableau, right_key_tableau, symmetric_group_action_on_values} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.monoids.hypoplactic_monoid HypoplacticMonoid (https://github.com/sagemath/sage/tree/10.9/src/sage/monoids)
formal: new
needs: young-tableaux.rsk 012.free-monoid
test: each class contains one tableau word; not: 121 ≡ 112.
from: cap:combinatorics.enumeration-and-structures cap:monoids.word-quotients

### young-tableaux.promotion-evacuation
kind: map
statement: Schützenberger promotion ∂, evacuation ε on standard and on semistandard tableaux with entries ≤ n; ε² = 1, ε∂ε = ∂^{-1}; K-versions for increasing tableaux; local rules on path tableaux, cactus group action, commutor, friezes.
as-functor: Action of the cactus group J_n, natural for crystals.
why: none
origin: native
compute: growth diagrams
engines: Sage: sage.combinat.tableau Tableau.{promotion, promotion_inverse, evacuation, schuetzenberger_involution} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html), sage.combinat.tableau IncreasingTableau.{K_promotion, K_evacuation, K_bender_knuth}, sage.combinat.path_tableaux.path_tableau {PathTableau, PathTableaux, CylindricalDiagram} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/path_tableaux/path_tableau.html), sage.combinat.path_tableaux.frieze FriezePattern (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/path_tableaux/frieze.html)
formal: new
needs: young-tableaux.standard highest-weight-crystals.lusztig-involution
test: ∂^{ab} = 1 on SYT(a^b); not: ∂^n = 1 for every shape of size n.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.path_tableaux.* *

### young-tableaux.littlewood-richardson
kind: method
statement: LR tableaux of shape λ/μ and weight ν: reverse reading word lattice; number c^λ_{μν}; Knutson-Tao puzzles (also equivariant, K-theoretic, two-step rules).
as-functor: Structure constants of Sym and Gr cohomology.
why: none
origin: native
compute: search
engines: Sage: sage.combinat.lr_tableau {LittlewoodRichardsonTableaux, is_littlewood_richardson} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/lr_tableau.html), sage.combinat.knutson_tao_puzzles KnutsonTaoPuzzleSolver (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/knutson_tao_puzzles.html), sage.combinat.knutson_tao_puzzles KnutsonTaoPuzzleSolver.structure_constants, sage.libs.lrcalc.lrcalc {lrcoef, mult, skew} (https://github.com/sagemath/sage/tree/10.9/src/sage/libs/lrcalc)
formal: new
needs: young-tableaux.skew-tableaux
test: c^{(3,2,1)}_{(2,1),(2,1)} = 2; not: c ≤ 1 for all triples of size ≤ 6.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.lr_tableau * combinat.knutson_tao_puzzles *

### young-tableaux.growth-diagrams
kind: constructor
statement: Local rules on dual graded graphs (P-graph, Q-graph): fillings ↔ pairs of chains; rules for RSK, Burge, shifted shapes, binary words, sylvester, Young-Fibonacci, domino, LLMS.
as-functor: Functor from filled skew shapes to labelled boundaries; bijective when graphs are dual with r = 1.
why: none
origin: native
compute: local rules
engines: Sage: sage.combinat.growth {GrowthDiagram, Rules, RuleRSK, RuleShiftedShapes, RuleSylvester, RuleDomino} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/growth.html)
formal: new
needs: young-tableaux.rsk
test: Young's lattice self-dual gives RSK; not: every pair of graded graphs has a rule.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.growth *

### young-tableaux.ribbon-and-kstrong
kind: constructor
statement: k-ribbon tableaux with spin and cospin, as multi-tableaux by quotient; semistandard tuples with inversions (LLT); strong and weak k-tableaux on (k+1)-cores with k-charge.
as-functor: Quotient map is a bijection for shapes with empty core.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.ribbon_tableau {RibbonTableaux, RibbonTableau, MultiSkewTableaux, spin_polynomial, cospin_polynomial} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/ribbon_tableau.html), sage.combinat.k_tableau {StrongTableau, StrongTableaux, WeakTableau, WeakTableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/k_tableau.html)
formal: new
needs: integer-partitions.cores
test: domino tableaux of (2,2): 2; not: every partition of 2k has a k-ribbon tableau.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.ribbon_tableau * combinat.k_tableau *

### young-tableaux.other-tableaux
kind: constructor
statement: Shifted primed tableaux (Schur P, Q; crystal), super tableaux, composition tableaux, quasi-ribbon tableaux (hypoplactic), set-valued through K-insertion, row standard tuples.
as-functor: Families over Par, strict partitions or compositions.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.shifted_primed_tableau {ShiftedPrimedTableaux, ShiftedPrimedTableau} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/shifted_primed_tableau.html), sage.combinat.super_tableau {SemistandardSuperTableaux, StandardSuperTableaux} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/super_tableau.html), sage.combinat.composition_tableau {CompositionTableaux, CompositionTableau} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/composition_tableau.html), sage.combinat.quasi_ribbon_tableau {QuasiRibbonTableaux, QuasiRibbonTableau} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/quasi_ribbon_tableau.html)
formal: new
needs: young-tableaux.tableau
test: shifted staircase (2,1) has 1 standard tableau; not: shifted shapes allow equal parts.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.shifted_primed_tableau * combinat.super_tableau * combinat.composition_tableau * combinat.quasi_ribbon_tableau *

### young-tableaux.residues-and-tabloids
kind: method
statement: Residue sequences for quantum characteristic e and multicharge, tableaux with given residue sequence, degree and codegree (Brundan-Kleshchev-Wang), Garnir tableaux; stabilizers.
as-functor: Grading function on standard tableaux.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.tableau_residues {ResidueSequence, ResidueSequences} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau_residues.html), sage.combinat.tableau Tableau.{residue_sequence, degree, codegree, row_stabilizer, column_stabilizer} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/tableau.html)
formal: new
needs: young-tableaux.standard
test: degree + codegree = defect; not: residue sequence determines the tableau.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.tableau_residues *

### young-tableaux.tabloids
kind: constructor
statement: Row-equivalence classes of bijective fillings of λ: S_n/S_λ; order; polytabloid support. Their number is the multinomial coefficient n!/(λ_1!λ_2!…); the span is the permutation module M^λ.
as-functor: S_n-set; functor on Young subgroups inclusions.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.specht_module TabloidModule (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/specht_module.html); Macaulay2: tabloids (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SpechtModule.m2)
formal: new
needs: young-tableaux.tableau
test: 3 tabloids of shape (2,1); not: tabloids of shape λ are as many as standard tableaux.
from: cap:combinatorics.enumeration-and-structures

### young-tableaux.hillman-grassl
kind: map
statement: Weak reverse plane partitions of shape λ ↔ N-fillings of λ: Hillman-Grassl, Pak, Sulzgruber correspondences; generating function Π(1-q^{h})^{-1}.
as-functor: Bijections with different equivariance; size ↔ hook weighted size.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.hillman_grassl {hillman_grassl, hillman_grassl_inverse, pak_correspondence, sulzgruber_correspondence, WeakReversePlanePartitions} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/hillman_grassl.html)
formal: new
needs: integer-partitions.cells-arms-legs-hooks
test: the three agree on a single row; not: they agree for all fillings of (2,2).
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.hillman_grassl *
