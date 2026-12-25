import Mathlib.Tactic

namespace TorusModel.WrappedStackCharge

/-- The two winding numbers on each of three oriented two-tori. -/
structure Wrapping where
  first : ℚ × ℚ
  second : ℚ × ℚ
  third : ℚ × ℚ

/-- The three even-cycle charges on which the specified orientifold carries zero charge. -/
def transverse (w : Wrapping) : ℚ × ℚ × ℚ :=
  (w.first.1 * w.second.2 * w.third.2,
   w.first.2 * w.second.1 * w.third.2,
   w.first.2 * w.second.2 * w.third.1)

/-- Multiplicities of the four stacks are colour, two, one and one. -/
def visible (colour g e b₁ b₂ r na nb nc nd : ℚ) : ℚ × ℚ × ℚ :=
  let a : Wrapping := ⟨(1/b₁,0),(na,e*b₂),(1/r,1/2)⟩
  let b : Wrapping := ⟨(nb,-e*b₁),(1/b₂,0),(1,g*r/2)⟩
  let c : Wrapping := ⟨(nc,g*r*e*b₁),(1/b₂,0),(0,1)⟩
  let d : Wrapping := ⟨(1/b₁,0),(nd,-b₂*e/r),(1,g*r/2)⟩
  colour • transverse a + (2:ℚ) • transverse b + transverse c + transverse d

/-- Substitution of the four winding triples gives the symbolic charge vector. -/
theorem visible_charge_formula (colour g e b₁ b₂ r na nb nc nd : ℚ)
    (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) (hr : r ≠ 0) :
    visible colour g e b₁ b₂ r na nb nc nd = ((colour-g)*e*b₂/(2*b₁),0,0) := by
  ext <;> simp [visible, transverse, smul_eq_mul] <;> field_simp <;> ring

/-- This is a charge test on the declared family, with no other transverse charge. -/
theorem vanishing_iff_generation_equals_colour (colour g e b₁ b₂ r na nb nc nd : ℚ)
    (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) (hr : r ≠ 0) (he : e ≠ 0) :
    visible colour g e b₁ b₂ r na nb nc nd = 0 ↔ g = colour := by
  rw [visible_charge_formula _ _ _ _ _ _ _ _ _ _ hb₁ hb₂ hr]
  constructor
  · intro h
    have hq := congrArg (fun t : ℚ × ℚ × ℚ => t.1) h
    change (colour-g)*e*b₂/(2*b₁) = 0 at hq
    have numer := (div_eq_zero_iff.mp hq).resolve_right (mul_ne_zero (by norm_num) hb₁)
    exact (sub_eq_zero.mp ((mul_eq_zero.mp ((mul_eq_zero.mp numer).resolve_right hb₂)).resolve_right he)).symm
  · rintro rfl
    simp

/-- Horizontal stacks have no charge on any of these three cycles. -/
theorem horizontal_stack_charge (n₁ n₂ n₃ : ℚ) :
    transverse ⟨(n₁,0),(n₂,0),(n₃,0)⟩ = 0 := by
  simp [transverse]

/-- With three colours, five families leave a nonzero unit of transverse charge
in this example, irrespective of the horizontal completion. -/
theorem five_family_charge :
    visible 3 5 1 1 1 1 1 1 1 1 = (-1,0,0) := by
  norm_num [visible, transverse, smul_eq_mul]

end TorusModel.WrappedStackCharge
