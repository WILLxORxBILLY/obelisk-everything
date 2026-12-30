# 03 · A quantitative return to the exact base

## Theorem 3

There is a nonzero tolerance region in which **quantum** dimension on the ten vertices is already $\Theta((4/3)^T)$ with absolute constants. Specifically let $2\le H\le T$ and
$$
 \varepsilon\ \le\ 9^{-(H+1)}2^{-16\cdot 2^H}.
$$
Then $D_Q(T,\varepsilon)\ge(4/3)^{H-2}/3$. Take $H=T$ for the assertion, or restrict to a shorter horizon. This is a sufficient scale, possibly very far from necessary. The double exponential dependence on the number of steps in the precision budget comes from repeated angular splitting, not from an assertion of tightness.

### Future tests in a common physical space

Use the first $H$ steps. For vertex $q$ at depth budget $t$, consider all legal suffixes of length at most $H-t$ ending in a demand. For each, take the contraction consisting of the suffix unitary, terminal isometry and projection orthogonal to the demanded output support tensored with the environment. Call a subspace good at amplitude $u$ for a set of vertices if every such contraction for every member has norm at most $u$ on the subspace. No projection is performed during the experiment. A common letter preserves goodness on its defined images at budget $t+1$. By the union bound on expectations on an eigenbasis of the initial density matrix, some initial unit vector is good for the start at $u_0=\sqrt{9^{H+1}\varepsilon}$. This selects a proof vector, with no assumption of a definite starting state.

Use $u_{t+1}=4\sqrt{u_t}$. Then $u_t\le16(u_0/16)^{2^{-t}}\le1/16$ through the horizon. At zero use Report 05 directly. Two spaces good for opposite present demands have a concatenation map $(v,w)\mapsto v+w$ of minimum singular value at least $1/3$ on their abstract orthogonal sum. Indeed, for unit vectors their overlap after dilation is at most $1/\sqrt2+2u_t$ by projecting each to its required support, with telescoping errors. This is below $8/9$. Their sum is good at $3\sqrt2 u_t$ for any shared tests.

### Split by angle before applying a letter

Take two subspaces of the same dimension $d$, good at $u=u_t$ for profiles $S_0,S_1$. Use their principal unit vector pairs $e_i,f_i$ with nonnegative diagonal cross Gram and other cross entries zero. Count as close the $w$ pairs with $\|e_i-f_i\|\le\sqrt u$. The span of the close $e_i$ is good for the union at $u+\sqrt u$, since the differences are mutually orthogonal. The span of **all** $e_i$ and the remaining $f_i$ has dimension $2d-w$ and is good for every test common to the two profiles at $2\sqrt u$. Indeed the synthesis minimum singular value is at least $\sqrt{u/2}$ on the retained basis list. Thus after a reset with identical profile images the latter span is usable. For the close spans used in a gate from distinct banks, the direct-sum estimate above is applied to the original $e_i$, which already satisfy the opposite present demands at $u$. The resulting bound $3\sqrt2(u+\sqrt u)$ would exceed $4\sqrt u$. Use instead the actual singular value $\sqrt{1-1/\sqrt2-2u}\ge 2/5$ for $u\le1/16$ and, for the recurrence below, the stronger $u\le1/256$ at **input** steps $t<H$. Then
$$
 \sqrt{1-1/\sqrt2-2u}>1/2,\qquad
 2\sqrt2(u+\sqrt u)<4\sqrt u .
$$
The input bound follows from $u_H\le1/16$ and the recurrence. This use of a single common test across banks is required for the singular-value estimate.

### The same dimension inequalities

Let $d_b(t)$ be the smaller over positions of the maximum good dimension for the two sides at that position in bank $b$. Use arbitrary maximizing spaces shrunk to that smaller dimension. Apply the split separately within each bank. With $s_t=\sum_b d_b(t)$ and $w_t$ the total close count, resets give $s_{t+1}\ge2s_t-w_t$. The merged close spaces through each gate give $s_{t+1}\ge2w_t$. As before $s_t\le D$ by present demands and $s_{t+1}\ge(4/3)s_t$.

Track a space of dimension $m_t$ good for the common image after either upper reset (each reset individually puts the space at its own destination). Start with $m_0=1$. After the resets the two image spaces at budget $t+1$ have dimension $m_t$ and goodness $u_t$ for their respective upper vertices. Split them there, giving $z_{t+1}$ close pairs. Their large span serves both resets individually at amplitude $u_{t+1}$, so $m_{t+1}=2m_t-z_{t+1}$ is available. Formally the tests on $m_t$ are just the two families beginning with the respective reset, and each is legal from both upper vertices. The close part serves the upper pair at $u_{t+1}$, hence exit and position resets give $s_{t+3}\ge z_{t+1}$ when in range.

For $N=H-2$, $\lambda=4/3$, telescope
$$
 1=2^{-N}m_N+\sum_{t=1}^N2^{-t}z_t
 \le D(2^{-N}+\lambda^{-N}\sum_{t=1}^N(\lambda/2)^t)
 \le 3D\lambda^{-N}.
$$
All dimensions refer to linear test subspaces. No approximate history is treated as an exact member of an output support. The proof gives a way to certify a positive radius for a rank obstruction even with mixed preparation and nonorthogonal outputs. The intermediate accuracy window between this lower test and the coherent upper test remains open.
