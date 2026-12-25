# Directional Poisson shape coframe: exact inverse-moment threshold

## Construction and result

Under the Palm law of a homogeneous Poisson process of intensity `rho` on
`R^4`, let `Y_i=R_i U_i` be the ordered nearest-neighbour vectors, where
`U_i` are independent uniform directions on `S^3`.  For an integer `k>=4`,
define the directional shape matrix and its normalized coframe by

`C_k=sum_(i=1)^k U_i U_i^T`,
`ell=rho^(-1/4)`,
`E_k=ell*sqrt(4*C_k/k)`.

The square root is the positive symmetric square root.  Then `C_k` and
`E_k` are positive definite almost surely, their laws are orthogonally
equivariant, and

`E[C_k]=(k/4) I_4`,
`E[E_k E_k^T]=ell^2 I_4`.

There are constants `c_k,C_k'>0` and `t_0>0` such that

`c_k*t^((k-3)/2) <= P(lambda_min(C_k)<t)
                    <= C_k'*t^((k-3)/2)`

for `0<t<t_0`.  Consequently, for every `q>0`,

`E[lambda_min(C_k)^(-q)] < infinity` if and only if `q<(k-3)/2`.

The same threshold holds for `E_k E_k^T`, since it is a fixed positive
multiple of `C_k`.  Thus increasing `k` gives any prescribed finite inverse
moment order, while no finite `k` gives a deterministic ellipticity bound.

## Proof

### Rank, covariance, and locality

The first four independent continuous directions span `R^4` almost surely:
conditionally on any `j<4` independent directions, their span meets `S^3`
in a surface-null set, so the next uniform direction lies in that span with
probability zero.  Hence `C_k` is positive definite for every `k>=4`.
Isotropy gives `E[U_i U_i^T]=I_4/4`; summing proves the mean matrix.  Since
`E_k E_k^T=(4 ell^2/k) C_k`, the coframe normalization gives the second
identity.  The construction is determined by the first `k` nearest
directions, hence by source points within radius `R_k`.  Its stabilization
radius has the Poisson order-statistic tail

`P(R_k>r)=exp(-rho*v_4*r^4)
          sum_(j=0)^(k-1) (rho*v_4*r^4)^j/j!`.

Orthogonal transformations preserve neighbor ordering by radius and send
`C_k` to `Q C_k Q^T`.  Functional calculus for positive matrices gives
`sqrt(Q C_k Q^T)=Q sqrt(C_k) Q^T`, proving equivariance.

### Upper bound on the small-eigenvalue probability

Let `A` be the `4 by k` matrix with columns `U_i`, so `C_k=A A^T` and
`||A^T||<=sqrt(k)`.  For any fixed unit vector `v`, the scalar `v.U_i` has
density

`f(z)=(2/pi)*sqrt(1-z^2)`, `-1<z<1`.

In particular, `P(|v.U_i|<=a)<=C*a` for `0<a<=1/2`.  Take a deterministic
`delta`-net `N_delta` of `S^3` with at most `C*delta^(-3)` points.  Such a
net is obtained by taking a maximal `delta`-separated subset: disjoint
spherical caps of radius `delta/2` each have area at least `c*delta^3`.

If `lambda_min(C_k)<t`, there is a unit vector `v` with
`||A^T v||<sqrt(t)`.  Choose `v_0` in the net with
`||v-v_0||<=delta=sqrt(t/k)`.  Then
`||A^T v_0||<=2*sqrt(t)`, so every `|v_0.U_i|<=2*sqrt(t)`.  For each fixed
net point the probability of this event is at most `(C*sqrt(t))^k`, by
independence of the directions.  The union bound gives

`P(lambda_min(C_k)<t)
 <= C*(k/t)^(3/2)*(C*sqrt(t))^k
 <= C_k'*t^((k-3)/2)`

for sufficiently small `t`.

### Lower bound on the small-eigenvalue probability

The first three directions span a three-dimensional subspace almost surely.
Choose a unit normal `v` to that span.  Conditional on these first three
directions, the remaining `k-3` directions are still independent uniform
points on `S^3`.  The density `f` above is bounded below by a positive
constant near zero, so for sufficiently small `a`,

`P(|v.U_i|<=a | U_1,U_2,U_3) >= c*a`.

If all `k-3` remaining projections have magnitude at most
`a=sqrt(t/(k-3))`, then

`v^T C_k v=sum_(i=4)^k |v.U_i|^2 <=t`,

and hence `lambda_min(C_k)<=t`.  Conditional independence therefore yields

`P(lambda_min(C_k)<=t) >= c_k*t^((k-3)/2)`.

Changing constants handles strict versus non-strict inequalities.  Together
with the upper bound this proves the two-sided tail.

### Inverse moments

For a positive random variable `X`,
`E[X^(-q)]=q*int_0^infinity t^(-q-1) P(X<t) dt`, with the usual change of
variables in the layer-cake formula.  The two-sided tail is comparable to
`t^alpha` near zero, where `alpha=(k-3)/2`.  The integral near zero is finite
exactly when `q<alpha`, and diverges logarithmically at `q=alpha`.  This
proves the stated if-and-only-if criterion.

### Quantitative approach to the isotropic metric

Put `Q_k=(4/k)C_k`.  Since `X_i=U_i U_i^T` are independent,
`E[X_i]=I_4/4`, `||X_i||_F^2=1`, and `||E X_i||_F^2=1/4`.  Independence
and centering therefore give the exact error

`E[||Q_k-I_4||_F^2]=16*(1/k)*(1-1/4)=12/k`.

For `0<delta<1`, if every eigenvalue of `Q_k` lies in
`[1-delta,1+delta]`, the one-point Gram matrix
`E_k E_k^T=ell^2 Q_k` has those relative ellipticity bounds.  Conversely,
failure of that event
implies `||Q_k-I_4||_F>=delta`.  Markov's inequality gives

`P(spectrum(Q_k) not contained in [1-delta,1+delta])
 <= 12/(k*delta^2)`.

Moreover, the entrywise strong law of large numbers gives
`Q_k -> I_4` almost surely as `k -> infinity`; continuity of the positive
matrix square root then gives `E_k -> ell*I_4` almost surely.  This is a
large-neighbour isotropisation result for the candidate family.  It is not
a fixed-radius or fixed-range continuum limit: the stabilization radius
`R_k` grows with `k`, and the limiting coframe is flat and positive
definite, with no Lorentzian time direction.

For the intensity-one Rips radius `3/2`, the choice `k=8` gives inverse
Gram moments for every `q<5/2`, including `q=9/4`.  The probability at a
Palm point that all eight defining neighbours lie within the Rips radius is
exactly

`P(R_8<=3/2)=1-exp(-lambda_R)
             sum_(j=0)^7 lambda_R^j/j!`,
`lambda_R=81*pi^2/32`.

Direct floating-point evaluation gives approximately `0.99997678`.  This
number is a one-point diagnostic, not an interval certificate.  The
complementary event has positive probability, and the neighbor events at
different Poisson points are dependent.  Thus this calculation does not
prove a percolating good-box event or uniform Rips support; it only supplies
an explicit candidate local event for a subsequent block argument.

## Interpretation and boundary

This construction removes the short-nearest-distance factor by using only
directions.  It provides an isotropic, source-measurable positive metric
candidate with a tunable inverse-moment threshold: to obtain a prescribed
moment order `q`, choose an integer `k>2q+3`.  It still has rare nearly
coplanar direction sets, so its ellipticity is not uniform.  Its `k`-neighbor
rule is not confined to a fixed-radius Rips graph: for every fixed radius,
there is positive probability of fewer than `k` points inside it.  It also
does not select Lorentzian signature, time orientation, the finite `D4`
move support, or the `S4` history transport.  Therefore it is a concrete
candidate for testing probabilistic homogenisation assumptions, not a
derivation of the physical coframe used by the torus-node model.

The large-scale average of this geometry-only candidate is isotropic; the
stabilization-truncation proof is recorded in
`POISSON_SHAPE_NO_LONG_RANGE_ORDER.md`.
