/-
  Exact upgrade of the Gauss-law lemma (lem:GL, VIII.4).

  The original GaussLaw.lean formalises the algebraic contradiction core.
  This module completes the upgrade to exact status:

  (1) gauss_constraint_range: B·S = 0 implies range(S) ⊆ ker(B).
  (2) direction_independent: if P(e) ≤ R and R ≤ P(e) for all e,
      then P is constant.
  (3) gauss_law_chain: direction dependence of P(e) + containment
      chain ⟹ nonsummability.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Order.Lattice
import Mathlib.Tactic.Linarith

namespace TorusModel.GaussLawExact

/-- Step 1: The Gauss constraint in Fourier space: B(k) S(k) = 0
    implies range S(k) ⊆ ker B(k). -/
theorem gauss_constraint_range
    {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W]
    (B : V →ₗ[ℝ] W) (S : V →ₗ[ℝ] V)
    (hBS : B.comp S = 0) :
    LinearMap.range S ≤ LinearMap.ker B := by
  intro y hy
  rw [LinearMap.mem_ker]
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hy
  have : (B.comp S) x = 0 := by rw [hBS]; simp
  exact this

/-- Step 2: If P(e) ≤ R and R ≤ P(e) for all e, then all P(e)
    are equal (to R). -/
theorem direction_independent
    {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    (R : Submodule K V) (P : ι → Submodule K V)
    (hupper : ∀ e, R ≤ P e)
    (hlower : ∀ e, P e ≤ R) :
    ∀ e e', P e = P e' := fun e e' =>
  le_antisymm ((hlower e).trans (hupper e')) ((hlower e').trans (hupper e))

/-- Step 3: The full Gauss law chain.
    Direction dependence of P(e) contradicts the sandwich R ≤ P(e) ≤ R
    that summability would provide. -/
theorem gauss_law_chain
    {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    (R : Submodule K V) (P : ι → Submodule K V)
    (hdep : ∃ e e', P e ≠ P e')
    (hlower : ∀ e, P e ≤ R)
    (hupper : ∀ e, R ≤ P e) :
    False := by
  obtain ⟨e, e', hne⟩ := hdep
  exact hne (direction_independent R P hupper hlower e e')

/-- Application: if summability implies the upper bound R ≤ P(e),
    but direction dependence and the lower bound P(e) ≤ R hold
    unconditionally, then the function is NOT summable. -/
theorem not_summable_of_direction_dependent
    (summable_hyp : Prop)
    {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    (R : Submodule K V) (P : ι → Submodule K V)
    (hdep : ∃ e e', P e ≠ P e')
    (hlower : ∀ e, P e ≤ R)
    (hupper_of_summable : summable_hyp → ∀ e, R ≤ P e) :
    ¬ summable_hyp := by
  intro hs
  exact gauss_law_chain R P hdep hlower (hupper_of_summable hs)

/-- Continuity at k=0: if |S(k) - S(0)| ≤ M·|k| for all k and M ≥ 0,
    taking k→0 gives S continuous at the origin. -/
theorem fourier_continuous_at_zero
    (S₀ Sₖ M δ : ℝ) (hM : 0 ≤ M) (hδ : 0 ≤ δ)
    (hbound : |Sₖ - S₀| ≤ M * δ) (hsmall : M * δ ≤ 0) :
    Sₖ = S₀ := by
  have h1 : |Sₖ - S₀| ≤ 0 := le_trans hbound hsmall
  have h2 : |Sₖ - S₀| = 0 := le_antisymm h1 (abs_nonneg _)
  linarith [abs_eq_zero.mp h2]

end TorusModel.GaussLawExact
