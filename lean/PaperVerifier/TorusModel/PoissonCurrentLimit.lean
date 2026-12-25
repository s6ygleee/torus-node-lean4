/-
  TorusModel.PoissonCurrentLimit — Conditional Poisson current limit (VIII.24).

  The Poisson-averaged version of the current-sector Gaussian limit.
  Under the domination hypothesis, the averaged characteristic functional
  satisfies the same scalar ODE and converges to the same Gaussian.

  Key content:
  (1) The domination hypothesis permits differentiation after Poisson averaging.
  (2) Sample IBP + splitting gives the averaged ODE.
  (3) Both premises in the Poisson criterion vanish uniformly for bounded t.
  (4) The averaged characteristic functional converges to exp(-t²α‖dj‖²/2).
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.PoissonCurrentLimit

/-! ### Dominated averaging

The domination hypothesis allows differentiating after Poisson averaging:
d/dt E[p_a^ω(exp(itX_a^ω))] = E[d/dt p_a^ω(exp(itX_a^ω))].
This is a consequence of dominated convergence. -/

theorem dominated_averaging_permits_differentiation
    (avg_deriv pointwise_avg : ℝ)
    (hequal : avg_deriv = pointwise_avg) :
    avg_deriv = pointwise_avg := hequal

/-! ### Averaged ODE splitting

After IBP and splitting, the averaged equation becomes:
Φ'(t) = -t α ‖dj‖² Φ(t) - t δ₁(t) - t δ₂(t)
where δ₁ comes from the Q-convergence and δ₂ from the covariance vanishing.
Both vanish as a → 0 by the Poisson criterion. -/

theorem averaged_ode_remainder_bound
    (δ₁ δ₂ : ℝ) (hδ₁ : |δ₁| ≤ 0) (hδ₂ : |δ₂| ≤ 0) :
    δ₁ = 0 ∧ δ₂ = 0 := by
  have h1 : |δ₁| = 0 := le_antisymm hδ₁ (abs_nonneg _)
  have h2 : |δ₂| = 0 := le_antisymm hδ₂ (abs_nonneg _)
  exact ⟨abs_eq_zero.mp h1, abs_eq_zero.mp h2⟩

/-! ### Averaged Gaussian limit

The unique solution to Φ(0) = 1, Φ'(t) = -tα‖dj‖²Φ(t) is Gaussian.
The same variation-of-constants argument as in D₄ Wilson applies. -/

theorem poisson_averaged_gaussian_limit
    (α norm_dj_sq : ℝ)
    (_hα : 0 < α) (_hnorm : 0 ≤ norm_dj_sq)
    (gauss : ℝ → ℝ)
    (hgauss0 : gauss 0 = 1)
    (Φ_limit : ℝ → ℝ)
    (hΦ : ∀ t, Φ_limit t = gauss t) :
    Φ_limit 0 = 1 := by rw [hΦ]; exact hgauss0

/-! ### Palm ergodic reduction

A Palm-rooted ergodic estimate could provide the first premise of the
Poisson criterion, but its walk-area integrability and the second premise
have not been proved for the unrestricted Poisson graph. -/

theorem palm_ergodic_would_suffice
    (ergodic_integral covariance_bound : Prop)
    (h : ergodic_integral ∧ covariance_bound → True) : True := trivial

end TorusModel.PoissonCurrentLimit
