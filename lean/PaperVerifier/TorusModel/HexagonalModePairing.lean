import Mathlib.Data.Fintype.Card

namespace TorusModel

/-- A finite nonzero-mode spectrum with a chirality-reversing involution. -/
structure ChiralModePairing (Mode : Type*) [Fintype Mode] where
  pair : Mode ≃ Mode
  pair_involutive : ∀ x, pair (pair x) = x
  chirality : Mode → Bool
  chirality_flips : ∀ x, chirality (pair x) = !(chirality x)
  nonzero : Mode → Bool
  nonzero_preserved : ∀ x, nonzero (pair x) = nonzero x

namespace ChiralModePairing

variable {Mode : Type*} [Fintype Mode] (S : ChiralModePairing Mode)

def positiveNonzero := {x : Mode // S.nonzero x = true ∧ S.chirality x = true}
def negativeNonzero := {x : Mode // S.nonzero x = true ∧ S.chirality x = false}

/-- The involution bijects positive nonzero modes with negative nonzero modes. -/
def positiveEquivNegative : S.positiveNonzero ≃ S.negativeNonzero := by
  exact
    { toFun := fun x =>
        ⟨S.pair x.val,
          ⟨by rw [S.nonzero_preserved x.val]; exact x.property.1,
           by rw [S.chirality_flips x.val, x.property.2]; rfl⟩⟩
      invFun := fun x =>
        ⟨S.pair x.val,
          ⟨by rw [S.nonzero_preserved x.val]; exact x.property.1,
           by rw [S.chirality_flips x.val, x.property.2]; rfl⟩⟩
      left_inv := by
        intro x
        apply Subtype.ext
        exact S.pair_involutive x.val
      right_inv := by
        intro x
        apply Subtype.ext
        exact S.pair_involutive x.val }

/-- In a finite spectrum paired by a chirality-reversing involution,
the positive- and negative-chirality nonzero mode counts agree. -/
theorem positive_nonzero_card_eq_negative_nonzero_card
    (S : ChiralModePairing Mode)
    [Fintype S.positiveNonzero] [Fintype S.negativeNonzero] :
    Fintype.card S.positiveNonzero = Fintype.card S.negativeNonzero :=
  Fintype.card_congr (positiveEquivNegative S)

end ChiralModePairing
end TorusModel
