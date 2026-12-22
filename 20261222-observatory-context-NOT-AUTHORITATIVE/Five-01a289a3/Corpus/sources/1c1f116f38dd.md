# Can the opening itself decide whether to fire?

## Recommendation after the December 17 session review

Use this thread to close the gap between recognizing a viable handoff and physically enforcing it. The eight-position relay is unusually useful because we know the full alternative tree, its one infinite path and the precise contact that must win at each fork. Test the present decision against every reachable alternative. A rule fitted to a surviving path can otherwise pass without recognizing a failure.

[Latest local inventory](latest-coverage.tsv) · [screening script](latest_sessions.py). The scan ending around 08:24 Chicago included 673 rollout files, 331 compressed and 30 archived. All 665 indexed IDs and 650 projected history IDs matched a filename or session header. The per-thread ledger lists 643 IDs with extractable user messages or nonempty completion records, including this thread. From December 13 Chicago onward, 58 other threads had such activity, including 24 agent paths and 633 completion records (610 distinct exact texts). Since the earlier 05:17 review, 24 other threads had activity and 110 completion records. Inherited and continued messages can overlap. I screened records, compared recent directions and inspected selected source files. I did not independently certify every result. Other sessions were still active.

| Study | What transfers here | What stays separate |
|---|---|---|
| [Participation](../participation-trace/endogenous/README.md) and [anonymous futures](../participation-trace/anonymous-pair/README.md) | A new link can perform a specific test by becoming usable. | Detecting which possible partner actually acted requires more when several partners are available. |
| [Order](../encounter-bridge/OrderTrace.md), [undo](../encounter-bridge/Undo.md), [erasure](../continuation-readout/arrow/README.md) | What changes during an encounter can disappear after it. The actor's own row is unchanged. | A visible permission condition does not make its violation physically impossible. |
| [Anonymous phase](../exchange-visibility/Compass.md) and [selection](../odd-routing/Emergence.md) | Identifying a state and selecting its participants are distinct symmetry problems. | A single role bit does not identify a position under relabeling. |
| [Recursive restriction](../Otherness-Actuality/Zoom/README.md) and [internal reader](../witness-encounter/reader/README.md) | Test exactly which comparisons are invisible and which internal questions recover them. | Their closure assumptions cannot be imposed on the relay. The initial relay matrix has radical masks 0,69,187,254. Its 24-step charge transformation cycles the three nonzero masks and also acts nontrivially modulo the radical. The 72-step return cannot be attributed solely to the radical. |
| [Perspective](../consciousness/interior/CONSEQUENCE.md), [order during a write](../odd-routing/During.md), [active versus passive tests](../SignArrow-3e80/Survey17/Review.md) | A record matters dynamically when changing it changes a later interaction with other inputs held fixed. | A circuit order, probe schedule or permitted control is a real input. |
| [Monitoring](../opposite-pooling/IndexEntropy.md), [adaptive readings](../minimum-recovery/threshold/README.md), [v7 status](../../obelisk-v7/STATUS.md) | Resource costs depend on the question and on access. | The classical relay gives no channel index, entropy inequality, physical probability law or quantum identification. |

## Test 1. A decision at the opening

Use the [prepared relay](Branch.md) and the [160-state census](Continuation.md). A state is a graph and an ordered exchange about to occur. After the exchange, mark the links that just changed from silent to positive. A forward handoff must start at the changed recipient and use one of those links. The target for a nominated directed contact is yes exactly when it is such a handoff and belongs to the 24-state cycle. There is then a unique indefinite continuation. Off the cycle no candidate qualifies. The initial contact is supplied separately.

For each observation use [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean) directly. Enumerate all 160 post-action graphs and their proposed contacts, allowing anonymous permutations. [Python](opening_read.py) checks equal observations for conflicting targets. The ordering used for enumeration refines degrees by neighbor colors, then tests all remaining within-class permutations. The [output](opening.log) counts redundant representations as well as canonical ones. Only the presence of conflicts is relevant.

* A nominated positive contact and the whole current graph can have conflicting answers. One additional bit saying whether that very contact just opened makes every fibre constant. It is necessary and sufficient on this ensemble by Obelisk.recovery_iff_constant_on_fibres.
* When a link opens, both directions can be tested. Begin with uniform labels. At each round replace a vertex label by the multiset of its neighbors' preceding labels. Compare the ordered pair of endpoint labels. With two rounds there is a conflicting pair. With three every fibre is constant. Thus **three rounds are minimal in this message model** by Obelisk.recovery_iff_constant_on_fibres. A separate interface granting the induced graph on both endpoints and all positions within distance r needs r=2 in the finite test. These are different resources.
* One arbitrary opening need not reveal the entire correct menu. In the collision, the indicated opening is rejected either way. The distinction matters for a different contact. Local acceptance is an easier target than global prediction.

[Lean](Address.lean) verifies the two-round conflict and three-round separation, including reversed orientations. Distinct invariant hashes certify distinct exact profiles. Equal hashes are never used to prove the lower bound. The resulting finite permission table is calibrated to this preparation and assumes access to openings and neighbor multisets. It is not a production law supplied by the original interaction.

## Test 2. Phase and address from one anonymous snapshot

Take the [72-step charge trajectory](Antecedent.md), including repetitions of the 24-state pointed cycle. Add positions whose comparison columns to the eight originals are specified initially. They never act or receive along this prescribed trajectory. Their links update by the same native law. No colors identify the added positions at readout. A reading is the entire current anonymous graph, with no clock or previous aligned graph. Phase means position modulo 72 on this specified trajectory. Address means selecting the prescribed ordered actor and recipient equivariantly. All relabelings must agree.

| Added positions | Phase | Address |
|---|---|---|
| None | Only six anonymous shapes | Impossible |
| One, all 256 possible initial columns tested | 84 columns distinguish all 72 phases | No column works at every step |
| Two, masks 8 and 81, mutually silent | All 72 | Both endpoints at all 72 |

Mask 8 initially links to position 3. Mask 81 links to positions 0,4,6. Zero-based labels are for specifying the preparation only. The two additional positions do not carry explicit role marks.

For one position with mask 8, at phase 11 the intended exchange is 1 on 0. The symmetry with images 8,6,4,3,2,7,1,5,0 sends it to 6 on 8. The phase is still unambiguous. For mask 62 the endpoints are individually fixed by the symmetries within each frame but phases 56 and 70 conflict across frames. [Explicit witnesses](AddressWitnesses.lean) supply one permutation for every one-column preparation. [Lean](Address.lean) checks each map preserves the graph and disagrees on the action. It also checks invariant profile separation for the positive constructions.

Directly by Obelisk.recovery_iff_constant_on_fibres, equality after relabeling with different required addresses precludes a decoder. Conversely a unique phase and unique endpoint profiles give a decoder by matching profiles to the calibration. Removing the single added isolated position from the zero-column obstruction gives the original eight-position obstruction as well. Hence the minima are one added position for phase and two for address, restricted to these preparations, this trajectory and snapshot-only access.

**The observer changes the opportunities.** A probe with initial mask 8 acquires 16 newly open links per 72 exchanges. No one-position phase reader has fewer in the [enumeration](phase-address.log). More generally if no such link ever opens then none can close over a returning period. All original positions act, so each must be silent to that probe for its column to remain constant. A disconnected probe cannot provide phase information. The two-position construction also adds openings. This may alter which paths survive. We have not shown the trajectory stays uniquely viable in the enlarged network. [Exploratory search](detour.py) for a short alternative return was inconclusive. Readability on a prescribed trajectory is not autonomous execution.

## Next experiment

Keep the original eight positions. At each newly opened contact ask whether an actual local exchange can implement the three-round decision instead of consulting a precomputed list. First test exact compression to a uniform Boolean response rule. Freeze the rule before trying other eight-position preparations. Check all reachable forks, terminal alternatives and reversed contacts. A successful rule must keep the one continuing branch enabled, leave all incompatible competitors disabled, and avoid a scheduler that already knows the answer. If physical tests change the graph, include the intermediate states and their new openings. A lower bound on such a mechanism would also be valuable.

[Lean replay](verify-address.sh) · [Lean log](address-lean.log) · [Graph audit](phase_address.py) · [One-column simulation](lap_probe.py) · [Two-column simulation](double_probe.py).
