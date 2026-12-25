/-
  Finite Fourier-tail core of the periodic coexact compactness argument.

  The lattice symbol, Hodge identification, and diagonal subsequence argument
  are source-level analytic inputs.  This file proves the exact weighted-tail
  inequality used in that argument for any finite mode set.
-/
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace TorusModel

noncomputable def highModeSet {ι : Type*} [Fintype ι] [DecidableEq ι]
    (K : Real) (radius : ι -> Real) : Finset ι :=
  Finset.univ.filter (fun i => K < radius i)

theorem periodic_fourier_tail_bound
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (u radius : ι -> Real) (K C : Real)
    (_hK : 0 <= K) (_hC : 0 <= C)
    (henergy : Finset.univ.sum (fun i =>
        (1 + radius i ^ 2) * norm (u i) ^ 2) <= C)
    (hweight : forall i, K < radius i ->
      1 + K ^ 2 <= 1 + radius i ^ 2) :
    Finset.sum (highModeSet K radius) (fun i => norm (u i) ^ 2) <=
      C / (1 + K ^ 2) := by
  have hden : 0 < 1 + K ^ 2 := by positivity
  have hscaled :
      (1 + K ^ 2) * Finset.sum (highModeSet K radius)
          (fun i => norm (u i) ^ 2) <= C := by
    calc
      (1 + K ^ 2) * Finset.sum (highModeSet K radius)
          (fun i => norm (u i) ^ 2) =
          Finset.sum (highModeSet K radius)
            (fun i => (1 + K ^ 2) * norm (u i) ^ 2) := by
        rw [Finset.mul_sum]
      _ <= Finset.sum (highModeSet K radius)
            (fun i => (1 + radius i ^ 2) * norm (u i) ^ 2) := by
        apply Finset.sum_le_sum
        intro i hi
        have hiK : K < radius i := by
          simpa [highModeSet] using (Finset.mem_filter.mp hi).2
        exact mul_le_mul_of_nonneg_right (hweight i hiK) (sq_nonneg _)
      _ <= Finset.sum Finset.univ
            (fun i => (1 + radius i ^ 2) * norm (u i) ^ 2) := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · exact Finset.filter_subset _ _
        · intro i hi hnot
          positivity
      _ <= C := henergy
  exact (le_div_iff₀ hden).2 (by simpa [mul_comm] using hscaled)

/-- The tail bound controls the L² error of truncation to finitely many modes.
For any K, the modes |n| > K contribute at most C/(1+K²) to the L² norm.
Combined with bounded coefficients on each finite set of modes, this
gives a diagonal-subsequence compactness argument. -/
theorem periodic_fourier_low_mode_bound
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (u radius : ι → Real) (K C : Real)
    (hK : 0 ≤ K) (hC : 0 ≤ C)
    (henergy : Finset.univ.sum (fun i =>
        (1 + radius i ^ 2) * norm (u i) ^ 2) ≤ C) :
    Finset.univ.sum (fun i => norm (u i) ^ 2) ≤ C := by
  calc Finset.univ.sum (fun i => norm (u i) ^ 2)
      ≤ Finset.univ.sum (fun i => (1 + radius i ^ 2) * norm (u i) ^ 2) := by
        apply Finset.sum_le_sum
        intro i _
        have : 0 ≤ norm (u i) ^ 2 := sq_nonneg _
        have : 1 ≤ 1 + radius i ^ 2 := le_add_of_nonneg_right (sq_nonneg _)
        exact le_mul_of_one_le_left (sq_nonneg _) this
    _ ≤ C := henergy

/-- The two bounds together: if the scaled energy is uniformly bounded,
then each sequence of Fourier coefficients has bounded total L² norm
AND the tail beyond any cutoff K is controlled by C/(1+K²).
This is exactly the input to the diagonal-subsequence argument:
at each integer K, extract a subsequence converging on modes ≤ K. -/
theorem periodic_rellich_inputs
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (u radius : ι → Real) (K C : Real)
    (hK : 0 ≤ K) (hC : 0 ≤ C)
    (henergy : Finset.univ.sum (fun i =>
        (1 + radius i ^ 2) * norm (u i) ^ 2) ≤ C)
    (hweight : ∀ i, K < radius i → 1 + K ^ 2 ≤ 1 + radius i ^ 2) :
    Finset.univ.sum (fun i => norm (u i) ^ 2) ≤ C ∧
    Finset.sum (highModeSet K radius) (fun i => norm (u i) ^ 2) ≤
      C / (1 + K ^ 2) :=
  ⟨periodic_fourier_low_mode_bound u radius K C hK hC henergy,
   periodic_fourier_tail_bound u radius K C hK hC henergy hweight⟩

end TorusModel
