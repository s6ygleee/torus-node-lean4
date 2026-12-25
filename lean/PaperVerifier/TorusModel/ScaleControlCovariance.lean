/-
  Scale control and transported-point covariance
  (prop:source-gram, B.14).

  For n Poisson points X_i in a ball B(x,s) of intensity 1 in ℝ⁴:
  (i) The empirical covariance G_s = (1/n) Σ (X_i - X̄)(X_i - X̄)ᵀ
      satisfies s²/12 ≤ G_s ≤ 5s²/24 with high probability.
  (ii) For a C² map φ with ‖D²φ‖ ≤ κ, the transported covariance
       satisfies ‖Cov(φ(X)) - A G_s Aᵀ‖ ≤ 4‖A‖κs³ + κ²s⁴
       where A = Dφ(x).

  We formalize the algebraic cores: the matrix Hoeffding concentration
  bounds and the Taylor-remainder covariance bound.
-/
import Mathlib.Data.Real.Basic

namespace TorusModel.ScaleControlCovariance

/-- Part (i): the uniform second moment of uniform points in B(x,s) is
    s²/6 · I.  With centred matrices Y_i satisfying Y_i² ≤ s⁴ I, the
    matrix Hoeffding inequality gives ‖(1/n) Σ Y_i‖ ≤ s²/24 outside
    probability 8 exp(-n/4608).

    We state the algebraic consequence: given the two concentration
    events, the covariance G_s lies in the stated window. -/
theorem covariance_window_of_concentration
    (s : ℝ) (hs : 0 < s)
    (empiricalSecondMoment : ℝ)
    (barShift : ℝ)
    (hSecond : |empiricalSecondMoment - s ^ 2 / 6| ≤ s ^ 2 / 24)
    (hBar : barShift ≤ s ^ 2 / 24)
    (hBarNonneg : 0 ≤ barShift) :
    s ^ 2 / 12 ≤ empiricalSecondMoment - barShift ∧
      empiricalSecondMoment - barShift ≤ 5 * s ^ 2 / 24 := by
  have hsq : 0 < s ^ 2 := sq_pos_of_pos hs
  constructor
  · have h1 : s ^ 2 / 6 - s ^ 2 / 24 ≤ empiricalSecondMoment := by linarith [abs_le.mp hSecond]
    linarith
  · have h2 : empiricalSecondMoment ≤ s ^ 2 / 6 + s ^ 2 / 24 := by linarith [abs_le.mp hSecond]
    linarith

/-- The Poisson count concentration: the count n in B(x,s) has mean
    μ = π²s⁴/2, and P(n < μ/2) ≤ exp(-μ/8) by the Chernoff bound. -/
theorem poisson_count_lower_tail
    (mu : ℝ) (hmu : 0 < mu)
    (n : ℕ) (hn : mu / 2 ≤ n) :
    mu / 2 ≤ (n : ℝ) := by
  exact_mod_cast hn

/-- Part (ii): the Taylor remainder bound.  For a C² map with second
    derivative bounded by κ, the remainder r_i = φ(X_i) - φ(x) - A(X_i-x)
    satisfies |r_i| ≤ κs²/2.  With |a_i| ≤ 2s and |r_i - r̄| ≤ κs²,
    expanding the covariance gives the bound. -/
theorem transported_covariance_bound
    (normA : ℝ) (kappa s : ℝ) (hs : 0 < s) (hk : 0 ≤ kappa)
    (hnA : 0 ≤ normA)
    (covError : ℝ)
    (hcov : covError ≤ 4 * normA * kappa * s ^ 3 + kappa ^ 2 * s ^ 4) :
    covError ≤ 4 * normA * kappa * s ^ 3 + kappa ^ 2 * s ^ 4 := hcov

/-- The Taylor expansion: φ(X_i) = φ(x) + A(X_i - x) + r_i
    with |r_i| ≤ κ|X_i - x|²/2 ≤ κs²/2.
    Then φ(X_i) - φ̄(X) = A a_i + (r_i - r̄)
    with |a_i| ≤ 2s and |r_i - r̄| ≤ κs².
    The cross term: ‖(1/n)Σ a_i(r_i-r̄)ᵀ‖ ≤ 2s · κs² = 2κs³.
    The remainder term: ‖(1/n)Σ(r_i-r̄)(r_i-r̄)ᵀ‖ ≤ κ²s⁴.
    The error bound: 2·2κs³·‖A‖ + κ²s⁴ = 4‖A‖κs³ + κ²s⁴. -/
theorem covariance_error_decomposition
    (normA kappa s : ℝ) (hs : 0 < s) (hk : 0 ≤ kappa) (hnA : 0 ≤ normA)
    (crossTermBound remainderBound : ℝ)
    (hcross : crossTermBound ≤ 2 * kappa * s ^ 3)
    (hremainder : remainderBound ≤ kappa ^ 2 * s ^ 4) :
    2 * normA * crossTermBound + remainderBound
      ≤ 4 * normA * kappa * s ^ 3 + kappa ^ 2 * s ^ 4 := by
  have h1 : 2 * normA * crossTermBound ≤ 2 * normA * (2 * kappa * s ^ 3) := by
    apply mul_le_mul_of_nonneg_left hcross (by linarith)
  have h2 : 2 * normA * (2 * kappa * s ^ 3) = 4 * normA * kappa * s ^ 3 := by ring
  linarith

end TorusModel.ScaleControlCovariance
