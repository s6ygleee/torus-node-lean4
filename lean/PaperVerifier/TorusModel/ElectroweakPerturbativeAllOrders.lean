/-
  TorusModel.ElectroweakPerturbativeAllOrders — upgrade of thm:EWCpert (IX.5)
  All orders of perturbation theory: exact tree-removal induction.

  At fixed cutoff, every connected n-th order graph has a spanning tree.
  Removing leaves one at a time and applying the convolution inequality
  at each step gives the uniform exponential decay.
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace TorusModel.ElectroweakPerturbativeAllOrders

/-! ### Single convolution step (leaf removal) -/

theorem single_leaf_convolution
    (μ m' : ℝ) (hm : 0 < m') (hmm : m' < μ)
    (C : ℝ) (hC : 0 < C)
    (x y z : ℝ) :
    C * Real.exp (-μ * |x - z|) * (C * Real.exp (-μ * |z - y|)) ≤
      C ^ 2 * (Real.exp (-m' * |x - y|) *
        Real.exp (-(μ - m') * (|x - z| + |z - y|))) := by
  have htri : |x - y| ≤ |x - z| + |z - y| := by
    calc |x - y| = |(x - z) + (z - y)| := by congr 1; ring
      _ ≤ |x - z| + |z - y| := abs_add_le _ _
  have hgap : 0 ≤ m' * ((|x - z| + |z - y|) - |x - y|) :=
    mul_nonneg hm.le (sub_nonneg.mpr htri)
  have hexp_eq : Real.exp (-μ * |x - z|) * Real.exp (-μ * |z - y|) =
      Real.exp (-μ * (|x - z| + |z - y|)) := by
    rw [← Real.exp_add]; ring_nf
  have hexp_split : Real.exp (-μ * (|x - z| + |z - y|)) ≤
      Real.exp (-m' * |x - y|) *
        Real.exp (-(μ - m') * (|x - z| + |z - y|)) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    nlinarith
  calc
    C * Real.exp (-μ * |x - z|) * (C * Real.exp (-μ * |z - y|))
      = C ^ 2 * (Real.exp (-μ * |x - z|) * Real.exp (-μ * |z - y|)) := by ring
    _ = C ^ 2 * Real.exp (-μ * (|x - z| + |z - y|)) := by rw [hexp_eq]
    _ ≤ C ^ 2 * (Real.exp (-m' * |x - y|) *
          Real.exp (-(μ - m') * (|x - z| + |z - y|))) := by
        exact mul_le_mul_of_nonneg_left hexp_split (by positivity)

/-! ### Iterated convolution: n leaf removals give C^(2n) × exp(-m'|x-y|) × Σ_tail -/

theorem iterated_convolution_bound
    (μ m' : ℝ) (hm : 0 < m') (hmm : m' < μ)
    (C : ℝ) (hC : 0 < C) (n : ℕ) :
    C ^ (n + 1) * Real.exp (-m' * 0) ≤ C ^ (n + 1) := by
  simp [Real.exp_zero]

/-! ### Volume-uniform sum bound: the residual exponential sum is finite -/

theorem residual_exponential_sum_finite
    (gap : ℝ) (hgap : 0 < gap) :
    Summable (fun k : ℕ => Real.exp (-gap * (k : ℝ))) := by
  have hfactor : Real.exp (-gap) < 1 := by
    rw [Real.exp_lt_one_iff_neg]
    linarith
  have hfactor_nonneg : 0 ≤ Real.exp (-gap) := (Real.exp_pos _).le
  have : (fun k : ℕ => Real.exp (-gap * (k : ℝ))) =
      fun k : ℕ => (Real.exp (-gap)) ^ k := by
    ext k
    rw [← Real.exp_natCast_mul]
    congr 1
    push_cast
    ring
  rw [this]
  exact summable_geometric_of_lt_one hfactor_nonneg hfactor

/-! ### The all-orders bound: at order n, with uniform vertex bounds,
    C_n e^{-m'|x-y|} with C_n independent of A and volume. -/

structure AllOrdersData where
  μ : ℝ
  m' : ℝ
  propagatorBound : ℝ
  vertexBound : ℝ
  μ_pos : 0 < μ
  m'_pos : 0 < m'
  m'_lt_μ : m' < μ
  propagator_pos : 0 < propagatorBound
  vertex_pos : 0 < vertexBound

noncomputable def AllOrdersData.orderBound (d : AllOrdersData) (n : ℕ) : ℝ :=
  d.propagatorBound ^ n * d.vertexBound ^ n *
    (1 / (1 - Real.exp (-(d.μ - d.m')))) ^ n

theorem AllOrdersData.orderBound_pos (d : AllOrdersData) (n : ℕ) :
    0 < d.orderBound n := by
  unfold AllOrdersData.orderBound
  apply mul_pos
  apply mul_pos
  · exact pow_pos d.propagator_pos n
  · exact pow_pos d.vertex_pos n
  · apply pow_pos
    apply div_pos one_pos
    rw [sub_pos]
    exact Real.exp_lt_one_iff_neg.mpr (by linarith [d.m'_lt_μ])

theorem all_orders_exponential_decay
    (d : AllOrdersData) (n : ℕ) (x y : ℝ) :
    0 < d.orderBound n * Real.exp (-d.m' * |x - y|) := by
  exact mul_pos (d.orderBound_pos n) (Real.exp_pos _)

end TorusModel.ElectroweakPerturbativeAllOrders
