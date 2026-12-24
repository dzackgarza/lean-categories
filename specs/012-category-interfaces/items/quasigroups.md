# quasigroups: Quasigroups and loops
objects: a magma Q in which every left translation and every right translation is a bijection; a loop is a quasigroup with a unit
morphisms: magma homomorphisms; they automatically preserve the two divisions, and between loops the unit
kind: both-none
paired-with: none
equality: as in 010; besides isomorphism there is isotopism quasigroups.isotopism
forgets-to: quasigroups.forget-to-magmas
parallel-routes: none

### quasigroups.quasigroup
kind: constructor
statement: A magma whose table (for finite Q) is a Latin square: ax=b and ya=b have unique solutions for all a,b. The empty magma is allowed.
as-functor: a full replete subcategory of Mag, closed under products; not under homomorphic images of infinite quasigroups or submagmas.
why: finite Q for deciding (computability).
origin: native
compute: finite Q: each row and column is a permutation
engines: GAP loops: QuasigroupByCayleyTable, LoopByCayleyTable, IsQuasigroupTable (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/quasigroups.gd)
formal: new from bijectivity of the left and right translations
needs: 010.magma 010.translations
test: (ℤ/3,−) is a quasigroup. not: (ℤ/4, x*y=2x+y) is one.
from: ; GAP package LOOPS

### quasigroups.forget-to-magmas
kind: functor
statement: the full inclusion Quas→Mag.
as-functor: fully faithful; creates limits of quasigroups.
why: none
origin: native
compute: all
engines: none
formal: new CategoryTheory.ObjectProperty.ι
needs: quasigroups.quasigroup
test: a magma isomorphism of quasigroups preserves divisions. not: every submagma of a quasigroup is a quasigroup ((ℤ_{>0},+)⊂(ℤ,+)).
from: ; Mathlib/CategoryTheory/ObjectProperty

### quasigroups.divisions
kind: method
statement: a\b is the unique x with ax=b and b/a the unique y with ya=b; Q is equivalently a set with ·,\,/ satisfying a(a\b)=b=a\(ab), (b/a)a=b=(ba)/a.
as-functor: natural transformations U×U⇒U on Quas: homomorphisms preserve them since f(a)f(a\b)=f(b).
why: none
origin: native
compute: finite Q by search; for Q given with the three operations, evaluation
engines: GAP loops: LeftDivision, RightDivision (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/elements.gd)
formal: new; group case a⁻¹b
needs: quasigroups.quasigroup
test: in (ℤ,−), 5\3=2 and 3/5=8. not: a\b=b/a in S₃ for all a,b.
from: ; GAP package LOOPS

### quasigroups.is-loop
kind: decision
statement: Q has a unit. Every nonempty quasigroup is isotopic to a loop via x∘y=(x/a)(b\y), with unit ba.
as-functor: full subcategory Loop of Quas on objects with unit; also of UMag.
why: nonempty Q for the isotope, since a unit is an element (truth).
origin: native
compute: finite Q: search
engines: GAP loops: IsLoopTable, PrincipalLoopIsotope (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/quasigroups.gd)
formal: new
needs: quasigroups.divisions 010.has-unit
test: (ℤ/3,−) has no unit and its isotope at 0,0 is a loop. not: subtraction on ℤ/3 has a two-sided unit.
from: cat:magmas:Magmas.Unital.Inverse ; the source record calls unital magmas with inverses loops, which is a different class

### quasigroups.isotopism
kind: comparison
statement: A triple of bijections (α,β,γ): Q→Q' with α(x)β(y)=γ(xy). Isotopy is coarser than isomorphism; a loop isotopic to a group is isomorphic to it.
as-functor: morphisms of a groupoid Isot whose objects are quasigroups, with Core(Quas)→Isot, f↦(f,f,f).
why: finite Q for the search (computability).
origin: native
compute: finite: backtrack
engines: GAP loops: IsotopismLoops (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/iso.gd)
formal: new
needs: quasigroups.quasigroup
test: (ℤ/3,−) is isotopic to (ℤ/3,+). not: they are isomorphic.
from: ; Albert's theorem

### quasigroups.multiplication-group
kind: method
statement: Mlt(Q)=⟨L_x,R_x⟩≤Sym(U(Q)); for a loop the inner mapping group is the stabilizer of e. A loop Q is simple iff Mlt(Q) is primitive on U(Q).
as-functor: on Core(Quas); a surjection Q→Q' induces a surjection Mlt(Q)→Mlt(Q').
why: finite Q for order and orbits (computability).
origin: native
compute: finite Q via permutation-groups.stabilizer-chain
engines: GAP loops: MultiplicationGroup, InnerMappingGroup, LeftMultiplicationGroup (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/core_methods.gd)
formal: mathlib Subgroup.closure, Equiv.Perm, MulAction.stabilizer, MulAction.IsPreprimitive (the ingredients) ; new for Mlt(Q), the inner mapping group and the criterion of simplicity
needs: 010.translations permutation-groups.generated
test: for a group G the inner mapping group is Inn(G) and |Mlt(S₃)|=36. not: Mlt(Q)≅Q for abelian and non-abelian groups alike.
from: ; GAP package LOOPS

### quasigroups.nuclei
kind: method
statement: The left, middle and right nuclei {a:(ax)y=a(xy)}, {a:(xa)y=x(ay)}, {a:(xy)a=x(ya)}, their intersection the nucleus N(Q), the commutant, and the centre Z(Q)=N(Q)∩commutant. For loops the nuclei are associative subloops, hence groups.
as-functor: functorial on isomorphisms and, for Z, on surjections.
why: finite Q for listing (computability).
origin: native
compute: finite Q
engines: GAP loops: LeftNucleus, MiddleNucleus, RightNucleus, Nuc, Commutant, Center (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/core_methods.gd)
formal: mathlib IsMulCentral, Set.center (the centre Z(Q) of a set with a product, without associativity) ; new for the three nuclei, the commutant and the statements on loops
needs: quasigroups.is-loop 010.center
test: Q is a group iff N(Q)=Q for a loop Q. not: the commutant of a loop is always a subloop.
from: ; GAP package LOOPS

### quasigroups.loop-identities
kind: decision
statement: The equational full subcategories Moufang (z(x(zy))=((zx)z)y), left and right Bol, Steiner, automorphic, power-associative, diassociative; Moufang loops are diassociative (Moufang's theorem).
as-functor: each is a variety, so a reflective subcategory of Loop closed under limits, subloops and quotient loops.
why: finite Q for the decision (computability).
origin: native
compute: finite Q: check the identity
engines: GAP loops: IsMoufangLoop, IsLeftBolLoop, IsRightBolLoop, IsSteinerLoop, IsDiassociative, IsPowerAssociative, IsAutomorphicLoop (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/classes.gd)
formal: new
needs: quasigroups.is-loop
test: the 16 signed basis octonions form a Moufang loop that is not a group. not: they are associative.
from: ; GAP package LOOPS

### quasigroups.associative-is-group
kind: theorem
statement: A nonempty associative quasigroup is a group, and every group is a quasigroup with a\b=a^{-1}b. So Grp is the full subcategory of nonempty objects in Quas∩Semigroups.
as-functor: equality of full subcategories of Mag.
why: nonemptiness: the empty magma is an associative quasigroup without unit (truth).
origin: native
compute: finite: associativity test
engines: none
formal: mathlib Group.ofLeftAxioms (a group from an associative product with given left unit and left inverses), Group.mulLeft_bijective (a group is a quasigroup, left multiplications) ; new for the unit and inverses from divisibility and for the full subcategory
needs: quasigroups.quasigroup 010.is-associative
test: an associative Latin square of order 6 is ℤ/6 or S₃. not: every Latin square of order 5 is a group table.
from: ; survey 3.1

### quasigroups.normal-subloop
kind: universal
statement: A subloop N of a loop Q is normal iff xN=Nx, (Nx)y=N(xy) and y(xN)=(yx)N for all x,y. Normal subloops are exactly the kernels of loop homomorphisms, and N↦(x~y iff Nx=Ny) is an order isomorphism onto the congruences for product and both divisions. A homomorphism Q→T with N in its kernel factors uniquely through Q→Q/N.
as-functor: preimages of normal subloops are normal: Loop^op→Poset; Q/N is the cokernel of N→Q.
why: compatibility with the divisions: a quotient of an infinite quasigroup by a mere magma congruence need not be a quasigroup (truth).
origin: native
compute: finite Q: check the coset identities; normal closure by iteration
engines: GAP loops: IsNormal, NormalClosure, FactorLoop, NaturalHomomorphismByNormalSubloop (https://github.com/gap-packages/loops/blob/cc34bd4d0cd0/gap/core_methods.gd)
formal: new
needs: quasigroups.is-loop quasigroups.divisions 010.quotient
test: a subloop N of a finite loop Q with |Q|=2|N| is normal. not: every subloop of a loop is normal.
from: ; GAP package LOOPS; Bruck, A Survey of Binary Systems
