# Does otherness force irreducible participation?

[Try the deletions](index.html) · [Lean proofs](Participation.lean) · [Verification](check.log) · [Obelisk recovery trials](recovery.json)

**No universal encounter follows from otherness.** The relation already forbids a particular identification. The five-turn model goes further. Every use of the register partner has a local consequence for at least one of two otherwise indistinguishable histories. A single additional control bit can keep all those consequences out of the visible answer forever. Removing that bit produces a sharp recovery theorem under specified dynamics.

## What follows without any dynamics

Use the [relational starting point](../../otherness/OTHERNESS.md) with $D(x,x)=0$ and $D(x,y)=D(y,x)=1$. The probe $x$ itself separates $x$ and $y$. Any encoding $m$ from which we can recover comparisons with that probe must satisfy $m(x)\ne m(y)$. Otherwise the same input to the reader must give both zero and one. [Lean proof](Participation.lean#L13)

There is no external third witness in this argument. It applies to a positive pair. For two unequal comparison profiles the separating probe exists by what it means to be different profiles. These statements use no order of operations. They supply no requirement to select that probe on a particular trajectory.

## An interaction can matter even when its net effect cancels

Keep the [previous encounter model](../encounter/README.md). A charge has coordinates $(a,b,c,f,g,t)$ on axes A, B, C, D, d, e. The first four axes pair to one off the diagonal. The last two pair to one with one another and are orthogonal to the first four. Self-pairings are zero. A turn $T_q(x)=x+B(x,q)q$ uses one of A, B, C, $K=D+d$, e. Arithmetic is binary. A present reading is $p=f$. The original answer $H=f+g$ is preserved by all five turns.

At any two states with equal $p$ and different $H$, the register comparison $B(x,e)=g$ must differ. Hence **exactly one of the two charges changes under e**. Direct access to that comparison as a visible answer is not assumed. [Branch proof](Participation.lean#L22)

For histories initially separated by d, until the first visible difference the discrepancy is d or d+e. A, B and C leave it fixed, e toggles it, and K detects d+e. In any interval finishing at K before which the histories have remained visibly identical, an even number of e turns keeps them identical. These e turns commute with A, B and C and cancel in pairs. Yet removing just one e reverses the parity and exposes the difference at that K. [Proof for any position in such an interval](Participation.lean#L47)

Deletion here holds the remaining instructions fixed. It tests the contribution of the selected occurrence. Removing the entire set of e turns tests a different claim. The distinction between these interventions corrects the inference that net cancellation makes each operation dispensable.

## A closed counterexample with one bit

Give the controller the four present coordinates and one bit $s$ initially zero. It never reads the stored trace. It chooses the next turn from the current present charge and $s$, and toggles $s$ on each e instruction, including when the charge stays still. Use the following rule on the visited inputs and A elsewhere. Juxtaposition means binary sum.

| Present | A | AB | B | BC | BC | C | C | CD | D | D | AD | AD |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Bit | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 0 |
| Turn | B | A | C | e | B | e | K | C | e | A | e | K |

Start once at A and once at A+d. These are actual endpoints of the [two recording histories](../persistence/Four.lean#L19). Both follow the same table. They read 000000011111 per period, return exactly to their respective starts after twelve turns, and have opposite old answers forever. All five axes change each charge at least once per period. The fourth and sixth turns change the second history. The ninth and eleventh change the first. This controller needs no external clock. [Selector](Participation.lean#L77) · [Period and activity](Participation.lean#L100) · [All times](Participation.lean#L120)

The control bit can itself be represented in another orthogonal comparison plane. For axes $u,v$ pairing to one, represent $s$ by $v+su$. A turn about $u$ toggles it, and comparison with $v$ reads it. This representation still requires the stated control rule.

If every individual charge step must be positive, allow the selector to inspect the entire charge and the bit. From A repeat BACBKCeAeK and from A+d repeat BAeeKBCCAK. Both paths read 0000011111 per period. The [checker](study.py) verifies that every step changes the charge. Give each first visit to a charge in a period bit zero and each second visit bit one. The joint states are distinct before return, so their successors and the next bit define one deterministic table. This second example permits different instructions on the two paths.

## What changes when the charge is the entire control state?

Now impose a fixed deterministic selector $q(x)$ on the six-bit charge alone. One step is $x\mapsto T_{q(x)}x$. Require e and K both to recur indefinitely along the trajectories in question. There is no extra clock, previous instruction, random choice or input. The selector may use all six coordinates. These are additional dynamical assumptions. Recurrence is not inferred from otherness.

A silent turn repeats the entire state and would trap it forever. Thus every selected turn must change the charge. In particular, identical instructions at e on visibly equal histories of opposite old bit would trap one of them. [Lean proof](Participation.lean#L34) The next result allows even different instructions.

**The visible record contains four consecutive ones if and only if the old answer is zero.** Here is a direct proof of eventual detection.

1. Every trajectory eventually enters a simple cycle because the charge is finite and the selector deterministic. On the entire trajectory, immediate reversal would trap the charge in a two-cycle using one axis, excluding recurrence of both e and K. Only K changes $p$. Consider consecutive ones between K turns.
2. While $p=1$, A can flip $a$ exactly when $b=c$. The two other rules follow by permuting coordinates. On the three coordinates $(a,b,c)$ these edges form two stars, centered at 000 and 111. Each leaf has just one neighbor. A path using only these edges without immediate reversal has at most two steps.
3. If $H=1$, then $g=0$ throughout a run of ones. The e turn is silent and impossible there. The stars therefore bound every run of ones by three readings, including any initial partial run.
4. If $H=0$, then e can act only at $p=1$. Choose a complete run of ones containing an e on the eventual cycle. The first and last triples of this run must be leaves. Indeed, a K at a center would have a neighboring state with $p=g=0$ and a center triple. All A, B, C and e turns there are silent, so the cycle would immediately reverse K.
5. A run with at most three readings has at most two internal turns. Two e turns would reverse immediately. One e and one star edge cannot connect leaves. One e alone toggles $t$ and leaves the triple fixed, reversing whether K is enabled, since $B(x,K)=a+b+c+t$. K was enabled upon entry and must be enabled on exit. Thus this run necessarily contains four consecutive ones.

**The sharp uniform bound is 13 readings including the starting reading.** This finite strengthening was checked by exhaustive search. A deterministic trajectory is specified by its path to the first repeated state. The successor of that repeated state has already been chosen. Conversely each such path with a returning cycle defines a selector on its visited states. The search follows every positive turn until first repetition and accepts exactly cycles containing e and K. No cap on time or prior choice of period is needed.

| Exact count | Old answer 0 | Old answer 1 |
|---|---:|---:|
| Directed cycles up to rotation | 120 | 1,068 |
| Accepted paths from all 64 starts | 3,060 | 70,308 |
| Accepted paths from the 31 recording endpoints | 1,530 | 35,154 |

For every accepted path the four-ones test works within 13 readings. The following two paths attain the lower bound. Parentheses indicate indefinite repetition.

| Start | Schedule | First 12 readings | Thirteenth |
|---|---|---|---|
| A+B+C | K(AeKBACBKCBeB) | 011100000111 | 1 |
| A+d | (KABKAeACKABKAeAC) | 011100000111 | 0 |

Their visited states are disjoint because $H$ differs. A single selector can therefore implement both. The 13-reading bound concerns all possible starts. Restricting to pairs that have the same present charge and differ by d gives at most 11 equal initial readings. The twelfth must separate them. The recovery test assumes access to the visible sequence, with no supplied instructions.

With recurrence and deterministic selection held fixed, one additional bit is necessary and sufficient to permit permanent ambiguity. That is a cost of hiding the past in this model. Otherness supplies neither the recurrence law nor the restriction on control memory. The experiment establishes no criterion for subjective experience.

## Reproduction

Run **bash check.sh /Users/will/Developer/obelisk-v6** here with the built sibling checkout and Obelisk Local. The [log](check.log) records the checkout and Lean axiom reports. [Participation.lean](Participation.lean) checks the comparison, local intervention, stalling and common-instruction counterexample. The star argument is a written proof. [study.py](study.py) establishes the finite bounds computationally and submits distinct record and target pairs to the Obelisk recovery tool. [Requests and replies](recovery.json) include the two counterexamples. Run **node test.cjs** with Playwright and Chrome for the [browser checks](browser.log).
