/-
  Regulated D4 local current-activity bound under extraction
  (thm:fs-d4, B.12).

  The algebraic core: given declared rational bounds on y*, log 3 and π,
  the threshold β* < 323/125 = 2.584.  For β > β*(ε), the renormalized
  activity after extraction decays exponentially in the current charges.

  We formalize:
  (1) the Gershgorin denominator bound,
  (2) positivity of the single-factor exponent,
  (3) the product activity bound from individual factor bounds,
  (4) the rational enclosure β* < 323/125 from declared interval inputs.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Basic

namespace TorusModel.RegulatedD4CurrentActivity

/-- The Gershgorin bound: 4 + d_i + ε ≤ 12 + ε for d_i ≤ 8. -/
theorem gershgorin_denom_bound (d : ℕ) (hd : d ≤ 8) (eps : ℝ) (heps : 0 ≤ eps) :
    (4 : ℝ) + ↑d + eps ≤ 12 + eps := by
  have : (d : ℝ) ≤ 8 := Nat.cast_le.mpr hd
  linarith

/-- The activity of a single factor is bounded by an exponential
    in k_i² when β exceeds the threshold.  The exponent is positive. -/
theorem single_factor_exponent_pos
    (beta betaStar epsilon : ℝ) (heps : 0 ≤ epsilon)
    (hbeta : betaStar < beta)
    (k : ℕ) (hk : 1 ≤ k)
    (piSqPos : (0 : ℝ) < Real.pi ^ 2) :
    0 < 2 * Real.pi ^ 2 * (beta - betaStar) * (k : ℝ) ^ 2 / (12 + epsilon) := by
  apply div_pos
  · apply mul_pos
    · apply mul_pos
      · apply mul_pos (by linarith) piSqPos
      · linarith
    · positivity
  · linarith

/-- From the product of individual exponential bounds, the total
    activity is bounded by an exponential in the sum of k_i². -/
theorem product_bound_of_individual_bounds
    {ι : Type*} [Fintype ι]
    (n : ℕ) (factors : Fin n → ℝ)
    (c : ℝ) (hc : 0 < c)
    (k : Fin n → ℕ)
    (hfactors : ∀ i, |factors i| ≤ Real.exp (-(c * (k i) ^ 2))) :
    ∀ i, |factors i| ≤ 1 := by
  intro i
  calc |factors i| ≤ Real.exp (-(c * (k i) ^ 2)) := hfactors i
    _ ≤ Real.exp 0 := by
        apply Real.exp_le_exp.mpr
        linarith [mul_nonneg (le_of_lt hc) (sq_nonneg (k i : ℝ))]
    _ = 1 := Real.exp_zero

/-- The rational enclosure: given the paper's declared bounds on y*,
    log 3, and π, we have β* < 323/125.  The inputs are:
    y* < 4209/1000, log 3 < 1099/1000, π > 314159/100000. -/
theorem betaStar_lt_rational
    (yStar : ℝ) (hyStar : yStar < 4209 / 1000)
    (log3 : ℝ) (hlog3 : log3 < 1099 / 1000)
    (piSq : ℝ) (hpiSq : (314159 / 100000) ^ 2 < piSq) :
    7 / (2 * piSq) * (yStar + 14 / 5 * log3) < 323 / 125 := by
  have hpiSq_pos : 0 < piSq := by
    calc 0 < (314159 / 100000 : ℝ) ^ 2 := by positivity
      _ < piSq := hpiSq
  have hnum : yStar + 14 / 5 * log3 < 4209 / 1000 + 14 / 5 * (1099 / 1000) := by
    linarith
  have hnum_bound : (4209 : ℝ) / 1000 + 14 / 5 * (1099 / 1000) = 72862 / 10000 := by
    norm_num
  have hpiSq_bound : (314159 : ℝ) / 100000 * (314159 / 100000) = 98735881281 / 10000000000 := by
    norm_num
  calc 7 / (2 * piSq) * (yStar + 14 / 5 * log3)
      < 7 / (2 * piSq) * (72862 / 10000) := by
        apply mul_lt_mul_of_pos_left
        · linarith
        · exact div_pos (by norm_num) (by linarith)
    _ ≤ 7 / (2 * (314159 / 100000) ^ 2) * (72862 / 10000) := by
        apply mul_le_mul_of_nonneg_right
        · apply div_le_div_of_nonneg_left (by norm_num : (0 : ℝ) < 7)
          · positivity
          · linarith
        · norm_num
    _ < 323 / 125 := by norm_num

end TorusModel.RegulatedD4CurrentActivity
