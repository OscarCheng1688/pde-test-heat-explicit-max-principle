import Mathlib.Data.Real.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.SplitIfs

/-!
# Discrete maximum principle for the explicit scheme of the 1D heat equation

Grid points `0, 1, …, N+1`, homogeneous Dirichlet data at `0` and `N+1`,
mesh ratio `r = Δt / Δx²`.  One step of the explicit (forward Euler, centred
in space) scheme is
`u'_j = u_j + r (u_{j+1} - 2 u_j + u_{j-1})` for `1 ≤ j ≤ N`, `u'_0 = u'_{N+1} = 0`.

Grid functions are modelled as `ℕ → ℝ`; values at indices `> N+1` are never
read by the scheme on interior points and are set to `0` by `step`.

This is a classical (known) result, formalized here only as a pipeline test.
-/

namespace HeatMax

/-- One step of the explicit scheme with homogeneous Dirichlet boundary values. -/
noncomputable def step (r : ℝ) (N : ℕ) (u : ℕ → ℝ) (j : ℕ) : ℝ :=
  if 1 ≤ j ∧ j ≤ N then u j + r * (u (j + 1) - 2 * u j + u (j - 1)) else 0

/-- Pointwise convex-combination estimate behind the discrete maximum principle. -/
theorem abs_update_le {r M a b c : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1 / 2)
    (ha : |a| ≤ M) (hb : |b| ≤ M) (hc : |c| ≤ M) :
    |b + r * (a - 2 * b + c)| ≤ M := by
  obtain ⟨ha1, ha2⟩ := abs_le.mp ha
  obtain ⟨hb1, hb2⟩ := abs_le.mp hb
  obtain ⟨hc1, hc2⟩ := abs_le.mp hc
  have hs : 0 ≤ 1 - 2 * r := by linarith
  have e1 : r * a ≤ r * M := mul_le_mul_of_nonneg_left ha2 hr0
  have e2 : r * (-M) ≤ r * a := mul_le_mul_of_nonneg_left ha1 hr0
  have e3 : r * c ≤ r * M := mul_le_mul_of_nonneg_left hc2 hr0
  have e4 : r * (-M) ≤ r * c := mul_le_mul_of_nonneg_left hc1 hr0
  have e5 : (1 - 2 * r) * b ≤ (1 - 2 * r) * M := mul_le_mul_of_nonneg_left hb2 hs
  have e6 : (1 - 2 * r) * (-M) ≤ (1 - 2 * r) * b := mul_le_mul_of_nonneg_left hb1 hs
  rw [abs_le]
  constructor <;> first | linarith | nlinarith

/-- C1(a): one step does not increase the maximum norm on the grid `0, …, N+1`
when `0 ≤ r ≤ 1/2`. -/
theorem step_bound {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1 / 2) {N : ℕ} {u : ℕ → ℝ} {M : ℝ}
    (hu : ∀ j, j ≤ N + 1 → |u j| ≤ M) :
    ∀ j, j ≤ N + 1 → |step r N u j| ≤ M := by
  intro j hj
  unfold step
  split_ifs with h
  · obtain ⟨h1, h2⟩ := h
    exact abs_update_le hr0 hr1 (hu (j + 1) (by omega)) (hu j (by omega))
      (hu (j - 1) (by omega))
  · rw [abs_zero]
    exact le_trans (abs_nonneg _) (hu 0 (Nat.zero_le _))

/-- C1(b): the bound persists for all time steps. -/
theorem iterate_bound {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1 / 2) {N : ℕ} {u : ℕ → ℝ} {M : ℝ}
    (hu : ∀ j, j ≤ N + 1 → |u j| ≤ M) (n : ℕ) :
    ∀ j, j ≤ N + 1 → |(step r N)^[n] u j| ≤ M := by
  induction n with
  | zero =>
    intro j hj
    exact hu j hj
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact step_bound hr0 hr1 ih

/-- Alternating initial datum on the grid `0, …, 4` (`N = 3`): `0, 1, -1, 1, 0`. -/
noncomputable def alt (j : ℕ) : ℝ :=
  if j = 2 then -1 else if 1 ≤ j ∧ j ≤ 3 then 1 else 0

theorem alt_bound : ∀ j, j ≤ 3 + 1 → |alt j| ≤ 1 := by
  intro j _
  unfold alt
  split_ifs <;> norm_num

theorem alt_one : alt 1 = 1 := by
  unfold alt
  norm_num

theorem alt_two : alt 2 = -1 := by
  unfold alt
  norm_num

theorem alt_three : alt 3 = 1 := by
  unfold alt
  norm_num

theorem step_alt_two (r : ℝ) : step r 3 alt 2 = 4 * r - 1 := by
  have h : step r 3 alt 2 = alt 2 + r * (alt 3 - 2 * alt 2 + alt 1) := by
    unfold step
    norm_num
  rw [h, alt_one, alt_two, alt_three]
  ring

/-- C2: for every `r > 1/2` the maximum-norm bound of C1 fails after one step. -/
theorem not_bound_of_half_lt {r : ℝ} (hr : 1 / 2 < r) : 1 < |step r 3 alt 2| := by
  rw [step_alt_two]
  have h : 0 < 4 * r - 1 := by linarith
  rw [abs_of_pos h]
  linarith

/-- C2 (packaged): for every `r > 1/2`, the datum `alt` satisfies the hypothesis of
C1 with `M = 1` on the grid `0, …, 4`, but the conclusion of C1 fails after one step. -/
theorem not_max_principle_of_half_lt {r : ℝ} (hr : 1 / 2 < r) :
    (∀ j, j ≤ 3 + 1 → |alt j| ≤ 1) ∧ ¬ (∀ j, j ≤ 3 + 1 → |step r 3 alt j| ≤ 1) := by
  refine ⟨alt_bound, fun h => ?_⟩
  have h2 := h 2 (by norm_num)
  have h3 := not_bound_of_half_lt hr
  linarith

/-- The hypotheses of `iterate_bound` are satisfiable by a nonzero datum. -/
example : ∀ n, ∀ j, j ≤ 3 + 1 → |(step (1 / 2) 3)^[n] alt j| ≤ 1 :=
  fun n => iterate_bound (by norm_num) (by norm_num) alt_bound n

end HeatMax
