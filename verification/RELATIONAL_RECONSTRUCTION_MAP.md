# Relational reconstruction map

This note fixes the meaning and scope of the phrase *relational
reconstruction*.  It is a description of the finite maps already present in
the formal development; it is not an additional theorem claiming a unique
continuum theory.

## The map

The proposed chain is

\[
  \text{torus source data}
  \longrightarrow (D_4\text{ moves},\;S_4\text{ history})
  \longrightarrow \text{state--field data}
  \longrightarrow \text{finite quadratic form}
  \longrightarrow \text{candidate spacetime observables}.
\]

At the finite level the arrows have the following precise meaning.

1. A finite source configuration supplies the declared one-step alphabet and
   its history/clock support.  The cardinality statement is
   `TorusModel.canonicalOneStepSupport_card`.
2. The (D_4) chart is the explicit coordinate map
   `TorusModel.d4ChartCoordinates`.  Its compatibility with the area and
   determinant valuations is checked by the corresponding `D4` declarations.
3. The state--field layer assigns finite fields and a quadratic form to the
   selected completion.  Positive Gram inequalities are finite algebraic
   statements; they do not identify a unique source law.
4. The displayed signature is the chosen finite form
   `TorusModel.lorentz_signature`, with three positive and one negative
   directions.  This proves the signature of that form, not the emergence of
   a dynamical Lorentzian metric from the unrestricted source.
5. The measure-invariance statement
   `TorusModel.poisson_lorentz` expresses invariance of an expectation under a
   measure-preserving transformation.  It is the measurable core of the
   relational-diffeomorphism discussion.

## What is and is not reconstructed

The finite chain supports the following restrained statement: relational
data can be mapped to a finite (D_4) chart, a finite history algebra, and a
candidate quadratic form whose selected signature is Lorentzian.  This is the
kinematic content of relational reconstruction.

It does **not** yet prove that the unrestricted Poisson source uniquely
determines the state--field map, the coframe law, gauge holonomies, or a
continuum metric.  Those require a source-to-finite identification, tightness
and renormalisation estimates, and the continuum Ward/reflection conditions.
The gauge-link holonomy is an additional field degree of freedom; it is not
the same question as the connectivity/percolation condition usually denoted
(S).

Consequently, the phrase may be used in the paper for the finite kinematic
construction, provided that “unique continuum reconstruction” is reserved for
an open problem.  Hecke density/equidistribution, when mentioned, is an
external mathematical input and must not be presented as a Lean-proved part
of this chain.

## Status

The finite coordinate, cardinality, signature, and measure-invariance
components have formal counterparts.  The source-selected coframe law,
source-selected holonomy law, and source-to-continuum arrow remain
conditional or open.  The cuboctahedral cycle-count calculations belong to
older comparison branches and are not a replacement for the canonical
(D_4) finite completion.

## Identifiability boundary

The finite source-to-observation interface has an exact criterion.  The
declarations `TorusModel.SourceCompletion.no_state_rule_on_noninjective_fibre`
and `TorusModel.SourceCompletion.pushWeight_point_of_fibre_all` show that a
non-injective observation can identify neither a retained state nor its full
finite push-forward law.  Conversely,
`TorusModel.SourceCompletion.state_rule_exists_of_injective` and
`TorusModel.FinitePushforwardQuadratic.pushWeight_injective_of_injective_map`
show that an injective observation recovers the state rule and source weights.
The physical source-to-finite arrow is therefore reduced to proving
injectivity of the actual source observables, or explicitly adding enough
observables to obtain it.  The canonical finite completion does not by itself
prove this property for the unrestricted Poisson source.
