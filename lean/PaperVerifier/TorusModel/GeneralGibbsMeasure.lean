/-
  General bosonic Gibbs probability measure for the finite-volume action of the paper.

  The canonical state space contains continuous Euclidean factors and
  compact gauge groups, so it is not a finite type.  This construction starts
  from an arbitrary reference measure and measurable real action.  When the
  partition function is positive and finite, the normalized Boltzmann weight
  is an actual probability measure.

  The fermionic Berezin functional is deliberately not included: it is not a
  positive measure, and the paper itself only normalizes the full chiral functional
  under the separate hypothesis that its partition function is nonzero.
-/
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Probability.Moments.Variance

open MeasureTheory
open scoped ENNReal ProbabilityTheory

namespace TorusModel.Gibbs

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Nonnegative Boltzmann density associated with a real action. -/
noncomputable def boltzmannDensity (S : Ω → ℝ) (x : Ω) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-S x))

theorem measurable_boltzmannDensity {S : Ω → ℝ} (hS : Measurable S) :
    Measurable (boltzmannDensity S) := by
  exact (Real.continuous_exp.measurable.comp hS.neg).ennreal_ofReal

/-- Extended-real partition function of a bosonic action and reference law. -/
noncomputable def partition (ν : Measure Ω) (S : Ω → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, boltzmannDensity S x ∂ν

/-- Normalized Gibbs measure.  It is meaningful as a probability measure once
`partition ν S` is proved nonzero and finite. -/
noncomputable def measure (ν : Measure Ω) (S : Ω → ℝ) : Measure Ω :=
  (partition ν S)⁻¹ • ν.withDensity (boltzmannDensity S)

theorem measure_univ {ν : Measure Ω} {S : Ω → ℝ}
    (_hS : Measurable S) (hZ0 : partition ν S ≠ 0)
    (hZtop : partition ν S ≠ ∞) :
    measure ν S Set.univ = 1 := by
  rw [measure, Measure.smul_apply, smul_eq_mul,
    withDensity_apply _ MeasurableSet.univ]
  simp only [Measure.restrict_univ, partition]
  exact ENNReal.inv_mul_cancel hZ0 hZtop

theorem measure_isProbability {ν : Measure Ω} {S : Ω → ℝ}
    (hS : Measurable S) (hZ0 : partition ν S ≠ 0)
    (hZtop : partition ν S ≠ ∞) :
    IsProbabilityMeasure (measure ν S) :=
  ⟨measure_univ hS hZ0 hZtop⟩

/-- A measurable finite-volume blocking map acts on the actual Gibbs law by
push-forward. -/
noncomputable def block {Y : Type*} [MeasurableSpace Y]
    (ν : Measure Ω) (S : Ω → ℝ) (π : Ω → Y) : Measure Y :=
  Measure.map π (measure ν S)

theorem block_isProbability {Y : Type*} [MeasurableSpace Y]
    {ν : Measure Ω} {S : Ω → ℝ} (π : Ω → Y)
    (hπ : Measurable π) (hS : Measurable S)
    (hZ0 : partition ν S ≠ 0) (hZtop : partition ν S ≠ ∞) :
    IsProbabilityMeasure (block ν S π) := by
  letI : IsProbabilityMeasure (measure ν S) :=
    measure_isProbability hS hZ0 hZtop
  change IsProbabilityMeasure (Measure.map π (measure ν S))
  infer_instance

theorem block_comp {Y Z : Type*} [MeasurableSpace Y] [MeasurableSpace Z]
    (ν : Measure Ω) (S : Ω → ℝ) (π : Ω → Y) (ρ : Y → Z)
    (hπ : Measurable π) (hρ : Measurable ρ) :
    Measure.map ρ (block ν S π) = block ν S (ρ ∘ π) := by
  exact Measure.map_map hρ hπ

end TorusModel.Gibbs
namespace TorusModel.Gibbs

/-- A uniformly bounded real action has a finite, nonzero Boltzmann partition
function whenever the reference measure has finite positive total mass. This
isolates the normalization step needed before defining a finite-volume Gibbs
probability law. -/
theorem partition_pos_ne_top_of_bounded_action
    {Ω : Type*} [MeasurableSpace Ω] {ν : Measure Ω} {S : Ω → ℝ}
    (C : ℝ) (hbound : ∀ x, |S x| ≤ C)
    (hν0 : ν Set.univ ≠ 0) (hνtop : ν Set.univ ≠ ∞) :
    partition ν S ≠ 0 ∧ partition ν S ≠ ∞ := by
  let cLow : ℝ≥0∞ := ENNReal.ofReal (Real.exp (-C))
  let cHigh : ℝ≥0∞ := ENNReal.ofReal (Real.exp C)
  have hLowPos : 0 < cLow := by
    dsimp [cLow]
    exact ENNReal.ofReal_pos.mpr (Real.exp_pos _)
  have hMassPos : 0 < ν Set.univ := lt_of_le_of_ne zero_le (Ne.symm hν0)
  have hpointLow : ∀ x, cLow ≤ boltzmannDensity S x := by
    intro x
    have hs : S x ≤ C := (abs_le.mp (hbound x)).2
    have he : Real.exp (-C) ≤ Real.exp (-S x) :=
      Real.exp_le_exp.mpr (by linarith)
    simpa [cLow, boltzmannDensity] using ENNReal.ofReal_le_ofReal he
  have hpointHigh : ∀ x, boltzmannDensity S x ≤ cHigh := by
    intro x
    have hs : -C ≤ S x := (abs_le.mp (hbound x)).1
    have he : Real.exp (-S x) ≤ Real.exp C :=
      Real.exp_le_exp.mpr (by linarith)
    simpa [cHigh, boltzmannDensity] using ENNReal.ofReal_le_ofReal he
  have hlow : cLow * ν Set.univ ≤ partition ν S := by
    calc
      cLow * ν Set.univ = ∫⁻ _ : Ω, cLow ∂ν := by rw [lintegral_const]
      _ ≤ ∫⁻ x, boltzmannDensity S x ∂ν := lintegral_mono hpointLow
      _ = partition ν S := rfl
  have hhigh : partition ν S ≤ cHigh * ν Set.univ := by
    calc
      partition ν S = ∫⁻ x, boltzmannDensity S x ∂ν := rfl
      _ ≤ ∫⁻ _ : Ω, cHigh ∂ν := lintegral_mono hpointHigh
      _ = cHigh * ν Set.univ := by rw [lintegral_const]
  have hprodNeZero : cLow * ν Set.univ ≠ 0 :=
    mul_ne_zero (ne_of_gt hLowPos) hν0
  have hprodPos : 0 < cLow * ν Set.univ :=
    lt_of_le_of_ne zero_le (Ne.symm hprodNeZero)
  have hpartPos : 0 < partition ν S := lt_of_lt_of_le hprodPos hlow
  have hpartTop : cHigh * ν Set.univ ≠ ∞ :=
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top hνtop
  constructor
  · exact ne_of_gt hpartPos
  · intro h
    have htop : ∞ ≤ cHigh * ν Set.univ := by simpa [h] using hhigh
    exact hpartTop (top_unique htop)

end TorusModel.Gibbs
namespace TorusModel.Gibbs

/-- A bounded finite-volume action over a finite positive reference measure
induces a probability law on every measurable blocked state space. -/
theorem blocked_measure_isProbability_of_bounded_action
    {Omega : Type*} [MeasurableSpace Omega] {Y : Type*} [MeasurableSpace Y]
    {nu : Measure Omega} {S : Omega -> Real} {pi : Omega -> Y}
    (C : Real) (hbound : forall x, |S x| <= C)
    (hnu0 : Ne (nu Set.univ) 0) (hnutop : Ne (nu Set.univ) ∞)
    (hS : Measurable S) (hpi : Measurable pi) :
    IsProbabilityMeasure (block nu S pi) := by
  have hZ := partition_pos_ne_top_of_bounded_action C hbound hnu0 hnutop
  exact block_isProbability pi hpi hS hZ.1 hZ.2

end TorusModel.Gibbs

namespace TorusModel.Gibbs

/-- A bounded real observable has expectation bounded by its pointwise
absolute bound in a normalized finite-volume Gibbs law. -/
theorem gibbs_expectation_abs_le
    {Omega : Type*} [MeasurableSpace Omega]
    {nu : Measure Omega} {S f : Omega -> Real}
    (C : Real) (hSbound : forall x, |S x| <= C)
    (hnu0 : Ne (nu Set.univ) 0) (hnutop : Ne (nu Set.univ) ∞)
    (hS : Measurable S) (_hf : Measurable f)
    (B : Real) (hfb : forall x, |f x| <= B) :
    ‖MeasureTheory.integral (measure nu S) f‖ <= B := by
  let mu := measure nu S
  have hZ := partition_pos_ne_top_of_bounded_action C hSbound hnu0 hnutop
  haveI : IsProbabilityMeasure mu := measure_isProbability hS hZ.1 hZ.2
  have hbound_ae : Filter.Eventually (fun x => ‖f x‖ <= B) (MeasureTheory.ae mu) :=
    Filter.Eventually.of_forall (fun x => by simpa [Real.norm_eq_abs] using hfb x)
  have hnorm : ‖MeasureTheory.integral mu f‖ <= B * mu.real Set.univ :=
    norm_integral_le_of_norm_le_const hbound_ae
  simpa [mu] using hnorm

/-- In a finite normalized Gibbs law, the second moment of an observable
bounded by B is at most B squared. -/
theorem gibbs_second_moment_le
    {Omega : Type*} [MeasurableSpace Omega]
    {nu : Measure Omega} {S f : Omega -> Real}
    (C : Real) (hSbound : forall x, |S x| <= C)
    (hnu0 : Ne (nu Set.univ) 0) (hnutop : Ne (nu Set.univ) ∞)
    (hS : Measurable S) (hf : Measurable f)
    (B : Real) (hB : 0 <= B) (hfb : forall x, |f x| <= B) :
    MeasureTheory.integral (measure nu S) (fun x => f x * f x) <= B * B := by
  have hsq : forall x, |f x * f x| <= B * B := by
    intro x
    calc
      |f x * f x| = |f x| * |f x| := abs_mul _ _
      _ <= B * B := mul_le_mul (hfb x) (hfb x) (abs_nonneg _) hB
  have hnorm : ‖MeasureTheory.integral (measure nu S) (fun x => f x * f x)‖ <= B * B :=
    gibbs_expectation_abs_le C hSbound hnu0 hnutop hS (Measurable.mul hf hf) (B * B) hsq
  have hleabs : MeasureTheory.integral (measure nu S) (fun x => f x * f x) <=
      |MeasureTheory.integral (measure nu S) (fun x => f x * f x)| := le_abs_self _
  have hnormAbs : |MeasureTheory.integral (measure nu S) (fun x => f x * f x)| <= B * B := by
    simpa [Real.norm_eq_abs, Pi.mul_apply] using hnorm
  exact le_trans hleabs hnormAbs

/-- Integrable observables of a blocked Gibbs law pull back to the original
finite-volume Gibbs law under the blocking map. -/
theorem block_integral_eq_source_integral
    {Omega : Type*} [MeasurableSpace Omega]
    {Y : Type*} [MeasurableSpace Y]
    (nu : Measure Omega) (S : Omega -> Real) (pi : Omega -> Y)
    (hpi : Measurable pi) (g : Y -> Real)
    (hg : Integrable g (block nu S pi)) :
    MeasureTheory.integral (block nu S pi) g =
      MeasureTheory.integral (measure nu S) (fun x => g (pi x)) := by
  simpa [block] using
    (MeasureTheory.integral_map hpi.aemeasurable hg.aestronglyMeasurable)
/-- Popoviciu's sharp variance bound for a bounded observable in a
finite-volume Gibbs probability law. -/
theorem gibbs_variance_le_bound_sq
    {Omega : Type*} [MeasurableSpace Omega]
    {nu : Measure Omega} {S f : Omega -> Real}
    (C : Real) (hSbound : forall x, |S x| <= C)
    (hnu0 : Ne (nu Set.univ) 0) (hnutop : Ne (nu Set.univ) ∞)
    (hS : Measurable S) (hf : Measurable f)
    (B : Real) (hfb : forall x, |f x| <= B) :
    ProbabilityTheory.variance f (measure nu S) <= B ^ 2 := by
  let mu := measure nu S
  have hZ := partition_pos_ne_top_of_bounded_action C hSbound hnu0 hnutop
  haveI : IsProbabilityMeasure mu := measure_isProbability hS hZ.1 hZ.2
  have hRange : Filter.Eventually (fun x => f x ∈ Set.Icc (-B) B) (MeasureTheory.ae mu) :=
    Filter.Eventually.of_forall (fun x => abs_le.mp (hfb x))
  have hvar : ProbabilityTheory.variance f mu <= ((B - (-B)) / 2) ^ 2 :=
    ProbabilityTheory.variance_le_sq_of_bounded hRange hf.aemeasurable
  have hEq : ((B - (-B)) / 2) ^ 2 = B ^ 2 := by ring
  rw [hEq] at hvar
  simpa [mu] using hvar
end TorusModel.Gibbs