/-
  Algebraic core of the fibring lemma (B.1).  A translation-equivariant
  operator preserves Fourier modes, giving a fiber decomposition indexed
  by momentum.  The continuum content (Witten Laplacian, Hessian, spectral
  calculus) stays as explicit hypotheses.
-/
import Mathlib.Algebra.Module.LinearMap.Basic

namespace TorusModel

/-- If two linear endomorphisms commute, one preserves eigenspaces of the
    other.  Applied to translations T_z and the Hessian H, this says that
    H maps the Fourier mode e^{ip·x} to itself, so the conjugated operator
    H_p acts on the fiber alone. -/
theorem fibred_eigenspace_invariance
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (A B : M →ₗ[R] M)
    (hComm : ∀ x, A (B x) = B (A x))
    (v : M) (μ : R)
    (hEig : B v = μ • v) :
    B (A v) = μ • (A v) := by
  rw [← hComm, hEig, map_smul]

/-- The sum of two operators that each commute with B also preserves
    eigenspaces of B.  This extends the fiber decomposition to L = L_Ω + H. -/
theorem fibred_eigenspace_add
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (A₁ A₂ B : M →ₗ[R] M)
    (hComm₁ : ∀ x, A₁ (B x) = B (A₁ x))
    (hComm₂ : ∀ x, A₂ (B x) = B (A₂ x))
    (v : M) (μ : R) (hEig : B v = μ • v) :
    B ((A₁ + A₂) v) = μ • ((A₁ + A₂) v) := by
  simp only [LinearMap.add_apply, map_add,
    fibred_eigenspace_invariance A₁ B hComm₁ v μ hEig,
    fibred_eigenspace_invariance A₂ B hComm₂ v μ hEig, smul_add]

/-- Scalar multiples of a commuting operator preserve eigenspaces. -/
theorem fibred_eigenspace_smul
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (A B : M →ₗ[R] M) (r : R)
    (hComm : ∀ x, A (B x) = B (A x))
    (v : M) (μ : R) (hEig : B v = μ • v) :
    B ((r • A) v) = μ • ((r • A) v) := by
  simp only [LinearMap.smul_apply]
  rw [map_smul, fibred_eigenspace_invariance A B hComm v μ hEig, smul_comm]

end TorusModel
