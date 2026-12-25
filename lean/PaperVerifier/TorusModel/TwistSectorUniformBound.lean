import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

namespace TorusModel

/-! A finite algebraic core of the twist-sector estimate. The theorem
transfers blockwise bounds through bijective sector-dependent relabellings.
It does not prove the polymer expansion or the RG hypothesis. -/

theorem twist_sector_uniform_bound_of_local_relabelling
    {Sector Polymer Block Config : Type*}
    [Fintype Block] [DecidableEq Block]
    (epsilon : ℝ)
    (blocks : Polymer → Finset Block)
    (localSize : Polymer → Block → ℕ)
    (polymerSize : Polymer → ℕ)
    (hsize : ∀ p, (blocks p).sum (localSize p) = polymerSize p)
    (base : Polymer → Block → Config → ℝ)
    (sector : Sector → Polymer → Block → Config → ℝ)
    (activity : Sector → Polymer → Config → ℝ)
    (hbase : ∀ p b x,
      0 ≤ base p b x ∧ base p b x ≤ epsilon ^ localSize p b)
    (hrelabel : ∀ k p b x, ∃ e : Config ≃ Config,
      sector k p b x = base p b (e x))
    (hactivity : ∀ k p x,
      |activity k p x| ≤ (blocks p).prod (fun b => sector k p b x)) :
    ∀ k p x, |activity k p x| ≤ epsilon ^ polymerSize p := by
  intro k p x
  have hlocal_nonneg : ∀ b ∈ blocks p, 0 ≤ sector k p b x := by
    intro b hb
    obtain ⟨e, he⟩ := hrelabel k p b x
    rw [he]
    exact (hbase p b (e x)).1
  have hlocal_upper : ∀ b ∈ blocks p,
      sector k p b x ≤ epsilon ^ localSize p b := by
    intro b hb
    obtain ⟨e, he⟩ := hrelabel k p b x
    rw [he]
    exact (hbase p b (e x)).2
  calc
    |activity k p x| ≤ (blocks p).prod (fun b => sector k p b x) := hactivity k p x
    _ ≤ (blocks p).prod (fun b => epsilon ^ localSize p b) :=
      Finset.prod_le_prod₀ hlocal_nonneg hlocal_upper
    _ = epsilon ^ polymerSize p := by
      rw [← hsize p, Finset.prod_pow_eq_pow_sum]

end TorusModel
