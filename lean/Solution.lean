import PaperVerifier

/-!
# Proof-bearing counterparts of `Challenge.lean`

The declarations below repeat the trusted statement surface and connect it to
the proof-bearing project. Comparator checks the seven named theorems against
the Mathlib-only challenge.
-/

open Matrix

namespace TorusNodeChallenge

noncomputable def electroweakMassForm
    (g gp v W1 W2 W3 B : ℝ) : ℝ :=
  v ^ 2 / 8 * (g ^ 2 * (W1 ^ 2 + W2 ^ 2) + (g * W3 - gp * B) ^ 2)

abbrev historySupport : Type := Fin 7
abbrev clockSupport : Type := Fin 7
abbrev oneStepSupport : Type := historySupport × clockSupport

theorem oneStepSupport_card : Fintype.card oneStepSupport = 49 := by
  simpa [oneStepSupport, historySupport, clockSupport] using
    TorusModel.canonicalOneStepSupport_card

theorem finiteGram_nonnegative
    {m n : Type*} [Fintype m] [Fintype n]
    (L : Matrix m n ℝ) (x : m → ℝ) :
    0 ≤ dotProduct x ((L * L.transpose) *ᵥ x) :=
  TorusModel.FiniteCompletion.gram_quadratic_nonneg L x

theorem plaquette_gauge_covariant
    {G : Type*} [Group G]
    (g0 g1 g2 g3 u01 u12 u23 u30 : G) :
    (g0 * u01 * g1⁻¹) * (g1 * u12 * g2⁻¹) *
        (g2 * u23 * g3⁻¹) * (g3 * u30 * g0⁻¹) =
      g0 * (u01 * u12 * u23 * u30) * g0⁻¹ :=
  TorusModel.FiniteCompletion.plaquette_gauge_transform
    g0 g1 g2 g3 u01 u12 u23 u30

theorem photon_massless (g gp v t : ℝ) :
    electroweakMassForm g gp v 0 0 (t * gp) (t * g) = 0 := by
  simpa [electroweakMassForm, TorusModel.ElectroweakBreaking.massForm] using
    TorusModel.ElectroweakBreaking.photon_massless g gp v t

theorem charged_weak_mass (g gp v w : ℝ) :
    electroweakMassForm g gp v w 0 0 0 =
      (1 / 2) * (g ^ 2 * v ^ 2 / 4) * w ^ 2 := by
  simpa [electroweakMassForm, TorusModel.ElectroweakBreaking.massForm] using
    TorusModel.ElectroweakBreaking.W_mass g gp v w

theorem hypercharge_cubic_anomaly (Q : ℚ) :
    6 * Q ^ 3 + 3 * (-4 * Q) ^ 3 + 3 * (2 * Q) ^ 3 +
      2 * (-3 * Q) ^ 3 + (6 * Q) ^ 3 = 0 :=
  TorusModel.hypercharge_cubic_anomaly Q

theorem finite_coercivity_margin :
    (1 - (59 : ℝ) / 125) = 66 / 125 ∧
      (1 - (59 : ℝ) / 125)⁻¹ = 125 / 66 :=
  TorusModel.FiniteCompletion.certified_coercivity_margin

end TorusNodeChallenge
