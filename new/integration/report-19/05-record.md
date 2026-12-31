# 05 · Exact reversible record for a binary frame decision

This is a separate finite mathematical model. Consider the two rank-four frames. The same result holds on any known two-frame promise with a separating scalar triple. Allow a deterministic adaptive tree with one sharp next question readable from the current state, independent of the unknown input payload. The reply alone selects one of two fixed permutations or unitaries. The carrier initially contains a freely variable $b$-letter input, or a $b$-dimensional quantum input with an arbitrary reference, and a fixed blank ancilla. A missing reply acts as identity. At the deadline of $q=2T+1$ slots return the frame and input exactly on completion with at most $T$ flipped answers. Return a separate incomplete result for any shorter word. The question policy has no external step counter. There is no copy of the history at the final test. Outputs are terminal.

**Theorem 19.5.** At this optimal query deadline the least number of classical points and the least Hilbert dimension are both
$$
                   b\sum_{t=0}^q(t+1)=b(q+1)(q+2)/2.
$$
The incomplete outcome is essential to the sum. The statement concerns exact decisions, without a disturbance test on a superposition of frames.

### All binary prefixes really occur

Before one frame is excluded let the two remaining flip allowances be $a,b'$ after $t$ replies. Initially $a+b'=q-1$. Inductively at a viable two-frame prefix a separating question is forced. If the procedure asks a question on which the frames agree, give its common answer. There are at most $a+b'$ slots left. The adversary can keep both possible through them by spending an available allowance whenever the answers disagree. This contradicts exactness. On a separating question each of the two letters spends precisely one allowance, preserving the invariant $a+b'=q-1-t$ while both remain possible. At first elimination the surviving allowance equals the entire remaining length. Every subsequent raw suffix is therefore possible. This proves the full binary support assertion, without a stochastic model.

On the live two-frame part recode the response as the frame it favours. The same raw letter might favour different frames at different nodes. A sharp next-question difference itself requires disjoint or orthogonal carriers. If two question choices agree, equal raw letters preserve overlap in both directions. We may therefore use the same sequence of favourable replies to prove a conflict. At the first question difference there is already a conflict, and if none occurs the conflict can be read at the end.

### The layer lower bound

At depth $t$ write $k$ for the number of replies favouring frame one. After elimination label the path permanently by its winner. Live undecided counts satisfy
$$
      \max(0,t-T)\le k\le\min(t,T).
$$
The possible saturated classes are zero for counts below this range and one for counts above it. Every undecided count occurs. Two distinct undecided counts can be separated by a common sequence of votes bringing the larger to exactly $T+1$ and leaving the smaller at most $T$. A saturated and an undecided path are separable by completing toward the other frame. The discussion of common questions applies until a winner is fixed and arbitrary raw replies may follow. Thus these classes are pairwise orthogonal, or disjoint classically, across **all** payloads. Every individual word already costs at least $b$ by input preservation.

A saturated class can contain many linearly independent directions even though its answer is fixed. Each saturated span at $t>T$ has dimension at least $(t-T)b$. On its birth the class receives one boundary path with its entire input. On each subsequent step choose a single raw letter that moves one still-undecided boundary history into the class. The full previous saturated span can take that same letter by full support. It was orthogonal to that boundary history and the common letter is reversible. Thus the class grows by at least $b$ at every step. For the two classes this argument may use different letters. Adding the undecided widths now gives $(t+1)b$ at every depth, including $q$.

Distinct depths are orthogonal too. Complete the longer word by any raw suffix. Apply that suffix to the shorter and fill the remaining slots by missing replies. The latter carrier stays unchanged under those omissions and has the incomplete terminal outcome. Both experiments are allowed because every binary prefix extends. The products on the shared suffix are identical even if the questions differ, since only the raw letter indexes the update. This proves the sum bound.

### Attainment and its limits

Repeat one distinguishing question in a common orientation. At depth $t$ keep the count $0\le k\le t$. For $c=0,1$ prescribe $(t,k)\mapsto(t+1,k+c)$ for $t<q$. These are injective separately, so each completes to a permutation. The identity handles an omitted reply. Tensor with the identity on the payload. Test $t=q$ and on completion report the majority. This counts both time and votes on a single carrier. At $T=2$ the exact price is $21b$, compared with $63b$ if all prefix words and depths must be readable.

If instead a suppressed comparison can leave the same mathematical input letter as a completed comparison, the two cases can have identical delivered words. No exact terminal distinction then follows. Similarly, allowing the question itself to choose the transition alters the common-letter proof. This abstract theorem takes no position on a mechanism for generating any of those events.
