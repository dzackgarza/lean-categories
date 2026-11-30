module

public import LeanCategories.Lattices.Valued.FoldingAEGSCuspQuotient

@[expose] public section

namespace LeanCategories.Lattices.Valued

example : aegsRelationCoordinates =
    3 • aegsLeftRoot 0 + 2 • aegsLeftRoot 1 + 4 • aegsLeftRoot 2 +
      6 • aegsLeftRoot 3 + 5 • aegsLeftRoot 4 + 4 • aegsLeftRoot 5 +
      3 • aegsLeftRoot 6 + 2 • aegsLeftRoot 7 + aegsLeftRoot 8 :=
  aegsRelationCoordinates_eq_left

example : aegsRelationCoordinates =
    aegsRightRoot 0 + 2 • aegsRightRoot 1 + 3 • aegsRightRoot 2 +
      4 • aegsRightRoot 3 + 5 • aegsRightRoot 4 + 6 • aegsRightRoot 5 +
      4 • aegsRightRoot 6 + 2 • aegsRightRoot 7 + 3 • aegsRightRoot 8 :=
  aegsRelationCoordinates_eq_right

example : tdpBarFiniteLattice.obj.obj.pairing
    (aegsRelationVector : tdpBarFiniteLattice.obj.obj.carrier)
    (aegsRelationVector : tdpBarFiniteLattice.obj.obj.carrier) = 0 :=
  aegsRelationVector_isotropic

example : tdpBarInvolutionF.1 (aegsRelationVector : tdpBarFiniteLattice.obj.obj.carrier) =
    (aegsRelationVector : tdpBarFiniteLattice.obj.obj.carrier) :=
  aegsRelationVector_fixed

example : Submodule.span ℤ (Set.range aegsFixedGenerator) = ⊤ :=
  aegsFixedGenerator_span

example (x y : TdpBarFixed) :
    tdpBarFixedLattice.obj.obj.pairing x y =
      Matrix.toBilin' aegsFixedGram
        (aegsFixedCoordinateLinearEquiv x) (aegsFixedCoordinateLinearEquiv y) :=
  aegsFixedCoordinateLinearEquiv_pairing x y

example : foldedRootSet tdpBarInvolutionF (Set.range aegsAmbientRoot) =
    Set.range aegsFoldedRootFixed :=
  aegsFoldedRootSet_eq_range

end LeanCategories.Lattices.Valued
