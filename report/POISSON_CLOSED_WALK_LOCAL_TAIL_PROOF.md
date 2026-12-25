# Annealed local closed-walk tails at fixed positive mass

This extends the finite-graph Hessian bound to an unweighted Poisson
Gilbert graph in R^4. It does not treat arbitrary weighted or Delaunay
graphs. Intensity lambda>0, connection radius R>0, and mass squared
eta>0 are fixed. The conclusion is uniform in expanding finite windows
with induced edges, but not in eta tending to zero or a changing density.

## 1. Killed walk and a uniform annealed survival bound

Use the Palm law with a point inserted at the origin. Let d(x) be the
Gilbert degree and let P(x,y)=1/(eta+d(x)) for neighbours y. This
substochastic kernel kills the walk with probability eta/(eta+d(x)).
Write mu=lambda |B_R|. For integer n>=1 and integer k>mu, put

    b(n,k)=(k/(eta+k))^n
       +(1+mu n^4) exp[-k log(k/mu)+k-mu].

Then the survival probability satisfies

    E_Palm[(P^n 1)(0)] <= min(1,b(n,k)).                 (1)

Proof. All vertices visited before step n lie in B_(nR). On the event
that all degrees there are <=k, every one-step survival probability is
at most k/(eta+k); iteration bounds survival by its nth power.
The complementary event has probability at most the expected number of
vertices of degree >k in B_(nR), including the root.

The root degree is Poisson(mu). For an ordinary point x, the two-point
Palm law consists of a Poisson process with the points 0,x inserted.
Its degree is a Poisson(mu) variable plus at most one. Thus both the
root bad-degree probability and each ordinary-point bad-degree
probability are bounded by P(Poisson(mu)>=k). Mecke's formula gives
the factor 1+lambda |B_(nR)|=1+mu n^4. Finally exponential Markov
with t=log(k/mu)>0 gives

    P(Poisson(mu)>=k)<=exp(mu(e^t-1)-tk)
                       =exp[-k log(k/mu)+k-mu].

This proves (1). In an induced finite window the degree is smaller;
the same union bound and the same survival-on-good-event argument hold
with unchanged constants. No monotonicity of P under edge deletion
is assumed or needed.

Choose k=max(ceil(2mu),ceil(sqrt(n)),1). For all sufficiently large n,
k<=2sqrt(n) and k>=exp(2)mu. Hence the bad-event term is at most
(1+mu n^4)exp(-sqrt(n)). Also, using log(1+x)>=x/(1+x),

    (k/(eta+k))^n <= exp[-eta n/(eta+k)]
                  <= exp[-eta sqrt(n)/3]

once sqrt(n)>=eta. Absorbing the polynomial and finitely many small n
into a constant proves the existence of C,c>0, depending only on
lambda,R,eta, such that

    E_Palm[(P^n 1)(0)] <= C exp(-c sqrt(n)).             (2)

## 2. Local determinant Hessian

Take an antisymmetric edge perturbation x supported on edges incident
to the root, with |x_e|<=1. On a finite induced graph define
S(s)=log det(diag(eta+d)-T(s))-log det(diag(eta+d)-T(0)),
where T(s)_uv=exp(i s x_uv) on edges. Let Q=S''(0) and let Q_N
retain closed walks of length at most N, as in the finite tail proof.
The length-n term satisfies

    0<=Q^(n)(x)<=2 n (P^n)(0,0).                       (3)

Proof. The walkwise inequality Phi_w(x)^2<=n sum_j x_(e_j)^2
and cyclic marking of one edge bound the length-n term by
n sum_(directed uv) P_uv(P^(n-1))_vu x_uv^2. Only root-incident
edges contribute. The outgoing sum is (P^n)(0,0). The incoming sum
is also (P^n)(0,0), since P^(n-1)P=P P^(n-1). This proves (3),
without a degree-dependent norm comparison.

Since (P^n)(0,0)<=(P^n 1)(0), (2), (3) and Tonelli give

    E_Palm[Q-Q_N] <= 2C sum_(n>N) n exp(-c sqrt(n)).    (4)

The series converges. Comparing with the integral after the substitution
u=sqrt(t), or absorbing the polynomial into a smaller exponential,
gives constants C1,c1>0 such that

    E_Palm[Q-Q_N] <= C1 exp(-c1 sqrt(N)).               (5)

This is a volume-uniform annealed local Hessian truncation bound for
fixed eta,lambda,R. It replaces the finite-graph maximum-degree bound
by a direct Poisson estimate.

## 3. Thermodynamic local limit

Couple expanding windows to a single Poisson configuration. For every
fixed N, the walks touching the root and their transition denominators
stabilize once the window contains B_((N+1)R). There are almost surely
finitely many such vertices and walks. The truncated local Hessian is
therefore eventually equal to the infinite-graph truncated expression.
Its expectation is finite by (3). The bound (4), uniform in windows,
then proves convergence in L1 of the full local Hessians to the
absolutely summable infinite-graph closed-walk expression: first choose
N to make both tails small, then enlarge the window to fix Q_N.

Thus the induced action's local quadratic response has a thermodynamic
limit in this massive unweighted Gilbert setting. This is not only a
fixed finite-graph result.

## 4. Nonlinear local action and every fixed derivative order

The same argument controls the full real one-parameter local U(1)
response, rather than only its Hessian. Keep x supported on the root
star with |x_e|<=1 and write S_V(s) for the finite-window action.
For the length-n contribution,

    S_V^(n)(s)=sum_w p(w)(1-cos(s Phi_w))/n.

Here the superscript n denotes walk length, not differentiation.
For |s|<=T the elementary bounds 1-cos(t)<=t^2/2 and
|sin(t)|<=|t| imply

    |S_V^(n)(s)| <= (T^2/2) Q_V^(n)(x),
    |d_s S_V^(n)(s)| <= T Q_V^(n)(x).

For every integer r>=2, differentiating the cosine and using
|Phi_w|<=n yields

    |d_s^r S_V^(n)(s)| <= n^(r-2) Q_V^(n)(x)
                         <= 2 n^(r-1) (P_V^n)(0,0).

The annealed bound (2) makes the sums of these uniform-in-s bounds
finite for every fixed r. Therefore, for each finite T and integer
r>=0, the local action S_V converges in L1(Palm; C^r([-T,T])) as
windows exhaust R^4. Indeed, truncate the walk sum at N. All finite
terms and their derivatives stabilize in B_((N+1)R). The expected
C^r norm of each remaining tail tends to zero uniformly in V by
the displayed bounds. This proves the Cauchy criterion in that Banach
space and identifies its limit with the infinite walk sum.

The limit is nonnegative, even in s and C-infinity. The same summable
majorants justify differentiating its expectation to every fixed order.
No analyticity or convergent power series in s is asserted: the bounds
on derivative order grow rapidly, and C-infinity does not imply analytic.

Since S_V(s)>=0, the elementary Lipschitz bound
|exp(-u)-exp(-v)|<=|u-v| for u,v>=0 also gives convergence of the
local factors exp(-S_V) in L1(Palm; C^0([-T,T])). These are local
relative factors, not a construction of an infinite-volume gauge
Gibbs measure or its Schwinger functions.

This proves a nonlinear local thermodynamic limit for the specified
massive scalar-induced U(1) action, under the existing Poisson law.
It requires no global bound on the Poisson degree.

## 5. Why this does not yet prove the continuum limit

To specify one standard scaling, let the physical operator be
a^(-2)L_G + m_phys^2. Factoring out a^(-2) in the determinant leaves
the walk killing parameter eta_a=a^2 m_phys^2; the field-independent
determinant factor cancels in a local action difference. After scaling
the point cloud by a, the intensity and connection radius in lattice
units can be fixed, so mu is constant, but eta_a tends to zero.

In the proof of (2), the explicit survival decay includes
exp(-eta_a sqrt(n)/3). Its characteristic walk length is therefore
of order eta_a^(-2), or a^(-4) at fixed positive m_phys. Consequently
the present estimate loses uniformity exactly where the continuum
limit requires it. This is a limitation of this estimate; it is not
a proof that the physical limit fails to exist.

A sharper route must use return probabilities, because the local
Hessian bound (3) involves (P^n)(0,0), whereas (2) replaced return by
survival. An estimate on return probabilities and, where necessary,
closed-loop flux cancellations can improve the tail substantially.
Even a four-dimensional return bound proportional to n^(-2) alone
would give the borderline nonsummable estimate sum_n n^(-1) for the
Hessian when killing disappears. Thus a local massive response limit
does not discharge the small-mass/continuum problem; the physical
observable, cancellations, and any required renormalization must be
specified and proved.

## Limits of the result

The constants deteriorate as eta tends to zero. The theorem does not
establish the massless or simultaneous continuum limit, nonlinear RG
stability, gauge-field correlation decay, or a photon/Yang--Mills mass
claim. It must not be transferred to the Poisson-Delaunay complex,
degree-normalized or coframe-weighted actions without redoing the
kernel and degree estimates for those specific models.
