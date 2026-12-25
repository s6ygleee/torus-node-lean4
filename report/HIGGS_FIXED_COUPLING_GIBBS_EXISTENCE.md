# Higgs inclusion at fixed couplings: uniform moments and Gibbs existence

## The finite-volume Higgs model

Take periodic boxes Lambda_L=(Z/LZ)^d of a fixed dimension d and fixed
finite-range bounded degree graph, with compact unitary gauge links U_e.
At every site let H_x=(H_{u,x},H_{d,x}) in C^2+ C^2, with the action
already declared in the canonical model:

 S_H= kappa_H/2 sum_(xy) ||H_y-U^H_xy H_x||^2
      + sum_x { lambda_H (||H_x||^2-v_H^2)^2
                   +lambda_A |H_{u,x}^* H_{d,x}|^2 },

where kappa_H,lambda_H>0, lambda_A>=0, v_H^2>=0 and U^H is unitary.
The gauge action may contain the declared nonnegative Wilson terms and
the positive-mass bosonic determinant interaction of the previous
reports. The latter depends only on gauge links, not H. No fermion
determinant or Yukawa integration is included.

For every finite L the bosonic partition function is finite and positive.
Furthermore, in the normalized joint bosonic measure, uniformly in L,

  E[ |H_x|^4 ] <= v_H^4 + 4/lambda_H,                  (1)

for every site x. This gives tightness of Higgs fields in the
thermodynamic limit. Along a subsequence L_j->infinity the joint
gauge-Higgs measures converge weakly to an infinite-volume DLR state
for the same fixed-coupling action, including the fixed-mass
closed-walk gauge interaction.

## 1. Finite-volume integrability

Write R_x=|H_x|^2. The elementary identity

 (R-v_H^2)^2 - (R^2/2-v_H^4)
       = (R-2v_H^2)^2/2 >=0

implies

 lambda_H(R_x-v_H^2)^2 >= lambda_H R_x^2/2-lambda_H v_H^4.

The hopping term and the lambda_A term are nonnegative. Thus
S_H>= (lambda_H/2)sum_x |H_x|^4-lambda_H v_H^4 |Lambda_L|.
In finite dimension this coercive lower bound makes the H integral
finite. The integrand is strictly positive, so its integral is positive.
The compact link integrals are finite. The finite closed-walk gauge
action is continuous and bounded on the compact link space, hence it
does not affect this conclusion.

## 2. Volume-uniform fourth moment

Identify C^4 with R^8 and scale all Higgs coordinates by H->sH.
The Higgs kinetic term is homogeneous of degree two, and each displayed
potential term is homogeneous of degree four apart from the quadratic
cross term -2lambda_H v_H^2 sum_x |H_x|^2. For each fixed gauge
background, integration by parts in R^(8|Lambda_L|) is justified by
the quartic tail. Integrating that identity over the gauge law gives

 E[ sum_x H_x dot grad_(H_x) S_H ]=8|Lambda_L|.

Equivalently, Euler's identity for homogeneous polynomials yields

 8|Lambda_L| = E[ 2 S_kin
        +4lambda_H sum_x (R_x^2-v_H^2 R_x)
        +4lambda_A sum_x |H_{u,x}^*H_{d,x}|^2 ].         (2)

The kinetic and lambda_A contributions are nonnegative. For every R>=0,

 4lambda_H(R^2-v_H^2 R)
       >= 2lambda_H R^2-2lambda_H v_H^4,

because the difference is 2lambda_H(R-v_H^2/2)^2. Substitution in (2)
gives

 2lambda_H E[sum_x |H_x|^4]
       <= (8+2lambda_H v_H^4)|Lambda_L|.

The full finite-volume action and Haar reference are invariant under
translations of the periodic box. Therefore the joint Higgs marginal
has the same fourth moment at every site, and division by the volume
proves (1).
The estimate is independent of the degree because the full kinetic
energy contributes with a positive sign after the radial integration
by parts. The bound is for the joint measure; it is not claimed
conditionally for each fixed, possibly inhomogeneous link field.

## 3. Tightness and the infinite-volume DLR limit

For a fixed finite set of sites, (1) and Markov's inequality make the
Higgs marginals tight. Gauge links lie in compact groups. On the
countable product of site and edge spaces, choose compact balls for
each Higgs coordinate with failure probabilities at most eps*2^(-j).
Their product is compact and has probability at least 1-eps by the
union bound. Thus the joint finite-volume laws are tight in the
countable product topology and admit weakly convergent subsequences.

For a fixed finite set of sites and links, the Higgs hopping and
quartic conditional energies are finite sums and are continuous in
the local variables. Their conditional normalizers are finite and
positive. The uniform fourth-moment estimate gives tightness of these
local conditional laws when the exterior Higgs values are sampled from
the finite-volume measures. The finite-range Wilson terms have exact
eventual local agreement. For the fixed-positive-mass determinant,
the omitted closed walks touching a fixed link set have total
oscillation tending to zero by the local tail estimate in
CLOSED_WALK_INFINITE_VOLUME_GIBBS_PROOF.md. The corresponding normalized
link kernels therefore converge in total variation.

For bounded continuous local test functions, split the DLR identity
into a compact set of exterior Higgs values and its complement. On the
compact set, continuity of the local kernels gives convergence under
weak convergence. The complement has arbitrarily small measure by
tightness. The local kernel is a probability kernel, so its contribution
is bounded by the test-function norm times that small probability.
Passing to the subsequential limit proves the DLR identity. A monotone
class argument extends it from continuous local tests to bounded Borel
tests. Hence the limit is a Gibbs state for the same action.

This establishes existence, not uniqueness or convergence of the full
sequence. The limit can depend on the volume subsequence and boundary
conditions.

## 4. Exact boundary of the result

This closes the noncompact-Higgs obstruction for the fixed-coupling
bosonic gauge-Higgs sector on the regular periodic lattice, with
lambda_H>0. The quartic is part of the stated action; no new stabilizer
or term was added. The argument also applies to a locally finite graph
sequence when a uniform analogue of (1) and tight local specifications
are separately established. The proof above obtains (1) from periodic
translation invariance and does not establish that extension for the
Poisson-Delaunay source.

It does not integrate the chiral Grassmann sector. Positivity and
nonvanishing of the chiral determinant remain unproved. It does not
include the coframe and pinned clock, nor derive their source laws. It
does not prove reflection positivity, Wilson universality, continuum
tightness, or the light-mass scaling eta=a^2 m_phys^2. The fixed-mass
gauge determinant result remains a separate sector input; no continuum
limit follows from combining these fixed-coupling existence results.

## 5. Massive coframe inclusion

The canonical bosonic action also contains, independently of H and the
gauge links when the chiral term is omitted,

 S_e=m_e^2/2 sum_x ||e_x-e_0||^2
       +kappa_e/2 sum_(xy)||e_y-e_x||^2,
       m_e^2>0, kappa_e>=0.

For each of the sixteen real components, the finite periodic Gaussian
has mean e_0 and covariance

 C_L=(m_e^2 I+kappa_e Delta_L)^(-1).

The graph Laplacian Delta_L is positive semidefinite. By diagonalizing
it, every eigenvalue of C_L is at most m_e^(-2), so

 E||e_x-e_0||^2 <=16/m_e^2,
 E||e_x-e_0||^4 <=16(16+2)/m_e^4.                    (3)

For the fourth moment, if a centered real Gaussian vector has covariance
matrix C_x at one site, then E|Z|^4=(tr C_x)^2+2tr(C_x^2); use
tr C_x<=16/m_e^2. These bounds are uniform in L. The Gaussian measures
are tight on the countable product of coframe spaces and every
subsequential limit is the massive Gaussian DLR state; its local
conditional law is obtained by completing the square in the finite-range
quadratic form. The local precision is strictly positive because
m_e^2>0, so each normalizer is finite and nonzero.

Taking the product with the gauge-Higgs subsequential state proves
existence for the bosonic gauge-Higgs-coframe action at fixed couplings
on the periodic regular lattice, in the independent-link convention
of the canonical finite model. This uses the mass term already present
in the action; it does not make the coframe dynamical in the
source-derived continuum sense. If links are instead the push-forward
functions of e and rotor data, the product argument does not apply and
a joint source-law proof is required.

The clock field is not included in this extension: its global zero-sum
constraint couples all sites, and thermodynamic tightness for the pinned
shifted-gradient law has not been shown here. Nor is the chiral Berezin
sector included.
