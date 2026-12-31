# D · The missing sequence

## D1 · Schedules hidden behind the same transport

![Orders and collisions](atlas/05.png)

The five-turn contract in this section fixes the initialized graph including the specified residual. The seven-turn contract fixes A on **all** inputs. Allow arbitrary ten-bit actors in a shortest fixed word. A protected issuer supplies their actual order. Each occurrence includes a silent step. The target alone and every future value query about the completed transport see the common action.

**Theorem 19.8.** With no access to the issuing order on return the exact terminal prices for naming it are 720 and 2,064,384 alternatives. If any interruption must also identify its complete prefix, including progress, the respective prices are **1,936** and **5,245,761**.

The surviving prefix counts by depth, starting with the empty word, are

* G  ·  1, 15, 120, 360, 720, 720
* A  ·  1, 64, 1,920, 28,032, 208,384, 878,592, 2,064,384, 2,064,384.

A single installed order requires no such terminal choice code. These prices concern a different, variable-order permission. They should never be charged automatically for a fixed program.

<!-- page -->

## D2 · Why the enumeration is complete

By Blueprint's rigidity of the shortest graph word all five-turn realizers implement G on the full chart. Start with the inverse of the desired full map $M$. Removing a last factor of the inverse names the next actual forward actor. At a residual isometry $S$ let $W=S-I$. Applying $T_a$ changes the displacement to $W+a\beta(a,S\,\cdot\,)$. To reduce rank by one, $a$ must belong to the image of $W$. For $a=Wu$, the functional annihilates $\ker W$ by isometry, so it descends to the image. On that image the new displacement is postcomposition by identity plus a rank-one operator. Its rank drops exactly when $\beta(a,Su)=\beta(a,u)=1$.

Recurse through every such candidate. Count a prefix only if some decreasing continuation reaches identity. Each node of displacement rank zero is complete. This tests every shortest ordered word exactly once, since rank must decrease at every removal. In particular 16 first moves reduce the five-dimensional displacement, but only 15 begin a shortest word. Counting all locally reducing paths overstates the price. [Python](orders.py) uses inverse elimination and propagates path multiplicity. [Rust](checks/independent.rs) independently right-multiplies the forward residual, tests rank directly and walks every surviving order.

At input zero all targets remain zero. Even if the live target is accessible, every different required word needs a distinct address. At every stage, extending a prefix by a fixed actor is injective on the trie. Complete each letter to a permutation and issue its inverse with the actual recovered actor. This proves equality. At fixed nonzero input 1 the completed targets still coincide. The 15 and 127 different hit strings have maximum multiplicities 48 and 35,000 respectively. These are sharp complementary alphabet costs when that particular hit string is already retained and visible to the decoder. Rank within each hit cell suffices. Merely inferring a possible string from the final target does not supply that side information.

<!-- page -->

## D3 · An exact joint theorem for repeated service

Fix the three commands in the overview, one roster, one reader and a protected deterministic mounting. The controller begins at $(jx,x)$. Every good event invokes exactly the specified unit lane. Every bad event is a single observed blocked attempt with no further required subtype. Authenticate END independently. Allow at most $K$ attempts and at most $L=6+h$ events per attempt. All words through the deadline are possible. A failure at END halts. At a successful END apply the commanded advance and become ready. The caller can stop there. A cut can also occur while a command is open before END.

Demand at every cut the actual commands, event letters, END placements and return to the starting state by the corresponding real inverse controls. With fixed deterministic actors this determines the actual supplied lane instructions and hit values under the installation assumptions. There is no hidden event tape or public clock. Put
$$
 T=\sum_{j=0}^L7^j,\quad R=6!,\quad c=3,\quad w=cR,\qquad
 N=\sum_{i=0}^{K} w^i + c(2T-R)\sum_{i=0}^{K-1} w^i.
$$

**Theorem 19.9.** Given the continuing physical point, exactly $N$ additional history addresses suffice and are necessary. The same price holds even given the physical and numerical pair. Multiply by $b$ for a protected independent payload. If the point must also be encoded and the entire initial input recovered with all these histories, the joint integrated minimum is $64bN$ for these 64 entrances, or $512bN$ for the actual phase on a fixed name. These numbers refer to reached logical states. A separately installed live ten-bit signal still reserves 1,024 slots.

For slack three the price at one attempt is 282,475,249. At two attempts it is 610,429,010,929. The [budget data](data/time.json) use decimal strings to avoid loss of integer precision in browser displays.

<!-- page -->

## D4 · Proof and inversion

At depth $i$ there are $w^i$ fully successful histories. For $i<K$, each permits $cT$ open prefixes including the newly commissioned empty one. Of the $T$ possible words exactly $R$ pass END. Hence the $c(T-R)$ closed failures are additional, while successful closed attempts already occur at the next ready depth. This gives $N$. It includes every END distinction exactly once.

At input zero, both clocks and both auxiliary pairs stay zero at all boundaries. Distinct histories still require distinct reverse instructions or a different stopping point. The lower bound is therefore simultaneous at one fixed pair. If all entrance identities are also owed, multiply by their number. Even with fixed entrance 1 the two first commands G and A can have identical numerical and physical results with different orders.

For equality store this prefix tree, giving each different history a distinct address. Append control is a partial injection for each received symbol. At a good END the path also determines the bijective advance of the live point. Use its specified inverse on reversal. The mixed numerical operand at every cut can be reconstructed by undoing just the recorded successful advances on a private working copy of the live value, then applying the same number of D updates to the restored base. This computation need not touch a new source. It can alternatively be wired as a finite controlled decoding. Therefore the two-bit supplement in A4 need not be added to a full history. Nor does the terminal monitor multiply the history cost. The current count, status and accumulated numerical value are functions of the history and the held input. Dedicated physical latches still count when allocated.

Within a committed lane the before and after signals must be held for capture and local reverse. The theorem counts cuts between events. Recovering progress inside a lane requires a microstep address or a finer alphabet. An attempted contact and a distinct actuator failure cannot be reconstructed from a common blocked symbol. Refine those symbols and rerun the count if they are owed. The same formula generalizes to $c$ commands with the same legal event language and number of passing words, invertible advances and a common fixed entrance.

<!-- page -->

## D5 · Removing the fixed-point simplification

For more general finite history languages count prefixes arriving at each accessible current configuration, keeping only guards that can actually occur. If the additional address must identify the exact prefix, at least the largest such fiber is necessary. When incoming configurations are reconstructible from the outgoing one and the actual edge, sort each fiber by last edge then by predecessor rank. This supplies an exact online encoder. For fixed endpoint and edge the predecessor block has a known offset. Subtract it to undo. The [interval proof in 18](../18/OFFERS.md) applies directly, including to partial injective edges. If the occurrence itself was never captured, this argument gives no way to invent its code.

For example, start at input 1 and allow only the two simultaneous commands. After $k\ge1$ successful advances the live exponent satisfies $p_i=1+\epsilon_i p_{i-1}$ with $p_0=0$, $\epsilon_i=1$ for A and $-1$ for G. Reverse cumulative products of the last $k-1$ signs range bijectively over all sign strings. The first command is free to vary. Thus the exact number of command words at $A^p j1$ is
$$
        2\sum_{0\le r<k,\ k-2r\equiv p\pmod8}{k-1\choose r}.
$$
The accompanying numerical state at that depth is fixed. Multiply by $720^k$ if the actual order of each accepted roster is owed. At a fixed depth an ordinal inside the largest group is sharp given the endpoint. With no depth provided sum counts for all allowed cuts reaching that endpoint before maximizing. The [walk control](clock.py) checks the formula to depth 24.

For unrestricted successful repetition the history demand is impossible at finite capacity. Already at fixed commands and fixed input, $720^k$ distinct authorized orders can be required at the same point. Repeated identical deterministic rounds also need an unbounded lap distinction if the blank must be recognized on exact chronological reversal. This growth is a counting result. The smaller continuing prediction problem has the explicit finite solution in A4.

<!-- page -->

## D6 · Can everything be reset?

With a supplied actual reverse stream one can run the letter inverses and return the input, ranker, monitor and latch, leaving a separately charged durable result. With self-reported history, performing those inverse gates and clearing the history itself are different obligations. At the cut with 720 possible accepted orders and a fixed input, a closed permutation cannot take 720 orthogonal records to one identical blank with the same sole verdict. It needs at least 720 alternatives elsewhere, or an original controlled return port that preserves the distinctions. Sending the actual order back to its owner suffices for these 720 cases. The same argument uses $720^k$ after $k$ fixed good commands. An output stream carrying these orders is storage outside the receiver.

The recurrent numerical minimum $1300$ has a different use. During an active call freeze one such context and require its recovery, all six independent role letters and arbitrary bad padding. With the entire context retained, address prices for the three-command mixture at the tick cut are exactly $1300b$ times the C5 monitor price for a **specified current command**. The context separates the fibers and the padding proof applies inside each one. A Cartesian construction attains equality. If the current command must also be returned and is not held externally, multiply by its three independent alternatives. This concerns per-call decoding with an actual return path. Reusing the monitor across calls requires discharging its state. A many-to-one restart is outside reversible control.

For a fixed resident label set, even all future numerical responses reproduce only the stipulated behavior. An equal-valued moved bank, an unobserved extra writer or a silent action followed by its inverse can falsify occurrence claims while preserving that behavior. With no independent receipt such cases have identical continuation trees. More history space cannot correct a missing observation. Conversely a protected irreversible rejection is a legitimate policy with a different resource and disposal contract. Neither a tick nor a rank theorem supplies physical progress.
<!-- page -->

## D7 · Exact phase and history with retained signals

Demand **both** the original phase and the actual history of D3. The signals are privately available, the initial phase is not. Put $W=1+c(2T-R)$ and define
$$
 B_i=Ww^i\quad(0\le i<K),\qquad B_K=w^K,\qquad
 P_d=\max_{0\le s<d}\sum_{0\le i\le K,\ i\equiv s\bmod d} B_i .
$$

**Theorem 19.10.** Above the physical point the sharp extra capacity is $15P_2$. Above the physical and numerical pair it is $15P_8$. This holds for every $h\ge0$, $K\ge1$ in the three-command experiment. Multiply by $b$ for independent payload. These are integrated counts of history and phase. No additional parity register is necessary.

At depth $i$ of completed successes the total number of histories from each phase is $B_i$, including its possible open and failed endings. Their sum is $N$. Input 21 realizes the claimed maxima. Every command toggles its physical point, and the numerical query cycles through eight values. D5 supplies the online reversible coding given the signals. The entrance ordinal distinguishes starts with identical inputs.

For the upper bound, a physical endpoint fixes its clean entrance by A3 except for 3 and 48, together worth only five starts. Any entrance of mass at most 14 contributes at most $14N$. This is smaller than $15B_{K-1}$ since
$$
 N/B_{K-1}\le 1+1/(w-1)+w/W<15/14
$$
already at $h=0$. The ten entrances of mass 15 have physical and numerical periods $(2,8),(4,4),(8,8)$ with multiplicities 2, 2 and 6. Each fixes parity. Numerical period eight proves the pair bound directly in eight cases.

For period four, at depth two the endpoint splits in proportions $2/3,1/3$ between G and A outcomes. Later steps mix permutations so no atom grows. Thus if $K\ge3$, the contribution is at most $15(B_0+B_1)+10(N-B_0-B_1)<14N$, since $(B_0+B_1)/N\le(1+w)/w^2$. If $K\le2$ the three possible numerical ages are distinct. This proves both bounds. [The direct count](data/full.json) propagates integer path masses, including refusals, for 48 budgets.
