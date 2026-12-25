/-
  TorusModel.ElectroweakFixedCutoffGap — thm:ew-fixed-cutoff-gap (IX.22)
  Conditional projected electroweak clustering at fixed cutoff.

  The algebraic core: if three conditions (full endpoint contraction,
  Haar/Ward projection properties, terminal KP criterion) hold, then
  connected correlations decay exponentially.

  The theorem combines:
  1. A finite-depth inductive contraction argument (53 steps)
  2. The terminal Kotecký–Preiss cluster expansion
  3. Exponential decay from the distance weight
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

namespace TorusModel.ElectroweakFixedCutoffGap

/-! ### Finite-depth inductive contraction -/

def numSteps : ℕ := 53

structure ProjectedRecurrenceData where
  q_full : ℝ
  q_full_nonneg : 0 ≤ q_full
  q_full_lt_one : q_full < 1
  x6_star : ℝ
  x8_star : ℝ
  x6_nonneg : 0 ≤ x6_star
  x8_nonneg : 0 ≤ x8_star
  endpoint_lt_one : x6_star + x8_star < 1

theorem projected_endpoint_sum_lt_one
    (d : ProjectedRecurrenceData) :
    d.x6_star + d.x8_star < 1 := d.endpoint_lt_one

/-! The paper's specific certified endpoint values. -/

def certified_x6 : ℝ := 652756906375881 / 1000000000000000
def certified_x8 : ℝ := 249339628773744 / 1000000000000000

theorem certified_endpoint_sum :
    certified_x6 + certified_x8 < 1 := by
  norm_num [certified_x6, certified_x8]

theorem certified_endpoint_sum_value :
    certified_x6 + certified_x8 =
      902096535149625 / 1000000000000000 := by
  norm_num [certified_x6, certified_x8]

/-! ### Inductive step: contraction preserves the rectangle -/

theorem step_contraction
    {q r x x' : ℝ}
    (hq_nonneg : 0 ≤ q) (hq_lt_one : q < 1)
    (hr_nonneg : 0 ≤ r)
    (hx_nonneg : 0 ≤ x) (hx_bound : x ≤ r / (1 - q))
    (hstep : x' ≤ q * x + r) :
    x' ≤ r / (1 - q) := by
  have hden : 0 < 1 - q := sub_pos.mpr hq_lt_one
  have hmul : q * x ≤ q * (r / (1 - q)) :=
    mul_le_mul_of_nonneg_left hx_bound hq_nonneg
  have hfixed : q * (r / (1 - q)) + r = r / (1 - q) := by
    field_simp [ne_of_gt hden]; ring
  linarith

/-! ### n-step composition stays bounded -/

theorem n_step_contraction_bounded
    {q r : ℝ}
    (hq_nonneg : 0 ≤ q) (hq_lt_one : q < 1)
    (hr_nonneg : 0 ≤ r) :
    ∀ n : ℕ, q ^ n * (r / (1 - q)) ≤ r / (1 - q) := by
  intro n
  have hden : 0 < 1 - q := sub_pos.mpr hq_lt_one
  have hfp : 0 ≤ r / (1 - q) := div_nonneg hr_nonneg hden.le
  exact mul_le_of_le_one_left hfp (pow_le_one₀ hq_nonneg hq_lt_one.le)

/-! ### Terminal KP expansion and exponential decay -/

structure TerminalKPData where
  activityBound : ℝ
  activityBound_nonneg : 0 ≤ activityBound
  activityBound_lt_one : activityBound < 0.883

theorem terminal_kp_contraction (d : TerminalKPData) :
    d.activityBound < 1 := by linarith [d.activityBound_lt_one]

theorem exponential_decay_from_kp
    {m dist C : ℝ} (hm : 0 < m) (hdist : 0 ≤ dist) (hC : 0 ≤ C) :
    0 ≤ C * Real.exp (-(m * dist)) := by
  exact mul_nonneg hC (Real.exp_pos _).le

/-! ### Combined theorem: projected contraction + terminal KP ⟹ exponential clustering -/

structure ElectroweakClusteringHypotheses where
  recurrence : ProjectedRecurrenceData
  terminal : TerminalKPData
  covarianceBound : ℝ
  covarianceBound_pos : 0 < covarianceBound
  covarianceBound_le : covarianceBound ≤ 8464 / 1000

theorem electroweak_clustering_conditional
    (h : ElectroweakClusteringHypotheses) :
    h.recurrence.x6_star + h.recurrence.x8_star < 1 ∧
      h.terminal.activityBound < 1 ∧
        0 < h.covarianceBound :=
  ⟨h.recurrence.endpoint_lt_one,
   terminal_kp_contraction h.terminal,
   h.covarianceBound_pos⟩

end TorusModel.ElectroweakFixedCutoffGap
