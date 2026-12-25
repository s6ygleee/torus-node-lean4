import Mathlib.Tactic
import PaperVerifier.TorusModel.MatterPropagatorWalk

namespace TorusModel

/-- Finite geometric-tail estimate used in a closed-walk truncation bound.
This is a finite numerical inequality; it makes no claim that a random
lattice action has a continuum limit. -/
theorem finite_geometric_tail_bound (r : Real) (hr0 : 0 <= r) (hr1 : r < 1)
    (N M : Nat) :
    Finset.sum (Finset.range M) (fun k => r ^ (N + 1 + k)) <= r ^ (N + 1) / (1 - r) := by
  have hden : 0 < 1 - r := by linarith
  have hgeom_eq : forall m : Nat,
      (1 - r) * Finset.sum (Finset.range m) (fun k => r ^ k) = 1 - r ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ, pow_succ]
      calc
        (1 - r) * (Finset.sum (Finset.range m) (fun k => r ^ k) + r ^ m)
            = (1 - r) * Finset.sum (Finset.range m) (fun k => r ^ k) + (1 - r) * r ^ m := by ring
        _ = (1 - r ^ m) + (1 - r) * r ^ m := by rw [ih]
        _ = 1 - r ^ (m + 1) := by rw [pow_succ]; ring
  have hgeom (m : Nat) :
      Finset.sum (Finset.range m) (fun k => r ^ k) <= 1 / (1 - r) := by
    have hpow : 0 <= r ^ m := pow_nonneg hr0 _
    have hprod : (1 - r) * Finset.sum (Finset.range m) (fun k => r ^ k) <= 1 := by
      rw [hgeom_eq m]
      linarith
    have hgeomMul : Finset.sum (Finset.range m) (fun k => r ^ k) * (1 - r) <= 1 := by
      simpa [mul_comm] using hprod
    calc
      Finset.sum (Finset.range m) (fun k => r ^ k) =
          (Finset.sum (Finset.range m) (fun k => r ^ k) * (1 - r)) / (1 - r) := by
        field_simp [ne_of_gt hden]
      _ <= 1 / (1 - r) :=
        div_le_div_of_nonneg_right hgeomMul (le_of_lt hden)
  have hsum :
      Finset.sum (Finset.range M) (fun k => r ^ (N + 1 + k)) =
        r ^ (N + 1) * Finset.sum (Finset.range M) (fun k => r ^ k) := by
    calc
      Finset.sum (Finset.range M) (fun k => r ^ (N + 1 + k)) =
          Finset.sum (Finset.range M) (fun k => r ^ (N + 1) * r ^ k) := by
        apply Finset.sum_congr rfl
        intro k hk
        rw [pow_add]
      _ = r ^ (N + 1) * Finset.sum (Finset.range M) (fun k => r ^ k) := by
        rw [Finset.mul_sum]
  calc
    Finset.sum (Finset.range M) (fun k => r ^ (N + 1 + k)) =
        r ^ (N + 1) * Finset.sum (Finset.range M) (fun k => r ^ k) := hsum
    _ <= r ^ (N + 1) * (1 / (1 - r)) :=
      mul_le_mul_of_nonneg_left (hgeom M) (pow_nonneg hr0 _)
    _ = r ^ (N + 1) / (1 - r) := by simp [div_eq_mul_inv]
end TorusModel

namespace TorusModel

/-- Finite truncations of the logarithmic geometric tail have an explicit
uniform remainder bound. This is a numerical estimate; it does not establish
convergence of a random-operator expansion. -/
theorem finite_log_geometric_tail_bound (r : Real) (hr0 : 0 <= r) (hr1 : r < 1)
    (N M : Nat) :
    Finset.sum (Finset.range M)
      (fun k => r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real))
      <= r ^ (N + 1) / ((N + 1 : Real) * (1 - r)) := by
  have hN : 0 < (N + 1 : Real) := by exact_mod_cast Nat.succ_pos N
  have hR : 0 < 1 - r := by linarith
  have hterm (k : Nat) :
      r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real)
        <= (1 / (N + 1 : Real)) * r ^ (N + 1 + k) := by
    have hden : 0 < ((N + 1 + k : Nat) : Real) := by
      positivity
    have hle : (N + 1 : Real) <= ((N + 1 + k : Nat) : Real) := by
      exact_mod_cast Nat.le_add_right (N + 1) k
    have hinv :
        1 / ((N + 1 + k : Nat) : Real) <= 1 / (N + 1 : Real) :=
      one_div_le_one_div_of_le hN hle
    calc
      r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real)
          = r ^ (N + 1 + k) *
              (1 / ((N + 1 + k : Nat) : Real)) := by
                rw [div_eq_mul_inv, one_div]
      _ <= r ^ (N + 1 + k) * (1 / (N + 1 : Real)) :=
        mul_le_mul_of_nonneg_left hinv (pow_nonneg hr0 _)
      _ = (1 / (N + 1 : Real)) * r ^ (N + 1 + k) := by ring
  calc
    Finset.sum (Finset.range M)
        (fun k => r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real))
        <= Finset.sum (Finset.range M)
          (fun k => (1 / (N + 1 : Real)) * r ^ (N + 1 + k)) := by
            apply Finset.sum_le_sum
            intro k hk
            exact hterm k
    _ = (1 / (N + 1 : Real)) *
        Finset.sum (Finset.range M) (fun k => r ^ (N + 1 + k)) := by
          rw [Finset.mul_sum]
    _ <= (1 / (N + 1 : Real)) *
        (r ^ (N + 1) / (1 - r)) := by
          apply mul_le_mul_of_nonneg_left
          · exact TorusModel.finite_geometric_tail_bound r hr0 hr1 N M
          · positivity
    _ = r ^ (N + 1) / ((N + 1 : Real) * (1 - r)) := by
          field_simp [ne_of_gt hN, ne_of_gt hR]

end TorusModel

namespace TorusModel

/-- The logarithm-weighted infinite geometric tail has an explicit bound.
This is the scalar series estimate used in the closed-walk cutoff; it does not
establish the spectral-radius bound for a random graph. -/
theorem log_geometric_tail_tsum_bound (r : Real) (hr0 : 0 <= r) (hr1 : r < 1)
    (N : Nat) :
    (tsum fun k : Nat => r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real))
      <= r ^ (N + 1) / ((N + 1 : Real) * (1 - r)) := by
  have hN : 0 < (N + 1 : Real) := by exact_mod_cast Nat.succ_pos N
  have hgeom : Summable (fun k : Nat => r ^ k) :=
    (hasSum_geometric_of_lt_one hr0 hr1).summable
  have hshift : Summable (fun k : Nat => r ^ (N + 1 + k)) := by
    simpa only [pow_add] using (hgeom.mul_left (r ^ (N + 1)))
  have hGeomEq :
      (tsum fun k : Nat => r ^ (N + 1 + k)) =
        r ^ (N + 1) / (1 - r) := by
    simpa [Nat.add_comm] using
      TorusModel.geometric_walk_tail r (N + 1) hr0 hr1
  have hscaled : Summable (fun k : Nat => (1 / (N + 1 : Real)) * r ^ (N + 1 + k)) :=
    hshift.mul_left (1 / (N + 1 : Real))
  have hterm (k : Nat) :
      r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real)
        <= (1 / (N + 1 : Real)) * r ^ (N + 1 + k) := by
    have hle : (N + 1 : Real) <= ((N + 1 + k : Nat) : Real) := by
      exact_mod_cast Nat.le_add_right (N + 1) k
    have hinv :
        1 / ((N + 1 + k : Nat) : Real) <= 1 / (N + 1 : Real) :=
      one_div_le_one_div_of_le hN hle
    calc
      r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real)
          = r ^ (N + 1 + k) * (1 / ((N + 1 + k : Nat) : Real)) := by
            rw [div_eq_mul_inv, one_div]
      _ <= r ^ (N + 1 + k) * (1 / (N + 1 : Real)) :=
        mul_le_mul_of_nonneg_left hinv (pow_nonneg hr0 _)
      _ = (1 / (N + 1 : Real)) * r ^ (N + 1 + k) := by ring
  have hsum : Summable (fun k : Nat => r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real)) :=
    Summable.of_nonneg_of_le
      (fun k => div_nonneg (pow_nonneg hr0 _) (by positivity))
      hterm hscaled
  have hsum_le := hsum.tsum_le_tsum hterm hscaled
  calc
    (tsum fun k : Nat => r ^ (N + 1 + k) / ((N + 1 + k : Nat) : Real))
        <= tsum fun k : Nat => (1 / (N + 1 : Real)) * r ^ (N + 1 + k) := hsum_le
    _ = (1 / (N + 1 : Real)) * (tsum fun k : Nat => r ^ (N + 1 + k)) := by
      rw [tsum_mul_left]
    _ = r ^ (N + 1) / ((N + 1 : Real) * (1 - r)) := by
      rw [hGeomEq]
      field_simp [ne_of_gt hN, ne_of_lt hr1]

end TorusModel
