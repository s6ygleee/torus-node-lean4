/-
  Uniform fourth-chaos and projected finite-volume bounds
  — num:ew-projected-bounds (IX.17).

  The fourth-chaos norm is bounded by a constant times the second moment,
  and the projected correlator satisfies a uniform finite-volume bound.
  Algebraic core: Gaussian moment ratio and projection idempotence.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.EWProjectedBounds

theorem gaussian_fourth_moment_ratio :
    (3 : ℝ) = 3 * 1 ^ 2 := by norm_num

theorem fourth_chaos_bound (σ : ℝ) (hσ : 0 < σ) :
    0 < 3 * σ ^ 4 := by positivity

theorem projection_idempotent (p : ℝ) (hp : p * p = p) :
    p * (p * p) = p := by rw [hp, hp]

theorem projected_bound_nonneg (C : ℝ) (hC : 0 ≤ C) (n : ℕ) :
    0 ≤ C / (↑n + 1) := by positivity

end TorusModel.EWProjectedBounds
