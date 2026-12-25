import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace TorusModel.FiniteMomentNonidentifiability

def configurationA : Fin 2 → ℝ := fun i => if i = 0 then 0 else 2
def configurationB : Fin 2 → ℝ := fun _ => 1
def firstMoment (x : Fin 2 → ℝ) : ℝ := x 0 + x 1
def secondMoment (x : Fin 2 → ℝ) : ℝ := (x 0) ^ 2 + (x 1) ^ 2

theorem configurations_have_same_first_moment :
    firstMoment configurationA = firstMoment configurationB := by
  norm_num [firstMoment, configurationA, configurationB]

theorem configurations_have_different_second_moments :
    secondMoment configurationA ≠ secondMoment configurationB := by
  norm_num [secondMoment, configurationA, configurationB]

/-- A finite algebraic example: the second moment is not a function of the
first moment on the full two-site configuration space. This is not a
probability statement about the Poisson source. -/
theorem second_moment_not_function_of_first
    (f : ℝ → ℝ)
    (h : ∀ x : Fin 2 → ℝ, f (firstMoment x) = secondMoment x) :
    False := by
  apply configurations_have_different_second_moments
  calc
    secondMoment configurationA = f (firstMoment configurationA) :=
      (h configurationA).symm
    _ = f (firstMoment configurationB) :=
      congrArg f configurations_have_same_first_moment
    _ = secondMoment configurationB := h configurationB

end TorusModel.FiniteMomentNonidentifiability