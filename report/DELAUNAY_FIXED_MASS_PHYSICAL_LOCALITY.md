# Physical locality on a high-probability Poisson-Delaunay event

## Precisely specified sector

Consider a unit flat four-torus, Poisson intensity a^(-4), a->0, and
its periodic Delaunay graph. Assume reciprocal conductances satisfy
0<=t_e<=T for a fixed finite T, and eta>=eta_0>0. These restrictions
include unit conductances and fixed positive dimensionless mass.
They are additional scope conditions, not claimed as source-derived
facts about every completion. No graph, action, or mass is changed.

For each p>0, with probability at least 1-C_p a^p for small a,
all edges have length at most 2h and all vertex degrees at most
q log(1/a)+1, where h=a[K log(1/a)]^(1/4) and K,q are constants
depending on p. The resulting induced-action mixed responses between
regions at fixed positive separation tend uniformly to zero, even
after summing over all link pairs in those regions.

## 1. Covering and edge length

Write l=log(1/a)>=1, v4=volume of the unit Euclidean four-ball,
h=a(K l)^(1/4), and assume h<1/10. Use a periodic grid of spacing
1/ceil(8/h). It has at most (9/h)^4 points, and every position lies
within h/8 of a grid point. For each grid point g,

 P(no Poisson point in B(g,h/4))
 =exp[-v4 h^4/(256 a^4)]=a^(v4 K/256).

Choose K>=256(p+6)/v4. A union bound makes the probability of any
empty grid ball at most C a^(p+2)/(K l). If no grid ball is empty,
every position is within 3h/8 of a Poisson point. Every empty
Delaunay circumball consequently has radius at most 3h/8. Every
Delaunay edge belongs to such a simplex and hence has length less
than 2h. Poisson configurations are in general position almost surely;
the covering bound makes the relevant torus balls local Euclidean balls.

## 2. Degree bound

All neighbours of x lie in B(x,2h). A closest grid point g satisfies
B(x,2h) subset B(g,3h). The latter count is Poisson with mean
B l, where B=81 v4 K. For q>=exp(2) B, the Poisson moment generating
function and Markov's inequality give

 P(Pois(B l)>=q l)
 <=exp[-l(q log(q/B)-q+B)]<=a^(q+B).

Choose q also at least p+6. A union bound over the same grid shows
that every vertex degree is at most q l+1 except with probability
at most C a^(p+2)/(K l). No independence between overlapping balls
is needed. Also, P(number of vertices>2a^(-4)) is exponentially
small in a^(-4), by the same Poisson Chernoff inequality.

## 3. Intrinsic-to-physical comparison

On this event, weighted degrees satisfy d_x<=T(q l+1). In the
intrinsic metric of CLOSED_WALK_INTRINSIC_LOCALITY_PROOF.md every
edge therefore has intrinsic length at least
1/max(1,sqrt(T(q l+1))). A path with k edges has physical displacement
at most 2hk (using torus distance). Taking the infimum over paths gives

 d_I(x,y)>=dist_torus(x,y)/[2h max(1,sqrt(T(q l+1)))].

For fixed T>0 and small a the denominator is at most C a l^(3/4).
For disjoint edges whose endpoint sets are separated by delta>0,
the exact nonlinear mixed-response bound consequently gives

 |partial_s partial_t Gamma|
 <=16 r T^2 eta_0^(-2)
       exp[-c delta/(a l^(3/4))],                   (1)

uniformly over unitary backgrounds and generator norms at most one.
Here alpha>=arcosh(1+eta_0/2)>0. The bound also holds for mixed
finite differences after multiplication by |s t|.

There are at most a^(-4)(q l+1) edges on the additional vertex-count
event. Summing (1) over any two link sets at separation delta gives

 C a^(-8) l^2 exp[-c delta/(a l^(3/4))] ->0.          (2)

This proves vanishing long-distance cross-response at fixed physical
separation in probability, for bounded simultaneous link variations.
It is stronger than controlling a single chosen edge pair.

## 4. What this proves and what it does not

In the fixed-dimensionless-mass, bounded-conductance sector, the
microscopic determinant has nonlinear physical quasi-locality as
spacing vanishes. This is not a replacement by the Wilson action:
all closed loops are still present in the exact determinant.

The estimates are in probability. No expectation bound on the bad
event is asserted. They do not identify the coefficient of F^2,
the local vertex limits, the gauge-field measure's tightness, or its
renormalization flow. An infinite-volume state and a finite-physical-
torus continuum limit are different limits and have not been exchanged.

If eta=a^2 m_phys^2, alpha is of order a instead, and the present
worst-case geometry argument gives no shrinking physical locality
scale. If conductances are unbounded without quantitative tails,
Section 3 is also unavailable. Neither condition is silently replaced
by the favorable fixed-mass/bounded-conductance choice.

No simulation is used in this probability proof. The associated
finite resolvent identities were tested in check_intrinsic_locality.py;
those checks do not independently certify this geometric argument.
