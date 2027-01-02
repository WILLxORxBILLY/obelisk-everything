# Can exchange select its own successor?

## What is already in the operation

Adopt the [native directed exchange](../emergent-observer/README.md) and interpret a positive comparison as permission to act in either direction. This interpretation is a dynamical assumption. A static comparison table alone permits no action as well. Here a contact is a pair of continuing positions, so a change of charge at a position does not rename the contact.

Let x act on y. Write u=B(x,t), v=B(y,t) for an outside position t. The target becomes x+y and its link to t becomes u XOR v.

| u | v | New link | Effect |
|---|---|---|---|
| 0 | 0 | 0 | Silent |
| 0 | 1 | 1 | Stays open |
| 1 | 0 | 1 | Opens |
| 1 | 1 | 0 | Closes |

No observer or decoder occurs in this update. The original contact remains positive. Repeating the same ordered exchange undoes it. Every newly opened contact touches the changed position. A disjoint next exchange was already legal beforehand. In particular the [disjoint cycles](Renewal.md) cannot be driven by a fresh opening alone.

The table entails no requirement to fire, no priority of new over old links, and no orientation of a new link. Choosing the legal inverse in the complete seed restores uniformity. By [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), the same uniform graph then permits distinct historical planes under relabeling, so unrestricted exchange does not enforce preservation.

## Every new link in the uniform seed has the wrong orientation for preservation

Start with every nonzero charge once, in a nondegenerate alternating binary space of even dimension d ≥ 4. Let a act on b giving c=a+b. Write P=span(a,b), Q=P perpendicular, m=|Q|. The four rows of the table correspond respectively to q, a+q, b+q, c+q. Exclude the zero charge and both initial participants. There are m−1 newly open, m closed and m−1 persistently open outside contacts at the target.

Take any newly open t=b+q with q nonzero in Q. Consider both directions.

* **c acts on t.** The holes are b,t and doubles c,a+q. The turn about t fixes the holes, interchanges the doubles and moves P.
* **t acts on c.** The hole is b and the double is a+q. Choose r in Q positive to q. The turn about b+r fixes b and a+q and sends c to a+r.

In each case apply this comparison symmetry to the history and match final carriers. The final matrices coincide while the historical planes in row coordinates differ, since the surviving labels still span. Directly by Obelisk.recovery_iff_constant_on_fibres, neither rule recovers the historical plane from that graph. This holds for every q under anonymous relabeling. An external observer given the history has a different input.

The useful first continuation c acting on a+q uses a **persistently open** link, as in [Recruitment](SessionRecruitment.md). Even this alone does not iterate. Use paired coordinates 1,2 and 4,8. Let 1 act on 2, then 3 on 5, then 6 on 7. Both handoffs use links positive before and after the preceding exchange. The final holes are 2,5,7 and the doubles 3,6,1 (the charge 1 was already present). The linear map with images 1,7,4,9 preserves the pairing and the final multiplicities but moves P. Directly by Obelisk.recovery_iff_constant_on_fibres, this stationary relay fails. The four participating positions in sequence are distinct.

## What a local opening trigger can do

Consider a separate experiment on **any finite simple graph**. Suppose an event on a link that changes from silent to positive can trigger the next contact there. Require exactly one opening at every step so no tie-breaking mechanism is needed. The trigger is an added response law. It senses a transition, unlike a test of present positivity. The count is a property of trajectories, not a required counter inside the process.

### Forward handoff cannot continue indefinitely

Suppose the old target becomes the next actor. Write successive contacts as v_i on v_{i+1}, with v_{i+1} to v_{i+2} the sole new link. After the first step the previous actor v_{i−1} is a common neighbor of the active pair. It was linked to both to create their new link and those incident edges survive its action. Hence each step closes at least one link. If the actor has degree D it opens one and closes D−2, so the number of edges changes by 3−D ≤ 0. An infinite run on a finite graph must eventually have D=3 at every step. In that tail every target has unchanged degree during its update, and therefore degree three immediately before its update since it is the next actor.

Here is why the tail is impossible. Choose a shortest recurrence v_h=v_j in a sufficiently late tail, so the preceding index is also in the tail. Formally choose the smallest gap occurring infinitely often and go beyond all shorter gaps. The gap is at least four. The next new neighbor cannot be either endpoint or the previous actor, already adjacent to the target.

After step h, the two links from v_h to v_{h−1} and v_{h+1} remain. Until step j−2 neither link can be changed since none of their endpoints is a target again before then, by minimality of the gap. Just before step j−2, v_j must also be adjacent to v_{j−2}, which is distinct from both neighbors by minimality. Step j−2 adds the new link to v_{j−1} without removing any of those three links at v_j. This gives degree at least four immediately before v_j becomes the target of step j−1, a contradiction. Thus any indefinitely moving forward relay needs some other resource, such as branching with selection or reuse of an already open link.

### Fixed target gives exactly a ring on the active component

Instead, let the newly reached outside position act back on the same target. Delete the target for analysis. The remaining graph H is static. The actors walk along edges of H. From the second firing onward the previous actor is still linked to the target. It is disconnected by the current firing. The next actor is the sole neighbor of the current actor in H whose target link was off. The walk never immediately backtracks.

If the current actor has degree k in H, the target degree changes by 2−k ≤ 0. In an infinite run it eventually stays constant, so every actor in the tail has degree two in H. A finite nonbacktracking walk through degree-two vertices must repeat and traverse a cycle. Each cycle vertex already has its two neighbors there, so the cycle is a whole component of H. The walk could not have entered from outside. On this component only the previous and current actors are linked to the target before each firing. Indeed the unique successor must be off before its predecessor fires, and extras would stay on until reached. After a full circuit every link has been set by the rule. Equivalently the unique-opening condition around the first circuit forces initially only the starting actor and its backward neighbor on. Other components cannot affect the walk.

Conversely take any cycle of length at least three with just those two consecutive links to the target. Firing the current actor closes the backward link and opens the forward link. This repeats forever under the trigger. The smallest case has four positions. It can be realized by three mutually positive charges A,B,C=A+B and a fourth position carrying another copy of C. Fire A on the extra C. The target becomes B, its C link opens, then C acts, then B, then A again. The active contact is distinguished by its recent opening. The static anonymous ring alone does not give that direction. This example has a persistent target and does not solve the uniform seed problem.

## Evidence

[Lean](Onset.lean) checks the bit identities, finite comparison symmetries, three-actor ring, drift arithmetic, degree contradiction and fibre implications. The general arguments about trajectories and symmetries are written proofs. [Checker](Onset.py) and [transition code](onset_search.py) exhaust all pointed simple graphs through six vertices in both directions and verify the uniform examples. [Results](onset.log) · [Lean version](onset-lean.log).
