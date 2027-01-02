# What would it cost to measure the missing distinction?

Work after [saturation](Incidence.md) with a known or [reconstructed](Reconstruction.md) basis $P=(p_i)$. Unless stated otherwise, each hidden window starts at the common hot q. We price physical deliveries inside the cuts, not the number of granted commands.

## 1. Exact observation fibres

Let $w_j$ be the unique binary coordinates of displacement $d_j$ in P. Then the complete set of possible window counts for actor i is

$$m_{ij}=w_{ij}+2h_{ij},\qquad h_{ij}\in\mathbb N.$$

Every such choice occurs. Necessity is F18 and bilinearity on the silent space. Sufficiency follows by writing those numbers of copies in arbitrary order. The final displacement is unchanged on permuting or adding any two equal letters. For a different probe r a cold actor must have coordinate zero and its actual count is arbitrary. In particular, an additional cold attempt can be invisible even with only one unit of slack.

On a common hot probe the minimum total $D=\sum_j |w_j|$ is forced, and the exact spectrum is $D+2\mathbb N$. Every odd coordinate witnesses at least one actual contribution of that **profile**, even without a cap. Matching singleton parities across visits rules out pure omissions and forces at least one delivery of the assigned actor per visit. It leaves invisible even detours. For any independent restriction on the total, intersect its allowed set with the spectrum. For a singleton assignment, exact delivery is forced precisely when the only remaining total is D, provided the fibre is nonempty. Counting by profiles gives no information about equal-bodied substitutes beyond [the stated inventory contract](Incidence.md).

## 2. A reversible side register

Assume now a **separately coupled** finite register in a known seed advances by one fixed permutation once per actual delivery. Its terminal state is visible. There is no per-delivery log. It may be one register for the whole experiment. Let the verified parity record already be that of an honest assignment with D singletons. Let total slack be S, so at most $D+S$ deliveries can have occurred. Put $h=\lfloor S/2\rfloor$.

**Theorem.** The least possible number of reachable side states to certify the honest assignment is the least odd integer strictly greater than h. With no finite slack bound no such finite reversible side register suffices.

**Proof.** Let t be the seed orbit period. False acceptance is possible exactly when $t\mid 2k$ for some $1\le k\le h$. This is equivalent to $t/\gcd(t,2)\le h$. For odd t the smallest passing value is the claimed odd integer. For even t one needs at least $2(h+1)$ states, never better. A cycle of the indicated odd size attains the bound. For unbounded counts take $k=t$. Any fixed finite collection of such registers is still a single finite permutation on its product. ∎

The t-cycle is implementable as a **value word** on t mutually positive tags $e_0,\ldots,e_{t-1}$ by executing the swaps of $e_i$ and $e_{i+1}$ in descending i. Each swap is $T_{e_i+e_{i+1}}$ on that alphabet. The displacement is charged when tags have charge one. If t=1 there is no update. For t>1 the cycle costs $t-1$ such swaps, minimal among transpositions since a swap reduces the cycle count by at most one. The information cost is $\lceil\log_2 t\rceil$ bits, whereas the literal tag construction uses t calibrated axes. One final comparison with the expected tag distinguishes it from every other tag of the clique.

A single coupled toggling bit buys nothing beyond parity. A three-state reversible cycle tolerates four or five units of slack. Physically delivering the entire meter word once per source event is additional input. If coupled only to controller grants, triplicating a payload preserves the meter record. If meter substeps themselves can be omitted or duplicated at will, this is not a reliable counter.

## 3. Irreversible distinction

For a fixed D and no cap, the least size of a deterministic **unary** side machine, still using the endpoint parity test, is $D+2$ when $D\ge1$. It must accept at D and reject each $D+2k$ for positive k. Any repetition among seed through step D+1 puts step D on a cycle (including a repeat at D+1 back to D). An even multiple of that period collides. A chain with a saturating overflow state suffices. The bound applies to a fixed unary update independent of the visible state, without resets or intermediate outputs. In particular a single-window monitor needs three states, and an irreversible overflow record can distinguish what no fixed finite reversible orbit can over unbounded counts.

This theorem is about the exact cost **after** independent event coupling. No monitor can bootstrap its own physical coupling by checking only its own value. The same hidden refinement can always leave an unbound monitor on the honest trajectory. No hardware implementation is inferred.
