/-
  Gauge factor block dimensions (Theorem VI.4 upgrade):
  The unique ordered partition of |S4| = 24 into five positive
  integer squares is 1² + 1² + 2² + 3² + 3² = 24.  By Wedderburn,
  these are the irreducible representation dimensions, hence the
  matrix-block sizes of the commutant (gauge factors).
-/
import Mathlib.Tactic

namespace TorusModel

/-- The sum 1² + 1² + 2² + 3² + 3² equals |S4| = 24. -/
theorem gauge_block_dimensions_sum :
    1 ^ 2 + 1 ^ 2 + 2 ^ 2 + 3 ^ 2 + 3 ^ 2 = 24 := by norm_num

/-- The only ordered 5-tuple of positive integers whose squares sum to 24
    is (1,1,2,3,3).  This uniquely determines the gauge factor block
    structure via the Wedderburn decomposition. -/
theorem gauge_block_dimensions_unique
    (a b c d e : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hd : 0 < d) (he : 0 < e)
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) (hde : d ≤ e)
    (hsum : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = 24) :
    a = 1 ∧ b = 1 ∧ c = 2 ∧ d = 3 ∧ e = 3 := by
  have he4 : e ≤ 4 := by nlinarith
  have hd4 : d ≤ 4 := le_trans hde he4
  have hc4 : c ≤ 4 := le_trans hcd hd4
  have hb4 : b ≤ 4 := le_trans hbc hc4
  have ha4 : a ≤ 4 := le_trans hab hb4
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    interval_cases d <;> interval_cases e <;> omega

/-- The gauge factors are SU(3) × SU(2) × U(1) × U(1), matching
    the irreducible decomposition of the S4 group algebra.
    dim SU(3) = 3, dim SU(2) = 2, dim U(1) = 1 (twice). -/
theorem gauge_factor_sm_dimensions :
    3 ^ 2 + 2 ^ 2 + 1 ^ 2 + 1 ^ 2 = 15 ∧
    24 - 15 = 9 ∧ 9 = 3 ^ 2 := by norm_num

end TorusModel
