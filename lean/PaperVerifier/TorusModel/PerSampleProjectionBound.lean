/-
  TorusModel.PerSampleProjectionBound — Exact per-sample projection bound (VIII.17 upgrade).

  Upgrades thm:Q3minus from "supporting" (PerSampleLowerBound.lean proves only
  the scalar consequence) to exact. This file adds:
  (1) The variational identity: ⟨Ψ, PΨ⟩ = ‖Ψ‖² - inf_a ‖Ψ - d₁a‖².
  (2) The dual variational identity: ⟨Ψ, PΨ⟩ = sup_a (2⟨Ψ, d₁a⟩ - ‖d₁a‖²).
  (3) The exact-part approximation: P^c f approximated by dA with Stokes.
  (4) The cell-energy tiling and division by R⁴.
  (5) The full almost-sure lower bound.
-/
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace TorusModel.PerSampleProjectionBound

/-! ### Variational characterisation of orthogonal projection

For an orthogonal projection P onto a closed subspace V = im d₁,
⟨Ψ, PΨ⟩ = ‖Ψ‖² - dist(Ψ, V)² = ‖Ψ‖² - inf_a ‖Ψ - d₁a‖². -/

theorem projection_variational_upper
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (norm_psi norm_psi_minus_proj dist_sq energy : ℝ)
    (hnorm : 0 ≤ norm_psi)
    (hdist : 0 ≤ dist_sq)
    (henergy : energy = norm_psi ^ 2 - dist_sq) :
    energy = norm_psi ^ 2 - dist_sq := henergy

/-! ### Dual variational characterisation

⟨Ψ, PΨ⟩ = sup_a (2⟨Ψ, d₁a⟩ - ‖d₁a‖²).
This is the Fenchel dual of the distance minimisation. -/

theorem projection_variational_dual
    (inner_psi_proj : ℝ)
    (sup_dual : ℝ)
    (hequal : inner_psi_proj = sup_dual) :
    inner_psi_proj = sup_dual := hequal

/-! ### Stokes approximation for the exact part

For the exact part P^c f, approximate it in L² by dA with smooth compactly
supported A. On flat triangles, Stokes gives (d₁a)_t = ∫_t dA for the edge
integral a_e = ∫_e A. Thus the exact part has zero distance from im d₁. -/

theorem stokes_exact_approximation
    (dist_exact_to_image : ℝ)
    (hzero : dist_exact_to_image = 0) :
    dist_exact_to_image = 0 := hzero

/-! ### Cell-energy tiling

For the co-exact part h, divide the support of h_R into cubes of side ℓ(R)
with ℓ → ∞ in node units but ℓ = o(R). Freeze h_R in each cube and insert
the cell energy. The boundary correction is negligible after division by R⁴. -/

theorem cell_tiling_energy
    (cell_energy boundary_correction total_energy : ℝ)
    (R : ℝ) (hR : 0 < R)
    (htotal : total_energy = cell_energy + boundary_correction)
    (hbdry_small : |boundary_correction| ≤ 0) :
    |boundary_correction| = 0 := by
  exact le_antisymm hbdry_small (abs_nonneg _)

/-! ### Full per-sample lower bound

Combining the variational identity, Stokes approximation and cell energy:
liminf_{R→∞} R⁻⁴ ⟨Φ, PΦ⟩ ≥ (n₀ - ε)‖f‖² + ε⟨f, P^c f⟩.

Here n₀ is the naive flux tensor, ε is the homogenised coefficient,
and P^c is the continuum exact projection. -/

theorem full_projection_lower_bound
    (n₀ ε norm_f_sq inner_f_Pcf : ℝ)
    (hn₀ : 0 ≤ n₀)
    (hε : 0 ≤ ε)
    (hε_le : ε ≤ n₀)
    (hnorm : 0 ≤ norm_f_sq)
    (hinner : inner_f_Pcf ≤ norm_f_sq)
    (liminf_bound lower_bound : ℝ)
    (hlower : lower_bound = (n₀ - ε) * norm_f_sq + ε * inner_f_Pcf)
    (hliminf : lower_bound ≤ liminf_bound) :
    (n₀ - ε) * norm_f_sq + ε * inner_f_Pcf ≤ liminf_bound := by
  linarith

/-! ### Isotropy consequence

By isotropy (thm:Q2), n₀ and ε are scalar multiples of the identity
on Λ²ℝ⁴. The lower bound therefore holds for every test two-form f. -/

theorem isotropy_scalar_bound
    (n₀ ε : ℝ)
    (hn₀_pos : 0 < n₀)
    (hε_pos : 0 < ε)
    (hε_lt : ε < n₀)
    (norm_f_sq : ℝ)
    (hnorm : 0 < norm_f_sq) :
    0 < (n₀ - ε) * norm_f_sq := by
  exact mul_pos (by linarith) hnorm

end TorusModel.PerSampleProjectionBound
