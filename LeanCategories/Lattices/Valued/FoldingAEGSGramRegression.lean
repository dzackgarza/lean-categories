import LeanCategories.Lattices.Valued.FoldingAEGSCuspQuotient

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

private def sourceAdjacent (i j : Fin 9) : Bool :=
  (i.val == 0 && j.val == 3) || (i.val == 3 && j.val == 0) ||
    (i.val != 0 && j.val == i.val + 1) || (j.val != 0 && i.val == j.val + 1)

private def expectedPairing (i j : AegsFoldedIndex) : ℤ :=
  match i, j with
  | Sum.inl a, Sum.inl b =>
    if a = b then -4 else if sourceAdjacent a b = true then 2 else 0
  | Sum.inl a, Sum.inr _ => if a = 8 then 2 else 0
  | Sum.inr _, Sum.inl b => if b = 8 then 2 else 0
  | Sum.inr _, Sum.inr _ => -2

example (i j : AegsFoldedIndex) :
    tdpBarFiniteLattice.obj.obj.pairing (aegsFoldedRoot i) (aegsFoldedRoot j) =
      expectedPairing i j := by
  fin_cases i <;> fin_cases j <;>
    norm_num [aegsFoldedRoot_pairing, expectedPairing, sourceAdjacent,
      aegsCentralCoeff, aegsEdgeCoeff, aegsUPairing, aegsTenOfNine,
      e10Root, e10RootE, e10RootF, e10RootW, e10Cartan,
      hyperbolicPlaneGramMatrix, Matrix.toBilin'_apply, Fin.sum_univ_two]

end LeanCategories.Lattices.Valued
