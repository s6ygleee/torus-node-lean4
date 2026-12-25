# A normalized Gaussian clock with a prescribed winding drift

## Construction

Let `V_L=(Z/LZ)^4`, `N=L^4`, with positive-coordinate nearest-neighbour
edges and graph Laplacian `L_L=D^*D`.  Work on the cover `Z^4` and prescribe
three clock components `T^alpha`, `alpha=1,2,3`, with affine-periodic
boundary condition

`T^alpha(x+L n)=T^alpha(x)+L b^alpha n_1`,  `n in Z^4`,

where `b=(b^1,b^2,b^3)` is fixed.  Set
`T^alpha(x)=b^alpha x_1+u^alpha(x)`, where `u^alpha` is `L`-periodic and
has zero mean on `V_L`.  Let the constant edge clock be
`c^alpha_{x,j}=b^alpha delta_{j1}` and define the action

`S_L(T|c)=(kappa/2) sum_{alpha,x,j}
  |T^alpha(x+e_j)-T^alpha(x)-c^alpha_{x,j}|^2`.

Then the normalized measure exists for every finite `L` and `kappa>0`.
The residual is exactly `D u^alpha`, so

`S_L(T|c)=(kappa/2)sum_alpha <u^alpha,L_L u^alpha>`.

Its partition function with Euclidean measure on the zero-mean subspace is

`Z_L=(2 pi/kappa)^(3(N-1)/2)(det' L_L)^(-3/2)`,

and its centered fluctuations are independent Gaussians with
`Cov(u^alpha)=kappa^(-1)L_L^+`.

## Proof

The affine-periodic condition makes the increment on every lifted edge

`T^alpha(x+e_j)-T^alpha(x)
 =b^alpha delta_{j1}+u^alpha(x+e_j)-u^alpha(x)`.

Subtracting `c^alpha` leaves exactly `D u^alpha`.  Since `u^alpha` has zero
mean, the restriction of `L_L` to `1^perp` is positive definite.  Diagonalize
it with eigenvalues `lambda_2,...,lambda_N>0`.  The three fields give the
product of `3(N-1)` one-dimensional Gaussian integrals.  This yields the
displayed `Z_L` and covariance.  No determinant or normalizing factor
depending on `b` remains: the chosen twist is exactly matched to the drift.

The expected clock increments are

`E[T^alpha(x+e_j)-T^alpha(x)]=b^alpha delta_{j1}`.

Their covariance is the edge projection

`Cov(Delta T^alpha_e,Delta T^beta_f)
 =delta_{alpha beta} kappa^(-1)(D L_L^+ D^*)_{ef}`.

On the regular four-torus, `P_grad=D L_L^+D^*` is an orthogonal projector of
rank `N-1`.  Translation symmetry and coordinate-permutation symmetry make
all its `4N` diagonal entries equal.  Taking its trace therefore gives

`(P_grad)_{ee}=(N-1)/(4N)`.

For a first-coordinate edge in a designated time component with `b^1>0`,
the increment is consequently Gaussian with mean `b^1` and variance
`(N-1)/(4 kappa N)`.  At every finite `kappa` this distribution has positive
probability

`P(Delta T^1_e<0)=Phi(-b^1 sqrt(4 kappa N/(N-1)))>0`,

where `Phi` is the standard normal distribution function.  Thus the affine
clock has a positive mean orientation but is not pathwise monotone.  This is
an exact obstruction to inferring strict monotonicity from a nonzero drift
plus Gaussian fluctuations.

## Infinite-volume local limit

The torus Fourier eigenvalues are
`lambda_L(k)=4 sum_j sin^2(pi k_j/L)`.  For fixed vertices `x,y`,

`Cov(u^alpha(x),u^alpha(y))
 =kappa^(-1)N^(-1) sum_{k!=0}
   exp(2 pi i k.(x-y)/L)/lambda_L(k)`.

As `L -> infinity`, this tends to

`kappa^(-1)G_0(x-y)`,
`G_0(z)=int_[-pi,pi]^4 exp(i q.z)
 [4 sum_j sin^2(q_j/2)]^(-1) dq/(2 pi)^4`.

The integral is finite at `z=0` in four dimensions.  To justify the limit,
remove `|q|<delta`; on the complement the sums are ordinary Riemann sums.
The lower bound `lambda(q)>=c|q|^2` makes both the omitted lattice sum and
the omitted integral at most `C delta^2`.  Letting `delta` tend to zero
proves covariance convergence.  Since the fields are Gaussian, every
finite-dimensional distribution converges to the centered four-dimensional
massless Gaussian free field.  The lifted clock therefore has limiting
increments equal to the deterministic drift `b^alpha delta_{j1}` plus
massless-GFF increments.  In this limit, the first-axis increments with the
wrong sign do not merely have positive one-edge probability: their spatial
density converges in mean square to a strictly positive number; see
`TWISTED_CLOCK_BACKWARD_INCREMENT_DENSITY.md`.

## Scope

This gives a finite normalized probability measure and a local infinite-
volume law for clock fluctuations on the chosen cover with the chosen
twist.  It demonstrates how a nonzero torus period can survive as a mean
clock increment after unwrapping.  The period `b`, its sign, the choice of
the first coordinate as time, and the use of the cover are inputs here.
The theorem does not derive them from the Poisson torus source.  It also
does not give Lorentzian signature, strict pathwise monotonicity, reflection
positivity for the complete physical measure, a finite propagation speed,
the speed of light, or a continuum limit of the interacting source model.

## The drift does not determine a propagation speed

In this measure the mean clock increment is `b^1`, while its variance is
`(N-1)/(4 kappa N)`.  These are independent parameters: for any prescribed
mean `v` and any prescribed positive variance `s^2`, choosing
`b^1=v` and `kappa=(N-1)/(4 N s^2)` realizes exactly that pair.  The
parameter `beta` does not occur in the conditional Gaussian law unless an
additional source-to-parameter map `beta -> (b,kappa)` is supplied.  Thus
`beta=1` alone cannot fix either the clock rate or its fluctuations.

Nor is a clock increment yet a speed.  If one assigns spatial edge length
`a` and physical time unit `tau`, the mean coordinate speed is `a b^1/tau`.
Changing `tau` while holding the dimensionless lattice measure fixed changes
this number arbitrarily.  A finite physical speed would require a derived
spatial metric, a time calibration, and a propagation or dispersion theorem
that ties the same calibration to the dynamical gauge and matter fields.
None follows from the Gaussian clock construction.  This is a direct
normalization obstruction, not a claim that a finite-speed continuum theory
cannot be built.
