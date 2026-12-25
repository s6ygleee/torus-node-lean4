import Mathlib.Tactic
import PaperVerifier.TorusModel.WrappedStackCharge

namespace TorusModel.LatestFiniteBridges

noncomputable def haarAreaFactor (A : ℝ) : ℝ := 1 / A
noncomputable def pointDensityFactor (A : ℝ) : ℝ := 1 / A

theorem combined_area_factor (A : ℝ) :
    haarAreaFactor A * pointDensityFactor A = 1 / A ^ 2 := by
  simp [haarAreaFactor, pointDensityFactor, pow_two]

noncomputable def diffusionCoefficient (i : Fin 4) : ℝ :=
  if i = 0 then 4 / 9 else 13 / 27

noncomputable def inverseMetricMagnitude (i : Fin 4) : ℝ :=
  if i = 0 then 9 / 4 else 27 / 13

theorem diffusion_inverse_metric (i : Fin 4) :
    diffusionCoefficient i * inverseMetricMagnitude i = 1 := by
  by_cases h : i = 0
  · simp [diffusionCoefficient, inverseMetricMagnitude, h]
  · simp [diffusionCoefficient, inverseMetricMagnitude, h]

theorem spatial_to_temporal_diffusion_ratio :
    (13 / 27 : ℝ) / (4 / 9) = 13 / 12 := by
  norm_num

theorem spatial_to_temporal_metric_ratio :
    (27 / 13 : ℝ) / (9 / 4) = 12 / 13 := by
  norm_num

theorem three_generations_have_zero_transverse_charge
    (e b1 b2 r na nb nc nd : ℚ)
    (hb1 : b1 ≠ 0) (hb2 : b2 ≠ 0) (hr : r ≠ 0) (he : e ≠ 0) :
    TorusModel.WrappedStackCharge.visible 3 3 e b1 b2 r na nb nc nd = 0 := by
  exact
    (TorusModel.WrappedStackCharge.vanishing_iff_generation_equals_colour
      3 3 e b1 b2 r na nb nc nd hb1 hb2 hr he).2 rfl

end TorusModel.LatestFiniteBridges

