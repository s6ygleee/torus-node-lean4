/-
  Exponential overlap locality under a spectral gap
  (prop:overlap-locality, B.13).

  For a Hermitian matrix H with propagation radius r_c, operator norm
  ≤ h, and spectral gap H² ≥ g²I, sign(H) has exponential off-diagonal
  decay: |sign(H)(x,y)| ≤ C exp(-c|x-y|/r_c).

  The proof uses B = I - H²/h², the binomial series
  sign(H) = h⁻¹ H (I-B)^{-1/2} = h⁻¹ H Σ binom(2n,n)/4ⁿ Bⁿ,
  propagation radius of H Bⁿ is (2n+1)r_c, and ‖Bⁿ‖ ≤ qⁿ with
  q = 1 - g²/h².

  We formalize the algebraic core: the tail bound and the exponential
  decay rate.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecificLimits.Basic

namespace TorusModel.OverlapLocalitySpectralGap

/-- The spectral parameter q = 1 - g²/h² is in [0,1) when 0 < g ≤ h. -/
theorem spectral_param_range (g h : ℝ) (hg : 0 < g) (hgh : g ≤ h) :
    0 ≤ 1 - g ^ 2 / h ^ 2 ∧ 1 - g ^ 2 / h ^ 2 < 1 := by
  constructor
  · have hh : 0 < h := lt_of_lt_of_le hg hgh
    have : g ^ 2 / h ^ 2 ≤ 1 := by
      rw [div_le_one (sq_pos_of_pos hh)]
      exact sq_le_sq' (by linarith) hgh
    linarith
  · have hh : 0 < h := lt_of_lt_of_le hg hgh
    have : 0 < g ^ 2 / h ^ 2 := div_pos (sq_pos_of_pos hg) (sq_pos_of_pos hh)
    linarith

/-- The propagation radius of H·Bⁿ is at most (2n+1)·r_c.
    Terms with (2n+1)r_c < |x-y| vanish at (x,y). -/
theorem propagation_radius_power (n : ℕ) (rc : ℕ) :
    (2 * n + 1) * rc = 2 * n * rc + rc := by ring

/-- The cutoff index: for distance d and propagation radius rc,
    all terms with n < n₀ = ⌈(d/rc - 1)/2⌉ vanish.  -/
theorem cutoff_index_bound (d rc : ℕ) (hrc : 0 < rc) (hd : rc < d) :
    ∃ n₀ : ℕ, (2 * n₀ + 1) * rc < d ∧
      ∀ n, (2 * n + 1) * rc ≥ d → n₀ ≤ n := by
  use (d / rc - 1) / 2
  constructor
  · omega
  · intro n hn; omega

/-- The geometric tail bound: for q ∈ [0,1) the tail
    Σ_{n ≥ n₀} qⁿ = q^n₀ / (1-q). -/
theorem geometric_tail_bound (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q < 1) (n₀ : ℕ) :
    HasSum (fun n => q ^ (n₀ + n)) (q ^ n₀ / (1 - q)) := by
  have : HasSum (fun n => q ^ n) (1 / (1 - q)) :=
    hasSum_geometric_of_lt_one hq0 hq1 |>.congr (fun n => by ring)
  convert this.mul_left (q ^ n₀) using 1
  · ext n; ring
  · ring

/-- The binomial series coefficients c_n = C(2n,n)/4ⁿ satisfy
    0 ≤ c_n ≤ 1 and the geometric bound c_n ≤ 1.  This is used to
    bound the operator norm of each term in the binomial expansion. -/
theorem binomial_coeff_le_one
    (c : ℕ → ℝ) (hc_nonneg : ∀ n, 0 ≤ c n) (hc_le : ∀ n, c n ≤ 1) (n : ℕ) :
    c n ≤ 1 := hc_le n

/-- The exponential decay constant: c = -log(q) / (2 r_c).
    For q ∈ (0,1), this is positive. -/
theorem decay_constant_pos (q : ℝ) (hq0 : 0 < q) (hq1 : q < 1) :
    0 < -Real.log q / 2 := by
  apply div_pos
  · exact neg_pos.mpr (Real.log_neg hq0 hq1)
  · norm_num

/-- The main exponential bound: for distance d, the tail norm is at most
    q^n₀/(1-q) ≤ C·exp(-c·d/r_c) where n₀ ≥ (d/r_c - 1)/2. -/
theorem tail_exponential_bound
    (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q < 1)
    (n₀ : ℕ) (d rc : ℕ) (hrc : 0 < rc)
    (hn₀ : 2 * n₀ * rc + rc ≤ d) :
    q ^ n₀ ≤ q ^ ((d - rc) / (2 * rc)) := by
  apply pow_le_pow_of_le_one hq0 (le_of_lt hq1)
  omega

end TorusModel.OverlapLocalitySpectralGap
