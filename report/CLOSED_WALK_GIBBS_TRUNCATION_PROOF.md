# Uniform closed-walk truncation of the normalized finite gauge measure

## Data and action

Fix a finite undirected weighted graph with v vertices, symmetric
conductances t_xy>=0, degree d_x=sum_y t_xy, and eta>0. Put
A_x=eta+d_x, P_xy=t_xy/A_x, D=max_x d_x,
rho=D/(eta+D)<1. Let U_xy be r-dimensional unitary matrices with
U_yx=U_xy^*. Let mu be a probability reference measure on these links,
for example product Haar measure of a compact gauge group. The proof
does not require independent links under mu.

The magnetic matrix is M(U)=A-T(U). It is positive definite, since
its quadratic form is eta sum|z_x|^2 plus the edge sum
t_xy |z_x-U_xy z_y|^2. Factoring A and expanding the logarithm gives

 S(U)=log det M(U)-log det M(1)
     =sum_(n>=1) (1/n) sum_(rooted closed w, |w|=n)
          p(w)[r-Re tr U_w].

Indeed P_U is similar to a Hermitian matrix and its spectral radius
is at most rho: the maximum over vertices of the vector norm is
contracted by at most rho. The logarithmic power series therefore
converges absolutely. Reversal pairs make each trace sum real.
Unitarity gives 0<=r-Re tr U_w<=2r, so every displayed term is
nonnegative.

## Uniform nonlinear action error

Let S_N retain lengths at most N, N>=1. For every link configuration,

 0<=R_N(U):=S(U)-S_N(U)<=delta_N,
 delta_N=2rv rho^(N+1)/((N+1)(1-rho)).                 (1)

Proof: the total closed-walk weight at length n is tr(P^n), which
is at most v rho^n by the row-sum bound. Consequently
R_N<=2rv sum_(n>N)rho^n/n. Bound 1/n by 1/(N+1) and sum the
geometric series. This controls the full nonlinear action, not only
its Hessian or a neighbourhood of the trivial connection.

## Normalization and observables

For b>=0 define Z=int exp(-b S)dmu, Z_N=int exp(-b S_N)dmu and
the corresponding probability laws nu,nu_N. They are well-defined:
the integrands are strictly positive and bounded by one. Equation (1)
implies

 exp(-b delta_N) Z_N <= Z <= Z_N,
 dnu/dnu_N = exp(-b R_N)/E_(nu_N) exp(-b R_N),
 exp(-b delta_N)<=dnu/dnu_N<=exp(b delta_N).

Using the positive part of this density minus one gives

 TV(nu,nu_N)<=min(1,exp(b delta_N)-1),
 |E_nu O-E_nu_N O|<=2 ||O||_infinity TV(nu,nu_N).     (2)

Here TV is sup over measurable events, equivalently half the L1
density difference. No limit theorem, reflection positivity, or RG
assumption is needed for (1)-(2).

## Choosing N and the continuum boundary

For tolerance eps>0 it suffices that b delta_N<=log(1+eps).
When D>0 a simpler sufficient choice is

 N+1 >= max(1, log(2brv/((1-rho)log(1+eps)))/(-log rho)),

with integer rounding upward; b=0 or D=0 gives identical measures
directly. This uses 1/(N+1)<=1. Along any sequence of finite graphs
one can choose N separately to make the finite measures arbitrarily
close. This establishes controlled truncation, not convergence of
those measures as spacing vanishes.

In particular, eta=a^2 m^2 and bounded positive D give
-log rho=log(1+eta/D) of order a^2. If v is of order a^-4,
this sufficient cutoff can grow like a^-2 log(1/a). On an Rips graph
its worst-case physical support a R N does not tend to zero. On a
Delaunay graph even a bound on the largest edge length is additional.
Thus (1) alone cannot turn the action into a uniformly local Wilson
action. One still needs cancellations or geometry-sensitive loop
estimates for that step.

The statement applies sample by sample to finite Delaunay or Rips
graphs. Deterministic common N in a random-volume limit additionally
requires degree/volume tail bounds. It changes neither graph nor
microscopic action and assumes no field-content cancellation.
