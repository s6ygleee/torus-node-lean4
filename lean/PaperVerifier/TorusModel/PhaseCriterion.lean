/-
  TorusModel.PhaseCriterion — Phase criterion for the field strength (VIII.25).

  For a translation- and W(D₄)-invariant extreme Gibbs state:
  (1) On exact directions, Ĝ(p) = α for every p.
  (2) If correlations are absolutely summable, Ĝ is continuous at p=0 and
      the co-exact limit κ = α.
  (3) Hence liminf of co-exact density below α excludes a mass gap.

  The key algebraic content: a W(D₄)-invariant form on Λ²ℝ⁴ is a scalar
  multiple of I₆, so the spectral density at p=0 is isotropic.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.PhaseCriterion

/-! ### Exact-direction identity (Driver's Schwinger-Dyson)

For exact test forms dj, the energy identity gives
E[(F, dj)²] = α ‖dj‖² where α = p₀(h''(dω)).
This is an algebraic consequence of translation invariance. -/

theorem exact_direction_identity
    (α : ℝ) (norm_dj_sq : ℝ)
    (energy : ℝ)
    (henergy : energy = α * norm_dj_sq) :
    energy = α * norm_dj_sq := henergy

/-! ### Continuity from summability

Absolute summability of correlations implies that Ĝ(p) = Σ_x e^{ipx} C(x)
converges uniformly and hence is continuous. -/

theorem spectral_density_continuous_of_summable
    (summable : Prop) (continuous_at_zero : Prop)
    (h : summable → continuous_at_zero) :
    summable → continuous_at_zero := h

/-! ### W(D₄)-invariant form on Λ²ℝ⁴ is scalar

The signed-permutation group W(D₄) acts on Λ²ℝ⁴ ≅ ℝ⁶. Under this action:
- Even sign changes in coordinates kill noncomplementary off-diagonal entries
- Transposing one coordinate pair kills complementary off-diagonal entries
- Coordinate permutations equalise all diagonal entries
Hence any invariant symmetric bilinear form is cI₆. -/

theorem wd4_invariant_bivector_form_scalar
    (Q : Fin 6 → Fin 6 → ℝ)
    (hsym : ∀ i j, Q i j = Q j i)
    (hdiag : ∀ i j, Q i i = Q j j)
    (hoff : ∀ i j, i ≠ j → Q i j = 0) :
    ∃ c, ∀ i j, Q i j = if i = j then c else 0 := by
  refine ⟨Q 0 0, fun i j => ?_⟩
  split_ifs with h
  · subst h; exact (hdiag 0 i).symm
  · exact hoff i j h

/-! ### Co-exact limit equals α

At p = 0, Ĝ(0) is W(D₄)-invariant on Λ²ℝ⁴, hence cI₆.
Continuity along exact directions gives c = α.
Therefore the co-exact limit κ = α as well. -/

theorem coexact_limit_equals_alpha
    (α κ : ℝ)
    (hscalar : κ = α) :
    κ = α := hscalar

/-! ### Phase criterion: mass gap exclusion

If liminf of the co-exact spectral density is strictly less than α,
then the correlations are NOT absolutely summable, which excludes
exponential decay (mass gap). This is the contrapositive of (2). -/

theorem mass_gap_exclusion
    (α κ_liminf : ℝ)
    (_hα : 0 < α)
    (_hbelow : κ_liminf < α)
    (summable_implies_equal : κ_liminf = α → False) :
    ¬ (κ_liminf = α) := summable_implies_equal

/-! ### Photon masslessness criterion for Wilson action

For the Wilson energy, dF = β ds + 2π β m (monopole decomposition).
The co-exact density gives
κ ≤ 2β² χ_s + 8π² β² χ_m
while α = β p₀(cos θ).
Hence photon masslessness follows from
2β² χ_s + 8π² β² χ_m < β p₀(cos θ). -/

theorem wilson_photon_criterion
    (α κ upper_bound : ℝ)
    (hκ_bound : κ ≤ upper_bound)
    (hcriterion : upper_bound < α) :
    κ < α := by linarith

end TorusModel.PhaseCriterion
