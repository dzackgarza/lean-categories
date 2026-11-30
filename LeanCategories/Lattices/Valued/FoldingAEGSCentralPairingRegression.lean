import LeanCategories.Lattices.Valued.FoldingAEGSCuspQuotient

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

example :
    tdpBarFiniteLattice.obj.obj.pairing aegsAlphaTen (aegsFoldedRoot (Sum.inl 8)) = 2 := by
  rw [show aegsAlphaTen = aegsFoldedRoot (Sum.inr (0 : Fin 1)) from rfl,
    aegsFoldedRoot_pairing_central_right]
  norm_num [aegsCentralCoeff, aegsUPairing, aegsTenOfNine, e10Root, e10RootE, e10RootF,
    e10Cartan, hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

example :
    tdpBarFiniteLattice.obj.obj.pairing aegsAlphaTen (aegsFoldedRoot (Sum.inl 0)) = 0 := by
  rw [show aegsAlphaTen = aegsFoldedRoot (Sum.inr (0 : Fin 1)) from rfl,
    aegsFoldedRoot_pairing_central_right]
  norm_num [aegsCentralCoeff, aegsUPairing, aegsTenOfNine, e10Root, e10RootE, e10RootF,
    e10Cartan, hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

end LeanCategories.Lattices.Valued
