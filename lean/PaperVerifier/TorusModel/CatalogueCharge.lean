import Mathlib.Tactic

namespace TorusModel.CatalogueCharge

/-- Positive integer inverses of the tilts and wrapping parameter, and the
three integer windings entering the first visible charge. -/
structure WindingRow where
  index : Nat
  invB₁ : Int
  invB₂ : Int
  invR : Int
  na : Int
  nb : Int
  nd : Int
  deriving DecidableEq

def visibleCharge (w : WindingRow) : Int :=
  3*w.na*w.invB₁*w.invR + 2*w.nb*w.invB₂ + w.nd*w.invB₁

def horizontalUnit (w : WindingRow) : Int := 2*w.invB₁*w.invB₂

def canComplete (w : WindingRow) : Bool :=
  decide (0 < horizontalUnit w ∧ visibleCharge w ≤ 16 ∧ horizontalUnit w ∣ 16-visibleCharge w)

/-- Exact criterion for a nonnegative number of identical horizontal charges. -/
theorem horizontal_completion_iff (q u : Int) (hu : 0 < u) :
    (q ≤ 16 ∧ u ∣ 16-q) ↔ ∃ h : Int, 0 ≤ h ∧ q + u*h = 16 := by
  constructor
  · rintro ⟨hle, h, he⟩
    refine ⟨h, ?_, by linarith⟩
    by_contra! hn
    linarith [mul_neg_of_pos_of_neg hu hn]
  · rintro ⟨h, hpos, he⟩
    exact ⟨by linarith [mul_nonneg hu.le hpos], h, by linarith⟩

/-- Integer projection of the archived numerical matching output in its given order. -/
def windingRows : List WindingRow :=
  [
    ⟨1, 1, 1, 1, -2, -1, 0⟩,
    ⟨2, 1, 1, 1, -2, 0, 0⟩,
    ⟨3, 1, 1, 1, -1, -2, 1⟩,
    ⟨4, 1, 1, 1, -1, -1, -1⟩,
    ⟨5, 1, 1, 1, -1, -1, 1⟩,
    ⟨6, 1, 1, 1, -1, -1, 1⟩,
    ⟨7, 1, 1, 1, -1, -1, 1⟩,
    ⟨8, 1, 1, 1, -1, -1, 1⟩,
    ⟨9, 1, 1, 1, -1, 1, -1⟩,
    ⟨10, 1, 1, 1, -1, 1, 1⟩,
    ⟨11, 1, 1, 1, 0, -1, -2⟩,
    ⟨12, 1, 1, 1, 0, -1, 2⟩,
    ⟨13, 1, 1, 1, 0, 1, -2⟩,
    ⟨14, 1, 1, 1, 0, 1, 2⟩,
    ⟨15, 1, 1, 1, 1, -1, -1⟩,
    ⟨16, 1, 1, 1, 1, -1, 1⟩,
    ⟨17, 1, 1, 1, 1, 1, -1⟩,
    ⟨18, 1, 1, 1, 1, 1, -1⟩,
    ⟨19, 1, 1, 1, 1, 1, -1⟩,
    ⟨20, 1, 1, 1, 1, 1, -1⟩,
    ⟨21, 1, 1, 1, 1, 1, 1⟩,
    ⟨22, 1, 1, 1, 1, 2, -1⟩,
    ⟨23, 1, 1, 1, 2, 0, 0⟩,
    ⟨24, 1, 1, 1, 2, 1, 0⟩,
    ⟨25, 1, 1, 3, -2, -3, 0⟩,
    ⟨26, 1, 1, 3, -1, -3, -1⟩,
    ⟨27, 1, 1, 3, -1, -3, -1⟩,
    ⟨28, 1, 1, 3, 0, -2, -2⟩,
    ⟨29, 1, 1, 3, 0, -2, 2⟩,
    ⟨30, 1, 1, 3, 0, 2, -2⟩,
    ⟨31, 1, 1, 3, 0, 2, 2⟩,
    ⟨32, 1, 1, 3, 1, 3, 1⟩,
    ⟨33, 1, 1, 3, 1, 3, 1⟩,
    ⟨34, 1, 1, 3, 2, 3, 0⟩,
    ⟨35, 1, 2, 3, -1, -1, -3⟩,
    ⟨36, 1, 2, 3, 1, 1, 3⟩,
    ⟨37, 2, 1, 1, -1, -1, 0⟩,
    ⟨38, 2, 1, 1, 1, 1, 0⟩,
    ⟨39, 1, 1, 1, -2, -1, 0⟩,
    ⟨40, 1, 1, 1, -2, 0, 0⟩,
    ⟨41, 1, 1, 1, -1, -2, 1⟩,
    ⟨42, 1, 1, 1, -1, -1, -1⟩,
    ⟨43, 1, 1, 1, -1, -1, 1⟩,
    ⟨44, 1, 1, 1, -1, -1, 1⟩,
    ⟨45, 1, 1, 1, -1, -1, 1⟩,
    ⟨46, 1, 1, 1, -1, -1, 1⟩,
    ⟨47, 1, 1, 1, -1, 1, -1⟩,
    ⟨48, 1, 1, 1, -1, 1, 1⟩,
    ⟨49, 1, 1, 1, 0, -1, -2⟩,
    ⟨50, 1, 1, 1, 0, -1, 2⟩,
    ⟨51, 1, 1, 1, 0, 1, -2⟩,
    ⟨52, 1, 1, 1, 0, 1, 2⟩,
    ⟨53, 1, 1, 1, 1, -1, -1⟩,
    ⟨54, 1, 1, 1, 1, -1, 1⟩,
    ⟨55, 1, 1, 1, 1, 1, -1⟩,
    ⟨56, 1, 1, 1, 1, 1, -1⟩,
    ⟨57, 1, 1, 1, 1, 1, -1⟩,
    ⟨58, 1, 1, 1, 1, 1, -1⟩,
    ⟨59, 1, 1, 1, 1, 1, 1⟩,
    ⟨60, 1, 1, 1, 1, 2, -1⟩,
    ⟨61, 1, 1, 1, 2, 0, 0⟩,
    ⟨62, 1, 1, 1, 2, 1, 0⟩,
    ⟨63, 1, 1, 3, -2, -3, 0⟩,
    ⟨64, 1, 1, 3, -1, -3, -1⟩,
    ⟨65, 1, 1, 3, -1, -3, -1⟩,
    ⟨66, 1, 1, 3, 0, -2, -2⟩,
    ⟨67, 1, 1, 3, 0, -2, 2⟩,
    ⟨68, 1, 1, 3, 0, 2, -2⟩,
    ⟨69, 1, 1, 3, 0, 2, 2⟩,
    ⟨70, 1, 1, 3, 1, 3, 1⟩,
    ⟨71, 1, 1, 3, 1, 3, 1⟩,
    ⟨72, 1, 1, 3, 2, 3, 0⟩,
    ⟨73, 1, 2, 3, -1, -1, -3⟩,
    ⟨74, 1, 2, 3, 1, 1, 3⟩,
    ⟨75, 2, 1, 1, -1, -1, 0⟩,
    ⟨76, 2, 1, 1, 1, 1, 0⟩
  ]

set_option maxRecDepth 6000 in
set_option maxHeartbeats 2000000 in
/-- Classification of the supplied winding rows, with excluded indices and charges. -/
theorem catalogue_charge_partition :
    windingRows.length = 76 ∧ (windingRows.filter canComplete).length = 74 ∧
      ((windingRows.filter (fun w => !canComplete w)).map
        (fun w => (w.index, visibleCharge w))) = [(34,24),(72,24)] := by
  decide

end TorusModel.CatalogueCharge
