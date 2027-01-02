# The outside distance certificate

## A billion joint states

The [139 join](Transport.md) establishes the first exclusion through 163. The decisive budget is **143**. If the completed price at 143 is at least 169, a hypothetical shortest word through 167 has no gatherable silent factor longer than 23. Indeed its outside length would be at most $167-24=143$. Thus the [enhanced exclusion](Remaining.md) would apply. This test covers every one of the 1,073 listed residuals simultaneously and does not depend on the lists at caps 25 and 27.

Generate the four-guard ball through radius 72 by [deep.cpp](deep.cpp). Its 41-bit state is unchanged from [Checkpoint 21](../21/Fork.md#a-four-column-distance). Table capacity is now $2^{31}$ slots. Each 32-bit slot stores ten high key bits, ten displacement bits, seven distance bits with offset one and five duplicate-suppression bits. On linear probing the stored displacement reconstructs the home bucket exactly even across wrap. The scramble consists of invertible XOR shifts and an odd multiplier modulo $2^{41}$. Distance-zero occupancy is unambiguous. No displacement, price or tag overflow is tolerated. Releasing the queues before propagating demands keeps the space bounded.

The [ball](deep.txt) contains 1,032,411,241 states. Its counts including opposite meetings agree with [the smaller run](wave.txt) through every common radius. Here are the last four layers.

| Radius | New | Total | Opposite pairs so far |
|---|---:|---:|---:|
| 69 | 94,512,696 | 655,402,729 | 1,531,420 |
| 70 | 108,717,748 | 764,120,477 | 2,587,452 |
| 71 | 124,973,225 | 889,093,702 | 4,490,106 |
| 72 | 143,317,539 | 1,032,411,241 | 7,624,700 |

For a budget $b=2H-1$, store an opposite pair on the **later discovery**. Write $a\ge c$ for its two distances. Retain it only for $a+c\le b$. Then $c\le H-1$, so the first allowance $\min(H,b-c)$ is always $H$ and the second allowance $\min(H,b-a)$ is either $H$ or $H-1$. Consequently the entire join needs only the final two adjacent layers. This also applies to tied discovery distances. The input to each layer is the sorted set of requested projected keys. Demands include every legal predecessor with distance within the new allowance.

## A support test for domination

[fused.cpp](fused.cpp) keeps exact projected keys with open addressing and stores immutable runs of full 121-bit matrices plus seven-bit prices in thread-local allocation pools. It retains the [same dominance rule](../24/Transport.md#silent-subgroup-dominance) as the original solver. The following shortcut is general.

Suppose $Y=H*Z$ where $H$ has a word of length $s$. Then
$$
 Y+Z=(I+Z\Gamma)H.
$$
Every column of $H$ outside the used letters is zero, directly by the guard update from zero. Thus at most $s$ columns of $Y+Z$ can be nonzero. In fact $I+Z\Gamma$ is invertible by the reverse action, so the column supports agree. When the support exceeds the price gap we may skip the dominance test, **keeping** the candidate as far as this comparison is concerned.

Otherwise compute the full product $Y*Z^t$. For dominance and final joins the silent lookup verifies that entries outside the seven-by-seven silent square vanish. The packed 49 bits inside are the exact dictionary key. Every key and price in the breadth-first dictionary is rechecked, including the short table through $b-126$. This suffices since the opposite projected distance is at least 126 in total. At a meeting the allowance minus the projected minimum is at most $b-126$, and this bound persists on passing to a predecessor since the distance decreases by at most one. Differences between feasible lift prices are thus at most this slack.

Each extension is a real letter update. Deduplicate by full matrix at minimum price. Dominance with strict decrease and cyclic absorption preserves the completed minimum. Both old joins, 137 and 139, were independently rerun with this implementation and compared **byte for byte** including all per-layer counts and intermediate running minima. The 139 join fell from about 496 seconds to 94 seconds here. Times include different competing workloads. This is a reproducibility check and a practical improvement, with no asymptotic speed claim.

## Combining the two quantifiers

Let $C_{143}$ be the minimum completed price in the outside problem. Independently of its value, the preceding proofs give the identity
$$
 B(12)=m_A=\min\{169,C_{143}\}.
$$
Indeed the full witness and every completed correction are upper bounds. If the optimum were below the right hand side, its odd length would be at most 167. Applying [both schedule exclusions](Remaining.md#the-residual-list-and-the-converse) to the cyclic representative would force some gatherable silent factor of length at least 24. This would be a completed instance with at most 143 outside, contradicting the minimum. In particular this does not mistake a shortest projected word for a shortest full return.

[Fuse.lean](Fuse.lean) formalizes the two-layer allowance, preservation of silent factorizations under suffixes, simultaneous absorption on a central return, the price inequality and the conditional arithmetic for the 169 endpoint. It takes the combinatorial coverage and the search lower bound as hypotheses. [The planted controls](controls.txt) exercise full lifting, including mutations invisible on all selected columns.

**Completed result.** The [last record](fused143.txt) gives the budget, meetings, eligible pairs, maximum endpoint list size, completed price and least retained correction in that order.
$$
 (b,M,P,L,C_b,c_{\min})
 = (143,7250706,310235099,85,169,26).
$$
Across all layers the program processed 232,529,578 requested keys and retained 1,013,184,693 lift entries counting repeated layers. At allowance 72 it kept 78,590,383 lifts over 11,740,812 keys. The wave took 18 minutes 51 seconds, and the fused join took 4 minutes 4 seconds with four worker threads. The minimum is on the **sum** of outside and correction prices. It is not obtained by adding separate minima.

Consequently $\boxed{B(12)=m_A=169}$. Every other eligible comparison graph up to relabeling costs at most 163. This is a computer-assisted proof for the normalized alphabet, over all words including those not represented by any commuting-root transport tree.
