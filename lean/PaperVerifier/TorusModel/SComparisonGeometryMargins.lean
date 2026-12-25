import Mathlib.Tactic

namespace TorusModel.SComparison

def hubSpacing : ℚ := 16 / 5
def hubRadius : ℚ := 8 / 5
def tubeWidth : ℚ := 3 / 2

/-- Exact separation margins used by the finite hub-and-tube geometry. -/
theorem geometry_margins :
    hubSpacing - 2 * hubRadius = 0 ∧
    hubSpacing - tubeWidth - hubRadius = 1 / 10 ∧
    hubSpacing - 2 * tubeWidth = 1 / 5 ∧
    hubSpacing - 2 = 6 / 5 ∧
    hubSpacing - 1 - tubeWidth = 7 / 10 := by
  norm_num [hubSpacing, hubRadius, tubeWidth]

end TorusModel.SComparison
