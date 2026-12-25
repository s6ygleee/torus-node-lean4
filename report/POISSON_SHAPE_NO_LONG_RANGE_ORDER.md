# The Poisson directional shape has no macroscopic anisotropic order

## Theorem

Let `Pi` be a homogeneous Poisson process of intensity `rho>0` on `R^4`.
For each deterministic query point `x`, form `Q_k(x)` from the directions
to the `k>=4` nearest Poisson points as in
`POISSON_DIRECTIONAL_SHAPE_COFRAME.md`.  At tie locations choose any
measurable rule; these form a Lebesgue-null set almost surely.  Then

`E[Q_k(x)]=I_4`.

For every matrix entry `a,b`, there is an integrable function `g_k` on
`R^4` such that

`|Cov(Q_k(0)_(a,b),Q_k(z)_(a,b))| <= g_k(z)`.

More generally, the same truncation argument applies to any bounded
measurable function of the local ordered `k`-direction configuration.  If
two such observables have bounds `M_F` and `M_G`, their covariance is at
most `8*M_F*M_G*p_k(|z|/3)` once the truncation balls are disjoint.

Consequently, for cubes `B_L=[-L,L]^4`,

`A_L=|B_L|^(-1) int_(B_L) Q_k(x) dx`

satisfies

`E[||A_L-I_4||_F^2] <= K_k/(rho*|B_L|) -> 0`.

Thus the shape average is isotropic, and every bounded local observable
satisfies a spatial law of large numbers.  In particular, bounded local
orthogonally equivariant vector or traceless-tensor observables have zero
macroscopic mean and cannot select an axis.

## Proof

At any fixed `x`, Poisson isotropy makes the `k` ordered neighbor directions
independent uniform points on `S^3`; hence
`E[U_i(x)U_i(x)^T]=I_4/4` and `E[Q_k(x)]=I_4`.

Let `R_k(x)` be the distance to the `k`th nearest point.  For a deterministic
radius `R`, define a truncated entry `F^R(x)` to equal the corresponding
entry of `Q_k(x)` if the ball `B(x,R)` contains at least `k` Poisson points,
and to equal the same entry of `I_4` otherwise.  This variable depends only
on the Poisson process inside `B(x,R)`.  Since `0<=Q_k(x)<=4 I_4` in
operator order, each entry is bounded by `4`, and

`|F(x)-F^R(x)| <= 5*1{R_k(x)>R}`.

For general bounded observables `F,G`, use a fixed bounded fallback value on
the event `R_k>R`; the truncation errors are then at most twice the respective
observable bounds.

For `r=|x-y|`, take `R=r/3`.  The balls `B(x,R)` and `B(y,R)` are disjoint,
so `F^R(x)` and `G^R(y)` are independent for any two entries `F,G`.
Writing each covariance as the sum of the two truncation-error terms and
the zero covariance of the truncated variables gives

`|Cov(F(x),G(y))| <= 80 p_k(r/3)`,

where

`p_k(R)=P(Pi(B(0,R))<k)
      =exp(-rho*v_4*R^4)
        sum_(j=0)^(k-1) (rho*v_4*R^4)^j/j!`.

The constant `80` follows from the bounds `|F|,|G|,|F^R|,|G^R|<=4` and
`|F-F^R|,|G-G^R|<=5` on their respective bad events.  Any larger universal
constant would give the same result.  Near infinity, `p_k(R)` is bounded
by a polynomial in `R` times `exp(-rho*v_4*R^4)`.  Near zero the covariance
is bounded by a constant.  The resulting radial envelope

`g_k(z)=min(32,80*p_k(|z|/3))`

is integrable on `R^4`.
Because `p_k(R)` depends on `R` through `rho^(1/4)R`, the substitution
`w=rho^(1/4)z` gives `int g_k(z) dz=K_k/rho` for a finite constant `K_k`
depending only on `k` and the dimension.

By stationarity and Fubini,

`Var((A_L)_(a,b))
 = |B_L|^(-2) int_(B_L) int_(B_L)
      Cov(Q_k(x)_(a,b),Q_k(y)_(a,b)) dx dy`.

Taking absolute values and changing variables `z=y-x` bounds this by
`K_k/(rho*|B_L|)`.  Summing over the sixteen entries and absorbing the
factor sixteen into `K_k` proves the displayed Frobenius mean-square bound.
Its right-hand side tends to zero because `|B_L|` tends to infinity.

## Consequence and limitation

The local shape tensors fluctuate and can have preferred eigenvectors at
individual points.  The theorem shows that bounded local functions of these
shapes have integrable correlations and their volume averages converge to
their isotropic expectations.  Thus this independent Poisson geometry-only
construction does not supply a coherent time axis through a bounded local
equivariant rule.  A coherent Lorentzian sector would require an additional
correlated degree of freedom, an interaction producing symmetry breaking,
or an explicitly selected direction.  This conclusion applies only to the
independent Poisson geometry-only construction, not to an interacting
torus-node source or to a state with spontaneous symmetry breaking.
