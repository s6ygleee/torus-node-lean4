# Backward clock increments have positive spatial density

## Statement

Consider the infinite-volume affine clock on `Z^4`

`T(x)=b*x_1+u(x)`,

where `b>0` and the gradient of `u` is the massless Gaussian free-field
gradient with stiffness `kappa>0`.  The additive constant of `u` is
irrelevant; only its edge differences are used.  For a positive first-axis
edge at `x`, write

`X_x=T(x+e_1)-T(x)=b+eta_x`.

Let `Lambda_n={0,...,n-1}^4` and let `A_n` be the fraction of first-axis
edges based in `Lambda_n` for which `X_x<0`.  Then

`A_n -> p=Phi(-2*b*sqrt(kappa))`

in mean square as `n -> infinity`.  In particular, `p>0`, and the
probability that every such edge in `Lambda_n` has positive clock
increment tends to zero.

This is a theorem about the prescribed affine Gaussian completion.  It
shows that a positive mean drift does not produce a globally monotone
clock in this completion.  It does not rule out other, non-Gaussian source
laws.

## Proof

The spectral covariance of first-axis gradient fluctuations is

`C(z)=E[eta_0*eta_z]
 = kappa^(-1) int_[-pi,pi]^4 exp(i*q.z)
       |exp(i*q_1)-1|^2/lambda(q) dq/(2*pi)^4`,

where `lambda(q)=sum_j |exp(i*q_j)-1|^2`.  The quotient is bounded by one
away from the single undefined point `q=0`, which has measure zero, so the
integrand is in `L^1`.  The Riemann--Lebesgue lemma gives `C(z)->0` as
`|z|->infinity`.  Also,

`C(0)=kappa^(-1) int |exp(i*q_1)-1|^2/lambda(q) dq/(2*pi)^4
     =1/(4*kappa)`.

For the last equality, sum the four coordinate numerators; their quotient
sums to one almost everywhere, and coordinate permutation symmetry makes
the four integrals equal.  Hence every `eta_x` is a centered Gaussian of
variance `1/(4*kappa)`, and

`P(X_x<0)=P(eta_x < -b)=Phi(-2*b*sqrt(kappa))=p`.

For `z` fixed, the pair `(eta_0,eta_z)` is jointly Gaussian.  Its covariance
`C(z)` tends to zero as `|z|->infinity`; its two marginal variances remain
`1/(4*kappa)`.  The joint Gaussian law therefore tends to the product law.
Since each marginal has a continuous density, the boundary of
`{eta_0 < -b, eta_z < -b}` has probability zero.  It follows that

`Cov(1{X_0<0},1{X_z<0})->0`.

Set `I_x=1{X_x<0}` and `M=n^4`.  Translation invariance gives
`E[A_n]=p`, and

`Var(A_n)=M^(-2) sum_{x,y in Lambda_n} Cov(I_x,I_y)`.

The diagonal and every fixed finite set of displacements contribute at
most `O_R(n^4)/n^8`, which tends to zero.  Given `epsilon>0`, choose `R`
so that the absolute covariance is at most `epsilon` whenever
`|x-y|>R`.  The remaining displacements contribute at most `epsilon`,
because there are at most `M^2` ordered pairs.  Thus
`limsup Var(A_n)<=epsilon`; since epsilon is arbitrary,
`Var(A_n)->0`.  This proves `A_n->p` in mean square.

If no backward increment occurs in `Lambda_n`, then `A_n=0`, and therefore
`|A_n-p|=p`.  Chebyshev's inequality yields

`P(A_n=0)<=Var(A_n)/p^2 -> 0`.

This proves both assertions.

## Consequence for the clock construction

The infinite-volume limit of the twisted Gaussian clock has a nonzero
backward-increment density for every finite `b>0` and `kappa>0`.  Raising
the drift-to-noise ratio makes `p` small but never zero at finite parameter
values.  A pathwise-monotone clock therefore requires a different increment
law or an explicit monotonicity constraint; it cannot be inferred from the
Gaussian action and positive drift alone.  Whether the Poisson source
selects such a different law remains open.
