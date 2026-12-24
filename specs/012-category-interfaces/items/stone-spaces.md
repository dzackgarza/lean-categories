# stone-spaces: Stone spaces (profinite spaces)
objects: a compact Hausdorff totally disconnected space; equivalently compact Hausdorff with a basis of clopen sets; equivalently an inverse limit of finite discrete spaces.
morphisms: continuous maps; full subcategory of compact-hausdorff-spaces.
kind: both-none
paired-with: none
equality: as in hausdorff-spaces; clopen subsets have Boolean combinations.
forgets-to: stone-spaces.forget-to-compact-hausdorff-spaces
parallel-routes: none

### stone-spaces.stone-space
kind: constructor
statement: From a compact Hausdorff totally disconnected space, or from a small cofiltered diagram of finite sets, whose limit it is.
as-functor: object of Stone ≃ Pro(FinSets).
why: finite stages: definition of the pro-category.
origin: native
compute: as a system of finite sets with maps: points to any finite precision.
engines: none
formal: mathlib Profinite, Profinite.asLimit, Profinite.limitConeIsLimit
needs: compact-hausdorff-spaces.is-compact-hausdorff 005.is-finite
test: p-adic integers. not: [0,1].
from: ; Mathlib Topology/Category/Profinite/Basic.lean

### stone-spaces.forget-to-compact-hausdorff-spaces
kind: functor
statement: Full inclusion, creates limits; left adjoint: the space of components.
as-functor: Stone → CompHaus, right adjoint to X ↦ components.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib profiniteToCompHaus, CompHaus.toProfinite, Profinite.toProfiniteAdjToCompHaus, Profinite.toCompHaus.createsLimits
needs: stone-spaces.stone-space 082.components
test: components of [0,1] ⊔ [0,1]: two points. not: quotients of Stone spaces are Stone spaces ([0,1] is one).
from: ; Mathlib Topology/Category/Profinite/Basic.lean

### stone-spaces.clopens
kind: functor
statement: Clop(X): clopen subsets with ∪, ∩, complement, f ↦ f^{-1}; for any space X. On Stone spaces it is an equivalence onto BoolAlg^op with inverse 007.stone-duality.
as-functor: Clop : Top^op → BoolAlg, represented by Disc{0,1}.
why: none
origin: native
compute: for X = lim X_i with X_i finite: a clopen is a subset of some X_i.
engines: none
formal: mathlib TopologicalSpace.Clopens, TopologicalSpace.Clopens.instBooleanAlgebra (the Boolean algebra) ; new for the functor and Stone duality
needs: stone-spaces.stone-space 007.boolean-algebra 082.is-connected
test: Clop(ℝ) = {0,1}. not: Clop(Cantor set) has an atom.
from: ; Mathlib Topology/Sets/Closeds.lean

### stone-spaces.free-on-set
kind: functor
statement: β of a discrete set X: the space of ultrafilters on X. Continuous maps to a compact Hausdorff space Y are functions X → U(Y), uniquely. The projective objects of CompHaus are the retracts of these, exactly the extremally disconnected spaces.
as-functor: Sets → Stone, left adjoint to the underlying-set functor.
why: none
origin: derived compact-hausdorff-spaces.stone-cech 082.discrete-and-indiscrete
compute: principal ultrafilters only.
engines: none
formal: mathlib Ultrafilter.extend, continuous_ultrafilter_extend, ultrafilter_extend_extends, Stonean, CompactT2.projective_iff_extremallyDisconnected ; new for the retracts of ultrafilter spaces
needs: compact-hausdorff-spaces.stone-cech
test: for finite X it is X. not: βℕ is metrizable.
from: ; Mathlib Topology/Category/Stonean/Basic.lean
