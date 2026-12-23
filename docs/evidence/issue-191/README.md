# Reproduction of #191 on 56c6e9152e1e14850b6e15a4235d259a603c0618

Apply `power-object-rows-red.patch` to that revision and run:

```sh
just test-file LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean
```

Lean 4.37.0-rc2; Mathlib f32678fb6cd34a4a6cd8eb0f89cab6197b079716. The native build returned exit 1 after 30.970 s; the actual error was:

```text
error: LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean:283:0: unregistered computation morphism mor.sets.member
```

The installed test-commit elaborates staged Lean modules, so it correctly rejects the red module. This commit preserves the exact tested source diff as the reproducible red proof rather than disabling that check. The same regression must be compiled unchanged with the repair.
