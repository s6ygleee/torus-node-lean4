/-
  Exact twist-flow invariance (lem:twist-flow, XVII.2).

  The twist relabelling is a bijection on configurations that preserves
  Haar-integrated polymer activities.  It maps twisted weight to untwisted
  weight evaluated at the relabelled configuration, so the partition-function
  ratio is invariant under the coarse change of variables.

  The file proves two algebraic facts:
  1. A bijective change of variables preserves the Finset.sum of a real
     function (the partition sum).
  2. Under a block-local relabelling that maps twisted activities to
     untwisted ones, the full partition sums satisfy Z[k] = Z[0] ∘ equiv.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Logic.Equiv.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi

namespace TorusModel

/-! ### Partition-sum invariance under bijective relabelling -/

theorem partition_sum_equiv {Config : Type*} [Fintype Config] [DecidableEq Config]
    (f : Config → ℝ) (e : Config ≃ Config) :
    Finset.univ.sum f = Finset.univ.sum (f ∘ e) := by
  exact (Finset.sum_equiv e (fun _ => by simp) (fun _ _ => rfl)).symm

/-! ### Twist-flow exactness: relabelling twisted to untwisted -/

theorem twist_flow_exact_relabelling
    {Sector Block Config : Type*}
    [Fintype Config] [DecidableEq Config]
    [Fintype Block] [DecidableEq Block]
    (weight : Sector → (Block → Config) → ℝ)
    (k₀ : Sector)
    (relabel : Sector → Block → Config ≃ Config)
    (hrelabel : ∀ k φ,
      weight k φ = weight k₀ (fun b => relabel k b (φ b))) :
    ∀ k, Finset.univ.sum (weight k) = Finset.univ.sum (weight k₀) := by
  intro k
  conv_lhs => rw [show weight k = fun φ => weight k₀ (fun b => relabel k b (φ b))
    from funext (hrelabel k)]
  let E : (Block → Config) ≃ (Block → Config) :=
    Equiv.piCongrRight (relabel k)
  exact Finset.sum_equiv E (fun _ => by simp) (fun _ _ => rfl)

/-! ### Partition-function ratio invariance -/

theorem twist_flow_ratio_invariant
    {Sector Block Config : Type*}
    [Fintype Config] [DecidableEq Config]
    [Fintype Block] [DecidableEq Block]
    (weight : Sector → (Block → Config) → ℝ)
    (k₀ : Sector)
    (relabel : Sector → Block → Config ≃ Config)
    (hrelabel : ∀ k φ,
      weight k φ = weight k₀ (fun b => relabel k b (φ b)))
    (hpos : 0 < Finset.univ.sum (weight k₀)) :
    ∀ k, Finset.univ.sum (weight k) / Finset.univ.sum (weight k₀) = 1 := by
  intro k
  rw [twist_flow_exact_relabelling weight k₀ relabel hrelabel k]
  exact div_self (ne_of_gt hpos)

/-! ### Stack movement: the relabelling moves the twist insertion point -/

theorem twist_stack_movement
    {Sector Block HyperplanePos Config : Type*}
    [Fintype Config] [DecidableEq Config]
    [Fintype Block] [DecidableEq Block]
    (twisted_weight : Sector → HyperplanePos → (Block → Config) → ℝ)
    (move : HyperplanePos → Block → Config ≃ Config)
    (p₁ p₂ : HyperplanePos)
    (hmove : ∀ k φ,
      twisted_weight k p₁ φ =
        twisted_weight k p₂ (fun b => move p₁ b (φ b))) :
    ∀ k, Finset.univ.sum (twisted_weight k p₁) =
      Finset.univ.sum (twisted_weight k p₂) := by
  intro k
  conv_lhs => rw [show twisted_weight k p₁ = fun φ =>
    twisted_weight k p₂ (fun b => move p₁ b (φ b)) from funext (hmove k)]
  exact Finset.sum_equiv (Equiv.piCongrRight (move p₁))
    (fun _ => by simp) (fun _ _ => rfl)

end TorusModel
