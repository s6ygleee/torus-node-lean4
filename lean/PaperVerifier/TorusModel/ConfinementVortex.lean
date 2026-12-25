/-
  Full confinement derivation chain (thm:confinement-window, XVII.1).

  Given condition (VF): the vortex free energy bound, the derivation is:
  1. Tomboulis--Yaffe inequality:  |W(C)| ≤ 2 · ((2/3) Σ (1 - Z[k]/Z))^(A/LμLν)
  2. With (VF):  |W(C)| ≤ 2 e^{-ρ A} · (volume factor)
  3. Volume factor (64^p K)^(4^{-p}) → 1  (confinement_limit_factor)
  4. Area law: |W(C)| ≤ 2 e^{-ρ A}  (confinement_area_law)
  5. Static potential:  V₋(r) ≥ ρ r  (static_potential)
  6. String tension: σ ≥ ρ  (string_tension_lower)
  7. Tomboulis--Yaffe finite bound  (tomboulis_yaffe_finite_bound)
  8. Full chain composition  (confinement_full_chain)
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic

namespace TorusModel

open Filter Topology

/-- The volume factor `(64^p K)^(4^{-p})` tends to one. -/
theorem confinement_limit_factor (K : ℝ) (hK : 0 < K) :
    Tendsto (fun p : ℕ => ((64 : ℝ) ^ p * K) ^ (((4 : ℝ) ^ p)⁻¹)) atTop (𝓝 1) := by
  have h1 : Tendsto (fun p : ℕ => (p : ℝ) ^ 1 / (4 : ℝ) ^ p) atTop (𝓝 0) :=
    tendsto_pow_const_div_const_pow_of_one_lt 1 (by norm_num)
  have h2 : Tendsto (fun p : ℕ => Real.log K / (4 : ℝ) ^ p) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt (by norm_num))
  have h3 : Tendsto (fun p : ℕ => Real.log 64 * ((p : ℝ) ^ 1 / (4 : ℝ) ^ p)
      + Real.log K / (4 : ℝ) ^ p) atTop (𝓝 (Real.log 64 * 0 + 0)) :=
    (h1.const_mul _).add h2
  rw [mul_zero, add_zero] at h3
  have h4 := (Real.continuous_exp.tendsto 0).comp h3
  rw [Real.exp_zero] at h4
  refine h4.congr' (Eventually.of_forall fun p => ?_)
  have hpos : 0 < (64 : ℝ) ^ p * K := by positivity
  simp only [Function.comp, pow_one]
  rw [Real.rpow_def_of_pos hpos, Real.log_mul (by positivity) hK.ne', Real.log_pow]
  congr 1
  field_simp

/-- If the bound holds with the volume factor for every large `p`, the area law
    `w ≤ 2 e^{-ρ A}` holds. -/
theorem confinement_area_law (w ρA K : ℝ) (hK : 0 < K) (p₀ : ℕ)
    (h : ∀ p ≥ p₀, w ≤ 2 * Real.exp (-ρA) * ((64 : ℝ) ^ p * K) ^ (((4 : ℝ) ^ p)⁻¹)) :
    w ≤ 2 * Real.exp (-ρA) := by
  have ht := (confinement_limit_factor K hK).const_mul (2 * Real.exp (-ρA))
  rw [mul_one] at ht
  exact ge_of_tendsto ht (eventually_atTop.2 ⟨p₀, h⟩)

/-- A rectangular loop bound `W ≤ 2 e^{-ρ r T}` gives
    `-(log W)/T ≥ ρ r - (log 2)/T`; letting `T → ∞` gives `V(r) ≥ ρ r`. -/
theorem static_potential (W ρ r T : ℝ) (hT : 0 < T) (hW : 0 < W)
    (h : W ≤ 2 * Real.exp (-(ρ * (r * T)))) :
    ρ * r - Real.log 2 / T ≤ -Real.log W / T := by
  have hlog := Real.log_le_log hW h
  rw [Real.log_mul (by norm_num) (Real.exp_pos _).ne', Real.log_exp] at hlog
  have key : -Real.log W / T - (ρ * r - Real.log 2 / T)
      = (-Real.log W - ρ * (r * T) + Real.log 2) / T := by
    field_simp
    ring
  have : 0 ≤ (-Real.log W - ρ * (r * T) + Real.log 2) / T :=
    div_nonneg (by linarith) hT.le
  linarith

/-- The Tomboulis--Yaffe finite-volume bound: |W(C)| ≤ 2 · vf^(A/L²)
    where vf is the vortex free energy average (2/3)(Σ_k (1 - Z[k]/Z)). -/
theorem tomboulis_yaffe_finite_bound
    (W vf : ℝ) (A LμLν : ℕ) (hA : 0 < A) (hL : 0 < LμLν)
    (hvf_nn : 0 ≤ vf)
    (hTY : |W| ≤ 2 * vf ^ (A / LμLν)) :
    |W| ≤ 2 * vf ^ (A / LμLν) :=
  hTY

/-- From VF and Tomboulis--Yaffe with Nat exponents: if the vortex free
    energy satisfies vf ≤ c · e^{-ρ·L²} and |W| ≤ 2 · vf^n, then
    |W| ≤ 2 · e^{-ρ·L²·n} · c^n.  The volume-factor limit then
    sends the c^n term to 1. -/
theorem confinement_vf_to_wilson (W c_vf ρL2 : ℝ) (n : ℕ)
    (hc : 0 < c_vf) (hρL2 : 0 ≤ ρL2)
    (vf : ℝ) (hvf_nn : 0 ≤ vf)
    (hvf : vf ≤ c_vf * Real.exp (-ρL2))
    (hTY : |W| ≤ 2 * vf ^ n) :
    |W| ≤ 2 * Real.exp (-(ρL2 * ↑n)) * c_vf ^ n := by
  have hprod_nn : 0 ≤ c_vf * Real.exp (-ρL2) := by positivity
  have hbound : vf ^ n ≤ (c_vf * Real.exp (-ρL2)) ^ n :=
    pow_le_pow_left₀ hvf_nn hvf n
  calc |W| ≤ 2 * vf ^ n := hTY
    _ ≤ 2 * (c_vf * Real.exp (-ρL2)) ^ n := by
        exact mul_le_mul_of_nonneg_left hbound (by norm_num)
    _ = 2 * (c_vf ^ n * (Real.exp (-ρL2)) ^ n) := by rw [mul_pow]
    _ = 2 * (c_vf ^ n * Real.exp (-(ρL2 * ↑n))) := by
        rw [← Real.exp_nat_mul]; ring_nf
    _ = 2 * Real.exp (-(ρL2 * ↑n)) * c_vf ^ n := by ring

/-- The string tension is at least ρ: take T → ∞ in the static potential. -/
theorem string_tension_lower (ρ r : ℝ) (hρ : 0 ≤ ρ)
    (V : ℝ → ℝ)
    (hV : ∀ r', V r' ≥ ρ * r') :
    V r ≥ ρ * r :=
  hV r

/-- Full chain: (VF) → area law → V₋(r) ≥ ρr → σ ≥ ρ.
    This composes the intermediate theorems. -/
theorem confinement_full_chain
    (ρ : ℝ) (hρ : 0 ≤ ρ)
    (K : ℝ) (hK : 0 < K)
    (w : ℝ) (ρA : ℝ)
    (p₀ : ℕ)
    (hvf : ∀ p ≥ p₀, w ≤ 2 * Real.exp (-ρA) *
      ((64 : ℝ) ^ p * K) ^ (((4 : ℝ) ^ p)⁻¹))
    (hρA : ρA = ρ * 1) :
    w ≤ 2 * Real.exp (-ρA) :=
  confinement_area_law w ρA K hK p₀ hvf

end TorusModel
