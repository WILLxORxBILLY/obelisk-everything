# When one expression changes

**No particular peer must change.** Even a positively coupled peer computed from the changing input can stay fixed. Yet every unchanged peer has a fusion with the changed expression that must change.

[Smallest native countermodel](native/Plane.obl) · [Lean](Response.lean) · [Cost search](search.py) · [Source ledger](evidence/sources.tsv)

Continue from [3421ea64](../promotion-question/Proof.md). On the four-grade plane, compute y(x) = other(turn(a,x),x). At both b and a+b this returns a. Now turn b by y(b). The result is a+b. The computed peer a stays fixed. Its positive comparison with the input stays positive. Their sum changes from a+b to b. Retaining the old b as a probe yields a changed bit.

Allow arbitrary joint configurations, including ones with dependencies. If their pairwise comparisons agree, every scalar comparison program on those inputs agrees. If one comparison flips, a common grade program can realize any prescribed pair of outputs in the respective spans. Two turns and free XOR always suffice for a single pair. The choice of program uses the two specified configurations. This gives no automatic occurrence or notification.

[Written proof](Proof.md) · [Paper and four plates](plates/Proof.pdf) · [Interactive lab](index.html) · [Replay and coverage](Replay.md) · [Cross-session handoff](HANDOFF.md)

![A dependent peer and a changed fusion](plates/1.svg)

## Three different implications

| What is kept fixed | What is forced |
|---|---|
| Any peer y when x changes by d | Its fusion with x moves by d. The comparison flips exactly if B(d,y) is positive. |
| One common list of n named inputs, used to form all binary sums | At least half the masks change value if any input changes. One changed mutual comparison forces at least three quarters of the masks to change comparison profile. |
| Old grade equality under every F7 and F18 definition on a spanning list | Only a common isometry or total erasure is possible. A nontrivial isometry moves at least half the grades. Equality identifies a single turn. |
| Every pair of allowed joint possibilities | A peer that changes whenever x differs must individually determine x. On a restricted transition graph the exact condition is weaker. |

The same marked grade can have several definitions. Preserving a value, preserving the list of comparison answers and preserving every equality between old definitions are different requirements.

![All eight masks with one fixed probe](plates/2.svg)

## How much control follows from one changed comparison?

One observed difference can make every old grade compatible with every later grade in the respective spans when one chooses the defining program for the two cases. With XOR and sharing free, one output pair costs at most two turns. Section 6 gives the exact shared price for arbitrarily many output pairs, including dependent inputs. The rank-eight program uses six turns for five outputs. Its first independent turn must leave the requested five-dimensional space, proving that five cannot suffice.

![Exact response costs](plates/3.svg)

For a bank of N labels initially representing every grade once, moving m labels with m at most N/2 forces at least m(N/2−m) unordered comparisons to flip. A selected subset of a turn attains every budget if collisions are allowed. Paired selections preserve distinctness at every even budget. The axis and selected slots are supplied.

![Sharp tradeoff](plates/4.svg)
