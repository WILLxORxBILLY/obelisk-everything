# A serial boundary from the first encounter onward

The batch in [Maintain](Maintain.md) can be bypassed. Use the repeated charge as the actor. No step in the following construction needs a simultaneous partner step, a trial exchange, a retained mark or a numerical counter. Every permitted ordering works. The rule is an added predicate on the current graph. Its evaluation and the occurrence of a contact are distinct assumptions.

## The invariant

Use the [same preparation](Boundary.md), a complete population of nonzero charges in a nondegenerate alternating binary space of dimension at least four. Let a act on b once, so b is missing, c=a+b occurs twice and B(a,b)=1. Put P=span(a,c) and Q=P perpendicular. Keep a and the two c carriers unchanged. For every nonzero q in Q keep q and c+q unchanged. Allow the remaining two carriers for q exactly these alternatives, in either order.

| Pair | Permitted single action by either c |
|---|---|
| a+q, b+q | Act on a+q to make b+q, b+q |
| b+q, b+q | Act on either copy to make a+q, b+q |

Both are positive exchanges because B(c,a)=B(c,b)=1. There is always a choice for every q. The seed already has the first alternative everywhere. Induction gives the invariant for every finite prefix of every run. The number of repeated profiles changes by one each time, so even the anonymous graph genuinely changes.

## Reading the rule without labels

A row is a vector of current comparisons. Include the zero row virtually for closure. The population spans the whole space since it retains a, c and all of Q. Thus equality of rows means equality of charges and row XOR represents charge addition. Comparisons between present rows are obtained from any carriers. No coordinates or matching of positions across steps are needed.

1. Among repeated rows find a row x whose silent rows are closed under XOR. This uniquely returns c. All labels silent to c survive. Every other repeated row is z=b+q. Both z and q are present and silent to z, yet their sum b is missing.
2. Among positive neighbors of c find a single row with absent c-shift. This uniquely returns a. Its shift b is missing. Every other single neighbor belongs to an intact pair and has its shift present. Consequently the graph determines P and Q at every step.
3. Permit either c carrier to act on a positive neighbor if that neighbor is repeated, or if it is single, distinct from a and silent to a. This implements exactly the table. Row XOR here can be tested by comparing bits at each port. There is no population sum.

Directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), the graph recovers the ordered rows (c,a) and hence the historical plane expressed in current row coordinates. Two histories with the same graph have identical closure and single-neighbor tests. Relabeling carries the recovered rows with it. Neither original carrier identities nor an absolute basis are claimed.

A more restrictive variant permits only the first table row whenever any such contact exists. Otherwise it permits the second. Every continuing run then fills all |Q|−1 pairs in exactly |Q|−1 steps from the seed and thereafter alternates between full and one short. This optional priority requires a graph-wide absence test. The unrestricted rule needs no fairness for safety but can revisit one pair indefinitely.

## Where coordination still enters

This is a transition relation on one current graph. Every legal next choice preserves the plane, so no scheduler has to pick a favorable ordering. Each contact reads the actual current state and commits as one event. There is no guarantee for stale decisions. For instance both b+q carriers in a doubled pair could independently decide to flip and jointly leave two a+q carriers. An implementation that reads graph predicates by physically changing the graph also needs its own proof.

A deterministic anonymous selector of a *particular* first directed edge cannot exist. At the seed, swapping the two c carriers and acting by all comparison symmetries of Q fixes only a in common. Each nonzero q can be moved by a turn about a positively paired element of Q. Both endpoints of a uniquely chosen edge would have to be fixed. This leaves no positive pair. An invariant set of possibilities is enough for the serial safety theorem. Actual event selection and liveness do not follow. Even a mandatory first exchange leaves the legal inverse as a counterexample to compulsory preservation.

**Actor-only obstruction.** Directly by Obelisk.recovery_iff_constant_on_fibres, the actor's comparison list and a marked positive port cannot recover this rule's decision. Swap the charges a+q and b+q at two ports of c. Its entire list remains unchanged, yet the marked port switches from permitted to forbidden. In fact any nonempty anonymous choice from the positive ports of a single actor observing only its own star permits all of them. This argument concerns that interface, not all possible local mechanisms.

**Why the wrong orientation matters.** If c acts on b+q at the seed, b and b+q are missing and c and a+q are doubled. The turn about b+q fixes both missing charges and swaps the doubled ones. It moves the old plane since it sends c to a+q while fixing b. Apply this turn to the history, then permute carriers to match the final charges. This gives identical comparison matrices with distinct historical planes in row coordinates. Directly by Obelisk.recovery_iff_constant_on_fibres the unrestricted histories fail recovery at that step. This also explains the danger of the stale double decision above.

## Every actor-only start has a bad branch

This strengthens the marked-port obstruction. Assume anonymous actors know their own entire binary comparison list, with no structure on the ports, no history, and no input from the target. Their only invariant is degree. If they permit any positive port they must permit every positive port at all centres of that degree. With N charges including zero the degree is N/2−B(x,b)+B(x,c). All three possible cases have a bad branch.

* At degree N/2 the actor a can undo the seed on one c carrier. The uniform population admits a turn about a+q moving P.
* At degree N/2−1 the actor c can perform the wrong orientation proved above.
* At degree N/2+1 take x=b+q acting on c. Now only b is missing and only a+q is doubled. Choose r in Q with B(r,q)=1. The turn about b+r fixes b and a+q but sends c to a+r, moving P.

In each case apply the displayed symmetry to the history and match final carriers. An anonymous actor-only rule admitting the first history also admits the transformed one. The final matrices agree while the historical planes differ. Directly by Obelisk.recovery_iff_constant_on_fibres, no such nonempty rule guarantees recovery even one step beyond the seed. This includes randomized choices if every possible outcome must be safe. It leaves open stronger interfaces such as joint endpoint observations.

## Checks

[Serial.lean](Serial.lean) checks the two-carrier invariant for arbitrary serial prefixes, uniqueness and recovery from the stated geometric hypotheses, and the general collision implication. The geometry and symmetry arguments are written above. [serial.py](serial.py) reconstructs the rows from comparisons, runs the graph decoder and checks every outgoing contact against the invariant for each subset of doubled pairs in one paired basis. Swapping carriers within pairs or changing paired basis merely relabels the test. The counts are representatives with q fixed, not counts of nonisomorphic graphs. [Enumeration](serial.log) and [Lean check](serial-lean.log).
