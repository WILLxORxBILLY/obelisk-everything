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

A single priority almost never stops the process. What it does is shape the weights: it confines or tilts the growth toward the meanings that are other to the anchor, silent to it, or not it. The one way a priority can make a stop is to admit only items other to the anchor. Those items, compared with each other, produce only items silent to it.

So "a stop is a fact about a formulation" is true, but such a stop is narrow. In the formulations tested here, the usual effect of a priority is a different weight, not an end.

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

**So (my reading).** Two anchors make stops less rare (about 6% of these laws against 1 in 120 for one anchor), and they allow stops after more than one round. But the rule stays one line: a priority stops exactly when what it produces cannot lead back, through classes it admits, to where it started.

The one-anchor parity law is the simplest such case. Its admitted classes ("other to w") never contain a product. With several anchors, the readings against any combination of them add the same way, since B(w1 + w2, x) = B(w1, x) + B(w2, x). So admitting the class "odd against some combination of anchors" is the one-anchor parity law for that combined anchor.

**Limits:**
- The loop criterion is checked on these 2,045 laws, not proved in general.
- Laws here depend only on reading classes and admit positive pairs only.
- The start is one item per meaning.
