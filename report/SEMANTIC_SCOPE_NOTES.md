# Scope of the PRD v2 paper--Lean correspondence

The numbered-statement index covers 187 definitions, hypotheses, theorems,
lemmas, propositions, constructions, numerical statements and no-go results
in the main paper and appendices. The abstract and conclusion are separately
indexed in [HEADLINE_CLAIM_SCOPE.md](HEADLINE_CLAIM_SCOPE.md). The inventory
does not claim that every sentence, equation, figure or physical
interpretation has a Lean counterpart.

The three named axioms are inputs rather than proof claims. Axiom I supplies
the marked cover and modular identification; finite Lean coordinate declarations
do not derive the physical quotient. Axiom D supplies the Grassmann generators
and finite Berezin integration; its infinite-volume state is not formalised.
Axiom M supplies the dynamical metric and measure; finite relabelling lemmas
do not construct that gravitational measure or its continuum action.

An exact key means that the cited declaration proves the finite statement
under the assumptions in its Lean type. A finite or conditional core proves
a specified part under explicit premises. A supporting key proves a
narrower lemma used in the paper proof. A blank key means that no Lean
counterpart is claimed. An open hypothesis is not formalised as a proof.

| Paper statement | Formal declaration proves | Remaining paper-level step |
|---|---|---|
| Reflection positivity of the finite certification lattice (thm:RP) | Non-negativity of a finite Gram quadratic form (TorusModel.FiniteCompletion.gram_quadratic_nonneg). | The directly periodized D4 graph, invariant product reference law, fixed boundary variables, local factorisation and gauge marginal are paper-level arguments; the canonical pinned-clock/Wilson action is not covered by this theorem. |
| Annealed reflection positivity on a reflected fixed graph (thm:annealedRP) | Integration of an already nonnegative reflected integrand (TorusModel.annealed_RP). | The paper proves the fixed-graph Gaussian crossing-kernel result under self-reflected crossing bonds, reflected independent nonnegative couplings and positive mass; it is not a Lean theorem. The unrestricted Poisson Rips law remains open. |
| Projected finite coframe Ward identity (cor:finite-projected-ward) | No Lean counterpart. | Conditional expectation of the finite source Ward identity gives a distributional push-forward equation for the selected coframe law; pathwise closure, locality, nonlinear symmetry and continuum passage remain open. |
| Minimal local right controls (prop:adjacent-right-controls) | Uniqueness of connected position-local support (TorusModel.connected_local_support_unique). | Exchange-Laplacian gap, commutants and Lie closures. |
| Stability of the wave--geometry Hamiltonian (prop:wavestab) | The lower bound and equality condition for the shape function (TorusModel.wave_shape_lower_bound, TorusModel.wave_shape_eq_two_iff). | Self-adjointness, compact resolvent, ground state, Born--Oppenheimer Hessian and vertex. |
| Common logarithmic area response (prop:waveuse) | The derivative of the declared torus wave law with respect to log area (TorusModel.wave_law_area_bath_coupling). | Equality of absolute move amplitudes and the common bath profile needed for constant J_ij are additional finite-model conditions. |
| Centred clock topology (thm:canonical-clock-tightness) | TorusModel.clock_continuum_energy_nonuniform proves a scalar energy-divergence comparison. | The paper separately proves mean-square convergence to zero in the negative-order Sobolev space H^-s for every s>0; the interacting source law is outside that theorem. |
| D4 area chart (prop:d4chart) | TorusModel.D4.d4_chart_compatibility_full proves an algebraic relation between declared valuations. | The identification of the Hadamard chart with the physical area and shape coordinates is proved in the paper, not in Lean. |
| D4 quartic dispersion (lem:D4quartic) | TorusModel.D4.d4_cosine_quartic_term_exact and related declarations prove a finite polynomial identity. | The cosine Taylor expansion and its analytic remainder are proved in the paper, not in Lean. |
| Classical history marginal and coherent lift (thm:all-pair-history-marginal) | TorusModel.allpair_history_marginal_scalar and allpair_prefix_energy_perm_invariant prove scalar factorisation and prefix invariance. | The paper constructs one positive common tail vector and its identity channel. Classical tail probabilities do not determine phases or the physical quantum blocking channel. |
| Finite physical-time lift (thm:S2lift) | TorusModel.physical_time_lift proves linearity of the lifted operator defect. | The exact Euclidean-operator-norm bound with constant sqrt(24) and the O(u) finite-family limit are paper proofs. A microscopic infrared blocking identification is not established. |
| Maxwell form (thm:maxwell) | A permutation-invariant diagonal quadratic on four coordinates (TorusModel.D4.diagonalQuadratic4_perm_isotropic_explicit). | The full invariant form on six bivector components is proved in paper; the distributed group average and heavy-link Schur fit are numerical cross-checks, not Lean proofs or exact coefficient certificates. |
| Gauss-law implication (lem:GL) | An abstract contradiction under covariance lower-bound and directional-projection premises (TorusModel.GaussLaw.massless_of_lower_bound). | The distributed D4 rank and projector calculations use floating-point tolerances and sampled momenta; their exact limits and the covariance lower bound remain unproved for the physical law. |
| Rank-one energy identity (lem:HWD) | The quadratic evaluation identity at a specified vector (TorusModel.RankOneDefect.rank_one_energy_update). | Full re-minimisation after enlarging the feasible space needs positivity and orthogonality to the previous tangent, or a separate Schur complement. |
| D4 coexact symbol counterexample (prop:d4-coexact-symbol-counterexample) | No Lean counterpart; an exact integer Laurent-polynomial certificate checks the corrected Fourier incidence. | It refutes the cubic lower-bound transfer for the actual root-link one-cochain operator. |
| Periodic D4 coexact bound (thm:d4-coexact-uniform) | No Lean counterpart; an exact finite incidence certificate checks the combinatorial premises. | The paper proves the all-volume local-complex estimate sin^2(pi/L)/192 analytically. It is not a Poisson-source compactness result. |
| Villain photon (thm:villain) | A Gauss-law contradiction under abstract submodule assumptions (TorusModel.GaussLaw.villain_massless). | Identification of the D4 Villain measure, the numerical threshold and cluster estimate. |
| Chiral representations and anomaly conditions (thm:generations) | TorusModel.anomaly_traces_three_generations and TorusModel.charge_quantization prove assigned-charge linear/cubic hypercharge sums and one-sixth arithmetic. | Mixed and global anomalies, Green--Schwarz factorisation, the chiral index and the selection of three generations are paper-level calculations, premises or open source-selection questions. |
| Strong-sector structure (thm:strong) | The one-loop arithmetic coefficient for six flavours (TorusModel.su3_one_loop_six_flavours). | Reisz conditions, induced-action limit, reflection positivity and nonperturbative dynamics. |
| Marked-Poisson rotor reflection positivity (thm:KLRP) | Positivity of a finite cosine Gram kernel (TorusModel.rotor_gram_kernel_posSemidef). | Positive spectral representation, marked-Poisson integration and infinite-volume passage. |
| Hecke cosets and D4 moves (prop:heckeD4) | Selected finite coset cardinalities (TorusModel.hecke_projective_line_counts). | The group isomorphism, module/commutant comparison and physical interpretation. |
| Gravitational normalisation (prop:kappa) | Logarithmic sensitivity of a specified induced coefficient versus a constant (TorusModel.induced_newton_log_sensitivity, TorusModel.constant_newton_log_sensitivity). | Source derivation of Newton's constant, dipole and entropy values. |
| Hypercubic periodic Wilson state (prop:wilson-all-volume-state) | TorusModel.Gibbs.measure_isProbability and block lemmas prove finite normalisation and composition only. | The paper proves an invariant RP DLR subsequential state by even periodic hypercubic tori. This state is not identified with the extreme zero-boundary D4 state used in the current-sector discussion. |
| D4, induced-action and Poisson current limits (thm:d4-driver, thm:d4-driver-induced, thm:poisson-driver) | No Lean counterparts. | The paper proves conditional characteristic-function implications from explicit Gibbs-state, coefficient and covariance premises. Driver's external theorem proves the hypercubic local comparison only. The D4 extreme state, uniform induced-walk estimates and Poisson Palm/sample control remain open; a current limit would not prove full source reflection positivity or photon masslessness. |
| Finite completion separation (prop:minimal-completion-data) | TorusModel.minimalCompletionWitness_separates proves distinct declared finite witness values. | The paper gives examples of independently variable slots in a broad finite package class. Lean does not construct the physical Gaussian, coframe or chiral comparison packages, and neither paper nor Lean proves minimality within completions already constrained to have reflection positivity, dynamical coframe and chiral matter. |
| Periodic coexact compactness (thm:periodic-rellich) | TorusModel.periodic_fourier_tail_bound proves a finite weighted Fourier-tail inequality. | The paper proves compactness for a declared cubic comparison symbol under a uniform scaled-energy premise. The actual D4 coexact operator has a separate weaker all-volume bound, without a Lean counterpart. Neither result establishes Poisson-source compactness. |
| Einstein form and metric dynamics (thm:gravity, thm:dynGR) | No Lean counterpart for either full theorem. | Axiom M, local covariant two-derivative limit, positive nonzero continuum Einstein coefficient, same-metric matter coupling and full Osterwalder--Schrader continuation remain premises. Lovelock permits a zero Einstein coefficient. |
| Acoustic coframe residue (thm:vector-residue) | No Lean counterpart. | Conditional on a reduced physical Hilbert space, gradient Hessian factorisation, positive bond form, acoustic bound and covariance representation. The selected interacting coframe limit is open. |
| Restricted gravitational crossing kernel (prop:GRP) | Finite Gram positivity (TorusModel.reflection_gram_kernel_posSemidef). | One edge--triangle crossing kernel is not full gravitational reflection positivity; other tested embeddability crossing kernels fail. |
| Poisson cell limit and exact-sector projection (thm:Q1, thm:Q3minus) | Q1 has no Lean counterpart; TorusModel.per_sample_lower_bound proves only a scalar implication under an assumed energy estimate. | Stationary subadditive corrected face-cochain process, negligible random boundary cost, local tiling and flux moments remain premises. The lower bound on projection to im d1 gives an upper, not lower, bound for finite Gaussian dual-flux covariance beta times projection to ker d1*. |
| Matching projection and occupancy (thm:Q3plus, thm:HD) | No Lean counterpart. | Q3plus assumes a separate coexact Gamma-liminf. HD proves exact finite-window Poisson occupancy and shows fixed-cube all-space occupancy fails almost surely at every finite intensity; it does not close percolation filling or a photon limit. |

The electroweak Gaussian statement (thm:EWCgauss) derives a
Combes--Thomas decay estimate in the paper under the stated finite-range
and uniform row/column-sum bounds. Its Lean counterpart packages the
decay as a certificate assumption and does not establish those bounds
for the charged-W operator. The source-to-continuum statement
(thm:source-continuum) has formal finite and subsequence components,
while normal convergence, invertibility and cancellation of the
transported Ward defect remain paper hypotheses.

The [formal scope differences](FORMAL_SCOPE_DIFFERENCES.md) note records 36 reclassified statements: 33 supporting results, one without a Lean counterpart and two finite-core downgrades, and clarifies the scope of 13 retained finite or conditional cores.

The present correspondence contains 8 exact finite counterparts, 43 finite or conditional cores, 75 supporting formal results, 54 statements without a Lean counterpart, and 7 open hypotheses. One hundred and twenty-six statements carry at least one Lean key, using 238 distinct declarations. Seven Comparator challenges cover selected statements only. These are correspondence classifications, not a claim of a completed v2.0.0 independent-kernel verification run.

## Finite cores and infrared premises separated after source comparison

- Lemma III.19 (history density-ratio non-amplification): the paper proves the finite Radon--Nikodym statement by conditional expectation. TorusModel.history_ratio_nonamplification_iterate formalises a pointwise positive-kernel interval inequality for arbitrary finite functions. It is a finite core, not an exact formalisation of the measure-theoretic lemma.
- Theorem VIII.10 (Gaussian dual flux): the finite covariance beta times the orthogonal projection onto ker d1* has a direct coordinate proof in the paper and no Lean counterpart. A stationary Poisson Fourier limit, its uniform infrared lower bound, directional constraint projection and field-strength identification remain explicit premises. The former scalar/cochain spectral identification fails on the exact five-point Rips counterexample in the distributed calculation data.
- Theorem XVII.1 (confinement window): Lean proves a finite-time scalar implication under an assumed area-law bound. The paper obtains a lower bound for the lower static-potential exponent V_- by taking a liminf; existence of the ordinary static-potential limit is not proved.
- Proposition XIII.1 (common physical block): The five lookup keys cover the diagonal example, an attained finite minimum, the difference of covariance matrices for any real observation map, and exact preservation when the transported coupling vanishes. The final key specializes this to the normalized physical projector using the reducing and support assumptions. Positivity of the full Hessian is assumed for the covariance comparison. The Gaussian marginal interpretation and cutoff-uniform estimates have separate standing.
- Theorem IV.3 (time axis): TorusModel.beta_one_exact computes weighted move moments and drift. The paper calls their ratio a jump second-moment coefficient; a diffusion process or scaling limit is not asserted by the declaration.
- Theorem XI.6 (polar-link reflection positivity): the mapped declarations transport positivity for selected real-valued observables and a compact subsequence. Complex link observables, all cylinder marginals, and verification of the source polar map are paper-level steps.