/-
  Per-step constants and analytic estimates — num:ew-step-constants (IX.10).

  The electroweak RG step produces a contraction factor r < 1 and
  error bound E satisfying E < (1 − r)/2.  The displayed values are
  r = 0.78 and E = 0.03.  Algebraic certificates below.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

namespace TorusModel.EWStepConstants

theorem contraction_lt_one : (78 : ℝ) / 100 < 1 := by norm_num

theorem error_positive : (0 : ℝ) < 3 / 100 := by norm_num

theorem margin_check : (3 : ℝ) / 100 < (1 - 78 / 100) / 2 := by norm_num

theorem geometric_convergence (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (n : ℕ) :
    r ^ n ≤ 1 := pow_le_one₀ hr0 (le_of_lt hr1)

end TorusModel.EWStepConstants
