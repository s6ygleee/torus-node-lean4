# Local gauge invariance of every fixed-mass DLR state

## Theorem

Let G be any countable locally finite graph, K a compact subgroup of
U(r), and let the link measure be the positive-mass closed-walk Gibbs
specification of CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md. The same
statement holds after adding any summable gauge-invariant Wilson-loop
interactions allowed by ACTION_BOUNDARY_BRIDGE_COMPLETION.md.

Then **every** DLR Gibbs state for this specification is invariant under
every gauge transformation supported on a finite vertex set. No choice
of boundary condition, translation invariance, uniqueness, or averaging
over graph environments is required. In particular the measurable O1
state selected in POISSON_GIBBS_AVERAGE_COMPLETION.md is samplewise
locally gauge invariant, so its configuration average is also locally
gauge invariant.

This is an exact fixed-mass lattice symmetry statement. It is not a
continuum Ward theorem and says nothing about gravitational
diffeomorphisms.

## Proof

Let S be a finite set of vertices. Since G is locally finite, the set
F of all unoriented edges with at least one endpoint in S is finite.
Choose g_x in K for x in S and set g_x=identity outside S. Define
the link transformation

 U_xy -> U_xy^g = g_x U_xy g_y^(-1).

For any closed walk w, the factors g at consecutive vertices cancel;
its holonomy is conjugated by g at its base vertex. Therefore
Re tr U_w^g=Re tr U_w. Every loop term in the energy is invariant,
including loops which enter and leave S many times. The allowed Wilson
terms have the same property.

Every link changed by this transformation belongs to F. Conditional
on all links outside F, the local specification has density

 gamma_F(dU_F|xi) proportional to exp[-b H_F(U_F,xi)] dHaar_F.

The map U_F -> U_F^g is a product of left and right translations in K,
so it preserves normalized product Haar measure. The preceding loop
calculation gives H_F(U_F^g,xi)=H_F(U_F,xi); outside links are unchanged.
Hence gamma_F is invariant under this transformation for every fixed
exterior xi.

Let nu be any DLR state, and O any bounded measurable observable.
Because the transformation only changes coordinates in F, the DLR
identity yields

 E_nu[O(U^g)]
   = E_nu[ gamma_F(O o T_g) ]
   = E_nu[ gamma_F(O) ]
   = E_nu[O(U)].

The middle equality is the invariance of the finite conditional kernel.
Thus the probability law is invariant under every such T_g. This proves
the theorem for all DLR states, not merely limits obtained by a chosen
exhaustion.

If an observable transforms in a nontrivial representation at a vertex,
average it over the gauge group at that vertex. Haar averaging projects
onto the invariant subspace. Invariance of nu implies that its expectation
equals the expectation of this projection; for a charged scalar with no
invariant component, the expectation is zero. This is the finite-mass
local gauge-symmetry selection rule, often called Elitzur's theorem.

## Ward identities in the infinite-volume state

For bounded local observables O and a finite-support gauge transformation,
the exact consequence is

                 E_nu[O o T_g]=E_nu[O].

If O depends smoothly on finitely many link coordinates, differentiate
this identity along any one-parameter subgroup of K; boundedness on the
compact finite link space permits differentiation under the integral.
Repeated differentiation gives the corresponding expectation Ward
identities, with the usual derivatives of the observable's gauge orbit.
These identities do not require differentiating the partition function
or exchanging an infinite-volume limit with a derivative.

They are identities for local gauge transformations in the selected
Gibbs state. They do not imply decay of gauge-invariant correlations,
masslessness of the photon, or reflection positivity.

## O1 Poisson average

The measurable selection is locally gauge invariant for each admissible
node configuration by the theorem. Therefore

 Q(domega,dU)=P(domega)nu_omega(dU)

obeys the same identity after integrating over omega, since the
transformation acts only on link variables at fixed omega. The node
marginal remains P. This is not a matter-weighted tilt of the Poisson law.

No translation-covariant selection is needed for this gauge identity;
no spatial symmetry of the selected joint law follows from it.

## Scope boundary

The proof uses compact link variables, normalized Haar measure,
positive normalized conditional densities, and a loop/local Wilson
action invariant under vertex gauge transformations. It does not extend
without further work to a signed fermion determinant, noncompact fields,
or a conditional functional with zero/complex normalization. It also
does not prove that the source's Poisson construction generates these
links; it proves what follows once the declared link specification is
used.

The continuum consequences remain open: preservation of the Ward
identities under the light-mass scaling, tightness and homogenization,
identification of the F^2 coefficient, and the physical Wilson photon
pole. The corresponding nonlinear gravitational Ward identity concerns
different transformations and is untouched.
