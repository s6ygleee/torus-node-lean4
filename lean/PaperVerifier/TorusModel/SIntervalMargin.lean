import Mathlib.Tactic

namespace TorusModel.SComparison

/- Exact rational form of the numerical margin reported by the interval
   calculation.  The probabilistic interpretation of each input is external
   to this finite arithmetic theorem. -/
def corridorFailureUpper : ℚ := 11288940189096046 / 10^17
def hubFailureUpper : ℚ := 18431004276852795 / 10^18
def comparisonFailureThreshold : ℚ := 1543 / 10000

theorem combined_failure_upper_below_threshold :
    corridorFailureUpper + 2 * hubFailureUpper < comparisonFailureThreshold := by
  norm_num [corridorFailureUpper, hubFailureUpper, comparisonFailureThreshold]

theorem corresponding_open_probability_above_threshold :
    1 - (corridorFailureUpper + 2 * hubFailureUpper) > 1 - comparisonFailureThreshold := by
  exact sub_lt_sub_left (combined_failure_upper_below_threshold) 1

end TorusModel.SComparison

