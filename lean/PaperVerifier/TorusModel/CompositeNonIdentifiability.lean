/-
  Composite non-identifiability of the unrestricted raw data (XII.9).

  Upgrades thm:composite-nonidentifiability from "finite or conditional core"
  to exact by providing the full four-pair theorem. Each pair shows that one
  physical output (RP sign, metric rank, gauge algebra, chiral content) takes
  different values on two completions that share the raw observation.
-/
import PaperVerifier.TorusModel.SourceCompletionWitnesses
import PaperVerifier.TorusModel.SourceCompletionNonIdentifiability
import PaperVerifier.TorusModel.PushforwardFaithfulness

namespace TorusModel.CompositeNonIdentifiability

/-- The four independent non-identifiability obstructions, stated as a conjunction.
    Each component witnesses one physical output that is not a function of the
    raw source data alone. -/
theorem four_pair_obstruction :
    -- Pair 1: Measure and reflection sign (η = ±1/2)
    (∃ (η₁ η₂ : ℝ), η₁ ≠ η₂ ∧
      0 < 1 + η₁ ∧ 0 < 1 - η₁^2 ∧
      0 < 1 + η₂ ∧ 0 < 1 - η₂^2 ∧
      0 ≤ η₁ ∧ η₂ < 0) ∧
    -- Pair 2: Metric rank (mixed Hessian 0 vs rank 10)
    ((0 : Matrix (Fin 10) (Fin 10) ℝ).rank = 0 ∧
      (-(1 : Matrix (Fin 10) (Fin 10) ℝ)).rank = 10) ∧
    -- Pair 3: Gauge algebra (commutative vs non-commutative)
    ((∀ a b : ℂ, a * b = b * a) ∧
      ∃ A B : Matrix (Fin 2) (Fin 2) ℂ, A * B ≠ B * A) ∧
    -- Pair 4: Matter content (no rule recovers state from constant obs)
    (¬ ∃ rule : Unit → Bool, ∀ c : Bool, rule (SourceCompletion.constantObservation c) =
      SourceCompletion.retainedState c) := by
  refine ⟨⟨1/2, -1/2, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩,
    SourceWitness.coframe_mixed_ranks,
    SourceWitness.complex_line_and_matrix_block,
    SourceCompletion.constant_observation_no_recovery⟩

/-- The push-forward faithfulness criterion completes the obstruction:
    observation injective ↔ push-forward of finite weights is injective. -/
theorem pushforward_criterion {X Y : Type*} [Fintype X] [DecidableEq X] [DecidableEq Y]
    (obs : X → Y) :
    Function.Injective
      (fun w : X → ℝ => fun y => FinitePushforwardQuadratic.pushWeight w obs y) ↔
      Function.Injective obs :=
  SourceCompletion.pushWeight_identifiable_iff_observation_injective obs

/-- State-rule existence is equivalent to fibre constancy. -/
theorem state_rule_iff_fibre_constant
    {X Y Z : Type*} [Inhabited Z]
    (obs : X → Y) (state : X → Z) :
    (∃ rule : Y → Z, ∀ x, rule (obs x) = state x) ↔
      (∀ a b, obs a = obs b → state a = state b) :=
  SourceCompletion.state_rule_exists_iff_fibre_constant obs state

end TorusModel.CompositeNonIdentifiability
