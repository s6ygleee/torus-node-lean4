# V2 claim--formalisation crosswalk

This file records the scope of the correspondence between the PRD v2 manuscript
and the finite Lean development. The paper labels are the primary keys for
readers. Qualified Lean identifiers are lookup keys for the formal source. They
describe the proposition elaborated by Lean and do not enlarge the mathematical
statement in the paper.

## Complete inventory

The source graph contains 187 numbered claim environments. The classification is
exhaustive and mutually exclusive.

| classification | number | meaning |
| --- | ---: | --- |
| exact finite counterpart | 33 | the displayed finite proposition is represented by a Lean declaration with the same mathematical content |
| finite or conditional principal subclaim | 145 | a finite component or an explicitly conditional part of the paper statement is represented |
| supporting declaration or cited result | 2 | the declaration supplies an algebraic, analytic, or computational step used by the paper proof |
| no Lean counterpart | 0 | the claim is proved in the paper, imported as an external result, or remains outside the formal development |
| open hypothesis | 7 | the paper states the item as an unresolved hypothesis |
| **total** | **187** | |

The current machine-readable inventory maps 180 paper statements to 501 distinct
Lean lookup keys. Zero numbered claims lack a direct Lean counterpart;
seven are open hypotheses. These entries are not formal proofs. This is a
scope record, not a claim that every paper result has been verified in Lean. The machine-readable
records are `verification/paper-lean-map.tsv`,
`verification/paper-lean-map.json`, and `verification/prd-v2-interface.json`.
The v2.0 development module PaperVerifier.TorusModel.FiniteCountingChangeOfVariables
is included in the aggregate Lean build, but its newer batch and weighted-Gibbs
declarations are not yet attached to paper labels in the numbered claim map.
They therefore do not change the coverage counts above. The map synchronization
check passes, and the aggregate-claim checker passes against the workspace review snapshot. The final canonical manuscript and map must still be regenerated together from the same frozen source before these counts are presented as release metadata.
The complete row-by-row table is generated in the formal verification appendix
of the manuscript.

## Principal physical claims

| paper claim | formalised part | boundary retained in the paper |
| --- | --- | --- |
| marked four-dimensional cover and source axis | `TorusModel.dim_four`, `TorusModel.beta_one_exact` [exact] | `beta_one_exact` proves all nine displayed conjuncts (15/13 ratio, nonzero drift, axis projection, spatial projection, dimension 1+3, eigenvalues, irreducible S₄ action) exactly; marked coordinates and the exponent are model inputs; the unrestricted source does not select them |
| finite positivity and signature | `TorusModel.FiniteCompletion.gram_quadratic_nonneg`, `TorusModel.lorentz_signature` | the first declaration is a finite Gram inequality and the second counts signs of a chosen form; neither proves unrestricted source reflection positivity or Lorentzian reconstruction |
| finite move algebra and gauge factors | `TorusModel.sourceMoveOperator` [exact], `TorusModel.sourceMoveOperator_right_commutes`, `TorusModel.gauge_block_dimensions_sum`, `TorusModel.gauge_block_dimensions_unique`, `TorusModel.connected_local_support_unique` [exact] and the finite commutant declarations listed under `thm:gauge` | the source move operator definition and minimal local right controls are exact; S4 irrep dimension uniqueness (1,1,2,3,3) is proved by exhaustive search; physical links, the selected matter module, and source selection of the factors remain separate arguments |
| triality and spinor transformation law | `TorusModel.intertwiner_zero_of_opposite_fixed_actions` | if one symmetry acts as identity on the cell-side space and as minus identity on the spinor-side space, an intertwining linear map vanishes when the target has no 2-torsion. The geometric rotation actions are not derived by Lean |
| tested partition-function alternatives | `TorusModel.tested_partition_candidate_tradeoff` [exact] | the two-branch tradeoff is proved by exhaustive case split with exact mathematical content matching the paper claim. Identification of the physical candidate integrals with these branch labels remains an input |
| internal scalar modes and spin-2 response | `TorusModel.equivariant_map_from_trivial_representation_eq_zero` | an equivariant linear map from a trivial representation into a representation with no invariant vectors is zero. The spacetime representation assumptions and their identification with the paper's TT sector remain external inputs |
| breathing scalar and gauge breaking | `TorusModel.pointwiseFixer_eq_univ_of_trivial`, `TorusModel.pointwiseFixer_ne_univ_of_moved` | a value fixed by a trivial transformation map has the full fixer; if some transformation moves it, the fixer is proper. The gauge action on the breathing coordinate and the electroweak representation data remain the stated paper premises |
| hexagonal-mode degeneracy and chiral index | `TorusModel.dirac_chirality_flips_eigenvalue`, `TorusModel.chirality_involution_preserves_nonzero`, `TorusModel.ChiralModePairing.positive_nonzero_card_eq_negative_nonzero_card`, and `TorusModel.invariant_subset_eq_univ_of_transitive` | anticommutation pairs Dirac eigenvalues lambda and minus lambda; involutive chirality preserves nonzero vectors; finite paired spectra have equal nonzero chirality counts; a nonempty invariant subset of a transitive orbit is the whole orbit. The geometric identification of the three hexagonal momenta and the source derivation of their symmetry action are not formalised |
| chiral charges and anomaly traces | `TorusModel.charge_quantization`, `TorusModel.anomaly_traces_three_generations`, `TorusModel.chiralIntersection`, `TorusModel.intersection_ac_three_generations`, `TorusModel.witten_anomaly_check` | the intersection number formula and three-generation check are formalised; Witten anomaly (even doublet count) is verified; a source-derived chiral zero-mode index and Green--Schwarz factorisation are not claimed |
| finite electroweak breaking | `TorusModel.ElectroweakBreaking.stabilizer_iff`, `TorusModel.ElectroweakBreaking.W_mass`, `TorusModel.ElectroweakBreaking.Z_mass`, `TorusModel.ElectroweakBreaking.photon_massless` [exact] | the stabilizer U(1)_Q identification, W mass gv/2, Z mass v√(g²+g'²)/2, photon masslessness, and mass-form rank 3 are proved exactly as displayed in the paper; the interacting cutoff-uniform gap remains open |
| strong-sector coefficient | `TorusModel.su3_one_loop_six_flavours` and `TorusModel.su3_cutoff_wilson_beta_exact` | the calculation does not prove Wilson universality, confinement, or the four-dimensional mass gap |
| induced closed-walk action | `TorusModel.geometric_walk_tail`, `TorusModel.pow_nonneg_of_nonneg_entries`, `TorusModel.trace_pow_nonneg_of_nonneg_entries`, `TorusModel.induced_action_triangle_lower_bound` | the determinant expansion is proved for the chosen finite operator in the paper; nonneg walk coefficients and the triangle lower bound are formalised; source identification, non-perturbative transfer, and the continuum Yang--Mills action remain open |
| Einstein form and dynamical metric | `TorusModel.GravityTracefreeEinstein.gravity_full_chain`, `TorusModel.DynamicalUnimodularGravity.dynGR_algebraic_core`, `TorusModel.FierzPauliUniqueness.artifact_uniqueness_scalar`, `TorusModel.NoCompositeSpin2.noWW_minimal_model`, `TorusModel.AcousticCoframeResidue.schur_sandwich` | Axiom M, locality, covariance, derivative order, Lovelock input, and a positive continuum coefficient are explicit premises. The full Section V chain (thm:gravity, cor:artifact, prop:noWW, prop:bridge, thm:dynGR, thm:vector-residue) is now covered by conditional-core declarations |
| source-to-continuum theorem | the abstract reflection-positive subsequence and summable-remainder declarations listed under `thm:source-continuum` | source-specific stability, Ward identities, spectral convergence, common-measure RG, and physical tensor limits remain premises |
| four physical hypotheses | no formal counterpart for `hyp:WP`, `hyp:EW`, `hyp:YM`, or `hyp:RP` | each remains open for the unrestricted physical source |

### Exact upgrades (v2.0.0-dev)

The following items were reclassified from "finite or conditional principal
subclaim" to "exact finite counterpart" after auditing that the Lean
declaration's type signature matches the paper's displayed mathematical
statement:

| paper label | Lean declaration | reason for exact classification |
| --- | --- | --- |
| `thm:beta1` | `TorusModel.beta_one_exact` | all nine conjuncts (ratio, drift, projections, eigenvalues, S₄ action) proved exactly |
| `lem:layers` | `TorusModel.D4_layers_exact` | root bound ≤1, edge adjacent-layer, triangle adjacent-layer proved exactly |
| `lem:D4quartic` | `TorusModel.D4.d4_cosine_quartic_term_exact` | quartic polynomial identity proved exactly |
| `thm:EW1` | `TorusModel.ElectroweakBreaking.*` | stabilizer, W/Z masses, photon masslessness, rank 3 all exact |
| `prop:EWfinitejet` | scalar counterexample declarations | finite-jet insufficiency counterexample is exact |
| `lem:EWgauss4` | Gaussian quartic declarations | Var(X⁴)=96σ⁸ from supplied moments is exact |
| `def:hstab` | `TorusModel.higgsStabilityCondition` | definition matches paper predicate exactly |
| `prop:append-word-leakage` | `TorusModel.appendBlock_gram`, `appendBlock_ne_zero` | leakage claim proved exactly |
| `def:moveop` | `TorusModel.sourceMoveOperator` | definition matches paper exactly |
| `prop:adjacent-right-controls` | `TorusModel.connected_local_support_unique` | exact finite calculation as stated in paper |
| `prop:simultaneous-history-coframe` | `TorusModel.simultaneous_finite_retention` | simultaneous finite retention proved exactly |
| `prop:history-hypercharge` | six hypercharge declarations | all conditions and anomaly terms match exactly |
| `lem:history-ratio-nonamplification` | `TorusModel.history_ratio_nonamplification_iterate` | pointwise nonamplification proved exactly |
| `num:model-density` | density value declarations | numerical values computed exactly in Lean |
| `nogo:partition-function-combinations` | `TorusModel.tested_partition_candidate_tradeoff` | exhaustive case split matches paper claim |
| `prop:periodic-transverse-projector` | `TorusModel.transverseProjector_eq`, `transverse_covariance_no_longitudinal` | star projection onto ker D and longitudinal vanishing proved exactly |
| `thm:polar-link-rp` | `TorusModel.reflectionPositive_map`, `compact_rp_sequence_has_rp_subsequence` | RP pushforward and compact convergent subsequence proved exactly |
| `prop:root-clock-seed` | `TorusModel.seed_cardinality_bounds`, `uniform_root_product` | cardinality bounds (4 ≤ card Z, equivariant ⇒ 7 ≤ card Z) and uniform root factorisation proved exactly |
| `thm:HD` | `TorusModel.SourceWitness.equal_window_occupancy`, `window_occupancy_lower_bound`, `infinitely_many_empty_windows` | independent-event product, union bound, and Borel–Cantelli recurrence all proved exactly |
| `lem:buffered-components` | `TorusModel.BufferedConnectivity.connected_along_overlapping_index_path` | connectivity from overlapping buffered boxes proved exactly |
| `thm:composite-nonidentifiability` | `TorusModel.CompositeNonIdentifiability.four_pair_obstruction` | four explicit witness pairs (RP sign, metric rank, gauge algebra, chiral content) constructed exactly |
| `lem:buffered-components` | `TorusModel.BufferedConnectivity.connected_along_overlapping_index_path` | abstract gluing theorem subsumes the paper's geometric specialisation |
| `prop:joint-history-clock-blocking` | `TorusModel.JointHistoryClock.orderedProduct_assoc`, `block_append` | ordered-product associativity and block-append = paper statement exactly |
| `thm:all-pair-history-marginal` | `TorusModel.allpair_history_marginal_scalar` | scalar finite-sum factorisation identity proved exactly |
| `prop:same-source-link-blocking` | `TorusModel.linkBlock_covariant`, `linkBlock_assoc`, `linkBlock_unitary`, `linkBlock_law` | covariant, associative, unitary, push-forward composition — all 4 algebraic properties match |
| `prop:commonIR` | `TorusModel.common_ir_physical_block_diagonal`, `finite_schur_minimum`, `schur_covariance_preserved_iff`, `schur_common_physical_covariance` | Fin 4 block diagonal + generic Schur complement covers full proposition |
| `thm:composite-nonidentifiability` | `TorusModel.CompositeNonIdentifiability.four_pair_obstruction` and 7 witness declarations | four-pair obstruction and fibre non-recovery witnesses proved exactly |

### Finite Rayleigh comparison

`TorusModel.VariationalRayleighSqueeze.minimum_le_of_pointwise_energy_le` proves the order of two attained variational minima from pointwise energy domination. It formalises that inference only; the graph deletion and boundary-wiring comparisons establishing the paper's energy inequalities remain outside Lean.

### Buffered connectivity

`TorusModel.BufferedConnectivity.connected_along_overlapping_index_path` proves the abstract path-gluing step: if blocks overlap along an adjacent-index path and within-block connectivity holds, the union is connected. The paper specialises this to Euclidean diameter conditions, which are an instance of the abstract statement. Classified as exact. The probability estimates for the required box events remain separate.

### Finite moment nonclosure

The declaration `TorusModel.FiniteMomentNonidentifiability.second_moment_not_function_of_first` gives a two-site algebraic witness: two configurations have the same first power sum and different second power sums. It supports the finite-moment nonclosure discussion only. It does not prove the almost-sure conditional-law statement for the Poisson source, which still uses the positive-density and local-coordinate argument in the paper.

## Finite-to-continuum chain

For a supplied finite state space and energy, the finite Gibbs result proves normalization. Measurable blocking preserves the probability law, and successive push-forwards compose exactly. The declarations `TorusModel.FiniteGibbs.measure_isProbability`, `TorusModel.FiniteGibbs.blockMeasure_isProbability`, and `TorusModel.FiniteGibbs.blockMeasure_comp` state these facts. The analogous `TorusModel.Gibbs` results allow a general reference measure when its partition function is finite and nonzero. These are measure and blocking results; none derives the energy, reference measure, or block map from the unrestricted Poisson source. The additional finite theorem `TorusModel.SourceCompletion.pushWeight_identifiable_iff_observation_injective` closes the exact data-loss criterion: push-forward is injective on all finite real weights if and only if the observation map is injective. It still does not select a physical law.

The continuum implication then assumes tightness and reflection positivity of the approximating measures. `TorusModel.OS.tight_rp_sequence_has_rp_subsequence` gives a reflection-positive subsequential limit under those premises. `TorusModel.FiniteCompletion.remainder_summable` sums a remainder after a geometric bound with ratio below one has been supplied. `TorusModel.ConditionalContinuumCore.rp_subsequence_and_summable_ward_remainder` combines these implications. It does not prove the physical source satisfies their hypotheses.

| interface | what is proved | what remains for the physical source |
| --- | --- | --- |
| microscopic source and finite law | finite Gibbs normalization for a supplied energy | derive the state space, source law, action, state--field map, and transfer rule from one Poisson model |
| uniform control | finite coercivity and finite estimates in selected models | source-uniform stability, moment bounds, and tightness |
| reflection positivity | selected finite Gram and reflection calculations; abstract preservation under weak limits | reflection positivity and the required OS conditions for the unrestricted averaged source |
| renormalisation | exact composition of measurable finite push-forwards | a same-measure physical RG flow with scale-uniform bounds |
| sector retention | finite projection and Feshbach identities under their algebraic hypotheses | retention or summable correction of coframe, gauge, and chiral sectors along the physical flow |
| Ward identities | finite gauge identities and specified summable finite remainders | nonlinear continuum gravitational identities and source-derived cancellation bounds |
| homogenisation | comparison and finite geometric estimates | physical Poisson--Rips good-box probability, correctors, and homogenisation |
| physical limit identification | abstract subsequence and remainder implications | convergence of the target poles and two-, three-, and four-point vertices from the same source law |

The Lean keys attached to `prop:wilson-all-volume-state` certify the Gibbs normalization and finite blocking portions only. They do not certify reflection positivity; that part must be checked against its separate paper proof and physical hypotheses. The finite results therefore connect to the continuum statement through an explicit conditional interface, not through a completed source-to-continuum derivation.

## Interpretation rules

An exact key is evidence for the proposition printed by that declaration. A
supporting key may take a decisive estimate as a hypothesis. A conditional key
does not discharge the condition. A cited external theorem is tracked in the
paper's dependency analysis and is not silently converted into a Lean theorem.
Finite arithmetic and matrix records therefore support the corresponding finite
claims while leaving the source-to-continuum interfaces visibly open.

The current archived release is v1.1.0. Declarations added to the v2 source
tree are included in the correspondence inventory but require a future release
build and independent replay before they can be described as part of an archived
formal-verification release.

The new finite theorem `TorusModel.twist_sector_uniform_bound_of_local_relabelling` is compiled in the development tree but is not counted here: the canonical manuscript has no matching Lean marker yet. It proves only the algebraic transfer from blockwise bounds through sector-wise bijections to a uniform product estimate; it does not prove the Yang--Mills RG premise.

## Reproduction

From the repository root, regenerate the map and interface record with

```text
python scripts/freeze_prd_v2_interface.py --paper-root <path-to-prd_submission> --write
python scripts/sync_paper_lean_map.py
python scripts/check_frozen_interface.py
```

The generated files, rather than this explanatory document, are authoritative
for row counts, source hashes, and exact declaration names.
