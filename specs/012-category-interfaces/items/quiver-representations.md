# quiver-representations: representations of a quiver Q (any directed multigraph) over a commutative ring R, with or without relations
objects: modules M_v for vertices v and linear maps M_a:M_{s(a)}→M_{t(a)} for arrows a; with relations I the maps satisfy them. Equivalently a functor from the free category on Q (path category) to Mod_R
morphisms: families f_v with f_{t(a)}M_a=N_af_{s(a)}
kind: chosen (Q is fixed data; M is a functor)
paired-with: none
equality: vertexwise; isomorphism separate
forgets-to: quiver-representations.evaluation
parallel-routes: Rep(Q)→Mod_{RQ}→Mod_R and Rep(Q)→Π_vMod_R→^⊕Mod_R: cell quiver-representations.total-space-cell (identities)

### quiver-representations.quiver
kind: constructor
statement: Q=(Q_0,Q_1,s,t), any sets; morphisms pairs of maps commuting with s,t. Free category Path(Q): objects Q_0, morphisms paths, identities the trivial paths e_v. Opposite quiver, disjoint union, underlying graph.
as-functor: Path:Quiv→Cat left adjoint to the underlying quiver of a category.
why: none
origin: native
compute: finite Q: adjacency lists
engines: QPA: Quiver, OppositeQuiver (https://github.com/gap-packages/qpa/blob/master/lib/quiver.gd) ; Sage: PathSemigroup (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/path_semigroup.py)
formal: mathlib Quiver, CategoryTheory.Quiv, CategoryTheory.Paths, CategoryTheory.Quiv.adj (free category left adjoint to the underlying quiver)
needs: 001.map
test: one loop: Path(Q)=ℕ ; not: paths of a finite quiver are finitely many (needs no oriented cycles)
from: cap:quivers.representations-and-morphisms; Mathlib/CategoryTheory/PathCategory/Basic.lean

### quiver-representations.path-algebra
kind: functor
statement: RQ=free module on paths, product qp=concatenation (p first, then q) if t(p)=s(q), else 0, so that left modules are representations as in the header. Unital with 1=Σe_v iff Q_0 finite (R≠0); otherwise it has local units. RQ=T_{B}(V), B=R^{(Q_0)}, V=R^{(Q_1)}. Graded by length.
as-functor: covariant for quiver maps injective on vertices, as non-unital algebras; unital when bijective on vertices.
why: Q_0 finite for a unit: infinite Q_0 has no finite sum Σe_v; injective on vertices: identifying two vertices makes a product e_ve_w=0 nonzero
origin: native
compute: path arithmetic; the opposite composition convention gives the opposite algebra and must be declared
engines: QPA: PathAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gd) ; Sage: PathAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/algebra.py)
formal: new from CategoryTheory.Paths and MonoidAlgebra-type convolution
needs: quiver-representations.quiver 077.tensor-ring graded-algebras.object
test: A₂: upper or lower triangular 2×2 matrices ; not: RQ is commutative for the one arrow quiver
from: cap:quivers.ar-and-algebra

### quiver-representations.relations
kind: constructor
statement: A two-sided ideal I⊆RQ; bound quiver algebra RQ/I. Admissible over a field, Q finite: 𝔯^m⊆I⊆𝔯² for some m, 𝔯 the arrow ideal. Then RQ/I is finite dimensional basic with radical 𝔯/I; every finite dimensional basic algebra over an algebraically closed field is such, with Q unique.
as-functor: quotients of quiver-representations.path-algebra.
why: algebraically closed (or split basic): ℂ over ℝ is not a path algebra quotient; admissible: I containing an arrow changes Q
origin: native
compute: noncommutative Gröbner bases; they terminate when some 𝔯^m⊆I is given, while ideal membership is undecidable for general finitely generated I
engines: QPA: IsAdmissibleIdeal, GroebnerBasis, NakayamaAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgpredef.gi)
formal: new RingQuot of the path algebra
needs: quiver-representations.path-algebra 075.groebner-basis finite-dimensional-algebras.radical
test: one loop with x²: k[ε] ; not: the ideal I is determined by RQ/I
from: cap:quivers.ar-and-algebra; Gabriel

### quiver-representations.object
kind: constructor
statement: The data of the header; with relations, M_ρ=0 for ρ∈I. Rep_R(Q,I)=Fun_R(R-linear path category/I,Mod_R). Any dimension, any Q.
as-functor: functor category; limits and colimits vertexwise, abelian.
why: none
origin: native
compute: matrices for arrows; relations checked by evaluating paths
engines: QPA: RightModuleOverPathAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Sage: QuiverRep, representation (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: mathlib CategoryTheory.Paths.lift, CategoryTheory.Abelian.functorCategoryAbelian (functors Path(Q)→Mod_R, abelian) ; new for relations
needs: quiver-representations.quiver quiver-representations.relations 025.linear-map
test: any two maps k²→k² are a representation of the Kronecker quiver ; not: M_a may be arbitrary with relations present
from: cap:quivers.representations-and-morphisms

### quiver-representations.evaluation
kind: functor
statement: ev_v:M↦M_v, exact, with left adjoint P_v⊗−, (P_v)_w=free on paths v→w, and right adjoint (I_v)_w=functions on paths w→v. Hom(P_v,M)=M_v.
as-functor: Rep(Q)→Mod_R, jointly conservative.
why: none
origin: native
compute: projection; paths v→w counted by powers of the adjacency matrix
engines: QPA: IndecProjectiveModules, IndecInjectiveModules (https://github.com/gap-packages/qpa/blob/master/lib/modulespecial.gd) ; Sage: P, I (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/path_semigroup.py)
formal: mathlib CategoryTheory.Functor.leftKanExtension
needs: quiver-representations.object
test: A₂, 1→2: P_1=(k→k), P_2=(0→k) ; not: P_v is finite dimensional for every finite Q
from: cap:quivers.representations-and-morphisms

### quiver-representations.module-comparison
kind: comparison
statement: For Q_0 finite Rep_R(Q,I)≃Mod_{RQ/I}, M↦⊕M_v, inverse M_v=e_vM. For infinite Q_0: unital replaced by M=⊕e_vM.
as-functor: isomorphism up to the choice of internal or external sums: equivalence.
why: Q_0 finite: 1=Σe_v
origin: native
compute: block matrices
engines: QPA: AlgebraAsModuleOverEnvelopingAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgtensor.gd)
formal: new from Functor categories
needs: quiver-representations.object quiver-representations.path-algebra 025.from-action
test: kQ corresponds to ⊕P_v ; not: for infinite Q_0 all modules over the unitalization arise
from: cap:quivers.ar-and-algebra

### quiver-representations.total-space-cell
kind: cell
statement: 025.restriction-of-scalars along R→RQ after quiver-representations.module-comparison equals ⊕_v∘(ev_v)_v, components identity.
as-functor: natural isomorphism Rep_R(Q)→Mod_R.
why: none
origin: native
compute: identity
engines: none
formal: new from DirectSum
needs: quiver-representations.module-comparison quiver-representations.evaluation
test: total dimension Σdim M_v ; not: the total module recovers M
from: survey

### quiver-representations.hom
kind: map
statement: Hom_Q(M,N)=ker(ΠHom(M_v,N_v)→Π_aHom(M_{s(a)},N_{t(a)}), f↦(f_{t}M_a−N_af_s)). Kernel, image, cokernel vertexwise; End ring.
as-functor: Hom bifunctor to Mod_R.
why: none
origin: native
compute: linear system
engines: QPA: HomOverAlgebra, KernelInclusion, CoKernelProjection, ImageProjectionInclusion (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; Sage: QuiverHomSpace, QuiverRepHom (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/homspace.py)
formal: mathlib CategoryTheory.NatTrans, CategoryTheory.Paths.liftNatTrans (naturality on arrows suffices) ; new for the presentation as a kernel
needs: quiver-representations.object 025.kernel
test: End(k→¹k)=k ; not: families f_v are always morphisms
from: cap:quivers.representations-and-morphisms

### quiver-representations.radical-socle-top
kind: method
statement: Over a field, Q_0 finite, 𝔯^mM=0 for some m (e.g. admissible bound quivers): rad M=𝔯M=Σ im M_a, top M=M/rad M, soc M=∩ker M_a; simples S_v ↔ vertices. For M finite dimensional over an admissible kQ/I: projective cover ⊕P_v^{dim(top M)_v}.
as-functor: rad, soc subfunctors; top right exact.
why: 𝔯^mM=0: the loop with M_x=1 is simple and not S_v; then 𝔯M≠rad M in general
origin: native
compute: images and kernels of arrows
engines: QPA: RadicalOfModule, SocleOfModule, TopOfModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; QPA: ProjectiveCover, InjectiveEnvelope (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd) ; QPA: SimpleModules (https://github.com/gap-packages/qpa/blob/master/lib/modulespecial.gd) ; Sage: radical, socle, top, support, is_semisimple (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: mathlib Module.jacobson (radical of a module) ; new for 𝔯M, socle, top and projective covers
needs: quiver-representations.object quiver-representations.evaluation
test: rad P_1=P_2 for 1→2 ; not: rad M=0 implies M is projective
from: cap:quivers.representations-and-morphisms

### quiver-representations.dimension-vector-forms
kind: method
statement: dim M∈ℕ^{Q_0} for finite dimensional M; Q finite: Euler form ⟨d,e⟩=Σd_ve_v−Σ_ad_{s(a)}e_{t(a)}; for hereditary kQ: ⟨dim M,dim N⟩=dim Hom−dim Ext¹. Tits form q(d)=⟨d,d⟩; Cartan matrix (dim e_wP_v), Coxeter matrix −C^{-T}C when C is invertible over ℤ (finite global dimension), sending dim P_v to −dim I_v.
as-functor: additive on exact sequences: K_0→ℤ^{Q_0}, an isomorphism for nilpotent representations.
why: finite dimensional; Ext≥2=0 for the formula: with relations use all Ext
origin: native
compute: linear algebra over ℤ
engines: QPA: DimensionVector (https://github.com/gap-packages/qpa/blob/master/lib/degorderfinitetype.gd) ; QPA: TitsUnitFormOfAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/combinatorialrep.gd) ; QPA: CartanMatrix (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gi) ; QPA: CoxeterMatrix, CoxeterPolynomial (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gd) ; Sage: dimension_vector (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: new from Matrix
needs: quiver-representations.hom quiver-representations.standard-resolution
test: A₂: q=x²+y²−xy ; not: q depends on orientation
from: cap:quivers.representations-and-morphisms

### quiver-representations.standard-resolution
kind: theorem
statement: 0→⊕_aP_{t(a)}⊗M_{s(a)}→⊕_vP_v⊗M_v→M→0 exact and natural for Q without relations, any M; so over a field gl.dim kQ≤1 and submodules of projectives are projective.
as-functor: functorial projective resolution over a field.
why: no relations: k[ε] has infinite global dimension; field: over R the terms are projective iff M_v is
origin: native
compute: two block matrices
engines: QPA: ProjectiveResolution, IsHereditaryAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gi)
formal: new from quiver-representations.evaluation
needs: quiver-representations.evaluation 081.free-resolution
test: loop quiver: 0→k[x]⊗M→k[x]⊗M→M ; not: kQ/I is hereditary
from: survey; Ringel

### quiver-representations.change-of-quiver
kind: functor
statement: For F:Path(Q)→Path(Q')⊗R: restriction F^*, left and right Kan extensions F_!⊣F^*⊣F_*. Duality D=Hom(−,k):Rep(Q)^{fd,op}≅Rep(Q^{op})^{fd}; A-dual Hom_A(−,A):Mod_A→Mod_{A^op}, exchanging projectives; Nakayama functor ν=D Hom_A(−,A), ν P_v=I_v. Pointwise tensor product.
as-functor: adjoint triple; duality on finite dimensional.
why: finite dimensional: V→V**
origin: native
compute: transposes
engines: QPA: DualOfModule, StarOfModule, NakayamaFunctorOfModule, TensorProductOfModules (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd) ; Sage: linear_dual, algebraic_dual (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: mathlib CategoryTheory.Functor.lanAdjunction, CategoryTheory.Functor.ranAdjunction ; new for the dualities and the Nakayama functor
needs: quiver-representations.evaluation quiver-representations.hom
test: ν P_1=I_1 ; not: D and Hom_A(−,A) agree
from: cap:quivers.representations-and-morphisms

### quiver-representations.gabriel-kac
kind: theorem
statement: k algebraically closed, Q finite connected without relations: finitely many indecomposables iff the graph is A_n,D_n,E_6,E_7,E_8; then dim gives a bijection with positive roots. In general dimension vectors of indecomposables are the positive roots of the Kac–Moody algebra (loops: generalized), independent of orientation.
as-functor: —
why: no relations and connected; the finite type statement holds over any field; Kac's count for algebraically closed k
origin: native
compute: reflection functors realize the bijection
engines: QPA: IsDynkinQuiver, IsFiniteTypeAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgreptype.gi)
formal: new from CoxeterMatrix and root systems
needs: quiver-representations.dimension-vector-forms root-systems.object
test: A₂: 3 indecomposables ; not: orientation changes the number of indecomposables
from: cap:quivers.ar-and-algebra

### quiver-representations.krull-schmidt-decomposition
kind: method
statement: Finite dimensional M over a field: M≅⊕M_i with End(M_i) local, unique up to order and isomorphism; the decomposition itself is a choice. Decision of isomorphism.
as-functor: iso classes: free commutative monoid on indecomposables.
why: finite dimensional: idempotents split and lift
origin: derived quiver-representations.hom 025.krull-schmidt
compute: idempotents of End(M) modulo radical; needs a field with factorization of polynomials (finite fields, number fields)
engines: QPA: DecomposeModule (https://github.com/gap-packages/qpa/blob/master/lib/moduledecomp.gd) ; QPA: IsIndecomposableModule (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; QPA: IsomorphicModules (https://github.com/gap-packages/qpa/blob/master/lib/modulehom.gd) ; QPA: DecomposeModuleWithMultiplicities (https://github.com/gap-packages/qpa/blob/master/lib/moduledecomp.gd) ; Sage: direct_sum (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: new from IsLocalRing and CategoryTheory.Indecomposable
needs: quiver-representations.hom 025.krull-schmidt finite-dimensional-algebras.idempotent-lifting
test: (k²→k) of rank 1: (k→k)⊕(k→0) ; not: the summands are canonical submodules
from: cap:quivers.representations-and-morphisms

### quiver-representations.ar-translate
kind: functor
statement: A finite dimensional k-algebra, M finite dimensional, P_1→P_0→M→0 minimal: Tr M=coker(P_0^*→P_1^*), τM=D Tr M, τ^{-1}=Tr D. Ext^1_A(M,N)≅D \overline{Hom}(N,τM). For M indecomposable nonprojective an almost split sequence 0→τM→E→M→0, unique up to isomorphism.
as-functor: τ:stable mod modulo projectives→modulo injectives, equivalence; not a functor on Mod_A (unless hereditary: τ=D Ext^1(−,A)).
why: finite dimensional: duality D; minimal presentations
origin: native
compute: minimal presentation, transpose, dual; sequence from a socle element of Ext^1
engines: QPA: DTr, TrD (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd) ; QPA: AlmostSplitSequence (https://github.com/gap-packages/qpa/blob/master/lib/moduleARtheory.gd) ; QPA: TransposeOfModule (https://github.com/gap-packages/qpa/blob/master/lib/functors.gd) ; Sage: AR_translate (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/representation.py)
formal: new from CategoryTheory.ProjectiveResolution and Module.Dual
needs: quiver-representations.change-of-quiver quiver-representations.radical-socle-top 081.ext-tor
test: A₂: 0→S_2→P_1→S_1→0 ; not: τ of a projective is nonzero
from: cap:quivers.ar-and-algebra; Auslander–Reiten–Smalø

### quiver-representations.ar-quiver
kind: constructor
statement: Vertices: isomorphism classes of indecomposable finite dimensional modules; arrows with multiplicities dim rad(M,N)/rad²(M,N) (valuations if k not algebraically closed); translation τ. For Dynkin Q: the preprojective component ℤQ-part, finite.
as-functor: invariant of the category mod A; a translation quiver.
why: finite dimensional algebra over a field for existence of almost split sequences
origin: native
compute: knitting from projectives for preprojective components
engines: QPA: PredecessorsOfModule, IrreducibleMorphismsStartingIn (https://github.com/gap-packages/qpa/blob/master/lib/moduleARtheory.gd) ; Sage: AuslanderReitenQuiver (https://github.com/sagemath/sage/blob/develop/src/sage/quivers/ar_quiver.py)
formal: new from quiver-representations.ar-translate
needs: quiver-representations.ar-translate quiver-representations.krull-schmidt-decomposition
test: A₂: S_2→P_1→S_1 ; not: the AR quiver of the Kronecker quiver is connected
from: cap:quivers.ar-and-algebra

### quiver-representations.ext-and-syzygies
kind: method
statement: Ext^i_A(M,N), Yoneda products, Ext algebra, syzygies Ω^nM, projective and injective dimension, global and dominant dimension, Hochschild cohomology for A=kQ/I.
as-functor: as 081.ext-tor.
why: none
origin: derived quiver-representations.module-comparison 081.ext-tor
compute: minimal projective resolutions
engines: QPA: ExtOverAlgebra, NthSyzygy (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd) ; QPA: ProjectiveResolution, YonedaProduct (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd) ; QPA: DominantDimensionOfAlgebra, GlobalDimensionOfAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd)
formal: mathlib CategoryTheory.Abelian.Ext, CategoryTheory.HasProjectiveDimensionLT, CategoryTheory.HasInjectiveDimensionLT ; new for syzygies, dominant dimension and Hochschild cohomology
needs: quiver-representations.module-comparison 081.ext-tor
test: k[ε]: Ext^i(k,k)=k for all i ; not: Ω^nM is well defined without minimality (only up to projective summands)
from: cap:quivers.ar-and-algebra

### quiver-representations.special-classes
kind: decision
statement: For finite dimensional A: hereditary, selfinjective (A injective), symmetric (A≅DA as bimodules), Frobenius, Gorenstein, Koszul, canonical, special biserial, representation finite, gentle. Tilting T: pd≤1, Ext^1(T,T)=0, 0→A→T_0→T_1→0 with T_i∈add T; derived equivalence D(A)≃D(End T^{op}).
as-functor: properties invariant under Morita (and some under derived) equivalence.
why: finite dimensional: D exchanges projectives and injectives
origin: native
compute: dimension counts and Hom computations; Koszulness is tested only degree by degree in general
engines: QPA: IsSelfinjectiveAlgebra, IsSymmetricAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalg.gd) ; QPA: IsGorensteinAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/algebra.gd) ; QPA: IsSpecialBiserialAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgpredef.gd) ; QPA: TiltingModule (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd) ; QPA: PreprojectiveAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgpredef.gd)
formal: new full subcategories of finite dimensional algebras
needs: quiver-representations.relations quiver-representations.ext-and-syzygies 077.morita-equivalence
test: k[x]/(x^n) symmetric ; not: kA₂ selfinjective
from: cap:quivers.ar-and-algebra

### quiver-representations.moduli
kind: constructor
statement: Representations of dimension d: affine space Π_aHom(k^{d_s},k^{d_t}) with GL_d=ΠGL_{d_v}; isomorphism classes=orbits; codim of orbit=dim Ext^1(M,M) for no relations; invariants generated by traces of oriented cycles in characteristic 0. King stability: semistable quotients.
as-functor: representable functor on commutative R-algebras S↦Rep(Q,d)(S).
why: finite d and Q for finite type; characteristic 0 for traces (else coefficients of characteristic polynomials)
origin: native
compute: orbit dimension d·d−dim End(M)
engines: QPA: OrbitDim, OrbitCodim (https://github.com/gap-packages/qpa/blob/master/lib/degorderfinitetype.gd)
formal: new from MvPolynomial
needs: quiver-representations.dimension-vector-forms quiver-representations.hom 022.spectrum
test: loop: matrices under conjugation ; not: orbits are closed
from: survey; Le Bruyn–Procesi, King

### quiver-representations.reflection-functors
kind: functor
statement: Q finite, k a field, v a vertex without loops, σ_vQ with all arrows at v reversed. For a sink v, S^+_v replaces M_v by ker(⊕_{a:w→v}M_w→M_v); for a source v, S^-_v replaces M_v by coker(M_v→⊕_{a:v→w}M_w). They restrict to inverse equivalences between the representations without direct summand S_v, and on finite dimensional ones there dim changes by the simple reflection s_v.
as-functor: adjoint pair S^-_v:Rep(σ_vQ)⇄Rep(Q):S^+_v for v a sink of Q, S^-_v left adjoint; the composite of S^+ over an admissible numbering of an acyclic Q is an endofunctor of Rep(Q), isomorphic to τ on representations without projective summands up to a sign change of the arrows.
why: sink or source: at other vertices the maps in and out do not form one kernel or cokernel; no summand S_v: S^+_vS_v=0
origin: native
compute: kernels and cokernels of block matrices
engines: none
formal: new from CategoryTheory.Limits.kernel
needs: quiver-representations.dimension-vector-forms quiver-representations.hom
test: A₂, 1→2, v=2: S^+_2 sends k→¹k to the representation with M_1=k, M_2=0 ; not: S^+_v is an equivalence Rep(Q)→Rep(σ_vQ)
from: review: Bernstein-Gelfand-Ponomarev, Coxeter functors and Gabriel's theorem
