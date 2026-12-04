/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.CategoricalPullback
public import Mathlib.CategoryTheory.Comma.Arrow
public import Mathlib.CategoryTheory.Limits.Shapes.FiniteProducts

@[expose] public section

/-!
# Arrow, diagram and operation objects

The ambient objects that classify operations (`FOUNDATIONS` §§8–9), declared where they are
generated and built from Mathlib's owners rather than re-implemented:

* the **product object** `E × E` of two objects of the ambient model (`Def. 8.1` writes
  `ℰ × ℰ`). Mathlib's pinned `Cat` carries no `HasBinaryProducts` instance, so the product is the
  explicit `Cat.of (E × E)` together with its two projections and the pairing `⟨F, G⟩`; the two
  projection laws `productPair_fst`, `productPair_snd` are theorems, so the name is earned by the
  half of the universal property that every declaration here uses;
* the **arrow object** `Ar(ℰ)` (`Def. 8.1`): Mathlib's `CategoryTheory.Arrow ↥E`, with endpoint
  evaluation `(ev₀, ev₁) : Ar(ℰ) ⟶ ℰ × ℰ` as `Arrow.leftFunc.prod' Arrow.rightFunc`;
* the **diagram object** `Fun(K, ℰ)` (`Def. 9.1`, `Def. 9.2`): the functor category of a small
  shape `K` into the ambient object. Smallness is not decoration: natural transformations over a
  shape in `Type u` live in `Type u`, so `Fun(K, ℰ)` is an object of the same ambient model
  `ObjCat.{u + 1, u}` as `ℰ`, which is what lets `DiagramExtension.lean` take a categorical
  pullback of `ℬ` along `Fun(∂K, ℰ) ⟵ Fun(K, ℰ)`;
* the **operation classifier** `Op_n(ℰ) = ℰ ×^h_{ℰ × ℰ} Ar(ℰ)` (`Def. 8.1`): the categorical
  pullback of the arrow object's endpoint evaluation along the arity functor `γ_n : X ↦ (Xⁿ, X)`,
  with its projection `U_n : Op_n(ℰ) ⟶ ℰ`. The relative form `𝒞.Op_n = 𝒞 ×^h_ℰ Op_n(ℰ)` of
  `Def. 8.4` is the same reindexing along a functor `𝒞 ⟶ ℰ`.

An object of `Op_n(ℰ)` is an object `X`, an arrow `a`, and the identification of `a`'s endpoints
with `(Xⁿ, X)`, i.e. an `n`-ary operation `Xⁿ ⟶ X` (`Def. 8.1`, `Example 8.2`). The operation is
a morphism of the ambient model and is never stored on a carrier, which is why it transports along
equivalences and not along arbitrary maps (`Remark 8.3`).
-/

namespace LeanCategories

open CategoryTheory CategoryTheory.Limits

universe u v uObj uHom

/-! ## The product object of the ambient model -/

/-- The product object `E × E` of two objects of the ambient model: the category product,
packaged back into the ambient model. Mathlib's `Cat` has no `HasBinaryProducts` instance at the
pinned revision, so the object is written out; `productPair_fst` and `productPair_snd` are its two
projection laws. -/
abbrev productObj (A B : ObjCat.{uObj, uHom}) : ObjCat.{uObj, uHom} :=
  Cat.of (↥A × ↥B)

/-- The first projection of the product object. -/
def productFst (A B : ObjCat.{uObj, uHom}) : productObj A B ⟶ A :=
  (CategoryTheory.Prod.fst (C := ↥A) (D := ↥B)).toCatHom

/-- The second projection of the product object. -/
def productSnd (A B : ObjCat.{uObj, uHom}) : productObj A B ⟶ B :=
  (CategoryTheory.Prod.snd (C := ↥A) (D := ↥B)).toCatHom

/-- The pairing `⟨F, G⟩` of two 1-morphisms with a common source: the product's universal map. -/
def productPair {X A B : ObjCat.{uObj, uHom}} (F : X ⟶ A) (G : X ⟶ B) : X ⟶ productObj A B :=
  (Functor.prod' F.toFunctor G.toFunctor).toCatHom

/-- First product law of `productObj`. -/
theorem productPair_fst {X A B : ObjCat.{uObj, uHom}} (F : X ⟶ A) (G : X ⟶ B) :
    productPair F G ≫ productFst A B = F := by
  apply CategoryTheory.Cat.ext
  rfl

/-- Second product law of `productObj`. -/
theorem productPair_snd {X A B : ObjCat.{uObj, uHom}} (F : X ⟶ A) (G : X ⟶ B) :
    productPair F G ≫ productSnd A B = G := by
  apply CategoryTheory.Cat.ext
  rfl

/-- The arrow object `Ar(ℰ)` (`Def. 8.1`): Mathlib's arrow category of the ambient object. -/
abbrev arrowObj (E : ObjCat.{uObj, uHom}) : ObjCat.{uObj, uHom} :=
  Cat.of (CategoryTheory.Arrow ↥E)

/-- The source map `ev₀ : Ar(ℰ) ⟶ ℰ` of an arrow. -/
def arrowFst (E : ObjCat.{uObj, uHom}) : arrowObj E ⟶ E :=
  (CategoryTheory.Arrow.leftFunc (C := ↥E)).toCatHom

/-- The target map `ev₁ : Ar(ℰ) ⟶ ℰ` of an arrow. -/
def arrowSnd (E : ObjCat.{uObj, uHom}) : arrowObj E ⟶ E :=
  (CategoryTheory.Arrow.rightFunc (C := ↥E)).toCatHom

/-- Endpoint evaluation `(ev₀, ev₁) : Ar(ℰ) ⟶ ℰ × ℰ` (`Def. 8.1`). -/
def endpointEval (E : ObjCat.{uObj, uHom}) : arrowObj E ⟶ productObj E E :=
  productPair (arrowFst E) (arrowSnd E)

/-- The arrow object as a classifier: the bare 1-morphism `(ev₀, ev₁) : Ar(ℰ) ⟶ ℰ × ℰ` and
nothing else (`Def. 5.1`, `Def. 5.2`). -/
def arrowClassifier (E : ObjCat.{uObj, uHom}) : Classifier (productObj E E) :=
  ⟨arrowObj E, endpointEval E⟩

/-- The diagram object `Fun(K, ℰ)` of a shape `K` (`Def. 9.1`, `Def. 9.2`): the functor category.
The shape is an object of `Cat.{0, 0}` — a small shape such as `WalkingParallelPair` or a finite
poset — so that its natural transformations live in `Type u` and `Fun(K, ℰ)` is an object of the
same ambient model `ObjCat.{u + 1, u}` as `ℰ`. -/
abbrev diagramObj (K : ObjCat.{0, 0}) (E : ObjCat.{u + 1, u}) : ObjCat.{u + 1, u} :=
  Cat.of (↥K ⥤ ↥E)

/-! ## The arity functor and the operation classifier -/

variable (E : Type u) [Category.{v} E]

/-- The binary product as a functor `E × E ⥤ E`. Mathlib carries the product on objects
(`Limits.prod`) and on pairs of morphisms (`Limits.prod.map`), and no bundled functor; the arity
functor needs one. -/
noncomputable def binaryProdFunctor [HasBinaryProducts E] : E × E ⥤ E where
  obj X := Limits.prod X.1 X.2
  map f := Limits.prod.map f.1 f.2
  map_id X := by
    refine Limits.prod.hom_ext ?_ ?_ <;> simp
  map_comp {X Y Z} f g := by
    refine Limits.prod.hom_ext ?_ ?_ <;> simp

/-- `Limits.prod.map` composed with `Limits.prod.map` is the product map of the composites. -/
theorem prod_map_comp_map {W X Y Z W' X' : E} [HasBinaryProducts E]
    (f : W ⟶ Y) (g : X ⟶ Z) (f' : W' ⟶ W) (g' : X' ⟶ X) :
    Limits.prod.map f' g' ≫ Limits.prod.map f g =
      Limits.prod.map (f' ≫ f) (g' ≫ g) := by
  refine Limits.prod.hom_ext ?_ ?_ <;> simp

/-- The `n`-ary power functor `X ↦ Xⁿ`. `0` is the terminal object and `1` is the identity — so
`Op_1` is the classifier of unary operations on the nose — and each further step appends one
factor, the recursion `X^{n+1} = Xⁿ × X`. -/
noncomputable def powerFunctor [HasBinaryProducts E] [HasTerminal E] : ℕ → (E ⥤ E)
  | 0 => (Functor.const E).obj (⊤_ E)
  | 1 => 𝟭 E
  | (n + 2) => Functor.prod' (powerFunctor (n + 1)) (𝟭 E) ⋙ binaryProdFunctor E

/-- The arity functor `γ_n : X ↦ (Xⁿ, X)` of `Def. 8.1`, with values in the product object. -/
noncomputable def arityFunctor [HasBinaryProducts E] [HasTerminal E] (n : ℕ) : E ⥤ E × E :=
  Functor.prod' (powerFunctor E n) (𝟭 E)

variable (n : ℕ) (F : ObjCat.{u + 1, u}) [HasBinaryProducts ↥F] [HasTerminal ↥F]

/-- **The operation classifier** `Op_n(ℰ) = ℰ ×^h_{ℰ × ℰ} Ar(ℰ)` of `Def. 8.1`: the arrow
classifier reindexed along the arity functor `γ_n`. Its total is `Op_n(ℰ)` and its forgetful
1-morphism the projection `U_n : Op_n(ℰ) ⟶ ℰ`. -/
noncomputable def operationClassifier : Classifier F :=
  (Classifier.reindex (arityFunctor ↥F n).toCatHom (arrowClassifier F)).asClassifier

/-- The total object `Op_n(ℰ)`. -/
noncomputable abbrev operationObj : ObjCat.{u + 1, u} :=
  (operationClassifier n F).total

/-- The projection `U_n : Op_n(ℰ) ⟶ ℰ` — the operation classifier itself. -/
noncomputable abbrev operationForget : operationObj n F ⟶ F :=
  (operationClassifier n F).forget

/-- The base projection of the pullback `Op_n(ℰ) = ℰ ×^h_{ℰ × ℰ} Ar(ℰ)`: the map `(X, μ) ↦ X`. -/
noncomputable abbrev operationBase : operationObj n F ⟶ F :=
  (Classifier.reindex (arityFunctor ↥F n).toCatHom (arrowClassifier F)).baseProjection

/-- The arrow projection `Op_n(ℰ) ⟶ Ar(ℰ)` carrying the operation morphism `μ`. -/
noncomputable abbrev operationArrow : operationObj n F ⟶ arrowObj F :=
  (Classifier.reindex (arityFunctor ↥F n).toCatHom (arrowClassifier F)).axiomProjection

/-- The 2-cell of the pullback square defining `Op_n(ℰ)`: the operation's endpoints are `Xⁿ` and
`X`, as an isomorphism of functors `Op_n(ℰ) ⟶ ℰ × ℰ`. -/
noncomputable def operationClassifier_square :
    (operationBase n F).toFunctor ⋙ arityFunctor ↥F n ≅
      (operationArrow n F).toFunctor ⋙ (endpointEval F).toFunctor :=
  (Classifier.reindex (arityFunctor ↥F n).toCatHom (arrowClassifier F)).square.iso

/-- The source comparison at an operation: `ev₀ μ ≅ Xⁿ`. -/
noncomputable def operationSourceIso (x : operationObj n F) :
    (arrowFst F).toFunctor.obj ((operationArrow n F).toFunctor.obj x) ≅
      (powerFunctor ↥F n).obj ((operationBase n F).toFunctor.obj x) :=
  (CategoryTheory.Prod.fst (C := ↥F) (D := ↥F)).mapIso ((operationClassifier_square n F).app x).symm

/-- The target comparison at an operation: `ev₁ μ ≅ X`. -/
noncomputable def operationTargetIso (x : operationObj n F) :
    (arrowSnd F).toFunctor.obj ((operationArrow n F).toFunctor.obj x) ≅
      ((operationBase n F).toFunctor.obj x) :=
  (CategoryTheory.Prod.snd (C := ↥F) (D := ↥F)).mapIso ((operationClassifier_square n F).app x).symm

/-- The operation morphism of an object of `Op_n(ℰ)`, as the arrow `Xⁿ ⟶ X` that `Def. 8.1`
calls `μ`. The two endpoint comparisons turn the arrow into one between the prescribed endpoints. -/
noncomputable def operationMorphism (x : operationObj n F) :
    (powerFunctor ↥F n).obj ((operationBase n F).toFunctor.obj x) ⟶
      ((operationBase n F).toFunctor.obj x) :=
  (operationSourceIso n F x).inv ≫
    (CategoryTheory.Arrow.hom ((operationArrow n F).toFunctor.obj x)) ≫
      (operationTargetIso n F x).hom

/-- The relative operation classifier `𝒞.Op_n = 𝒞 ×^h_ℰ Op_n(ℰ)` of `Def. 8.4`: operations on the
image of a functor `G : 𝒞 ⟶ ℰ`, as the operation classifier reindexed along `G`. -/
noncomputable def relativeOperationClassifier {C : ObjCat.{u + 1, u}} (G : C ⟶ F) : Classifier C :=
  (Classifier.reindex G (operationClassifier n F)).asClassifier

end LeanCategories
