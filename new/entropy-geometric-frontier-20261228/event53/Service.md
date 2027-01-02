# One successful turn does the work of the receipt

## Which work?

Keep the actual [36-gate dependencies](../contact51/wires.json), identical in the [stationary renewal](../attach52/seal.json). There are three blocks. In each block, offsets 0,1,2 are x,y,z. The high tree has $y,z\to u\to v$ and $x,v\to w$ at offsets 3,4,5. The low tree is $6\to7\to8\to9$, then $9,10\to11$. Consider a service that makes each job available once after its dependencies and allows every such order. An accepted offer spends that opportunity and changes which subsequent ones are available. Other offers do nothing. This is a concrete physical **control** contract. The distinction between this opportunity and the physical operand processed under it is essential.

Use all dependency orders here. This is the [private-tree service](../contact51/Progress.md) with indicated stock and parent routing. We test the smaller [original exclusion contract](../contact51/Schedule.md) separately. The initial roles, choice of proposal and application of a fresh enabled turn to the specified resident are explicit. The constructions have no separate pulse, instruction pointer, event log or scheduler. There is no proof that anything makes an offer.

A cut I is the set of completed jobs. It is a down-set of the dependency order. Every down-set is attained by taking any topological order on it. By [the completion argument](Physical.md), even a terminal specification that requires all jobs once with some continuation remaining from each legal prefix separates all these cuts. Conversely the set I suffices to decide all future offers. Its minimal possible state count is $143^k$ for k blocks. The high tree has two choices for x times six for y,z,u,v, and one extra for completing w. The low tree has five chain positions times two choices for 10, and one extra for 11. Thus $13\cdot11=143$. At three blocks this is 2,924,207 states or 22 ordinary bits. Being supplied only prefiltered legal words with no required future discrimination changes the lower bound entirely.

## Exact monitor extraction from real permission

The ready set R is the set of minimal elements of the complement of I. Its upward closure is that complement. This gives a direct physical criterion for a finite order. If one can ask every immediate permission question on the actual cut without disturbing it, no extra record is needed. Existence of an actuator does not imply such a query facility.

Write $r_g$ for a readiness bit. With all dependency orders, in each high tree
$$
     [x\in I]-[u\in I]=(r_y\lor r_z\lor r_u)-r_x .
$$
Indeed x is minimal, and an unspent u either has an unfinished prerequisite or is itself ready. Thus **four individual readiness queries per block are necessary and sufficient even adaptively** in the worst case. On the completed cut every answer is zero. For each of x,y,z,u separately the cut obtained by removing that job and all its successors has exactly that one ready job. The balance differs by one. These $4k$ adversaries all differ from the completed reading on a single coordinate. This proof grants no separate terminal signal. [Future.obl](Future.obl) tests the 13 local ideals, both signs and the four indispensable probes. For the actual signed pair-exclusion service use the unfiltered dependency readiness, since an exclusion may suppress a ready job.

Let $J=\sum([x\in I]-[u\in I])$ and read [the historical grades](../contact51/Monitor.md) $46,138,11,140,173,8$ at index J modulo six. This recovers the *logical* grade. On unrestricted private trees both $-3$ and 3 are possible and share one index. On the original viable domain only $-3$ occurs. At a locally eligible x, veto grade 11. The veto is necessary for maximal permissiveness in that original experiment. It need not be imposed in the independent pools. A separately maintained copy of the six-state grade would still require attachment. The constructions below eliminate that copy.

## Five charged residents, with a sharp all-size theorem

Use the supplied historical chart on eight binary coordinates with alternating rows 22, 41, 73, 134, 97, 146, 148, 104. Each unit has quadratic charge one. A stored resident must be one of the 120 charged grades. Each successful job applies exactly one positive F18 turn to exactly one persistent resident. There is no other persistent control state. The command may test permission from the residents. First require a fixed actor and fixed target for each job.

**The minimum for k complete blocks is $\lceil5k/3\rceil$.** Five jobs per block are initially concurrent. In any one resident let n of these jobs have actors $a_i$ and let its initial grade be s. Every subset is executable, so its result is $s+\sum a_i$ over the chosen indices. These subset sums must all differ by the continuation lower bound. They are all charged. Thus a charged affine flat of dimension n must exist.

The chart cannot contain one of dimension four. Write $Q_s(x)=q(x)+B(s,x)$. Directly summing the 256 signs of q gives 16. Translation by charged s therefore gives character sum $-16$ for $Q_s$. A four-space W of zeros would be totally isotropic by polarization, hence $W=W^\perp$ by nonsingularity. On any coset outside W a nontrivial linear sign on W sums to zero. The W coset contributes 16. This contradicts $-16$. Every larger flat contains a four-flat. Consequently each resident carries at most three of the initial jobs. This bound uses **positive turns and fixed actors**. It holds regardless of how sophisticated the Boolean guard is.

For sufficiency initialize each resident at grade 1. The following two local patterns use decimal mask notation in job order.

~~~
jobs      y   z   u   v   6   7    8    9
actors    2   4  10  35  16  97  148  104
probes   45  33   2   6   9  16  104  132

jobs     first pair   second pair    third pair
actors      2   7        35  29         42  27
probes      7   2        29  35         27  42
~~~

Give the first pattern to each block. The remaining $2k$ pairs are $(x,w)$ and $(10,11)$ in each block. Pack any three pairs per resident using the second pattern, omitting unused pairs. The resident count is $k+\lceil 2k/3\rceil$. A mask in the probe row is a linear reading, implemented by XOR of the indicated comparisons. It need not be a physical charged actor.

For each pattern the pairing between probes and actors is the identity. Therefore probe j on the current grade, XOR its value on 1, is exactly the spent bit for job j. This holds even on formal subsets outside the legal domain. Enable an offer only if unspent and its actual direct dependencies are spent. On that input the assigned turn always hits. To verify it, take each actor a in order. It pairs trivially with all incomparable actors on its resident and satisfies
$$
 B\big(a,1+\sum_{\text{earlier required }i}a_i\big)=1
$$
where 1 denotes grade 1 and the sum includes all local strict predecessors. Equivalently check all 54 projected edges on each of the two resident types. The physical update makes its own permission false, changes exactly its own spent bit and leaves all others fixed. Induction gives the entire service. Neither a duplicate offer nor a missed examination can repeat an accepted hit, provided the guard is recomputed on the actual resident. A stale raw hit can undo it. The charged recipient **is** the state that controls the next use.

The masks were found from these conditions by [ordered search](build.py). Native [Bundle](Bundle.obl) and [Pairs](Pairs.obl) use the actual turns. The pair pattern checks local prerequisites only. For example w also requires v on a different resident. The global check applies every prerequisite. Access to the static chart, prepared actors and conditional routing are real costs.
