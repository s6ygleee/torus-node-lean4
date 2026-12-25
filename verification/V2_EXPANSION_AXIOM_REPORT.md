# Axiom report for the v2 formalisation expansion

The four new modules compile with Lean 4.36.0. Running `#print axioms` on all
nine new declarations reports only the permitted Mathlib foundations
`propext`, `Classical.choice`, and `Quot.sound`.

| declaration | reported dependencies |
| --- | --- |
| `TorusModel.D4CoexactAxis.lower_eigenvalue_lt_cubic` | `propext`, `Classical.choice`, `Quot.sound` |
| `TorusModel.D4CoexactAxis.volume_three_specialization` | `propext`, `Classical.choice`, `Quot.sound` |
| `TorusModel.PeriodicTransverseRank.rank_and_kernel_from_blocks` | `propext`, `Quot.sound` |
| `TorusModel.PeriodicTransverseRank.volume_two_rank` | `propext` |
| `TorusModel.PeriodicTransverseRank.volume_two_kernel` | `propext` |
| `TorusModel.GravityTracefreeEinstein.einstein_component_unit_metric` | `propext`, `Classical.choice`, `Quot.sound` |
| `TorusModel.GravityTracefreeEinstein.einstein_component_of_tracefree` | `propext`, `Classical.choice`, `Quot.sound` |
| `TorusModel.GravityTracefreeEinstein.effective_coupling_positive` | `propext`, `Classical.choice`, `Quot.sound` |
| `TorusModel.ConditionalContinuumCore.rp_subsequence_and_summable_ward_remainder` | `propext`, `Classical.choice`, `Quot.sound` |

The executable audit surface is
`verification/generated/V2ExpansionAxiomAudit.lean`. This local report is not
a substitute for the clean-clone axiom JSON generated after source freeze.
