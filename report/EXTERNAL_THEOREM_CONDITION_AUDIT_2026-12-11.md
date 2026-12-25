# External theorem condition audit

This table records what each cited external result actually requires and what
has been established for the Torus--Node construction.  A citation does not
replace the model-specific verification of these hypotheses.

| Result | Conditions required for the intended use | Current status in this project |
|---|---|---|
| Reisz lattice power counting | A specified lattice action; translation invariance or a controlled finite-volume substitute; locality or sufficiently rapid decay of couplings; a regular lattice symbol with the required derivative bounds; and a non-degenerate quadratic propagator away from the stated exceptional modes. | Finite comparison actions have explicit symbols. The source-derived nonlinear action, uniform symbol bounds, and continuum transfer are not established. |
| Prokhorov compactness | A complete separable metric (or Polish/Radon) state space with the relevant Borel structure, a family of probability measures, and tightness of that family. | The abstract Lean extraction theorem is proved. Compact-containment/tightness for the physical finite-volume source family remains open. |
| Kolmogorov extension | Consistent finite-dimensional distributions on cylinder sets and a standard measurable state space (typically a standard Borel product); regularity is needed to obtain the desired path-space measure. | Finite marginals and finite normalizations exist for selected completions. Consistency and path-space regularity for the unrestricted source are not proved. |
| Osterwalder--Schrader reconstruction | Euclidean covariance, permutation/symmetry, reflection positivity, regularity/temperedness, and the clustering or vacuum condition needed for the chosen reconstruction statement. | Finite and selected comparison measures satisfy finite RP statements. The physical Poisson source, continuum cutoff removal, and full OS hypotheses are open. |
| Penrose--Pisztora local uniqueness | A precise supercritical continuum percolation model, its intensity and connection radius, the exact box and crossing events, and the theorem's scale and boundary conventions. | The comparison bond construction and external threshold input are recorded. The event identification, local-uniqueness transfer, and good-box tail for the physical Poisson--Rips walk are not all verified. |
| Lovelock classification | A local diffeomorphism-invariant action built from the metric (with the stated derivative order), the relevant spacetime dimension, and the absence or explicit treatment of torsion, extra fields, boundaries, and nonlocal terms. | The Einstein--Hilbert form is conditional on the induced continuum action satisfying these hypotheses. The source-derived action and its nonlinear Ward identity are open. |

## Consequence

The external results supply implication theorems only after the conditions in
the middle column are checked.  The current finite Lean certificates verify
algebraic or finite-measure substeps; they do not discharge the source-specific
analytic hypotheses listed above.

