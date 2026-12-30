# 03 · Two internal branches beat the single symmetric frame

For the same [experiment](../capacity/Bloch.md), use two independent instances of the graph in [01](01-primal.md), in a direct sum. Retain the identical signed swap and sign flips within each. Let $(A_j,Y_j)$ be the symmetric upper triangles in [mix32.txt](certificates/mix32.txt) in order $A_1,Y_1,A_2,Y_2$ divided by $10^{13}$. Set
$$
 V_j=L+TL A_j,\quad H_j=V_j(Y_j+I_2\otimes R)V_j^t,\quad G_j=T H_j T^t .
$$
Determine a common $R$ by **one** equation $\mathrm{Tr}_E(H_1+H_2)=\sigma_{0,++}/2$. This is not imposed on each block separately. Use $2(H_1\oplus H_2)$ and $2(G_1\oplus G_2)$ at the base command and conjugate for every other command. The output map sums the two partial traces, the same operation at every stop. The incoming letter implements the reversible update of [HiddenQuantum](../capacity/HiddenQuantum.md). No terminal operation receives it. No intermediate output or flag is released.

Both $M_j=H_j+G_j$ are positive definite. Each graph is orthogonal to its mate. The branch masses $p_j=\mathrm{Tr}M_j$ are independent of both the command and the origin. With $\bar M_j$ the sign twirl, the cost is
$$
 1+\sum_j\big(S(\bar M_j)-S(M_j)\big)
 =1.27054182292602871\ \pm 2.14\cdot10^{-18}
$$
using homogeneous entropy $S(A)=-\mathrm{Tr}(A\log_2 A)$. Transitivity again makes the uniform prior worst. A branch by itself has **different** output marginals and cannot be selected as a cheaper implementation.

| Block | Mass | Cost if normalized |
|---|---:|---:|
| A | 0.450891575312 | 1.270866806897 |
| B | 0.549108424688 | 1.270274967551 |

[mixture.py](mixture.py) checks the marginals, products, rank via positivity of the sum, and entropy by exact polynomial shifts. [Intervals](certificates/mix.json). A second implementation [crosscheck.py](crosscheck.py) uses explicit frame rows, Kronecker inversion, scaled integer inertia and a log series. [Receipt](certificates/crosscheck.log). The second calculation gives the same enclosure to twelve decimal places.

**How the previous candidate failed.** Splitting the 16-dimensional witness into two identical copies allows opposite infinitesimal marginal changes. A numerical second-variation search found negative curvature there. This led to the two independent graph fits above. The rigorous refutation of optimality is the strict comparison of certified costs. The numerical Hessian is not needed in the proof. Splitting these two blocks again in a local search brought no comparable improvement. This does not prove stability against larger coherent perturbations.

## An exact dual target for further work

The following converts the global question to one support inequality. All matrices below may be complex. Let the sign group act by any finite unitary representation $U_z=V_z\otimes X_z$ with the prescribed output flips. Let $H,G$ be positive with orthogonal ranges, $\mathrm{Tr}(H+G)=1$, and let
$$
 M=H+G,\quad \mathcal T M=\tfrac14\sum_z U_z M U_z^*,\quad
 P(H,G)=\mathrm{Tr}_E H+S(\mathrm{Tr}_E G)S.
$$
Associate cost $D_{\rm nat}(M\Vert\mathcal T M)$. The infimum at $P(H,G)=\sigma_{0,++}$ equals $(R-1)\ln2$.

Indeed, attach an exchanged summand. The origin-zero signal is $H\oplus (I\otimes S)G(I\otimes S)$ and origin one uses the reverse roles. For other letters conjugate in the first summand by the given representation and in the second use exchanged labels before swapping outputs. The uniform origin entropy is one and both averaged ensembles give the stated divergence. Conversely from any admissible exact extension, place its four sign pairs in four equal direct summands at the base command, undoing their local output flips, with a factor of one half for the origin. The sign action permutes the summands by group translation while flipping the output. The resulting $P$ is the target and the divergence is the original averaged sign information. This also explains why a common output constraint is the correct one under mixing.

This optimization has an attained **output-side** dual
$$
 (R-1)\ln2=\max_Y \mathrm{Tr}(Y\sigma_{0,++})
$$
where $Y$ is Hermitian and $\mathrm{Tr}(Y P(H,G))\le D_{\rm nat}(M\Vert\mathcal T M)$ for every such atom in **all** dimensions. The value as a function of the target is convex by direct sums, finite on the state space (use $H$ alone), and bounded between zero and $\ln4$. It has a supporting affine function at the faithful target. Absorb the constant in the identity. This establishes dual attainment without asserting primal attainment.

Equivalently, for every projection $F$ and every faithful invariant density $K$ in each representation require
$$
 \mathrm{Tr}_{F} \exp\!\left[F(\log K+I\otimes Y)F\right]
 +\mathrm{Tr}_{F^\perp}\exp\!\left[F^\perp(\log K+I\otimes SYS)F^\perp\right]\le1 ,
$$
with exponentials taken on the indicated ranges. In fact $D(M\Vert\mathcal T M)=\inf_K D(M\Vert K)$ by conditional expectation and approximation by faithful invariant densities. For a fixed support split $F,F^\perp$ the Gibbs variational principle on the two blocks gives exactly the log of this partition sum for the supremum of reward minus divergence. This proof includes zero blocks by continuity. A proposed optimal supporting matrix must pass every test. If a finite mixture attains it, every positive-weight atom must be tight. For faithful twirls each such atom must equal the two Gibbs blocks at its own twirl. This is a necessary condition. Checking only the observed representation would leave the universal inequality unproved.
