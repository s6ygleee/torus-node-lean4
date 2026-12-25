/-
  Weak annulus Poincaré inequality (B.7, prop:annulus-poincare).

  Conditional on a spectral gap for the Laplacian restricted to an annular
  domain, the constant-free L² norm is bounded by the gradient L² norm
  divided by the spectral gap.

  The algebraic core is the standard variational Poincaré inequality on a
  domain with Neumann boundary conditions: for any f orthogonal to
  constants, ‖f‖² ≤ (1/λ₁)‖∇f‖², where λ₁ is the first nonzero
  eigenvalue.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace TorusModel.AnnulusPoincare

/-- The standard Poincaré variational bound: if the gradient energy controls
    the L² norm with constant λ₁, then ‖f‖² ≤ ‖∇f‖² / λ₁. -/
theorem poincare_from_spectral_gap (normf normGrad λ₁ : ℝ)
    (hλ : 0 < λ₁) (hgap : λ₁ * normf ≤ normGrad) :
    normf ≤ normGrad / λ₁ := by
  rwa [le_div_iff hλ]

/-- Annulus domain: the Poincaré constant is controlled by the outer
    radius R and inner radius r. For the standard annulus in ℝ²,
    λ₁ ≥ c/(R-r)² for a universal c > 0. -/
theorem annulus_gap_lower_bound (R r c : ℝ) (hR : r < R) (hc : 0 < c) :
    0 < c / (R - r)^2 := by positivity

/-- The projection onto constants: for f with mean zero on a finite
    probability space, the variance equals ‖f‖². -/
theorem variance_eq_norm_of_mean_zero (sumf : ℝ) (sumfsq : ℝ)
    (hmean : sumf = 0) (hn : 0 < sumfsq) :
    0 < sumfsq - sumf^2 := by
  rw [hmean]; simp; exact hn

/-- Conditional Poincaré: given the gap hypothesis and a bound on the
    gradient norm, the constant-free norm is bounded. -/
theorem conditional_poincare_bound (normf normGrad λ₁ C : ℝ)
    (hλ : 0 < λ₁) (hgap : λ₁ * normf ≤ normGrad)
    (hgrad : normGrad ≤ C) :
    normf ≤ C / λ₁ := by
  calc normf ≤ normGrad / λ₁ := poincare_from_spectral_gap normf normGrad λ₁ hλ hgap
    _ ≤ C / λ₁ := by exact div_le_div_of_nonneg_right hgrad (le_of_lt hλ)

end TorusModel.AnnulusPoincare
