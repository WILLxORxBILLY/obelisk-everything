# B · Exact source and delayed allocation

## No resampling of the starting case

Use [Entropy 36, Bridge §§1–2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Bridge.md#L5-L36) and its [actual rows](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/packet.csv#L1-L300). The symbol $s_i$ is the old sign bit. Capture
$$
 X_8=(s_i,s_{i+4},s_{i+2},s_{i+8},s_{i+6},s_{i+10},s_{i+1},s_{i+3})
$$
in increasing mask significance. Use its first six coordinates for $X_6$. Each of eight active names has the same 512 equally weighted starts. All 286 flat names have their declared constant answer, weight 512 each, and no call. The score here is per active name. For a total packet accuracy including free flat successes use $(286+8V)/294$. [Extraction](source.py) rechecks every lag, original sign, four-slide answer and weight. The rank-six profile has 64 possible values with counts 1 to 15. The 195 rank-eight values have multiplicity histogram $(46,42,46,61)$ at weights one through four.

This is a **conditional guarantee**. At every tapped profile require robustness to either frame at each bank and either offer, then average these guarantees with the original start weights. Equivalently nature can specify the pair and the offer as arbitrary functions of the starting profile before any private or noise coins. There is no assumed favorable mix of E/U. This is stronger than requiring one unknown constant pair across an entire stream of independent episodes. For that different risk functional move the minimum outside the weighted sum and retain the vector of four-by-two scores in the recursion. A dual prior in a conditional subgame changes no packet frequencies.

## The cut and the two kinds of revisit

Initially resolve mask 51 through both ranks on the same start. Afterwards demand the entire rank-eight unit response to arbitrary readers, equivalently exact $X_8$ before any random recovery, since basis readers separate. Also give the smaller $X_6$-only duty. A source revisit reads **the same phase**, at the commissioned taps up through lag $t$, then returns. Its side information is $R_t(X)$, the indicated submask. The taps are nested in chronological order $0,1,2,3,4,6,8,10$. Use $t=-1$ for no visit and distinguish the paid tap at zero. For the smaller duty use only the six specified coordinates on both sides of this compression problem. The priced common rig captures both initially and reserves all chronological taps on replay, shielding the unused pair for the smaller code. The other kind of revisit obtains a new, noisy opposite-bank Origin vote. Neither supplies a fresh phase. An installation is kept stable across any authorized revisit. A second start is never an inverse.

The timer for the delayed pair runs from its writing epoch. Procure $N$ independent walkers. The sealed issuer draws one of the six entries of [10's writer](../10/core.py) uniformly per replica, with the committed pair as sole control. In each tick choose one of four unit coordinate moves uniformly, stay on a wall miss and sort the two bin indices. Read whether both indices are below cut $k$ on the zero-based six-bin grid. The offered branch selects age $A$ or $A+1$ for even $A$. Use $k=3$ for $A=2$, otherwise $k=2$. Neither crossing a cut nor returning the source rewinds a walker. Read and latch the whole batch at the commanded tick. Replaying the phase and the opposite bank can follow the latch. Counter, latch, independent addressable writers and the random choices are paid. No feedback addresses are granted here.

For $A=2$ the even pair is $(1/32,1/24)$ and the odd pair $(7/128,3/64)$ in bit order. These are actual fractions from [positive mass evolution](../07-walk/pairfold.py), using the two independent parity trades in [11 C](../11/Paid.md). Precision $b$ permits conditional probability drift up to $2^{-b}$ per observation, with ideal a separate option. Push the two endpoints towards one another. On overlap the experiment is blind, represented in the code by a fair dummy. Otherwise these endpoints give the least favorable independent experiment. Indeed all upper ROC tests threshold the log likelihood, monotone in oriented count for each fixed auxiliary vote. Coupling the conditional walk responses to uniforms shows neither correct probability decreases at any other admissible policy. Require this bound also conditional on any common auxiliary vote, or use independent channels. Blind coordinates are ignored. A threshold tie uses paid local randomness.

[Solver](game.py) orders binomial likelihoods exactly. With the late vote it merges the two rescaled edge lists. For three labels the upper boundary is the smaller of two concave polygons. On positive coordinates the reciprocal cost is the maximum of three convex decreasing functions of $(x,y)$, each a weighted sum of reciprocals plus a constant. Substitution of the concave boundary gives a convex function of $x$. Any active ROC edge and active facet give a subgradient. Bisection keeps a minimizer bracketed, a supporting line gives a lower cost bound and a feasible rule the upper. The stop test is a rational probability gap below $10^{-18}$. No rounded equality or floating optimization is used to certify a winner.

## Theorem 3 · The weighted frontier

Let $M$ be the alphabet available beside the protected payload. A separate noiseless classical carrier costs $\lceil\log_2 M\rceil$ bits or dimension $Md$ including payload. Let $w_x$ be the positive integer profile multiplicities and $\mathcal F_t$ the nonempty fibres of the authorized tap. For $j=1,\ldots,4$ take $V_j$ from A with the same draw service and revisit mode. If $a$ initial site events are required the exact success is
$$
 \boxed{\frac{p^a}{512}\sum_{F\in\mathcal F_t}
 \max_{\substack{1\le j_x\le4\\\sum_{x\in F} j_x\le M}}
 \sum_{x\in F} w_x V_{j_x}} .
$$
An infeasible fibre forbids the service. If an absolute per-profile floor is required, first drop choices below it. The exact worst-profile value before initial admission is $V_{\min(4,\lfloor M/m\rfloor)}$ for $m=\max|F|$, feasible iff $M\ge m$.

**Proof.** Within each fibre different profiles require disjoint labels by exact restoration. Even the late noisy strings would have overlapping support on this menu. A profile uses a partition of the four commits. At most four labels help. A gives its sharp guaranteed score. Across fibres reuse the same numerical labels. Enumerate the optimal block lengths and place disjoint consecutive blocks within each fibre. The encoder computes the future tap from its present input. The decoder receives the tap, inverts the block and uses its own fixed recovery rule. The controller cannot silently encode in when it stops. This proves attainment and necessity. The floor follows by pigeonhole and equal allocation. The same proof works at **any rank** and any finite distribution, using the local game value for that fibre and message family. With several possible side maps announced only later, disjointness must hold on their union of confusability graphs, and independent fibre packing need not work.

The integer recurrence processes weights in each fibre by adding one of the four values, keeping the best at each total capacity. [Implementation](source.py) runs twice on integer lower and upper approximations with denominator $10^{15}$. It checks the final normalized gap is at most $2\cdot10^{-15}$ before display rounding. For nested tap menus use the longest affordable prefix, since extra data can be discarded. In that particular clocked service the following deadlines are sharp. This does not optimize alternative translated readers.

| Last tap | none | 0 | 1 | 2 | 3 | 4 | 6 | 8 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Largest six fibre |64|32|32|16|16|8|4|2|1|
| Largest eight fibre |195|99|50|26|14|7|4|2|1|
| Bits for eight and both commits |10|9|8|7|6|5|4|3|2|

With 256 labels the receiver can store the entire rank-six profile and both votes without revisiting anything. Rank eight needs a paid lag-one revisit to reach the same commissioning ceiling. At lag zero the largest fibre still costs 396 labels for that guarantee. The full rank-eight duty, 16 copies, ages 2 and 3, ideal precision, one joint pass each bank, yields these **unconditional** probabilities including failed admissions.

| Labels | No return | Opposite bank | Lag zero | Both at lag zero | Lag one alone |
|---|---:|---:|---:|---:|---:|
|256|.253093|.392252|.523766|.579489|.649730|
|512|.524684|.579489|.649730|.649730|.649730|
|780|.649730|.649730|.649730|.649730|.649730|

The extra historical tap at lag zero is already worth more than a full new bank episode at 256 labels. A correctly mounted extra visit has no value on profiles whose commits both fit. When the ceiling is reached, buy zero draws. The ceiling is $p^{14}\cdot.81<2/3$ even with perfect recovery. Increasing memory cannot remove that refusal barrier. Under [the deliberate residual erasure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Service.md#L13-L24) just 28 active starts survive, all positive. In that case insert the phase-specific indicator **inside** the sum, keeping the full declared exact duty unless explicitly relaxed. Replacing it by an independent average admission can already fail for a rule that serves positive signs only. The joint pass fraction is $28/512$, twice the product of the two pass fractions.

## A block code that can be checked directly

[Seal constructor](seal.py) emits the actual four labels in lexical commit order for every profile, [including all lookup tables](seal.json). Use the revisit subtable selected before execution. Decode by taking the unique profile with the observed tap and label. The remaining possible commit set is a singleton, a diagonal, or the whole square. For the square use the minimax visible test plus the hidden guess or vote. For two labels use the XOR and the minimax binary threshold. For a three-label code complement the second coordinate when orientation is one, then apply the listed commissioning matrix in transformed coordinates. Inside the merged class the threshold entries give count, transformed opposite vote (zero placeholder without revisit), and probability of guessing transformed 00. Undo the coordinate relabeling. The checker sums all noise and count outcomes on that class for both offers.

In the main example, without phase return, 256 labels buy 134 one-label profiles and 61 XOR profiles. With lag zero and the late vote, the optimum instead uses 134 XOR and 61 fully stored profiles. At 779 labels precisely one profile needs the merged diagonal and 194 receive four. There is a general reason for the scarcity of ternary allocations. Whenever $V_4-V_3>V_3-V_2$, two ternary allocations in one fibre are strictly improved by moving a label from the lighter to the heavier one. Hence at most one such allocation is needed per fibre. At exactly one label short of full storage, strict increase forces the ternary code on a lightest profile. This is an actual weighted instance where the small local separation in A enters the global optimum.
