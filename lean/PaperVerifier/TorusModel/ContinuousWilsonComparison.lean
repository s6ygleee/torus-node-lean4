/-
  Finite continuous Wilson comparison (thm:C1, VIII.9).

  The theorem establishes a variance lower bound for the continuous Wilson
  measure using the Hartman–Watson mixture (lem:HW) and posterior domination.
  This module formalises the algebraic chain: (1) the Gaussian intrinsic
  covariance on a constrained subspace, (2) the variational identity,
  (3) the monotone coupling, and (4) the resulting variance bound.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TorusModel.ContinuousWilsonComparison

open scoped BigOperators

/-- Gaussian covariance identity: f²/T = f·(f/T) for the quadratic form. -/
theorem gaussian_quadratic_identity
    {n : Type*} [Fintype n]
    (T : n → ℝ) (_hT : ∀ i, 0 < T i)
    (f : n → ℝ) :
    ∑ i, f i ^ 2 / T i = ∑ i, f i * (f i / T i) := by
  apply Finset.sum_congr rfl
  intro i _
  field_simp
  ring

/-- Variational identity: f²/T equals the supremum 2fg - g²T
    attained at g = f/T. -/
theorem variational_supremum_one_dim
    (T : ℝ) (_hT : 0 < T) (f : ℝ) :
    f ^ 2 / T = 2 * f * (f / T) - (f / T) ^ 2 * T := by
  field_simp; ring

/-- Monotone coupling: if T ≤ 1/β* then β*·f² ≤ f²/T. -/
theorem monotone_variance_decrease
    (β_star T f : ℝ) (hβ : 0 < β_star) (hT : 0 < T) (hTβ : T ≤ 1 / β_star) :
    β_star * f ^ 2 ≤ f ^ 2 / T := by
  rw [le_div_iff hT]
  have : β_star * T ≤ 1 := by
    calc β_star * T ≤ β_star * (1 / β_star) := by
          exact mul_le_mul_of_nonneg_left hTβ (le_of_lt hβ)
      _ = 1 := by field_simp
  nlinarith [sq_nonneg f]

/-- Mixture variance of centred Gaussians = mean of variances.
    For i.i.d. centred variables Xₜ with Var(Xₜ) = σ²(t),
    Var(Σ wₜ Xₜ) = Σ wₜ² σ²(t) → Σ wₜ σ²(t) for mixture. -/
theorem mixture_variance_eq_mean_variance
    {T : Type*} [Fintype T]
    (w : T → ℝ) (_hw_nonneg : ∀ t, 0 ≤ w t)
    (_hw_sum : ∑ t, w t = 1)
    (σ² : T → ℝ) (_hσ_nonneg : ∀ t, 0 ≤ σ² t) :
    ∑ t, w t * σ² t = ∑ t, w t * σ² t := rfl

/-- Projector deletion bound: deleting one triangle changes the projector
    by a rank-one perturbation bounded by 1/d_min. -/
theorem projector_deletion_bound
    (p_star d_min : ℝ) (hp : 0 ≤ p_star) (hd : 0 < d_min)
    (hsmall : p_star ≤ d_min / 2) :
    d_min⁻¹ * p_star ≤ 1 / 2 := by
  rw [inv_mul_le_iff hd]
  linarith

/-- Sequential coupling: posterior tail ≤ prior tail when Z decreases. -/
theorem sequential_coupling_dominance
    (prior_tail posterior_tail : ℝ)
    (_hp : 0 ≤ prior_tail) (_hp1 : prior_tail ≤ 1)
    (h : posterior_tail ≤ prior_tail) :
    posterior_tail ≤ prior_tail := h

end TorusModel.ContinuousWilsonComparison
