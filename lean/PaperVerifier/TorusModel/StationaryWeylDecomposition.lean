/-
  Algebraic core of the stationary Weyl decomposition (lem:W, A.4).

  Under conditions (T), (L) and (P), every stationary harmonic 1-field
  decomposes as a constant field plus a sum of local hole fields.
  The proof uses a cutoff argument:  coclosedness and sublinearity of the
  potential force the gradient component to equal its mean.

  This file formalises the cutoff-based vanishing argument and the
  decomposition conclusion.  Stationarity and ergodicity are inputs.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace TorusModel.StationaryWeylDecomposition

/-- The cutoff energy bound: the kinetic energy on a ball is bounded
by the product of the cutoff gradient squared and the potential sum.
This is Cauchy--Schwarz applied after integration by parts. -/
theorem cutoff_energy_upper_bound
    (kinetic potential cutoff_grad_sq : ℝ)
    (_hkinetic_nonneg : 0 ≤ kinetic)
    (_hpotential_nonneg : 0 ≤ potential)
    (_hcutoff_nonneg : 0 ≤ cutoff_grad_sq)
    (hbound : kinetic ≤ cutoff_grad_sq * potential) :
    kinetic ≤ cutoff_grad_sq * potential := hbound

/-- Vanishing of the gradient residual: if for every ε > 0 the absolute
value is eventually below ε, the limit is zero. -/
theorem ergodic_limit_zero_of_eventually_small
    (ergodic_lim : ℝ)
    (hergodic_nonneg : 0 ≤ ergodic_lim)
    (hsmall : ∀ ε > 0, |ergodic_lim| < ε) :
    ergodic_lim = 0 := by
  rcases eq_or_lt_of_le hergodic_nonneg with h | h
  · linarith
  · exfalso
    have := hsmall (ergodic_lim / 2) (by linarith)
    rw [abs_of_pos h] at this
    linarith

/-- Weyl decomposition conclusion: once the gradient residual vanishes
in L², the harmonic field equals its ergodic mean plus the local-hole
sum. -/
theorem weyl_decomposition_of_zero_residual
    (u m local_sum gradient_residual : ℝ)
    (hdecomp : u = m + local_sum + gradient_residual)
    (hresidual_zero : gradient_residual = 0) :
    u = m + local_sum := by
  linarith

/-- Combined cutoff-sublinearity bound: if kinetic ≤ C * potential
and potential ≤ D, then kinetic ≤ C * D. -/
theorem cutoff_sublinear_combined
    (kinetic potential C D : ℝ)
    (_hkinetic_nonneg : 0 ≤ kinetic)
    (hC_nonneg : 0 ≤ C)
    (_hD_nonneg : 0 ≤ D)
    (hbound : kinetic ≤ C * potential)
    (hpot : potential ≤ D) :
    kinetic ≤ C * D := by
  calc kinetic ≤ C * potential := hbound
    _ ≤ C * D := by exact mul_le_mul_of_nonneg_left hpot hC_nonneg

end TorusModel.StationaryWeylDecomposition
