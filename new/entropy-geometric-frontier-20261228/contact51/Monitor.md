# A reversible veto on five original actors

The exclusion deadlock admits a native remedy with **no end marker, reset command or choice among the permitted next calls**. It requires committed events to reach a state and the state to gate a proposal.

## Sharp size for a stream of committed classes

Take one length-$l$ cycle in [the wiring theorem](Schedule.md). Enforce ordinary dependencies and pair exclusions. Supply X for each committed $x_i$ and U for each committed $u_i$ on this cycle. Other events are invisible. Query the additional guard on locally available X proposals. Each type acts by a fixed permutation. Require every viable alternative to remain available. Then the minimum is **$2l$ states**.

Write a,b for committed X,U counts. A proposed X requires $0\le a<l$, $0\le b\le l$. Veto exactly at $(l-1,0)$. The residue
$$
                 j=a-b \pmod{2l}
$$
does this with a single test $j=l-1$, since $-l\le a-b\le l-1$. X increments, U decrements. Both counts are l at completion. The monitor returns exactly even if the next block begins immediately. A zero balance alone does not certify that a whole block occurred.

Every $X^a U^b$ in that rectangle has a realization with a final locally legal X proposal. Do the a distinct X calls, leaving one particular x missing. Starting at its successor, consume y,z through u around the cycle, finishing v,w in each visited block with x already present, stopping after b such u calls. No y remains live. The missing x is locally available. [Twelve concrete prefixes](monitor.json) test gate 24.

Let $s_a$ be the state after $X^a$. These l states are distinct by continuing to the veto of the longer prefix. Put $v=s_{l-1}$. None of $U^{-j}v$ for $1\le j\le l$ can be any $s_a$, since b positive must permit. Those l extra states are pairwise distinct too. A repetition implies a return to v in at most l U events. This proves necessity, even allowing arbitrary deterministic X updates. [Formal proof](lean/Monitor.lean). Distinguish the four-state irreversible cost with a terminal absorbing state. Extra gate identities, access to the cut or permission to reject viable orders change the problem.

## Realization in the original comparison chart

Use the [eight ports](../present50/Carry.md) in low-bit order with B rows $22,41,73,134,97,146,148,104$. Let $T_i z=z+B(p_i,z)p_i$ be the total turn. Prepare grade 46 by three hits with actor **grades** 2,4,32 from 8 through 10 and 14. Its support needs four independent initial bits, hence at least three combining gates by the input count of a connected binary DAG. For X apply the five turns in **port index** order $0,1,2,5,7$. For U reverse that order. The action on the charged orbit is
$$
 46\to138\to11\to140\to173\to8\to46.
$$
Comparison against $p_3$ gives $0,0,1,0,0,0$ in this order. Thus one comparison suffices. It is necessary if this action has no other output. Per completed cycle this takes 30 total turns, plus one comparison per X proposal tested, potentially many on retries. Only existing `produce`, `compare` and `turn` are needed on the monitor grade, additional to the signed stock.

**Optimal fixed word.** Suppose an n-cycle of grades is advanced by one fixed word G of turns with one fixed comparison firing at just one phase. Pairing a linear relation between the n grades with that comparison after each power of G singles out each coefficient. The grades are independent. The image of $G-I$ on their span has dimension $n-1$, since adjacent differences span the even subspace in that basis. Each turn changes by a multiple of one actor. Thus at least $n-1$ turns per fixed word and at least n ambient linear dimensions are necessary. Our $n=6$ realizes the word bound on the historical eight ports. This lower bound concerns a single linear veto on the cyclic implementation.

The bound is attained abstractly for every even n if a larger register is supplied. On n independent vectors take $B=I+\mathbf1\mathbf1^\top$ over the binary field and give each basis vector charge one. This alternating pairing is nonsingular for even n. Adjacent sums are charged products and turning by one swaps the two coefficients. A chain of $n-1$ swaps cycles the basis vectors. Comparing with the sum of all basis vectors except the requested one singles out that one. This uses arbitrary profile formation by otherness and comparison against that profile. It does not grant extra ports to the original apparatus.

## What has to survive

The six boundary states are insufficient as a declared domain for individual turns. [Native closure](Interior.obl) needs all 20 reached grades under these five actors. Inside the word the veto alone fails reuse. Keep the grade through the update and test only at the boundary. Intermediate control and exclusion of interleaved writes are additional obligations. [Orbit.obl](Orbit.obl) checks the cyclic wrap by all eight separating coordinates. [Independent replay](monitor.py) checks inverse, charge, rank and prefix witnesses. [The census](schedule.py) checks the veto on every locally permitted step out of every viable cut.

A missed X in the prefix 12,24 permits the fatal 0. Counting attempted X can veto an innocent proposal after retries. Executing the same turns on the intended program alone tracks that program even with a switched donor. Nothing in the permutation attaches the two systems. The period six here comes from the three conflicts and the price of reversibility, independently of the six historical K directions.
