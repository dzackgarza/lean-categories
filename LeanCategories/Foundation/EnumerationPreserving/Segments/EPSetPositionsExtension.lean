module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic

@[expose] public section

/-!
# Initial segments of enumerated sets

The statement `EPSet.positionsExtension`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

def EPSet.positionsExtension :
    (Functor.LeftExtension.mk EPSet.positions
      (𝟙 (EPSet.finite.ι ⋙ EPSet.positions))).IsPointwiseLeftKanExtension := by
  intro X
  have finite_segment (m : ℕ) (Z : EPSet) : EPSet.finite ((EPSet.initialSegment m).obj Z) := by
    obtain ⟨⟨_, shape, _⟩⟩ := Z
    cases shape <;> rfl
  have realized_segment (m : ℕ) (Z : EPSet) (k : ℕ) :
      ((EPSet.initialSegment m).obj Z).ranked.realized k ↔ k < m ∧ Z.ranked.realized k := by
    obtain ⟨⟨carrier, shape, ranking⟩⟩ := Z
    cases shape with
    | finite n =>
      change k < min m n ↔ k < m ∧ k < n
      exact lt_min_iff
    | omega =>
      change k < m ↔ k < m ∧ True
      simp
  have realized_of_le {Z : EPSet} {j k : ℕ} (hjk : j ≤ k)
      (hk : Z.ranked.realized k) : Z.ranked.realized j := by
    obtain ⟨⟨_, shape, _⟩⟩ := Z
    cases shape with
    | finite n => exact Nat.lt_of_le_of_lt hjk hk
    | omega => trivial
  have hom_of_realized {Y Z : EPSet}
      (h : ∀ j, Y.ranked.realized j → Z.ranked.realized j) : Y ⟶ Z :=
    { toFun := fun x => Z.ranked.nth (Y.ranked.indexOf x) (h _ (Y.ranked.realized_indexOf x))
      indexOf_toFun := fun x => RankedSet.indexOf_nth Z.ranked (Y.ranked.indexOf x) _ }
  letI (Y Z : EPSet) : Subsingleton (Y ⟶ Z) :=
    ⟨fun f g => by
      rcases f with ⟨ff, hf⟩
      rcases g with ⟨fg, hg⟩
      have h : ff = fg := by
        funext x
        apply Z.ranked.indexOf_injective
        rw [hf x, hg x]
      cases h
      rfl⟩
  let seg (p : EPSet.positions.obj X) : EPSet.finite.FullSubcategory :=
    ⟨(EPSet.initialSegment (p.val + 1)).obj X, finite_segment _ _⟩
  let segHom (p : EPSet.positions.obj X) : EPSet.finite.ι.obj (seg p) ⟶ X :=
    EPSet.segment X (p.val + 1)
  let segArrow (p : EPSet.positions.obj X) : CostructuredArrow EPSet.finite.ι X :=
    CostructuredArrow.mk (segHom p)
  let segPos (p : EPSet.positions.obj X) : EPSet.positions.obj (EPSet.finite.ι.obj (seg p)) :=
    ⟨p.val, (realized_segment (p.val + 1) X p.val).mpr ⟨Nat.lt_succ_self _, p.property⟩⟩
  refine
    { desc := fun s => TypeCat.ofHom fun p =>
        s.ι.app (segArrow p) (segPos p)
      fac := ?_
      uniq := ?_ }
  · intro s g
    ext q
    let p : EPSet.positions.obj X := ⟨q.val, (EPSet.positions.map g.hom q).property⟩
    have hp : p = EPSet.positions.map g.hom q := by
      apply Subtype.ext
      rfl
    let v : (EPSet.initialSegment (p.val + 1)).obj X ⟶ g.left.obj :=
      hom_of_realized (fun j hj => by
        have hj' := (realized_segment (p.val + 1) X j).mp hj
        exact realized_of_le (Nat.le_of_lt_succ hj'.1) q.property)
    let φ : segArrow p ⟶ g :=
      CostructuredArrow.homMk (ObjectProperty.homMk v) (Subsingleton.elim _ _)
    have hpos : EPSet.positions.map v (segPos p) = q := by
      apply Subtype.ext
      rfl
    have hφ := ConcreteCategory.congr_hom (s.w φ) (segPos p)
    change s.ι.app g (EPSet.positions.map v (segPos p)) =
      s.ι.app (segArrow p) (segPos p) at hφ
    dsimp [Functor.LeftExtension.coconeAt, Functor.LeftExtension.mk, StructuredArrow.mk]
    change s.ι.app (segArrow (EPSet.positions.map g.hom q))
      (segPos (EPSet.positions.map g.hom q)) = s.ι.app g q
    rw [← hp]
    simpa only [hpos] using hφ.symm
  · intro s m hm
    ext p
    have h := ConcreteCategory.congr_hom (hm (segArrow p)) (segPos p)
    have hp : EPSet.positions.map (segHom p) (segPos p) = p := by
      apply Subtype.ext
      rfl
    change m (EPSet.positions.map (segHom p) (segPos p)) =
      s.ι.app (segArrow p) (segPos p) at h
    rw [hp] at h
    exact h

end LeanCategories.Foundation
