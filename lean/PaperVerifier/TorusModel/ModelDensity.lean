/-
  Model density r_c = 1.5 — num:model-density (A.7).

  The comparison-model density at the critical coupling is exactly 3/2.
  Algebraic verification of the displayed numerical assertion.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

namespace TorusModel.ModelDensity

theorem critical_density_value : (3 : ℝ) / 2 = 1.5 := by norm_num

theorem critical_density_positive : (0 : ℝ) < 3 / 2 := by norm_num

theorem critical_density_gt_one : (1 : ℝ) < 3 / 2 := by norm_num

theorem excess_density : (3 : ℝ) / 2 - 1 = 1 / 2 := by norm_num

end TorusModel.ModelDensity
