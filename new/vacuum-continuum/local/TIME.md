# How one end reading can remember a run

## Replace the second history by a single operation

Use the path hit arena of [VI](../descent/HISTORY.md), with even $n\ge4$, $H_i=e_i+e_{i+1}$, and the actual seven native J8 turn addresses on eight sites. Every hit swaps unequal adjacent occupations. Count only accepted hits, with no hidden parallel copies. Let $X_0,\ldots,X_m$ be a history with known endpoints, $m\ge1$, $T=m-1$ unknown internal cuts. Consider continuations of the following specific form.

1. Append $r$ further legal hits, $0\le r\le h$. One fixed deterministic continuation per length suffices, for instance bouncing along the first available edge. Every endpoint reached by a hit has a neighbor. Matched continuations from equal endpoints coincide.
2. On the tape of grades from time 1 through $m+r$ permit repeated application of **one fixed** causal binary rule $F=f(L)$, where $(LX)_t=X_{t-1}$ with zero padding before time 1. The root is outside the tape. A finite polynomial is fixed across horizons. The natural example is $I+L$, replacing adjacent grades by F7 disagreement, retaining the first. A transformed tape is a list of comparison operands. It need not be a walk.
3. Read just $B(e_1,\text{last})$, optionally after a single ordinary $\tau_j$ on that last result. These are precisely the spatial tests in [the word theorem](THEOREM.md), separating a grade in $n$ answers. There is no second input trajectory, direct earlier-cut request, integrated path outcome or free choice of a time mask.

Require the original record to determine each such future answer. This is an F21 service. Reuse of adjacent comparison results, its boundary, the possibility of stopping after different numbers of passes and the continuation lengths are **supplied**, even though the operation $I+L$ is built entirely from F7. The encoding is measured just before the continuation is selected. An advance choice of a single test changes the task. Physical iteration may destroy a copy. Logical comparison of futures does not entail physical cloning.

## The exact price of delay

Let $d$ be the smallest **positive** lag with nonzero coefficient. A constant filter means rank zero on the internal cuts for any lookahead. Otherwise put $b=\min(h,d-1)$. Allow up to $K$ passes, including zero. The rank in time per scalar coordinate is exactly

$$R(T,d,h,K)=\sum_{r=0}^{b}\min\left(K,\left\lfloor{T+r\over d}\right\rfloor\right)$$

**when $h<d$ or $K$ is unlimited**. Full distinction for every endpoint fibre is equivalent to $R=T$. In particular for $T>0$ and $h\le d-1$ the sharp requirements are

$$ h\ge d-1,\qquad K\ge\lceil T/d\rceil .$$

**Proof.** Put $D=F+f(0)I$. The powers through $K$ of $D$ and of $F$ have equal span by triangular change of basis. This is only decoder arithmetic on hypothetical answers. $D^k$ starts with $L^{kd}$ with coefficient one. Two histories with common ends differ only at times 1 through $T$. After $r$ extra hits their differences are zero-padded on the right. For $k=0$ the last difference vanishes. For $k\ge1$ the last output row has its rightmost one at

$$s=T+1+r-kd$$

if $s\ge1$, and is zero if $s<1$, provided $r<d$. These positions are disjoint for different $(r,k)$ with $r<d$, proving the formula there.

With $h\ge d-1$ and unlimited passes the first $d$ suffix lengths already give all $T$ pivots, saturating the bound. If $h<d-1$, even with unlimited passes the last internal column is absent. This follows because $s\le T-1$. With $h=d-1$ the count is $\min(T,Kd)$ by filling blocks from the right. For a pure delayed tap $f=f(0)+L^d$ this count stays exact for larger $h$, since larger shifts of the output window only repeat a selected coordinate or see a known suffix.

**A necessary qualification.** With finite $K$ and $h\ge d$ a longer tail can beat that cap. For $T=2$, $F=I+L+L^3$, $K=1$, length zero sees the difference at 2, length one sees that at 1. In general take the ordinary binary rank of the rows with entries $[z^{T+1+r-t}]f(z)^k$ on $1\le t\le T$. This is exact even with a restricted list of suffix lengths or pass numbers. Pivots outside the unknown window cannot simply be discarded.

### Why linear rank answers a nonlinear walk question

An invertible time minor recovers internal differences in every spatial coordinate. In decoding, subtract the contribution of the known suffix and terminal first. Conversely let $O$ occupy odd sites, $D_*=H_1+H_3$ and take arbitrary bits $a_1,\ldots,a_T$ with $a_0=a_m=0$. Use

$$X_t=O+(t\bmod2)H_1+a_tD_*.$$

Each step toggles one of two disjoint opposite pairs, so every path is legal and the endpoints are common. The difference between two tapes is the scalar difference vector times $D_*$. Already $B(e_1,D_*)=1$. Hence there are exactly $2^R$ answer rows on this family, each of multiplicity $2^{T-R}$. Failure is witnessed by actual walks. For arbitrary tapes the time basis applied to grades is a sufficient answer record. For legal tapes the exact alphabet is the number of different such basis tuples, which can be smaller than $2^{nR}$. These are endpoint-conditioned counts.

### Exact alphabet without enumerating 207 billion paths

For $F=I+L^d$ the rows select individual times after triangular decoding. Include 0 and $m$ among the selected indices. For each successive gap $g$ form $P_g=[A^g>0]$ entrywise from the hit adjacency $A$. Then

$$N=(P_{g_1}P_{g_2}\cdots P_{g_b})_{X_0 X_m}$$

over the **ordinary integers** counts the exact answer classes. Each chain of anchor values extends to a path by concatenation, and each distinct chain changes an answer. With no gaps omitted it gives $(A^m)_{X_0 X_m}$. It counts no copies of an identical transition. Distinguishing classes requires and suffices to use $\lceil\log_2 N\rceil$ fixed bits on a nonempty fibre, by indexing. This is a storage bound, with indexing, working space, endpoint registers, clocks and any tables priced separately. For arbitrary polynomial rules and finite menus the rank method still applies, while anchor multiplication need not.

## Online consequence and sharp obstruction

Suppose a streaming record may be continued by arbitrarily many legal hits before the comparison phase. A single nonconstant causal polynomial forces **the whole history at every horizon**, even if it skips a million places. The proof needs at most $d-1$ additional hits from one fixed extension, since identical records must agree at every later stopping length too. A constant polynomial permits endpoint-only storage. This is an iff in this family, with unrestricted iteration. At a fixed stop with no extension, the condition instead is a nonzero first lag. This distinction concerns the *allowed future*, before charging any cost of physically waiting for it.

For $I+L$ the first pass directly exposes the last hit. Higher passes expose earlier hits by triangular decoding. Complete history recovery implies that the previous minimal history class is a function of the next one (carry the root and clock). It also permits computing any aligned comparison of [VI](../descent/HISTORY.md) if a second history is actually supplied. Neither a second experiment nor any comparison outcomes are called into existence by this inference.

There is a nonlinear variant. Replace the nearest-neighbor rule by $Y_t=g(X_{t-1},X_t)$ with a fixed boundary. If $g(-,b)$ is injective for every $b$, the $k$th last result depends on the oldest argument $X_{m-k}$ through a composition of injections for fixed later arguments, by induction over the light cone. Recover backwards for $k=1,\ldots,T$. For arbitrary tapes and all horizons the condition is necessary by the two-entry tape for the first-pass test with cap one. On restricted walks or with longer test menus the necessity statement need not follow. F7 supplies an instance for free at the level of binary identities alone.

## Costs and failure cases

* Computing one test by literal sweeps on $M=m+r$ slots with $p$ taps costs $kM$ cell writes, at most $kpM$ grade reads and $kM\max(p-1,0)$ grade XORs, plus initialization, boundary, address and clock work. Descending order allows in-place updates. Add the $r$ supplied hits, an optional turn and one comparison. Multiplying grade XOR counts by $n$ gives bit XOR counts. A stored trajectory may instead be indexed and decoded. The implementation must pay for access and decoding. Running every counterfactual test separately additionally charges copies or replays and answer storage. These bounds provide no latency or power benchmark.
* On a path even the same complete word state can forget the hit order. From 85 take two hits at the first edge or two at the third. The endpoints agree. In the signed frame the corresponding doubled displacement words both square to $z$. All endpoint-only continuations agree, while adjacent disagreement at the last slot distinguishes the two runs. The input words here spell each displacement in increasing order.
* A fixed readout without the spatial transforms can miss edges. At J8 hits on edges 3 and 5 are both invisible to the first spatial bit. Arbitrarily many scalar temporal passes on those paths still coincide. Zero-padding is substantive. On an artificially circular tape $I+L$ no longer has the same causal leading-index proof.
* The word and history conclusions use different services. A conditional controller admitting the [IV path construction](../closure/FORCE.md) needs its movement, connectivity and gate-price hypotheses. Conversely recording just profiles at each cut ignores all spellings of a given step. Persistent word order and persistent hit history are logically distinct.
