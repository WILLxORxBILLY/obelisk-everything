# Shared movement with a return constraint

[Open walks](WALK.md) · [Join code](home.cpp) · [Search counts](evidence/home.log) · [Repair](closed_repair.sh)

Require the **set** of ten reader grades to be the original set at the end. This permits relabeling and correcting a known sign. The nonadaptive route can be reused on the next state with classical tracking of the current channels. Returning each signed reader to its exact slot is a stronger condition.

| Turns returning to the starting set | Minimum readings |
|---:|---:|
| 0–11 | Impossible |
| 12 | 40 |
| 13 | 40 |
| 14 | 39 |
| 15 | 38 |

Here the numbers from 12 onward are optima under a turn budget. The three nondominated points are (12,40), (14,39), (15,38). The middle point can be useful with hard budgets, but cannot win under positive linear prices. To beat 12 turns it would require r ≥ 2t, and to beat 15 turns it would require r ≤ t. The threshold between the other two remains 3t = 2r.

## Proof by matching two histories

Split any n-step closed walk after floor(n/2). Traverse the second part backwards from the initial set. Grade turns are involutions. Therefore this is precisely a pair of walks from the original chart reaching the same intermediate chart, with no requirement that they have collected the same information. Sign changes are tracked separately and do not affect the equality of records in this contract.

Within each half keep one path per endpoint and set of exposed grades. This preserves the possible unions exactly. In even length also remove the duplicate from exchanging the halves. A pair passes the force test when their unhit difference sets are disjoint. For lengths up to 14 solve the exact minimum repair on every passing union. For 15 and 16, additionally test containment of at least one 38-panel by the previous structure theorem. The counts concern representatives and cannot be read as the number of physical histories. In the log the last column, the number passing the panel filter, is populated only for lengths ≥ 15.

No stationary edge is needed to visit new grades. Any shorter route may be reduced to a non-stationary one. Eight turns are already ruled out for open walks. A closed nine-turn solution would extend to eleven by a move and its reverse, contradicted by the join. The exact searches for ten and eleven return no solutions. At 12, 13 and 14 the respective numbers of successful joined representatives are 254, 28 and 43,532. Their minimum reading counts are certified by the [12](evidence/return12.log), [13](evidence/return13.log) and [14](evidence/return14.log) records. At 15, [152 representatives](evidence/tour15) admit a 38-panel, with [a concrete witness](evidence/return15.log). The earlier unconditional reading lower bound closes the proof.
