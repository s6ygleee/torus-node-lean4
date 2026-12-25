import PaperVerifier.TorusModel.D4Roots
import Mathlib.Tactic

namespace TorusModel.SignedRootClock

open Finset
open TorusModel.D4 (D4Root)

/-- The six nonidentity marks are indexed by the coordinate pair of a difference root. -/
abbrev HistoryMark := Option (Fin 6)

/-- A nonzero clock mark records one of the three magnitudes and its orientation. -/
abbrev ClockMark := Option (Fin 3 × Bool)

def history (i : Fin 6) (s t : Bool) : HistoryMark :=
  if s = t then none else some i

/-- Clock mass at one output conditional on the sign of the root.
The magnitude has law q, independent of the root. -/
def clockGivenSign (q : Option (Fin 3) → ℝ) (s : Bool) : ClockMark → ℝ
  | none => q none
  | some (n, b) => if s = b then q (some n) else 0

/-- Push the weighted oriented roots through the deterministic history mark
and the conditional clock law. -/
noncomputable def jointMass (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (h : HistoryMark) (c : ClockMark) : ℝ :=
  ∑ i : Fin 6, ∑ s : Bool, ∑ t : Bool,
    if history i s t = h then w (i, s, t) * clockGivenSign q s c else 0

/-- Mass in a single history and orientation before observing the clock. -/
noncomputable def signedMass (w : D4Root → ℝ) (h : HistoryMark) (s : Bool) : ℝ :=
  match h with
  | none => ∑ i : Fin 6, w (i, s, s)
  | some i => w (i, s, !s)

noncomputable def symmetricClock (q : Option (Fin 3) → ℝ) : ClockMark → ℝ
  | none => q none
  | some (n, _) => q (some n) / 2

noncomputable def targetHistory : HistoryMark → ℝ
  | none => 1 / 2
  | some _ => 1 / 12

/-- A zero clock erases the root sign. A nonzero clock reveals it. -/
theorem joint_mass_by_orientation (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (h : HistoryMark) (c : ClockMark) :
    jointMass w q h c = match c with
      | none => (signedMass w h false + signedMass w h true) * q none
      | some (n, b) => signedMass w h b * q (some n) := by
  classical
  cases h <;> cases c with
  | none =>
    simp [jointMass, history, signedMass, clockGivenSign,
      add_mul, Finset.sum_add_distrib, Finset.sum_mul, add_comm]
  | some nb =>
    rcases nb with ⟨n, b⟩
    cases b <;> simp [jointMass, history, signedMass, clockGivenSign,
      Finset.sum_add_distrib, Finset.sum_mul]

/-- Equality with a specified product law is equivalent to balance in every signed
history fibre, provided at least one nonzero magnitude is visible. -/
theorem product_iff_signed_masses (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (mu : HistoryMark → ℝ) (visible : ∃ n, q (some n) ≠ 0) :
    (∀ h c, jointMass w q h c = mu h * symmetricClock q c) ↔
      ∀ h b, signedMass w h b = mu h / 2 := by
  constructor
  · intro hprod h b
    obtain ⟨n, hn⟩ := visible
    have he := hprod h (some (n, b))
    rw [joint_mass_by_orientation] at he
    apply mul_right_cancel₀ hn
    calc
      signedMass w h b * q (some n) = mu h * (q (some n) / 2) := he
      _ = mu h / 2 * q (some n) := by ring
  · intro hmass h c
    rw [joint_mass_by_orientation]
    cases c with
    | none => simp only [hmass, symmetricClock]; ring
    | some nb =>
      rcases nb with ⟨n, b⟩
      simp only [hmass, symmetricClock]
      ring

/-- The entire 49-mark target prescribes each difference root and just the two
totals of the sum roots. No symmetry is assumed on the root weights. -/
theorem root_laws_for_target (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (visible : ∃ n, q (some n) ≠ 0) :
    (∀ h c, jointMass w q h c = targetHistory h * symmetricClock q c) ↔
      (∀ i b, w (i, b, !b) = 1 / 24) ∧
      (∀ b, (∑ i : Fin 6, w (i, b, b)) = 1 / 4) := by
  rw [product_iff_signed_masses w q targetHistory visible]
  constructor
  · intro h
    constructor
    · intro i b
      exact (h (some i) b).trans (by norm_num [targetHistory])
    · intro b
      exact (h none b).trans (by norm_num [targetHistory])
  · rintro ⟨hd, hs⟩ h b
    cases h with
    | none => exact (hs b).trans (by norm_num [targetHistory])
    | some i => exact (hd i b).trans (by norm_num [targetHistory])

/-- For a transposition there are two root orientations. If both give the same
output at each seed, a seed alone must cover all seven clock marks. -/
theorem seed_cardinality_bounds {Z : Type*} [Fintype Z]
    (f : Bool × Z → ClockMark) (full : Function.Surjective f) :
    4 ≤ Fintype.card Z ∧
      ((∀ z, f (true, z) = f (false, z)) → 7 ≤ Fintype.card Z) := by
  have hcard := Fintype.card_le_of_surjective f full
  have hc : Fintype.card ClockMark = 7 := by decide
  rw [hc, Fintype.card_prod, Fintype.card_bool] at hcard
  refine ⟨by omega, ?_⟩
  intro equal
  have covers : Function.Surjective (fun z : Z => f (false, z)) := by
    intro y
    obtain ⟨⟨b, z⟩, hz⟩ := full y
    cases b
    · exact ⟨z, hz⟩
    · exact ⟨z, (equal z).symm.trans hz⟩
  simpa only [hc] using Fintype.card_le_of_surjective _ covers

/-- Zero first moments on the four coordinates reduce the six sign imbalances
(edges 12, 13, 14, 23, 24, 34) to three opposite-pair values with zero sum. -/
theorem centered_opposite_pairs (a b c d e f : ℝ) :
    (a+b+c=0 ∧ a+d+e=0 ∧ b+d+f=0 ∧ c+e+f=0) ↔
      (a=f ∧ b=e ∧ c=d ∧ a+b+c=0) := by
  constructor <;> rintro ⟨h₁,h₂,h₃,h₄⟩ <;>
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩


/-- The imbalance of the two sum roots on one coordinate pair. -/
def sumRootImbalance (w : D4Root → ℝ) (i : Fin 6) : ℝ :=
  w (i, true, true) - w (i, false, false)

noncomputable def firstMoment (w : D4Root → ℝ) (j : Fin 4) : ℝ :=
  ∑ r, w r * D4.rootVector r j

noncomputable def mixedSecond (w : D4Root → ℝ) (i : Fin 6) : ℝ :=
  ∑ r, w r * D4.rootVector r (D4.rootPair i).1 * D4.rootVector r (D4.rootPair i).2

noncomputable def mixedThird (w : D4Root → ℝ) (i : Fin 6) : ℝ :=
  ∑ r, w r * (D4.rootVector r (D4.rootPair i).1)^2 * D4.rootVector r (D4.rootPair i).2

private theorem sum_six (f : Fin 6 → ℝ) :
    ∑ i, f i = f 0 + (f 1 + (f 2 + (f 3 + (f 4 + f 5)))) := by
  simp [Fin.sum_univ_succ]

/-- Only the four roots carried by the measured coordinate pair contribute. -/
theorem pair_moment_formulas (w : D4Root → ℝ) (i : Fin 6)
    (balanced : ∀ p b, w (p, b, !b) = 1 / 24) :
    mixedSecond w i = w (i,true,true) + w (i,false,false) - 1/12 ∧
      mixedThird w i = sumRootImbalance w i := by
  have hn (p : Fin 6) : w (p,false,true) = 1/24 := balanced p false
  have hp (p : Fin 6) : w (p,true,false) = 1/24 := balanced p true
  fin_cases i <;> constructor <;>
    simp +decide [mixedSecond, mixedThird, sumRootImbalance, D4.D4Root,
      Fintype.sum_prod_type, sum_six, D4.rootVector, D4.rootPair, D4.sign, hn, hp] <;> ring

/-- The oriented sum-root imbalances contribute along the edges incident to
each of the four coordinates. Opposite difference roots cancel in the mean. -/
theorem first_moment_by_pairs (w : D4Root → ℝ)
    (balanced : ∀ p b, w (p, b, !b) = 1/24) :
    firstMoment w 0 = sumRootImbalance w 0 + sumRootImbalance w 1 + sumRootImbalance w 2 ∧
    firstMoment w 1 = sumRootImbalance w 0 + sumRootImbalance w 3 + sumRootImbalance w 4 ∧
    firstMoment w 2 = sumRootImbalance w 1 + sumRootImbalance w 3 + sumRootImbalance w 5 ∧
    firstMoment w 3 = sumRootImbalance w 2 + sumRootImbalance w 4 + sumRootImbalance w 5 := by
  have hn (p : Fin 6) : w (p,false,true) = 1/24 := balanced p false
  have hp (p : Fin 6) : w (p,true,false) = 1/24 := balanced p true
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp +decide [firstMoment, sumRootImbalance, D4.D4Root, Fintype.sum_prod_type,
      sum_six, D4.rootVector, D4.rootPair, D4.sign, hn, hp] <;> ring

/-- Within the prescribed product law, zero first and off-diagonal second
moments leave exactly two independent third moments to test uniformity. -/
theorem uniform_iff_two_cubic_moments (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (visible : ∃ n, q (some n) ≠ 0)
    (marks : ∀ h c, jointMass w q h c = targetHistory h * symmetricClock q c)
    (centred : ∀ j, firstMoment w j = 0) (isotropic : ∀ i, mixedSecond w i = 0) :
    (∀ r, w r = 1/24) ↔ mixedThird w 0 = 0 ∧ mixedThird w 1 = 0 := by
  obtain ⟨hd, _⟩ := (root_laws_for_target w q visible).mp marks
  have third (i : Fin 6) := (pair_moment_formulas w i hd).2
  constructor
  · intro hu
    simp [third, sumRootImbalance, hu]
  · rintro ⟨ha, hb⟩
    obtain ⟨m0, m1, m2, m3⟩ := first_moment_by_pairs w hd
    simp only [centred] at m0 m1 m2 m3
    obtain ⟨of1, of2, of3, sum0⟩ := (centered_opposite_pairs _ _ _ _ _ _).mp
      ⟨m0.symm, m1.symm, m2.symm, m3.symm⟩
    rw [third] at ha hb
    have hc : sumRootImbalance w 2 = 0 := by linarith only [ha, hb, sum0]
    have hzero (i : Fin 6) : sumRootImbalance w i = 0 := by
      fin_cases i <;> first
        | exact ha | exact hb | exact hc
        | exact of3.symm.trans hc | exact of2.symm.trans hb | exact of1.symm.trans ha
    rintro ⟨i,b,c⟩
    have hsum := (pair_moment_formulas w i hd).1
    rw [isotropic] at hsum
    have hdiff := hzero i
    unfold sumRootImbalance at hdiff
    cases b <;> cases c
    · linarith
    · exact hd i false
    · exact hd i true
    · linarith


/-- Uniform roots realize the symmetric target with the independent magnitude law. -/
theorem uniform_root_product (q : Option (Fin 3) → ℝ) (visible : ∃ n, q (some n) ≠ 0) :
    ∀ h c, jointMass (fun _ => 1/24) q h c = targetHistory h * symmetricClock q c := by
  apply (root_laws_for_target _ q visible).mpr
  constructor
  · intro i b
    rfl
  · intro b
    norm_num

private theorem abs_sum_from_imbalance (x y t : ℝ) :
    |x - t/2| + |y - t/2| = max |x+y-t| |x-y| := by
  simp only [abs_eq_max_neg, max_def]
  split_ifs <;> linarith

/-- Exact total variation contributed by one history row, before the conventional
factor 1/2. The mass at zero removes the sign information. -/
theorem clock_row_variation (w : D4Root → ℝ) (q : Option (Fin 3) → ℝ)
    (mu : HistoryMark → ℝ) (h : HistoryMark) (nonneg : ∀ m, 0 ≤ q m)
    (total : q none + ∑ n : Fin 3, q (some n) = 1) :
    ∑ c : ClockMark, |jointMass w q h c - mu h * symmetricClock q c| =
      q none * |signedMass w h true + signedMass w h false - mu h| +
      (1-q none) * max |signedMass w h true + signedMass w h false - mu h|
                         |signedMass w h true - signedMass w h false| := by
  let x := signedMass w h true
  let y := signedMass w h false
  have hz : |jointMass w q h none - mu h * symmetricClock q none| =
      |x+y-mu h| * q none := by
    rw [joint_mass_by_orientation]
    change |(y+x)*q none-mu h*q none| = _
    rw [show (y+x)*q none-mu h*q none = (x+y-mu h)*q none by ring,
      abs_mul, abs_of_nonneg (nonneg none)]
  have hn (n : Fin 3) (b : Bool) :
      |jointMass w q h (some (n,b)) - mu h * symmetricClock q (some (n,b))| =
        |signedMass w h b-mu h/2| * q (some n) := by
    rw [joint_mass_by_orientation]
    change |signedMass w h b * q (some n) - mu h * (q (some n)/2)| = _
    rw [show signedMass w h b * q (some n) - mu h * (q (some n)/2) =
          (signedMass w h b - mu h/2) * q (some n) by ring,
      abs_mul, abs_of_nonneg (nonneg _)]
  have hs : (∑ n : Fin 3, q (some n)) = 1-q none := by linarith
  simp only [Fintype.sum_option, hz, Fintype.sum_prod_type, Fintype.sum_bool, hn]
  change |x+y-mu h| * q none + (∑ n : Fin 3,
      (|x-mu h/2| * q (some n) + |y-mu h/2| * q (some n))) = _
  simp_rw [← add_mul]
  rw [← Finset.mul_sum, hs, abs_sum_from_imbalance]
  ring

end TorusModel.SignedRootClock
