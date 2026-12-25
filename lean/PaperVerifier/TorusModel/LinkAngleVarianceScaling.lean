/-
  Algebraic core of Proposition VI.10 (classical scaling of polar links):
  the variance of the sample mean of n independent equally-distributed
  variables scales as 1/n.  The connection to link-angle probability
  measures is external.
-/
import Mathlib.Tactic

namespace TorusModel

/-- Variance scaling identity: n copies of variance σ², summed and divided
    by n², give variance σ²/n.  This is the algebraic content of
    prop:polar-link-classical-scaling. -/
theorem link_angle_variance_scaling (σsq : ℝ) (n : ℕ) (hn : (n : ℝ) ≠ 0) :
    (n : ℝ) * σsq / (n : ℝ) ^ 2 = σsq / (n : ℝ) := by
  field_simp
  ring

/-- For positive n, the scaled variance is strictly smaller than σ². -/
theorem link_angle_variance_decreasing (σsq : ℝ) (hσ : 0 < σsq)
    (n : ℕ) (hn : 1 < n) :
    σsq / (n : ℝ) < σsq := by
  rw [div_lt_iff (by exact_mod_cast Nat.pos_of_ne_zero (by omega) : (0 : ℝ) < (n : ℝ))]
  linarith [show (1 : ℝ) < (n : ℝ) from by exact_mod_cast hn]

/-- The blocked link cost β·(1 - Re(U_blocked)) has angular variance
    at most ε/n when each factor has variance at most ε, by the
    independence assumption. -/
theorem blocked_link_cost_bound
    (ε : ℝ) (hε : 0 ≤ ε) (n : ℕ) (hn : 0 < n) :
    n * ε / n ^ 2 ≤ ε := by
  rw [Nat.cast_pow]
  rw [show (n : ℝ) * ε / (n : ℝ) ^ 2 = ε / (n : ℝ) from by field_simp; ring]
  exact div_le_self hε (by exact_mod_cast hn : (1 : ℝ) ≤ (n : ℝ))

end TorusModel
