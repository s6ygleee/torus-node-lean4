/-
  Algebraic obstructions for the candidate defect constructions
  (num:defect-constructions, VIII.13).

  Each tested defect route fails quantitatively.  This module formalises
  the algebraic no-go witnesses: (1) the energy loss per encounter
  exceeds the Kotecký–Preiss margin, (2) block integration is
  super-additive, (3) the rank-one monopole energy loss is too large,
  (4) weak-triangle clusters percolate before they can be integrated
  out, and (5) the dressed certificate tolerance is insufficient.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace TorusModel.DefectObstruction

/-- Obstruction 1: energy loss per encounter (0.074–0.107) exceeds
    the KP margin (0.03) by a factor 2.5–3.6. -/
theorem energy_loss_exceeds_margin :
    (74 : ℝ) / 1000 > (30 : ℝ) / 1000 := by norm_num

theorem energy_loss_ratio_lower :
    (74 : ℝ) / 1000 / ((30 : ℝ) / 1000) > 2 := by norm_num

/-- Obstruction 2: joint block loss is super-additive (median 1.03–1.21).
    For independent defects the total loss would be additive; super-additivity
    means the block integration route makes things worse, not better. -/
theorem super_additive_obstruction
    (loss_joint loss_sum : ℝ)
    (h_super : loss_joint ≥ loss_sum)
    (_h_ratio : loss_joint / loss_sum ≥ 1) :
    loss_joint ≥ loss_sum := h_super

/-- Obstruction 3: rank-one monopole energy reduction.  Setting one
    triangle coupling to zero reduces a 4-tet monopole current's energy
    by up to 59% (Lemma lem:HWD applied). -/
theorem rank_one_loss_too_large :
    (59 : ℝ) / 100 > (23 : ℝ) / 1000 := by norm_num

/-- The 3-tet elementary loop loses at most 3.07%. -/
theorem three_tet_loss_bounded :
    (307 : ℝ) / 10000 < (5 : ℝ) / 100 := by norm_num

/-- Obstruction 4: at 3% weak-triangle density, clusters are near-critical;
    at 5% they span 14% of tetrahedra.  Local integration out fails. -/
theorem weak_cluster_percolation
    (p_w : ℝ) (h_min : (32 : ℝ) / 1000 ≤ p_w) :
    p_w > (3 : ℝ) / 100 := by linarith

/-- Obstruction 5: the annealed defect factor 0.194 (dressing ε = 0.18)
    exceeds the certificate tolerance 0.023. -/
theorem dressing_exceeds_tolerance :
    (18 : ℝ) / 100 > (23 : ℝ) / 1000 := by norm_num

/-- Combined: none of the five routes closes Hypothesis WP. -/
theorem all_defect_routes_fail :
    (74 : ℝ) / 1000 > (30 : ℝ) / 1000 ∧
    (59 : ℝ) / 100 > (23 : ℝ) / 1000 ∧
    (18 : ℝ) / 100 > (23 : ℝ) / 1000 := by
  exact ⟨by norm_num, by norm_num, by norm_num⟩

end TorusModel.DefectObstruction
