# C1b · A uniform finite spin-geometry theorem

An independent refinement of [C1](Cohen.md#c1--a-finite-rate-obstruction-inside-the-graph-model). The input is the ordinary tensor realization from [Cohen et al., B13–26, C18, (60–64)](https://arxiv.org/pdf/2612.47228v1#page=19). This proof uses the standard spin coherent state resolution as a mathematical dilation. It makes no foundational claim about deriving that resolution from bare logic.

**Theorem.** For any finite set of distinct legs of positive spins $s_i$ in any normalized state, including with spectators, set

$$K_{ij}=J_i\cdot J_j/(s_i s_j),\qquad
\eta=\max_{i\ne j}\operatorname{Var}K_{ij},\qquad
\delta_*=\max_i (s_i+1)^{-1}.$$

There are unit vectors $u_i$ in real three-space such that **all** directed half-unit probabilities in (58) have maximum absolute error $O(\sqrt\eta+\delta_*)$, with an absolute constant even as the number of legs varies. In particular two-probe data as in [C2](Cohen.md#c2--exact-prediction-and-readout) suffice to certify the approximation without measuring the axes. The exponent $1/2$ cannot increase even with an additive inverse-spin term. This answers the rate question under the variance convention (64),(69). It does not improve or challenge a statement with an unspecified vanishing tolerance.

## Proof

Write $T_i=J_i/(s_i+1)$, $d_i=(s_i+1)^{-1}$. Embed a spin in functions on the sphere by
$V_i v(n)=\sqrt{2s_i+1}\langle n|v\rangle$
using uniform probability and the highest weight ray along $n$, with any measurable phase convention. Write $N_i$ for the three coordinate multipliers. Then

$$V_i^*V_i=1,\quad V_i^*N_i V_i=T_i,\quad
\sum_k N_{ik}V_i T_{ik}=(1-d_i)V_i.$$

Indeed, in the symmetric tensor basis with $b$ up spins the density for $p=(1+n_z)/2$ is $(2s+1){2s\choose b}p^b(1-p)^{2s-b}$. Azimuth kills off-diagonals for $1,n_z$. The beta integral gives mass one and mean $n_z=(b-s)/(s+1)$. Rotate for the other axes. The last identity is pointwise from $\langle n|n\cdot J=s\langle n|$. Thus $E_{ik}=N_{ik}V_i-V_iT_{ik}$ has range perpendicular to the local image and

$$\sum_k E_{ik}^*E_{ik}=d_i I,\qquad
\sum_k E_{ik}T_{ik}=0,$$

since $T_i^2=1-d_i$. Use the tensor product isometry $V$ on any **four** legs, with identity elsewhere. Purify if necessary. Their joint classical unit directions have law given by the squared norm density of $V\psi$. Let $G$ be their mean Gram. Its diagonal is one, and off-diagonal entries are $\langle T_i\cdot T_j\rangle$. In particular $G$ also equals the operator mean Gram of $T$ plus $\mathrm{diag}(d_i)$.

For unit four-vectors $a,b$, put $Y_a=\sum a_iN_i$, $T_a=\sum a_iT_i$, $\lambda_a=a^tGa$. We claim

$$\|Y_a\cdot Y_b-a^tGb\|_{L^2}
\le 4\sqrt\eta+\sqrt{3\delta_*}(\sqrt{\lambda_a}+\sqrt{\lambda_b})+12\delta_*.$$

Expand $(Y_a\cdot Y_b)V\psi$ according to which local images are left. Equal indices contribute a scalar exactly. With all four factors in the image, subtract the mean. Each off-diagonal residual has norm at most $\sqrt\eta$, and $\|a\|_1\|b\|_1\le4$. With only site $i$ outside, one term is $a_i\sum_k E_{ik}(T_b)_k\psi$ with the other isometries understood. The missing same-index summand is zero by the last cancellation above. Cauchy–Schwarz uses $\sum_k\|E_{ik}\|^2\le 3d_i$ and $\sum_k\|(T_b)_k\psi\|^2\le\lambda_b$. Orthogonality across sites then gives $\sqrt{3\delta_*\lambda_b}$, and exchanging $a,b$ supplies the other term. With two sites outside, each ordered term $\sum_k E_{ik}\otimes E_{jk}$ has norm at most $3\delta_*$ by the triangle inequality. This proves the displayed estimate by summing absolute weights.

Take an orthonormal eigenbasis of $G$ and divide each $Y_a$ by $\sqrt{\lambda_a}$. If the least eigenvalue exceeded $1024(\sqrt\eta+\delta_*)$, every entry of their random Gram would have RMS difference from identity at most $16/1024+2\sqrt{3/1024}<1/4$. That gives expected squared Frobenius distance below one. But each realization has rank at most three, so evaluating on its unit null vector gives distance at least one. This contradiction bounds the least eigenvalue of every four-leg submatrix.

Finally factor the **whole** $G$ as a unit Gram. If its rank exceeds three choose the triple of largest Gram determinant $D$. Adjoin any fourth vector. Its squared residual to that span is the four-determinant divided by $D$. The product of the largest three eigenvalues is bounded by the sum of all four triple minors, at most $4D$ (compare coefficients of the characteristic polynomial). Thus every squared residual is at most $4096(\sqrt\eta+\delta_*)$. Projection changes each entry by at most this amount and normalizing the projected vectors costs at most this again by Cauchy–Schwarz. If the bound exceeds one, use arbitrary unit vectors instead. If rank is at most three no projection is needed. The difference between $G_{ij}$ and $\langle K_{ij}\rangle$ is $O(\delta_*)$ by the scaling and bounded component norms. [C2](Cohen.md#c2--exact-prediction-and-readout), complementation, reversal and [D5](https://arxiv.org/pdf/2612.47228v1#page=43) finish the proof.

## Sharpness in trees

Replace the two intermediate spins in C1 by $2s-t$ and the total by $4s-3t$, with $1\le t=o(s)$ integral. The same triangle bounds give deficits at most $3t$. For a leaf and the spectator use excess over the minimum instead. The dot product mean is $[c(2s-t)-2c(s)]/2$ within and $[c(4s-3t)-2c(2s-t)]/8$ across, where $c(u)=u(u+1)$. Thus the two minus probabilities are

$$a_t=\frac{t(4s+1-t)}{2s(2s+1)},\qquad
b_t=\frac{2st-(7t^2-t)/8}{s(2s+1)}.$$

Both are asymptotic to $t/s$. The three small cosine eigenvalues are asymptotic to $2t/s$, so the best uniform probability error is $\Omega(t/s)$ as in C1. Meanwhile $\eta=O(t^2/s^2)$ by the support width. For either sender, either sign choice and any positive history of $H=o(s)$ repetitions on that pair, the same total $j$ persists by equivariance. The deficit or excess grows by at most $H$. All spins remain comparable to $s$. The formula for $p_-$ near the maximum or $p_+$ near the minimum then gives $O((1+t+H)/s)$, also for the reversed signs by D5. This proves the N-shot condition even on rare histories. Taking $t=\lfloor\sqrt s\rfloor$ rules out $O(\eta^\alpha+1/s)$ for every $\alpha>1/2$.

This is a bound on the probability table. Near a parallel pair the inverse cosine itself is ill-conditioned. The directions are defined only up to a common orthogonal transformation. The unrelated [local tomography count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LocalTomography.lean#L6-L23) assumes a composite rule and compares a specific list of spin factors. No such rule is extracted here.
