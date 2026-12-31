# 02 · A deterministic final test against all rival frames

**Theorem 19.1.** On the promised class, for any proposed orthonormal frame there is a uniform polynomial construction of $O(r^2)$ scalar comparisons whose clean response differs from the proposal in $\Omega(r^2)$ places for **every** other frame. The decoder for this test is a discrepancy count. It requires no search over frames. Repetition gives an exact terminal decision with $O(r^2+T)$ queries for any $T$ substitutions. All queries after the proposal are fixed.

This is a proof of a particular candidate under the promise, not an efficient decoder for a universal fixed panel. The candidate itself is acquired in §03. The rival is a fixed orthonormal frame, never a trial index available to the algorithm.

## Why cubes

Use the proposed basis as chart. For a true factor with coordinates $w$, a product on the proposed chart differs in its coordinate along that factor by
$$
               (w^t x)(w^t y)+w^t(x\odot y).
$$
A wrong proposal has such a $w$ of weight at least two, since a frame of distinct axes is the proposal. If the two terms differ, the actual vector product differs from the predicted vector. Orthogonality prevents other factors from canceling this discrepancy.

Choose scalar functions $f_i$ on a function field in characteristic two, regular away from one rational place and with **distinct** pole orders there, allowing a constant of order zero. Use the function
$$
 R_w=\left(\sum_i w_i f_i\right)^3+\sum_i w_i f_i^3
     =\sum_{i\ne j} w_i w_j f_i^2 f_j.
$$
For the two largest occupied pole orders $a>b$, the unique leading pole has order $2a+b$. Its coefficient cannot cancel. Thus **one fixed ordered list** works for every potential hidden $w$ of weight at least two, including across different rivals.

At an evaluation place expand $f_i$ and $f_i^2$ in a public binary basis of the constant field. Use every pair of binary component rows of those two lists as $x,y$. If $R_w$ is nonzero there, at least one component pair must exhibit the displayed binary discrepancy. Indeed multiplying each such discrepancy by the associated pair of field basis elements and summing gives $R_w$. This argument uses only linear combinations to specify the probe. Each response is a binary scalar query $C(x,y,z)$. No extension-field measurement is assumed. Use every row of a constant-rate, positive-distance binary linear encoder as $z$. A single nonzero vector discrepancy now forces linearly many actual bit discrepancies.

## Uniform construction and numbers

Here are the precise external mathematical inputs. [Guruswami and Xing, §4.4.1–3](https://dl.acm.org/doi/full/10.1145/3506668) gives the rational points, one-point spaces, polynomial basis computation and genus of the Garcia–Stichtenoth tower. See also [Shum et al., IEEE IT 47 (2001)](https://ieeexplore.ieee.org/document/945244) for the generator construction. These results concern polynomial-time preprocessing of public evaluation lists. This step uses no responses from the unknown form.

Take the tower over $\mathbb F_{256}$ with $x_{i+1}^{16}+x_{i+1}=x_i^{16}/(x_i^{15}+1)$. Let $Q=16^e$ be the smallest such power at least $r$, $e\ge1$. At level $e$ there are $15Q$ evaluation points from the split fibres and a separate infinity place. The genus $g_e$ is less than $Q$. In level one use the rational line. Use pole orders $2g_e,\ldots,2g_e+r-1$ at infinity. For positive genus, Riemann–Roch gives consecutive dimension increases there. Compute bases of the nested one-point spaces and keep one evaluation vector outside the preceding span at each increase. Evaluation is injective because even the largest degree $D=2g_e+r-1$ is smaller than the evaluation count. In genus zero just take successive monomials starting with one. The $r$ vectors of length $15Q$ suffice as installed tables, independent of the proposal. No representation of divisors is needed on a live query.

The pole bound $3D<9Q$ gives at least $6Q$ nonzero evaluations of every $R_w$ in question by the equality of zero and pole degrees. There are 64 component pairs per point. Use [Papers' binary axis](peer_codes.py) on $z$ of length $N_r\le32r$ with guaranteed decoding threshold $h_r\ge N_r/64$, as checked in §03. In particular the minimum nonzero weight is at least $r/64$. This gives
$$
         q_v=15Q\cdot64N_r\le491520r^2,\qquad
         d_v\ge6Qr/64 .
$$
Take any repetition count $R$ with $R d_v>2T$, using the lower bound if desired. Accept iff there are at most $T$ discrepancies **in this entire verification**, independently on each visit. If the candidate is true, every apparent discrepancy is charged to damage. A rival cannot pass even if all flips concentrate here. An invalid basis is refused before this test.

## Smaller explicit controls

For $r\le 42$ one may instead take $f_i(t)=t^i$ for $0\le i<r$ on the rational line over $\mathbb F_{256}$ and use any $6r$ distinct finite arguments. At least $6r-3(r-1)$ of these are nonzero on $R_w$. [The executable](seal.py) includes this uniform short version. For smaller ranks it also constructs a denser binary panel by exact enumeration of the potential *single columns*, without enumerating rival frames. That finite optimization is deliberately outside the asymptotic complexity proof. Its polynomial-time alternative is the function construction. For larger ranks the proof invokes the published tower algorithm. The replay does not implement the general Riemann–Roch basis generator.

For any size a compact checkable instance of the certificate consists of pairs of binary rows, a third-axis encoder, and lower bounds $d_1,d_2$ for the number of violated pairs per nonsingleton odd column and for nonzero encoded weight. Their product is a lower bound on the response-word Hamming distance. The finite replay checks the two individual minima, all rank-six rival pairs independently, and, in §04, an unrestricted optimum for fixed verification at rank six. The bound need not be the actual minimum distance.
