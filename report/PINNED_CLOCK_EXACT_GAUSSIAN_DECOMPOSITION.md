# Exact Gaussian decomposition of the pinned shifted-clock measure

## Finite graph theorem

Let `G=(V,E)` be a finite connected oriented graph with `N` vertices,
incidence matrix `D:R^V->R^E`, and `(DT)_e=T_y-T_x`.  The clock has three
real components `T^alpha in 1^perp={T:sum_x T_x=0}`, `alpha=1,2,3`; its
edge mark has corresponding components `c^alpha in R^E`.  For `kappa>0`
the pinned action is

`S(T|c)=(kappa/2) sum_{alpha=1}^3 ||D T^alpha-c^alpha||^2`.

Put L=D^*D, P_grad=D L^+ D^*, where L^+ is the inverse on 1^perp
and zero on constants. Then

`T_*^alpha(c)=L^+D^*c^alpha`,
`D T_*^alpha=P_grad c^alpha`,
`S(T|c)=(kappa/2) sum_alpha ||P_cyc c^alpha||^2
       +(kappa/2) sum_alpha <T^alpha-T_*^alpha,L(T^alpha-T_*^alpha)>`, (1)

where P_cyc=I-P_grad. Thus the conditional law of T given c is exactly
Gaussian on 1^perp with

`E[T^alpha|c]=T_*^alpha(c)`,
`Cov(T^alpha|c)=kappa^(-1)L^+`,
`E[sum_alpha ||T^alpha||^2|c]
 =sum_alpha ||T_*^alpha(c)||^2+(3/kappa)Tr L^+`.     (2)

The finite partition integral with Euclidean measure on 1^perp is

`Z_T(c)=(2 pi/kappa)^(3(N-1)/2) (det' L)^(-3/2)
 exp[-(kappa/2)sum_alpha ||P_cyc c^alpha||^2]`.        (3)

Here det' is the product of nonzero eigenvalues. These formulas are
exact for every connected graph and every c; no continuum approximation
is used.

## Proof

The orthogonal decomposition `R^E=im D (+) ker D^*` gives
`c^alpha=P_grad c^alpha+P_cyc c^alpha`.  Since
`D T_*^alpha=P_grad c^alpha` and `T_*^alpha` has zero mean,

`D T^alpha-c^alpha=D(T^alpha-T_*^alpha)-P_cyc c^alpha`.

The two terms are orthogonal, so Pythagoras proves (1), component by
component.  Connectedness makes `L` positive definite on `1^perp`.
Diagonalize its restriction with eigenvalues `lambda_2,...,lambda_N>0`.
Completing the square in each eigenmode and each of the three components
gives (2); multiplying the `3(N-1)` one-dimensional Gaussian integrals
gives (3), including its determinant power.  Thus the integral is finite.

## Consequence for the discrete source marks

Suppose the three-component edge marks are independent before the action,
with product law `prod_{alpha,e} p_{alpha,e}(dc^alpha_e)`.  After
integrating out `T`, their exact marginal law is

`p_G(dc)=Z_G^(-1) [prod_{alpha,e}p_{alpha,e}(dc^alpha_e)]
 exp[-(kappa/2)sum_alpha||P_cyc c^alpha||^2]`.         (4)

Thus the pinned-clock coupling does not leave the edge marks independent:
it suppresses each cycle-space component and favors marks close to exact
gradients.  Under the actual finite-source law, clock moments depend on
both terms in (2), with `c` distributed by (4); replacing (4) by the
unweighted product law would be incorrect.

## The selected finite root-clock target is orientation-symmetric

The finite root-clock construction used in the current formalisation has
target law
`mu(h) q(n)/2` for each nonzero mark `(n,b)`, with `b` either orientation.
The zero mark has mass `mu(h)q(0)`.  Therefore, for every history `h` and
magnitude `n`,

`P(h,n,b=true)=P(h,n,b=false)=mu(h)q(n)/2`.

Summing over histories and magnitudes shows that every observable odd under
orientation reversal has expectation zero.  This conclusion follows
directly from the target law; it does not depend on a Gaussian approximation
or the graph.  The finite signed-root balance identities prove this target
once the root weights are selected, but do not produce an oriented time
arrow.  Any directional effect attributed to the `beta=1` source drift
must therefore be represented by an additional source variable or a
different, explicitly asymmetric clock push-forward.  The algebraic
construction of the symmetric target alone cannot carry that effect.

The objects in these two calculations must not be identified without a
map: `c^alpha in R^E` in the pinned-field action is a graph edge field,
whereas `(h,(n,b))` is the finite root-clock output.  The symmetry result
above is a statement about the latter target.  It constrains the former
only if a specified source map sends its orientation-reversing involution
to `c^alpha -> -c^alpha` and intertwines the two laws.  No such law-level
map is proved here.

## Fluctuation bound on the regular four-torus

For G=(Z/LZ)^4 with nearest-neighbour edges, the nonzero Laplacian
eigenvalues are

 lambda(k)=4 sum_(j=1)^4 sin^2(pi k_j/L),
 k in (Z/LZ)^4, k!=0.

Let |k|_L^2=sum_j min(k_j,L-k_j)^2. Since
sin(pi q/L)>=2 min(q,L-q)/L for 0<=q<L,

 lambda(k)>=16 |k|_L^2/L^2.

Consequently

`(1/N)Tr L^+ <= [1/(16L^2)] sum_{k!=0}|k|_L^(-2) <= 20`, (5)

for every `L>=2`.  To see the explicit constant, choose representatives
`q_j=min(k_j,L-k_j)`; each nonnegative vector `q` has at most `16`
preimages.  Put `M=floor(L/2)` and group the signed integer box into
`l_infinity` shells.  The shell of radius `n` contains
`(2n+1)^4-(2n-1)^4=64n^3+16n` points, each with Euclidean norm at least
`n`.  Hence

`sum_{k!=0}|k|_L^(-2)
 <=16 sum_{n=1}^M (64n^3+16n)/n^2
 <=16[32M(M+1)+16M]`.

Using `M<=L/2` in (5) gives
`(1/N)Tr L^+ <= [32M(M+1)+16M]/L^2 <=8+24/L<=20`.
Therefore the centered Gaussian
fluctuation in T has uniformly bounded mean square per site in four
dimensions:

`(1/N) E[sum_alpha ||T^alpha-T_*^alpha(c)||^2|c]
 =(3/(kappa N))Tr L^+ <=60/kappa`.                     (6)

This controls only the centered Gaussian part. The mean displacement
T_*(c) under the tilted discrete law (4) is a separate term; (5) alone
does not bound it.

## Exact result for Gaussian source marks

There is a comparison law for which the mean displacement is also
controlled.  Suppose, independently for each component and edge,
`c^alpha ~ N(0,sigma^2 I_E)`, and then apply the exact tilt (4).  Let
`b_1=dim ker D^*=|E|-|V|+1` be the cycle rank.  The tilt normalizer
relative to the product Gaussian law is

`E exp[-(kappa/2)sum_alpha ||P_cyc c^alpha||^2]
 =(1+kappa sigma^2)^(-3 b_1/2)`.                         (7)

Under the tilted law, the orthogonal gradient and cycle components remain
independent Gaussians, with

`Cov(P_grad c^alpha)=sigma^2 P_grad`,
`Cov(P_cyc c^alpha)=sigma^2/(1+kappa sigma^2) P_cyc`.    (8)

The tilt changes only the cycle covariance.  Since
`T_*^alpha=L^+D^*c^alpha` depends only on the gradient component,

`Cov(T_*^alpha)=sigma^2 L^+`.                          (9)

The conditional Gaussian fluctuation around `T_*` has covariance
`kappa^(-1)L^+` and is independent of the marks.  Consequently the full
clock is centered Gaussian with

`Cov(T^alpha)=(sigma^2+kappa^(-1))L^+`.                 (10)

To prove these identities, choose orthonormal bases of `im D` and
`ker D^*`.  An isotropic Gaussian has independent coordinates in these
orthogonal subspaces.  The tilt multiplies each cycle coordinate density
`exp(-x^2/(2 sigma^2))` by `exp(-kappa x^2/2)`.  Its new variance is
`(sigma^(-2)+kappa)^(-1)=sigma^2/(1+kappa sigma^2)`, and its normalizer is
`(1+kappa sigma^2)^(-1/2)`.  There are `b_1` cycle coordinates in each of
three components, proving (7) and (8).  For (9), use
`D^*P_grad=D^*` and `D^*D=L` to compute

`L^+D^*(sigma^2P_grad)D L^+=sigma^2 L^+`.

Adding the independent conditional fluctuation covariance proves (10).

On the regular four-torus, (5) now controls the complete clock:

`(1/N) E sum_alpha ||T^alpha||^2
 =[3(sigma^2+kappa^(-1))/N] Tr L^+
 <=60(sigma^2+kappa^(-1))`.                            (11)

Each individual component has vertex variance at most
`20(sigma^2+kappa^(-1))`; translation invariance makes this the same at
each vertex.  The finite-torus covariance is

`(sigma^2+kappa^(-1)) N^(-1) sum_{k!=0}
 exp(i k.(x-y))/lambda(k)`.

As `L -> infinity` this tends, for fixed `x,y`, to
`(sigma^2+kappa^(-1))G_0(x-y)`, where

`G_0(x)=int_[-pi,pi]^4 exp(i k.x)
 [4 sum_j sin^2(k_j/2)]^(-1) dk/(2pi)^4`.

The integral is finite at `x=0` in four dimensions.  To justify the
Riemann-sum limit, remove a ball of radius `delta` around zero; convergence
is ordinary away from that ball.  Since `lambda(k)>=c|k|^2` there, the
removed lattice sum and integral are both bounded by `C delta^2`.  Letting
`delta` decrease to zero proves covariance convergence.  Gaussianity then
gives convergence of every finite-dimensional distribution to the pinned
four-dimensional massless Gaussian free field with this covariance.
Because the Gaussian marks have zero mean, the limit is invariant under
`T -> -T` and selects no time orientation.

The canonical source marks in (4) are discrete, not Gaussian.  Their cycle
tilt couples the gradient and cycle coordinates, so (7)--(11) do not
transfer without a further comparison theorem.  Tightness and orientation
selection for the actual signed-clock source remain open.

## Finite-volume obstruction to deriving an arrow from symmetric marks

Let `nu(dc)` be any finite mark law on `(R^E)^3` satisfying
`nu(B)=nu(-B)` for every measurable set `B`.  Define the joint pinned law

`dmu(T,c)=Z^(-1) exp[-(kappa/2)sum_alpha||D T^alpha-c^alpha||^2]
             dT dnu(c)`.

For every finite connected graph and `kappa>0`, this measure is invariant
under the simultaneous involution
`(T,c)->(-T,-c)`.  Indeed, the action is unchanged because
`D(-T^alpha)-(-c^alpha)=-(D T^alpha-c^alpha)`, Euclidean measure on the
pinned subspace is invariant under `T->-T`, and `nu` is invariant by
hypothesis.  The normalization is finite by the finite-dimensional
Gaussian integral (3).  Therefore the clock marginal obeys
`law(T)=law(-T)`.  Every integrable odd orientation observable `O(T)` has
`E_mu O(T)=0`; in particular no finite-volume expectation can select one
sign of a signed clock drift.

This is stronger than the zero mean in the Gaussian comparison: it needs
only sign symmetry of the mark law and applies to arbitrary discrete or
continuous marks.  It also gives a precise condition for a microscopic
time arrow.  The source mark law or a boundary condition must break this
involution, or an infinite-volume phase-selection argument must specify an
asymmetric state.  Choosing unequal positive and negative root masses is
an admissible finite completion, but the root-law classification alone
does not derive that choice from the torus source.  A symmetric prior cannot
produce the arrow merely through the pinned quadratic clock action.

## What remains for the clock continuum problem

To obtain tightness of the full pinned clock field under the canonical
finite source, one still needs a volume-uniform estimate on

    N^(-1) E_(p_G)||L^+D^*c||^2,

or a suitable local Palm version. The product-mark covariance estimate
would control this expression under the unweighted product law, but
the actual law (4) is tilted by the cycle projection. No transfer of
that estimate through the tilt is proved here. On a Poisson-Delaunay
graph one additionally needs spectral/Green-function bounds for L^+.

The zero-sum condition removes only the exact constant mode; it does
not by itself bound low nonzero modes in an expanding volume. Therefore
finite normalization in (3) is established, while infinite-volume
tightness and continuum clock convergence remain open.

## A uniform periodic drift is not a scalar clock gradient

There is also a direct obstruction to identifying a nonzero uniform source
drift with the edge mark in the pinned action.  On the periodic graph
`(Z/LZ)^4`, orient every edge in a positive coordinate direction and set,
for one component,

`c_{x,1}=b != 0`,  `c_{x,j}=0` for `j=2,3,4`.

At each vertex the incoming and outgoing first-direction marks cancel, so
`D^*c=0`.  Therefore

`T_*(c)=L^+D^*c=0`,  `P_grad c=0`,  `P_cyc c=c`,

and `||P_cyc c||^2=N b^2`.  The conditional clock mean is zero, and the
minimum action is `kappa N b^2/2`.  Equivalently, summing `DT` along any
closed cycle telescopes to zero, whereas the proposed drift sums to `Lb`
around each first-direction fundamental cycle.  No periodic scalar `T` can
have this constant nonzero increment.

Thus a translation-invariant directional current on a periodic torus lies
in the cycle space, not in the scalar-clock gradient space; the quadratic
pinning term suppresses it instead of converting it into a monotone clock.
This rules out the direct identification of the uniform `beta=1` source
drift with `c` in this action as a derivation of clock time.  It does not
rule out a different construction using a cut, an unwrapped covering-space
coordinate, a boundary twist, or a nonlocal state--clock map.  Such a
construction must be stated and its induced law proved separately.

The exact unwrapped construction for a plaquette-closed source drift is
given in `UNWRAPPED_CLOCK_COVERING_CONSTRUCTION.md`: the constant drift is
exact on the universal cover and has deck-period `bL`.  Taking that cover
as physical spacetime, and defining a probability law for its unbounded
height or increments, remain additional model steps.

## Exact bounded-mark obstruction to a deterministic mean bound

Bounded mark support and the cycle tilt alone cannot control `T_*`.  This
can be seen on every even four-torus of side `L=2n`.  Let

`t_j=min(j,L-j)`,  `j=0,...,L-1`,

and subtract its spatial mean `L/4`.  Define one clock component by
`T(x)=s(t_{x_1}-L/4)`, where `s>0`, and set all other components to zero.
Take the edge mark to be the exact gradient `c=DT`.  On edges in direction
1 its values are `+s` for the first half of each period and `-s` for the
second half; on the other three directions it is zero.  Thus every mark is
in `{0,+s,-s}`, and `P_cyc c=0`.  The cycle tilt in (4) is exactly one,
not merely bounded below.  Moreover `T_*(c)=L^+D^*DT=T` because `T` is
mean zero.

The line mean and square mean are

`(1/L)sum_j t_j=L/4`,
`(1/L)sum_j t_j^2=L^2/12+1/6`,

so the centered variance is

`(1/N)||T||^2=s^2(L^2/48+1/6)`.                     (12)

For the square-mean identity, write `L=2n`; then
`sum_j t_j^2=2 sum_{k=1}^{n-1}k^2+n^2=(2n^3+n)/3`, and divide by `2n`.
The variance formula follows by subtracting `(L/4)^2` from the square mean.

Thus there are bounded-support, exactly gradient marks for which the
conditional clock mean has unbounded mean square per vertex as the volume
grows, while the cycle penalty is zero.  This is not a counterexample to a
probability-average bound for a specified product mark law: the probability
of these coherent configurations may be small.  It proves that such a
bound must use quantitative probabilistic suppression of long-wavelength
gradient configurations; it cannot follow from bounded marks, pinning, or
cycle-space damping alone.  The canonical discrete source still requires
that probability estimate.
