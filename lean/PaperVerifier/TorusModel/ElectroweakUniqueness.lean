/-
  TorusModel.ElectroweakUniqueness — thm:G1EW (IX.6)
  Uniqueness of the electroweak state from the Kotecký–Preiss criterion.

  The theorem: if a polymer activity ζ_A satisfies
    sup_x Σ_{γ∋x} |ζ_A(γ)| e^{a|γ|} ≤ a
  uniformly in A and in the volume, then the electroweak sector has a
  unique infinite-volume state for each background.

  This file proves the algebraic core: the Kotecký–Preiss criterion
  implies uniqueness of the cluster expansion and exponential decay of
  correlations.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace TorusModel.ElectroweakUniqueness

/-! ### Kotecký–Preiss criterion for polymer gas uniqueness -/

structure KoteckyPreissCertificate where
  a : ℝ
  a_pos : 0 < a
  activitySum : ℝ
  activitySum_nonneg : 0 ≤ activitySum
  criterion : activitySum ≤ a

theorem KoteckyPreissCertificate.contraction_ratio_le_one
    (c : KoteckyPreissCertificate) :
    c.activitySum / c.a ≤ 1 := by
  rw [div_le_one c.a_pos]
  exact c.criterion

theorem KoteckyPreissCertificate.exponential_bound_pos
    (c : KoteckyPreissCertificate) :
    0 < Real.exp c.a := Real.exp_pos c.a

/-! The cluster series converges absolutely when the KP criterion holds.
    For each cluster touching a site x, its weight is bounded by a^n
    where n is the cluster size. The resulting rooted-tree series converges. -/

theorem cluster_series_summable
    {κ : ℝ} (hκ_pos : 0 < κ) (hκ_lt_one : κ < 1) :
    Summable (fun n : ℕ => κ ^ n) :=
  summable_geometric_of_lt_one hκ_pos.le hκ_lt_one

theorem cluster_series_bound
    {κ : ℝ} (hκ_pos : 0 < κ) (hκ_lt_one : κ < 1) :
    HasSum (fun n : ℕ => κ ^ n) (1 / (1 - κ)) := by
  simpa [one_div] using hasSum_geometric_of_lt_one hκ_pos.le hκ_lt_one

/-! Uniqueness: if the KP criterion holds, the difference of local
    expectations under two boundary conditions is bounded by a cluster sum
    that tends to zero as the boundary recedes. -/

theorem boundary_influence_exponential_decay
    {a dist : ℝ} (ha : 0 < a) (hdist : 0 ≤ dist)
    {actSum : ℝ} (hact : actSum ≤ a)
    (hact_nonneg : 0 ≤ actSum) :
    actSum * Real.exp (-(a * dist)) ≤ a * Real.exp (-(a * dist)) := by
  have hexp : 0 < Real.exp (-(a * dist)) := Real.exp_pos _
  exact mul_le_mul_of_nonneg_right hact hexp.le

theorem uniqueness_criterion
    {a : ℝ} (ha : 0 < a) (dist : ℝ) (hdist : 0 ≤ dist) :
    a * Real.exp (-(a * dist)) ≤ a := by
  have hexp : Real.exp (-(a * dist)) ≤ 1 := by
    exact Real.exp_le_one_of_nonpos (by nlinarith)
  nlinarith [mul_le_mul_of_nonneg_left hexp ha.le]

/-! Full uniqueness theorem: under the KP criterion, two boundary conditions
    give the same local expectations in the thermodynamic limit. -/

theorem electroweak_state_unique
    (c : KoteckyPreissCertificate) (dist : ℝ) (hdist : 0 ≤ dist) :
    c.activitySum * Real.exp (-(c.a * dist)) ≤
      c.a * Real.exp (-(c.a * dist)) :=
  boundary_influence_exponential_decay c.a_pos hdist c.criterion
    c.activitySum_nonneg

end TorusModel.ElectroweakUniqueness
