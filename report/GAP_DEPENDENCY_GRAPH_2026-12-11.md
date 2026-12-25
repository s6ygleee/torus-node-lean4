# Dependency map for the remaining gaps

This map separates finite algebraic certificates from the additional source
and continuum statements needed for physical conclusions.

```text
raw torus relations
        |
        +--> non-identifiability witness
        |       (distinct completions can have the same push-forward)
        |
        +--> selected finite completion
                |
                +--> D4/S4 algebra, rank-ten covariance, finite signature
                +--> finite measure normalization
                +--> finite blocking and reflection-positive quadratic form
                +--> finite gauge/matter and charge identities

physical Poisson source
        |
        +--> source law for coframe and gauge links        [open]
        +--> good-box / isoperimetry / corrector estimates [open]
                    |
                    +--> QIP and homogenisation H_hom    [conditional]
                                |
                                +--> continuum metric and Maxwell form
                                +--> dynamical spin-two and Einstein coefficient

finite/comparison percolation S
        |
        +--> comparison bond percolation with external BJSS input [established]
        +--> transfer to physical Poisson--Rips walk                 [conditional]

finite reflection positivity
        |
        +--> finite blocked reflection bridge                  [established]
        +--> unrestricted-source RP and OS reconstruction       [open]

source-derived gauge links + chiral module
        |
        +--> low-energy gauge group uniqueness, Higgs/Yukawa    [open]
        +--> H1/H2/H3 physical nonperturbative gaps             [open]
```

## Interpretation

The finite results do not imply the arrows leaving the finite completion.  In
particular, a rank-ten covariance matrix is a finite nondegeneracy statement;
it does not prove that the corresponding coframe is a dynamical field.  A
comparison percolation theorem is not a corrector or homogenisation theorem.
Likewise, finite reflection positivity is not reflection positivity of the
unrestricted Poisson source.

The source-to-finite arrow has an additional exact boundary.  The generic
finite declarations `no_state_rule_on_noninjective_fibre` and
`pushWeight_point_of_fibre_all` prove non-identifiability whenever two source
points share an observation.  The converse declarations
`state_rule_exists_of_injective` and
`pushWeight_injective_of_injective_map` prove recovery when the observation is
injective.  Thus the physical source law must either produce an injective
observation or supply additional observables; no finite completion argument
can replace this source-level requirement.

The shortest remaining routes are therefore:

1. state a source law and prove its push-forward to the finite completion;
2. verify the Poisson--Rips good-box and volume-regularity hypotheses needed by
   a QIP/homogenisation theorem;
3. derive gauge links and the chiral module from that same source law;
4. only then attempt the continuum metric, Einstein coefficient, and H1--H4
   statements.

