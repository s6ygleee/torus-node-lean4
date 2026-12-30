/-
  Intersection numbers of the declared four-stack wrapped family.

  * The chiral table of Construction `con:vacuum`: for every choice of the
    orientation `e = ±1`, nonzero tilt and wrapping parameters and arbitrary
    free windings `nₐ, n_b, n_c, n_d`, the intersection numbers of the
    four-stack family with family multiplicity `g` are
    `(I_ab, I_ab*) = ((g-1)/2, (g+1)/2)`, `(I_ac, I_ac*) = (-g, -g)`,
    `(I_bd, I_bd*) = (0, -g)`, `(I_cd, I_cd*) = (-g, g)` and zero for the
    pairs `ad`, `ad*`, `bc`, `bc*`.  At `g = 3` this is the displayed table
    `(1,2), (-3,-3), (0,-3), (-3,3)`; it does not depend on the free windings.
  * Single-curve obstruction: on one curve, with stacks of positive rank and
    orientifold image `(r, -k)`, vanishing of both `ad` entries forces
    `k_a = k_d = 0`, after which `|I_ab| = |I_ab*|`; the entries `(1, 2)`
    are therefore impossible.
  * Cyclically symmetric wrappings have intersection numbers that are cubes,
    and no rational cube equals `± 3`.
  * Null-ray identities: for `N = w wᵀ`, `det N = 0`,
    `det (N_x + N_y) = (det [w_x w_y])²` and `wᵀ G w = tr (G N)`.

  Whether a given catalogue row belongs to the parametrised family, and the
  identification of intersection numbers with chiral indices, are inputs
  stated in the paper.
-/
import Mathlib.Tactic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.LinearAlgebra.Matrix.Trace
import PaperVerifier.TorusModel.WrappedStackCharge

namespace TorusModel.WrappedStackIntersection

open TorusModel.WrappedStackCharge

/-- Intersection number of two windings `(n, m)` on one two-torus. -/
def torusIntersection (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- Intersection number on the product of three two-tori. -/
def intersection (x y : Wrapping) : ℚ :=
  torusIntersection x.first y.first * torusIntersection x.second y.second *
    torusIntersection x.third y.third

/-- Orientifold image: `m ↦ -m` on every two-torus. -/
def image (x : Wrapping) : Wrapping :=
  ⟨(x.first.1, -x.first.2), (x.second.1, -x.second.2), (x.third.1, -x.third.2)⟩

/-- The four stacks of the declared family (same windings as
`TorusModel.WrappedStackCharge.visible`). -/
def stackA (e b₁ b₂ r na : ℚ) : Wrapping := ⟨(1/b₁,0),(na,e*b₂),(1/r,1/2)⟩
def stackB (g e b₁ b₂ r nb : ℚ) : Wrapping := ⟨(nb,-e*b₁),(1/b₂,0),(1,g*r/2)⟩
def stackC (g e b₁ b₂ r nc : ℚ) : Wrapping := ⟨(nc,g*r*e*b₁),(1/b₂,0),(0,1)⟩
def stackD (g e b₁ b₂ r nd : ℚ) : Wrapping := ⟨(1/b₁,0),(nd,-b₂*e/r),(1,g*r/2)⟩

/-- The chiral table of the four-stack family for free family multiplicity `g`. -/
theorem chiral_table (g e b₁ b₂ r na nb nc nd : ℚ)
    (he : e = 1 ∨ e = -1) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) (hr : r ≠ 0) :
    let a := stackA e b₁ b₂ r na
    let b := stackB g e b₁ b₂ r nb
    let c := stackC g e b₁ b₂ r nc
    let d := stackD g e b₁ b₂ r nd
    intersection a b = (g - 1) / 2 ∧ intersection a (image b) = (g + 1) / 2 ∧
    intersection a c = -g ∧ intersection a (image c) = -g ∧
    intersection a d = 0 ∧ intersection a (image d) = 0 ∧
    intersection b c = 0 ∧ intersection b (image c) = 0 ∧
    intersection b d = 0 ∧ intersection b (image d) = -g ∧
    intersection c d = -g ∧ intersection c (image d) = g := by
  rcases he with rfl | rfl <;>
  simp only [stackA, stackB, stackC, stackD, intersection, torusIntersection, image] <;>
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  field_simp <;> ring

/-- At three families the table is the one displayed in the paper. -/
theorem chiral_table_three (e b₁ b₂ r na nb nc nd : ℚ)
    (he : e = 1 ∨ e = -1) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) (hr : r ≠ 0) :
    let a := stackA e b₁ b₂ r na
    let b := stackB 3 e b₁ b₂ r nb
    let c := stackC 3 e b₁ b₂ r nc
    let d := stackD 3 e b₁ b₂ r nd
    (intersection a b, intersection a (image b)) = (1, 2) ∧
    (intersection a c, intersection a (image c)) = (-3, -3) ∧
    (intersection b d, intersection b (image d)) = (0, -3) ∧
    (intersection c d, intersection c (image d)) = (-3, 3) ∧
    intersection a d = 0 ∧ intersection a (image d) = 0 ∧
    intersection b c = 0 ∧ intersection b (image c) = 0 := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩ :=
    chiral_table 3 e b₁ b₂ r na nb nc nd he hb₁ hb₂ hr
  refine ⟨?_, ?_, ?_, ?_, h5, h6, h7, h8⟩
  · rw [h1, h2]; norm_num
  · rw [h3, h4]
  · rw [h9, h10]
  · rw [h11, h12]

/-! ### A single curve cannot carry the chiral table -/

/-- Relative degree of two bundles `(rank, degree)` on one curve. -/
def curveIntersection (x y : ℤ × ℤ) : ℤ := x.1 * y.2 - x.2 * y.1

/-- Orientifold image of a bundle on a curve. -/
def curveImage (x : ℤ × ℤ) : ℤ × ℤ := (x.1, -x.2)

theorem single_curve_degrees_vanish (a d : ℤ × ℤ) (ha : 1 ≤ a.1) (hd : 1 ≤ d.1)
    (had : curveIntersection a d = 0) (had' : curveIntersection a (curveImage d) = 0) :
    a.2 = 0 ∧ d.2 = 0 := by
  simp only [curveIntersection, curveImage] at had had'
  have hka : a.2 * d.1 = 0 := by linarith
  have ha2 : a.2 = 0 := by
    rcases mul_eq_zero.mp hka with h | h
    · exact h
    · omega
  refine ⟨ha2, ?_⟩
  rw [ha2] at had
  have : a.1 * d.2 = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · omega
  · exact h

theorem single_curve_equal_moduli (a b d : ℤ × ℤ) (ha : 1 ≤ a.1) (hd : 1 ≤ d.1)
    (had : curveIntersection a d = 0) (had' : curveIntersection a (curveImage d) = 0) :
    |curveIntersection a b| = |curveIntersection a (curveImage b)| := by
  obtain ⟨hka, -⟩ := single_curve_degrees_vanish a d ha hd had had'
  simp only [curveIntersection, curveImage, hka]
  rw [show a.1 * -b.2 - 0 * b.1 = -(a.1 * b.2 - 0 * b.1) by ring, abs_neg]

/-- The entries `(I_ab, I_ab*) = (1, 2)` together with `I_ad = I_ad* = 0` cannot
occur on a single curve. -/
theorem single_curve_no_chiral_table (a b d : ℤ × ℤ) (ha : 1 ≤ a.1) (hd : 1 ≤ d.1) :
    ¬ (curveIntersection a b = 1 ∧ curveIntersection a (curveImage b) = 2 ∧
        curveIntersection a d = 0 ∧ curveIntersection a (curveImage d) = 0) := by
  rintro ⟨h1, h2, h3, h4⟩
  have := single_curve_equal_moduli a b d ha hd h3 h4
  rw [h1, h2] at this
  norm_num at this

/-! ### Cyclically symmetric wrappings -/

/-- A wrapping invariant under cyclic permutation of the three tori has a cube
as intersection number with any other such wrapping. -/
theorem cyclic_intersection_is_cube (u v : ℚ × ℚ) :
    intersection ⟨u, u, u⟩ ⟨v, v, v⟩ = (torusIntersection u v) ^ 3 := by
  simp only [intersection]; ring

theorem int_cube_ne_three (t : ℤ) : t ^ 3 ≠ 3 ∧ t ^ 3 ≠ -3 := by
  constructor
  · intro h
    have h1 : t ≤ 1 := by
      by_contra hc
      push Not at hc
      have : (2 : ℤ) ^ 3 ≤ t ^ 3 := pow_le_pow_left₀ (by norm_num) hc 3
      omega
    have h2 : 1 ≤ t := by
      by_contra hc
      push Not at hc
      have : t ^ 3 ≤ 0 := by
        have : t ≤ 0 := by omega
        nlinarith [sq_nonneg t]
      omega
    have : t = 1 := le_antisymm h1 h2
    subst this; norm_num at h
  · intro h
    have h1 : -1 ≤ t := by
      by_contra hc
      push Not at hc
      have hc' : 2 ≤ -t := by omega
      have : (2 : ℤ) ^ 3 ≤ (-t) ^ 3 := pow_le_pow_left₀ (by norm_num) hc' 3
      have : (-t) ^ 3 = -(t ^ 3) := by ring
      omega
    have h2 : t ≤ -1 := by
      by_contra hc
      push Not at hc
      have : 0 ≤ t ^ 3 := by
        have : 0 ≤ t := by omega
        positivity
      omega
    have : t = -1 := le_antisymm h2 h1
    subst this; norm_num at h

/-- No rational number has cube `3` or `-3`. -/
theorem rat_cube_ne_three (t : ℚ) : t ^ 3 ≠ 3 ∧ t ^ 3 ≠ -3 := by
  have key : ∀ m : ℤ, (m = 3 ∨ m = -3) → t ^ 3 ≠ (m : ℚ) := by
    intro m hm h
    have hreal : ((t : ℝ)) ^ 3 = ((m : ℤ) : ℝ) := by exact_mod_cast h
    by_cases hint : ∃ y : ℤ, (t : ℝ) = y
    · obtain ⟨y, hy⟩ := hint
      have : y ^ 3 = m := by
        have : ((y : ℝ)) ^ 3 = (m : ℝ) := by rw [← hy]; exact hreal
        exact_mod_cast this
      rcases hm with rfl | rfl
      · exact (int_cube_ne_three y).1 this
      · exact (int_cube_ne_three y).2 this
    · exact (irrational_nrt_of_notint_nrt 3 m hreal hint (by norm_num)) ⟨t, rfl⟩
  exact ⟨fun h => key 3 (Or.inl rfl) (by rw [h]; norm_num),
    fun h => key (-3) (Or.inr rfl) (by rw [h]; norm_num)⟩

/-- Hence a cyclically symmetric pair of wrappings never has net chirality three. -/
theorem cyclic_wrapping_not_three (u v : ℚ × ℚ) :
    intersection ⟨u, u, u⟩ ⟨v, v, v⟩ ≠ 3 ∧ intersection ⟨u, u, u⟩ ⟨v, v, v⟩ ≠ -3 := by
  rw [cyclic_intersection_is_cube]
  exact rat_cube_ne_three _

/-! ### Null rays of the Gram form -/

/-- The rank-one symmetric matrix `w wᵀ` of a winding. -/
def nullMatrix (w : Fin 2 → ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![w 0 * w 0, w 0 * w 1; w 1 * w 0, w 1 * w 1]

theorem nullMatrix_det (w : Fin 2 → ℝ) : (nullMatrix w).det = 0 := by
  simp [nullMatrix, Matrix.det_fin_two]; ring

/-- Each torus factor of the intersection number is the Minkowski product of two
null rays: `det (N_x + N_y) = (det [w_x w_y])²`. -/
theorem nullMatrix_det_add (x y : Fin 2 → ℝ) :
    (nullMatrix x + nullMatrix y).det = (x 0 * y 1 - x 1 * y 0) ^ 2 := by
  simp [nullMatrix, Matrix.det_fin_two]; ring

/-- The Gram length of a winding is the trace of `G N`. -/
theorem gram_length_eq_trace (G : Matrix (Fin 2) (Fin 2) ℝ) (w : Fin 2 → ℝ) :
    dotProduct w (G.mulVec w) = (G * nullMatrix w).trace := by
  simp [nullMatrix, Matrix.trace_fin_two, dotProduct, Matrix.mulVec, Fin.sum_univ_two,
    Matrix.mul_apply]
  ring

end TorusModel.WrappedStackIntersection
