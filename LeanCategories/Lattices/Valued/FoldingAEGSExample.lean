module

public import LeanCategories.Lattices.Valued.FoldingTdpE8DiagramAtDefinition37
public import LeanCategories.Lattices.Valued.FoldingTdpE8NoFoldDropped


@[expose] public section

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

theorem tdpFoldedE8Diagram_edges_cases (i j : Fin 8) :
    tdpFoldedE8Diagram.edges i j = 1 ∨ tdpFoldedE8Diagram.edges i j = 1 / 4 ∨
      tdpFoldedE8Diagram.edges i j = 0 := by
  rw [tdpFoldedE8Diagram_edges_formula, e8GramMatrix_eq]
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one] <;>
    norm_num

end LeanCategories.Lattices.Valued
