# One scalar charge of two runs forces the entire history

## 1. What is forced

### From word reuse to the movement graph

Use the full summary from [Echo](ECHO.md) or the $r=0$ case of [Compression](COMPRESSION.md). Restrict to distinct live lists. The bit is inversion parity. Appending and prepending fresh grades take zero Boolean products in the displayed coordinates. An addressed movement may apply a fixed F18 actor to every live factor or abstain. It must preserve the summary **of the resulting list**, with no other memory. The controller sees the record and the address. Demand connected singleton service and minimize the maximum F9–11 product cost including refusals, as in [IV](../closure/FORCE.md). These are supplied actions and an implementation price.

For clarity, the canonical echo enumeration need not be the path order. Repricing after an arbitrary gauge change is a separate choice. When one affine implementation of each insertion and movement is required on the retained membership plus tag, the earlier path argument applies directly. The tag change on a move is affine. On vacant endpoints two spectator orders kill its tag coefficient and empty plus outside singletons remove the other nuisance terms. Endpoint singletons then give the change as the XOR of their singleton offsets times the hit, or zero on an inactive edge. The membership change likewise is zero or the hit. A swap on two occupied addresses would flip the tag while this change vanishes. After subtracting the singleton offsets, hits preserve the tag. A star or cycle would exchange two entries by hits alone, contradicting that preservation. Thus the connected graph is a path, attainable in path coordinates. All these conclusions concern the monitor and live factors. They do not assert which requests arrive.

### The comparison experiment

Let $n\ge6$ be even. Use the resulting path in path order. A hit swaps neighboring unequal occupancies. Write
$H_i=e_i+e_{i+1}$ for the displacement and $A$ for the hit adjacency on subsets. Take **exactly** $m$ accepted hits. A signal $X=(X_0,\ldots,X_m)$ has known endpoints. A later, independently chosen probe $Y$ is another legal $m$-hit path starting at the alternating subset $O$ (odd positions occupied). Allow all such probes. For even $m$ they may all be required to return to $O$. Put $T=m-1$.

The requested outcome is a **single binary number**. For a fixed binary mixing matrix $W$ with $T$ columns, ask for
$$
 J_W(X,Y)=\sum_a q\left(\sum_{t=1}^T W_{at}(X_t+Y_t)\right)\pmod2.
$$
This uses F7 XOR and the same square charge as Echo. The identity matrix gives just the parity of accumulated charges of simultaneous differences. No individual earlier cut, actor name or undo operation is requested. The sum of separate charges can be computed with repeated uses of one bank. If all results must be available at once, that storage must be priced. The signal is processed first. Probe choices are not supplied to the signal encoder. A menu of matrices is allowed when the matrix index too is supplied only after the signal. Let $M_W=W^T W$ **over the binary field**.

**Exact theorem.** The following are equivalent at fixed horizon.

1. The intersection of the kernels of all $M_W$ in the menu is zero.
2. The comparison rows distinguish every pair of different signal histories with the same endpoints, for every endpoint pair.
3. The least supplemental alphabet behind each fixed endpoint pair is $(A^m)_{X_0 X_m}$.
4. The retentions sufficient for these answers must also recover every earlier subset and all its F8 comparisons.

For a single fixed matrix this is the nonsingularity of $W^TW$. It requires at least $T$ rows, achieved by the identity. Redundant rows can destroy the result. Duplicating each row twice makes the entire answer zero even when $W$ has full column rank. For a family with shared kernel dimension $s$, there is a legal $2^T$-history family behind one endpoint pair with **exactly $2^{T-s}$ distinguishable rows**, each of multiplicity $2^s$.

### Proof

Write $D_t=X_t+X'_t$. The difference between the two answers as a function of $Y$ is a constant plus
$$
 \sum_{t=1}^T B(Z_t,Y_t),\qquad Z_t=\sum_s(M_W)_{ts}D_s.
$$
Every $Z_t$ has even weight. The following variations of $Y$ are real paths, not an independent product assumption on the slices.

* For odd $t$, sit at $O$ at times $t-1,t+1$ by concatenating two-hit returns. At $t$ choose any of the $n-1$ hits. Two such paths differ only by $H_i+H_j$ at $t$.
* For even $t$, visit $O+H_i$ at times $t-1,t+1$ and run a two-step return there. Compare using edge $i$ with using any disjoint edge $j$. Each is enabled. This gives $H_i+H_j$ for $|i-j|\ge2$. Before and after this detour one can use the same alternating two-step returns, with a final extra step if needed. For even $m$ these probes close. The graph on edge indices joining disjoint pairs is connected for $n\ge6$, so these variations span every pair difference.

Thus identical answer rows force $B(Z_t,H_i)$ constant in $i$. Since this is exactly the sum of adjacent coordinates, each $Z_t$ lies in the subspace $P$ of masks constant on each parity class of positions. Apply the quotient by $P$ coordinatewise. Stacking the $M_W$ with trivial shared kernel gives an injective linear map, so $D_t\in P$ at every time.

At a **first** divergence two hits differ by $H_i+H_j$. Adjacent hits yield just two positions of one parity. Disjoint hits yield two positions of each parity. No such nonzero mask lies in $P$, since each parity class has at least three members. This proves separation. Counting paths gives the price by F15, with the explicit ranking and inverse from [V](../service/RETURN.md). On the simple graph the starting point and subset history also determine all commands. A label that identifies all rows therefore recovers the path and conversely.

For sharpness let $d=H_1+H_3$. It is the union of two disjoint edges and $q(d)=0$. Put $P_t=O+(t\bmod2)H_1$. For every binary string $a$ of length $T$, extend it with $a_0=a_m=0$ and take
$$
 X^a_t=P_t+a_t d.
$$
One edge is always hit. It is edge 1 when the adjacent bits agree and edge 3 otherwise. Both are enabled independently throughout. Endpoints are common. If $c=a+a'$ lies in the shared kernel, the mixed difference is $(Wc)_j d$ in row $j$. Its individual charge is zero, and the polar terms against both $X^a$ and $Y$ sum to zero by $M_W c=0$. The rows coincide. Conversely any nonzero coordinate of $M_W c$ gives $Z_t=d\notin P$, so the probe variations separate the two rows. This proves the exact multiplicity and the converse.

### Why local cancellation now follows

Apply the test at every horizon to a deterministic recorder of simple hit histories with visible current subset, fixed starting list and no spare input tape. Include any surviving output in the record. With the full-rank condition, equality of two new records forces equality of their entire subset histories. Their predecessor histories agree, hence their predecessor records agree. Thus the predecessor is a function of the new record alone. This is precisely local cancellation, derived from a terminal **charge** question. Conversely local cancellation plus endpoint recovery gives all past subsets by induction and suffices for any listed test. A terminal decoder can evaluate the answer after reconstructing the stored path. The graph has no parallel hidden actions. Parallel alternatives require a separate label law.

## 2. What is supplied

The temporal alignment, availability of probe returns, ability to compare two independently chosen runs, and accounting of all surviving storage are real assumptions. The common XOR comparison is integrated over time but still requires aligned inputs. A second live copy received in parallel changes the cost fundamentally. For identity mixing, one running XOR bit suffices beyond the current pair of profiles in that streaming problem. A fixed probe known before the run admits the same saving. There is no general assertion that two runs can be prepared or aligned without cost.

A window mixing all times into one row loses at least $T-1$ independent directions for $T>1$. Even an unlimited family of mixtures whose rows all have even weight loses the constant time vector. Conversely a menu can use one accumulator per question if the supplied row masks span the full time space. The test is about the **future** of the first record. It does not require executing all probes in one run.

## 3. Countermodels and finite prices

* On four addresses, $d$ is the all-ones mask. For identity mixing, signals in the displayed family differ by complements. Against a half-filled probe, $B(d,X_t+Y_t)=0$ always and $q(d)=0$. All $2^T$ give one answer row. The size restriction matters.
* The 32- or 512-state echo controller is reversible given its input letter. It forgets whole even permutations. F18 inverses given actor names do not imply anonymous predecessor recovery. The history experiment must be installed separately.
* At J8 the parity of one integrated comparison with identity mixing on 18 hits from 85 back to 85 forces **207,251,920,759 labels** or 38 whole bits. No movement frequency is assumed. At $T=17$ the special binary subfamily alone has 131,072 rows. With just the all-time XOR row these collapse to two, each of size 65,536. The last statement concerns that subfamily, not the whole graph.
* Computing a response given both histories requires reading the selected profiles, the prescribed XORs and square bits, plus both preparations. For example with $k$ nonzero row entries in total a direct procedure can form all fused grades using at most $2k$ bank XORs and one charge evaluation per row. No deterministic reconstruction time or hardware speed is inferred from the alphabet size.

## 4. Next irreducible reduction

The exact hit prices can now enter the earlier [integer calibration](../closure/CALIBRATION.md) when roots and clock are charged as there. The [stationary output response](../service/RESPONSE.md) is a different service requiring recovery of labeled blocks including copies. The charge-only history test cannot see which of several copies of one identical transition was chosen. Establishing that physical cost and the exchange derivative remains separate.
