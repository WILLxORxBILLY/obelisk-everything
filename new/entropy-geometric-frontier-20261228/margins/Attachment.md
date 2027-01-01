# A conditional return theorem without a supplied order

## Recover the recurrence from the attached words

Keep the [raw archive](../marked/packet.csv) unchanged. On any one active name discard the phase column and sort by nine-bit raw rank $q$, earliest bit least significant. The following hypothesis has real content. Successive ranks overlap in eight bits as literal readings of one sequence $z_t$ of bits. At each use require the **same rank to call the same first return actor after E** as in the attached packet. The [actual four choices](native/Native.md) make this B for one and D for zero. Call this bit $g(q)$. It is also bit five of X6. Given the nine raw bits and the specified four-slide wiring, preserving this bit, preserving the relative answer, preserving the cut label and preserving the rim label are each equivalent constraints. The other bits needed for each test are already present. In particular
$$
     g(q)= [S(q)=-1]\oplus q_0\oplus q_4\oplus q_6 .
$$
All eight active names agree on this table. The historical low raw sign alone does not supply it. It is a future-dependent attachment constructed in the [earlier experiment](../gate/Geometry.md). Loading the table would retain temporal information even after deleting the phase column.

Take one further live bit $z_{t+9}$. Literal alignment of the next two windows now leaves **only one** possible continuation
$$
 x=\sum_{j=0}^9 2^jz_{t+j},\qquad
 T(x)=\lfloor x/2\rfloor +512g(x\bmod512).
$$
There is no firing rule here. Consecutive actual credits, if issued and aligned, must obey the equation. It concerns every sign position, with two-position tap spacing. Counting just one spacing lane is a different experiment. The [native calculation](Aligned.obl) certifies all 512 conditional output bits, the complete successor columns, the aligned product identity and tests withholding a rank bit. The generated algebraic normal form of $g$ has 211 terms and degree eight. Its explicit bank computes all 502 nonlinear monomials, with no optimization claim. Every nonzero binary translation changes at least 96 answers. Thus no lower-rank linear image of the nine bits suffices, since its kernel would supply a translation period. This is a claim about linear input compression, not the number of bits needed to transmit one answer.

## The exact activity test

[Follow the equation](attachment.py) from all 1,024 possible ten-bit inputs until a state repeats. It has exactly ten cycles. The long one contains 512 different ranks. Only after reconstruction do we compare it with the phase column, which it matches exactly from rank 164 on all eight names. The other cycles have lengths $1,1,2,4,4,4,8,8,8$. Each misses cut balance, including two that pass the rim test. All 40 short-cycle states have $z_t=z_{t+8}$ and $z_{t+2}=z_{t+10}$. There are no transient feeders into them.

**Theorem.** On any infinite aligned history with these attached readings the following are equivalent.

* The original rim comparison $A=(-1)^{z_t\oplus z_{t+8}}$ is negative at least once.
* The history reaches the reconstructed orbit. All 512 ranks have limiting frequency $1/512$ and both signed margins cancel in the limit.
* The cut-six charges alone have vanishing averages in every cell, normalized by total services.

Indeed the exhaustive decomposition in [the log](attachment.log) shows every remaining input reaches the long cycle within sixteen shifts. These 984 inputs see a negative comparison within nine shifts, both bounds attained. The 40 other inputs never see one and have nonzero cut totals. The first active rank 164 already excludes them for either tenth bit. The exact cycle conclusions apply from the first step of any recurrent history. In the presence of a transient the conclusion is asymptotic. A finite permitted history can stop before any balance is achieved.

The decomposition also has a structural explanation. For any binary full window cycle with successor $F$, an extra bit either agrees with the next bit or complements it. Agreement is absorbing under the two-step constraint. While in error, the projected rank follows $F$ with its newest bit complemented, also a permutation. An error which never heals lies on one of its cycles without an exit, and no error transient can feed into such a cycle by injectivity. This proves the architecture for all sizes. Only the particular table determines the cycle list. The actual ten-bit map merges some inputs. It is not a reversible map on all 1,024 states. Restriction to the recurrent part is a permutation. If only the rank is retained and every rank is required to have a predecessor and successor with arbitrary composability, the [all-size rigidity proof](order/Order.md) forces the exact full cycle without the extra bit.

One could instead prohibit a set of successive bit blocks while preserving the whole archived orbit. No test of at most nine consecutive raw bits can remove an exception because all such blocks occur. At width ten the nine disjoint exceptions require one exclusion each. This suffices, giving $2^{16}$ minimum exclusion sets by multiplying the nine cycle lengths. These counts assume pointwise prohibitions in addition to the aligned equation.

## How much of the attachment is indispensable?

Fix a subset of ranks where the archived sixth actor remains mandatory. At any other rank allow both choices of the new bit, afresh at **either** copy of that rank. Require cancellation in long-run totals on every infinite history. Charge the actual chosen answer. Count retained entries, not their description length. These are sharp prices for this release experiment only.

* With at least one occurrence of $A=-1$, exactly **508** rank marks are needed for both margins. The unique largest release set is $\{83,249,436,466\}$.
* If $A=-1$ must recur infinitely often, exactly **471** suffice and are necessary. There are two minimum sets.
* For uniform limiting frequencies of all 512 ranks the corresponding costs are **512** and **472**. This is strictly stronger.

Here is the certificate. From each true orbit state change only its next output once and resume the required equation. Forty deviations enter a short cycle. Of the others, take the chronological return to the starting state. Exactly 459 returns fail both margins and nine more fail the cut alone. Thus 468 marks are mandatory under both promises. Even when that particular detour has no activity itself, one can insert one full good lap before every repetition, preserving the nonzero charge and ensuring recurring activity. Each of the forty entries into a short cycle is also fatal after just one required occurrence of activity. Begin with a good lap and then take that exit. If a carried sign must also return on a closed witness, two copies always suffice. The four exceptions make zero-charge returns of lengths 16, 16, 504 and 16 respectively. None has the uniform rank inventory.

For sufficiency free those four together. The recurrent component through the old orbit has 563 states and 567 edges. [The stored vector](attachment.json) assigns the same cumulative charge at every revisit, including all branches. The edge differences are exactly the eight requested increments. This certifies cancellation by the [cycle theorem](../cycles/Potential.md). There are four affine degrees of freedom in the edge frequencies by incidence rank. The code peels every nonexceptional state outside this component by deleting vertices with no remaining outgoing edge, even when all forty other candidates are made optional. None of the peeled states has an edge into a short cycle. This accounts for every possible initial bit.

Under recurring activity, the forty exits can be free since their targets cannot leave the short cycles. None of the 44 candidates has a rank occurring in a short cycle. But freeing one of the four safe ranks can expose another copy of an exit rank on the detour. An alternative at that copy goes back to the main orbit. [Testing every such incidence](attachment.log) gives precisely these conflicts
$$
 83\sim\{344,314\},\quad 249\sim\{111\},\quad
 466\sim\{442,221,69\}.
$$
Each conflicting pair gives a nonzero return, recorded with its length and vector. No other exit can be used productively from the recurrent component. Indeed each of the four detours follows the fixed equation to the original orbit without encountering a second free rank of the four along the way. Thus all deviations are accounted for. The largest conflict-free set of releases has 41 members, choosing 436, either 249 or 111, and every exit except those in conflict. For the stronger uniformity demand no one of the four detours is possible. Releasing just the forty exits preserves every path with recurring activity up to a finite initial segment.

The once-only activity condition can be taken at the fixed opening rank 164 for these prices as well. The necessary counterexamples can start there, visit the branching site by the old advances and take the indicated continuation. No case here presumes a random selection among alternatives. The theorem concerns every continuation permitted by the stated alignment and binding. An arbitrary rank assignment, a change in the sixth call, or counting only a subsequence can defeat it.

## If the entire trajectory must be reversible

For a finite autonomous permutation started on its state space there is no transient. The two activity promises then coincide. If auxiliary phase storage is unrestricted and we ask only about periodic histories satisfying the declared local relations, the price with a single active comparison is **471**, or **472** for rank uniformity. Sufficiency follows from recurrence. Every necessary counterexample for recurring activity above is a finite closed walk, including the good lap when needed. Taking its successive positions as distinct private states gives a permutation and the same visible history. Multiple visits to a rank can use different hidden positions. This is a mathematical lift with paid phase states. It need not be a native control or a permutation of the displayed ten-bit record itself. It does not grant a right to renew a quota. Permitting a one-time irreversible exit after activity is exactly what raises the price in the unrestricted one-visit test.
