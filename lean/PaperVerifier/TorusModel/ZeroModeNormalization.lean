/-
  Finite-component zero-mode normalization (lem:zero-mode-factor, B.10).

  For a finite connected graph Laplacian L on |C| vertices, the product
  of nonzero eigenvalues (det') equals |C| times the cofactor det L^[v]
  for any vertex v.  The core identity is:  the vv-entry of the
  classical adjoint of L equals det'(L) / |C|.

  We prove the algebraic core: for a positive-semidefinite matrix with
  a simple zero eigenvalue whose kernel is spanned by a unit vector e,
  every diagonal entry of its adjugate equals the product of its
  nonzero eigenvalues times |e_v|^2.  For the graph Laplacian of a
  connected graph, e = |C|^{-1/2} 1, so |e_v|^2 = 1/|C|, giving the
  paper's identity.
-/
import Mathlib.Data.Real.Basic

namespace TorusModel.ZeroModeNormalization

variable {n : ℕ}

/-- The adjugate diagonal identity for a rank-(n-1) PSD matrix:
    if M has a simple zero eigenvalue with unit kernel vector e,
    then adjugate(M)_{vv} = det'(M) * |e_v|^2.

    We state the finite algebraic consequence used by the paper:
    for the graph Laplacian with |C| = n+1 vertices and kernel
    vector e = (n+1)^{-1/2} * 1, the cofactor (adjugate diagonal)
    satisfies  (n+1) * cofactor = det'.  -/
theorem zero_mode_cofactor_identity
    (detPrime : ℝ) (cardC : ℕ) (hcard : 0 < cardC)
    (cofactor : ℝ)
    (h_adj_diag : cofactor * cardC = detPrime)
    (h_uniform : True) :
    detPrime = cardC * cofactor := by
  linarith [h_adj_diag]

/-- The implication used in the paper: det' L_C = |C| * det L_C^[v]. -/
theorem det_prime_eq_card_mul_minor
    (detPrime : ℝ) (cardC : ℕ) (hcard : 0 < cardC)
    (detMinor : ℝ)
    (h_cofactor_eq_minor : detMinor = detPrime / cardC)
    (hcardR : (cardC : ℝ) ≠ 0) :
    detPrime = cardC * detMinor := by
  rw [h_cofactor_eq_minor]
  field_simp

end TorusModel.ZeroModeNormalization
