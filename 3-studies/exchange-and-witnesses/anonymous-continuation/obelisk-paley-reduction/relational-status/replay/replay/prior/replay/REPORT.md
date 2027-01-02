# The self-recording Paley exchange

[Rotate and test either opening](exchange.html) · [Lean](Direction.lean) · [All 136 cases](witness.py) · [Axioms](lean.log) · [Native receipts](receipt.json)

**One native exchange can generate the missing distinction.** The failure of a triple partition alone does not perform an exchange. The construction uses a current contact, the original 17 comparison positions and a proposed local response rule. It adds no flag, clock, register, coordinate orientation or fresh participant. The two possible first moves are interchangeable. A deterministic choice between them is impossible under the original symmetry.

## The Exceptional Square Theorem

For the current unordered edge {x,y}, list its common neighbours. For each such w, count simple squares x–a–b–y–x entirely among the neighbours of w. Chords are allowed. Count a square once with the edge x–y fixed. If exactly one candidate has a score occurring once, give that candidate as the shared answer. Reversing the input pair reverses the paths and preserves all counts. This is the same test at both stages.

| Table | Current pair | Candidate → square count | Shared answer |
|---|---|---|---|
| Original | 1, 0 | 2 → 1, 9 → 2, 16 → 1 | 9 |
| Original | 9, 0 | 1 → 1, 8 → 1, 13 → 2 | 13 |
| After 0 acts on 2 | 9, 0 | 1 → 0, 2 → 3, 8 → 3, 13 → 3 | 1 |

The first exchange changes the geometry so that the previous arrival is the exceptional candidate. No instruction to apply the inverse formula appears in the test. Before the write the answer has more squares than its alternatives. Afterward it has fewer.

## The Self-Recording Exchange Theorem

For an executable contact protocol use the following additional rule, chosen for this construction. It applies on the exhibited family. It is not claimed to be the only possible rule.

1. Either endpoint p of minimum degree may act. Call the other r. Let z be the exceptional answer and C the common neighbours.
2. Among C excluding z, maximize the number of neighbours inside C. Break ties by maximizing the square count through p–t in the neighbourhood of r, where t is the candidate. Retain all ties.
3. Let p act on t by the native binary exchange. For each neighbour j of p other than t, toggle the undirected link t–j. The next active pair is {z,p}.

Initially either endpoint may act. For {1,0} the choices are 0 acting on 2 and 1 acting on 16. With 0 acting on 2, the exchange removes links to 1,4,15 and adds links to 8,9,13,16 at position 2. All three links of the triangle {0,1,9} survive. At {9,0} in this changed table the common-neighbour graph is the path 8–2–13 plus the isolated vertex 1. The degrees of 0 and 9 are 8 and 9. Thus 0 is the only eligible actor, 2 is the only eligible target and 1 is the only answer. One more application restores every link and returns the pair {1,0}.

The other opening is its image under i ↦ 1−i. This symmetry exchanges the endpoints and the two updates, and fixes only 9, so it cannot preserve an ordered choice of distinct actor and target. There is a unique shared answer even though there are two possible implementations. If the first pair is unordered, the relation branches and then returns. If a pivot is supplied the chosen branch is a two-state involution. The graph stores which branch actually occurred.

Every ordered contact is an affine image of this example by i ↦ y+(x−y)i modulo 17. These maps preserve adjacency, all counts, and the toggle rule. The geometry of the example therefore proves the general claim on this orbit. Coordinates serve only to verify it. Lean checks the representative and its menus, restoration, the swap obstruction and the two-case recovery theorem. The orbit argument is written here and independently tested by Python for all 136 ordered contacts. The original affine transport proof is in the copied prior Lean study.

## The Vanishing Contact Theorem

Even if the active pair is no longer supplied after the write, the whole marked table determines the interaction. Let O be the vertices of odd degree. The unique vertex with neighbourhood O is the actor. The unique degree-nine member of O with no degree-seven neighbour is the target. Repeat that actor–target exchange to reconstruct the original table. The exceptional answer there for the actor–target pair is the old arrival, and applying the exceptional answer to that arrival and the actor gives the new arrival.

For example, O is {1,2,4,8,9,13,15,16}. Its unique common centre in this sense is 0. The target is 2. The recovered arrivals are 1 then 9. This is equivariant recovery of positions, not a scalar name for an unlabelled vertex. Every directed native exchange on the original graph is covered because (x,y) ↦ (y,2x−y) bijects the 136 directed contacts. Thus the trace property of a single write needs no assumption that this particular protocol chose the exchange. Interpreting the trace as a specific continuation uses the proposed rule.

## The False Return Theorem

We can strip the degree and ranking rules if we explicitly demand a reciprocal answer. Test all positive native exchanges by either current participant, preserving all three edges of the answer triangle. Require that the same exceptional-square test applied next to the answer and actor give the previous participant. On the clean input only 0 acting on 2 and 1 acting on 16 survive. On the written input both 0 acting on 2 and 0 acting on 16 survive. The latter reports 9 but leaves the graph changed. Only 2 is still a common neighbour of the current pair. Restricting targets to current common neighbours therefore removes the false return, without a degree ranking. This version pays for the simplification with a prospective return requirement. The original local version never tests future tables. [All 136 checks](alternatives.py).

## The Rank Barrier Theorem

A tempting fully symmetric edit joins the two unused candidates 2 and 16. Their degrees identify them. Their four common neighbours induce a path with the original edge in the middle. This encodes the unordered contact in one changed link. But this edit raises binary adjacency rank from 8 to 10. Every native exchange is multiplication on the left and right by transposed invertible elementary matrices, hence preserves rank. No sequence of those exchanges on the same slots realizes that edit. The working native write changes seven links and preserves rank 8. All first native exchanges on Paley-17 change seven links since the actor has eight neighbours.

## Verification

The copied prior reduction includes the negative static result and its fixtures. The prior study's 136 ordered contacts cannot partition into triples. That result fixes one table. The present construction switches between two tables, so the previous no-go result still applies to its original domain. The fixed graph also admits indefinite forward midpoint iteration with no direction record, an explicit countermodel to compulsory writing.

Run sh verify.sh from this directory with the read-only cache and engines available. It checks Lean files one at a time, the exhaustive Python cases, the interactive logic and five native expected-digest replays. The diagram was tested with a Node DOM stub for 272 labelled branch trials, without a browser rendering test. The cyclic two-state composition and group controls are supplied examples. They are not proofs of autonomous selection.

## 1. What the record forced

One native exchange on Paley-17 leaves a structurally identifiable actor and target. With the given local rule, the new graph changes the shared answer, identifies a unique return and restores itself in one more move.

## 2. What it did NOT force

The arithmetic obstruction supplies neither a first encounter nor an update law. The reflection of the clean pair rules out a unique directed first move. We allow either branch. The exceptional-square criterion, recipient selection and transfer of the active contact are supplied dynamics. The unmodified native operation by itself permits other moves. If the goal is to infer an independently chosen hidden request from unchanged inputs, the two answers remain indistinguishable.

## 3. Exact minimum repair

Apply Obelisk.recovery_iff_constant_on_fibres to the two histories at the same visible contact (9,0). The clean history demands 13 and the written history demands 1. A record succeeds exactly when it separates those histories. One binary distinction is necessary and sufficient. The parity of the arrival degree, 8 versus 9, attains it. For an unordered contact use whether either endpoint has odd degree. The shared square rule reads the answer without a separate bit. The actual table encodes additional information about the specific exchange. The one-bit bound counts the direction task conditional on the visible pair, not the physical size of the whole trace.

## 4. Next foundational reduction

Can the fact that only a current common neighbour participates follow from the native interaction geometry? The false return gives a specific adversarial test. A proposed derivation must distinguish the two candidates without simulating a future return or stipulating that both participants must meet the recipient.
