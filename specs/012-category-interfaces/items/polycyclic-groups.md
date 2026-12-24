# polycyclic-groups: Groups with chosen polycyclic sequence
objects: (G; g_1,…,g_n) with G_i=⟨g_i,…,g_n⟩, G_{i+1}⊲G_i, relative orders r_i=[G_i:G_{i+1}]∈{2,3,…,∞}
morphisms: group homomorphisms
kind: chosen
paired-with: 013.is-polycyclic: existence only
equality: elements: exponent vectors, unique normal form g_1^{e_1}⋯g_n^{e_n}, 0≤e_i<r_i when r_i<∞; subgroups: canonical induced sequence
forgets-to: polycyclic-groups.forget-to-groups polycyclic-groups.to-presented-groups
parallel-routes: to groups directly and through presented groups: cell polycyclic-groups.to-presented-groups (natural isomorphism g_i↦g_i)

### polycyclic-groups.pc-group
kind: constructor
statement: From r_i and power, conjugate relations g_i^{r_i}=w_i, g_j^{g_i^{±1}}=w_{ij} (words in later generators), consistent; or from a series in a given group.
as-functor: object part.
why: consistency: otherwise the group is a proper quotient with smaller r_i (truth).
origin: native
compute: consistency test on finitely many overlaps
engines: GAP: GroupByRws (https://github.com/gap-system/gap/blob/v4.14.0/lib/rwsgrp.gd) ; GAP: PcGroupCode (https://github.com/gap-system/gap/blob/v4.14.0/lib/randiso.gd) ; GAP: PcGroupFpGroup (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppcfp.gd) ; GAP: Pcgs (https://github.com/gap-system/gap/blob/v4.14.0/lib/grppc.gd) ; GAP polycyclic: PcpGroupByCollector (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/pcpgrps.gd) ; GAP polycyclic: FromTheLeftCollector (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/collect.gd) ; Oscar: pc_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/pcgroup.jl) ; Oscar: collector (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6cc/src/Groups/pcgroup.jl)
formal: new
needs: 013.is-polycyclic
test: S₄ with r=(2,3,2,2). not: g_1²=1,g_2³=1,g_2^{g_1}=1 is consistent.
from: m:groups:is_polycyclic

### polycyclic-groups.forget-to-groups
kind: functor
statement: (G;g_i)↦G; fully faithful, essentially surjective onto polycyclic groups.
as-functor: equivalence.
why: none
origin: native
compute: all
engines: none
formal: new
needs: polycyclic-groups.pc-group 013.group
test: D₈ has several sequences. not: n is an invariant of G (the number of r_i=∞ is).
from: ; Hirsch length

### polycyclic-groups.to-presented-groups
kind: functor
statement: the pc presentation; isomorphic group by g_i↦g_i.
as-functor: natural isomorphism of functors to Grp.
why: none
origin: native
compute: all
engines: GAP polycyclic: PcpGroupToFpGroup (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/convert.gi) ; GAP: IsomorphismFpGroupByPcgs (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd)
formal: new
needs: polycyclic-groups.pc-group presented-groups.realize
test: n(n+1)/2 relations for finite G. not: a presented group has a pc sequence.
from: ; presentations

### polycyclic-groups.collection
kind: method
statement: Multiply normal words by rewriting to normal form; inverse, power, commutator, order.
as-functor: 013 operations in coordinates; polynomial functions for nilpotent torsion-free groups (Hall polynomials).
why: none
origin: native
compute: collection from the left; deep thought
engines: GAP polycyclic: ExponentsByObj (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/collect.gd) ; GAP: ExponentsOfPcElement (https://github.com/gap-system/gap/blob/v4.14.0/lib/pcgs.gd)
formal: new
needs: polycyclic-groups.pc-group
test: in the Heisenberg group (a,b,c)(a',b',c')=(a+a',b+b',c+c'+ab'). not: exponent vectors add.
from: ; collectors

### polycyclic-groups.induced-sequence
kind: method
statement: Subgroup ↔ canonical echelon sequence; membership, order, index, intersection with normal subgroups, quotient sequence.
as-functor: section of Sub(G).
why: none
origin: native
compute: all subgroups given by finite generators
engines: GAP: InducedPcgsByGenerators, CanonicalPcgs (https://github.com/gap-system/gap/blob/v4.14.0/lib/pcgsind.gd) ; GAP polycyclic: Igs, Cgs (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/pcpgrps.gd)
formal: new
needs: polycyclic-groups.collection 040.membership
test: each subgroup is finitely generated. not: a generating set is an induced sequence.
from: api:040-A05 leaf:040-r05

### polycyclic-groups.structure-methods
kind: method
statement: Normalizer, centralizer, conjugacy of elements and subgroups, intersection, derived and central series, Fitting subgroup, torsion subgroup, complements, H^1 and H^2 with modules, finite index subgroups; all decidable.
as-functor: values as in 040 and group-extensions.
why: none
origin: native
compute: finite: linear layers and orbit-stabilizer; infinite: algorithms of Eick, Ostheimer
engines: GAP: Centralizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/magma.gd) ; GAP: Normalizer (https://github.com/gap-system/gap/blob/v4.14.0/lib/grp.gd) ; GAP polycyclic: NormalizerPcpGroup (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/pcpgrp/normcon.gi) ; GAP polycyclic: FittingSubgroup (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/pcpgrp/fitting.gi) ; GAP polycyclic: TorsionSubgroup (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/pcpgrp/torsion.gd) ; GAP polycyclic: ComplementClasses, OneCohomologyCR, TwoCohomologyCR (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/cohom/cohom.gd)
formal: new
needs: polycyclic-groups.induced-sequence 040.normalizer 040.centralizer 040.fitting-and-radicals group-extensions.second-cohomology
test: conjugacy is decidable in ℤ²⋊_Aℤ for each A∈GL₂(ℤ). not: each polycyclic group is residually nilpotent.
from: ; Eick, Algorithms for polycyclic groups

### polycyclic-groups.hirsch-and-hulls
kind: theorem
statement: h(G)=number of infinite r_i, additive in extensions; G is residually finite, linear over ℤ (Auslander–Swan), Hopfian; nilpotent torsion-free G embeds in UT_n(ℤ) and has a Malcev completion.
as-functor: h: Core→ℕ.
why: none
origin: native
compute: h from the sequence; matrix representation for small cases
engines: GAP polycyclic: HirschLength (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/basic/pcpgrps.gi) ; GAP polycyclic: UnitriangularMatrixRepresentation (https://github.com/gap-packages/polycyclic/blob/44b9d075ed41/gap/matrep/matrep.gd)
formal: new
needs: polycyclic-groups.pc-group 013.residually-finite
test: h(Heisenberg)=3. not: h(G)=0 implies G=1.
from: ; Segal, Polycyclic Groups
