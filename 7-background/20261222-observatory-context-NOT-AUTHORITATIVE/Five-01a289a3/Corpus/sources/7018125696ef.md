# Branching, unique continuation and collective exchange

All three questions below use the same action. An actor x on a positive target y changes y to x+y, toggling its links to the other neighbors of x. Static charge and otherness do not require an action. Even granting the operation, a single isolated positive pair can repeat the same exchange forever without opening a link. Thus there is no general duty to branch.

## When branching is compulsory

Adopt the forward handoff of [Onset](Onset.md). A step i→j must be followed by j→k on a newly opened link. In the graph **before** the step the choices are exactly k distinct from i,j with i linked to k and j silent to k. A fork is two or more such choices. It need not mean that both occur.

Every infinite forward handoff on a finite population forks infinitely often. Otherwise, after the last fork there would be exactly one opening forever, contradicting the [unique-opening theorem](Onset.md#forward-handoff-cannot-continue-indefinitely). In brief, the previous actor supplies a common neighbor that closes, so the edge count eventually stabilizes and every actor must have degree three. A shortest late return then forces the returning position to have four neighbors, a contradiction. The hypothesis matters. Fixed-target circulation does not have this property.

### Eight positions are enough and necessary in this graph model

Use positions 0 through 7. Row i is the integer with bit j set for a link to j. The prepared rows are

    102 121 193 130 34 211 167 108

Start with 0 on 1. Any such simple graph is realizable by binary alternating comparisons. For instance, in paired coordinates e_i,f_i use e_i plus the sum of f_j for earlier neighbors j. This preparation is separate from a complete charge population.

| Active exchange | Next target on the infinite continuation | Other target | Maximum exchanges on that other branch |
|---|---|---|---:|
| 0→1 | 2 | — | — |
| 1→2 | 3 | 4 | 8 |
| 2→3 | 6 | 4 | 4 |
| 3→6 | 4 | — | — |
| 6→4 | 0 | 7 | 10 |
| 4→0 | 2 | 7 | 1 |

Lengths count the alternative exchange itself. The six steps repeat after renaming positions by 0,2,5,3,1,4,7,6 respectively. The pointed graph returns after 24 steps, with 16 forks. [Lean](Branch.lean) checks the exact return, distinct states, every successor and the finite trees of all rejected choices. Inductively the infinite continuation is unique. [Enumeration](branch_check.py) finds no directed cycle for 2 through 7 positions. Every start can be relabeled to 0→1, sorting outsiders by their two endpoint bits and enumerating all remaining edges. A depth-first search checks every reachable state, including unsorted successors. The lower bound is computational. [Results](branch.log).

Equivalently remove dead ends repeatedly, retaining states with at least one surviving successor. For this example [the exploratory quotient](viability.py) has 39 reachable pointed graphs up to renaming. Six survive after ten deletion rounds. The direct certificate does not depend on quotienting. At a fork, the other choice may still last ten exchanges. Requiring arbitrarily long continuation specifies a path mathematically. No local force enforcing that requirement has been derived.

### What a fork can know

After 6→4 the two possibilities are 4→0 and 4→7. Give positions 6,4,0,7 all their current aligned rows with everyone outside anonymous. Exchanging 0 with 7 and 1 with 2 preserves those four rows. It exchanges the candidates, one of which can continue indefinitely and the other for only ten exchanges. The previous step is invertible and adds no separation if only these same rows are supplied.

Directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), no relabeling-invariant decoder of this pooled observation recovers survival. At least two supplementary values are required. In row order (previous actor, current actor, candidate, rival), take the unique outside positions with columns 0110 and 1000. Read their mutual comparison. With candidate 0 this is B(1,3)=0. With candidate 7 it is B(2,3)=1. Thus one additional comparison is necessary and sufficient at this fork by the same theorem. This presumes access to the indicated pair. It is a local minimum for that decision, with no assertion that every fork has this form.

## Can all branches act together?

In the uniform preparation, a acts on b producing c=a+b. Write P=span(a,b), Q=P perpendicular. The new contacts are exactly c to b+q for nonzero q in Q. Consider all forward responses, once each, by the changed carrier of c.

**First set of responses.** They commute and remain legal. Each changes only its own target, never the common actor, and every target remains positive to c. In any order each b+q becomes a+q. Since the seed lacked b, the final holes are exactly b+Q. All differences of holes give Q, and its perpendicular gives P. The surviving labels span since they exceed half the ambient space. Missing profiles can be reconstructed from present rows as in [Renewal](Renewal.md). Directly by Obelisk.recovery_iff_constant_on_fibres, the completed graph determines the original plane. In contrast [each single first response](Onset.md#every-new-link-in-the-uniform-seed-has-the-wrong-orientation-for-preservation) admits indistinguishable graphs with different historical planes by that same criterion. Thus the completed batch repairs recovery at the observation boundary. It does not meet continuous serial recovery. The rule to perform each response once is an extra assumption.

**Second set of responses.** Compare before and after the entire first set, ignoring transient openings. Choose q,r in Q with B(q,r)=1. Two changed actors have charges x=a+q and y=a+q+r. The untouched target t=a+r was silent to both old charges b+q and b+q+r. Now B(x,t)=B(y,t)=B(x,y)=1. Either actor may go first. If x acts, then B(y,t+x)=0. The reverse order also disables the other response. The two outputs are q+r and q. Hence the full set is not executable once each in arbitrary order. An atomic sum or a priority rule adds dynamics. Moreover after the first batch, each a+q has two interchangeable carriers, so the final graph alone need not indicate which changed.

[Checker](branch_check.py) tests both batch statements over all directed seeds at 15 and 63 participants. The unbounded arguments above are written proofs. [Lean log](branch-lean.log) · [Graph transition](branch_search.py).
