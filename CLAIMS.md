# CLAIMS

All claims below are **known classical results** (reproduction for a pipeline test).

| ID | Paper location | Mathematical statement | Lean declaration | Status | Notes |
|---|---|---|---|---|---|
| C1 | Thm 2.1 | Explicit scheme for $u_t=u_{xx}$, homogeneous Dirichlet, $0\le r\le 1/2$: $\max_{0\le j\le N+1}\lvert u^n_j\rvert \le M$ for all $n$ if it holds at $n=0$ | `HeatMax.step_bound`, `HeatMax.iterate_bound` | paper-only (Lean not yet built) | Indices restricted to $j\le N+1$ |
| C2 | Prop 2.2 | $N=3$, $u^0=(0,1,-1,1,0)$: $u^1_2=4r-1$, so $\lvert u^1_2\rvert>1$ for all $r>1/2$ | `HeatMax.step_alt_two`, `HeatMax.not_bound_of_half_lt` | paper-only (Lean not yet built) | |

Status will be changed to `formalized` only after `ci-check.sh` passes with zero `sorry` and standard axioms only.
