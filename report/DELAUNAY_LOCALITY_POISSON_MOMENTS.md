# Poisson moment convergence of separated-region action responses

## Scope

Use the finite simple periodic Delaunay graph and all hypotheses of
DELAUNAY_FIXED_MASS_PHYSICAL_LOCALITY.md: unit four-torus, Poisson
intensity a^-4, r fixed, eta>=eta_0>0 and conductances <=T. The
simple graph convention matches the manuscript's finite induced
operator. A periodic multigraph would require an explicit bound on
image multiplicities before using the edge count below.

Fix delta>0. Let J_a be the sum, over two sets of distinct edges whose
endpoint sets are physically separated by at least delta, of the
supremum absolute mixed action derivative. Supremums are over all
unitary backgrounds and Lie-algebra generators of norm at most one.
The sets may depend measurably on the point configuration. Bounding
the sum over all eligible edge pairs gives the same result.

For every positive integer q, E[J_a^q]->0. This strengthens the earlier
in-probability locality statement. It is an action-response statement,
not a decay-of-correlations or continuum-Gibbs theorem.

## Proof

Let N_a be the number of points; it is Poisson with mean mu=a^-4.
On every finite simple graph there are at most N_a(N_a-1)/2 edges.
The resolvent mixed-response bound with its exponential replaced by 1
is at most C_0=16rT^2/eta_0^2 per pair. Hence globally,

    0<=J_a<=C_0 N_a^4.                              (1)

The previous geometric proof gives, for ANY prescribed p>0, events
G_a with P(G_a^c)<=C_p a^p and

    J_a 1_(G_a)<=C a^-8 log(1/a)^2
                    exp[-c delta/(a log(1/a)^(3/4))]. (2)

Constants depend on p but are independent of a. This superpolynomial
decay implies E[J_a^q 1_(G_a)]->0 for every fixed q.

For the complement, Cauchy-Schwarz and (1) give

 E[J_a^q 1_(G_a^c)]
 <=C_0^q (E[N_a^(8q)])^(1/2) P(G_a^c)^(1/2).

To evaluate the moment without assuming a tail estimate, expand
N^k=sum_(j=0)^k S(k,j) (N)_j, where S(k,j) counts partitions into
j nonempty blocks. The Poisson factorial moments are E[(N)_j]=mu^j,
as follows directly by shifting the summation index in its probability
mass function. All coefficients are nonnegative. For mu>=1,

    E[N^k]<=B_k mu^k,
    B_k=sum_(j=0)^k S(k,j)<infinity.

Thus the bad-event contribution is at most C a^(p/2-16q).
Choose p>32q, which the geometric result permits. It tends to zero,
and (2) controls the remaining part. This proves the assertion.

For any finite real q>=1 the conclusion follows by choosing a larger
integer moment and applying Holder. Mixed finite differences on bounded
parameter rectangles have the same property, by integration of the
uniform derivative bound.

## Relation to the physical averaging convention

Because J_a bounds the response pointwise in the link fields, the same
Poisson estimate dominates its conditional expectation under any
normalized per-configuration link law. In particular it is compatible
with O1: first normalize fields at fixed nodes, then average over the
unchanged Poisson law. No determinant tilt of the point process is used.

This does not identify the mixed derivative of a normalized free energy
with the expected mixed derivative of the action: differentiating a
partition function also produces covariance terms. Those terms, state
selection, vertex homogenization, and the light-mass scaling remain
separate obligations.
