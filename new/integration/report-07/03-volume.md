# 03 · A converse from the volume of actual future tests

The one-step principal-angle argument in Report 06 divided the available log precision between a span and an intersection. Here the division can be very unequal. A cropped log determinant charges a lost direction to a **change** in a spectral count. Waiting many steps either builds that change or forces transport through a common gate. This proof never asks for a probe or a bank log from a physical state.

## Test operators

On the memory space of any proposed device let $E_A,E_B$ be the pullbacks under the fixed terminal channel of the projections off the required pure outputs. For each vertex $q$, form
$$
 C_t(q)=\tfrac14\sum_{w}16^{-|w|}U_w^* E_{q w} U_w .
$$
Sum only over legal suffixes of length at most $T-t$ ending in a demand, including the empty suffix where appropriate. The notation $E_{qw}$ selects its demanded effect. At most nine letters occur, so $C_t\le(4/7)I$ and the two-side sums below can be bounded by $2I$. These positive forms decrease with $t$ and for each defined transition dominate $\beta U_a^*C_{t+1}(qa)U_a$ with $\beta=1/16$. Uniform terminal accuracy implies $\operatorname{Tr}(\rho_{\rm start} C_0(u))\le\varepsilon$, so at least one eigenvalue is at most $\varepsilon$, also for mixed preparation.

Use the following six forms with the indicated weights,
$$
 P_{bi}=C_t(b,L,i)+C_t(b,R,i)\quad(\text{weight }1),
 \qquad P_u=C_t(u),\ P_v=C_t(v)\quad(\text{weight }1/8).
$$
Let $N_P(x)$ count eigenvalues at most $e^{-x}$ and let $S_t(x)$ be their weighted sum. Thus $S_0(L)\ge1/8$, $S_t\le5D$, and at fixed precision $S_t$ is nondecreasing in time.

## The volume estimate

Take $0<a<u$ and set
$$
 \Phi(P)=\ln\det(P+e^{-a}I)-\ln\det(P+e^{-u}I),\qquad
 f(P)=(P+e^{-u}I)(P+e^{-a}I)^{-1}.
$$
If $0\le R\le P\le2I$ then $f(R)\le f(P)$ by inversion. Suppose an $m$-space has $R$-form at most $e^{-u}$ and $P$-form at least $e^{-b}$ on every unit vector. Then
$$
 \Phi(R)-\Phi(P)\ \ge\ m(u-a-b-\ln6).
$$
Indeed there $f(R)$ has form at most $2e^{a-u}$, whereas $f(P)\ge P/3$. At least $m$ generalized eigenvalues of $(f(P),f(R))$ are at least $e^{u-a-b}/6$ by min-max and the rest are at least one. This uses the **forms** on one subspace. It would be invalid to assume their eigenvectors coincide.

For $\Psi_t=\sum_P {\rm weight}(P)\Phi(P)$ one also has
$$
 \Psi_t\le u S_t(a/2)+5D e^{-a/2},\qquad
 \sum_P{\rm weight}(P)(\Phi(\beta P)-\Phi(P))
 \le (\ln16)S_t(a/2)+80D e^{-a/2}.
$$
On a low eigenvalue use the width of the interval and the maximum shift $\ln16$. Above $e^{-a/2}$ use $\ln(1+x)\le x$.

## Spend the loss or use the gate

Fix $0<\delta\le1/10$, $a=\delta u$, $b=(1-2\delta)u$, $B=(1-3\delta)u$. Assume $\delta u$ sufficiently large. For each $P=P_{bi}$ let $Q=P_{b,1-i}$, and similarly swap $P_u,P_v$ (here the bank subscript is distinct from the scalar $b$). Compress $Q$ to the low $P$-space counted by $N_P(u)$. Call the dimension above $e^{-b}$ in this compression $m_P$ and the remaining dimension $k_P$. On the latter subspace $P+Q$ has form at most $2e^{-b}$.

For each reset target $j$ in that pair, $R=\beta U_j^*P'_j U_j$ is dominated by **both** $P$ and $Q$, with primes at time $t+1$. Thus
$$
 m_P(\delta u-\ln6)\le\Phi(\beta P'_j)-\Phi(Q).
$$
Average over the two targets and sum over the six sources with weights. The right side is exactly $\Psi_{t+1}-\Psi_t$ plus the shift term at $t+1$. This is why the loss can be amortized.

For each bank take the larger $k_P$ space from its two positions. It serves all four obligations of its bank at form cost $2e^{-b}$. The two chosen bank spaces have concatenation minimum singular value greater than $1/2$ for large $b$. Indeed their unit vectors obey the two opposite present demands with complementary probability at most $8e^{-b}$. In a common terminal dilation their overlap is at most $1/\sqrt2+2\sqrt{8e^{-b}}$. Therefore their sum is direct. Every gate takes each chosen space to a subspace with form cost at most $32e^{-b}$ for its destination pair. This uses the legal left position 0 and right position 1 only. On their sum the cost is at most $256e^{-b}$ by the singular value bound and the squared triangle inequality, hence at most $e^{-B}$.

All **four** gate targets thus count at least the sum of the two chosen dimensions. The sum of lower $k_P$ is at most half the next lower count at $B$. The two upper $k_P$ spaces each serve the upper union and exit to the pair at bank zero, position zero, so their weighted contribution is at most a quarter of the next lower count. We obtain
$$
 S_t(u)\le \tfrac34 S_{t+1}(B)+
 \frac{\Psi_{t+1}-\Psi_t+(\ln16) S_{t+1}(a/2)+80D e^{-a/2}}{\delta u-\ln6}.
$$

## Iterate two different losses of precision

It suffices to handle $\ln D\le 2T$, since the asserted interior lower bound is sublinear. Assume $u\ge T^4$, $\delta\ge1/(100\ln T)$ and $1\le m\le T-t$. Average over $m$ consecutive steps at the same $u$, using monotonicity of $S$ and the bound on $\Psi_{t+m}$. For $S_t(u)\ge1/8$ and sufficiently large $T$, the exponentially small tails can be absorbed to give
$$
 S_t(u)\le 0.76 S_{t+m}(B)+\frac{3}{m\delta} S_{t+m}(a/2).
$$
For example move a tail of at most $0.001S_t(u)$ to the left first. Hence one of the following must hold,
$$
 S_{t+m}((1-3\delta)u)\ge\tfrac65 S_t(u),
 \qquad
 S_{t+m}(\delta u/2)\ge(m\delta/100)S_t(u).
$$
Indeed $0.76(6/5)+3/100<1$. The first choice uses little precision. The other buys a large increase in rank.

For $\ln T\ll r\ll T$ set $X=T/r$, $\delta=1/(32\ln X)$, $m=\lfloor\delta X\rfloor$. Start at $u=L$ and iterate a valid choice while $u\ge T^4$. Both multipliers exceed one eventually. Each step consumes at least $3\delta$ of $\ln u$, so there are at most $1+r/(3\delta)$ steps and all fit in $T$. The log gain per unit of log precision consumed is at least
$$
 \min\left\{\frac{\ln(6/5)}{-\ln(1-3\delta)},\
 \frac{\ln(m\delta/100)}{\ln(2/\delta)}\right\}
 =(1+o(1))\frac{\ln X}{\ln\ln X}.
$$
We consume at least $r-4\ln T$, starting with $1/8$ and ending at most $5D$. This proves the leading lower constant in 01. The cutoff $T^4$ is a convenience for controlling the discounted shift and tiny spectral tails. Extrapolating this particular estimate down to fixed $L$ would be unjustified.
