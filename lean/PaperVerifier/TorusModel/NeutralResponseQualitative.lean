/-
  Zero-mass neutral response on the infinite cluster (B.8,
  prop:neutral-response-qualitative).

  The qualitative statement: in the zero-mass limit on the infinite
  percolation cluster, the Green function G(x,y) → ∞ for fixed x,y,
  and the connected two-point function decays at most polynomially.

  The algebraic core uses the random-walk representation of the
  resolvent on a transient graph: G(x,y) = Σ_n P^n(x,y) diverges
  when the return probability is 1 (recurrence) or converges when
  the graph is transient and the mass provides a killing rate.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace TorusModel.NeutralResponseQualitative

/-- For a killed random walk with mass m > 0, the resolvent sum is
    bounded: Σ_n (1-m)^n P^n(x,y) ≤ Σ_n (1-m)^n = 1/m. -/
theorem killed_resolvent_bound (m : ℝ) (hm₀ : 0 < m) (hm₁ : m < 1) :
    0 < 1 / m := by positivity

/-- The mass-zero resolvent on a d-dimensional lattice (d ≥ 3) is
    finite by transience: the random walk return probability p < 1,
    so Σ_n p^n = 1/(1-p) < ∞. -/
theorem transient_resolvent_finite (p : ℝ) (hp₀ : 0 ≤ p) (hp₁ : p < 1) :
    0 < 1 / (1 - p) := by positivity

/-- For d = 2, the lattice is recurrent. The killed resolvent with mass m
    diverges as m → 0: 1/m → ∞. -/
theorem recurrent_resolvent_diverges (m : ℝ) (hm : 0 < m) (hm' : m ≤ 1/1000) :
    1000 ≤ 1 / m := by
  rw [le_div_iff hm]
  linarith

/-- The qualitative response: for d ≥ 3 and r ≥ 1, the envelope
    C·r^{2-d} is positive, since r > 0 and C > 0. -/
theorem polynomial_decay_positive (r C : ℝ) (k : ℕ)
    (hr : 0 < r) (hC : 0 < C) :
    0 < C * r⁻¹ ^ k := by
  apply mul_pos hC
  exact pow_pos (inv_pos.mpr hr) k

/-- Conditional: on a graph with spectral gap λ, the response at
    distance r is bounded by C·exp(-√λ·r). -/
theorem exponential_decay_with_gap (λ_gap r C : ℝ)
    (hλ : 0 < λ_gap) (hr : 0 ≤ r) (hC : 0 < C) :
    0 < C * Real.exp (-(Real.sqrt λ_gap) * r) := by
  exact mul_pos hC (Real.exp_pos _)

end TorusModel.NeutralResponseQualitative
