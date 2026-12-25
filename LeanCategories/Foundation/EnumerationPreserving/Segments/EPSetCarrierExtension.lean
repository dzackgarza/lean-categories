module

public import LeanCategories.Foundation.EnumerationPreserving.Segments.Basic

@[expose] public section

/-!
# Initial segments of enumerated sets

The statement `EPSet.carrierExtension`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

def EPSet.carrierExtension :
    (Functor.LeftExtension.mk EPSet.carrier
      (𝟙 (EPSet.finite.ι ⋙ EPSet.carrier))).IsPointwiseLeftKanExtension := by
  have realized_of_le (E : RankedSet) {k r : ℕ} (hr : E.realized r) (hkr : k ≤ r) :
      E.realized k := by
    rcases E with ⟨carrier, shape, ranking⟩
    cases shape with
    | finite n =>
        simp only [RankedSet.realized] at hr ⊢
        omega
    | omega => trivial

  have initialSegment_finite (m : ℕ) (X : EPSet) :
      EPSet.finite ((EPSet.initialSegment m).obj X) := by
    obtain ⟨⟨_, shape, _⟩⟩ := X
    cases shape <;> rfl

  have initialSegment_realized (m : ℕ) (X : EPSet) (k : ℕ) :
      ((EPSet.initialSegment m).obj X).ranked.realized k ↔ k < m ∧ X.ranked.realized k := by
    obtain ⟨⟨_, shape, _⟩⟩ := X
    cases shape <;> simp [RankedSet.realized, EPSet.initialSegment]

  have initialSegment_indexOf (m : ℕ) (X : EPSet) (x : X.ranked.carrier)
      (hx : X.ranked.indexOf x < m) :
      ((EPSet.initialSegment m).obj X).ranked.indexOf ⟨x, hx⟩ = X.ranked.indexOf x := by
    obtain ⟨⟨_, shape, _⟩⟩ := X
    cases shape <;> rfl

  have nonempty_hom_iff (X Y : EPSet) :
      ¬ IsEmpty (X ⟶ Y) ↔ ∀ k, X.ranked.realized k → Y.ranked.realized k := by
    constructor
    · intro h k hk
      by_cases hR : Y.ranked.realized k
      · exact hR
      · exact (h ⟨fun f => hR (by
          have h1 := f.indexOf_toFun (X.ranked.nth k hk)
          rw [RankedSet.indexOf_nth] at h1
          have h2 := Y.ranked.realized_indexOf (f.toFun (X.ranked.nth k hk))
          rwa [h1] at h2)⟩).elim
    · intro h hE
      exact hE.false
        { toFun := fun x => Y.ranked.nth (X.ranked.indexOf x) (h _ (X.ranked.realized_indexOf x)),
          indexOf_toFun := fun x => RankedSet.indexOf_nth Y.ranked (X.ranked.indexOf x) _ }

  have hom_subsingleton (X Y : EPSet) : Subsingleton (X ⟶ Y) := by
    constructor
    intro f g
    rcases f with ⟨ff, hf⟩
    rcases g with ⟨fg, hg⟩
    have h : ff = fg := by
      funext x
      apply Y.ranked.indexOf_injective
      rw [hf x, hg x]
    cases h
    rfl

  intro X
  let D := CostructuredArrow.proj EPSet.finite.ι X ⋙ (EPSet.finite.ι ⋙ EPSet.carrier)
  let c : Limits.Cocone D :=
    { pt := EPSet.carrier.obj X
      ι :=
        { app := fun g => EPSet.carrier.map g.hom
          naturality := by
            intro g h φ
            dsimp [D, CostructuredArrow.proj, Comma.snd, Functor.comp]
            rw [← Functor.map_comp]
            congr 1
            exact CostructuredArrow.w φ } }
  let Y (x : X.ranked.carrier) : EPSet.finite.FullSubcategory :=
    ⟨(EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X, initialSegment_finite _ _⟩
  let g (x : X.ranked.carrier) : CostructuredArrow EPSet.finite.ι X :=
    CostructuredArrow.mk (Y := Y x) (EPSet.segment X _)
  let x0 (x : X.ranked.carrier) :
      ((EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X).ranked.carrier :=
    ⟨x, Nat.lt_succ_self _⟩
  change Limits.IsColimit c
  have canonical_map (h : CostructuredArrow EPSet.finite.ι X) (y : D.obj h)
      (x : X.ranked.carrier) (hx : c.ι.app h y = x) :
      ∃ φ : g x ⟶ h, D.map φ (x0 x) = y := by
    let Y0 := h.left.obj
    have hxy : X.ranked.indexOf x = Y0.ranked.indexOf y := by
      have h' := h.hom.indexOf_toFun y
      change X.ranked.indexOf (h.hom.toFun y) = Y0.ranked.indexOf y at h'
      change h.hom.toFun y = x at hx
      rwa [hx] at h'
    have hreal : ∀ k,
        ((EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X).ranked.realized k →
        Y0.ranked.realized k := by
      intro k hk
      have hk' := (initialSegment_realized _ _ _).mp hk
      have hr : Y0.ranked.realized (X.ranked.indexOf x) := by
        rw [hxy]
        exact Y0.ranked.realized_indexOf y
      exact realized_of_le Y0.ranked hr (Nat.le_of_lt_succ hk'.1)
    have hne : ¬ IsEmpty (((EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X) ⟶ Y0) :=
      (nonempty_hom_iff _ _).mpr hreal
    let v : ((EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X) ⟶ Y0 :=
      Classical.choice (not_isEmpty_iff.mp hne)
    let v' : Y x ⟶ h.left := ObjectProperty.homMk v
    let φ : g x ⟶ h := CostructuredArrow.homMk v' (by
      change v ≫ h.hom = EPSet.segment X _
      exact (hom_subsingleton _ _).elim _ _)
    refine ⟨φ, ?_⟩
    change v.toFun (x0 x) = y
    apply Y0.ranked.indexOf_injective
    calc
      Y0.ranked.indexOf (v.toFun (x0 x)) =
          ((EPSet.initialSegment (X.ranked.indexOf x + 1)).obj X).ranked.indexOf (x0 x) :=
        v.indexOf_toFun _
      _ = X.ranked.indexOf x := initialSegment_indexOf _ _ _ _
      _ = Y0.ranked.indexOf y := hxy
  have canonical_image (x : X.ranked.carrier) : c.ι.app (g x) (x0 x) = x := by
    change (EPSet.segment X _).toFun (x0 x) = x
    rfl
  have canonical_value (s : Limits.Cocone D) (h : CostructuredArrow EPSet.finite.ι X)
      (y : D.obj h) :
      s.ι.app h y = s.ι.app (g (c.ι.app h y)) (x0 (c.ι.app h y)) := by
    obtain ⟨φ, hφ⟩ := canonical_map h y (c.ι.app h y) rfl
    have hw := ConcreteCategory.congr_hom (s.w φ) (x0 (c.ι.app h y))
    change s.ι.app h (D.map φ (x0 (c.ι.app h y))) =
      s.ι.app (g (c.ι.app h y)) (x0 (c.ι.app h y)) at hw
    rwa [hφ] at hw
  let desc (s : Limits.Cocone D) : c.pt ⟶ s.pt :=
    TypeCat.ofHom fun x => s.ι.app (g x) (x0 x)
  refine { desc := desc, fac := ?_, uniq := ?_ }
  · intro s j
    ext y
    change s.ι.app (g (c.ι.app j y)) (x0 (c.ι.app j y)) = s.ι.app j y
    exact (canonical_value s j y).symm
  · intro s m hm
    refine TypeCat.Hom.ext (TypeCat.Fun.ext (funext fun (x : X.ranked.carrier) => ?_))
    have hx := ConcreteCategory.congr_hom (hm (g x)) (x0 x)
    change m (c.ι.app (g x) (x0 x)) = s.ι.app (g x) (x0 x) at hx
    rw [canonical_image x] at hx
    exact hx

end LeanCategories.Foundation
