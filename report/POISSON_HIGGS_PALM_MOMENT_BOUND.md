# Higgs moment bound under the quenched Poisson source law

## Theorem: samplewise aggregate bound

Let G=(V,E) be any finite graph, |V|=N, with any nonnegative edge
weights and unitary Higgs links. Put H_x=(H_{u,x},H_{d,x}) in C^4 and
use the canonical Higgs energy

 S_H= S_2(H;U)+sum_x {lambda_H(|H_x|^2-v_H^2)^2
                         +lambda_A|H_{u,x}^*H_{d,x}|^2},

where S_2 is any nonnegative quadratic form homogeneous of degree two
in H, lambda_H>0 and lambda_A>=0. Other action terms may depend on
the links, nodes and other fields, but must be independent of H once
links and those fields are fixed. Then the normalized conditional
bosonic measure satisfies, for every fixed node sample and every fixed
link/background configuration,

 E[sum_(x in V)|H_x|^4 | nodes, background]
       <= (v_H^4+4/lambda_H) N.                     (1)

No translation symmetry, degree bound, graph regularity or conductance
upper bound is required. The proof uses only positivity and quadratic
homogeneity of the hopping energy. Thus it also applies to positive
degree-normalized covariant Higgs hopping on a finite Poisson-Delaunay
sample.

## Proof

Identify each H_x with eight real coordinates. For fixed background the
conditional density is proportional to exp(-S_H) on R^(8N). The
positive quartic makes this density integrable and makes the boundary
term in integration by parts vanish. Apply the divergence identity to
the vector field H itself:

 E[sum_x H_x dot grad_(H_x) S_H]=8N.                  (2)

Euler's identity gives

 sum_x H_x dot grad_(H_x) S_H
   =2 S_2+4lambda_H sum_x(|H_x|^4-v_H^2|H_x|^2)
       +4lambda_A sum_x|H_{u,x}^*H_{d,x}|^2.

Both S_2 and the last term are nonnegative. For q>=0,

 4lambda_H(q^2-v_H^2 q)
       >=2lambda_H q^2-2lambda_H v_H^4,

because the difference is 2lambda_H(q-v_H^2/2)^2. Combining with (2)
and rearranging proves (1). The argument is conditional on every fixed
background, so it can be integrated over any normalized link law,
including the per-configuration law in O1.

## Poisson Palm consequence

Let the nodes on a finite flat four-torus have the homogeneous Poisson
law of intensity rho, and, conditional on the nodes, normalize the
bosonic fields before averaging nodes as in O1. Denote the joint law by
Q_L. For any nonnegative measurable test function f(x,H_x), condition
first on the nodes and use (1):

 E_(Q_L) sum_(x in nodes) |H_x|^4
       <= (v_H^4+4/lambda_H) E N_L
       = (v_H^4+4/lambda_H) rho |T_L|.               (3)

The Mecke identity then implies for the Palm version at a typical node,

 E_(Q_L^0)|H_0|^4 <= v_H^4+4/lambda_H.                (4)

More generally, under the Palm law,

 Q_L^0(|H_0|>R)<= (v_H^4+4/lambda_H)R^(-4).           (5)

Equations (3)-(5) use the unchanged Poisson node law. The field partition
function never weights or tilts the node distribution; the estimate is
applied after per-sample normalization. This is specifically compatible
with O1 rather than the annealed matter-weighted comparison law.

## Tightness consequence

The marked point measures

    Xi_L=sum_(x in nodes) delta_(x,H_x)

are locally tight on T^4 x C^4 along any sequence of tori identified
locally with R^4, provided the node intensity stays fixed and the
underlying spatial domains exhaust R^4. Indeed, the expected number of
nodes in a compact spatial set K is rho|K|. By (3) and Markov,
the expected number in K with |H_x|>R is at most

    rho|K|(v_H^4+4/lambda_H)R^(-4),

which tends to zero uniformly in volume. The spatial Poisson counts
are tight, and, conditional on a bounded count, the displayed mark
tail makes the finite list of Higgs marks tight. A standard compact-set
exhaustion then gives tightness of Xi_L in the vague topology.

This result concerns the marked node process only. It does not include
the random Delaunay edge-link marks or prove convergence of the full
gauge-Higgs field law on the random graph. To obtain that, one must also
control local Delaunay adjacency under the chosen topology, link-state
selection, and the limiting DLR kernels.

## Massive coframe on the same Poisson samples

For completeness, the canonical coframe energy conditional on nodes is
Gaussian:

 S_e=m_e^2/2 sum_x||e_x-e_0||^2
       +kappa_e/2 sum_(xy)||e_y-e_x||^2,
       m_e^2>0, kappa_e>=0.

Its precision is m_e^2 I+kappa_e Delta_G >=m_e^2 I. For each of its
16 real components the conditional covariance operator is bounded by
m_e^(-2)I. Hence, at every node configuration,

 E[||e_x-e_0||^2 | nodes] <=16/m_e^2,
 E[||e_x-e_0||^4 | nodes] <=288/m_e^4.                (6)

The same Campbell-Mecke argument gives uniform coframe Palm tails and
local tightness of the marked point process with mark (H_x,e_x), using
the union bound. The coframe part needs no degree bound either.

## What remains open

The clock is not covered: its global zero-sum constraint and shifted
gradient law need a separate Palm tightness estimate. The result also
does not establish tightness of link variables on the random Delaunay
complex, measurable covariant selection of the coupled Gibbs state,
fermion determinant positivity, reflection positivity, or a continuum
limit. In particular, marked point-process tightness alone is not the
source-to-continuum theorem.
