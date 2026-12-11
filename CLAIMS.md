# CLAIMS

All claims below are **known classical results** (reproduction for a pipeline test).

| ID | Paper location | Mathematical statement | Lean declaration | Status | Notes |
|---|---|---|---|---|---|
| C1 | Thm 2.1 | Explicit scheme for $u_t=u_{xx}$, homogeneous Dirichlet, $0\le r\le 1/2$: $\max_{0\le j\le N+1}\lvert u^n_j\rvert \le M$ for all $n$ if it holds at $n=0$ | `HeatMax.step_bound`, `HeatMax.iterate_bound` | formalized | Indices restricted to $j\le N+1$; grid functions modelled as $\mathbb N\to\mathbb R$, `step` returns 0 outside $1\le j\le N$. Non-vacuity `example` with $r=1/2$ and the datum of C2 |
| C2 | Prop 2.2 | $N=3$, $u^0=(0,1,-1,1,0)$: $u^1_2=4r-1$, so $\lvert u^1_2\rvert>1$ for all $r>1/2$ | `HeatMax.step_alt_two`, `HeatMax.not_bound_of_half_lt`, `HeatMax.not_max_principle_of_half_lt` | formalized | `step_alt_two` holds for every real $r$; `not_max_principle_of_half_lt` packages the counterexample: the hypothesis of C1 holds with $M=1$ but its conclusion fails after one step |

`formalized`: CI build passed (https://github.com/OscarCheng1688/pde-test-heat-explicit-max-principle/actions/runs/48764558833, commit f23d262, the last commit changing `lean/`), zero `sorry`, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).
