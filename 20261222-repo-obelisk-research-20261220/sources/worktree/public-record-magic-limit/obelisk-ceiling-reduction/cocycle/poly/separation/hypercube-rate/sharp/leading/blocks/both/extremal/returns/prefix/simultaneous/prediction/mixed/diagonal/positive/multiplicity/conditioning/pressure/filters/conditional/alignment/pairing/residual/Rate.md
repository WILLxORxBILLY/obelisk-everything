# The positive walk left by anticommutator cancellation

## Result and normalization

Use the [odd component](../../Proof.md) with $M=2^{r-1}$ sites and $M$ centers, incidence $A$, $N=Mr$ edges, $q=2N$, $D=2^M$. The physical letter is $O_{ij}=\sigma_{ij}X_iZ^{e_i+A_j}$, $H=N^{-1}\sum O_{ij}$, $T=\sqrt r H$ and $B_\sigma=\|T\|$. Signs are arbitrary. Trace $\tau$ is normalized by $D$. On the real Pauli basis $R_{ab}=X^a Z^{a+Ab}$ use the transfer
$$
 J(X)=(HX+XH)/2,\qquad P=|J|_{\rm entrywise}.
$$
The basis is orthonormal for the normalized Hilbert–Schmidt inner product since $A^tA=AA^t=I$ over the binary field for odd $r$. $J$ is real symmetric as a matrix in this basis. Write $0$ for the identity coordinate and $F=4^M$ for the label count. Three equal signed quantities are
$$
 S_q=\tau H^q=(J^q)_{00}=\sum_x (J^N)_{x0}^2 .
$$
Indeed $J^t(I)=H^t$. This is an exact regrouping of the original signed total after the [isolated swaps](../Crossover.md). It restarts the grouping from the same total. It does not assume the Jordan paths are a nested subset of the earlier surviving words.

For $1\le k\le N$, $N=hk+s$, $0\le s<k$, let
$$
 W_k=|J^k|_{\rm entrywise},\quad
 L_k=\|W_k^h W_s e_0\|_2^2,\qquad W_0=I .
$$
The start uses the remainder first, and the other half is its reverse. $L_k$ is an upper certificate for $S_q$ that sums signs inside each block and then forgets them. It is a weighted return at the identity. $L_1=(P^q)_{00}$, $L_N=S_q$, and $S_q\le L_k\le L_1$ by the entrywise triangle inequality. No monotonicity for nonnested partitions is required.

**Theorem.** Uniformly over signings, along odd $r\to\infty$,

1. $\boxed{L_1^{1/q}\to 1/2}$. In fact $L_k^{1/q}\to1/2$ whenever $k=o(M/r)$.
2. For any fixed $C>0$ and $1\le k\le C M/\sqrt r$, eventually
$$
 L_k^{1/q}\ \ge\ (1-o(1))\frac{1}{256}\min\{1,M/(kr)\}.
$$
Consequently $\sqrt r L_k^{1/q}\to\infty$ for **every** $k=o(M/\sqrt r)$. This is a necessary scale for this specific class of positive certificates. Sufficiency at that scale is open.
3. For $B_\sigma$ bounded below by a positive constant, the mean surviving sign is
$$
 \boxed{\frac{1}{q}\ln (S_q/L_1)
 =-\tfrac12\ln r+\ln(2B_\sigma)+o(1).}
$$
This follows from $D^{-1/q} B_\sigma/\sqrt r\le S_q^{1/q}\le B_\sigma/\sqrt r$. In fact the log difference error is uniform even for positive $B_\sigma$ tending to zero. The expression isolates, but does not evaluate, the unknown maximizing constant.

## 1. The classical endpoint and its upper rate

Use binary labels $x=(a,b)$, and $v_e=(e_i,e_j)$ for an edge $e=(i,j)$. Define
$$
 [x,y]=a^t A b'+(a')^t A b,\qquad S_i=(Ab)_i,\quad T_j'=(A^t a)_j.
$$
The primed bit distinguishes the center color from the normalized operator $T$. The anticommutator for a letter vanishes exactly when $[x,v_e]=1$. Otherwise the label changes to $x+v_e$ with coefficient $\pm1/N$. Thus in $P$ a move is allowed iff $S_i=T_j'$ and has weight $1/N$. It toggles the site bit and center bit, hence all colors adjacent to each, and can always be reversed. There are no parallel labels in a single step.

On the label space set $U_e f(x)=f(x+v_e)$ and $V_e f(x)=(-1)^{[x,v_e]}f(x+v_e)$. Then
$$
 P=\frac1{2N}\sum_e (U_e+V_e).
$$
Each list consists of commuting Hermitian involutions. $U_e V_f=(-1)^{[v_e,v_f]}V_f U_e$. Fix two distinct directions $\alpha,\beta$ and a face of dimension $d=r-2$ in the other coordinates. Select $U$ letters from sites in that face going out in direction $\alpha$ and $V$ letters from centers in that face going out in direction $\beta$. One cross incidence is precisely adjacency inside the face. The other is impossible since both reserved coordinates differ. Thus the cross anticommutation pattern is the $d$-cube. Averaging over faces and ordered reserved directions gives uniform marginals on each edge list.

Here is the [fixed-field inequality](../../../../../../../../../../../Proof.md) used for this embedding. For two such lists on a cube with $m$ vertices per side and degree $d$, maximize the sum of signed means plus $t$ times the mean squared first-list expectation. A random first-list measurement preserves that first mean and costs at most $d/m$ in the second. The expected gain in mean square is at least $V/m$, $V=m^{-1}\sum_{i,h}\operatorname{Cov}(U_i,U_h)^2$, by the two-outcome conditional variance identity. Hence $tV\le d$. The variance $v_j$ of the average of neighbors of $j$ satisfies $(\mathbb E_j v_j)^2\le(d+2V)/d^2$ by Cauchy–Schwarz and codegree two, with the diagonal bounded by one. Its mean $a_j$ and the opposite mean $b_j$ satisfy $|a_j b_j|\le\sqrt{v_j}$ by taking the real part of the anticommuting product and centering. Thus $a_j+b_j\le1+\sqrt{v_j}$. Average, use concavity and remove the reward at cost $t$. For $t=d^{-1/5}$ this proves
$$
 \|P\|\le\tfrac12\left(1+t+((t+2)/(td))^{1/4}\right).
$$
The absolute extremum follows by changing both signs or by entrywise nonnegativity. This bounds the identity return from above. A large norm alone would not give the lower bound at the specified origin.

## 2. Which paths are protected inside a signed block?

An induced matching consists of distinct edges with neither crossed incidence for any pair. Suppose every one of its $k$ edges is allowed at $x$. They still are after any of the others have been used, and commute as physical letters. All $k!$ orders reach the same endpoint with the same coefficient sign. No other length-$k$ words reach it. Indeed both difference masks have weight $k$, demanding each endpoint once, and only the given matching exists between those sets. Hence the absolute block entry is exactly $k!/N^k$, independent of the signing. The same argument applies to any sublist.

For ordinary blocks use the following two possible edge pools.
* For $k=o(M/r)$ use all $N$ edges. Call a label good if at least $(1/2-\epsilon)N$ are allowed, for any fixed $0<\epsilon<1/4$. Each selected edge rules out at most $2r^2$ next choices. The good rows of the nonnegative matrix $G$ counting just these ordered allowed induced matchings, with weight $N^{-k}$ per word, have sum at least $p^k$, $p=1/2-\epsilon-2kr/M$. All rows have sum at most one.
* For $k\le CM/\sqrt r$ set $g=\min(r-1,\lfloor M/(16k)\rfloor)$. Freeze the last $r-g$ bits and use only the internal edges of faces with even suffix parity. There are $Mg/2$ choices and distinct selected faces have no cross incidence. Use good fraction $3/8$ in this pool. Each selected edge removes at most $2g^2$ choices. Now at least $Mg/16$ choices remain. Thus $p=g/(16r)$. For the stated constant one must allow the floor. If $M/(16k)\to\infty$ then $p\ge (1-o(1))\min(1,M/(kr))/256$.

In each case $0\le G\le W_k$ entrywise, and $G$ is symmetric by reversal. On a uniform label all site and center colors are independent fair bits by the invertibility of $A$. The bad fraction is at most $e^{-c_\epsilon M}$. For example the pool divides into direction matchings. In each matching the equality indicators are independent fair bits on at least $M/2$ pairs. A Chernoff bound followed by a union bound over directions suffices. No independence across directions is needed.

## 3. Reaching almost full entropy from the identity

We prove a constructive assertion. For the block lengths in the theorem there is a common time $l=O(M)$ with $l\equiv s\pmod k$ and a set $\mathcal W$ of at least $4^M\exp[-o(M)]$ labels, each reached by $W_k^{(l-s)/k}W_s e_0$ with weight at least $\exp[-O(M\ln r)]$. The proof needs many orders of each route, not just connectivity.

Choose $d$ a power of two of order $r^{1/8}$ and $p_0=\lfloor(\log_2 r)/4\rfloor$. Use the first $d$ coordinates as internal. A slice fixes the remaining suffix. Split the suffix into a group of $d-1$ coordinates numbered $1,\ldots,d-1$, two spare directions $\beta,\gamma$, any leftover coordinates, and $p_0$ final tag bits. Use for data just the slices whose tag has at least two ones. This discards fraction $(1+p_0)2^{-p_0}=o(1)$. Reserve the all-zero tag for padding. It is separated from every data vertex by distance at least two.

Label internal directions by the binary vectors $0,\ldots,d-1$. A vertex has internal syndrome the xor of the labels of its set internal bits. In a fixed slice, the centers of syndrome zero have disjoint internal stars partitioning the sites. Each site has exactly one such neighbor because exactly one internal direction clears its syndrome. The transposed partition also holds. Each block has $d$ neighbors including exactly one of syndrome zero.

**Write the sites.** On every data slice, at each syndrome-zero center, choose any even subset of its $d-1$ nonzero-syndrome internal neighbors. Walk those incidences in succession. Use one parity of suffixes and then the other, in rounds with at most one move per controller per round. A controller sees no flips from earlier slices because the external neighbors of a syndrome-zero center have syndrome zero and are never used. Within a group, flipping both incident bits preserves equality at any next edge of the group because both colors toggle. Other active groups have no crossed incidences. The net center mask is zero, and the freely written site mask has $M-o(M)$ independent bits.

**Prepare to write the centers.** Define the suffix syndrome as the xor of the labels of set bits in the group of $d-1$ numbered coordinates. Reserve the slices of suffix syndrome zero as helpers. Their fraction is $1/d$. At each site controller $i$ of zero internal syndrome on the other data slices let $J_i$ be its internal center neighbors. The numbered direction $\alpha$ given by its nonzero suffix syndrome leads to a helper slice. For $j\in J_i$ of nonzero internal syndrome put $h=j+e_\alpha$, $z=j+e_\alpha+e_\beta$. Thus $h$ is a helper site and $z$ is a reserve center. The center colors $T'_j,T'_z$ are already determined by the written sites. Require at least two centers of each color in $J_i$, and for each bit $u$ at least one candidate with $T'_j=T'_z=u$.

All but $o(1)$ of the controllers satisfy this for at least half the site assignments, for large $r$. To see it, choose the even subsets independently uniformly. For a fixed controller, condition on all site bits except those in the two slices reached by adding $\gamma$ to the suffixes of $j$ and $z$. These are distinct data slices. Each nonzero-syndrome $j$ or $z$ has just its own $\gamma$ neighbor there. Either selected list of $d-1$ such site bits has uniform linear projection of codimension at most one: the disjoint parity constraints each have size $d-1$, so at most one is wholly visible. The joint color law is therefore bounded above by four times the uniform law on $2(d-1)$ bits. Failure probability is $O((3/4)^{d-1}+d2^{-d})$. Average and use Markov. This estimate does not require independence across controllers.

**Write a good center group.** Process controllers grouped by $\alpha$, suffix parity, and the two suffix bits in directions $\alpha,\beta$. At the start of a group all earlier site changes have been restored and the current site color $u=S_i$ may be arbitrary. Pick a witness $j,h,z$ of color $u$. On centers of color $u$ first apply an even subset through $i$. Use the choice at $j$ to make $S_h=u$, and a second center to enforce even parity. The other choices are free. Now apply $(h,j),(h,z)$ in that order. This is allowed because the first flip toggles both colors tested on the second edge. The two operations restore the site mask. They change $S_i$ to $1-u$ since only $j$ is incident to $i$. Apply any even subset of the remaining color class through $i$. This writes $d-3$ freely chosen bits within $J_i$. Later operations elsewhere touch no such bit, because outside the primary groups they target only reserve centers.

Here are details of the parallelism. In a batch two distinct primary suffixes differ in at least two bits and agree in $\alpha,\beta$. This remains a separation of at least two after any of the indicated offsets on either side. Within a common suffix each $h$ sees exactly its own $j$ in the primary slice and exactly its own $z$ among selected reserve centers in the $\beta$-shifted slice. A primary controller sees no reserve center and only its own primary group. Thus the first and last even subsets can each be executed in at most $d$ rounds. The two helper moves take one round apiece. Every round is an induced matching whose letters are all allowed at its start. This uses $O(d^2)$ rounds and $O(M)$ actual moves. Earlier batches may change helper colors, which is why the adjustment of $S_h$ is performed inside the current batch.

For fixed site data the selection of free positions can depend on earlier center choices. Distinct assignments still give distinct labels by looking at the first batch that differs. Thus there are $2^{M-o(M)}$ center choices on top of $2^{M-o(M)}$ site choices.

**Block boundaries and weight.** The zero-tag slice contains a fixed induced matching of size $M/2^{p_0+1}$ by using one direction and requiring bit zero in that direction on all selected sites. This exceeds $k$ eventually. Its edges commute with every route move and remain allowed. Begin with $s$ of them and pad each subsequent round to a multiple of $k$ with distinct edges from that pool, reusing them between rounds as needed. The real data are unaffected. The overhead is $O(k d^2)=o(M)$. By pigeonholing over total times $O(M)$ select a common $l$ losing only $\exp(o(M))$ labels.

For each route, all permutations of each padded round work. A changed order spanning blocks gives the same total endpoint, with no lost signs inside a block by §2. A round of length $m$ therefore contributes at least $m!/N^m$ to the nonnegative transfer. This also applies to the initial remainder. The product over rounds is at least $\exp[-O(M\ln r)]$ by $m!\ge(m/e)^m$ and convexity of $m\ln m$ over $O(d^2+1)$ rounds of total length $l=O(M)$. This proves the assertion.

## 4. Paying the access cost only once per half

Start uniformly on $\mathcal W$ restricted to good labels. Normalize each positive row of $G$ to a Markov kernel and add self-loops at zero rows. The stationary law proportional to row sum remains stationary, including zero mass on zero rows. The starting density relative to this law is at most
$$
 \frac{F}{|\mathcal W\cap\mathrm{good}|}\,p^{-k}=e^{o(M)},
$$
since $k\ln(1/p)=o(M)$ here. The bad stationary probability is at most $e^{-c_\epsilon M}/[(1-e^{-c_\epsilon M})p^k]$. The domination persists at all times by positivity. A union bound over at most $N$ steps thus gives probability $1-o(1)$ of never visiting a bad label. Every such path has unnormalized weight at least its Markov probability times $p^{N-l}$ after the routing stage.

Consequently the one-norm of $W_k^h W_s e_0$ is at least $e^{-O(M\ln r)}p^{N-l}(1-o(1))$. Squaring and dividing by $4^M$ lower bounds $L_k$ by Cauchy–Schwarz. Taking the $2N$th root gives at least $(1-o(1))p$. For the first pool let $\epsilon$ tend to zero after taking the large-dimension limit. This matches the upper bound. For the second pool it proves the claimed quantitative lower estimate.

## 5. Original isolated-segment record

For the [previous swap rule](../Crossover.md), test just an initial segment of length $m=o(Mr/\ln N)$. In particular this includes a length between $\sqrt{M/r}$ and $M/r$. Its unsigned surviving return probability has $q$th root tending to one. Force the first $m$ letters all equal. This costs $N^{-m}$ and avoids any isolated conflict in that segment. For odd $m$ force one more copy. The remaining even iid suffix returns with probability at least $4^{-M}$ by the half-word collision identity. The original signed return is unchanged by the swap rule, so its mean sign among survivors has $q$th root $(1+o(1))B_\sigma/\sqrt r$. The Jordan regrouping improves that factor to $(2+o(1))B_\sigma/\sqrt r$ by reducing the unsigned denominator. Neither determines $B_\sigma$.

## Proof scope

The combinatorics, routing construction, kernel embedding, variance interpretation, stationary chain and limits are written arguments. [Probe.lean](Probe.lean) checks finite implications including the anticommutator recurrence, phase crossing, controller bit constraints, comparison, fixed-field arithmetic, domination, finite leakage, multiplicity budget and closing inequality. The asymptotic theorem is not fully mechanized.

## 6. Sharp threshold for exact signed blocks to achieve any vanishing rate

An additional consequence of coupling the spectral measure to the Hamming support is

$$
 \boxed{L_k^{1/q}\longrightarrow0\quad\Longleftrightarrow\quad
           kr/M\longrightarrow\infty.}
$$

It holds for any positive integer block lengths through $N=Mr$, with our symmetric placement of the remainder. This is a different parameter from the [prior return-length threshold](../Threshold.md), which varied the length of a fully signed trace. Here the trace length is **fixed at $2Mr$ for each cube** and we vary how often signs are discarded.

Let $\lambda_i$ be the eigenvalues of $H$. The squared Euclidean norm of row $x$ of $W_k$ is
$$
 \|J^k R_x\|_{HS,\tau}^2
 =D^{-1}\sum_{ij}|(R_x)_{ij}|^2\left(\frac{\lambda_i+\lambda_j}{2}\right)^{2k}
 \le\tau H^{2k}.
$$
Matrix entries on the right are in the eigenbasis of $H$. The Pauli is unitary, so its squared moduli are doubly stochastic. Apply the midpoint inequality for the convex even power, then sum each marginal. No sign, eigenvector or regularity hypothesis is required.

The row support has at most $(\sum_{j\le k}\binom Mj)^2$ entries. Each of the two masks changes in at most $k$ positions. Thus for $1\le k\le M$ the maximum row sum is at most
$$
 (eM/k)^k (\tau H^{2k})^{1/2}
 \le \left[e\sqrt{2/a}\sqrt{M/(kr)}\right]^k ,
 \qquad a=3/(16e).
$$
Use the binomial series at $k/M$ and the [entropy moment estimate](../Threshold.md) $\tau H^{2k}\le2k!/(aMr)^k$. A symmetric nonnegative matrix has norm at most its maximum row sum. At all lengths $t$ the full support bound and $\|T\|\le\sqrt e$ give $\|W_t\|\le 2^M(\sqrt{e/r})^t$. We also have $\|W_t\|\le1$ by domination by $P^t$.

For $k\le M$ put $Q=kr/M$. If $Q\ge1$, the remainder costs at most one and $hk/N\ge1-1/r$. Hence
$$
 L_k^{1/q}\le e\sqrt{2/a}\,Q^{-1/2} r^{1/(2r)}.
$$
For $k>M$ use the full-support bound on every block, including the remainder, to get
$$
 L_k^{1/q}\le 2^{M/k+1/r}\sqrt{e/r}.
$$
In particular $k\gg M$ gives the actual signed root up to relative $1+o(1)$ by retaining $\|H\|$ in that last argument and using the dimension squeeze. Both ranges imply $(L_k^{1/q})^2\min(Q,r)\le C_0$ for one absolute constant. Conversely, any subsequence of bounded $Q$ has a positive lower bound from §2–4. This proves the threshold. The finite implication is checked as `Residual.threshold` with $s=\min(Q,r)$.

**What the result leaves open.** For boundedness of $\sqrt r L_k^{1/q}$ the necessary scale is $\Omega(M/\sqrt r)$ and $\Omega(M)$ is sufficient. There is a gap between those requirements. For agreement with the sharp scaled amplitude, $k/M\to\infty$ suffices, but that only reduces the loss from taking absolute values. It does not evaluate the signed root itself.
