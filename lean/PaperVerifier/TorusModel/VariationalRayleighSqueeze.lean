import Mathlib.Data.Real.Basic

namespace TorusModel.VariationalRayleighSqueeze

/-- If the first energy has an attained minimum and the second energy is
pointwise no smaller, the first minimum is no larger than the second attained
minimum. -/
theorem minimum_le_of_pointwise_energy_le
    {Alpha : Type*}
    (free actual : Alpha → ℝ) (freeMin actualMin : ℝ)
    (hfreeMin : ∀ x, freeMin ≤ free x)
    (hactualAttained : ∃ x, actual x = actualMin)
    (horder : ∀ x, free x ≤ actual x) :
    freeMin ≤ actualMin := by
  rcases hactualAttained with ⟨x, hx⟩
  calc
    freeMin ≤ free x := hfreeMin x
    _ ≤ actual x := horder x
    _ = actualMin := hx

end TorusModel.VariationalRayleighSqueeze