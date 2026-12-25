# Five targeted proof and certificate checks

Scope: private analytic audit of existing constructions. No new physical
law or interaction is adopted. The no-go query returned NG-S7 and the
determinant-weight RP classes NG-M2/M8/M9/M11; no independent-marginal
replacement or determinant-weight repair is attempted here.

## 1. Electromagnetic normalization

For signed activities z_gamma exp(2 pi i <gamma,phi>), differentiating
twice gives the factor 4 pi^2. For a single conjugate pair the logarithm
2z cos(2 pi t a) has negative second derivative 8 pi^2 z a^2 at zero.
The signed activity second-moment sum is 2z a^2, hence the coefficient
relative to that sum is 4 pi^2. Pairing the signs alone does not supply
an additional factor 1/2.

Combining the 1803C cluster argument with |gamma|>=3 and
x<=exp(bx)/(eb) gives 4 pi^2 beta eps_F/(3eb), conditional on its
EPS-NORM and pinned cluster-sum hypotheses. The copied cert_sharp.cjs
uses this convention. The manuscript's additional half-factor requires
an independently verified change in the definition of eps_F or a sharper
inequality. This note does not resolve the enumeration-to-EPS-NORM bound.
Use the coefficient derived in 1803C for comparisons until that step is
settled; no physical Wilson masslessness claim follows from this audit.

## 2. Stored (S) certificate

The verifier recomputes tube = 1 - success_integer/2^64, reads the hub
upper endpoint as its exact binary64 rational value, adds twice that
endpoint, and compares against 1543/10000 by exact rational arithmetic.
It also checks all six entries of the stored 1610C SHA list. The graph
geometry and 2,764,343,697 cell scans are not replayed by this check.
The remaining independent reproduction task is the code-to-event geometry
and full DP evaluation, not the final rational comparison.

## 3. Actual lepton branch and necessary correction

1757C RESULT.md treats the declared factorized overlap rule: r=1 gives
rank-one charged-lepton and neutrino matrices; r=1/3 gives a common
nondegenerate left cyclic symmetry and therefore monomial mixing at tree
level. Its original 0.706 numerical mixing result is superseded by l2fix.py.

Write Y=Y0+E with rank(Y0)<=1, s1(Y0)=s>0 and ||E||<=epsilon*s.
The min-max principle gives s2(Y)<=epsilon*s. The triangle inequality
for the top singular value gives s1(Y)>= (1-epsilon)*s. For epsilon<1,
s2(Y)/s1(Y)<=epsilon/(1-epsilon). Thus a target ratio r requires
epsilon>=r/(1+r). At the illustrative r=0.06 used in 1757C this is
3/53, approximately 5.66 percent. This strengthens the comparison with
the tiny corrections estimated in that record, but those estimates are
not rigorous all-order bounds. The full source-generated correction
matrix is still missing, so its sufficiency cannot be asserted.

## 4. Reflection positivity of the selected finite support

If a deterministic reflection theta exchanges two states a,b of equal
positive weight w, choose F(a)=1, F(b)=-1 and zero elsewhere. Then
sum_x mu(x) conjugate(F(theta x)) F(x)=-2w<0. In a uniform 49-state
space the value is -2/49. Thus a nontrivial reflection cannot be positive
on the full observable algebra of that support. Restricting to symmetric
observables makes positivity immediate but does not define the physical
positive-time algebra. This counterexample applies only if that
antisymmetric observable belongs to the chosen algebra. A valid physical
RP construction must explicitly specify its positive-time algebra and
check the resulting reflected matrix. O1 Poisson averaging alone does
not discharge that obligation.

## 5. Finite Wilson comparison and Poisson degree control

For the induced kernel K=sum_walk c_walk sigma_walk sigma_walk^T,
nonnegative coefficients imply K>=2 c_min I on triangle cochains when
both orientations of each elementary triangle are included. Under
kappa_e>=kappa_min>0 and D_v<=Dmax, the 1810C coefficient formula gives
c_min=kappa_min^3/(m^2+Dmax)^3. Consequently
<a,d1^T K d1 a>>=2 c_min ||d1 a||^2, for every finite edge cochain a.

For a Poisson Gilbert graph in a finite window of volume V, intensity
lambda, and connection radius R, the Palm neighbour count is Poisson
with mean at most mu=lambda vol(B_R). For integer k>mu, exponential
Markov with t=log(k/mu) gives
P(Pois(mu)>=k)<=exp(-mu)(e mu/k)^k.
Mecke's identity and a union bound therefore give
P(exists vertex with degree>=k)<=lambda V exp(-mu)(e mu/k)^k.
On the complementary event Dmax=k-1 is a valid bound for unweighted
Gilbert degree. If D_v is weighted degree, weights need an upper bound
to turn this into a D_v bound. For Poisson-Delaunay degree this argument
does not apply: its neighbours are not contained in a fixed-radius ball.
No lower bound on kappa_e is obtained from a degree bound alone.

This connects finite ellipticity to an explicit finite-window Poisson
event under the stated additional weight bounds. As V grows, k must
grow to keep the event probable, so this is not uniform continuum
ellipticity and does not close the induced-action RG bridge.
