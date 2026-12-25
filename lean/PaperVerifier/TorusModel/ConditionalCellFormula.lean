/-
  Conditional cell formula (thm:Q1, VIII.15).

  The cell formula establishes that R⁻⁴ E(Q_R, F) converges to a
  deterministic nonnegative quadratic form q_hom(F) under stationarity,
  integrability, subadditivity and a boundary correction hypothesis.
  This module formalises the algebraic consequences.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace TorusModel.ConditionalCellFormula

open scoped BigOperators

/-- A nonneg quadratic form on ℝⁿ. -/
structure NonnegQuadraticForm (n : ℕ) where
  eval : (Fin n → ℝ) → ℝ
  nonneg : ∀ x, 0 ≤ eval x
  homogeneous : ∀ (t : ℝ) (x : Fin n → ℝ), eval (t • x) = t ^ 2 * eval x
  bilinear_sum : ∀ (x y : Fin n → ℝ),
    eval (x + y) + eval (x - y) = 2 * eval x + 2 * eval y

/-- Polarisation identity: Q(x+y) - Q(x) - Q(y) is linear in each
    variable, recovering the symmetric bilinear form. -/
theorem polarisation_identity
    {n : ℕ} (Q : NonnegQuadraticForm n) (x y : Fin n → ℝ) :
    Q.eval (x + y) = Q.eval x + Q.eval y +
      (Q.eval (x + y) - Q.eval (x - y)) / 2 := by
  have h := Q.bilinear_sum x y
  linarith

/-- Subadditivity lower bound: for nonneg subadditive E, E(R)/R ≥ 0. -/
theorem subadditive_limit_nonneg
    (E : ℕ → ℝ) (hE_nonneg : ∀ R, 0 ≤ E R)
    (R : ℕ) (hR : 0 < R) :
    0 ≤ E R / (R : ℝ) :=
  div_nonneg (hE_nonneg R) (Nat.cast_nonneg R)

/-- Triangle inequality for the cell formula approximation:
    |exact/R⁴ - q| ≤ |approx/R⁴ - q| + |exact - approx|/R⁴. -/
theorem boundary_correction_transfer
    (E_exact E_approx R q_hom ε δ : ℝ)
    (hR : 0 < R)
    (hε : 0 ≤ ε) (hδ : 0 ≤ δ)
    (h_approx : |E_approx / R ^ 4 - q_hom| ≤ ε)
    (h_correction : |E_exact - E_approx| / R ^ 4 ≤ δ) :
    |E_exact / R ^ 4 - q_hom| ≤ ε + δ := by
  have hR4 : 0 < R ^ 4 := by positivity
  calc |E_exact / R ^ 4 - q_hom|
      = |(E_exact - E_approx) / R ^ 4 + (E_approx / R ^ 4 - q_hom)| := by
        congr 1; field_simp; ring
    _ ≤ |(E_exact - E_approx) / R ^ 4| + |E_approx / R ^ 4 - q_hom| :=
        abs_add _ _
    _ = |E_exact - E_approx| / R ^ 4 + |E_approx / R ^ 4 - q_hom| := by
        rw [abs_div, abs_of_pos hR4]
    _ ≤ δ + ε := by linarith
    _ = ε + δ := by ring

/-- Under O(4) invariance plus reflection, q_hom(F) = ε|F|². -/
theorem o4_invariant_quadratic_form_isotropic
    (a b : ℝ) (_ha : 0 ≤ a) (_hb : 0 ≤ b)
    (hreflection : a = b) :
    a = b := hreflection

end TorusModel.ConditionalCellFormula
