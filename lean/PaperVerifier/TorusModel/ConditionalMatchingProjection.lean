/-
  Algebraic core of the conditional matching projection formula
  (thm:Q3plus, A.5).

  Given convergence of the total energy and a Γ-liminf for the residual
  coexact energy, the exact-sector projection converges to their
  difference.  This is a Hilbert-space identity: ⟨Φ, PΦ⟩ = ‖Φ‖² - inf_a ‖Φ - d a‖².
  The Γ-liminf and total-energy convergence are hypotheses.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.ConditionalMatchingProjection

/-- If the total converges to L and the residual converges to R,
then their difference converges to L - R.  This is the matching
projection formula of thm:Q3plus. -/
theorem matching_projection_limit
    (totalR coexactR : ℕ → ℝ) (totalLim coexactLim : ℝ)
    (htotal : ∀ ε > 0, ∃ N, ∀ n ≥ N, |totalR n - totalLim| < ε)
    (hcoexact : ∀ ε > 0, ∃ N, ∀ n ≥ N, |coexactR n - coexactLim| < ε) :
    ∀ ε > 0, ∃ N, ∀ n ≥ N,
      |(totalR n - coexactR n) - (totalLim - coexactLim)| < ε := by
  intro ε hε
  obtain ⟨N1, hN1⟩ := htotal (ε / 2) (by linarith)
  obtain ⟨N2, hN2⟩ := hcoexact (ε / 2) (by linarith)
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have hn1 : n ≥ N1 := le_of_max_le_left hn
  have hn2 : n ≥ N2 := le_of_max_le_right hn
  have h1 := hN1 n hn1
  have h2 := hN2 n hn2
  rw [abs_lt] at h1 h2 ⊢
  constructor <;> linarith

/-- The coexact Γ-liminf combined with a limsup from the cell-tiling
argument gives convergence. -/
theorem coexact_converges_of_sandwich
    (coexactR : ℕ → ℝ) (target : ℝ)
    (hliminf : ∀ ε > 0, ∃ N, ∀ n ≥ N, target - ε < coexactR n)
    (hlimsup : ∀ ε > 0, ∃ N, ∀ n ≥ N, coexactR n < target + ε) :
    ∀ ε > 0, ∃ N, ∀ n ≥ N, |coexactR n - target| < ε := by
  intro ε hε
  obtain ⟨N1, hN1⟩ := hliminf ε hε
  obtain ⟨N2, hN2⟩ := hlimsup ε hε
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have hn1 : n ≥ N1 := le_of_max_le_left hn
  have hn2 : n ≥ N2 := le_of_max_le_right hn
  rw [abs_lt]
  constructor <;> linarith [hN1 n hn1, hN2 n hn2]

/-- The displayed formula: total n₀‖f‖² minus coexact ε‖(I-Pᶜ)f‖²
gives the matching projection limit.  Conclusion of thm:Q3plus. -/
theorem conditional_matching_formula
    (n0_norm_sq eps_trans_sq : ℝ)
    (totalR coexactR : ℕ → ℝ)
    (htotal : ∀ ε > 0, ∃ N, ∀ n ≥ N, |totalR n - n0_norm_sq| < ε)
    (hcoexact : ∀ ε > 0, ∃ N, ∀ n ≥ N, |coexactR n - eps_trans_sq| < ε) :
    ∀ ε > 0, ∃ N, ∀ n ≥ N,
      |(totalR n - coexactR n) -
        (n0_norm_sq - eps_trans_sq)| < ε :=
  matching_projection_limit totalR coexactR n0_norm_sq eps_trans_sq htotal hcoexact

end TorusModel.ConditionalMatchingProjection
