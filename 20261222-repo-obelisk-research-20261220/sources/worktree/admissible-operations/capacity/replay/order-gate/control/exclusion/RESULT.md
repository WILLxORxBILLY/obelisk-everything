# Can an exchange tell it is excluded?

[Interactive three-case replay](gate.html) · [Lean source](Probe.lean) · [Kernel log](check.log) · [Native trace](gate.json) · [Census](counts.json)

An exchange can be excluded without its participants being able to tell. An outsider can expose the difference through an ordinary reversible exchange. In two specified preparations a fixed six-attempt sequence even acts on that difference with no intermediate readout. A third preparation defeats it. Exclusion alone cannot select a unique resolving move.

## Domain and target

Use the [previous cancellation model](../cancellation/RESULT.md). The original eight charges are independent binary basis vectors at slots 0 through 7. The alternating bilinear comparison B has rows 102,121,193,130,34,211,167,108. A positive pair permits a → b, adding a to b by XOR and leaving all other positions fixed. An attempted move at a silent contact is taken to do nothing only in the fixed-script experiments.

A complete arrangement is an undirected perfect matching of positive contacts in the specified active set. Pair membership is independent of orientation. A positive pair is excluded when it belongs to no such arrangement. A resolving move here means an exchange taking a nonempty family of arrangements to zero. In the earlier six-slot problem this is the even case of reduction to zero or one. We also report the odd case separately. A graph already having zero matchings makes exclusion vacuous.

These definitions grant the binary exchange model and a specified set of participants. The primitive names alone imply neither those choices nor a requirement to act. Results on six slots after setting two aside are distinguished from results on all eight.

## The passive obstruction on all eight

Start from the original preparation and do 1 → 3, 2 → 6 to obtain A. B is A followed by 2 → 0. C is A followed by 2 → 7. For the tested contact 3–5 the complete passive record in **all three** preparations is

| Slot | Charge mask | Comparison row against all eight |
|---|---:|---:|
| 3 | 10 | 243 |
| 5 | 32 | 219 |

The records agree even with fixed labels. Outsider charge masks are not included in this observation. Any further exchange confined to the participants gives the same permission and comparison transcript in all three cases. The two bits against each outsider evolve by adding one row to the other. For the acted columns themselves self-comparison remains zero and the mutual link stays positive. Induct on any common sequence, including adaptive choices based only on this record.

| State | Complete arrangements | Is 3–5 excluded? | Remaining after 3 → 5 | 3–6 after probing 0 → 3 |
|---|---:|---|---:|---:|
| A | 14 | yes | 0 | 1 |
| B | 20 | no | 2 | 0 |
| C | 20 | no | 2 | 1 |

By [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), on A and B the passive record fails and any refinement succeeds exactly if it separates them. One bit attains the bound. Attempt 0 → 3, read 3–6, then repeat 0 → 3 to restore everything. The observed bit is the original exclusion verdict on A and B. See Exclusion.fullBlind, fullMinimum, fullProbe and fullAttains. A and C still collide under that bit. Their four charges at 0,3,5,6 are identical, so no exchange word confined to those four and observing only their mutual comparisons separates them. The extra bit B(0,7) distinguishes A from C, and the two bits B(0,6), B(0,7) jointly separate A from B,C by accepting exactly 00. This statement does not claim two bits are optimal on the triple.

For the original six active slots 0,2,4,5,6,7 there is a separate witness. Perform 5 → 4, 2 → 6. The only excluded pair is 4–5 and 4 → 5 removes all six matchings. Now insert 2 → 0 just before the test. Both rows and both charges at 4,5 still agree. Eight matchings exist, 4–5 is included, and 4 → 5 leaves two. The same recovery theorem gives the exact one-bit repair on this pair of inputs. Read 4–6 after 0 → 4 and undo the probe. See Exclusion.collision, minimum, actualProbe, attaining and decisive.

## Conditional execution with no intermediate decision

Let a,b,x,y be distinct. Suppose ab, xa, xb and yb are positive. Write h = B(x,y). Run the six guarded attempts in this prescribed order.

    y → x     x → b     y → x     x → a     a → b     x → a

The first three temporarily replace x by x + h y. The intermediate link to b is 1 + h. Thus b receives x only for h = 0, and x returns. The next three temporarily add x to a. The middle permission is 1 + 1 + (1 + h) = 1 + h. Hence b receives a + x exactly when it has already received x, cancelling the temporary contribution. The last action restores a. The net operation is a → b if xy was silent, identity otherwise. No stored comparison bit or intermediate branch instruction is needed. The contact logic is checked in Exclusion.switch.

Set (a,b,x,y) = (3,5,0,6). These four positive premises hold in A,B,C. The fixed sequence performs exactly the desired state changes on A and B. Exclusion.controlled checks the entire final frame. [The independent search](native.py) established minimality among fixed sequences of directed attempts on the original eight labeled positions, no auxiliary storage and these two prescribed input-output pairs. Each attempt is an involution. The simultaneous state balls to depth three from the inputs and depth two from the targets have sizes 17,961 and 977, and are disjoint. A word of at most five would give an intersection. The displayed six attain the cost. These are execution lengths, separate from decoder costs.

C is a reachable false positive. The script still executes 3 → 5. It implements a test of one outside contact. The identification of that test with exclusion was specific to A and B. The positions, four initial positive links, order and fixed attempts are supplied. This is no derivation of an autonomous scheduler.

## What exact recognition requires

Removing the tested positive pair leaves a smaller graph H. The pair is excluded exactly when H lacks a perfect matching. With six active slots this says that among the four outsiders no two positive contacts are disjoint. Their edges are all incident to one vertex or contained in a triangle, including sparse and empty cases. To prove the classification, take two intersecting edges uv,uw. Any edge avoiding u must be vw. Once that triangle is present no further vertex can be linked without creating a disjoint pair. This is a static structural certificate with no search over futures. Even parity by itself cannot distinguish zero matchings from two.

For an arbitrary binary alternating graph on 2m slots, m ≥ 3, suppose at least one complete arrangement exists. Give the tested pair both incident rows against the entire population. Permit queries of individual outsider rows, or recover those rows by the reversible probe below. There are two different exact information costs.

* Fixed raw comparisons among outsiders require all (2m−2 choose 2) entries. For any omitted link place disjoint pairs on all remaining outsiders except its endpoints. Connect both tested endpoints to everybody. Flipping just that omitted link changes inclusion while both inputs have complete matchings. All comparisons suffice by testing H. This is six raw bits on six slots, fifteen on eight.
* Adaptive whole-row queries require **2m−3 distinct outsiders in the worst case**, three on six slots and five on eight. For the lower bound connect both tested slots to everyone. Answer the first m−2 distinct outsider queries as universal neighbors. The other m outsiders form an independent set. With two of them still unqueried, adding an edge between those two is invisible to every previous query. Without that edge the m independent vertices cannot pair with m−2 others inside H. With it they can. The full graph has many perfect matchings in both variants. Each answer applies also to repeated queries of a seen row. This adversary gives a collision on the terminal transcript of any deterministic strategy stopping early on this branch. All but one row give every edge of H and attain the bound.

Both arguments apply Obelisk.recovery_iff_constant_on_fibres to the attained transcript and the original exclusion bit, using Exclusion.separates and adequate. The bounds count specified raw observations, not arbitrary compressed messages or write counts. They range over arbitrary active input graphs, broader than the orbit of the original seed.

For physical access, if x sees endpoint a, use x → a and compare the before/after row at a. The change at each other position reveals the corresponding bit of x's row. Self and mutual bits are already known. Repeat to undo. A more distant x can be reached along a shortest path from either endpoint. Successively add the path vertices into that endpoint. A shortest path has no shortcut, so each next vertex sees just its predecessor among the terms already added. Unwind in reverse. The original row at the endpoint plus the observed row changes recover the queried rows. These probes can discover the entire connected component, stopping after all but one outsider is exposed. Other components already admit perfect matchings under the existence promise, so can be ignored. The [probe replay](echoes.py) succeeded in all 13,452 labeled six-slot graphs with a specified positive pair 0–1 and some matching. It used up to 12 writes including undo. No optimal write-count claim is made.

Without the promise, an isolated positive pair cannot detect whether four disconnected outsiders form two disjoint pairs or have no edges. Every endpoint experiment confined to accessible interactions agrees. By Obelisk.recovery_iff_constant_on_fibres a refinement must separate these two cases. On this two-input family a single outside comparison from one proposed disjoint pair suffices. The active algorithm assumes row access, alignment, a probing order, retention of observations and a decision rule. It cannot be read as spontaneous self-recognition.

## Why a successful contact never forces its direction

Assume at least one complete arrangement. If ab belongs to one, it survives either orientation because the other edges are disjoint. Therefore restrict to an excluded positive ab. Form H by deleting a,b. Define R(i,j) on distinct outsiders when H with i,j removed has a perfect matching. Write A and B for the respective neighborhoods of a and b in H. A live outsider belongs to an R-edge. The original complete arrangements exist exactly when some R-edge goes from A to B.

**Criterion.** The action a → b eliminates all complete arrangements exactly when A and B agree at every live outsider. Consequently b → a eliminates all of them under exactly the same condition. On six slots an outsider is live when some edge exists among the other three outsiders.

Proof. Every R-edge ij has at least one endpoint related by R to each live x. For x equal to i or j this follows immediately. If x is paired by R with i or j it also follows. Otherwise take xy in R disjoint from ij. Superimpose two matchings of H exposing respectively i,j and x,y. The alternating paths connect the four exposed ends. A path from i to j would augment the first matching to a perfect matching of H, contrary to exclusion. Likewise for x to y. Thus x is connected by a path to i or j. Switching the first matching on that path leaves x and the other endpoint of ij exposed, proving the stated property.

Now b's neighborhood becomes A XOR B. If a → b kills everything, no R-edge from A ends in the difference. A preexisting matching gives ij with i in A and j in B. Therefore j is in A too. Every live x is R-related to i or j, so is outside the difference. Conversely agreement everywhere live leaves no possible partner for b. This proves the criterion. The bridge via alternating paths is a written proof. Exclusion.criterion and bothDirections check the implication given that bridge, and intersectBridge checks the intersecting-edge case. The starting nonempty condition matters.

## Selection and simultaneous responses

The failure of unique selection persists with the entire comparison graph available.

* **No excluded contacts.** In the original seed set 3,4 aside. Six complete arrangements compete, yet every positive edge belongs to one.
* **Different effects.** Set 1,3 aside. Four edges are excluded. The two arrangements become zero under 2 → 6 and four under 5 → 0. An excluded contact remains excluded through its own use because all outsider–outsider comparisons stay fixed. Repeating the same legal exchange can undo it indefinitely.
* **Indistinguishable solutions on all eight.** Perform 0 → 1, 3 → 1, 1 → 7. Four arrangements exist. Exactly 0–6 and 5–7 remove them all. The permutation (0 7)(2 4)(5 6) preserves the entire comparison graph and interchanges the answers. No relabeling-invariant rule on this relation can select a unique one. Raw names, distinguished initial vectors or a history would be extra observations.
* **Even parallel execution fails as a universal remedy.** For the six slots remaining after setting 1,3 aside, perform 4 → 5, 5 → 0, 0 → 2, 0 → 7, 2 → 6. The result is a triangle on 0,2,4 joined to three mutually silent vertices 5,6,7. The only excluded contacts are the three triangle edges. Each in either direction removes all six matchings. Rotation of the triangle fixes the two inactive positions and preserves even the full eight-slot comparison graph. Every nonempty invariant set of resolving edges contains the whole triangle. No two are disjoint. A symmetric nonempty batch of disjoint resolving moves is therefore impossible. In contrast, the two disjoint solutions with slots 3,7 set aside in the initial seed can execute together in either order and any orientation. See triangle, noFixedEdge, fullTie, symmetricTie and bothAtOnce.

## Complete six-slot audit

[Enumeration](count.py) covered all 32,768 labeled graphs. Among the 10,935 with a positive even number of complete matchings, 1,705 had no excluded contact, 2,190 had exactly one, and only 390 had exactly one that also resolved everything immediately. Exactly 4,790 had at least one immediate resolving contact. Of those 4,620 had one, 150 had two and 20 had three. All passed the orientation criterion. The [joint audit](joint.log) distinguishes 90 disjoint two-contact ties from 60 overlapping ones and 20 triangles.

Even allowing arbitrarily many moves, **3,445 of the 10,935 cannot reach zero by using only currently excluded contacts**. This follows from complete backwards reachability from the empty-matching states. The inverse of an excluded move is itself excluded, so this traversal misses no path. The earlier [one-outside-action bound](../cancellation/RESULT.md) allowed participating moves around the one excluded move. The difference in permitted operations explains the apparent contrast.

## Evidence

Run `bash check.sh` here for the [Lean check](check.log) under Lean 4.36.0 with one job, warnings as errors, imported Supply and the guarded binary crossing law. No Lake build. The finite examples and generic implications are kernel results. The general matching proof and query bounds above are written deductions. Use `python3 -B native.py` for the [request](request.json), [checked receipt](receipt.json), shortest sequence search and [negative control](native.log). The native engine checks the binary profiles of all 255 nonzero charges. Python performs the trajectory, graph and distance calculations. Run `python3 -B count.py`, `python3 -B joint.py` and `python3 -B echoes.py` for independent enumerations. The previous cancellation kernel and saved adversarial calculations were replayed before applying the changed observation rules. Run `python3 -B build.py` and `bash test-local.sh` for the interactive artifact and its browser checks.
