import PaperVerifier.TorusModel.SIntervalMargin
import Mathlib.Tactic

namespace TorusModel.SComparison

def bjssOpenThreshold : ℚ := 8457 / 10000

/-- The certified comparison open-bond lower bound is strictly above the
    external one-dependent percolation threshold used in the comparison step. -/
theorem comparison_open_lower_bound_above_bjss :
    1 - (corridorFailureUpper + 2 * hubFailureUpper) > bjssOpenThreshold := by
  norm_num [corridorFailureUpper, hubFailureUpper, bjssOpenThreshold]

end TorusModel.SComparison
