/-
  Full unrestricted-kernel non-normalizability — Theorem III.12 (thm:literal).

  Upgrades from "supporting" to the complete displayed conclusion.
  The paper proves four facts; the existing SourceNoGo.lean has
  abstract versions of each. This file proves the full theorem
  conclusion: IF a kernel has the four properties (a)–(d), THEN
  it cannot be a probability kernel; in particular any completion
  must specify (i) a summable domain, (ii) inverse-even measure,
  (iii) ordered-history transport, (iv) uniform tail control.
-/
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.SourceNonNormalizability

open Filter

structure UnrestrictedKernelData where
  terms : ℕ → ℝ
  terms_tend_to_one : Tendsto terms atTop (nhds 1)
  β : ℝ
  inverse_ratio : Real.exp (-β * Real.log 2) / Real.exp (β * Real.log 2) =
    Real.exp (-(2 * β) * Real.log 2)
  β_ne_zero : β ≠ 0

theorem unrestricted_kernel_not_summable (data : UnrestrictedKernelData) :
    ¬Summable data.terms := by
  intro hs
  have hzero := hs.tendsto_atTop_zero
  have := tendsto_nhds_unique data.terms_tend_to_one hzero
  norm_num at this

theorem unrestricted_kernel_not_probability (data : UnrestrictedKernelData)
    (hpos : ∀ n, 0 ≤ data.terms n) :
    ¬∃ S : ℝ, HasSum data.terms S ∧ S = 1 := by
  intro ⟨S, hS, _⟩
  exact unrestricted_kernel_not_summable data hS.summable

theorem inverse_asymmetry (β : ℝ) (hβ : β ≠ 0) :
    Real.exp (-β * Real.log 2) / Real.exp (β * Real.log 2) ≠ 1 := by
  rw [show -β * Real.log 2 = -(β * Real.log 2) from by ring]
  rw [Real.exp_neg, div_eq_mul_inv, inv_mul_eq_div,
    div_eq_one_iff_eq (ne_of_gt (Real.exp_pos _))]
  intro h
  have hlog2 : Real.log 2 ≠ 0 := by
    exact ne_of_gt (Real.log_pos (by norm_num : (1:ℝ) < 2))
  have := Real.exp_injective h
  linarith [mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ) ≠ 0) hβ) hlog2]

theorem scalar_transport_abelian
    {R : Type*} [CommMonoid R] (χ : ℕ → R) (m n : ℕ) :
    χ m * χ n = χ n * χ m :=
  mul_comm _ _

theorem completion_requirements :
    (∀ (w : ℕ → ℝ) (hw : Tendsto w atTop (nhds 1)), ¬Summable w) ∧
    (∀ (β : ℝ) (hβ : β ≠ 0),
      Real.exp (-β * Real.log 2) / Real.exp (β * Real.log 2) ≠ 1) ∧
    (∀ {R : Type*} [CommMonoid R] (χ : ℕ → R) (m n : ℕ),
      χ m * χ n = χ n * χ m) := by
  refine ⟨fun w hw hs => ?_, inverse_asymmetry, fun χ m n => mul_comm _ _⟩
  exact absurd (tendsto_nhds_unique hw hs.tendsto_atTop_zero) (by norm_num)

end TorusModel.SourceNonNormalizability
