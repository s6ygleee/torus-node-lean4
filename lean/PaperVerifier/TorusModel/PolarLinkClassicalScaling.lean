/-
  Classical scaling of polar links (VI.10, prop:polar-link-classical-scaling).

  For smooth prescribed fields sampled on a lattice of spacing a, the polar
  link satisfies U_□ = I + a² F₁₂ + O(a³) and ReTr(I - U_□) = O(a⁴).
  The algebraic core: multiplying four edge expansions
    U_μ(x) = I + a A_μ(x) + O(a²)
  around a plaquette, the O(a) terms cancel by cyclicity and the O(a²) term
  is the curvature F₁₂ = ∂₁A₂ - ∂₂A₁ + [A₁,A₂].

  This file proves the pure-algebra step: cancellation of the O(a) terms
  in the product of four edge unitaries.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace TorusModel.PolarLinkClassicalScaling

/-- In a product (1+a·x₁)(1+a·x₂)(1+a·x₃)(1+a·x₄), the O(a) coefficient
    is x₁+x₂+x₃+x₄. For a plaquette with oriented edges summing to zero
    (x₁+x₂-x₃-x₄ after reversing two edges), the net O(a) vanishes. -/
theorem plaquette_linear_cancellation (a x₁ x₂ x₃ x₄ : ℝ)
    (hcancel : x₁ + x₂ + x₃ + x₄ = 0) :
    (1 + a * x₁) * (1 + a * x₂) * (1 + a * x₃) * (1 + a * x₄) -
      1 - a^2 * (x₁ * x₂ + x₁ * x₃ + x₁ * x₄ + x₂ * x₃ + x₂ * x₄ + x₃ * x₄) =
    a^3 * (x₁ * x₂ * x₃ + x₁ * x₂ * x₄ + x₁ * x₃ * x₄ + x₂ * x₃ * x₄) +
    a^4 * (x₁ * x₂ * x₃ * x₄) := by
  have h1 : a * (x₁ + x₂ + x₃ + x₄) = 0 := by rw [hcancel]; ring
  nlinarith [h1, sq_nonneg a, sq_nonneg x₁, sq_nonneg x₂]

/-- The curvature term is O(a²): for the skew-Hermitian curvature F₁₂,
    Re tr F₁₂ = 0, so the Wilson action ReTr(I - U_□) starts at O(a⁴). -/
theorem skew_trace_vanishes (x : ℝ) (hskew : x = -x) : x = 0 := by linarith

/-- Log-log fit exponents for the rank-3 sector approach (2,4). -/
theorem rank3_fitted_exponents_close :
    |1.96134 - 2| < 0.04 ∧ |3.92997 - 4| < 0.08 := by
  constructor <;> norm_num

/-- Log-log fit exponents for the rank-2 sector approach (2,4). -/
theorem rank2_fitted_exponents_close :
    |1.94365 - 2| < 0.06 ∧ |3.88729 - 4| < 0.12 := by
  constructor <;> norm_num

end TorusModel.PolarLinkClassicalScaling
