/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import LeanCategories.Catalogue.Semantics.Foundation.PublicTransportChecks

/-!
# Values of the published functions on finite sets

Each command applies published functions of
`CasCatalogue.Foundation.PublicTransport` to elements of finite sets and prints the result; a map
is printed as the list of its values. The file declares nothing and is not imported by
`LeanCategories/All.lean`. Run it with `lake env lean LeanCategories/Demo/PointedSets.lean`.
-/

open CategoryTheory CasCatalogue.Foundation.PublicTransport
open CasCatalogue.Foundation.PublicTransportChecks (exchangeCore)
open CasCatalogue.Foundation.Objects (fin)

-- The map `f : {0,1} → {0,1,2}` with `f 0 = 2` and `f 1 = 0`, as its list of values.
#eval
  let f : fin 2 ⟶ fin 3 := TypeCat.ofHom ![2, 0]
  IO.println ("f : {0,1} -> {0,1,2}            " ++
    ", ".intercalate ((List.finRange 2).map fun i => s!"{i} -> {f i}"))

-- `FreePointing` applied to `f`: the map `S(f, 1)` on `S({0,1},1) → S({0,1,2},1)`, which sends
-- the added point `*` to the added point.
#eval
  let f : fin 2 ⟶ fin 3 := TypeCat.ofHom ![2, 0]
  let show_ : (Fin 3 ⊕ Fin 1) → String := fun | .inl a => toString a | .inr _ => "*"
  let image (x : sumObj (fin 2) (fin 1)) : String := show_ ((freePointing.map f).hom x)
  IO.println ("f with an added point           " ++
    ", ".intercalate ((List.finRange 2).map fun i => s!"{i} -> {image (sumInl _ _ i)}") ++
    s!", * -> {image (sumInr _ _ 0)}")

-- `FreePointing` applied to the empty set: its carrier `S(∅,1)` has one element, the point.
#eval
  let count := @Fintype.card (freePointing.obj (fin 0)).obj
    (inferInstanceAs (Fintype (Fin 0 ⊕ Fin 1)))
  IO.println ("the empty set with a point      " ++ s!"{count} element")

-- The product of the pointed sets `({0,1}, 0)` and `({0,1,2}, 1)`: its number of elements and
-- its selected point.
#eval
  let P := pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 3) (constantPoint 1))
  let point : Fin 2 × Fin 3 := selectedPoint P 0
  let count := @Fintype.card
    (pointedProduct (pointed (fin 2) (constantPoint 0)) (pointed (fin 3) (constantPoint 1))).obj
    (inferInstanceAs (Fintype (Fin 2 × Fin 3)))
  IO.println ("({0,1}, 0) x ({0,1,2}, 1)       " ++
    s!"{count} elements, point ({point.fst},{point.snd})")

-- The object `q : K → {0,1,2}` of the coslice under `K = {k0,k1}`, with `q k0 = 2` and
-- `q k1 = 0`, given by copairing.
#eval
  let q : two ⟶ fin 3 := copair (constantPoint 2) (constantPoint 0)
  IO.println ("q : {k0,k1} -> {0,1,2}          " ++
    s!"k0 -> {q (twoPoint 0 0)}, k1 -> {q (twoPoint 1 0)}")

-- `SelectPoint(0)` and `SelectPoint(1)` applied to `q`: the selected points of the two pointed
-- sets.
#eval
  let q : two ⟶ fin 3 := copair (constantPoint 2) (constantPoint 0)
  let p₀ : Fin 3 := (selectPoint0.obj (cosliceMk q)).val
  let p₁ : Fin 3 := (selectPoint1.obj (cosliceMk q)).val
  IO.println ("points selected by q            " ++ s!"{p₀} and {p₁}")

-- The number of elements of `{0,1,2}`; its cardinal is `3` by `mk_fin`.
#eval
  IO.println ("|{0,1,2}|                       " ++ s!"{Fintype.card (fin 3)}")

-- The exchange of `0` and `1` as an isomorphism `coreMk` of `Core(Sets)`: its forward map, and
-- the forward map of its composite with itself.
#eval
  let values (g : fin 2 ⟶ fin 2) : String :=
    ", ".intercalate ((List.finRange 2).map fun i => s!"{i} -> {g i}")
  IO.println ("exchange of 0 and 1             " ++ values (coreForward exchangeCore) ++
    "; its composite with itself " ++ values (coreForward (exchangeCore ≫ exchangeCore)))
