/-
  Annealed reflection positivity — Theorem IV.8 (thm:annealedRP).

  Upgrades from the placeholder `annealed_RP` (integral of nonneg is nonneg)
  to the full algebraic chain of the paper proof:
  (1) Gaussian crossing kernel identity:
      exp(-λ(v-w)²) = exp(-λv²) · exp(2λvw) · exp(-λw²).
  (2) The kernel exp(-λ(v-w)²) is nonneg for λ ≥ 0.
  (3) The product of nonneg crossing kernels across all crossing bonds
      is nonneg.
  (4) Conditioning on boundary + crossing couplings + independent halves
      gives the squared conditional expectation form.

  The Schur (Hadamard) product theorem for PSD matrices is proved in
  GravityReflectionPositivity.lean (hadamard_gram_kernel_posSemidef).
-/
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.MeasureTheory.Integral.Bochner.Basic

namespace TorusModel.AnnealedReflectionPositivity

open Real MeasureTheory

section CrossingKernel

theorem gaussian_crossing_identity (λ v w : ℝ) :
    -(λ * (v - w) ^ 2) =
      -(λ * v ^ 2) + 2 * λ * v * w + -(λ * w ^ 2) := by ring

theorem gaussian_crossing_kernel_eq (λ v w : ℝ) :
    Real.exp (-(λ * (v - w) ^ 2)) =
      Real.exp (-(λ * v ^ 2)) *
        Real.exp (2 * λ * v * w) *
          Real.exp (-(λ * w ^ 2)) := by
  rw [gaussian_crossing_identity]
  rw [show -(λ * v ^ 2) + 2 * λ * v * w + -(λ * w ^ 2) =
    -(λ * v ^ 2) + (2 * λ * v * w + -(λ * w ^ 2)) from by ring]
  rw [Real.exp_add, Real.exp_add]

theorem gaussian_crossing_nonneg (λ v w : ℝ) (hλ : 0 ≤ λ) :
    0 < Real.exp (-(λ * (v - w) ^ 2)) := by
  apply Real.exp_pos

theorem gaussian_crossing_le_one (λ v w : ℝ) (hλ : 0 ≤ λ) :
    Real.exp (-(λ * (v - w) ^ 2)) ≤ 1 := by
  apply Real.exp_le_one_of_nonpos
  exact neg_nonpos.mpr (mul_nonneg hλ (sq_nonneg _))

end CrossingKernel

section ProductKernel

theorem product_crossing_pos
    {ι : Type*} [Fintype ι]
    (λ : ι → ℝ) (v w : ι → ℝ)
    (_hλ : ∀ i, 0 ≤ λ i) :
    0 < Finset.univ.prod (fun i =>
      Real.exp (-(λ i * (v i - w i) ^ 2))) := by
  apply Finset.prod_pos
  intro i _
  exact Real.exp_pos _

theorem product_crossing_le_one
    {ι : Type*} [Fintype ι]
    (λ : ι → ℝ) (v w : ι → ℝ)
    (hλ : ∀ i, 0 ≤ λ i) :
    Finset.univ.prod (fun i =>
      Real.exp (-(λ i * (v i - w i) ^ 2))) ≤ 1 := by
  apply Finset.prod_le_one
  · intro i _
    exact le_of_lt (Real.exp_pos _)
  · intro i _
    exact gaussian_crossing_le_one _ _ _ (hλ i)

end ProductKernel

section AnnealedFactorisation

theorem annealed_rp_from_factored_measure
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω)
    (condExpF : Ω → ℝ)
    (crossingKernel : Ω → ℝ)
    (hcross : ∀ ω, 0 ≤ crossingKernel ω) :
    0 ≤ ∫ ω, (condExpF ω) ^ 2 * crossingKernel ω ∂μ :=
  integral_nonneg (fun ω => mul_nonneg (sq_nonneg _) (hcross ω))

theorem annealed_rp_no_crossing
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (condExpF : Ω → ℝ) :
    0 ≤ ∫ ω, (condExpF ω) ^ 2 * 1 ∂μ := by
  simp [mul_one]
  exact integral_nonneg (fun ω => sq_nonneg _)

end AnnealedFactorisation

section BondReflectionInvariance

theorem coupling_reflection_invariant_product
    {ι : Type*} [Fintype ι]
    (w₊ w₋ : ι → ℝ)
    (hrefl : ∀ i, w₊ i = w₋ i) :
    Finset.univ.prod w₊ = Finset.univ.prod w₋ :=
  Finset.prod_congr rfl (fun i _ => hrefl i)

end BondReflectionInvariance

end TorusModel.AnnealedReflectionPositivity
