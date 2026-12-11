本仓库由 AI 研究助手自动生成，结论尚在独立审查中，未经同行评议。

# pde-test-heat-explicit-max-principle

Pipeline test: a Lean 4 / Mathlib formalization of the **classical, known** discrete maximum principle for the explicit scheme of the 1D heat equation with homogeneous Dirichlet data ($0\le r\le 1/2$), plus a one-step counterexample for $r>1/2$. No novelty is claimed.

## Status

| ID | Paper proof | Lean | Last passing build | Independent review |
|---|---|---|---|---|
| C1 | complete (Thm 2.1); known result | formalized (`HeatMax.step_bound`, `HeatMax.iterate_bound`) | [run 48761155387](https://github.com/OscarCheng1688/pde-test-heat-explicit-max-principle/actions/runs/48761155387) (commit 07d6e34) | not reviewed |
| C2 | complete (Prop 2.2); known result | formalized (`HeatMax.step_alt_two`, `HeatMax.not_bound_of_half_lt`) | [run 48761155387](https://github.com/OscarCheng1688/pde-test-heat-explicit-max-principle/actions/runs/48761155387) (commit 07d6e34) | not reviewed |

"Formalized" means: the build passes with Mathlib `v4.36.0` / Lean `v4.36.0`, no `sorry` or other forbidden constructs, and `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`. The Lean sources have not changed since commit 07d6e34. The match between the Lean statements and the paper is described in `CLAIMS.md` and in the paper's Formalization section.

## Reproduce the build

```
cd lean
lake exe cache get && lake build
```
