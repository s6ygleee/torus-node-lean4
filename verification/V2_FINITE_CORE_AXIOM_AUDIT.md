# Axiom audit for the finite v2 additions

Toolchain: Lean 4.36.0. The declarations were checked with `#print axioms` from `verification/v2-finite-core-axioms.lean`.

| Declaration | Lean-reported axioms |
| --- | --- |
| `TorusModel.intertwiner_zero_of_opposite_fixed_actions` | `propext`, `Quot.sound` |
| `TorusModel.tested_partition_candidate_tradeoff` | `propext` |
| `TorusModel.equivariant_map_from_trivial_representation_eq_zero` | `propext`, `Quot.sound` |
| `TorusModel.dirac_chirality_flips_eigenvalue` | `propext`, `Quot.sound` |
| `TorusModel.chirality_involution_preserves_nonzero` | `propext`, `Quot.sound` |
| `TorusModel.invariant_subset_eq_univ_of_transitive` | `propext`, `Quot.sound` |
| `TorusModel.pointwiseFixer_eq_univ_of_trivial` | `propext`, `Quot.sound` |
| `TorusModel.pointwiseFixer_ne_univ_of_moved` | `propext` |
| `TorusModel.ChiralModePairing.positive_nonzero_card_eq_negative_nonzero_card` | `propext`, `Classical.choice`, `Quot.sound` |
| TorusModel.FiniteMomentNonidentifiability.second_moment_not_function_of_first | `propext`, `Classical.choice`, `Quot.sound` |

| TorusModel.VariationalRayleighSqueeze.minimum_le_of_pointwise_energy_le | `propext`, `Classical.choice`, `Quot.sound` |
| TorusModel.BufferedConnectivity.connected_along_overlapping_index_path | no axioms reported |
| `TorusModel.SourceCompletion.pushWeight_identifiable_iff_observation_injective` | `propext`, `Classical.choice`, `Quot.sound` |

The declarations use only standard Lean/Mathlib foundations. This audit is local to the listed statements; it does not certify that the paper's physical or geometric hypotheses have been derived from the source measure.
