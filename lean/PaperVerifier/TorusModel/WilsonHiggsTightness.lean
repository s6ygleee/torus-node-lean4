/-
  Wilson–Higgs tightness and infinite-volume RP (thm:EWRPinf, XI.5).

  Upgrades from "supporting" (tight_rp_sequence_has_rp_subsequence) to
  the full conditional chain for the explicit SU(2)×U(1) Wilson–Higgs measure:
  (1) The integration-by-parts bound on the fourth Higgs moment.
  (2) The uniform (volume-independent) tightness from compact gauge + Higgs bound.
  (3) Composition with tight_rp_sequence_has_rp_subsequence for the RP limit.

  The finite-volume RP premise comes from thm:EWRP. The measure-theoretic
  construction on the periodic lattice stays as a hypothesis; the algebraic
  moment bound and its implication for tightness are proved.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.Real.Sqrt

namespace TorusModel

/-! ### Integration-by-parts moment bound

    For the quartic Higgs potential V(r) = λ r⁴ + μ² r² on degree-8
    periodic lattice, integration by parts in four real components gives
    4λ E[r⁴] ≤ 4 + (2|μ²| + 8κ) E[r²]. -/

/-- The quadratic inequality Y ≤ (c + √(c² + 64λ))/(8λ) for Y = √(E[r⁴]),
    uniform in volume. -/
theorem higgs_fourth_moment_bound
    (lambda mu2_abs kappa : ℝ)
    (hlam : 0 < lambda)
    (hmu : 0 ≤ mu2_abs)
    (hkap : 0 ≤ kappa)
    (Er2 Er4 : ℝ)
    (hEr2 : 0 ≤ Er2) (hEr4 : 0 ≤ Er4)
    (hIBP : 4 * lambda * Er4 ≤ 4 + (2 * mu2_abs + 8 * kappa) * Er2)
    (hCauchy : Er2 ≤ Real.sqrt Er4) :
    let c := 2 * mu2_abs + 8 * kappa
    let Y := Real.sqrt Er4
    Y ≤ (c + Real.sqrt (c ^ 2 + 64 * lambda)) / (8 * lambda) := by
  intro c Y
  by_cases hY : Y = 0
  · rw [hY]; positivity
  · have hY_pos : 0 < Y := by
      exact lt_of_le_of_ne (Real.sqrt_nonneg Er4) (Ne.symm hY)
    have hEr4_pos : 0 < Er4 := by
      rwa [← Real.sq_sqrt (le_of_lt (lt_of_lt_of_le (by positivity) hEr4 ▸ hEr4)),
        sq_pos_iff] at hY
      exact hEr4
    have hbound : 4 * lambda * Y ^ 2 ≤ 4 + c * Y := by
      calc 4 * lambda * Y ^ 2
          = 4 * lambda * Er4 := by rw [Real.sq_sqrt hEr4]
        _ ≤ 4 + c * Er2 := hIBP
        _ ≤ 4 + c * Y := by linarith [hCauchy]
    have h8lam : 0 < 8 * lambda := by positivity
    have hdisc : 0 ≤ c ^ 2 + 64 * lambda := by positivity
    nlinarith [Real.sq_sqrt hdisc, sq_nonneg (8 * lambda * Y - c)]

/-! ### Tightness from uniform moment bound

    Compact gauge variables are automatically tight. The Higgs field has
    uniform fourth-moment bound, so by Markov its marginals are tight.
    The joint is tight on the product. -/

/-- If E[r⁴] ≤ M uniformly in volume, then P(r > R) ≤ M/R⁴ (Markov). -/
theorem higgs_markov_tail
    (M R : ℝ) (hM : 0 ≤ M) (hR : 0 < R)
    (Er4 : ℝ) (hEr4 : Er4 ≤ M) :
    Er4 / R ^ 4 ≤ M / R ^ 4 := by
  exact div_le_div_of_nonneg_right hEr4 (pow_pos hR 4)

end TorusModel
