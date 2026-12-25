/-
  Finite algebraic core of the joint history--clock blocking map.

  The group coordinate is accumulated in chronological order, so the newest
  history element multiplies on the left. This file proves only the algebraic
  product and concatenation identities. It does not formalise the probability
  push-forward, the reachable-support counts at word lengths two and three, or
  the transportation-polytope calculation in the paper.
-/
import PaperVerifier.TorusModel.ModelDefinitions

namespace TorusModel.JointHistoryClock

variable {G A : Type*} [Group G] [AddCommGroup A]

/-- Ordered composition of an accumulated history and an additive clock. -/
def orderedProduct (x y : G × A) : G × A :=
  (y.1 * x.1, x.2 + y.2)

theorem orderedProduct_assoc (x y z : G × A) :
    orderedProduct x (orderedProduct y z) =
      orderedProduct (orderedProduct x y) z := by
  ext <;> simp [orderedProduct, mul_assoc, add_assoc]

theorem orderedProduct_left_identity (x : G × A) :
    orderedProduct (1, 0) x = x := by
  ext <;> simp [orderedProduct]

theorem orderedProduct_right_identity (x : G × A) :
    orderedProduct x (1, 0) = x := by
  ext <;> simp [orderedProduct]

/-- Chronological word blocking: the last group element acts first on the left. -/
def block : List (G × A) → G × A
  | [] => (1, 0)
  | x :: xs => orderedProduct x (block xs)

/-- Blocking a concatenated word is ordered composition of the two blocks. -/
theorem block_append (u v : List (G × A)) :
    block (u ++ v) = orderedProduct (block u) (block v) := by
  induction u with
  | nil => simp [block, orderedProduct_left_identity]
  | cons x xs ih =>
      simp only [List.cons_append, block]
      rw [ih, orderedProduct_assoc]

end TorusModel.JointHistoryClock
