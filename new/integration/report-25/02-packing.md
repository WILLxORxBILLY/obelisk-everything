# 25.2 · Minimum crossing alphabet with paid late access

## Theorem 25, proof

A deterministic encoder of the actual live fragment hands one label to the next unit. The latter has no other private case information. It may make up to B completion tests, counting also denials, before it must be able to recover the entire word. One compiled code and test strategy must serve all words. A positive query on i resolves the orientation. It cannot distinguish two occurrences of different spellings within that same signed action. Put $c_i\ge d_i$ for the larger and smaller fibre sizes on i, allowing $d_i=0$. Repeated indistinguishable copies with no separate history demand count once.

**Three adversaries.** Each label admits at most one spelling per orientation of i, so $K\ge C=\max c_i$. Follow the all-denial path for a given label. Each test on it can serve at most two words with success, one per orientation. At most one further word can survive to the end. This gives $H\le (2B+1)K$ for total words H. If only the more frequent orientation of each i is admitted to an adversarial subgame, each success serves at most one. Thus $M=\sum c_i\le(B+1)K$. The same proof works if the putative all-denial path becomes unreachable partway through. Stop once it has no possible case. These bounds include arbitrary response-dependent trees.

**Slot allocation.** Assume these three inequalities. For each i allocate $t_i$ tested labels, putting the first $t_i$ major spellings and the first $\min(t_i,d_i)$ minor spellings there. The remaining
$$
 f_i=c_i-t_i+(d_i-t_i)_+
$$
words each need an untested place, called a fallback. We must ensure
$$
 0\le t_i\le c_i,\quad t_i+f_i\le K,\quad \sum t_i\le BK,\quad\sum f_i\le K.
$$
Start with $t_i=c_i$ and lower the sum by $R=(M-BK)_+$. The individual lower limits are $l_i=(c_i+d_i-K)_+$. For a positive limit it is at most K. If at most B limits are positive their sum is at most BK. Otherwise subtract at least $(B+1)K$ from H, again leaving at most BK. So all R reductions are possible. The first $c_i-d_i$ reductions in a group cost one fallback apiece, later reductions cost two. Take the cheap ones first. Their total availability is $2M-H$. Total fallback cost is
$$
 R+\big(R-(2M-H)\big)_+\le K
$$
by the two global inequalities. This also covers $B=0$.

**A simultaneous code.** Give one vertex to each support, and on the opposite side one vertex to each of B test slots plus one fallback slot. Connect $f_i$ parallel edges to fallback. Lay out the $t_i$ test tasks into the B slots in any order with at most K per slot. All degrees are at most K. Properly edge-color this bipartite multigraph with K colors. For completeness, add dummy vertices to equalize side sizes, then dummy edges between deficits to regularize to degree K. Each set of left vertices sends K times its size in edges, requiring at least that many vertices divided by K on the right. Hall gives a perfect matching. Repeating proves the coloring. Remove dummy edges.

A color is the retained label. It uses every support at most once, at most B tested supports and at most one fallback. Given the color, the receiver may ask its panel in any order. The sign on the one successful test gives the spelling, otherwise take its fallback. No hidden index of a spell, success flag or controller choice enters the label. Unattained transcripts are irrelevant. This proves sufficiency and the stated $K(B)$ formula for all sizes. The only adaptation needed is to the retained label. The post-cut reader can use the panel at once. For serial evaluation it may keep the chosen label, the next index through B and a response (none or a signed index). These are charged local working registers, not an additional communication path. Parallel access instead needs the simultaneous ports. With the whole word as requested output, H distinguishable final outputs are unavoidable. The formula prices the handoff.

**Globally fixed tests.** If the same panel must be issued for every label, let the group sizes sorted in descending order be $n_{(i)}=c_{(i)}+d_{(i)}$. The exact price is
$$
 K_{\rm fixed}(B)=\max\{C,\ H-\sum_{i=1}^{\min(B,U)} n_{(i)}\}.
$$
For a specified panel the largest response fibre is the maximum of its tested orientation sizes and the untested total. The untested total already dominates each untested orientation. Use local ordinal labels in every fibre, and probe the largest groups. Repetition adds nothing under the assumed response law. Nonuniform panel prices replace the sorted sum by the maximum mass under the stated budget, a finite subset optimization.

**Compositional meaning.** These proofs apply unchanged to any stronger named answer that splits a signed class into several required answers, provided the answer determines the signed action. Count the required splits in each orientation. In particular for future substitution alone use one per attained signed action. For actual history use every spelling. At a seam the upstream unit can form the proposed label from a maintained signed key and its ordinal. Conversely the downstream unit can reconstruct the full key and ordinal with the stated tests and use the same ordinary derivative thereafter. The label alone need not be a reusable automaton state. Without late access, a self-contained reusable output must separate the required answers. One cannot substitute a cheap communication label for an entire closed carrying device.

### Explicit comparison on the original bank

| B | Labels depending on late access | With one globally fixed panel |
|---:|---:|---:|
| 0 | 820 | 820 |
| 1 | 292 | 776 |
| 2 | 195 | 754 |
| 4 | 117 | 710 |
| 10 | 54 | 630 |
| 19 | 30 | 552 |
| 20 | 28 | 546 |
| 299 | 28 | 28 |

Here $M=584$, $H=820$, $C=28$. With B equal to 1, counting three possible answers per label gives only 274. The adversary choosing one orientation forces 292. With 20 tests the larger-orientation inequality is just binding after rounding. There are 188 singleton supports. The last 28 may be left untested in a globally fixed panel. Hence the exact threshold is $327-28=299$. The 28-label code for B equal to 20 uses 5 fixed bits. The sender and receiver share its compiled schedule, not a selector varying with the world.

A different access menu permits a tap of the historical symbol at one chosen position, or absence. Given the signed action, the least fixed number is four. Core's first optimum reads positions $(0,1,2,6)$, zero based. Six masks work at this width, and none at width three or less. These taps need an actual historical source. They do not answer the same queries as a completed-context trial. [Core results](data/core.json) · [all budgets and label schedules](data/fixture.json)

### Exact weighted success with a permitted error set

Supply a nonnegative value for correct recovery in each world. At fixed K and B the attainable total reward is the maximum weight of a subset whose counts satisfy the same three inequalities. Indeed restrict any strategy to its correct worlds for necessity. In the other direction extend an optimal subset code arbitrarily on the remaining cases. For each orientation retain its top j weights for each possible j. Accumulate groups by dynamic programming with running totals of chosen cases and the sum of within-group maxima, enforcing the two aggregate bounds and the per-orientation cap K. It is polynomial in an explicit case table. No conclusion about parity signs follows from these credits.

[Exact control](data/audit.json) uses three support pairs with orientation weights $((9,5,1),(6))$, $((8,2),(7,1))$, $((4),(3))$. With three labels, optimum reward at budgets 0, 1, 2 is 24, 45, 46 out of 46. Exhaustion independently optimizes every encoder up to fixing the first label and every useful decision tree, then compares with subset feasibility. This is a credit game with no sampling premise.
### Closing the bill when the tester is inside the device

Suppose an internal source can be exercised independently of the transmitted label on **every** context, and its answer is a deterministic function of its private configuration and that context. The source itself then needs at least R configurations, the number of attained signed actions. The pair of source configuration and handoff label needs at least H reachable states because the history decoder must recover w. These lower bounds and $K(B)$ are simultaneously attained. Use the signed quotient as the source, implementing the symbolic test on that key. Pair it with the assigned color of the actual spelling. Equal signed key and color are impossible for distinct spellings. There are exactly H attained pairs. A single addressed register can pack them in H states. If physically separated into rectangular memories the capacities R and $K(B)$ must both be supplied, including unused addresses. The ordered path can first be maintained by the §25.3 inverse rank, then recoded bijectively to those pairs at handoff. An independently readable label still has the restricted alphabet. Restricting the port to paid questions is essential. Full internal access to the key changes the decoding budget.

In particular on the actual bank at B equal to 20 this gives 452 source configurations, 28 label values and 820 joint reachable states. No assumption of independently chosen states is justified. If the source is supplied outside, its informational burden has moved across the boundary. If the source can only answer the panel selected by the label, the R bound for an independently testable source no longer follows. If the result itself must be erased reversibly while every carrier returns to a constant, two distinct histories collide. A retained receipt, matching inverse access or an explicitly authorized outlet is necessary.
