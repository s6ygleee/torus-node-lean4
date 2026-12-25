# Source-to-finite-package boundary

## Purpose and scope

This report records what can be proved at the boundary between an observed raw
source and the finite package used by the torus-node model. It separates three
different statements that are often conflated:

1. a raw source determines a retained state or a field law;
2. a finite completion is mathematically well-defined once a selector is given;
3. the finite completion is forced by the unrestricted Poisson source and has a
   continuum limit.

The current formalisation proves finite algebraic statements of type (2), and
it proves a no-go result for type (1) when the observation map is not injective.
It does not prove type (3). No manuscript file is changed by this report.

## 1. The finite no-go at the raw-source interface

Let `obs : X -> Y` be the information retained from a source and let
`state : X -> Z` be the quantity that is to be reconstructed. If two distinct
source points `a` and `b` satisfy

\[
  a \ne b,\qquad \operatorname{obs}(a)=\operatorname{obs}(b),\qquad
  \operatorname{state}(a)\ne\operatorname{state}(b),
\]

then no function `rule : Y -> Z` can satisfy `rule (obs x) = state x` for every
`x`. The proof is simply that the same argument of `rule` would have to have
two different values. The theorem

`TorusModel.SourceCompletion.no_state_rule_on_noninjective_fibre`

formalises this statement for arbitrary finite types. Its Boolean instance is
given by

`TorusModel.SourceCompletion.constant_observation_no_recovery`.

The measure version is equally important. Two different point weights in one
observation fibre have the same push-forward weight. This is proved by

`TorusModel.SourceCompletion.pushWeight_point_of_fibre_all`.

The constant-observation example is recorded in
`TorusModel.SourceCompletion.constant_observation_pushforward_equal`, while
`constant_observation_distinct_dirac_measures` proves that the two original
point measures are nevertheless distinct. Thus a source law observed only
through a non-injective projection cannot, by itself, select a unique coframe
law, clock orientation, holonomy law, or completion. This is a structural
non-identifiability result, not a numerical failure of the present model.

The converse finite statement is also available. If `obs` is injective and the
target has a default element, then a state rule exists:

`TorusModel.SourceCompletion.state_rule_exists_of_injective`.

The rule agrees with the state on the image of `obs` and uses the default only
off that image. Consequently, injectivity is a sufficient finite selection
criterion, whereas non-injectivity is an obstruction to source-only recovery.
Neither assertion says that the physical Poisson observation is injective.

## 2. What the selected finite package contains

The finite package used in the current development can therefore be stated as
an explicit selector rather than as a consequence of the raw source. Its
components are:

* the canonical one-step support with 49 marks;
* the finite D4 move and history data;
* a selected quadratic form with one negative and three positive directions;
* a signed-clock law on the selected history fibre;
* a finite link map and its gauge action;
* a normalized finite measure and the declared finite action.

The formally packaged finite endpoint is
`TorusModel.FiniteRelationalReconstruction`. Its constructor theorem,
`TorusModel.finiteRelationalReconstruction`, proves exactly

\[
 |D_*|=49,\qquad
 (\operatorname{sig}_+,\operatorname{sig}_-)=(3,1)
\]

for the declared canonical support and declared quadratic form. The second
part is the finite signature theorem
`TorusModel.lorentz_signature`; it is not a derivation of the sign operator
from an unrestricted source.

The D4 source calculations give a more refined finite statement. In
`D4SourceStatements.lean`, `TorusModel.beta_one_exact` packages the selected
source-weight calculation: the distinguished axis is nonzero, the source
drift has zero spatial projection, and the axis-to-spatial eigenvalue ratio is
`15/13 > 1`. This proves the stated finite algebra for the declared weights.
It does not prove that the unrestricted Poisson law uniquely chooses those
weights or that `beta = 1` is the only admissible continuum scaling.

## 3. Signed clock: exact finite selection law

The signed clock is a finite law once the root weights and the clock function
`q` are specified. The relevant exact results are:

* `TorusModel.SignedRootClock.product_iff_signed_masses` reduces the target
  product law to the signed masses of the two orientation sectors;
* `TorusModel.SignedRootClock.root_laws_for_target` gives the root and history
  laws required by the selected target;
* `TorusModel.SignedRootClock.uniform_root_product` proves the uniform product
  law when a visible clock mark is present;
* `TorusModel.SignedRootClock.uniform_iff_two_cubic_moments` characterises
  uniformity through the two cubic moment conditions;
* `TorusModel.SignedRootClock.clock_row_variation` gives the corresponding
  variation formula.

These results close the finite algebraic question: after the signed root
weights and `q` have been selected, the clock law and its balance conditions
are exact and checkable. They do not close the source-selection question.
In particular, the sign operator, the orientation convention, and the target
history law remain declared data unless an injective source map or an explicit
selection principle is added.

There is a further distinction relevant to time orientation.  The target
product law `symmetricClock q` assigns equal mass to the two orientation marks
at every nonzero clock magnitude.  It is therefore invariant under reversal
of the finite clock sign and has zero expectation for every odd orientation
observable.  The separate finite statement that the `beta=1` source drift
has a distinguished axis and eigenvalue ratio `15/13` does not by itself push
that drift into the symmetric clock mark: a measurable map intertwining the
two source observables and their probability laws would still be required.
The regular-torus Gaussian clock comparison and its finite-volume symmetry
obstruction are derived in
`PINNED_CLOCK_EXACT_GAUSSIAN_DECOMPOSITION.md`; those results do not identify
the graph edge field with the finite root-clock mark.

That report also rules out one simple identification: a constant oriented
drift on a periodic torus is divergence-free and lies entirely in the cycle
space of the incidence operator.  Its pinned-clock minimizer is `T_*=0`, so
it cannot be the gradient of a periodic scalar time coordinate.  A cut,
covering-space coordinate, boundary twist, or other map may be possible, but
none is part of the finite root-clock theorem and each would require its own
source-law calculation.

## 4. Gauge links: what is proved and what is not

For a finite group-valued link law, the block of two consecutive links is the
ordered product. The following finite facts are proved in `LinkBlocking.lean`:

* `TorusModel.linkBlock_covariant`: local frame changes cancel at the
  intermediate endpoint;
* `TorusModel.linkBlock_assoc`: successive blocking is associative;
* `TorusModel.linkBlock_unitary`: a product of unitary links is unitary;
* `TorusModel.linkBlock_law`: the blocked law is the push-forward of the
  original source law under the composite block map.

The finite action also contains the usual gauge transformation calculation;
`TorusModel.plaquette_gauge_transform` and
`TorusModel.plaquette_observable_invariant` establish the corresponding finite
plaquette invariance. The strong-sector arithmetic theorem
`TorusModel.source_wilson_coefficient_pos` proves positivity of the displayed
finite coefficient.

Together these results show that a selected finite link system is internally
consistent under gauge transformation, blocking, and finite push-forward. They
do not show that the raw torus relation kernel generates the link variables,
their measure, or the low-energy gauge group. That missing implication is
exactly the gauge part of the source-completion problem.

## 5. Minimal additional selection rule

The smallest finite assumption that makes the package a well-defined selected
completion can be stated as follows.

**Finite completion selector.** Choose a measurable or finite observation map
whose retained state map is injective on the selected relation domain, or give
an explicit selector on every non-injective fibre. On the selected domain also
specify:

1. the 49-mark support and its normalized finite weight;
2. the D4 move/history fibre and the signed clock function `q`;
3. the quadratic form and its orientation convention;
4. the group-valued link map with covariance and unitarity;
5. the finite action and normalization.

The selector must also fix the coframe's absolute scale if dimensionful
lengths or masses are to be inferred.  Symmetry, locality, full rank, Gram
positivity, and Lorentz signature leave a continuous positive rescaling
freedom: `E -> r E` preserves those properties while sending both induced
quadratic forms to `r^2` times their original values.  The associated
source-induced coframe laws are distinct for different `r` whenever the
coframe is full rank almost surely; the proof is given in
`COFRAME_SCALE_NONIDENTIFIABILITY.md`.  A volume normalization or a proved
scale-selecting source action can remove this freedom, but either is extra
input beyond the listed structural conditions.

Under these data, the preceding Lean results provide the finite support,
signature, clock identities, link covariance/unitarity, blocking law, and
finite positivity statements. The selector is an additional model principle;
it must not be described as a theorem of the raw source. If a physical
interpretation requires a unique completion, the selector must be justified by
an independent principle such as symmetry, locality, stability, minimality,
or a demonstrated universality class. These principles can restrict the
candidate set, but they do not by themselves prove that the set is a singleton.

## 6. Remaining source-to-continuum gap

The finite selector does not imply any of the following:

* that the unrestricted Poisson source induces the selected coframe law;
* that the signed clock survives the renormalisation flow with its orientation;
* that the selected link law is generated rather than inserted;
* tightness and equicontinuity of the source observables;
* homogenisation of the coframe Gram field;
* reflection positivity and the full Osterwalder--Schrader hypotheses;
* nonlinear Ward identities for the continuum metric;
* convergence of poles and vertices to the claimed continuum fields.

Accordingly, the exact status is:

| Layer | Result | Status |
|---|---|---|
| Raw observation with non-injective fibres | Distinct states and source weights can have identical observations | Proven no-go |
| Injective finite observation | A state rule exists on the image | Proven finite theorem |
| Selected finite completion | 49 support, `(3,1)` signature, signed-clock identities, and finite link covariance/unitarity | Proven under declared data |
| Unrestricted Poisson source | Unique coframe, clock, and link law | Not proved; structurally non-identifiable without extra data |
| Continuum theory | Tightness, homogenisation, RP, Ward identities, pole/vertex convergence | Conditional/open |

The report therefore closes the finite selection boundary as far as the current
formalisation permits, while preserving the distinction between a declared
finite completion and an independently derived continuum physical theory.

