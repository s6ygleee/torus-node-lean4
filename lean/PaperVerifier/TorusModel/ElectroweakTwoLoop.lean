import Mathlib.Tactic

namespace TorusModel.ElectroweakTwoLoop

/-- The positive quadratic bracket used in the recorded two-loop n=4 ratio test.
This is only the exact finite algebraic part of the electroweak calculation. -/
theorem n4_ratio_bracket_pos (r : ℝ) :
    0 < 40 * r ^ 2 - 72 * r + 48 := by
  have h : 0 ≤ (r - (9 / 10 : ℝ)) ^ 2 := sq_nonneg (r - (9 / 10 : ℝ))
  nlinarith

/-- The corresponding discriminant is strictly negative. -/
theorem n4_ratio_discriminant_neg :
    (72 : ℝ) ^ 2 - 160 * (4 * 4 + 32) < 0 := by
  norm_num

end TorusModel.ElectroweakTwoLoop
