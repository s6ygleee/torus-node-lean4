/-
  Algebraic core of the axis-momentum counterexample for the periodic D4
  root-link complex. The incidence calculation that produces the invariant
  2 by 2 block is a separate finite certificate. This file verifies the
  exact inequality once that block has been obtained.
-/
import Mathlib.Tactic

namespace TorusModel.D4CoexactAxis

/-- The lower eigenvalue of the normalized axis block is strictly below the
    cubic comparison value for every nontrivial half-angle parameter. -/
theorem lower_eigenvalue_lt_cubic
    {t : ℝ} (ht0 : 0 < t) (ht1 : t < 1) :
    6 - 2 * Real.sqrt (9 - 8 * t) < 4 * t := by
  have hrad : 0 ≤ 9 - 8 * t := by linarith
  have hsqrt0 : 0 ≤ Real.sqrt (9 - 8 * t) := Real.sqrt_nonneg _
  have hsq : (Real.sqrt (9 - 8 * t)) ^ 2 = 9 - 8 * t := by
    simpa using Real.sq_sqrt hrad
  have hstrict : (3 - 2 * t) ^ 2 < 9 - 8 * t := by
    nlinarith [mul_pos ht0 (sub_pos.mpr ht1)]
  have hsqrt : 3 - 2 * t < Real.sqrt (9 - 8 * t) := by
    nlinarith
  linarith

/-- At volume L=3 the exact lower block eigenvalue is below the scalar value
    3. This is the displayed finite specialization in the manuscript. -/
theorem volume_three_specialization :
    6 - 2 * Real.sqrt 3 < (3 : ℝ) := by
  have hsqrt3 : (Real.sqrt 3) ^ 2 = (3 : ℝ) := by norm_num
  have hsqrt0 : 0 ≤ Real.sqrt 3 := Real.sqrt_nonneg _
  nlinarith

end TorusModel.D4CoexactAxis
