import Mathlib.Probability.BorelCantelli
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

namespace TorusModel.SourceWitness

open MeasureTheory ProbabilityTheory Filter Finset
open scoped ENNReal Matrix

/-- Two extensions of the same raw observation with different outputs
exclude any rule on the raw data that recovers that output throughout the family. -/
theorem no_recovery_on_fibre {C R V : Type*} (observe : C → R) (value : C → V)
    {a b : C} (same : observe a = observe b) (different : value a ≠ value b) :
    ¬ ∃ rule : R → V, ∀ c, rule (observe c) = value c := by
  rintro ⟨rule, h⟩
  exact different ((h a).symm.trans ((congrArg rule same).trans (h b)))

/-- Quadratic forms of the two bivariate covariance matrices are both positive. -/
theorem reflected_covariances_positive (x y : ℝ) (v : x ≠ 0 ∨ y ≠ 0) :
    0 < x^2 + x*y + y^2 ∧ 0 < x^2 - x*y + y^2 := by
  have hn : 0 < x^2 + y^2 := by
    rcases v with hx | hy
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hx) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hy)
  constructor <;> nlinarith [sq_nonneg (x+y), sq_nonneg (x-y)]

/-- The two signs in the Hermite quadratic form distinguish reflection outcomes. -/
theorem hermite_reflection_signs (indices : Finset ℕ) (a : ℕ → ℂ) :
    (0 ≤ ∑ i ∈ indices, (i.factorial : ℝ) * ‖a i‖^2 * (1/2 : ℝ)^i) ∧
    ((1 : ℝ) * (1 : ℝ)^2 * (-(1/2 : ℝ))^1 < 0) := by
  constructor
  · exact Finset.sum_nonneg fun i _ => by positivity
  · norm_num

/-- The mixed difference of the massive quadratic coframe action is independent of the mass. -/
theorem coframe_mixed_difference (mass : ℝ) (q x : Fin 10 → ℝ) :
    (∑ i, ((q i - x i)^2 + mass * ((q i)^2 + (x i)^2))/2) -
      (∑ i, ((q i)^2 + mass*(q i)^2)/2) -
      (∑ i, ((x i)^2 + mass*(x i)^2)/2) = -(∑ i, q i*x i) := by
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem coframe_mixed_ranks :
    (0 : Matrix (Fin 10) (Fin 10) ℝ).rank = 0 ∧
    (-(1 : Matrix (Fin 10) (Fin 10) ℝ)).rank = 10 := by
  constructor
  · exact Matrix.rank_zero
  · have unit : IsUnit (1 : Matrix (Fin 10) (Fin 10) ℝ) := isUnit_one
    rw [Matrix.rank_of_isUnit _ unit.neg]
    simp

/-- A two-by-two block already distinguishes the history algebra from a complex line. -/
theorem complex_line_and_matrix_block :
    (∀ a b : ℂ, a*b = b*a) ∧
    ∃ A B : Matrix (Fin 2) (Fin 2) ℂ, A*B ≠ B*A := by
  refine ⟨mul_comm, !![0,1;0,0], !![0,0;1,0], ?_⟩
  intro h
  have entry := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℂ => M 0 0) h
  simp [Matrix.mul_apply, Fin.sum_univ_two] at entry

/-- Wrapped volume and a positive normalization held fixed, two admissible
cutoff scales already give distinct inverse couplings. -/
theorem inverse_coupling_changes_with_scale (k volume : ℝ) (hk : 0 < k) (hv : 0 < volume) :
    k * (1 : ℝ)^3 * volume < k * (2 : ℝ)^3 * volume := by
  nlinarith [mul_pos hk hv]

/-- Constant occupancy likelihood on finitely many independent events. -/
theorem equal_window_occupancy {Ω : Type*} [MeasurableSpace Ω] (m : Measure Ω)
    (occupied : ℕ → Set Ω) (law : iIndepSet occupied m) (n : ℕ) (q : ℝ≥0∞)
    (same : ∀ i ∈ range n, m (occupied i) = q) :
    m (⋂ i ∈ range n, occupied i) = q^n := by
  rw [law.meas_biInter]
  simp [Finset.prod_congr rfl same]

theorem window_occupancy_lower_bound (q : ℝ) (h : q ≤ 1) (n : ℕ) :
    1 - n*q ≤ (1-q)^n := by
  simpa [sub_eq_add_neg] using one_add_mul_le_pow (a := -q) (by linarith) n

/-- The second Borel--Cantelli lemma for independent empty windows of fixed positive chance. -/
theorem infinitely_many_empty_windows {Ω : Type*} [MeasurableSpace Ω] (m : Measure Ω)
    (emptyWindow : ℕ → Set Ω) (meas : ∀ i, MeasurableSet (emptyWindow i))
    (law : iIndepSet emptyWindow m) (q : ℝ≥0∞) (positive : q ≠ 0)
    (same : ∀ i, m (emptyWindow i) = q) :
    m (limsup emptyWindow atTop) = 1 := by
  apply measure_limsup_eq_one meas law
  simp only [same]
  exact ENNReal.tsum_const_eq_top_of_ne_zero positive

end TorusModel.SourceWitness
