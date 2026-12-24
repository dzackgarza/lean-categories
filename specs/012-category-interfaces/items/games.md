# games: Games in normal and coalition form
objects: Finite normal form games: players i ∈ I, strategy sets S_i, payoffs u_i: ΠS_i → R; cooperative games: v: 2^N → R with v(∅) = 0; matching markets: two sets with preference orders.
morphisms: Bijections of players and strategies preserving payoffs up to positive affine maps; restriction to subgames.
kind: existence
paired-with: orderings of strategies for payoff matrices
equality: Equality of payoff functions; strategic equivalence by positive affine changes is weaker.
forgets-to: none
parallel-routes: none

### games.normal-form-game
kind: constructor
statement: From payoff tensors or a pair of matrices; mixed strategies as points of simplices, expected payoff, constant-sum test, degeneracy, best responses to a mixed profile, dominated strategies, catalogue examples.
as-functor: Functor to compact polyhedra of mixed profiles.
why: finitely many players and strategies so that payoffs are multilinear polynomials
origin: native
compute: tensor contraction
engines: Sage: sage.game_theory.normal_form_game NormalFormGame (https://github.com/sagemath/sage/tree/10.9/src/sage/game_theory), sage.game_theory.normal_form_game NormalFormGame.{payoff_matrices, best_responses, is_constant_sum, is_degenerate, add_player, add_strategy}; Macaulay2: randomGame (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/GameTheory.m2)
formal: new
needs: 001.product
test: in matching pennies the mixed value is 0; not: every game has a pure equilibrium.
from: cap:recon-game-theory.documented-source-families; Sage names of the same operation: game_theory.normal_form_game * game_theory.catalog_normal_form_games * game_theory.parser *

### games.nash-equilibria
kind: method
statement: Profiles where each player's mixed strategy is a best response: existence (Nash), all isolated equilibria of a bimatrix game by support or vertex enumeration, Lemke–Howson for one, semialgebraic description for n players, correlated and dependency equilibria (Spohn).
as-functor: Natural for isomorphisms of games; correspondence upper semicontinuous in payoffs.
why: existence uses finite strategy sets, through Brouwer or Kakutani
origin: native
compute: polytope vertex enumeration; polynomial systems
engines: Sage: sage.game_theory.normal_form_game NormalFormGame.obtain_nash (https://github.com/sagemath/sage/tree/10.9/src/sage/game_theory); Macaulay2: nashEquilibriumIdeal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/GameTheory.m2), correlatedEquilibria, spohnIdeal
formal: mathlib Convexity.StdSimplex | new Nash equilibrium
needs: games.normal-form-game
test: prisoner's dilemma has one equilibrium, in dominant strategies; not: a bimatrix game with rational payoffs has rational equilibria for three players as well.
from: cap:recon-game-theory.documented-source-families

### games.zero-sum
kind: theorem
statement: Minimax: max_x min_y xᵀAy = min_y max_x xᵀAy for finite matrices A; optimal strategies form polytopes; solved by a dual pair of linear programs.
as-functor: The value is monotone and 1-Lipschitz (sup norm) in A.
why: finite matrix or compact convex sets with continuity
origin: native
compute: exact simplex algorithm
engines: Sage: sage.game_theory.normal_form_game NormalFormGame.is_constant_sum (https://github.com/sagemath/sage/tree/10.9/src/sage/game_theory), sage.numerical.mip MixedIntegerLinearProgram (https://github.com/sagemath/sage/tree/10.9/src/sage/numerical)
formal: mathlib Sion.exists_isSaddlePointOn (compact convex sets; apply to two simplices and the bilinear payoff), isSaddlePointOn_value (max min = min max at a saddle point) ; new for the polytopes of optimal strategies and the linear programs
needs: games.nash-equilibria linear-programs.duality
test: rock–paper–scissors has value 0 with the uniform strategy; not: optimal strategies are always unique.
from: cap:numerical.analysis cap:recon-game-theory.documented-source-families

### games.cooperative
kind: method
statement: Characteristic function games: monotone, superadditive, Shapley value φ_i = Σ_{S⊆N∖i} |S|!(n−|S|−1)!/n!·(v(S∪i)−v(S)), axioms (efficient, symmetric, null player, additive) with uniqueness, core, payoff tests.
as-functor: Shapley value is linear in v and equivariant for permutations of N.
why: finite player set for the averaging formula
origin: native
compute: sum over subsets
engines: Sage: sage.game_theory.cooperative_game CooperativeGame (https://github.com/sagemath/sage/tree/10.9/src/sage/game_theory), sage.game_theory.cooperative_game CooperativeGame.{shapley_value, is_superadditive, is_monotone, is_efficient, is_symmetric, nullplayer}
formal: new
needs: 001.powerset
test: for v additive the value is v({i}); not: the Shapley value always lies in the core.
from: cap:recon-game-theory.documented-source-families; Sage names of the same operation: game_theory.cooperative_game *

### games.stable-matchings
kind: method
statement: Two finite sides of equal size, strict linear preference orders over the whole other side: perfect matching without a blocking pair, deferred acceptance gives the proposer-optimal stable matching, lattice of all stable matchings.
as-functor: Natural for relabellings; duality exchanges proposer and receiver.
why: equal finite sizes and complete lists for a perfect matching (otherwise stable partial matchings); strict: with ties a proposer-optimal matching need not exist
origin: native
compute: Gale–Shapley
engines: Sage: sage.game_theory.matching_game MatchingGame (https://github.com/sagemath/sage/tree/10.9/src/sage/game_theory), sage.game_theory.matching_game MatchingGame.{solve, bipartite_graph}
formal: new
needs: graphs.matchings 009.linear-order
test: a stable matching always exists for two sides; not: it always exists for the one-sided roommate problem.
from: cap:recon-game-theory.documented-source-families; Sage names of the same operation: game_theory.matching_game *

### games.combinatorial-games
kind: decision
statement: Finite two-player perfect information games without draws: positions as well-founded trees, winner by backward induction, normal play impartial games with Grundy values, sum of games by exclusive or, partizan games as an ordered abelian group.
as-functor: Sum is a symmetric monoidal structure; Grundy value a monoid map to nimbers.
why: well-foundedness is required; finiteness only for direct search
origin: native
compute: mex recursion
engines: none
formal: new combinatorial games as inductive type
needs: games.normal-form-game
test: Nim heap of size n has value n; not: the misère outcome is determined by Grundy values.
from: none
