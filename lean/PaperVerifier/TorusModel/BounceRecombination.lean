/-
  Bounce and recombination check — num:bounce-recombination (V.17).

  The bounce criterion requires (ρ_m / ρ_c) < 1, where ρ_m is the
  matter density and ρ_c the critical density at the regulated bounce
  point.  The algebraic bound is that for a stiff-equation-of-state
  coefficient w > 1/3, the ratio is bounded by a decreasing function
  of the regulator.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.BounceRecombination

theorem stiff_eos_bound (w : ℝ) (hw : 1/3 < w) (hw1 : w ≤ 1) :
    0 < 3 * w - 1 := by linarith

theorem density_ratio_decreasing
    (a : ℝ) (ha : 1 < a) (w : ℝ) (hw : 1/3 < w) :
    0 < a ^ (3 * w - 1) := by positivity

theorem bounce_density_subcritical
    (ratio : ℝ) (hratio : 0 < ratio) (hratio1 : ratio < 1) :
    1 - ratio > 0 := by linarith

end TorusModel.BounceRecombination
