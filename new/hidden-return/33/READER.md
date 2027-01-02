# 33.13 · Private history at full contrast

Both constructions use the same rank-50 carrier and all eight original permutations restricted to it. Write $N=108R$, $v_x=\sqrt{135/50}\,Re_x$, $P_x=v_xv_x^*$ and $M_x=50P_x/135$. By [30.10](../30/CARRIER.md) the $M_x$ form a measurement with matrix $Q_{ij}=N_{ij}^2/4320$ on the pure writes. Its inverse is $V/189$, $V=516I-J-3C$.

A new private direction comes from the six generators excluding 32 and 64. Index positions starting at zero. Initialize $X_{ij}=135i+j$, then 32 times replace each entry by the minimum of itself and the six simultaneous translates of that entry, using a fresh array each round. Form $H=N[X=137]N$ with an entrywise indicator. Set
$$
 K_0=189\cdot4320 H-N\operatorname{Diag}(V\operatorname{diag}H)N .
$$
This subtracts the component seen on the diagonal, by the inverse formula for $Q$. Divide by the positive gcd of all entries to obtain $K$. [reader.py](reader.py) directly verifies symmetry, $RK=K$, zero diagonal, invariance under those six generators and maximum absolute column sum 1728. Thus $Y=K/1728$ has norm at most one and trace zero. The three matrices $Y,A_{32}Y,A_{64}Y$ have a strictly positive Gram determinant.

With $\lambda=9999/10000$ prepare
$$
    \rho_x=\lambda P_x+(1-\lambda)I_{50}/50 + 10^{-6}h_xY .
$$
Model A uses $h_x=1$. Model B uses $h_x=N_{0x}/40$, with row zero corresponding to grade 6. Both writes have minimum eigenvalue at least $10^{-6}$. All translates of $Y$ have zero diagonal, so they contribute zero to every $M_j$ expectation. Any word ending at $y$ has exactly the internal statistics of a fresh write at $y$.

<!-- page -->

## 33.14 · Positive first instrument

The internal matrix on the new writes is $\widetilde Q=\lambda Q+(1-\lambda)J/135$. Its inverse is
$$
        L=(50000V-7J)/(5\cdot189\cdot9999).
$$
Use $a_b(x)$ from 33.1 and $\sigma_i=4I_{50}/250+P_i/5$. On sampling internal outcome $j$ the three subnormalized outputs are
$$
 W_{jb}=\sum_i L_{ji}a_b(i)\sigma_i,\quad z_{jb}=\operatorname{tr} W_{jb}.
$$
The traces sum to one at each $j$. Every branch is positive. A common eigenvalue floor per answer is
$$
 (4/250)\min_j z_{jb}+(135/250)\min_{ji}L_{ji}\max_i a_b(i),
$$
using the frame sum and negativity of the minimum entry. In order these floors are $1777/87491250$, $878311/1687331250$ and $2493994/5905659375$. The operational map is measure and prepare. No negative probability occurs.

By inversion, the branch after **any** prelude ending at $y$ equals $a_b(y)\sigma_y$. Following further turns to $z$, measure the same frame on $\sigma_z$ and use the terminal table below on its internal outcome. Columns are indexed by the sign of that internal label at actor 1.

| Answer | First target $225a_b(-)$ | $225a_b(+)$ | Terminal $675d_b(-)$ | $675d_b(+)$ |
|---|---:|---:|---:|---:|
| Return | 1 | 1 | 3 | 3 |
| Other agreement | 104 | 119 | 53 | 653 |
| Disagreement | 120 | 105 | 619 | 19 |

The matrix $4J/675+Q/5$ maps $d_b$ to $a_b$ by direct multiplication. This gives the joint law for arbitrary cuts and adaptive choices, even beyond six turns. A first release consumes the private history. A branch with the name return is a public symbol and gives no guarantee of restoring the preparation.

<!-- page -->

## 33.15 · Exact growth before either request

At one step model A generates $A_iY-Y$ up to a common scale. Model B generates $h_xA_iY-h_{G_i x}Y$. Only 32 and 64 contribute. For each of these letters the two coefficient rows in B are independent. They are distinct translates of the row at 6 with the unique peak 40 at different sites, equal norm and no negative proportionality. Both rows lie in the blind space. Thus A has first dimension two and blind rank zero, and B has first dimension three and blind rank three.

Let $\mathcal Y_j$ consist of the translates of $Y$ by words of length at most $j$. By telescoping, $\mathcal D_j$ is the span of all translates of $\mathcal D_1$ by at most $j-1$ commands. This gives the span of $Y'-Y$ for $Y'\in\mathcal Y_j$ in A. In B it gives the entire span of $\mathcal Y_j$ for $j\ge1$, since $Y$ itself already occurs. Both devices have the same public law.

| Turns | Distinct matrices | A | B |
|---:|---:|---:|---:|
| 1 | 3 | 2 | 3 |
| 2 | 10 | 9 | 10 |
| 3 | 32 | 31 | 32 |
| 4 | 92 | 91 | 92 |
| 5 | 236 | 228 | 228 |
| 6 | 546 | 506 | 506 |

[orbit.py](orbit.py) closes the integer orbit one layer at a time. A nonzero minor modulo 1009 gives the B lower rank. For the upper rank each missing pivot supplies an independent dependency with last nonzero coordinate at that pivot, lifted and verified by ordinary integer multiplication. The A lower rank uses the differenced Gram matrix modulo the same prime and meets the smaller of the B rank and orbit size minus one. Inner products use exactly representable integers, with absolute sums at most $135^2\cdot96^2<2^{53}$. The hundreds of invisible directions occur in operator space on the same 50 levels.
