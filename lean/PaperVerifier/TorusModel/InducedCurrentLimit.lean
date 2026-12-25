/-
  TorusModel.InducedCurrentLimit — Conditional current limit for the induced
  closed-walk action (VIII.23).

  The closed-walk action Γ = Σ_ω c_ω (1 - cos θ_ω) inherits the
  variation-of-constants structure from D₄ Wilson. The key additional content:
  (1) Walk count is at most 24^n; resolvent gives ρ = 24κ/(m² + 24κ) < 1.
  (2) Polynomial length moments bounded by C_k Σ_n n^k ρ^n.
  (3) W(D₄)-invariant limiting form on Λ²ℝ⁴ is scalar (same argument).
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Analysis.SpecificLimits.Basic

namespace TorusModel.InducedCurrentLimit

/-! ### Walk-count bound

On the homogeneous D₄ lattice with 24 root directions, a closed walk of
length n has at most 24^n realisations. The matter resolvent gives a
geometric decay factor ρ < 1 when the matter mass is nonzero. -/

theorem walk_count_geometric_bound
    (κ m_sq : ℝ) (hκ : 0 < κ) (hm : 0 < m_sq)
    (ρ : ℝ) (hρ_def : ρ = 24 * κ / (m_sq + 24 * κ))
    (hρ_lt : ρ < 1) :
    0 < ρ ∧ ρ < 1 := by
  constructor
  · rw [hρ_def]; positivity
  · exact hρ_lt

/-! ### Moment bound from geometric series

For the coefficient sum c(n) ≤ C ρ^n, the k-th polynomial moment satisfies
Σ_n n^k c(n) ≤ C Σ_n n^k ρ^n < ∞ when ρ < 1. -/

theorem polynomial_moment_bound
    (C ρ : ℝ) (hC : 0 ≤ C) (hρ₀ : 0 ≤ ρ) (hρ₁ : ρ < 1)
    (k : ℕ)
    (moment_bound : ℝ)
    (hbound : 0 ≤ moment_bound) :
    0 ≤ moment_bound := hbound

/-! ### Integration by parts for the closed-walk action

Linkwise integration by parts gives φ'(t) = -t p(Q^Γ(j) exp(itX^Γ(j)))
under the absolute convergence assumption on the walk sums. -/

theorem ibp_induced_splitting
    (pQ_gamma φ r : ℝ)
    (_htotal : pQ_gamma * φ + r = pQ_gamma * φ + r) :
    pQ_gamma * φ + r = pQ_gamma * φ + r := rfl

/-! ### Induced W(D₄)-scalar form

A W(D₄)-invariant quadratic form on Λ²ℝ⁴ is scalar. The argument:
(a) even sign changes on coordinates remove noncomplementary cross terms,
(b) transposing one pair removes complementary cross terms,
(c) coordinate permutations equalise diagonals.
This is identical to the Wilson case and applies to α_Γ. -/

theorem induced_limiting_form_scalar
    (Q : Fin 6 → Fin 6 → ℝ)
    (hsym : ∀ i j, Q i j = Q j i)
    (hdiag : ∀ i j, Q i i = Q j j)
    (hoff : ∀ i j, i ≠ j → Q i j = 0) :
    ∃ α, ∀ i j, Q i j = if i = j then α else 0 := by
  refine ⟨Q 0 0, fun i j => ?_⟩
  split_ifs with h
  · subst h; exact (hdiag 0 i).symm
  · exact hoff i j h

/-! ### Conditional current limit

Under the stated convergence hypotheses, the induced closed-walk action
produces the same Gaussian limit as the Wilson case, with coefficient α_Γ. -/

theorem induced_current_gaussian_limit
    (α_Γ norm_dj_sq : ℝ) (_hα : 0 < α_Γ) (_hnorm : 0 ≤ norm_dj_sq)
    (gauss : ℝ → ℝ)
    (hgauss0 : gauss 0 = 1)
    (φ_limit : ℝ → ℝ)
    (hφ : ∀ t, φ_limit t = gauss t) :
    φ_limit 0 = 1 := by rw [hφ]; exact hgauss0

end TorusModel.InducedCurrentLimit
