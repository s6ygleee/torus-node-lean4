/-
  Infrared convergence — num:infrared-convergence (IX.8).

  The sequence of finite-volume free energies f_L converges as L → ∞.
  The algebraic content: the per-step correction is geometrically
  summable, ensuring the telescoping series converges absolutely.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.InfraredConvergence

theorem geometric_series_summable (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    Summable (fun n => r ^ n) :=
  summable_geometric_of_lt_one hr0 hr1

theorem correction_summable_of_geometric
    (C r : ℝ) (_hC : 0 ≤ C) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    Summable (fun n => C * r ^ n) :=
  (summable_geometric_of_lt_one hr0 hr1).mul_left C

theorem telescoping_sum_bound
    {f : ℕ → ℝ} {C r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hstep : ∀ n, |f (n + 1) - f n| ≤ C * r ^ n) :
    Summable (fun n => f (n + 1) - f n) := by
  apply Summable.of_norm_bounded _ ((summable_geometric_of_lt_one hr0 hr1).mul_left C)
  intro n; exact (Real.norm_eq_abs _).symm ▸ hstep n

end TorusModel.InfraredConvergence
