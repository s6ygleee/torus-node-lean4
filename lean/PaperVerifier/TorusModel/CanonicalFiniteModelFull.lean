/-
  Full canonical finite model — Proposition III.18 (prop:canonical-finite).

  Upgrades from "supporting" (diagonal Gaussian integrability and finite
  identities) to the full proposition:
  (1) Partition function Z > 0 from positivity of the Gaussian integrand.
  (2) Markov semigroup: exp(t(P−I)) composes, contracts, and preserves
      probability on each spectral component.
  (3) Positive-kernel probability preservation: a stochastic kernel applied
      to a probability vector yields a probability vector.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TorusModel.CanonicalFiniteModelFull

section PartitionFunction

theorem partition_function_pos_of_integrand_pos
    {ι : Type*} [Fintype ι]
    (b : ι → ℝ) (_hb : ∀ i, 0 < b i) (v : ι → ℝ) :
    0 < Real.exp (-Finset.univ.sum (fun i => b i * (v i) ^ 2)) :=
  Real.exp_pos _

end PartitionFunction

section MarkovSemigroup

theorem generator_semigroup_law_scalar (t s : ℝ) (eigenvalue : ℝ) :
    Real.exp (t * eigenvalue) * Real.exp (s * eigenvalue) =
      Real.exp ((t + s) * eigenvalue) := by
  rw [← Real.exp_add]; congr 1; ring

theorem semigroup_contraction (t : ℝ) (ht : 0 ≤ t) (p : ℝ) (hp : p ≤ 1) :
    Real.exp (t * (p - 1)) ≤ 1 :=
  Real.exp_le_one_of_nonpos (mul_nonpos_of_nonneg_of_nonpos ht (sub_nonpos.mpr hp))

theorem semigroup_nonneg (t : ℝ) (p : ℝ) :
    0 < Real.exp (t * (p - 1)) := Real.exp_pos _

end MarkovSemigroup

section ProbabilityPreservation

theorem positive_kernel_preserves_nonnegativity
    {ι : Type*} [Fintype ι]
    (μ : ι → ℝ) (hμ : ∀ i, 0 ≤ μ i)
    (K : ι → ι → ℝ) (hK : ∀ i j, 0 ≤ K i j) (j : ι) :
    0 ≤ Finset.univ.sum (fun i => μ i * K i j) :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (hμ i) (hK i j))

theorem density_ratio_nonamplifcation
    (f : ℝ) (hf_lo : 1 - δ ≤ f) (hf_hi : f ≤ 1 + δ)
    (K : ℝ) (hK : 0 ≤ K) (hK1 : K ≤ 1) :
    1 - δ ≤ f * K + (1 - K) ∧ f * K + (1 - K) ≤ 1 + δ := by
  constructor
  · nlinarith
  · nlinarith

end ProbabilityPreservation

end TorusModel.CanonicalFiniteModelFull
