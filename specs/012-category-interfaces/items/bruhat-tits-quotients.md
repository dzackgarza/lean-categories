# bruhat-tits-quotients: Quotients of the Bruhat–Tits tree
objects: Pairs (T_p,Γ): the tree of homothety classes of Z_p-lattices in Q_p² and a discrete cocompact group Γ of units of norm 1 in an Eichler Z[1/p]-order of a definite quaternion algebra.
morphisms: Equivariant tree maps; Hecke correspondences from the quaternion algebra.
kind: chosen
paired-with: splitting B ⊗ Q_p ≅ M_2(Q_p) with precision
equality: Equality of vertices as homothety classes; quotient elements as orbits.
forgets-to: graphs.graph
parallel-routes: Shimura curves by Čerednik–Drinfeld uniformization

### bruhat-tits-quotients.tree
kind: constructor
statement: Vertices as homothety classes of lattices or cosets PGL_2(Q_p)/PGL_2(Z_p), edges for index p inclusion, normal forms of matrices, (p+1)-regular tree, geodesics, ends = P^1(Q_p), action of GL_2(Q_p).
as-functor: GL_2(Q_p)-equivariant.
why: residue field finite makes the tree locally finite
origin: native
compute: Hermite normal form over Z_p
engines: Sage: sage.modular.btquotients.btquotient BruhatTitsTree (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/btquotients), sage.modular.btquotients.btquotient BruhatTitsTree.{edge, vertex, find_geodesic, find_path, edges_leaving_origin, find_containing_affinoid}
formal: mathlib Submodule.IsLattice, Submodule.IsLattice.smul (lattices with the action of units) ; new for homothety classes, the graph, its being a tree, normal forms and ends
needs: graphs.trees
test: each vertex has p+1 neighbours; not: GL_2(Q_p) preserves the bipartition of vertices.
from: cap:modsym.bruhat-tits-quotients; Sage names of the same operation: modular.btquotients.btquotient *

### bruhat-tits-quotients.quotient
kind: method
statement: Fundamental domain, stabilizers (finite groups), quotient graph with weights, genus, reduction of an edge with the transforming group element, generators of Γ by Bass–Serre theory, degree and Euler characteristic formula.
as-functor: Orbit functor on Γ-trees.
why: Γ cocompact and discrete gives a finite graph with finite stabilizers
origin: native
compute: breadth-first search, unit computation by short vectors
engines: Sage: sage.modular.btquotients.btquotient BruhatTitsQuotient (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/btquotients), sage.modular.btquotients.btquotient BruhatTitsQuotient.{get_graph, get_stabilizers, get_generators, genus, fundom_rep, get_fundom_graph, get_eichler_order}, sage.modular.btquotients.btquotient DoubleCosetReduction
formal: new
needs: bruhat-tits-quotients.tree quaternion-algebras.orders
test: the genus of X_0^{D}(M) equals the first Betti number of the quotient for torsion free image; not: Γ is always free.
from: cap:modsym.bruhat-tits-quotients

### bruhat-tits-quotients.harmonic-cocycles
kind: method
statement: Γ-equivariant functions c on oriented edges with values in the dual of Sym^{k−2}, c(γe) = γ·c(e) (Γ-invariant for k = 2), odd under reversal and with zero sum at each vertex; Hecke operators, Atkin–Lehner, basis; comparison with S_k new forms.
as-functor: Contravariant in Γ; Hecke equivariant.
why: finite quotient graph gives finite dimension
origin: native
compute: linear equations at vertices
engines: Sage: sage.modular.btquotients.pautomorphicform {BruhatTitsHarmonicCocycles, BruhatTitsHarmonicCocycleElement} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/btquotients), sage.modular.btquotients.btquotient BruhatTitsQuotient.{harmonic_cocycles, dimension_harmonic_cocycles, harmonic_cocycle_from_elliptic_curve}
formal: new
needs: bruhat-tits-quotients.quotient hecke-modules.hecke-module
test: for weight 2 and Γ free the dimension is the genus; not: every invariant function on edges is harmonic.
from: cap:modsym.bruhat-tits-quotients; Sage names of the same operation: modular.btquotients.pautomorphicform *

### bruhat-tits-quotients.p-adic-automorphic
kind: method
statement: Rigid analytic automorphic forms on the p-adic upper half plane as measures on P^1(Q_p), overconvergent lift by U_p iteration, evaluation, Coleman line integrals, derivatives.
as-functor: Teitelbaum's Poisson kernel isomorphism, equivariant.
why: p-adic convergence with compact U_p
origin: native
compute: moments on balls
engines: Sage: sage.modular.btquotients.pautomorphicform {pAdicAutomorphicForms, pAdicAutomorphicFormElement} (https://github.com/sagemath/sage/tree/10.9/src/sage/modular/btquotients), sage.modular.btquotients.pautomorphicform pAdicAutomorphicFormElement.{coleman, evaluate, integrate}, sage.modular.btquotients.pautomorphicform BruhatTitsHarmonicCocycleElement.riemann_sum
formal: new
needs: bruhat-tits-quotients.harmonic-cocycles
test: the total mass of a cocycle measure is 0; not: such a measure has values in Z_p without scaling.
from: cap:modsym.bruhat-tits-quotients
