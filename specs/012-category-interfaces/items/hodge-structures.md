# hodge-structures: Hodge structures
objects: (H,F) with H a finitely generated R-module, R ∈ {ℤ,ℚ,ℝ}, and a decreasing filtration F^• of H_ℂ with H_ℂ = F^p⊕\overline{F^{w−p+1}} (pure of weight w); mixed: also an increasing filtration W_• of H_ℚ with pure graded pieces
morphisms: R-linear maps preserving F (and W)
kind: existence
paired-with: period-domains (chosen marking H ≅ L)
equality: of morphisms; of filtrations; isomorphism and isometry (polarized) as separate relations
forgets-to: hodge-structures.to-modules
parallel-routes: tensor of underlying modules against underlying module of the tensor: cell hodge-structures.tensor-comparison


### hodge-structures.filtered-object
kind: constructor
statement: Filtered objects (A,F^•) of an abelian category, F^p decreasing exhaustive separated (finite here); strict morphisms f(F^p) = f(A)∩F^p; gr_F exact on strict sequences.
as-functor: Quasi-abelian category Fil(𝒜) with functors gr^p and forget.
why: none
origin: native
compute: Subspace arithmetic.
engines: none
formal: mathlib CategoryTheory.FilteredObject, CategoryTheory.Filtration, CategoryTheory.FilteredObject.IsStrictHom, CategoryTheory.FilteredObject.forget; new gr and its exactness on strict sequences
needs: 079.object
test: Trivial filtration. not: Fil(𝒜) is abelian (a filtered bijection need not be an isomorphism).
from:  ; spec 003 FR-024 filtered objects

### hodge-structures.pure
kind: constructor
statement: Weight w structure: H_ℂ = ⊕_{p+q=w}H^{p,q}, \overline{H^{p,q}} = H^{q,p}, F^p = ⊕_{r≥p}H^{r,w−r}; equivalently a representation of Res_{ℂ/ℝ}𝔾_m on H_ℝ; Hodge numbers h^{p,q}; restriction R = ℤ → ℚ → ℝ.
as-functor: Abelian category HS_R; every morphism is strict; Hom = 0 between different weights (torsion-free).
why: none
origin: native
compute: Linear algebra over the field of definition of F.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.WeightTwoHodgeStructureData (weight two, on a finite free ℤ-module); new other weights, torsion, morphisms
needs: hodge-structures.filtered-object 025.extension-of-scalars
test: ℤ(1) type (−1,−1). not: a structure of odd weight can have odd rank.
from:  ; spec 003 FR-024 pure Hodge structures over ℝ, ℚ, ℤ

### hodge-structures.mixed
kind: constructor
statement: (H,W,F) with gr^W_w(H) with induced F pure of weight w; morphisms are strict for W and F (Deligne).
as-functor: Abelian category MHS_R; gr^W exact.
why: none
origin: native
compute: Deligne splitting.
engines: none
formal: new (.filtered-object)
needs: hodge-structures.pure
test: H¹ of a nodal cubic: weight 0. not: MHS is semisimple.
from:  ; spec 003 FR-024 mixed Hodge structures

### hodge-structures.to-modules
kind: functor
statement: (H,F) ↦ H.
as-functor: Exact faithful functor HS_R → R-modules.
why: none
origin: native
compute: Forget F.
engines: none
formal: new (forgetful)
needs: hodge-structures.pure 025.kernel
test: ℤ(1) ↦ ℤ. not: full.
from:  ; category structure

### hodge-structures.tensor
kind: method
statement: H⊗H', dual H^∨ (weight −w), internal Hom with F^pHom = {f: f(F^r) ⊂ F^{r+p}}, Tate object R(n) of type (−n,−n), Tate twist H(n); morphisms R(0) → Hom(H,H') are morphisms H → H'.
as-functor: Rigid (projective H) symmetric monoidal category.
why: projective H: truth, ℤ/2 has trivial dual
origin: native
compute: Filtration formulas.
engines: none
formal: new (tensor of filtrations)
needs: hodge-structures.pure 025.tensor 025.hom-module 025.dual
test: ℤ(1)⊗ℤ(1) = ℤ(2). not: R(1) ≅ R(0).
from:  ; spec 003 FR-024 tensor, dual, internal Hom, Tate objects

### hodge-structures.tensor-comparison
kind: cell
statement: Underlying module of H⊗H' is H⊗_RH' with identity comparison; associativity, unit and symmetry are those of modules.
as-functor: hodge-structures.to-modules is strong monoidal.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: hodge-structures.tensor hodge-structures.to-modules
test: ℤ(1)⊗H. not: weights are forgotten injectively.
from:  ; category structure

### hodge-structures.polarization
kind: method
statement: ψ: H⊗H → R(−w) morphism of Hodge structures with (2πi)^wψ(x,Cy) symmetric positive definite on H_ℝ, C = i^{p−q} on H^{p,q}. Weight 2: ψ is negative definite on the real part of (2,0)+(0,2) and positive definite on (1,1), so on the primitive H² of a surface ψ is minus the cup form.
as-functor: Polarized structures with isometries; polarizable ℚ-HS form a semisimple category.
why: R ⊂ ℝ: truth, positivity
origin: native
compute: Signature on H^{p,q} pieces.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.IsWeightTwoPolarizationData (weight two, with the sign of the cup form, conditions on the (2,0) part only); new other weights and the condition on (1,1)
needs: hodge-structures.tensor 034.signature
test: H¹ of a curve with ± cup product. not: every pure ℚ-HS is polarizable (general torus).
from:  ; spec 003 FR-024 polarizations

### hodge-structures.hodge-isometry
kind: decision
statement: f: H → H' isomorphism of Hodge structures with ψ'(fx,fy) = ψ(x,y); group O_Hdg(H) = {g ∈ O(H) : gF = F}, finite if ψ is a polarization (it preserves ψ(x,Cy)), possibly infinite for the full H² of a surface with the cup form.
as-functor: Isomorphisms in the category of polarized structures.
why: none
origin: native
compute: Combine lattice isometries with preservation of the period.
engines: none
formal: new
needs: hodge-structures.polarization 034.orthogonal-group
test: −1. not: every isometry of the lattice is a Hodge isometry.
from:  ; spec 003 FR-024 Hodge isometries

### hodge-structures.hodge-classes
kind: functor
statement: Hdg^p(H) = H∩H^{p,p} for weight 2p = Hom(R(−p),H); transcendental part T(H) = smallest primitive sub-Hodge structure whose complexification contains H^{2,0} (weight 2).
as-functor: Left exact functor HS_ℤ → Ab.
why: none
origin: native
compute: Integer relations of exact periods; numerical periods give no proof.
engines: none
formal: new (lean-categories LeanCategories/Lattices/Valued/K3GenericPeriodData.lean has T = S^⊥ for a sublattice S only)
needs: hodge-structures.tensor
test: K3: Hdg¹ = NS. not: rank Hdg¹ is constant in families.
from:  ; spec 008 FR-013 transcendental lattice

### hodge-structures.mumford-tate
kind: method
statement: MT(H) ⊂ GL(H_ℚ): smallest ℚ-group whose real points contain the image of Res𝔾_m; fixes exactly the Hodge tensors; reductive if polarizable; CM iff a torus.
as-functor: Tannakian group of ⟨H⟩.
why: polarizable: truth of reductivity
origin: native
compute: From End and known classification in low rank.
engines: none
formal: new (algebraic groups)
needs: hodge-structures.polarization
test: Elliptic curve without CM: GL_2. not: MT(H) = GL_2 for a CM curve.
from:  ; spec 003 Hodge structures

### hodge-structures.hypersurface
kind: theorem
statement: X⊂ℙ^{n+1}_ℂ a smooth hypersurface F=0 of degree d, S=ℂ[x_0,…,x_{n+1}], J=(∂F/∂x_0,…,∂F/∂x_{n+1}). Residues of rational forms PΩ/F^{q+1} give Gr_F^{p}H^n(X)_prim≅(S/J)_{(q+1)d−n−2} for p+q=n (Griffiths). So h^{p,q}_prim=dim(S/J)_{(q+1)d−n−2}, and dim H^n(X)_prim=((d−1)^{n+2}+(−1)^n(d−1))/d. The Hodge numbers depend only on n and d.
as-functor: natural for projective automorphisms; in families the multiplication S_d/J_d⊗(S/J)_{(q+1)d−n−2}→(S/J)_{(q+2)d−n−2} is, up to a constant, the derivative of the period map.
why: smooth: then S/J is finite-dimensional and the pole order filtration agrees with the Hodge filtration.
origin: derived hodge-structures.pure 022.kahler-differentials
compute: the coefficient of t^{(q+1)d−n−2} in ((1−t^{d−1})/(1−t))^{n+2}
engines: Macaulay2: hilbertFunction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/_hilbert__Function.html)
formal: new MvPolynomial.pderiv, Ideal.span
needs: hodge-structures.pure polynomial-rings.partial-derivative embedded-projective-schemes.subscheme
test: primitive Hodge numbers of a quartic surface are 1,19,1 and of a cubic threefold 0,5,5,0. not: a cubic fourfold has h^{4,0}=1 (its primitive numbers are 0,1,20,1,0).
from: ; lean-categories #243

### hodge-structures.fermat
kind: method
statement: X: x_0^d+…+x_{n+1}^d=0 in ℙ^{n+1}_ℂ. The group μ_d^{n+2}/μ_d acts, and H^n(X,ℂ)_prim is the direct sum of one-dimensional eigenspaces V(a) for a∈(ℤ/d∖0)^{n+2} with Σa_i=0. With representatives 0<a_i<d, V(a) has type (p,q) with q+1=Σa_i/d. For even n the primitive rational Hodge classes span the V(a) with Σ⟨ta_i/d⟩=n/2+1 for all t∈(ℤ/d)^×, where ⟨·⟩ is the fractional part. For even n the variety contains (n+1)!!·d^{n/2+1} linear subspaces ℙ^{n/2} given by a pairing of the coordinates and d-th roots of −1; two of them that meet in a ℙ^m have intersection number (1−(1−d)^{m+1})/d. The period of the residue of x^βΩ/F^{n/2+1} over such a subspace is nonzero iff the two exponents of every pair have sum d−2.
as-functor: equivariant for the group (μ_d^{n+2}/μ_d)⋊S_{n+2}.
why: n even: middle-dimensional algebraic cycles have real codimension n; the count of eigenspaces holds for every n.
origin: derived hodge-structures.hypersurface hodge-structures.hodge-classes
compute: enumeration of the finite set of a; the ranks of spans of cycles from the intersection matrix
engines: none
formal: new MvPolynomial, ZMod
needs: hodge-structures.hypersurface hodge-structures.hodge-classes
test: the Fermat quartic surface has 48 lines, 19 independent primitive Hodge classes and Picard number 20; a line has self-intersection −2. not: all 21 primitive classes of the Fermat quartic are Hodge classes.
from: ; lean-categories #243
