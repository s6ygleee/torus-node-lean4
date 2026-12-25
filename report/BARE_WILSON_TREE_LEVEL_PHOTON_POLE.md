# Massless pole of the quadratic bare U(1) Wilson action

## Statement

On a periodic hypercubic lattice, expand the declared U(1) Wilson action

 S_W=beta_1 sum_(x,mu<nu) [1-cos(theta_(mu nu)(x))]

about the trivial connection, writing U_mu(x)=exp(i A_mu(x)). At
quadratic order, for every nonzero lattice momentum p, the transverse
inverse propagator is

                   beta_1 hat(p)^2,
 hat(p)_mu=exp(i a p_mu)-1.

Thus the tree-level transverse propagator is

                   [beta_1 hat(p)^2]^(-1),

and as p->0, hat(p)^2=a^2|p|^2+O(a^4|p|^4). This is an exact
massless pole in the quadratic approximation of the already declared
bare Wilson term. No photon mass term is generated at this order.

## Derivation

The oriented plaquette angle is the lattice curl

 theta_(mu nu)(x)=Delta_mu A_nu(x)-Delta_nu A_mu(x),
 Delta_mu A(x)=A(x+a e_mu)-A(x).

Since 1-cos t=t^2/2+O(t^4), the Hessian action is

 S_W^(2)=beta_1/2 sum_(x,mu<nu)
              |Delta_mu A_nu-Delta_nu A_mu|^2.          (1)

Use the unitary discrete Fourier transform on the periodic lattice.
The Fourier multiplier of Delta_mu is hat(p)_mu. The quadratic matrix
in the four vector components is

 K_(mu nu)(p)=beta_1[hat(p)^2 delta_(mu nu)
                        -hat(p)_mu hat(p)_nu^*],         (2)

where hat(p)^2=sum_mu |hat(p)_mu|^2. Direct substitution shows
K(p)hat(p)=0; this is the exact longitudinal gauge zero mode. If
hat(p) is nonzero and A is transverse,
sum_mu hat(p)_mu^* A_mu=0, then (2) gives

 K(p)A=beta_1 hat(p)^2 A.

Adding the standard quadratic covariant gauge-fixing term
beta_1/(2xi)|sum_mu hat(p)_mu^*A_mu|^2 changes only the longitudinal
eigenvalue to beta_1 hat(p)^2/xi. Inverting the gauge-fixed matrix
therefore gives

 C_(mu nu)(p)=1/[beta_1 hat(p)^2]
      [delta_(mu nu)-(1-xi)hat(p)_mu hat(p)_nu^*/hat(p)^2].

The transverse eigenvalue remains beta_1 hat(p)^2. Finally,
|exp(iap_mu)-1|^2=4sin^2(ap_mu/2), so

 hat(p)^2=a^2|p|^2+O(a^4|p|^4)

for fixed physical p as a->0. This proves the stated quadratic massless
pole and agrees with the classical F^2 coefficient in
BARE_WILSON_CLASSICAL_CONTINUUM_LIMIT.md.

## Scope boundary

This is a Hessian calculation around U=1. It proves the absence of a
mass term in the bare quadratic operator and the free tree-level pole.
It does not prove that the normalized interacting Wilson measure has
a massless photon, that the induced determinant preserves the pole,
or that the Poisson-source averaged measure satisfies reflection
positivity. Those questions require control of the interacting measure,
including its closed-walk contribution and continuum limit.
