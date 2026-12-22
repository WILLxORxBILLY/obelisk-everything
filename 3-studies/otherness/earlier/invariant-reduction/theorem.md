# How many distinctions does a new interaction reveal?

**A finite-dimensional coding theorem for Obelisk · 11 December 2026**

Suppose someone prepares a message. Every experiment currently available gives exactly the same statistics for every message. A new interaction then becomes available. How many messages can now be read without a single error? What if the act of reading must preserve every old observable, even on inputs outside the code?

The answers differ even when the physical system has only two levels. If the old experiment reads $Z$, the states $|+\rangle$ and $|-\rangle$ agree on every old question. Opening $X$ reveals a bit. A readout that preserves all $Z$ statistics on **every** input can reveal none of that bit.

The [earlier boundary-energy derivation, §§1–4](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/overlap/BoundaryEnergy.md) obtained a Holevo information bound, an identical-restriction supremum with unrestricted reference, and a protected count. It expressly left general perfect decoding out of that supremum. Here the messages have **identical old states and orthogonal new supports at every block length used**. The results below are paper proofs. The accompanying programs test finite instances. No claim of publication priority or Lean certification of this coding theorem is made.

## 1. What must be specified

Let $B\subseteq R$ be a unital inclusion of finite-dimensional complex matrix algebras, allowing direct sums. The old questions are all effects of $B$, the new questions all effects of $R$. Assume arbitrary preparations, including mixed states. For $n$ copies use the tensor inclusion and permit joint preparation and joint decoding. An optional reference of dimension $f_n$ is visible on **both** sides. It may be correlated with the system. There is no secret key.

Write the inclusion in block form, with $M=(m_{ia})$ its restriction multiplicities.

$$
 B=\bigoplus_a \operatorname{End}(U_a),\quad d_a=\dim U_a,\qquad
 R=\bigoplus_i\operatorname{End}(V_i),\quad
 V_i=\bigoplus_a U_a\otimes\mathbb C^{m_{ia}}.
$$

An old observable acts on each copy of $U_a$ in the indicated way. The labels $i$ and $a$ index new and old blocks respectively. With ordinary matrix traces a state consists of positive blocks $\rho_i$ of total trace one. Its old state, including the reference of dimension $f$, is

$$
 \sigma_a=\sum_{i:m_{ia}>0}\operatorname{Tr}_{m_{ia}}\rho_{i;aa}.
$$

Here the reference is grouped with $U_a$. Off-diagonal entries between different $a$ disappear. Equivalent copies of $a$ across new blocks contribute to the same old block. The dimensions and the integer matrix classify the inclusion up to unitary changes of coordinates and relabelling, by decomposition into irreducible representations. If a third algebra opens with inclusion matrix $N$, the composite has matrix $NM$.

Write $K_n(f_n)$ for the largest number of messages with one common restriction and perfectly distinguishable new states. Orthogonal supports are equivalent to perfect distinguishability. Indeed the correct POVM effect must act as identity on its own support and vanish on all others. Conversely measure the support projections, assigning unused space arbitrarily. All logarithms in the proof have base two.

## 2. A single new block has an exact answer

If $R$ has one matrix block, use $m_a=m_{1a}$ and $h_a=\min(m_a,d_af)$. Then

$$
 \boxed{K_1(f)=\sum_a m_a h_a.}
$$

This includes unequal block sizes. For a group twirl the upper bound is the one in [Bartlett, Rudolph and Spekkens, Theorem 2, Eq. 53](https://arxiv.org/pdf/quant-ph/0403161#page=11) with the erased representation dimension placed in $m_a$. The following rectangular Fourier construction attains the sum, with one common restriction, even when the summands differ. It adapts the [square-block construction in causal boundary rigidity](/Users/will/Developer/obelisk-v6/research/causal-boundary-rigidity/README.md#L41-L50) by keeping only $h_a$ Fourier columns per block.

**Upper bound, valid for any number of rows.** Put $h_{ia}=\min(m_{ia},d_af)$ and $W_{ia}=\sqrt{m_{ia}h_{ia}}$. Write $p_a=\operatorname{Tr}\sigma_a$. For $K$ equiprobable private messages and any decoder with success probability $p_{\rm ok}$,

$$
 Kp_{\rm ok}\ \le\ \|W\sqrt p\|_2^2\ \le\ \|W\|_{\rm op}^2.
$$

In a slot with multiplicity $m$ any positive $X$ satisfies $X\le h(\operatorname{Tr}_m X)\otimes I_m$. For a pure vector this follows by whitening its reduced state on its support, leaving a vector of squared norm its Schmidt rank, at most $h$. Sum the pure bounds for a positive matrix. Thus $\rho_{i;aa}\le h_{ia}\sigma_a\otimes I_{m_{ia}}$. Positivity bounds the length of $\rho_i^{1/2}\sum_a z_a$ by the sum of the lengths for the individual slots. Weighted Cauchy–Schwarz gives, for any $t_a>0$ in that row,

$$
 \rho_i\le \left(\sum_a h_{ia}/t_a\right)
 \bigoplus_a t_a(\sigma_a\otimes I_{m_{ia}}).
$$

Sum against the decoder effects over messages. The same right side bounds every message, so its trace bounds the sum of successes in this row. Minimize $(\sum h_{ia}/t_a)(\sum t_a m_{ia}p_a)$ by $t_a=\sqrt{h_{ia}/(m_{ia}p_a)}$. Zero-mass or absent slots can be omitted by positivity. Summing rows proves the bound. With one row its squared norm is the claimed sum.

**Construction.** Put $K=\sum m_a h_a$. Partition the integers from $0$ through $K-1$ into consecutive intervals of lengths $m_a h_a$, starting at $b_a$. Choose $h_a$ orthonormal vectors $|a,q\rangle$ in each amplified old block. For $j=0,\ldots,K-1$ use the vector

$$
 |\psi_j\rangle=\frac1{\sqrt K}
 \sum_{a}\sum_{p=0}^{m_a-1}\sum_{q=0}^{h_a-1}
 e^{2\pi i pq/m_a}
 e^{2\pi i j(b_a+p h_a+q)/K}
 |a,q\rangle\otimes |p\rangle .
$$

The inner product for messages $j,k$ is the complete Fourier sum of frequency $k-j$ divided by $K$. The first phase cancels. Within old block $a$ the $(q,q')$ entry after restriction is a constant times $\sum_p e^{2\pi i p(q-q')/m_a}$. This vanishes for distinct $q,q'$ because $h_a\le m_a$. The common block is $m_a I_{h_a}/K$ on its support. Thus every old measurement agrees and one projective measurement distinguishes all messages. The same proof works on any tensor power with one new block.

## 3. A four-dimensional example

Take $B=\mathbb C\oplus M_2\hookrightarrow M_4=R$ by $(z,D)\mapsto\operatorname{diag}(z,z,D)$. Hence $M=(2,1)$ and $d=(1,2)$. No reference is needed for the following comparison.

| Old slot | Multiplicity | Available old dimension | Number of Fourier coordinates |
| --- | ---: | ---: | ---: |
| $00$ | 4 | 1 | 4 |
| $01$ | 2 | 2 | 4 |
| $10$ | 2 | 2 | 4 |
| $11$ | 1 | 4 | 1 |

For one copy the count is $2+1=3$. Two independent codes give nine. A joint code gives **thirteen**, and the upper bound rules out fourteen. The two mixed slots supply the four additional coordinates. The dimension unused on one side of one copy can pair with multiplicity on the other copy. The old observer may perform **all joint old tests** and still learns nothing about the message.

For $n$ copies the exact count with reference $f$ is

$$
 K_n(f)=\sum_{j=0}^n {n\choose j}\,2^j\min(2^j,2^{n-j}f).
$$

With $f=1$ the rate tends to two bits per copy. The whole space bounds it above by $4^n$. The middle term alone achieves $4^n$ up to a polynomial factor. With enough reference the count is $5^n$. Section 5 derives the smallest reference growth rate that attains this latter exponent.

## 4. The general rate and an exact code at every chosen type

Let $f_n=\lfloor 2^{nR_0}\rfloor$, $R_0\ge0$. For a joint probability table $P$ on the occupied entries of $M$, use the random labels $I,A$ with that law. Define
$$
 \ell= \mathbb E_P\log m_{IA},\quad d_*=\mathbb E_P\log d_A,\qquad
 A_{R_0}(P)=H(A|I)+H(I|A)+\ell+\min\{\ell,d_*+R_0\}.
$$
Then
$$
 \boxed{\lim_{n\to\infty}\frac{\log K_n(f_n)}n
 =\max_P A_{R_0}(P).}
$$

The two conditional entropies count two different freedoms. One comes from phases between old labels in a new block. The other comes from the choice of new block compatible with an old label. The last two terms count coordinates inside a slot.

**Upper bound.** Group the entries of the tensor-power matrix $W_n$ from §2 by the empirical joint counts of the row and column sequences. A nonempty type $P$ gives a bipartite graph on its participating row and column sequences. Each row has the same number $r$ of neighbors and each column the same number $c$. This follows by permuting positions. On every edge the multiplicity is $L=2^{n\ell}$, the old dimension is $D=2^{nd_*}$, and $s=\min(L,Df_n)$. The weighted incidence matrix for this piece has norm $\sqrt{rcLs}$ by Cauchy–Schwarz on each row and the constant vectors on each side. With $T_n\le(n+1)^{|\operatorname{supp}M|}$ types the triangle inequality gives
$$
 Kp_{\rm ok}\le \|W_n\|^2\le T_n^2\max_P rcLs.
$$
The conditional multinomial counts satisfy $\log r=nH(A|I)+O(\log(n+1))$ and $\log c=nH(I|A)+O(\log(n+1))$ by the factorial formula, uniformly for fixed alphabets. This proves the upper bound, even forcing exponentially small decoding success above it under exact privacy.

**Lower bound.** Fix one joint type. We construct at least $rcLs$ divided by a polynomial in $n$ perfectly readable messages with identical restrictions. This step matters because separately attaining a different optimum in each row need not preserve a common old state.

Let $N$ be the number of columns in this piece. Set $t=\lceil\log(4Nc)\rceil$ and $b=\max(1,\lfloor c/t\rfloor)$. Color the rows in $b$ colors so every column has between one and $8t$ neighbors of each color. With one color this is automatic. Otherwise choose independently and uniformly. For each column and color the count $X$ has mean $\mu=c/b\in[t,2t]$ and
$$
 \Pr(X=0)\le e^{-\mu},\qquad
 \Pr(X>8t)\le 2^{-8t}\mathbb E 2^X
 =2^{-8t}(1+1/b)^c\le 2^{-8t}e^{2t}.
$$
The sum of both bounds over $Nb\le Nc$ events is less than one, since $e^{2t}\le 2^{4t}$. Fix a successful coloring. Randomness is used only to prove existence.

For each color separately, assign every column to one incident row of that color. Each used row can be given at least $r/(16t)$ columns. Indeed every subset of rows of this color has at least $r/(8t)$ times its size in neighbors by counting edges. Duplicate each row $\lfloor r/(8t)\rfloor$ times and match the duplicates to distinct columns. The neighbor inequality guarantees a matching. To see this, take a maximum matching. An unmatched duplicate would reach, by alternating paths, a set of duplicates with strictly fewer neighboring columns, since reaching an unmatched column would enlarge the matching. Assign leftover columns arbitrarily. When the floor is zero ignore empty rows and each used row has at least one column.

In a row assigned $k$ columns, use the §2 code on just those slots. It has $kLs$ messages and gives uniform weight $1/k$ per assigned column, with the same rank-$s$ old subspace chosen for that column across all colors. Within a color use a common message index up to the smallest such count. For every index, mix the row states with probabilities $k/N$. Every old column now has weight $1/N$ and the same normalized state $I_s/s$, independent of index and color. Distinct colors use disjoint rows, distinct indices in any used row are orthogonal. Since $b\ge c/(2t)$ this gives at least $rcLs/(32t^2)$ messages. Here $t=O(n+1)$.

Any supported $P$ can be approached by types at every sufficiently large length, by rounding the cell counts while preserving their total. Continuity proves the lower bound and existence of the limit. Exact secrecy and zero error hold before the limit. Only the optimal rate uses a limit.

## 5. Exactly when a reference can be removed

With unrestricted finite references the rate is
$$
 \boxed{C_\infty=\log\|M\|_{\rm op}^2.}
$$
This number is familiar from the minimal index of finite matrix-algebra inclusions. See [Giorgetti, §2 and Theorem 3.2](https://arxiv.org/pdf/1908.09121#page=3) and the project's [weighted overlap calculation, Theorem 1](/Users/will/.codex/worktrees/categorical-overlap/obelisk-v6/research/categorical-overlap/overlap.md). The coding statement concerns perfect classical distinctions. A particular trace-preserving reduction can have a larger complete index.

**Proof and threshold.** If the support graph is connected, choose positive unit left and right singular vectors $u,v$ for $\lambda=\|M\|_{\rm op}$. A norm maximizer can be made nonnegative by taking absolute values. The two singular equations propagate positivity along the connected graph. For a supported table $P$ with margins $p_i,q_a$,
$$
 H(A|I)+H(I|A)+2\ell
 =2\sum_{ia}P_{ia}\log\frac{m_{ia}\sqrt{p_i q_a}}{P_{ia}}
 \le 2\log\!\left(\sqrt p^{\,T}M\sqrt q\right)\le 2\log\lambda .
$$
Only positive entries of $P$ enter the sum. Equality holds at $P^*_{ia}=u_i m_{ia} v_a/\lambda$ with margins $u_i^2,v_a^2$. It is unique. Two positive singular pairs for $\lambda$ would give two positive eigenvectors of the same bipartite adjacency matrix. Scale one down until the difference is nonnegative with a zero coordinate. The eigenvector equation then propagates zero to every vertex. Jensen equality fixes the table given its margins.

The only deficit in §4 from this expression is $(\ell-d_*-R_0)_+$. Hence the exact threshold for the full exponent is
$$
 \boxed{R_{\rm crit}=\max\left(0,\sum_{ia}P^*_{ia}\log\frac{m_{ia}}{d_a}\right).}
$$
Below it there is a strict gap by continuity and compactness. For disconnected support take the smallest threshold among components with maximal norm. Indeed the component is determined by either label, so the two conditional entropies decompose as component averages, and an unconstrained optimum uses only maximal components.

For §3 the optimal weights are $(4/5,1/5)$ and the log ratios are $(1,-1)$. Thus $R_{\rm crit}=3/5$. Reference dimension growing as $2^{3n/5}$ up to rounding gives the full rate $\log 5$ bits per copy. This is a statement about an exponent. To get exactly $5^n$ at a given $n$ the all-first slot requires $f_n\ge 2^n$.

**Why a scalar cannot replace the inclusion.** The assisted exponential factors of successive steps multiply only if the middle singular directions match. Submultiplicativity gives $\|NM\|\le\|N\|\|M\|$. Equality requires a maximizing right vector for $M$ whose normalized image also maximizes $N$, by equality in both norm bounds. In §3 first open $\mathbb C\oplus M_2$ to $M_2\oplus M_2$ using $\operatorname{diag}(2,1)$ as multiplicity matrix, then open to $M_4$ with $(1,1)$. The individual squared norms give $4$ and $2$. The composite gives $5$, strictly below $8$. Preserving the way blocks meet is essential to composition.

## 6. When reading must keep every old question intact

Require a decoder instrument on the new algebra whose unread channel fixes every old observable, reference included, on every input. The protected count from the earlier note follows by examining projections.
$$
 \boxed{K^{\rm keep}_1(f)=\max_a\sum_i m_{ia}.}
$$
For each outcome effect $F$ and old projection $P$, the joint outcome with a subsequent $P$ test is bounded by $P$ because the outcomes sum to $P$. The corresponding piece for $I-P$ is bounded by $I-P$. Their sum $F$ commutes with $P$. Thus effects belong to the commutant of the old algebra in the new one, acting only on the row and multiplicity at each fixed old column. Every message has the same old column weights. In any occupied column the messages must be separated in a space of dimension $\sum_i m_{ia}$. Conversely hold the old vector fixed in a maximizing column and encode the row and multiplicity basis index. The projective readout commutes with every old observable. This proves the count and its multiplicativity for tensor powers.

With no cost bound, on connected support and with unrestricted reference, protection preserves the full rate exactly if there is one old block and all nonzero multiplicities are one. Indeed $\|M\|^2\ge\max_a\sum_i m_{ia}^2\ge\max_a\sum_i m_{ia}$. The first inequality is strict for multiple columns on connected support since no coordinate vector can be a top eigenvector of $M^TM$. With one column the second inequality decides.

For §3 the protected count is $2^n$ for any reference. For the qubit inclusion $\mathbb C^2\subset M_2$ it is one. In that example $X$ can reveal the hidden bit precisely because the procedure need not preserve every possible $Z$ distribution.

## 7. A budget for what physical reduction would erase

This section adds a faithful trace $\sum_i w_i\operatorname{Tr}_{V_i}$, $w_i>0$, and the associated trace-preserving conditional expectation $E$ onto $B$. For $n$ copies use the product expectation with the identity on the reference. Use ordinary density matrices throughout. In block $i$, slot $a$, restriction followed by this re-extension places $(w_i/s_a)\sigma_a\otimes I_{m_{ia}}$ on the diagonal and zeros off it, where $s_a=\sum_i m_{ia}w_i$. Denote that state by $\mathcal E\rho$. Define
$$
 C_E(\rho)=D_2(\rho\Vert\mathcal E\rho),\qquad
 b(i|a)=m_{ia}w_i/s_a,\qquad
 J(P)=D_2(P_{IA}\Vert P_A b),\qquad B_0(P)=H(I|A)+\ell .
$$
Here $D_2$ denotes ordinary relative entropy in bits. Charge each message at most $nc_0$ on the whole block. This is a budget on the relative entropy erased by physical reduction. For a retained Hamiltonian and temperature $T>0$ the free-energy difference is $k_BT\ln(2)\,C_E$ when entropy is defined relative to the stated trace. In ordinary block coordinates that entropy in bits is $-\sum_i\operatorname{Tr}\rho_i\log(\rho_i/w_i)$. The mean energy is unchanged and $\log((\mathcal E\rho)_i/w_i)$ belongs to the old algebra on the support, so its expectation is unchanged too. Using ordinary entropy instead would require effective energy offsets $-k_BT\ln w_i$ on the blocks. For example, reducing a point mass in the first of two scalar blocks with weights $(1,3)$ to the retained scalar algebra gives $(1/4,3/4)$. The cost is two bits while ordinary entropy rises by only about 0.811 bits. The budget supplies neither a preparation work cost nor dissipated heat. The underlying relative-entropy and index connection is discussed by [Gao, Junge and LaRacuente, Theorem 3.1](https://arxiv.org/pdf/1909.01906#page=8).

**Budget theorem.** For any $c_0\ge0$, the exact private rate is
$$
 \boxed{\max_{P:J(P)\le c_0}\min\{A_{R_0}(P),\,c_0-J(P)\}.}
$$
For a protected readout replace $A_{R_0}$ by $B_0$. The per-message budget allows mixed preparations. The old state is common to all messages. No allowance is made for a small security error or nonzero decoding error.

**Converse.** Average the code states uniformly, obtaining $\bar\rho$. Since their supports are orthogonal and their reductions identical, direct entropy expansion gives
$$
 \frac1K\sum_j C_E(\rho_j)=\log K+C_E(\bar\rho).
$$
Let $P$ be the distribution of row and column in $\bar\rho$ averaged over the $n$ coordinates. Measuring the row and slot of the whole block yields a distribution $Q$ on sequence pairs. The reduction gives $Q_{A^n}b^{\otimes n}$. Data processing yields $C_E(\bar\rho)\ge D_2(Q\Vert Q_{A^n}b^{\otimes n})\ge nJ(P)$. The latter inequality follows by subadditivity of conditional entropy and concavity under averaging. Thus the rate is at most $c_0-J(P)$.

For the other bound refine each state into pure row vectors. Their average cost bounds that of the original messages above by joint convexity of relative entropy. A pure row vector with slot probabilities $p_a$ has cost at most
$$
 H(p)+\sum_a p_a\left(\log h_{ia}+\log(s_a/w_i)\right).
$$
Indeed in each slot the normalized partial trace has entropy at most $\log h_{ia}$ by Schmidt rank. Evaluate the negative logarithm of the re-extension on the pure vector. Apply this argument to whole sequences, then average. The first term is at most $nH_P(A|I)$, and the expected log Schmidt bound is at most $n\min(\ell,d_*+R_0)$ because the minimum is taken after forming products. The last term averages to $n\mathbb E_P\log(s_A/w_I)$. This proves an upper bound $n(A_{R_0}(P)+J(P))$ on average cost, since $\mathbb E_P\log(s_A/w_I)=B_0(P)+J(P)$. Subtracting the lower bound on residual cost proves the stated converse. The standard finite-dimensional entropy inequalities used here follow from [relative entropy monotonicity and joint convexity](https://arxiv.org/pdf/quant-ph/0205064#page=14).

For protected messages use the commutant argument of §6. Conditional on each old column sequence, the reduced states on the row and multiplicity space must have mutually orthogonal supports across messages whenever the column sequence has positive weight. Their uniform mixture has entropy at least $\log K$ and at most the entropy of the row plus the expected logarithm of the multiplicity. Average over columns and use conditional entropy subadditivity. This gives $\log K\le nB_0(P)$.

**Attainment.** Choose a joint type approaching $P$. Every message in §4 has the same coordinate-averaged type $P_n$ because every occupied edge has that type. The pure-vector estimate just proved bounds each message cost by $n(A_{R_0}(P_n)+J(P_n))$. The construction gives at least $2^{nA_{R_0}(P_n)-O(\log(n+1))}$ messages. For the protected version choose a single column sequence of the given type and all adjacent row sequences of the joint type, using all $L$ multiplicity basis labels per row. This gives $cL$ messages, rate $B_0(P_n)$ up to a vanishing term, each of cost $n(B_0(P_n)+J(P_n))$.

For a positive target $g$ strictly below both bounds, partition as many messages as possible into $\lfloor 2^{ng}\rfloor$ equal bins, discarding the remainder. Prepare the uniform mixture within each bin. Distinct bins are perfectly distinguishable and all restrictions still agree. Mixing $k$ orthogonal messages with the same reduction subtracts exactly $\log k$ from their mean cost. Hence **each** bin costs at most $n(g+J(P_n))+O(\log(n+1))$, below budget for large $n$. Protected measurement outcomes may be grouped without changing the unread channel. Taking limits proves attainment. Zero rate is feasible with one retained state.

## 8. The first point where protection has a price

If the incidence graph is connected and has at least two old columns, define
$$
 c_*=\max_a\sum_i b(i|a)\log(s_a/w_i).
$$
At any reference rate, protected and unrestricted answers coincide for $0\le c_0\le c_*$. **Above $c_*$ the unrestricted rate is strictly larger.**

Indeed $J=0$ precisely for tables $P=q b$. On these, $B_0(P)$ is the average over $q$ of the displayed column quantities. Therefore both rates equal $c_0$ up through $c_*$. Above that point the protected optimum $g$ is strictly below $c_0$ by compactness. Let $P$ maximize the protected expression. Mix it by a small fraction $\epsilon$ with any full-support $Q=q b$. Convexity gives $J(P_\epsilon)\le(1-\epsilon)J(P)$, hence $c_0-J(P_\epsilon)>g$.

If $A_{R_0}(P)>g$, continuity finishes. Otherwise $A_{R_0}(P)=B_0(P)=g$ and $H_P(A|I)=0$. A connected graph with two columns must have a row touching two columns. So $P$ cannot have full support. By connectivity some missing edge touches an active row or column. In the corresponding conditional entropy this gives a positive term of order $\epsilon\log(1/\epsilon)$, since a new conditional outcome appears inside a positive-mass group. Existing positive cells in that group change by $O(\epsilon)$. The other groups and the other conditional entropy lose at most $O(\epsilon)$ by concavity, and the remaining bounded linear and minimum terms change by $O(\epsilon)$. Hence $A_{R_0}(P_\epsilon)>g$ for small $\epsilon$. This proves the strict gap.

For §3 there is one new row, $J=0$ for every table, and $c_*=1$. With no reference the two budget curves are $\min(c_0,2)$ and $\min(c_0,1)$ bits per copy. At reference rate $3/5$ the first becomes $\min(c_0,\log 5)$ and the protected curve stays fixed.

## 9. Why the single-use qualification matters

Take old scalar columns $1,2,3$ and three new rows containing respectively $(1,2),(2,3),(3,1)$, all multiplicities one. The squared norm is four. The unrestricted asymptotic rate is two bits even without a reference, by §5. For a single use without reference the maximum is **three**.

If all old columns have positive weight, each message occupies at least two rows. The total support dimension is six, so at most three orthogonal messages fit. If only two columns occur, the effective incidence matrix has Gram matrix with diagonal two and off-diagonal one, of top eigenvalue three. For one column the bound is two. To attain three, message $a$ chooses one of the two incident rows uniformly. In that row put probabilities $1/3$ on $a$ and $2/3$ on the other endpoint. Choose opposite relative signs for the two messages meeting in each row. Their vectors are orthogonal and the old distribution is uniform.

A reference of dimension two allows four in one use. Orient the three rows cyclically. In each row $(a,b)$, used with probability $1/3$, encode two bits $u,v$ by $(|a,u\rangle+(-1)^v|b,1-u\rangle)/\sqrt2$. The four vectors are orthogonal within the row and the restriction in each column is $I_2/6$. The upper bound in §2 is tight here with the reference. Thus a one-use reference advantage can disappear entirely in the rate.

## 10. Scope and replay

The theorem starts once a physical experiment has been identified with a unital inclusion and the indicated preparations and decoders are available. A collection of effects may span only an operator system. Compatible local instruments may fail to have any joint channel. A later probe may be forbidden, a state unreachable, a reference absent, or a code too expensive to prepare. The theorem supplies no law selecting those resources. In particular, a real symmetric two-by-two response cone alone does not supply a complex matrix algebra or tensor composition.

Run [exact.py](exact.py) with Python 3.8+ and [examples.py](examples.py) with Python 3.10+ and NumPy. The [exact log](exact.log) checks phase cancellations and old restrictions in the key example in cyclotomic arithmetic. The [numerical log](examples.log) covers further rectangular codes and the triangle. These instances test the construction. The asymptotic proof uses the arguments in §§4–8.
