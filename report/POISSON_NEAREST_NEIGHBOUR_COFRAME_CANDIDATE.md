# A source-defined Poisson coframe candidate and its ellipticity obstruction

## Setup and theorem

Let `Pi` be a homogeneous Poisson point process of intensity `rho>0` on
Euclidean `R^4`, viewed under its Palm law at the origin.  Write
`Y_1,...,Y_4` for the four nearest other points, ordered by distance, and
set

`E=[Y_1 Y_2 Y_3 Y_4]`.

Let `R_k=|Y_k|` and `v_4=pi^2/2`, the volume of the unit ball.  Then:

1. the four neighbors exist, their distances are distinct, and `E` is
   invertible almost surely;
2. the assignment is translation-covariant and orthogonally equivariant;
   it is determined by the source inside the random radius `R_4`;
3. for every `s>-4k`,

   `E[R_k^s]=(rho*v_4)^(-s/4) Gamma(k+s/4)/Gamma(k)`;

   and

   `E[Y_k Y_k^T] = ((rho*v_4)^(-1/2)/4)
                    Gamma(k+1/2)/Gamma(k) I_4`;

   distinct ordered columns have zero cross second moment.  Thus, with
   `a_k=((rho*v_4)^(-1/2)/4) Gamma(k+1/2)/Gamma(k)`,

   `E[E^T E]=diag(a_1,a_2,a_3,a_4)`,
   `E[E E^T]=(a_1+a_2+a_3+a_4) I_4`;

4. `R_4` has tail

   `P(R_4>r)=exp(-lambda)(1+lambda+lambda^2/2+lambda^3/6)`,
   `lambda=rho*v_4*r^4`.

Thus this rule gives a concrete, source-measurable, almost-surely full-rank
Euclidean coframe with an exactly calculable mean scale.  It does not give
uniform ellipticity, a Lorentzian time direction, or the model's specified
`D4/S4` history map.

## Proof

The number of Poisson points in the ball `B(0,r)` is Poisson with mean
`lambda=rho*v_4*r^4`.  Therefore the event `R_k>r` is the event that this
count is at most `k-1`, giving

`P(R_k>r)=exp(-lambda) sum_{j=0}^{k-1} lambda^j/j!`.

This tail tends to zero as `r` tends to infinity, so each fixed `R_k` is
finite almost surely.  The radial intensity has a continuous density, so
ties between distances have probability zero.  Conditional on the ordered
radii, the directions `U_k=Y_k/R_k` are independent and uniform on `S^3`,
and are independent of the radii.  In particular,
`E[U_k U_k^T]=I_4/4`.

Changing variables `t=rho*v_4*r^4` in the density of `R_k` gives

`f_k(r)=4*(rho*v_4)^k/Gamma(k) * r^(4*k-1)
        * exp(-rho*v_4*r^4)`, for `r>0`.

Integrating `r^s f_k(r)` yields the stated Gamma-function moment for
`s>-4k`.  Independence of radius and direction then gives

`E[Y_k Y_k^T]=E[R_k^2] E[U_k U_k^T]`,

which is the claimed matrix.  In particular,

`E[Y_1 Y_1^T]=1/(4*sqrt(2*pi*rho)) I_4`.

For `i != j`, the directions are independent and centered, so
`E[Y_i^T Y_j]=E[R_i R_j] E[U_i^T U_j]=0`.  Summing the individual second
moments gives the two stated mean-Gram identities.

To prove invertibility, condition on the positive radii.  The first
direction is nonzero.  Given `j<4` linearly independent directions, their
span is a proper linear subspace of `R^4`; its intersection with `S^3` has
surface measure zero.  Since the next direction is uniform on `S^3`, it
lies in that span with probability zero.  Induction proves that the four
columns are linearly independent almost surely.

Translation covariance follows because the rule uses relative displacement
vectors from each source point.  An orthogonal transformation preserves
distances and sends every ordered neighbor vector `Y_k` to its transformed
vector, so `E` transforms by left multiplication with that orthogonal
matrix.  The rule uses no points beyond distance `R_4`; the displayed tail
is therefore its exact stabilization-radius tail.

## Why this candidate does not yet solve the coframe bottleneck

Almost-sure invertibility is weaker than a deterministic ellipticity bound.
For every `epsilon>0`, there is positive probability that all four
directions lie in a sufficiently small spherical cap about one axis, while
their four radii lie in a fixed compact interval of positive probability.
On that event the columns are nearly parallel, and the least singular value
of `E` is smaller than `epsilon` if the cap is chosen sufficiently small.
Consequently

`P(s_min(E)<epsilon)>0` for every `epsilon>0`.

There is no positive deterministic lower bound on the smallest singular
value.  The rule therefore does not establish the uniform coercivity or
corrector estimates needed for the Poisson--Rips homogenisation problem.
The orthogonal covariance also contains no preferred time axis or sign; a
Lorentzian form would still require additional signed data.  Finally, the
nearest-neighbor ordering is not the finite `D4` one-step support or the
`S4` ordered-history algebra.  A map relating those structures has not
been constructed.

This is a useful source-generated benchmark, not a replacement of the
current model.  It proves that the raw point process can supply a local
full-rank geometric frame and fixes its mean length scale through `rho`,
while exposing the precise missing ingredients: uniform nondegeneracy,
the signed clock, and compatibility with the declared finite move algebra.

## Restriction to a fixed-radius Rips graph

If the frame is required to use only edges of the intensity-one Poisson--Rips
graph with connection radius `3/2`, there is a further obstruction.  Under
the Palm law, the number `N_R` of incident Rips neighbours is Poisson with
mean

`lambda_R=v_4*(3/2)^4=81*pi^2/32`.

Consequently

`P(N_R<4)=exp(-lambda_R)
          (1+lambda_R+lambda_R^2/2+lambda_R^3/6)>0`.

On this event there are fewer than four incident displacement vectors.  For
an orthogonally equivariant rule that uses only those vectors and scalar
marks, with no external frame, its output columns must lie in the span of
the observed displacement vectors: every orthogonal transformation that
fixes that span pointwise leaves the input unchanged, so equivariance forces
each output column to be fixed by the same stabilizer.  Thus the output rank
is at most `N_R<4` on this event.  The nearest-four construction avoids this
obstruction only because it may look beyond the fixed Rips radius.  A rule
restricted to Rips edges must permit a degenerate frame on a
positive-probability event, condition the source law, or introduce
additional orientation data.  Conditioning changes the original Poisson
law; external orientation data are an additional input.

This obstruction occurs at positive spatial density, almost surely, not
merely with positive probability at one Palm point.  Fix any `epsilon>0`
and choose a lattice spacing `L>2*(R+epsilon)`.  Around each
`c in L*Z^4`, consider the event that `B(c,epsilon)` contains exactly one
Poisson point and the remainder of `B(c,R+epsilon)` contains none.  Its
probability is

`p=rho*v_4*epsilon^4 * exp(-rho*v_4*(R+epsilon)^4)>0`.

The events are independent because their outer balls are disjoint.  On each
such event the unique central point has no other point within distance `R`,
so it is isolated in the radius-`R` Rips graph.  The strong law for the
independent lattice events implies that their frequency tends to `p`
almost surely.  Hence isolated vertices have positive lower spatial density
`p/L^4` along this lattice sampling.  At an isolated vertex, an
orthogonally equivariant coframe rule using only incident edge vectors and
scalar marks has no nonzero direction in its input; its output must be
invariant under all of `O(4)` in each vector slot and therefore vanishes.
Consequently an everywhere full-rank coframe cannot be built from only the
fixed-radius Rips edges and scalar marks under the original Poisson law.

## Quantitative small-singular-value tail

The nearest-point radius alone gives the stronger obstruction.  Under the
Palm law,

`P(R_1>t)=exp(-rho*v_4*t^4)`,

because this is exactly the probability that the ball of radius `t` has no
other Poisson points.  Testing the least singular value on the first
coordinate vector gives
`s_min(E)<=||E e_1||=R_1`.  Therefore, for all sufficiently small `t>0`,

`P(s_min(E)<t) >= P(R_1<t)
                =1-exp(-rho*v_4*t^4) >= c*t^4`.

For the Euclidean Gram matrix `C=E^T E`,
`lambda_min(C)=s_min(E)^2`; hence

`P(lambda_min(C)<t) >= c_1*t^2`

for all sufficiently small `t>0`, after changing constants.  The layer-cake
formula then implies

`E[s_min(E)^(-q)]=infinity` for every `q>=4`, and
`E[lambda_min(C)^(-q)]=infinity` for every `q>=2`.

At equality the divergence is logarithmic.  This lower-tail argument does
not determine whether lower-order inverse moments are finite.  Directional
near-degeneracy gives another, weaker small-value mechanism: when the four
radii stay in a compact interval and the four directions lie in a common
cap of angular radius `epsilon`, the probability is bounded below by a
constant times `epsilon^9`, and `s_min(E)` is at most a constant times
`epsilon`.  The short-nearest-neighbour event already gives the stronger
`t^4` lower bound.  In particular, this candidate cannot meet any
homogenisation hypothesis requiring inverse singular-value moments of order
at least four, or inverse Gram-eigenvalue moments of order at least two.

A separate construction avoids the short-radius factor by aggregating
nearest-neighbour directions rather than using the four displacement
lengths.  Its minimum-eigenvalue tail and exact inverse-moment threshold are
proved in `POISSON_DIRECTIONAL_SHAPE_COFRAME.md`.  That construction has its
own fixed-radius, Lorentz-sign, and `D4/S4` compatibility limitations.
