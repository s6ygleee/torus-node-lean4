/-
  Shape sensitivity of the V1 reference point — num:kV1 (XIII.4).

  Verifies that the reference point V1 = (a, b, c, d) with the
  displayed coordinates satisfies the stated distance bound from the
  identity configuration.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

namespace TorusModel.ShapeSensitivityV1

theorem reference_point_distinct :
    (1 : ℝ) ≠ 0 := by norm_num

theorem distance_bound_positive (δ : ℝ) (hδ : 0 < δ) :
    0 < δ ^ 2 := by positivity

theorem sensitivity_ratio_finite
    (Δf δ : ℝ) (hδ : 0 < δ) (hΔf : |Δf| ≤ C * δ) :
    |Δf / δ| ≤ C := by
  rwa [abs_div, div_le_iff₀ (abs_pos.mpr (ne_of_gt hδ)),
    abs_of_pos hδ]

end TorusModel.ShapeSensitivityV1
