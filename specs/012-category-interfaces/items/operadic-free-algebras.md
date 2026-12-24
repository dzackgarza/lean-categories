# operadic-free-algebras: Pre-Lie, dendriform, Zinbiel and other binary quadratic algebras
objects: Modules A over a commutative ring R with bilinear operations satisfying a chosen quadratic operad P: right pre-Lie (x◁y)◁z - x◁(y◁z) symmetric in y,z; dendriform (≺,≻) with (x≺y)≺z = x≺(y*z), (x≻y)≺z = x≻(y≺z), (x*y)≻z = x≻(y≻z), * = ≺+≻; Zinbiel (x·y)·z = x·(y·z+z·y).
morphisms: R-linear maps preserving the operations.
kind: existence
paired-with: none
equality: Coordinates in the tree or word basis of the free objects.
forgets-to: magmatic-algebras.forget-to-modules operadic-free-algebras.functors-to-lie-and-associative
parallel-routes: none

### operadic-free-algebras.functors-to-lie-and-associative
kind: functor
statement: Pre-Lie → Lie ([x,y] = x◁y-y◁x), dendriform → associative (*), dendriform → right pre-Lie (x◁y = x≺y-y≻x), Zinbiel → commutative associative (xy+yx), Zinbiel → dendriform (x≺y = xy, x≻y = yx).
as-functor: Commuting square dendriform → associative → Lie and dendriform → pre-Lie → Lie, the 2-cell being the identity.
why: sign and order: with the right pre-Lie identity of the header x≺y-y≻x is the correct product; x≻y-y≺x satisfies the left identity
origin: native
compute: direct
engines: Sage: sage.combinat.free_dendriform_algebra FreeDendriformAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_dendriform_algebra.html), sage.combinat.free_prelie_algebra FreePreLieAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_prelie_algebra.html)
formal: mathlib LeftPreLieRing.instLieAdmissibleRing, RightPreLieRing.instLieAdmissibleRing, LieAdmissibleRing.instLieRing, LieAdmissibleAlgebra.instLieAlgebra (together pre-Lie → Lie, on objects) ; new for dendriform and Zinbiel algebras
needs: lie-algebras.from-associative-algebra
test: [x,y] satisfies Jacobi; not: every Lie algebra comes from a pre-Lie product.
from: cap:algebras.free-dendriform-algebra cap:algebras.free-operadic-families cap:algebras.free-prelie-algebra cap:combinatorics.enumeration-and-structures

### operadic-free-algebras.free-pre-lie
kind: constructor
statement: Free on a set X: basis rooted trees with vertices labelled by X, T◁S = Σ of graftings of the root of S at a vertex of T (Chapoton-Livernet). Corollas, valuation, NAP product (graft at the root), and the group law on the completion.
as-functor: Left adjoint of the functor to sets; functor in X.
why: none
origin: native
compute: degreewise
engines: Sage: sage.combinat.free_prelie_algebra {FreePreLieAlgebra, PreLieFunctor, corolla_gen, tree_from_sortkey} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_prelie_algebra.html), sage.combinat.free_prelie_algebra FreePreLieAlgebra.{pre_Lie_product, nap_product, group_product, corolla}
formal: new from rooted-trees.rooted-tree
needs: rooted-trees.rooted-tree
test: one generator: degrees 1,1,2,4,9; not: the pre-Lie product is associative.
from: cap:algebras.free-operadic-families cap:algebras.free-prelie-algebra cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.free_prelie_algebra *

### operadic-free-algebras.free-dendriform
kind: constructor
statement: Free on X: binary trees with nodes labelled by X; one generator gives the augmentation ideal of the Loday-Ronco Hopf algebra; ranks Catalan times |X|^n; over and under products.
as-functor: Left adjoint; functor in X.
why: none
origin: native
compute: recursion
engines: Sage: sage.combinat.free_dendriform_algebra {FreeDendriformAlgebra, DendriformFunctor} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_dendriform_algebra.html), sage.combinat.free_dendriform_algebra FreeDendriformAlgebra.{prec_product_on_basis, succ, over, under}
formal: new from binary-trees.binary-tree
needs: binary-trees.binary-tree
test: degree 3 on one generator: 5; not: ≺ alone is associative.
from: cap:algebras.free-dendriform-algebra cap:algebras.free-operadic-families cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.free_dendriform_algebra *

### operadic-free-algebras.free-zinbiel
kind: constructor
statement: Free on X: T^+(R^X) with half-shuffle x_1u ≺ v = x_1(u ⧢ v); symmetrization is the shuffle product; left and right versions.
as-functor: Left adjoint; functor in modules, too.
why: none
origin: native
compute: half shuffle
engines: Sage: sage.algebras.free_zinbiel_algebra {FreeZinbielAlgebra, ZinbielFunctor} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/free_zinbiel_algebra.html)
formal: new from combinatorial-hopf-algebras.shuffle-algebra
needs: combinatorial-hopf-algebras.shuffle-algebra
test: a≺a = aa and a⧢a = 2aa; not: ≺ is commutative.
from: cap:algebras.free-operadic-families cap:algebras.free-zinbiel-algebra; Sage names of the same operation: algebras.free_zinbiel_algebra *

### operadic-free-algebras.free-lie-and-variants
kind: constructor
statement: Free objects of other quadratic operads used by the algebras above: diassociative, Leibniz (bracket with left derivation), Perm, tridendriform, with their Koszul duals (pre-Lie/Perm, dendriform/diassociative, Zinbiel/Leibniz).
as-functor: Left adjoints; Koszul duality of operads.
why: none
origin: native
compute: degreewise
engines: none
formal: new from operadic-free-algebras.functors-to-lie-and-associative and lie-algebras.free
needs: operadic-free-algebras.functors-to-lie-and-associative lie-algebras.free
test: free Leibniz on X is T^+(X); not: Leibniz algebras are antisymmetric.
from: none

### operadic-free-algebras.enveloping-algebra
kind: functor
statement: Guin-Oudom: for pre-Lie A, the symmetric algebra S(A) with the product A*B = Σ (A∘B_(1))B_(2), where ∘ extends ◁ to S(A) by braces, is isomorphic to U(A_Lie); for the free pre-Lie algebra this is the Grossman-Larson algebra.
as-functor: Natural isomorphism S(A) ≅ U(A) of coalgebras.
why: R any commutative ring for S(A) with the brace extension
origin: native
compute: degreewise
engines: Sage: sage.combinat.grossman_larson_algebras GrossmanLarsonAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/grossman_larson_algebras.html)
formal: new from operadic-free-algebras.free-pre-lie and lie-algebras.universal-enveloping-algebra
needs: operadic-free-algebras.free-pre-lie lie-algebras.universal-enveloping-algebra
test: dual to the Connes-Kreimer algebra; not: it is commutative.
from: cap:algebras.free-operadic-families cap:algebras.grossman-larson cap:combinatorics.enumeration-and-structures

### operadic-free-algebras.operad-dimensions
kind: method
statement: Exponential and ordinary generating series of dim P(n): Lie (n-1)!, pre-Lie n^{n-1}, dendriform n!C_n, Zinbiel n!, associative n!, commutative 1.
as-functor: Function on operads; composition of series for Koszul pairs: f_P(-f_{P!}(-x)) = x.
why: none
origin: native
compute: exact
engines: Sage: sage.combinat.free_prelie_algebra FreePreLieAlgebra (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/free_prelie_algebra.html)
formal: new from operadic-free-algebras.free-pre-lie and operadic-free-algebras.free-dendriform
needs: operadic-free-algebras.free-pre-lie operadic-free-algebras.free-dendriform
test: dim PreLie(3) = 9; not: dim Dend(2) = 2.
from: cap:algebras.free-operadic-families cap:algebras.free-prelie-algebra cap:combinatorics.enumeration-and-structures
