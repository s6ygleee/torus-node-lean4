# Explicit Hessian bounds and walk-truncation error for an induced action

## Setting

Let G be a finite simple undirected weighted graph, with symmetric weights
t_uv=t_vu>0 on its edges. Put d_u=sum_v t_uv, D=max_u d_u, a_u=m^2+d_u
with m^2>0. Let A=diag(a_u), P_uv=t_uv/a_u and rho=D/(m^2+D)<1.
For an antisymmetric real edge field x_uv=-x_vu, set
T(s)_uv=t_uv exp(i s x_uv). Define

    S(s)=log det(A-T(s))-log det(A-T(0)).

The logarithm is real: A-T(s) is Hermitian and
z*(A-T(s))z=m^2 sum_u |z_u|^2
 + sum_{undirected uv} t_uv |z_u-exp(i s x_uv)z_v|^2 > 0
for nonzero z (with the orientation convention chosen consistently).
The induced Hessian is Q(x)=S''(0). This is the scalar determinant
convention; an overall number of integrated species multiplies Q.

## Theorem

For each closed rooted walk w=(u_0,...,u_n=u_0), let
p(w)=product_{j=0}^{n-1} P_(u_j,u_(j+1)) and
Phi_w(x)=sum_j x_(u_j,u_(j+1)). Then

    Q(x)=sum_{n>=1} (1/n) sum_{rooted w:length n} p(w) Phi_w(x)^2.

Let Q_N retain lengths n<=N. Write
E_P(x)=sum_{directed uv} P_uv x_uv^2. For every integer N>=0,

    0 <= Q(x)-Q_N(x) <= B_N(rho) E_P(x),
    B_N(rho)=rho^N ((N+1)-N rho)/(1-rho)^2.

For N>=3 one also has

    Q_N(x)>=2 sum_{unoriented triangles uvw}
       [t_uv t_vw t_wu/(a_u a_v a_w)]
       (x_uv+x_vw+x_wu)^2.

Thus, if t_uv>=t_min>0, the induced Hessian is bounded below by
2 t_min^3/(m^2+D)^3 times the uniform triangular Wilson quadratic form.
Both upper and lower bounds concern the same finite induced action.

## Proof of the exact expansion

The matrix A^(-1)T(s) has absolute row sums at most rho, uniformly in
real s. The absolutely convergent matrix logarithm therefore gives

    log det(A-T(s))=log det A
        -sum_{n>=1} tr((A^(-1)T(s))^n)/n.

Expanding the trace gives p(w) exp(i s Phi_w). Reversing a closed walk
preserves its weight: the numerator uses symmetric edges and the
denominator contains each visited vertex with the same multiplicity.
Consequently the imaginary terms cancel and

    S(s)=sum_{n>=1} (1/n) sum_w p(w)(1-cos(s Phi_w)).

To justify differentiation, put L=max_edges |x_uv|. At length n,
|Phi_w|<=nL and sum_w p(w)=tr(P^n)<=|V| rho^n. The second derivatives
are therefore bounded in absolute sum by |V| L^2 sum_n n rho^n,
which is finite. Differentiation twice gives the displayed Q formula.
Every summand is nonnegative. This proves monotonicity of Q_N.

## Proof of the tail bound

Cauchy-Schwarz on a length-n walk gives
Phi_w^2<=n sum_{j=0}^{n-1} x_(u_j,u_(j+1))^2.
After division by n and summation over rooted walks, mark the location j
of the selected edge. Cyclic reindexing is a bijection of the rooted
vertex sequences, including walks with repetitions. Hence the length-n
contribution is at most

    n sum_{directed uv} P_uv (P^(n-1))_vu x_uv^2.

Since P is nonnegative and its row sums are at most rho, induction gives
row sums of P^k at most rho^k. In particular
(P^(n-1))_vu<=rho^(n-1). The contribution is at most
n rho^(n-1) E_P(x). Summing n>N gives

    sum_{n>N} n rho^(n-1)
      =d/drho [rho^(N+1)/(1-rho)]
      =rho^N ((N+1)-N rho)/(1-rho)^2.

This proves the tail inequality. An isolated graph with D=0 has Q=0
and is treated directly.

## Proof of the triangular lower bound

Each unoriented triangle contributes six rooted walks: three roots
and two orientations. Their weight is the common value
t_uv t_vw t_wu/(a_u a_v a_w); their flux squares coincide. The factor
1/n=1/3 leaves total coefficient 2. All other walks contribute
nonnegative terms, proving the lower bound. Replacing each t by its
lower bound and each a by m^2+D gives the uniform finite comparison.

## Gauge quotient and a relative error criterion

Every closed-walk flux vanishes on x_uv=f_v-f_u, so Q and Q_N are
invariant under this gauge shift. The same tail inequality holds with
E_P(x) replaced by inf_f E_P(x+df), because it holds for every f and
the left side is gauge invariant.

If the chosen finite complex satisfies the specified quotient estimate
inf_f E_P(x+df)<=C_G ||d_1 x||^2, put
c_G=2 t_min^3/(m^2+D)^3. For N>=3,

    0<=Q-Q_N<=[B_N(rho) C_G/c_G] Q_N.

Thus a cutoff N with B_N(rho) C_G<=epsilon c_G gives
Q_N<=Q<=(1+epsilon)Q_N. This final relative bound requires the
quotient estimate; nontrivial harmonic sectors can obstruct it.
The absolute tail bound above does not require that estimate.

## What this advances

The nonlocal closed-walk Hessian now has an explicit, rigorously decaying
finite truncation error, as well as the elementary Wilson lower bound.
For every fixed finite graph and positive m^2, B_N tends to zero.
This supplies a concrete criterion for a finite approximation rather
than merely assuming that long walks are negligible.

The proof does not give a volume-uniform rho<1 for an unbounded-degree
Poisson graph. Nor does it establish a mass gap or a nonlinear RG
estimate. Those require uniform probabilistic/operator bounds on rho,
t_min and the quotient constant, or a replacement for worst-case bounds.
