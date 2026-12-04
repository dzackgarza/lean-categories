/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.CategoricalPullback
public import LeanCategories.CategoryTheory.OneCat.Reindex

@[expose] public section

/-!
# Categorical pullback coherences (moved to their owners)

The identity and composition equivalences of the categorical pullback, and the reindexing
coherences built from them, lived in this file as `pullbackIdEquiv`, `pullbackCompEquiv` and the
record wrappers `ReindexIdIso`/`ReindexCompIso`. Feature 005 T002 (lean-categories#30) states them
where they belong:

* the pullback coherences, the 2-commutative squares of classifiers and the universal property of
  reindexing are in `CategoryTheory/OneCat/CategoricalPullback.lean`;
* the reindexing equivalences `reindexIdEquiv`, `reindexCompEquiv` and `reindexOfPropertyEquiv` are
  in `CategoryTheory/OneCat/Reindex.lean`.

Both record wrappers are gone: identity and composition are theorems about `Classifier.reindex`,
not fields a consumer supplies. This module remains only as the import path that downstream code
may still name, and declares nothing of its own.
-/
