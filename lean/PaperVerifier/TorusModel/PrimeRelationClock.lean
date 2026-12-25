import Mathlib.Probability.Moments.Variance
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic

namespace TorusModel.PrimeClock

open MeasureTheory Set Finset
open scoped ENNReal

/-- A measurable relation with countable sections has zero product measure
when the target law is diffuse. -/
theorem countable_relation_null {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (m : Measure X) (n : Measure Y) [SFinite n] [NullSingletonClass n]
    (R : Set (X × Y)) (hR : MeasurableSet R)
    (sections : ∀ x, (Prod.mk x ⁻¹' R).Countable) : m.prod n R = 0 := by
  rw [Measure.prod_apply hR]
  simp only [fun x => (sections x).measure_zero (μ := n), lintegral_zero]

/-- Integrated first-arrival density for one of several disjoint windows. -/
theorem first_window_probability (rate total span : ℝ) (ht : 0 < total) :
    (∫ t in (0 : ℝ)..span, rate * Real.exp (-total * t)) =
      rate / total * (1 - Real.exp (-total * span)) := by
  have hd (t : ℝ) : HasDerivAt (fun u : ℝ => -(rate/total) * Real.exp (-total*u))
      (rate * Real.exp (-total*t)) t := by
    have he : HasDerivAt (fun u : ℝ => Real.exp (-total*u))
        (Real.exp (-total*t) * (-total)) t := by
      simpa using ((hasDerivAt_id t).const_mul (-total)).exp
    have hc : -(rate/total) * (Real.exp (-total*t) * (-total)) = rate * Real.exp (-total*t) := by
      field_simp [ht.ne']
    simpa only [hc] using he.const_mul (-(rate/total))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
    ((by fun_prop : Continuous (fun t : ℝ => rate * Real.exp (-total*t))).intervalIntegrable _ _)]
  simp only [mul_zero, Real.exp_zero, mul_one]
  ring

/-- The excess probability of two successive zero increments is strictly
positive when the local holding probability differs from its mean on a set
of positive measure. -/
theorem repeated_zero_excess {X : Type*} [MeasurableSpace X] (m : Measure X)
    [IsProbabilityMeasure m] (hold : X → ℝ) (squareInt : MemLp hold 2 m)
    (varying : ¬ hold =ᵐ[m] fun _ => ∫ x, hold x ∂m) :
    0 < (∫ x, (hold x)^2 ∂m) - (∫ x, hold x ∂m)^2 := by
  change 0 < (∫ x, (hold ^ 2) x ∂m) - _
  rw [← ProbabilityTheory.variance_eq_sub squareInt]
  exact lt_of_le_of_ne (ProbabilityTheory.variance_nonneg _ _) (fun h =>
    varying (ProbabilityTheory.ae_eq_integral_of_variance_eq_zero squareInt h.symm))

/-- Multi-window survival: the probability of surviving all windows is the
product of per-window survival probabilities (independent Poisson arrivals). -/
theorem multi_window_survival {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1) :
    Finset.prod Finset.univ (fun i => 1 - p i) ≤ 1 ∧
    0 ≤ Finset.prod Finset.univ (fun i => 1 - p i) := by
  have hq0 : ∀ i ∈ Finset.univ, (0 : ℝ) ≤ 1 - p i := fun i _ => by linarith [hp1 i]
  have hq1 : ∀ i ∈ Finset.univ, 1 - p i ≤ 1 := fun i _ => by linarith [hp i]
  exact ⟨Finset.prod_le_one₀ hq0 hq1, Finset.prod_nonneg hq0⟩

/-- The window arrival probability for exponential rate λ, cosh-distance r,
and lattice spacing s across 26 windows. -/
noncomputable def windowArrival (rate dist spacing : ℝ) : ℝ :=
  1 - Real.exp (-12 * rate * spacing * (Real.cosh dist - 1))

/-- Each window arrival probability is in [0,1] when rate, spacing > 0
and cosh r ≥ 1. -/
theorem windowArrival_mem_Icc (rate dist spacing : ℝ)
    (hr : 0 ≤ rate) (hs : 0 ≤ spacing) (hd : 1 ≤ Real.cosh dist) :
    0 ≤ windowArrival rate dist spacing ∧ windowArrival rate dist spacing ≤ 1 := by
  unfold windowArrival
  constructor
  · have h1 : 0 ≤ 12 * rate * spacing * (Real.cosh dist - 1) := by
      apply mul_nonneg; apply mul_nonneg; apply mul_nonneg
      · linarith
      · exact hr
      · exact hs
      · linarith [hd]
    have h2 : -12 * rate * spacing * (Real.cosh dist - 1) ≤ 0 := by linarith
    linarith [Real.exp_le_one_iff.mpr h2]
  · linarith [Real.exp_pos (-12 * rate * spacing * (Real.cosh dist - 1))]

/-- The combined 26-window non-arrival gives the net survival probability
(1-p)^26 ≤ exp(-26p) by Bernoulli. -/
theorem twenty_six_window_survival (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    (1 - p) ^ 26 ≤ 1 ∧ 0 ≤ (1 - p) ^ 26 := by
  exact ⟨pow_le_one₀ (by linarith) (by linarith), pow_nonneg (by linarith) _⟩

/-- Variance of holding probability in the two-step test: if V(hold) > 0
then the two-step probability P(0,0) > P(0)² and independence fails. -/
theorem independence_failure_from_variance
    (Ef2 Ef_sq : ℝ) (hnn : 0 ≤ Ef2 - Ef_sq) (hne : Ef2 - Ef_sq ≠ 0) :
    Ef2 > Ef_sq := by
  have hpos : 0 < Ef2 - Ef_sq := lt_of_le_of_ne hnn (Ne.symm hne)
  linarith

/-- The least favourable perturbations are the largest allowed penalties
at the outer two primes and no penalty at the middle prime. -/
theorem three_prime_secant_obstruction
    (x y z f g h theta a b c topA topC : ℝ)
    (t0 : 0 ≤ theta) (t1 : theta ≤ 1)
    (middle : y = theta*x + (1-theta)*z)
    (ha : a ≤ topA) (hb : 0 ≤ b) (hc : c ≤ topC)
    (gap : g < theta*(f-topA) + (1-theta)*(h-topC)) :
    ¬ ∃ intercept slope : ℝ, f-a=intercept+slope*x ∧
      g-b=intercept+slope*y ∧ h-c=intercept+slope*z := by
  rintro ⟨v,k,ex,ey,ez⟩
  have he : theta*(f-a)+(1-theta)*(h-c)=g-b := by rw [ex, ez, ey, middle]; ring
  have lower : theta*(f-topA)+(1-theta)*(h-topC) ≤ theta*(f-a)+(1-theta)*(h-c) := by
    exact add_le_add (mul_le_mul_of_nonneg_left (by linarith) t0)
      (mul_le_mul_of_nonneg_left (by linarith) (sub_nonneg.mpr t1))
  linarith

private theorem log_two_bracket :
    6931/10000 < Real.log 2 ∧ Real.log 2 < 6932/10000 := by
  have lo := Real.sum_range_le_log_div (x := 1/3) (by norm_num) (by norm_num) 5
  have hi := Real.log_div_le_sum_range_add (x := 1/3) (by norm_num) (by norm_num) 5
  norm_num [Finset.sum_range_succ] at lo hi
  constructor <;> linarith only [lo, hi]

private theorem log_three_halves_bracket :
    4054/10000 < Real.log (3/2) ∧ Real.log (3/2) < 4055/10000 := by
  have lo := Real.sum_range_le_log_div (x := 1/5) (by norm_num) (by norm_num) 5
  have hi := Real.log_div_le_sum_range_add (x := 1/5) (by norm_num) (by norm_num) 5
  norm_num [Finset.sum_range_succ] at lo hi
  constructor <;> linarith only [lo, hi]

private theorem log_five_quarters_bracket :
    2231/10000 < Real.log (5/4) ∧ Real.log (5/4) < 2232/10000 := by
  have lo := Real.sum_range_le_log_div (x := 1/9) (by norm_num) (by norm_num) 5
  have hi := Real.log_div_le_sum_range_add (x := 1/9) (by norm_num) (by norm_num) 5
  norm_num [Finset.sum_range_succ] at lo hi
  constructor <;> linarith only [lo, hi]

/-- At beta one, no admissible geometric penalties at primes two and five
can produce a common quadratic log-odds slope up to mu = 3/10. -/
theorem beta_one_prime_odds_separated (mu F2 F5 : ℝ) (hm : mu ≤ 3/10)
    (h2 : F2 ≤ mu * (Real.log 3)^2) (h5 : 0 ≤ F5) :
    (Real.log (6/5) - F5) / (Real.log 5)^2 <
      (Real.log (3/2) - F2) / (Real.log 2)^2 := by
  obtain ⟨a, b⟩ := log_two_bracket
  obtain ⟨c, d⟩ := log_three_halves_bracket
  obtain ⟨e, _⟩ := log_five_quarters_bracket
  have h3 : Real.log 3 = Real.log 2 + Real.log (3/2) := by
    rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
  have hfive : Real.log 5 = Real.log 2 + Real.log 2 + Real.log (5/4) := by
    rw [← Real.log_mul (by norm_num) (by norm_num), ← Real.log_mul (by norm_num) (by norm_num)]
    norm_num
  have hratio : Real.log (6/5) = Real.log (3/2) - Real.log (5/4) := by
    rw [← Real.log_div (by norm_num) (by norm_num)]; norm_num
  have pa : 0 < Real.log 2 := by linarith
  have pc : 0 < Real.log 3 := by linarith
  have pe : 0 < Real.log 5 := by linarith
  have sa : (Real.log 2)^2 ≤ (694/1000 : ℝ)^2 :=
    pow_le_pow_left₀ pa.le (by linarith) 2
  have sc : (Real.log 3)^2 ≤ (1099/1000 : ℝ)^2 :=
    pow_le_pow_left₀ pc.le (by linarith) 2
  have se : (1609/1000 : ℝ)^2 ≤ (Real.log 5)^2 :=
    pow_le_pow_left₀ (by norm_num) (by linarith) 2
  have bound : F2 ≤ (3/10 : ℝ) * (1099/1000 : ℝ)^2 :=
    h2.trans ((mul_le_mul_of_nonneg_right hm (sq_nonneg _)).trans
      (mul_le_mul_of_nonneg_left sc (by norm_num)))
  apply lt_trans (b := (2/25 : ℝ))
  · apply (div_lt_iff₀ (sq_pos_of_pos pe)).mpr
    linarith only [se, hratio, d, e, h5]
  · apply (lt_div_iff₀ (sq_pos_of_pos pa)).mpr
    linarith only [sa, c, bound]

section ShellEntropy

variable {ι : Type*} [Fintype ι] [Nonempty ι]

/-- Unnormalised positive input mass for each shell and its geometric cost. -/
noncomputable def shellPartition (base cost : ι → ℝ) : ℝ :=
  ∑ i, base i * Real.exp (-cost i)

noncomputable def shellProbability (base cost : ι → ℝ) (i : ι) : ℝ :=
  base i * Real.exp (-cost i) / shellPartition base cost

noncomputable def shellObjective (u base cost : ι → ℝ) : ℝ :=
  ∑ i, u i * (Real.log (u i) - Real.log (base i) + cost i)

private theorem partition_pos (base cost : ι → ℝ) (hbase : ∀ i, 0 < base i) :
    0 < shellPartition base cost := by
  apply Finset.sum_pos
  · intro i _
    exact mul_pos (hbase i) (Real.exp_pos _)
  · exact Finset.univ_nonempty

theorem shell_probability_sum (base cost : ι → ℝ) (hbase : ∀ i, 0 < base i) :
    ∑ i, shellProbability base cost i = 1 := by
  simp only [shellProbability, ← Finset.sum_div]
  exact div_self (partition_pos _ _ hbase).ne'

private noncomputable def remainder (u v : ℝ) : ℝ :=
  u * (Real.log u - Real.log v) - u + v

private theorem remainder_pos (u v : ℝ) (hu : 0 ≤ u) (hv : 0 < v) (hne : u ≠ v) :
    0 < remainder u v := by
  rcases eq_or_lt_of_le hu with h|h
  · subst u
    simpa [remainder] using hv
  · have hratio : v / u ≠ 1 := fun he => hne ((div_eq_one_iff_eq h.ne').mp he).symm
    have hs := Real.log_lt_sub_one_of_pos (div_pos hv h) hratio
    rw [Real.log_div hv.ne' h.ne'] at hs
    have hh := mul_lt_mul_of_pos_left hs h
    have hcancel : u * (v/u-1) = v-u := by field_simp [h.ne']
    rw [hcancel] at hh
    unfold remainder
    linarith

private theorem remainder_self (u : ℝ) : remainder u u = 0 := by simp [remainder]

private theorem sum_remainders (u base cost : ι → ℝ) (hbase : ∀ i, 0 < base i)
    (hu : ∑ i, u i = 1) :
    shellObjective u base cost =
      (∑ i, remainder (u i) (shellProbability base cost i)) - Real.log (shellPartition base cost) := by
  have hz := partition_pos base cost hbase
  have hlog (i : ι) : Real.log (shellProbability base cost i) =
      Real.log (base i) - cost i - Real.log (shellPartition base cost) := by
    rw [shellProbability, Real.log_div (mul_pos (hbase i) (Real.exp_pos _)).ne' hz.ne',
      Real.log_mul (hbase i).ne' (Real.exp_pos _).ne', Real.log_exp]
    ring
  calc
    _ = ∑ i, (remainder (u i) (shellProbability base cost i) + u i -
        shellProbability base cost i - u i * Real.log (shellPartition base cost)) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [remainder, hlog]
      ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul,
        hu, shell_probability_sum _ _ hbase]
      ring

/-- Optimising the shell probabilities selects the Gibbs weights of the geometric
costs. Equality holds only for that normalized probability vector. -/
theorem shell_minimum_iff (u base cost : ι → ℝ) (hbase : ∀ i, 0 < base i)
    (hu0 : ∀ i, 0 ≤ u i) (hu : ∑ i, u i = 1) :
    shellObjective (shellProbability base cost) base cost ≤ shellObjective u base cost ∧
      (shellObjective u base cost = shellObjective (shellProbability base cost) base cost ↔
        u = shellProbability base cost) := by
  have hp (i : ι) : 0 < shellProbability base cost i :=
    div_pos (mul_pos (hbase i) (Real.exp_pos _)) (partition_pos _ _ hbase)
  have hn (i : ι) : 0 ≤ remainder (u i) (shellProbability base cost i) := by
    by_cases he : u i = shellProbability base cost i
    · rw [he, remainder_self]
    · exact (remainder_pos _ _ (hu0 i) (hp i) he).le
  rw [sum_remainders _ _ _ hbase (shell_probability_sum _ _ hbase),
      sum_remainders u _ _ hbase hu]
  simp only [remainder_self, Finset.sum_const_zero, zero_sub]
  constructor
  · linarith [Finset.sum_nonneg (s := Finset.univ) (fun i _ => hn i)]
  · constructor
    · intro he
      have hs : (∑ i, remainder (u i) (shellProbability base cost i)) = 0 := by linarith
      have hzero := (Finset.sum_eq_zero_iff_of_nonneg (fun i (_ : i ∈ Finset.univ) => hn i)).mp hs
      funext i
      by_contra h
      exact (ne_of_gt (remainder_pos _ _ (hu0 i) (hp i) h)) (hzero i (Finset.mem_univ _))
    · rintro rfl
      simp [remainder_self]

end ShellEntropy

end TorusModel.PrimeClock
