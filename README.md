本仓库由 AI 研究助手自动生成，结论尚在独立审查中，未经同行评议。

# pde-test-heat-explicit-max-principle

Pipeline test: a Lean 4 / Mathlib formalization of the **classical, known** discrete maximum principle for the explicit scheme of the 1D heat equation with homogeneous Dirichlet data ($0\le r\le 1/2$), plus a one-step counterexample for $r>1/2$. No novelty is claimed.

## Status

| ID | Paper proof | Lean | Last passing build | Independent review |
|---|---|---|---|---|
| C1 | complete (Thm 2.1) | not yet built | — | not reviewed |
| C2 | complete (Prop 2.2) | not yet built | — | not reviewed |

## Reproduce the build

```
cd lean
lake exe cache get && lake build
```
