# Local gauge invariance and the Higgs selection rule in the Gibbs state

## Setting

Use the fixed-coupling infinite-volume bosonic gauge-Higgs state whose
existence is established in HIGGS_FIXED_COUPLING_GIBBS_EXISTENCE.md.
At each vertex H_x is a finite-dimensional complex representation
space, and every link U_xy belongs to a compact group K with normalized
Haar measure. Assume the link representation on H is unitary, the
edge action is the declared covariant norm

    kappa_H/2 ||H_y-U_xy H_x||^2,

and the onsite potential is gauge invariant. The positive quartic
ensures finite local normalizers. The gauge action may include the
positive-mass induced determinant and gauge-invariant Wilson loops.

## Theorem: every DLR state is locally gauge invariant

For any finite vertex set S and any choices g_x in K at x in S, put
g_x=1 outside S and transform

    H_x -> g_x H_x,
    U_xy -> g_x U_xy g_y^(-1).

Every DLR Gibbs state for this specification is invariant under this
transformation. In particular, if the representation carried by H_x
has no invariant vector, then

                         E[H_x]=0.                    (1)

This conclusion holds at every finite coupling and every positive
quartic strength. It does not exclude gauge-invariant long-range order
or a Higgs phase characterized by gauge-invariant observables.

## Proof

Let F be the union of all links incident to S and all Higgs coordinates
at vertices of S. Local finiteness makes the set of changed links finite.
The local conditional law on F has reference measure equal to the
product of normalized Haar measures on its links and Lebesgue measures
on its Higgs coordinates.

The transformation is a product of left/right translations in K on
links and unitary linear maps on Higgs coordinates. It therefore
preserves this reference measure. Each covariant edge difference is
unchanged:

 H_y^g-U_xy^g H_x^g
       =g_y(H_y-U_xy H_x).

The onsite potential is invariant by hypothesis. Each gauge holonomy
around a closed loop changes by conjugation at its base point, so its
trace and every closed-walk determinant term are unchanged. Loops not
meeting F are unchanged; the absolutely convergent sum of the other
loops remains invariant term by term. Thus the local conditional energy
is invariant under the change of variables, and its normalized kernel
is invariant for every fixed exterior configuration.

For any bounded measurable local observable O, the DLR identity and
this kernel invariance give

    E_nu[O(g.H,g.U)]
      =E_nu[gamma_F(O o T_g)]
      =E_nu[gamma_F(O)]
      =E_nu[O].

This proves local gauge invariance of every DLR state. For a one-point
Higgs vector, invariance under the gauge group acting at x implies that
its expectation lies in the invariant subspace of the representation.
If that subspace is zero, equation (1) follows.

For example, the defining doublet of SU(2) has no invariant vector:
the central element -I acts as minus the identity, so an invariant v
must satisfy v=-v and hence v=0. Adding a U(1) phase does not create an
invariant vector. The same argument applies to any nontrivial charged
irreducible representation.

## Ward identities

For every bounded local O and every finite-support gauge transformation,

    E_nu[O o T_g]=E_nu[O].

If O is continuously differentiable in finitely many variables and
its derivatives are integrable under the Gibbs state, differentiation
along a one-parameter subgroup yields the corresponding infinitesimal
Ward identity. Repeated differentiation is justified when the needed
derivatives have integrable bounds. The symmetry statement itself
requires no differentiation and remains valid for bounded measurable O.

## Scope boundary

The theorem proves local gauge symmetry in the fixed-mass bosonic
gauge-Higgs Gibbs state. It does not prove a nonzero gauge-invariant
Higgs condensate, electroweak symmetry breaking in the physical sense,
the continuum Ward identities, or the electroweak mass gap. It also
does not cover the signed chiral determinant. Those require additional
control of the full fermionic functional and the source-to-continuum
limit.
