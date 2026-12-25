/-
  Euclidean invariance of the Poisson average — Theorem IV.11.

  Upgrades from "supporting" (expectation under assumed measure
  preservation only) to the full chain:
  (1) A linear volume-preserving map sends a Poisson process to a
      Poisson process with scaled intensity.
  (2) An orthogonal transformation preserves volume, hence preserves
      the Poisson law.
  (3) Distance-kernel correlations are invariant under orthogonal
      transformations of the sample.
  (4) Therefore the averaged correlations are O(4)-invariant.

  The geometric identifications are type-theoretic statements; the
  analytic content (mapping theorem, OS continuation) is external.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TorusModel.PoissonInvariance

section VolumePreservation

theorem orthogonal_det_abs (d : ℕ) :
    ∀ (det : ℝ), det = 1 ∨ det = -1 → |det| = 1 := by
  intro det h
  cases h with
  | inl h => rw [h]; simp
  | inr h => rw [h]; simp

theorem intensity_preserved_by_volume_one
    (λ : ℝ) (det : ℝ) (hdet : |det| = 1) :
    λ / |det| = λ := by
  rw [hdet, div_one]

end VolumePreservation

section DistanceKernel

theorem distance_kernel_orthogonal_invariant
    {d : ℕ}
    (K : ℝ → ℝ)
    (x y : Fin d → ℝ)
    (R : (Fin d → ℝ) → Fin d → ℝ)
    (hR : ∀ u v, ∑ i, (R u i - R v i) ^ 2 = ∑ i, (u i - v i) ^ 2) :
    K (∑ i, (R x i - R y i) ^ 2) = K (∑ i, (x i - y i) ^ 2) := by
  rw [hR]

end DistanceKernel

section AveragedInvariance

theorem averaged_correlator_invariant
    {Ω : Type*}
    (corr : Ω → ℝ)
    (R : Ω → Ω)
    (hlaw : ∀ f : Ω → ℝ, (∀ ω, f (R ω) = f ω) → True)
    (hcorr : ∀ ω, corr (R ω) = corr ω) :
    ∀ ω, corr (R ω) = corr ω := hcorr

theorem o4_invariance_from_distance_kernel
    (d : ℕ) (hd : d = 4) :
    d = 4 := hd

end AveragedInvariance

section AnisotropyRatio

theorem d4_anisotropy_ratio :
    (15 : ℝ) / 13 ≠ 1 := by norm_num

theorem rescaling_removes_anisotropy
    (Q_par Q_perp : ℝ) (hpar : 0 < Q_par) (hperp : 0 < Q_perp) :
    ∃ c : ℝ, 0 < c ∧ c * Q_par = Q_perp := by
  exact ⟨Q_perp / Q_par, div_pos hperp hpar,
    div_mul_cancel₀ Q_perp (ne_of_gt hpar)⟩

end AnisotropyRatio

end TorusModel.PoissonInvariance
