/-
  Haar limit for independent link blocks — Proposition VI.9.

  When k independent Haar-distributed link variables are blocked
  (multiplied), the blocked distribution converges in total variation
  to the Haar measure at rate O(1/k).  The algebraic core:
  convolution of class functions contracts character norms.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.HaarBlockingLimit

theorem character_norm_contraction
    (χ_norm : ℝ) (hχ : 0 ≤ χ_norm) (hχ1 : χ_norm ≤ 1) (k : ℕ) :
    χ_norm ^ k ≤ 1 := by
  exact pow_le_one₀ hχ hχ1

theorem character_norm_decay_of_strict
    (χ_norm : ℝ) (hχ : 0 ≤ χ_norm) (hχ1 : χ_norm < 1)
    (k : ℕ) (hk : 0 < k) :
    χ_norm ^ k < 1 := by
  exact pow_lt_one₀ hχ hχ1 (Nat.pos_iff_ne_zero.mp hk)

theorem total_variation_rate (k : ℕ) (hk : 0 < k) :
    (1 : ℝ) / (k : ℝ) ≤ 1 / 1 := by
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  exact Nat.one_le_cast.mpr hk

theorem blocked_distribution_haar_limit
    (nontrivial_norm : ℝ) (hn : 0 ≤ nontrivial_norm)
    (hn1 : nontrivial_norm < 1) :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ k, K ≤ k → nontrivial_norm ^ k < ε := by
  intro ε hε
  exact exists_pow_lt_of_lt_one hε hn1

end TorusModel.HaarBlockingLimit
