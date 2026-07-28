# NeoMathlib

`NeoMathlib` is a source-level extraction from Mathlib 4.32.0 intended as a
shared baseline for formalizing textbooks in mathematical analysis, linear
algebra, and calculus.

## Scope

The extraction is the exact transitive Mathlib import closure of:

```lean
Mathlib.Tactic
Mathlib.Analysis.SpecialFunctions.Log.Base
Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
```

This gives:

- all 358 `Mathlib.Tactic.*` modules;
- real numbers, square roots, and the ordered-field infrastructure;
- real and complex exponentials;
- natural and arbitrary-base logarithms;
- real powers;
- sine, cosine, tangent, inverse trigonometric functions, and standard bounds.

The closure contains exactly 2,835 Mathlib modules, 38,173,353 bytes of source,
and 933,667 source lines. The exact module list is recorded in
`scripts/neomathlib-closure.txt`.

The two graphical widget tactics also read six Penrose resource files at
compile time. Their combined size is 16,310 bytes; they are kept under
`widget/src/penrose` and do not change the 2,835-module count.

## Build

Lean and all external packages are pinned to the exact versions used by
Mathlib 4.32.0.

```bash
lake update
lake build
lake env lean Example.lean
```

On the current machine the project occupies about 45 MiB without `.lake`;
the fully compiled `.lake` directory, including all external dependencies,
occupies about 4.1 GiB. Build-directory size varies by platform and toolchain.

## Use

```lean
import NeoMathlib

example (x : ℝ) : (x + 1) ^ 2 = x ^ 2 + 2 * x + 1 := by
  ring
```

The extracted source files retain their original `Mathlib.*` module names and
upstream Apache-2.0 license headers. The aggregate entry point is
`import NeoMathlib`.
