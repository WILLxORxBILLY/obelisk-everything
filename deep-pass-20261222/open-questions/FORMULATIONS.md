# What one priority can do (Dec 26)

Agent-written, 2026-12-26 (UTC). STATE.md says a priority or a stop belongs to a formulation. This note tests the simplest formulation: a law that still reads profiles only (decision 4) but may single out one item w, an anchor. Check: `../tools/anchored_laws_check.py` (log beside it), exact, at N = 4, 16 and 64.

## The test

- **The laws:** every law built from the leaves anchored at u, v and w, with `other` and `change`, as in `bare_law_check.py`. There are 64 at N = 4, and 128 at N = 16 and 64.
- **The run:** each law goes through the process under reading I, from one item per nonzero meaning, for six rounds. Every selected pair of distinct existing items is performed once and leaves a trace with profile T_u(v).

## What comes out

| N | Laws | Perform no positive comparison | Stop | Never stop |
|---:|---:|---:|---:|---:|
| 4 | 64 | 8 | 8 | 48 |
| 16 | 128 | 8 | 1 | 119 |
| 64 | 128 | 8 | 1 | 119 |

- **Decision 1 rules out the first column.**
- **Stopping is rare, and has one form.** Every law that stops performs, among positive pairs, exactly those where both items are other to the anchor (checked). Each stops after one round.
- **The reason is one line of algebra.** What such a pair produces, u + v, compares with w as B(w, u) + B(w, v) = 1 + 1 = 0. So everything it produces is silent to the anchor, and the law never selects it again. The priority uses itself up by parity.
- **Every other law meeting decision 1 never stops.** The anchor decides where the growth goes. At N = 64, the laws that never stop keep growing in:
  - all 63 nonzero meanings (60 laws);
  - the 62 other than w (42 laws);
  - the 32 that are other to w (12 laws);
  - 30 of the meanings silent to w (5 laws).

## So (my reading)

In the laws tested (one anchor, full start, six rounds), a single priority almost never stops the process. It shapes the weights instead, confining or tilting the growth toward the meanings that are other to the anchor, silent to it, or not it. A separate check found 117 of the 119 laws that never stop give non-uniform weights. The one way such a priority makes a stop is to admit, among positive pairs, only pairs of items other to the anchor. Those items, compared with each other, produce only items silent to it.

**This depends on how a selected silent pair is counted** (corrected after the fourth audit). The counts above let a selected silent pair leave a new item, the turned target T_u(v) = v, as on the other branch. If a silent pair produces nothing (the .obl word `produce` gives 0, as `ROOTS.md` says), then at N = 16, 8 of the 120 laws meeting decision 1 stop, all after one round, and 112 never stop (checked).

So "a stop is a fact about a formulation" is true. In the formulations tested here (one anchor, full start, six rounds), stops are narrow, and the usual effect of a priority is a different weight.

## Limits

- One anchor, six rounds, from one item per meaning; ranks 2, 4 and 6.
- The count of meanings is of those still gaining items in the sixth round, not their shares.
- Laws with two or more anchors are not tested.

## Two anchors (Dec 26)

Check: `../tools/two_anchor_check.py` (log beside it), exact, N = 16.

Under decision 4, a law with anchors w1 and w2 reads each item through its two comparisons with them: a reading class (B(w1, x), B(w2, x)), four classes in all. The laws tested admit positive pairs by their unordered pair of classes. There are 2^10 such laws for each case: anchors silent to each other, and anchors positive to each other.

| Anchors | No positive pair | Stop after 1 round | Stop after 2 rounds | Never stop |
|---|---:|---:|---:|---:|
| silent to each other | 2 | 38 | 24 | 960 |
| positive to each other | 1 | 19 | 12 | 992 |

**Two criteria, both checked on every law:**
- **Stops after one round, exactly when no class it produces is a class it admits.** A product's class is the sum of its parents' classes, because readings add: B(w, u + v) = B(w, u) + B(w, v).
- **Never stops, exactly when a loop can be reached.** Draw an arrow from each class p to p + c, for each admitted class pair {p, c}. The law never stops exactly when these arrows, followed from the classes it produces, reach a loop. Without a loop every chain of products ends, so the law stops; the longest chain here is two rounds.

**So (my reading).** Compared within the same kind of law (positive pairs admitted by class pair), two anchors make stops rarer, not more common: 1 of 7 laws stop with one anchor (14%), against 6.1% with two silent anchors and 3.0% with two positive anchors. (Corrected after the fourth audit: version 54 compared this with the one-anchor grammar laws and called stops less rare.) Two anchors do allow stops after more than one round. The rule stays one line: a priority never stops exactly when what it produces reaches a loop.

The one-anchor parity law is the simplest such case. Its admitted classes ("other to w") never contain a product. With several anchors, the readings against any combination of them add the same way, since B(w1 + w2, x) = B(w1, x) + B(w2, x). So admitting the class "odd against some combination of anchors" is the one-anchor parity law for that combined anchor.

**Limits:**
- The loop criterion is checked on these 2,045 laws, not proved in general.
- Laws here depend only on reading classes and admit positive pairs only.
- The start is one item per meaning.

## The loop theorem, proved (Dec 26)

Check: `../tools/loop_theorem_check.py` (log beside it).

**Setting.**
- A law L(u, v) that is a fixed function of the two profiles of the pair (decision 4). It may use any anchors, and may select silent pairs too. (Added after the fourth audit: decision 4 also allows laws that read item counts, and those are outside this theorem.)
- The run is under reading I, from one item for every nonzero meaning.
- Each round performs every selected ordered pair of distinct existing items not yet performed, and leaves a trace with profile T_u(v).

**Arrows.** For profiles x and y, draw x → T_x(y) if L(x, y), and x → T_y(x) if L(y, x). These are the products that a new item at x can make with an item at y.

**Theorem.** The process never stops exactly when the arrows, followed from the first round's products, reach a loop. Otherwise it stops by round 1 + (the longest arrow path from a first-round product).

**Proof.**
- **If a loop is reachable, the process never stops.** Every nonzero profile has an item from the start. So a new item at x pairs, in the next round, with the start item at every partner profile y. That pair was never performed, because the item is new. So it leaves a new item one arrow further on. Follow the path from a first-round product to the loop and round it for ever: some new item appears in every round.
- **If no loop is reachable, the process stops.** Take any item made in round r ≥ 2. Its pair was not performed in round r − 1, so one of its parents is new in round r − 1: every older pair was already performed. Its profile is therefore one arrow from that parent's profile. By induction, every item made in round r sits at the end of an arrow path of r − 1 steps from a first-round product. With no reachable loop, such paths have a greatest length, so no items appear after round 1 + that length.

**Checked:** on all 127 one-anchor laws (silent pairs included) and all 2,045 two-anchor class laws at N = 16. For each, "never stops" matches "loop reachable", and the stopping round is within the bound.

**What it says (my reading).** Under decision 4 and reading I, whether a formulation ever ends is a question about one finite graph: from what it first produces, can it come back? The class-level rule in the previous section is a version of that graph through the anchors' reading classes; it is checked on those laws, not derived from the theorem. The one-anchor parity stop is the case where the first products have no arrows at all.

**Limits.** The full start is used in the first half of the proof (every partner profile has an item). From other starts the same argument needs the partner items to exist, which the start's positive closure decides.

## The loop theorem from any start (Dec 26)

Check: `../tools/loop_theorem_any_start_check.py` (log beside it).

**Statement.** Take a law that reads profiles only, and a start with one item per meaning in a set S₀. Let S\* be the closure of S₀ under the law: keep adding the traces T_u(v) of selected pairs of different meanings until nothing new comes. Draw the arrows x → T_x(y) and x → T_y(x), as before, but only with y in S\*. Then:
- the process never stops exactly when these arrows, followed from the first round's products, reach a loop;
- otherwise it stops by round 1 + the longest arrow path.

The full-start theorem is the case S₀ = every nonzero meaning.

**Proof.**
- **No loop gives a stop.** After round 1, every new item comes from a pair that holds an item new since the round before, because a pair of two older items was already performed when both existed. So each round's new items are arrow-successors of the previous round's new items, with y somewhere in S\*. A new item at round r ends an arrow path of r − 1 steps from a first product. If no loop is reachable, those paths are bounded, so the process stops by round 1 + the longest path.
- **A loop gives no stop.** Every item stays, and every meaning in S\* comes to exist. So a new item of meaning x on a reachable loop is in time paired with the y that sends it to the next meaning on the loop. That gives a new item there, and the chain goes round forever.

**Checked.** 10,780 law-and-start pairs: the 127 one-anchor laws (silent pairs included) from 16 starts, and the 2,045 two-anchor class laws from 6 starts. The starts include F2's minimal pair, a symplectic basis, a generic basis and 12 random subsets. The theorem holds on all of them. All 1,143 that stop do so exactly at round 1 + the longest arrow path.

**So.** For any present-state law, whether it ever stops is a property of one finite graph on the meanings reachable from the start, and so is when it stops. The start enters only through S\*, which meanings it can reach.
