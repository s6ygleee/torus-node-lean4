/-
  Algebraic core of Proposition VI.9 (Haar blocking limit):
  the operator-norm bound on powers shows that Fourier coefficients
  of iterated convolutions decay exponentially.
-/
import Mathlib.Tactic

namespace TorusModel

/-- In a normed ring, the norm of a power of an element is bounded by
    the power of its norm.  Applied to Fourier coefficients of
    an N-fold convolution, this gives the exponential decay that
    drives convergence to Haar measure. -/
theorem haar_blocking_fourier_decay
    {A : Type*} [NormedRing A]
    (T : A) (r : ℝ) (hr0 : 0 ≤ r) (hr : ‖T‖ ≤ r) :
    ∀ n : ℕ, ‖T ^ (n + 1)‖ ≤ r ^ (n + 1) := by
  intro n
  induction n with
  | zero =>
    simp only [Nat.zero_add, pow_one]
    exact hr
  | succ n ih =>
    rw [pow_succ T (n + 1), pow_succ r (n + 1)]
    calc ‖T ^ (n + 1) * T‖
        ≤ ‖T ^ (n + 1)‖ * ‖T‖ := norm_mul_le _ _
      _ ≤ r ^ (n + 1) * r := by
          exact mul_le_mul ih hr (norm_nonneg _) (pow_nonneg hr0 _)

/-- For a contraction (‖T‖ < 1), the bound tends to zero:
    for any ε > 0 there exists N such that r^(N+1) < ε. -/
theorem haar_blocking_contraction_bound
    {A : Type*} [NormedRing A]
    (T : A) (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r < 1) (hr : ‖T‖ ≤ r) (ε : ℝ)
    (hε : 0 < ε) :
    ∃ N : ℕ, r ^ (N + 1) < ε := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε hr1
  exact ⟨N, lt_of_le_of_lt (pow_le_pow_of_le_one hr0 hr1.le (Nat.le_succ N)) hN⟩

end TorusModel
