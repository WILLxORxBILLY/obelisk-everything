# From one erroneous read to a reversible sequence

## Theorem 2 · An exact lift and its limit

Write $z=(c(x),u)$ for a live packet with request $u$. Use the linear systematic $[15,11,3]$ code $D$ with the following parity check columns in order

$$3,5,6,7,9,10,11,12,13,14,15,1,2,4,8.$$

The columns are the fifteen distinct nonzero binary four-vectors. Thus every word has a unique form $w=Dz+e$, where $e$ is zero or a unit vector. There are 1,848 legal payloads and 200 unused. The lift of a packet permutation $f$ fixing unused payloads is

$$\widehat f(w)=w+D(z+f(z))=D f(z)+e.$$

This is the **unique** lift preserving the actual error position and giving the requested new payload. If preservation only means reversible recovery of the position, a known permutation of the 16 positions in each fibre also works. The identity on positions has the benefit that no re-labelling convention is needed. Composition and inversion follow by substitution. [Lean](lean/Lift.lean) proves uniqueness, composition and inversion abstractly under the two presentation identities, checked exhaustively here by [the compiler](compiler/packet.py).

For reciprocal $R$, a move follows a generated edge and takes its unique return request. A stationary packet is fixed. Writing the answer $Y(z)$ by XOR into an arbitrary caller buffer has inverse that uses $Y(f^{-1}(z'))$. Simply replaying the answer writer at $z'$ is in general wrong. The tape inverse literally undoes its operations in reverse order.

On the live balls, the control group from [Blueprint 32](../blueprint-reciprocal32/FUSION.md) lifts **diagonally**. In particular, with the additional full-control XOR one obtains the same permutation of 1,848 points on each of 16 disjoint copies. There is no ability to permute fault sectors. If the only observations are logical replies, the sectors over each packet are predictively equivalent. Exact return to the received input separates them. Each live packet has 16 distinct predecessors over a prescribed logical inverse, so four bits conditional on the packet are necessary and sufficient. They are already inside the fifteen bits. No clean reset occurs.

**Why a universal fault-equivariance argument fails.** On clean inputs a single flip may be moved through this word. Requiring commutation with a fresh flip on every already corrupted input instead forces commutation with all translations, since units generate the cube. At zero this implies $f(w)=f(0)+w$. A translation fixing even one point is the identity. Our nontrivial motion has fixed points. And two flips of the same bit can disappear without leaving a record. [Cancel](native/Cancel.obl) tests precisely this last obstruction. [TwoLies](native/TwoLies.obl) gives a stronger failure from two *different* flips, on live payload 1 at zero-based positions 0 and 4. It decodes to another live payload, 48. Refusing unused labels cannot fix it.

## Theorem 3 · Growing exposed memory

Suppose each handoff exposes **every** stored bit to a new adversarial flip of zero or one positions. A predetermined width $m_t$ and program may depend on the public round $t$. During processing, workspace and controls are reliable and must be returned or charged. The post-update state must determine the preceding state and the actual received word. The starting packet has 1,848 possibilities. Known logical updates are bijections, including the reciprocal program. No fresh private outputs have to be accumulated. This is one growing-memory contract, distinct from either one noise event in the whole life or a separately protected log.

Let $V_0=1848$. At round $t$ there must be disjoint radius-one balls about every possible transmitted record. Otherwise one received word would have two incompatible predecessors. Each predecessor has $m_t+1$ distinguishable received words to be recoverable at the next round. Even the same logical packet may have many such histories. Thus the support required and the packing condition are

$$V_t=V_{t-1}(m_t+1),\qquad 2^{m_t}\ge V_t.$$

Here support counts required histories. Redundant machine states cannot help. In particular **no fixed finite width works indefinitely**. Greedily choose the least feasible integer for this inequality alone, then propagate the population using it. By induction and monotonicity this lower-bounds every width of every schedule, regardless of nonlinear coding. For the constructive upper schedule start $A_0=1848$ and choose the least $m_t$ with

$$2^{m_t}\ge 2^{\lceil\log_2 A_{t-1}\rceil}(m_t+1),\qquad A_t=A_{t-1}(m_t+1).$$

Rank the packet among the live labels and use mixed radices for prior error digits. A shortened Hamming code exists because the redundancy permits at least $m_t$ distinct nonzero columns including a basis. Correct the payload and store the recovered digit in the rank, permuting the logical packet. All steps have inverses on the admitted domain. Packet ranking can be compiled from the finite legal indicator by counting predecessors, with no uncharged table. This gives a uniform family. The exact integer schedules appear in [scale.csv](generated/scale.csv).

| Exposure | Lower bound | Sufficient | Difference |
|---:|---:|---:|---:|
| 1 | 15 | 15 | 0 |
| 2 | 20 | 20 | 0 |
| 3 | 24 | 25 | 1 |
| 10 | 63 | 63 | 0 |
| 100 | 825 | 826 | 1 |
| 1,000 | 11,902 | 11,903 | 1 |
| 4,096 | 58,182 | 58,183 | 1 |

For the first two sharp widths one can **skip ranking**. Use the first noisy fifteen-bit result, all of it, as data for a twenty-bit systematic word with five checks. The second syndrome identifies zero or one of twenty positions. Undo the recovered first word by the same reciprocal involution. This restores the entire history from the second received word alone. [All 620,928 cases](logs/reuse.log) pass collision and inversion checks. [Second.obl](native/Second.obl) implements the second correction and digit extraction in 30 products and 116 XORs on 2,646 sample lanes. The 4,096-round figures are integer arithmetic bounds, not physical trials. For three rounds, deciding if a binary length-24 distance-three code of size at least 620,928 exists suffices and is necessary for width 24 after the two optimal handoffs in this unrestricted layout model. The inequality alone does not construct that code.

**All-size additive guarantee.** All logs below are base two. Write $x_0=\log 1848$ and $x_t=x_{t-1}+\log(x_t+1)$ on the unique increasing branch above $x_0$. Every feasible width and post-population log is at least $x_t$, by induction using the monotonicity of $x-\log(x+1)$ there. For the upper schedule let $y_t=\log A_t$. By minimality, $m_t-1<\lceil y_{t-1}\rceil+\log m_t$, so $m_t<y_t+2$. With $D_t=y_t-x_t$, $g_t=\log(x_t+1)$ and $c=\log_2 e$, concavity gives

$$D_t-D_{t-1}=\log\frac{m_t+1}{x_t+1}\le\frac{c(D_t+2)}{x_t+1},\qquad
 g_t-g_{t-1}\ge\frac{c g_t}{x_t+1}.$$

Hence $(D_t+2)/g_t\le(D_{t-1}+2)/g_{t-1}$. This yields the explicit schedule bound

$$0\le m_t-x_t<2g_t/g_0=O(\log(t+2)).$$

For detail, $x_t\ge x_0+t$ and $x_t\le 4(t+2)^2$ by substituting the latter supersolution into the increasing function above. Summing the resulting $O(\log(t+2))$ increments first gives $x_t=O(t\log(t+2))$. Summing $\log i\le g_i\le\log i+\log\log(i+2)+O(1)$ gives $x_t=t\log t+O(t\log\log t)$. Substitute again for $i\ge4$ to obtain $g_i=\log i+\log\log i+O(\log\log i/\log i)$. Summing by Stirling and integration of $\log\log i$ (or splitting the error sum at $\sqrt{t}$) gives

$$m_t=t\log t+t\log\log t-(\log_2 e)t+O(t\log\log t/\log t).$$

This is the optimum expansion to the indicated order even allowing nonlinear variable schedules fixed in advance. The additive estimate compares with the lower bound itself.

**Cost and alternatives.** Maintain packet rank as the low digit, and append a new error to the high mixed-radix number by multiply-add. Undo uses division with remainder. Each round needs $m_t$ exposed bit reads in the full read model and can be synthesized with $O(m_t^2)$ ordinary bit operations and temporary bits using schoolbook arithmetic and systematic coding, with a fixed additive charge for the finite logical circuit. A reversible implementation can retain gate values, copy the result, uncompute and clear the old register by the inverse, at this order. The public schedule requires a counter or program positions and the ability to issue them. Its integer constants can be regenerated sequentially over the previous rounds in $O(\sum_{i\le t}m_i^2)$ bit operations. This bounds actual construction as well as support size. It does not correct faults inside the processing apparatus.

With a separately immune bank and the same fifteen-bit channel, each round can instead reissue a clean word and append one of 16 receipt symbols. Conditional on the logical value, $16^t$ histories make four protected bits per round sharp for a clean channel reset and no other storage. A protected log is a substantive change of interface. Dropping the undo requirement for received words is another. Neither follows from a logical correction.
