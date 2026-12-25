/-
  Finite witness-value core for the minimal-completion proposition.

  The manuscript's full completion spaces and observables are model-specific
  and remain external.  This file formalizes the five explicit finite
  distinctions listed in the proof: measure, reflection, history, mixed
  covariance rank, and chiral completion.
-/
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic

namespace TorusModel

inductive MinimalCompletionComponent
  | measure
  | reflection
  | history
  | covariance
  | chiral
  deriving DecidableEq

instance : Fintype MinimalCompletionComponent where
  elems := {.measure, .reflection, .history, .covariance, .chiral}
  complete := fun x => by cases x <;> simp

def minimalCompletionWitnessValue : MinimalCompletionComponent → Fin 2 → ℤ
  | .measure, i => if i = 0 then 0 else 1
  | .reflection, i => if i = 0 then 1 else -1
  | .history, i => if i = 0 then 0 else 1
  | .covariance, i => if i = 0 then 0 else 10
  | .chiral, i => if i = 0 then 0 else 1

theorem minimalCompletionWitness_separates
    (c : MinimalCompletionComponent) :
    minimalCompletionWitnessValue c 0 ≠
      minimalCompletionWitnessValue c 1 := by
  cases c <;> norm_num [minimalCompletionWitnessValue]

/-- The five witness values, collected as a vector, are injective on choices:
different completion choices give different witness vectors. This is
the componentwise non-identifiability statement. -/
def completionWitnessVector (choice : MinimalCompletionComponent → Fin 2) :
    MinimalCompletionComponent → ℤ :=
  fun c => minimalCompletionWitnessValue c (choice c)

theorem completionWitnessVector_injective :
    Function.Injective completionWitnessVector := by
  intro f g hfg
  funext c
  by_contra hne
  have heq : minimalCompletionWitnessValue c (f c) = minimalCompletionWitnessValue c (g c) :=
    congr_fun hfg c
  have hsep := minimalCompletionWitness_separates c
  have hfc : f c = 0 ∨ f c = 1 := by omega
  have hgc : g c = 0 ∨ g c = 1 := by omega
  rcases hfc with hf0 | hf1 <;> rcases hgc with hg0 | hg1
  · exact hne (hf0.trans hg0.symm)
  · rw [hf0, hg1] at heq; exact hsep heq
  · rw [hf1, hg0] at heq; exact hsep heq.symm
  · exact hne (hf1.trans hg1.symm)

/-- The number of distinguishable completion packages is at least 2^5 = 32. -/
theorem completion_distinguishable_count :
    Fintype.card (MinimalCompletionComponent → Fin 2) = 32 := by
  native_decide

end TorusModel
