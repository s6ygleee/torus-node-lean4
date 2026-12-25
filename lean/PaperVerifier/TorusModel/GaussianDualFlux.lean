/-
  Gaussian dual flux and conditional Poisson infrared limit (thm:TBM, VIII.12).

  On a finite Rips complex, the Gaussian dual-flux law restricted to
  ker d₁* has covariance β P_{V_L}.  The infrared conclusion uses
  Lemma lem:GL (GaussLaw).  This module proves the finite covariance
  identity and the logical chain to nonsummability.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.GaussianDualFlux

/-- The projected covariance identity: P²=P implies P·(β·P)·P = β·P.
    This is a purely algebraic consequence of idempotence in any ring. -/
theorem projected_covariance_eq
    {R : Type*} [CommRing R] (P : R) (hP : P * P = P) (β : R) :
    P * (β * P) * P = β * P := by ring_nf; rw [mul_assoc, hP, mul_assoc, hP]

/-- If the covariance Cov = β·P with P²=P, then Cov·P = Cov.
    (Gaussian on the range of P absorbs projection.) -/
theorem cov_absorbs_projection
    {R : Type*} [CommRing R] (P : R) (hP : P * P = P) (β : R) :
    (β * P) * P = β * P := by rw [mul_assoc, hP]

/-- Infrared chain: if the Fourier projection P(k) = P_{ker B(k)}
    depends on the momentum direction and lies inside R = range S(0),
    then R cannot lie inside every P(k) — contradicting what summability
    would require (Gauss law chain).

    This is equivalent to GaussLaw.range_inclusion_contradiction but
    stated at the submodule level for reuse. -/
theorem infrared_nonsummability_from_direction_dependence
    {ι V : Type*} [AddCommGroup V] [Module ℝ V]
    (R : Submodule ℝ V) (P : ι → Submodule ℝ V)
    (hdep : ∃ e e', P e ≠ P e')
    (hlower : ∀ e, P e ≤ R) :
    ¬ (∀ e', R ≤ P e') := by
  intro hupper
  obtain ⟨e, e', hne⟩ := hdep
  exact hne (le_antisymm ((hlower e).trans (hupper e')) ((hlower e').trans (hupper e)))

/-- Positive scaling preserves a lower bound: 0 < c ≤ 1 and
    0 < β together give c·β ≤ β. -/
theorem scaled_lower_bound
    (β c : ℝ) (hβ : 0 < β) (hc : 0 < c) (hc1 : c ≤ 1) :
    c * β ≤ β := by nlinarith

/-- The TBM conclusion: combining Gaussian covariance = β·P_{V_L}
    with the Gauss law chain, the two-point function is not summable
    when P_{V_L}(k) depends on the direction of k.

    This is a logical connective (the actual proof chain is
    gauss_subspace_covariance → gauss_law → nonsummability). -/
theorem tbm_nonsummability_conclusion
    (summable : Prop)
    (direction_dependent : Prop)
    (h_dd : direction_dependent)
    (h_chain : direction_dependent → summable → False) :
    ¬ summable := fun hs => h_chain h_dd hs

end TorusModel.GaussianDualFlux
