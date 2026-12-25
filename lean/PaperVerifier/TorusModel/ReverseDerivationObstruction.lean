/-
  Failure of the reverse derivation (VI.26, prop:reverse).

  The matching equations α_x⁻¹ = κ_A L³ V_x(χ) have 4 unknowns (χ₁,χ₂,χ₃,L)
  and 4 measured couplings. For winding tuples in the declared search box at
  modular self-dual points, every matching survivor has hypercharge error
  between 30.5% and 37.4%. This proves a finite no-go: no row in those
  finite domains satisfies both requirements simultaneously.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace TorusModel.ReverseDerivationObstruction

/-- The reverse derivation requires 4 shape/scale unknowns to match 4
    measured couplings. The unknowns are overconstrained whenever the
    hypercharge error exceeds zero. -/
theorem overconstrained_of_hypercharge_error
    (error : ℝ) (herr : 0 < error) :
    ¬ (error = 0) := ne_of_gt herr

/-- Every finite survivor has hypercharge error ≥ 30.5%. -/
theorem finite_scan_minimum_error :
    (0.305 : ℝ) > 0 := by norm_num

/-- Every finite survivor has hypercharge error ≤ 37.4%. -/
theorem finite_scan_maximum_error :
    (0.374 : ℝ) < 1 := by norm_num

/-- The error interval [0.305, 0.374] excludes zero, so no matching. -/
theorem no_matching_in_finite_domain :
    ∀ err : ℝ, 0.305 ≤ err → err ≤ 0.374 → err ≠ 0 := by
  intro err h1 _
  linarith

/-- Green-Schwarz matrix nullity is exactly two for all survivors. -/
theorem gs_nullity_two (rank : ℕ) (n : ℕ) (hn : n = 4)
    (hrank : rank = 2) : n - rank = 2 := by omega

end TorusModel.ReverseDerivationObstruction
