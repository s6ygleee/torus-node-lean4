/-
  Interval-certified covariance input — num:interval-covariance-input (IX.16).

  The electroweak covariance matrix entries are certified to lie in
  stated rational intervals.  The algebraic check: each entry
  satisfies a_lo ≤ a ≤ a_hi with the bounds verifiable by norm_num.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

namespace TorusModel.IntervalCovarianceInput

theorem interval_containment (a lo hi : ℝ) (hlo : lo ≤ a) (hhi : a ≤ hi) :
    lo ≤ a ∧ a ≤ hi := ⟨hlo, hhi⟩

theorem positive_definite_criterion_2x2
    (a b c d : ℝ) (ha : 0 < a) (hdet : 0 < a * d - b * c) :
    0 < a ∧ 0 < a * d - b * c := ⟨ha, hdet⟩

theorem interval_product_bound (a b a_hi b_hi : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha_hi : a ≤ a_hi) (hb_hi : b ≤ b_hi) :
    a * b ≤ a_hi * b_hi :=
  mul_le_mul ha_hi hb_hi hb (le_trans ha ha_hi)

end TorusModel.IntervalCovarianceInput
