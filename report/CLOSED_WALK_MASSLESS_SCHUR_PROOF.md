# Exact local Schur formula and the massless boundary

## 1. Exact nonlinear formula

Let G have positive symmetric conductances t_uv and locally finite
degrees d_u=sum_v t_uv. A phase perturbation is supported on edges
incident to a vertex o. Its outgoing phases are s x_i, i~o, with
real x_i. For a finite graph and eta>0, write its magnetic operator
L(s)+eta in blocks separating o from its complement. The complement
block B_eta is independent of s; its inverse G_eta^o is entrywise
nonnegative. Set

    K_ij(eta)=t_oi (G_eta^o)_ij t_jo,
    D_eta=eta+d_o-sum_ij K_ij(eta),
    W_eta(s)=sum_ij K_ij(eta)[1-cos(s(x_i-x_j))].

Schur's determinant identity, followed by pairing i,j and j,i, proves

    S_eta(s)=log det(L(s)+eta)-log det(L(0)+eta)
            =log(1+W_eta(s)/D_eta).                    (1)

D_eta>0, W_eta>=0, and D_eta=1/(L+eta)^(-1)(o,o).
This is an exact nonlinear formula, not a quadratic truncation.

## 2. Massless local limit on a transient graph

Use Dirichlet exhaustion, retaining conductances to the outside as
grounding terms. Assume the unperturbed infinite network is transient,
meaning its minimal Green kernel G_0 has finite diagonal at o.
Equivalently cap(o)=1/G_0(o,o)>0. This equivalence follows from the
Dirichlet variational definition of the point capacity: the energy
minimizer with value 1 at o is G_0(.,o)/G_0(o,o).

The positive Green kernels increase to their minimal infinite-volume
limits along exhaustion and as eta decreases to zero, by their
occupation-time representation for the killed conductance walk.
Killing additionally at o only decreases that kernel. Since there
are finitely many neighbours of o, every K_ij converges to a finite
K_ij(0), while D_eta tends to cap(o)>0 after exhaustion. Formula (1)
therefore gives

    S_0(s)=log(1+W_0(s)/cap(o)).                       (2)

All derivatives in s converge uniformly on compact real intervals:
W is a finite sum of smooth cosines with convergent coefficients and
the logarithm denominator is bounded below by cap(o). This closes
the quenched, local nonlinear massless response on every transient
network with these boundary conventions. It does not construct a
global gauge measure.

The massive induced-window limit in the earlier Poisson note must be
identified with this Dirichlet limit before exchanging boundaries or
orders of limits. At fixed eta the closed-walk expansions have the
same local infinite-graph terms; the previous uniform tail argument
gives that identification for its unweighted Poisson setting.

## 3. What averaging additionally requires

The Schur identity gives sum K_ij(0)=d_o-cap(o)<=d_o.
For |x_i|<=1, |W^(r)(s)|<=2^r d_o for r>=1 and
0<=W(s)<=2d_o. Derivatives of (1) are finite sums of products of
W derivatives divided by positive powers of D_eta+W_eta.
Thus E[(1+d_o/cap(o))^r]<infinity suffices to pass r fixed
derivatives through averaging. For the action itself,
E[log(1+2d_o/cap(o))]<infinity suffices. Transience alone does not
imply these moment conditions. The estimate is intended under a
specified Palm law conditioned on the infinite component.

RUN1439 records a transience argument for the Poisson-Rips infinite
component under its percolation and coarse-flow inputs. Formula (2)
can use that result with precisely those inputs; this note does not
independently certify that older flow construction or its moment tails.

## 4. An exact obstruction on finite components

For an isolated unit-conductance triangle with one edge phased by s,

    det(L(s)+eta)=(eta+2)^3-3(eta+2)-2cos(s)
                 =eta(eta+3)^2+2(1-cos(s)).

Therefore

    S_eta(s)=log(1+2(1-cos(s))/(eta(eta+3)^2)),
    S_eta''(0)=2/(eta(eta+3)^2).

At fixed nontrivial flux s, the action and its Hessian diverge as
eta decreases to zero. In a Palm Poisson Gilbert graph such an isolated
triangle has positive probability: put one point in each of two small
disjoint cells near o, all mutual distances less than R, and no other
point in B_(2R)(o). These independent Poisson count events have positive
probability. Choose a measurable local perturbation phasing one of the
two root edges only on this event. Its averaged Hessian has the lower
bound P(event)*2/[eta(eta+3)^2], which diverges.

Hence an all-components, fixed-local-flux, massless Hessian cannot be
uniformly bounded in this unmodified determinant model. Restricting to
the infinite cluster or removing component zero modes changes the
question and requires an explicitly justified prescription.

## 5. Relation to the physical continuum scaling

The counterexample holds with the local flux fixed as eta->0. A smooth
physical gauge field instead has triangle flux of order a^2. Under
eta=a^2 m_phys^2, a single small triangle contribution is then of order
a^2 for bounded curvature and m_phys>0, rather than divergent at a
single triangle. There are, however, order a^(-4) triangles per fixed
physical four-volume, so an extensive a^(-2) contribution is possible.
Its coefficient, treatment of finite components, and renormalization
must be derived before claiming a continuum gauge theory. Neither the
fixed-flux obstruction nor the transient local theorem settles that
simultaneous scaling limit.
