# Physical cancellation of competing exchanges

[Try the exchanges](play.html) · [Lean statements](Probe.lean) · [Kernel log](check.log) · [Native replay](replay.py) · [Exhaustive search](orbit.py)

The dual comparison on the original eight-slot frame has an operational description.

**D(i,j) = 1 exactly when every finite sequence of legal actions among the other six slots leaves some complete set of disjoint exchanges physically available.**

The surviving set may change with the sequence. If D(i,j) = 0, some finite sequence eliminates every complete set. Cancellation is possible, reversible and sometimes accomplished in one action. It is never compulsory just because the count is even. No agent needs to enumerate matchings or store a parity bit to carry out the construction below.

## Domain and assumptions

This extends the [dual witness study](../witnesses/RESULT.md), SHA-256 ea057cb445b38ef19734b45af6bf2495d8ce669c45070a3f5f0f88c3ff77d0e2. Grant the eight independent binary starting charges at slots 0 through 7, masks 1,2,4,8,16,32,64,128. The alternating comparison has rows 102,121,193,130,34,211,167,108. These are supplied model choices. Bare charge and otherness do not entail this preparation, binary bilinearity, an exchange law, or that any move happens.

For a query i,j, set those two slots aside and restrict the comparison graph to the other six. A positive contact permits either direction. A directed action a → b replaces v_b by v_b + v_a, using binary addition. No other slot changes. The observable is physical availability of a perfect matching, a set of disjoint positive pairs covering all active slots. Each pair can be oriented arbitrarily and the resulting disjoint actions can all execute in any order. We count each undirected matching once. The two query charges stay unchanged, though their comparisons with changed charges can change.

The earlier [dual derivation](../witnesses/RESULT.md) identifies D(i,j) with perfect-matching parity on the six. Briefly, the radical K has dimension two. The two deleted coordinate functionals restrict independently to K exactly when the other six span a complement of K. This holds exactly when the restricted comparison is nonsingular. In the binary determinant expansion fixed points vanish and longer cycles cancel by reversing the first such cycle in least-index order. Only perfect matchings survive. This gives the bridge to the original dual comparison. The proof below describes a physical test of that property.

## One move actually removes two alternatives

For query (1,3), the available collections are precisely

| | Pair | Pair | Pair |
|---|---|---|---|
| A | 0–2 | 4–5 | 6–7 |
| B | 0–6 | 2–7 | 4–5 |

The legal action **2 → 6** replaces charge 64 with 68. It closes 6–7 and 0–6. Neither complete collection can now execute and there is no replacement. Acting again restores both. No one needs to recognize the two collections for the physical update to have this effect.

For query (0,2), the single action 1 → 5 changes three available collections into one. The survivor uses 1–4, 3–5 and 6–7. It is newly available. Thus the number can fall by two without preserving the identity of any prior matching. See Cancellation.eraseTwo and eraseTwoOfThree.

What if only the competitors themselves may act? An exchange preserves its own permission. It leaves every edge disjoint from it unchanged. Every matching containing that contact therefore survives the exchange. Inductively, any sequence using only actions belonging to some currently available complete matching retains at least one matching whenever it started with one. Disjoint simultaneous actions taken from a single complete matching have the same property. This statement does not assume one designated matching throughout.

An exchange outside every current complete matching is indispensable for the final transition to zero. The crossing 2 → 6 is exactly such a contact. No new charge, field or independently prepared witness enters. The word “outside” refers to participation in a matching on these six slots.

## Why cancellation is always paired

Fix a legal exchange a → b. A candidate using a–b is unchanged. Otherwise fix two distinct partners x,y of a,b and fix a matching of all remaining vertices. Let r say that the remainder is available. Abbreviate ax,ay,bx,by by u,v,s,t. The two candidate bits before the exchange are

    P = u t r                 Q = v s r.

The exchange changes s to s + u and t to t + v. Consequently

    P' = P + u v r            Q' = Q + u v r.

Every candidate belongs to exactly one such block or uses a–b. Both candidates in a block toggle together or neither does. A block may lose both, gain both or exchange a single survivor. Conservation of parity is a deduction about simultaneous availability. There is no arithmetic instruction to sum over candidates. Cancellation.toggle and sameParity check the identity using the guarded binary crossing theorem. This proof holds at any even size.

## A constructive reduction, for any finite size

Choose any positive pair a–b in the active set. The pair may first perform an actual exchange in either orientation, since this preserves both the permission and the target. For each other active x apply this local rule.

| a–x | b–x | Legal moves on x | Resulting links to a,b |
|---|---|---|---|
| 0 | 0 | none | 00 |
| 0 | 1 | none | 01 |
| 1 | 0 | a → x, then b → x | 01 |
| 1 | 1 | b → x | 01 |

The first move in the third row opens the second. Every response writes only x. Neither endpoint a,b changes during the response phase, so different x can respond in any interleaving respecting their own move order. The current contacts encode which response is available. No counter, saved list of matchings or record of prior responses is needed. The local rule can be stated as two guards. If x sees a alone, a acts on x. If x sees both, b acts on x. Both rules stop on that x once it ceases to see a.

Now **a sees only b among the active vertices**. Every complete collection is forced to use a–b. Leave those two slots in place and repeat on the remaining slots. Later additions between remaining charges preserve the zero comparisons with a. A later leaf need only be a leaf relative to the remaining slots.

If no positive pair exists in a nonempty residual set, no complete collection exists. If all slots are exhausted, exactly one complete collection exists. In the latter case the successive forced pairs form it, even if there are other links to earlier partners. For zero active slots the empty matching is unique. Every stage consumes two active positions. At size 2m the procedure uses at most 2m(m−1) individual writes, excluding optional initiating contacts.

Since parity is invariant and this procedure reaches zero or one, odd initial parity is equivalent to the impossibility of destroying the last complete matching under **any** finite native word. The proof does not depend on finding a particular reduction in nature.

### The operation also exposes the answer as one actual contact

For outsiders x,y write p = (ax,bx), q = (ay,by). After their two responses the new comparison is

    B'(x,y) = B(x,y) + p₁ q₂ + p₂ q₁.

This follows by expanding the actual writes. Cancellation.leafComparison and actual check the expansion, including independence of order. It is the same Schur complement as eliminating the positive 2 by 2 block. The full graph still contains a and b. Their forced pairing justifies examining the remaining induced graph. The earlier regime with pending contacts from [Interference](../Interference.md) could retain order information even on a common final graph. Here the only output is a matching or a contact. There is no pending queue.

On the original eight-slot example G has rank six. Deleting two rows and columns leaves rank at least two by the elementary rank bound alone. More precisely, on the two recorded cycles every deleted pair has at least one nonzero restriction to K. Hence the six-slot span maps to dimension at least five in the nondegenerate six-space V/K. A five-dimensional hyperplane there has a one-dimensional radical, so its restricted rank is four. The six-dimensional image has rank six. Therefore two positive pivots are always available successively on these cycles. After two stages the contact between the last two active slots is **exactly D(i,j)**. It can itself enable a native exchange. Its location depends on the pivots. The procedure consumes the original configuration and does not put a witness in either queried slot.

More generally, if a finite alternating matrix has rank 2r, its minimum possible maximum matching size under these exchanges is exactly r. At each leaf step, a block decomposition in the order a,b,others has first row (0,1,0,...,0). Clearing the other entries of the second row by ordinary congruence for the rank calculation leaves the remaining principal block unchanged. Thus rank falls by two upon removing the pair. At termination the r partner vertices b cover every edge, since all earlier leaves have zero links to later slots and the final remainder is empty of edges. The r pivot pairs give a matching, proving attainment. For the lower bound, any alternating matrix of rank 2r has a nonsingular principal block of size 2r. Induct on rank by choosing a positive pair, taking its Schur complement and lifting a nonsingular principal minor together with the pair by the block determinant identity. The binary determinant argument gives a matching there. Every legal exchange is an invertible basis change, preserving rank. These are written arguments.

## Which choices remain

The law alone permits 2 → 6 twice. It also permits these complete rounds for query (1,3).

    A = (0 → 2, 4 → 5, 7 → 6)
    B = (0 → 6, 7 → 2, 4 → 5)

A,B,A,B restores all eight charges exactly. Every round covers all six active vertices. There are two available matchings at each round boundary, including the end. Iteration never realizes final cancellation. This refutes compulsory resolution even with continuous participation in complete rounds. The evidence does not impose a freshness condition on these rounds.

The constructive procedure supplies the query, a pivot role, its response guards and completion before retirement. It requires no preferred order among independent responses. It has a unique final answer for any pivots. It presupposes progress and retains the distinction between active and retired slots. No intrinsic rule forcing that distinction is proved. Requiring a particular macro to be run is a change of regime from the bare exchange law.

A separate six-slot alternative removes the saved stage and permits arbitrary choices among a restricted set of actions. [policy.py](policy.py) takes the current graph only. It recognizes a square with a disjoint edge, whether the square has a diagonal, and a spanning six-cycle with or without a triangle. The absence of both a square with its disjoint edge and a spanning six-cycle is equivalent to at most one matching. Indeed two distinct matchings differ on a four- or six-cycle. A permitted move creates no new two-candidate block from an empty block. It must either destroy a full block or advance from a plain six-cycle toward one with a triangle, then a square with a disjoint edge, then such a square with a diagonal. Skips are allowed. The program evaluates the graph that the proposed move would produce. It supplies six-slot guards and one-step lookahead. It never counts the matchings to decide a move.

Exhaustively, all 100,350 admitted transitions decrease the lexicographic pair of matching count and pattern level. Counting here is verification. All maximal serial paths terminate within seven actions with at most one matching. The 3,483,910 paths over all inputs were counted by recursion on this decreasing measure. This extra rule is sufficient. Bare positivity does not require it.

## Recovery and exact costs

Each information bound uses [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) directly.

* **Local command.** Given a–b and a–x positive, the pair record alone cannot decide whether a must first open b–x. Compare b–x absent and present. The two inputs agree on the supplied positives and on all further tests internal to a,x. For this two-case problem a refinement succeeds exactly when it separates those cases. One extra comparison b–x suffices, with the negated bit commanding a → x. This is the minimum for that local command. A preset list of attempted writes from a or b into x cannot send both initial types to 01 because every such attempt permutes the four types. See pairBlocked, minimum, attaining and noBlindTrim.
* **Fixed sequence and fixed final contacts.** For arbitrary six-slot alternating graphs assume any predetermined list of attempted actions, with a failed attempt doing nothing. It is a permutation of all input graphs because each attempt is an involution. The target is unchanged. A final single contact cannot recover the target. For example use edges 01,23,45 and optionally both 02,13. The 01 reading agrees while the matching parity changes. On that pair, 02 alone is the exact one-bit refinement, decoding by negation. To obtain the corresponding inputs for any fixed word, pull both graphs back through the reverse word. See pullback, oneLinkCollision, oneLinkRepair and oneLinkAttaining.
* **All nonadaptive raw readings.** In the same domain every one of the 15 possible final contact positions is essential. For any omitted edge, put just two disjoint edges covering the other four slots. Flip the omitted edge. The two graphs agree on every retained contact but the answer changes. Pull back as before. All 15 suffice by reconstructing the graph and using the displayed reduction or direct matching formula. See allEdgesRequired. The claim concerns a fixed set of raw contacts. An arbitrary precomputed function of the graph is a different observation.
* **Physical cost.** Counting actions outside every current matching is a reachability cost. For a nonempty even family, the last-step argument gives a lower bound of one. The [zero-one shortest-path calculation](policy.json) gives attainment for all 10,935 such six-slot inputs. For all 13,888 odd inputs a singleton is reachable with zero outside actions. The 7,945 inputs with no matching already meet the target. This is a bound on a trajectory resource, separate from decoder cost. The restricted policy above can use more outside actions.

The dual bit is invariant under every future internal action. The actual list of legal future moves is a richer record. The bit alone is not offered as a reusable simulator of the entire graph. Nothing here constructs eight coexisting dual carriers, defeats the silent-subspace obstruction, or selects a unique forward direction at the [earlier common fork](../witnesses/RESULT.md).

## Evidence and reproducibility

* Run `bash check.sh` in this directory. [Probe.lean](Probe.lean) imports Obelisk, uses the guarded crossing identity and the earlier guarded Supply definitions. [All 32 new declarations](check.log) passed Lean 4.36.0 with one job and warnings as errors. The generic pair rule, leaf steps, order identity, matching preservation, six- and four-way reductions, explicit examples and recovery lemmas are kernel-checked. The induction over arbitrary-size matchings and the rank argument above are written proofs.
* Run `python3 -B replay.py`. The [native request](request.json) uses all 255 nonzero charge masks and checks [the receipt](receipt.json) with its expected SHA-256. The [replay](replay.log) uses those profiles for all 6,720 queries on the two cycles, with the earliest available positive pair chosen for reproducibility. The four illustrated trajectories are in [stories.json](stories.json).
* Run `python3 -B census.py`, `python3 -B orbit.py` and `python3 -B policy.py`. [Census](census.json) checks all 32,768 graphs, all pivot choices for the symmetric alignment variant and all directed one-step parity tests. Alignment leaves both pivot links equal, while the leaf version has one link zero. Both induce the same graph on the remainder. [Distances](orbit.log) give 16,180 already at zero or one matching, then 9,470, 6,518, 540 and 60 inputs with shortest lengths one through four. [Flow](flow.log) and [rule comparisons](rules.log) preserve unsuccessful candidates. Strict decrease on every step fails on 4,345 inputs. [The successful restricted policy](policy.log) allows preparatory steps.
* Run `bash replay-controls.sh` for the previous two receipts, matching traces and [17 legacy fixture computations](fixtures.log). An attempted direct conversion of two older Continuation proofs from native decisions to kernel reduction stalled on sorting. The [diagnostic](legacy-kernel-attempt.log) is retained. The prior fixtures were therefore evaluated separately as computations. They are not imported as proofs. The earlier witness kernel check also passed.
* Run `python3 -B build.py` then `bash test-local.sh` for the HTML and [browser tests](browser.log). The launcher uses the locally installed Playwright Core and Chromium. `python3 -B verify.py` audits the recorded summaries and axiom lists. No Lake build is used.
