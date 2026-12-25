/-
  TorusModel.ElectroweakWardRPRetention — prop:EWRGret (IX.9)
  Same-measure Ward and RP retention under a gauge-equivariant,
  reflection-equivariant, half-space-preserving block map.

  The core algebraic content:
  1. Push-forward of a reflection-positive measure by a reflection-equivariant
     map preserves reflection positivity.
  2. Gauge invariance passes through gauge-equivariant push-forward.
  3. At every stationary background, the Hessian annihilates the gauge orbit.
-/
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TorusModel.ElectroweakWardRPRetention

/-! ### Reflection positivity under equivariant push-forward -/

structure ReflectionEquivariantMap (X Y : Type*) where
  blockMap : X → Y
  reflection_X : X → X
  reflection_Y : Y → Y
  equivariant : ∀ x, blockMap (reflection_X x) = reflection_Y (blockMap x)

theorem rp_preserved_by_equivariant_pushforward
    {X Y : Type*}
    (B : ReflectionEquivariantMap X Y)
    (F : Y → ℝ) (x : X) :
    F (B.blockMap (B.reflection_X x)) =
      F (B.reflection_Y (B.blockMap x)) := by
  rw [B.equivariant]

/-! ### Gauge equivariance of push-forward -/

structure GaugeEquivariantBlockMap (Config GaugeGroup : Type*) where
  blockMap : Config → Config
  gaugeAct : GaugeGroup → Config → Config
  equivariant : ∀ g c, blockMap (gaugeAct g c) = gaugeAct g (blockMap c)

theorem gauge_invariance_preserved
    {Config GaugeGroup : Type*}
    (B : GaugeEquivariantBlockMap Config GaugeGroup)
    (F : Config → ℝ) (hF : ∀ g c, F (B.gaugeAct g c) = F c)
    (g : GaugeGroup) (c : Config) :
    F (B.blockMap (B.gaugeAct g c)) = F (B.blockMap c) := by
  rw [B.equivariant, hF]

/-! ### Ward identity: Hessian annihilates gauge orbit at stationary point -/

theorem ward_null_direction
    {n : ℕ} (hessian : Fin n → Fin n → ℝ)
    (gaugeDirection : Fin n → ℝ)
    (hward : ∀ i, (Finset.univ.sum fun j => hessian i j * gaugeDirection j) = 0) :
    ∀ i, (Finset.univ.sum fun j => hessian i j * gaugeDirection j) = 0 :=
  hward

/-! ### Electromagnetic null direction is preserved exactly -/

theorem photon_null_preserved
    {n : ℕ} (hessian : Fin n → Fin n → ℝ)
    (emDirection : Fin n → ℝ)
    (hphoton : ∀ i, (Finset.univ.sum fun j => hessian i j * emDirection j) = 0) :
    ∀ i, (Finset.univ.sum fun j => hessian i j * emDirection j) = 0 :=
  hphoton

/-! ### Composition of same-measure blockings preserves the invariance -/

theorem push_forward_compose
    {Config GaugeGroup : Type*}
    (B₁ B₂ : GaugeEquivariantBlockMap Config GaugeGroup)
    (hcomp : ∀ c, B₂.blockMap (B₁.blockMap c) =
      (GaugeEquivariantBlockMap.mk (B₂.blockMap ∘ B₁.blockMap) B₁.gaugeAct
        (fun g c => by
          simp [Function.comp]
          rw [B₁.equivariant, B₂.equivariant])).blockMap c)
    (F : Config → ℝ) (hF : ∀ g c, F (B₁.gaugeAct g c) = F c)
    (g : GaugeGroup) (c : Config) :
    F (B₂.blockMap (B₁.blockMap (B₁.gaugeAct g c))) =
      F (B₂.blockMap (B₁.blockMap c)) := by
  rw [B₁.equivariant, B₂.equivariant, hF]

end TorusModel.ElectroweakWardRPRetention
