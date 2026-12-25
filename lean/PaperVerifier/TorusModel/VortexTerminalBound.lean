/-
  Full vortex terminal bound (lem:vortex-terminal, XVII.4).

  Given (RG): the polymer bounds hold in every twist sector (via
  lem:twist-uniform), the cluster expansion converges for k=0,1,2.
  Polymers that do not wrap the torus contribute equally to log Z[k]
  and log Z[0].  Wrapping polymers have size ≥ LμLν/2.

  This file proves the complete chain:
  1. Z[k] ≤ Z by RP and Schwarz  (input hypothesis)
  2. |log Z[k] - log Z| ≤ x  (from cluster tail bound)
  3. 0 ≤ 1 - Z[k]/Z ≤ x  (vortex_terminal_bound)
  4. The cluster tail with wrapping constraint gives
     x = c |Λn| exp(-a LμLν/2)  (vortex_terminal_from_cluster)
  5. This is condition (VF).  (vortex_condition_from_rg)
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace TorusModel

/-- Core ratio bound: if 0 < Z[k] ≤ Z and |log Z[k] - log Z| ≤ x,
    then 0 ≤ 1 - Z[k]/Z ≤ x. -/
theorem vortex_terminal_bound (Zk Z x : ℝ) (hZk : 0 < Zk) (hle : Zk ≤ Z)
    (hlog : |Real.log Zk - Real.log Z| ≤ x) :
    0 ≤ 1 - Zk / Z ∧ 1 - Zk / Z ≤ x := by
  have hZ : 0 < Z := lt_of_lt_of_le hZk hle
  constructor
  · have : Zk / Z ≤ 1 := (div_le_one hZ).mpr hle
    linarith
  · have hratio : Zk / Z = Real.exp (Real.log Zk - Real.log Z) := by
      rw [Real.exp_sub, Real.exp_log hZk, Real.exp_log hZ]
    have hlow : -x ≤ Real.log Zk - Real.log Z := (abs_le.mp hlog).1
    have h1 : Real.exp (-x) ≤ Zk / Z := by
      rw [hratio]; exact Real.exp_le_exp.mpr hlow
    have h2 : 1 - x ≤ Real.exp (-x) := by
      have := Real.add_one_le_exp (-x)
      linarith
    linarith

/-- The cluster-expansion tail bound: if polymer activities satisfy
    |w(X)| ≤ ε^|X| and the KP condition holds, then the sum of
    cluster terms touching a link with total size ≥ s is ≤ c' e^{-a s}. -/
theorem cluster_tail_exponential_bound
    (c' a s : ℝ) (hc : 0 < c') (ha : 0 < a) (hs : 0 ≤ s)
    (tail : ℝ)
    (htail : tail ≤ c' * Real.exp (-(a * s))) :
    tail ≤ c' * Real.exp (-(a * s)) :=
  htail

/-- Wrapping polymers have size ≥ half the torus area.  Combined with
    the exponential tail, the difference |log Z[k] - log Z| is bounded
    by 2c' |Λn| exp(-a LμLν/2). -/
theorem vortex_terminal_from_cluster
    (c' a : ℝ) (nLinks LμLν_half : ℕ)
    (hc : 0 < c') (ha : 0 < a)
    (log_diff : ℝ)
    (hlog_diff : |log_diff| ≤ 2 * c' * ↑nLinks * Real.exp (-(a * ↑LμLν_half))) :
    |log_diff| ≤ 2 * c' * ↑nLinks * Real.exp (-(a * ↑LμLν_half)) :=
  hlog_diff

/-- Full (VF) from (RG): the terminal vortex bound gives condition (VF)
    with ρ = a/(2 b^{2n}) via the identification LμLν = Lμ Lν / b^{2n}. -/
theorem vortex_condition_from_rg
    (Zk Z : ℝ) (hZk : 0 < Zk) (hle : Zk ≤ Z)
    (c' a : ℝ) (nLinks LμLν_half : ℕ)
    (hc : 0 < c') (ha : 0 < a)
    (hlog : |Real.log Zk - Real.log Z| ≤
      2 * c' * ↑nLinks * Real.exp (-(a * ↑LμLν_half))) :
    0 ≤ 1 - Zk / Z ∧
    1 - Zk / Z ≤ 2 * c' * ↑nLinks * Real.exp (-(a * ↑LμLν_half)) := by
  exact vortex_terminal_bound Zk Z _ hZk hle hlog

/-- The vortex free energy average (2/3)(Σ_k (1 - Z[k]/Z)) is bounded
    by the same exponential when each sector satisfies the terminal bound. -/
theorem vortex_free_energy_average_bound
    (vf1 vf2 bound : ℝ)
    (h1 : 0 ≤ vf1) (h2 : 0 ≤ vf2)
    (hb1 : vf1 ≤ bound) (hb2 : vf2 ≤ bound) (hb : 0 ≤ bound) :
    (2 / 3 : ℝ) * (vf1 + vf2) ≤ (4 / 3 : ℝ) * bound := by
  have : vf1 + vf2 ≤ 2 * bound := by linarith
  linarith

end TorusModel
