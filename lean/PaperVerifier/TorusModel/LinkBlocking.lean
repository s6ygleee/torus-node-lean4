/-
  Same-source ordered-product link blocking.

  The block of two consecutive links is their ordered product.  In any group,
  and in particular in the unitary group, the rule is closed, associative and
  covariant under local frame changes, and the blocked law is the push-forward
  of the same source law under the composite map.  The numerical comparison
  with endpoint-only repolarisation is a computation record, not part of this
  file.
-/
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import Mathlib.MeasureTheory.Measure.Map

namespace TorusModel

/-- The block of two consecutive links `U₁₀` (from 0 to 1) and `U₂₁` (from 1 to 2). -/
def linkBlock {G : Type*} [Mul G] (U₂₁ U₁₀ : G) : G := U₂₁ * U₁₀

/-- Covariance: under `U_yx ↦ h_y⁻¹ U_yx h_x` the intermediate frame cancels. -/
theorem linkBlock_covariant {G : Type*} [Group G] (h₀ h₁ h₂ U₂₁ U₁₀ : G) :
    linkBlock (h₂⁻¹ * U₂₁ * h₁) (h₁⁻¹ * U₁₀ * h₀) = h₂⁻¹ * linkBlock U₂₁ U₁₀ * h₀ := by
  simp only [linkBlock, mul_assoc, mul_inv_cancel_left]

/-- Associativity of blocking three consecutive links. -/
theorem linkBlock_assoc {G : Type*} [Semigroup G] (U₃₂ U₂₁ U₁₀ : G) :
    linkBlock (linkBlock U₃₂ U₂₁) U₁₀ = linkBlock U₃₂ (linkBlock U₂₁ U₁₀) :=
  mul_assoc U₃₂ U₂₁ U₁₀

/-- Unitarity: the block of two unitary links is unitary. -/
theorem linkBlock_unitary {n : Type*} [Fintype n] [DecidableEq n]
    (U₂₁ U₁₀ : Matrix n n ℂ)
    (h₂₁ : U₂₁ ∈ Matrix.unitaryGroup n ℂ) (h₁₀ : U₁₀ ∈ Matrix.unitaryGroup n ℂ) :
    linkBlock U₂₁ U₁₀ ∈ Matrix.unitaryGroup n ℂ :=
  Submonoid.mul_mem _ h₂₁ h₁₀

/-- The blocked law is the push-forward of the same source law: no independent
    link measure is introduced. -/
theorem linkBlock_law {Ω L B : Type*} [MeasurableSpace Ω] [MeasurableSpace L]
    [MeasurableSpace B] (μ : MeasureTheory.Measure Ω) (linkMap : Ω → L) (block : L → B)
    (hlink : Measurable linkMap) (hblock : Measurable block) :
    MeasureTheory.Measure.map block (MeasureTheory.Measure.map linkMap μ) =
      MeasureTheory.Measure.map (block ∘ linkMap) μ :=
  MeasureTheory.Measure.map_map hblock hlink

/-- Insert a central twist into one factor of an ordered finite link path.
The product changes by the same central element, independently of the
position of the crossed link. This is the finite algebraic step in moving a
central twist stack through a block; it says nothing by itself about Haar
integrals or partition functions. -/
def twistOne {G : Type*} [Monoid G] (z : G) : Nat → List G → List G
  | _, [] => []
  | 0, x :: xs => (z * x) :: xs
  | n + 1, x :: xs => x :: twistOne z n xs

/-- A central factor inserted once in an ordered path product factors out. -/
theorem twistOne_prod {G : Type*} [Group G] (z : G)
    (hz : ∀ x : G, x * z = z * x) (xs : List G) :
    ∀ i, i < xs.length → (twistOne z i xs).prod = z * xs.prod := by
  induction xs with
  | nil =>
      intro i hi
      simp at hi
  | cons x xs ih =>
      intro i hi
      cases i with
      | zero =>
          simp only [twistOne, List.prod_cons]
          exact mul_assoc z x xs.prod
      | succ i =>
          have hi' : i < xs.length := Nat.lt_of_succ_lt_succ hi
          simp only [twistOne, List.prod_cons]
          rw [ih i hi']
          calc
            x * (z * xs.prod) = (x * z) * xs.prod := by rw [← mul_assoc]
            _ = (z * x) * xs.prod := by rw [hz x]
            _ = z * (x * xs.prod) := by rw [mul_assoc]

/-- Repeating the insertion at one path position multiplies the ordered
product by the corresponding power of the central element. -/
def twistN {G : Type*} [Monoid G] (z : G) : Nat → Nat → List G → List G
  | 0, _, xs => xs
  | k + 1, i, xs => twistOne z i (twistN z k i xs)

theorem twistOne_length {G : Type*} [Monoid G] (z : G) (xs : List G) :
    ∀ i, (twistOne z i xs).length = xs.length := by
  induction xs with
  | nil =>
      intro i
      cases i <;> rfl
  | cons x xs ih =>
      intro i
      cases i with
      | zero => rfl
      | succ i =>
          simp only [twistOne, List.length_cons]
          rw [ih i]

theorem twistN_length {G : Type*} [Monoid G] (z : G) (k i : Nat) (xs : List G) :
    (twistN z k i xs).length = xs.length := by
  induction k with
  | zero => rfl
  | succ k ih =>
      change (twistOne z i (twistN z k i xs)).length = xs.length
      rw [twistOne_length, ih]

theorem twistN_prod {G : Type*} [Group G] (z : G)
    (hz : ∀ x : G, x * z = z * x) (k i : Nat) (xs : List G)
    (hi : i < xs.length) :
    (twistN z k i xs).prod = z ^ k * xs.prod := by
  induction k with
  | zero =>
      simp [twistN]
  | succ k ih =>
      change (twistOne z i (twistN z k i xs)).prod = z ^ (k + 1) * xs.prod
      have hi' : i < (twistN z k i xs).length := by
        rw [twistN_length]
        exact hi
      rw [twistOne_prod z hz (twistN z k i xs) i hi', ih]
      calc
        z * (z ^ k * xs.prod) = (z * z ^ k) * xs.prod := by rw [mul_assoc]
        _ = z ^ (k + 1) * xs.prod := by rw [← pow_succ']

end TorusModel
namespace TorusModel

/-- A measurable event for blocked links has the probability of its source
    preimage. This push-forward identity does not assert twist invariance. -/
theorem linkBlock_event_probability {Ω L B : Type*}
    [MeasurableSpace Ω] [MeasurableSpace L] [MeasurableSpace B]
    (μ : MeasureTheory.Measure Ω) (linkMap : Ω → L) (block : L → B)
    (hlink : Measurable linkMap) (hblock : Measurable block)
    (s : Set B) (hs : MeasurableSet s) :
    (MeasureTheory.Measure.map block (MeasureTheory.Measure.map linkMap μ)) s =
      μ ((block ∘ linkMap) ⁻¹' s) := by
  rw [linkBlock_law μ linkMap block hlink hblock]
  exact MeasureTheory.Measure.map_apply (hblock.comp hlink) hs

end TorusModel
