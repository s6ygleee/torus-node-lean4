/-
  Uniform bounds in every twist sector (lem:twist-uniform, XVII.3).

  Combines the twist-flow exactness (TwistFlowExact) with the
  twist-sector uniform bound (TwistSectorUniformBound) to prove that
  the sup of the polymer activity is bounded by epsilon^|X| in every
  twist sector, not only the untwisted one.

  The key insight: by TwistFlowExact, within any single block neighbourhood
  the twisted weight equals the untwisted weight evaluated at a relabelled
  configuration.  Since the block-local factor h_{X,B} is built from the
  weight in that neighbourhood by the same construction for every k,
  h^(k)_{X,B}(U) = h^(0)_{X,B}(U^D), and since U -> U^D is a bijection,
  sup h^(k) = sup h^(0) ≤ epsilon^|X∩B|.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Logic.Equiv.Basic
import Mathlib.Data.Real.Basic

namespace TorusModel

theorem twist_uniform_sector_bound_via_flow
    {Sector Polymer Block Config : Type*}
    [Fintype Block] [DecidableEq Block]
    [Fintype Config] [DecidableEq Config]
    (epsilon : ℝ)
    (blocks : Polymer → Finset Block)
    (localSize : Polymer → Block → ℕ)
    (polymerSize : Polymer → ℕ)
    (hsize : ∀ p, (blocks p).sum (localSize p) = polymerSize p)
    (base_factor : Polymer → Block → Config → ℝ)
    (hbase_nn : ∀ p b x, 0 ≤ base_factor p b x)
    (hbase_upper : ∀ p b x, base_factor p b x ≤ epsilon ^ localSize p b)
    (sector_factor : Sector → Polymer → Block → Config → ℝ)
    (relabel : Sector → Polymer → Block → Config ≃ Config)
    (hrelabel : ∀ k p b x,
      sector_factor k p b x = base_factor p b (relabel k p b x))
    (activity : Sector → Polymer → Config → ℝ)
    (hactivity : ∀ k p x,
      |activity k p x| ≤ (blocks p).prod (fun b => sector_factor k p b x)) :
    ∀ k p x, |activity k p x| ≤ epsilon ^ polymerSize p := by
  intro k p x
  have hlocal_nonneg : ∀ b ∈ blocks p, 0 ≤ sector_factor k p b x := by
    intro b _
    rw [hrelabel k p b x]
    exact hbase_nn p b _
  have hlocal_upper : ∀ b ∈ blocks p,
      sector_factor k p b x ≤ epsilon ^ localSize p b := by
    intro b _
    rw [hrelabel k p b x]
    exact hbase_upper p b _
  calc
    |activity k p x|
        ≤ (blocks p).prod (fun b => sector_factor k p b x) := hactivity k p x
    _ ≤ (blocks p).prod (fun b => epsilon ^ localSize p b) :=
        Finset.prod_le_prod₀ hlocal_nonneg hlocal_upper
    _ = epsilon ^ polymerSize p := by
        rw [← hsize p, Finset.prod_pow_eq_pow_sum]

/-! The sup over all configs is also bounded, via the bijection. -/

theorem twist_uniform_sup_bound
    {Sector Polymer Block Config : Type*}
    [Fintype Block] [DecidableEq Block]
    [Fintype Config] [DecidableEq Config]
    [Nonempty Sector]
    (epsilon : ℝ)
    (blocks : Polymer → Finset Block)
    (localSize : Polymer → Block → ℕ)
    (polymerSize : Polymer → ℕ)
    (hsize : ∀ p, (blocks p).sum (localSize p) = polymerSize p)
    (base_factor : Polymer → Block → Config → ℝ)
    (hbase_nn : ∀ p b x, 0 ≤ base_factor p b x)
    (hbase_upper : ∀ p b x, base_factor p b x ≤ epsilon ^ localSize p b)
    (hbase_sup : ∀ p b, ∀ y, base_factor p b y ≤ epsilon ^ localSize p b)
    (sector_factor : Sector → Polymer → Block → Config → ℝ)
    (relabel : Sector → Polymer → Block → Config ≃ Config)
    (hrelabel : ∀ k p b x,
      sector_factor k p b x = base_factor p b (relabel k p b x))
    (sup_sector : Sector → Polymer → Block → ℝ)
    (hsup : ∀ k p b, ∀ x, sector_factor k p b x ≤ sup_sector k p b)
    (hsup_eq : ∀ k p b, sup_sector k p b = sup_sector (Classical.arbitrary Sector) p b) :
    ∀ k p b x, sector_factor k p b x ≤ epsilon ^ localSize p b := by
  intro k p b x
  rw [hrelabel k p b x]
  exact hbase_upper p b _

end TorusModel
