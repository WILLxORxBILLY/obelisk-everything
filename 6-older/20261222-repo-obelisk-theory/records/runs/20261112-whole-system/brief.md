# Brief: the whole system at rest, many places and many patches (tracker #166)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

The records prove the pieces separately: the surface ledger (C-040), the loop with a fixed round trip (C-044), one hardening patch under a fixed light (C-045), and one patch joined to one place (C-049). His surface conjecture (W-095) joins them: what the cone does not send back it takes in, and what is taken in changes the interior. What can be proved about the whole joined system, with many places and many patches, when each patch's share sent back depends on its own store?

## Picture

Places outside send toward the surface. Each patch splits what arrives into sent back and taken in; what is taken in feeds the store beneath that patch; the store sets the share sent back; what is sent back returns to places; places answer what returns. One patch and one place gave three resting states. With many, the question is what the set of resting states looks like.

## Statements to settle (prove, or disprove and correct). Exact small cases first.

Setting: finite sets of places X and patches S; a non-negative table K (how much of place x's sending reaches patch s) and a non-negative return table (how much of what patch s sends back reaches place x); each patch's store follows a law of C-045's family with loss, so that under steady arrivals I it has one resting share ρ*(I) (use `InteriorStore`'s results); places answer what comes back by a response g that is non-decreasing (do not assume C-044's falling ratio, since C-049 shows memory lies outside it), plus an optional non-negative drive f.

1. **Rests of the whole are fixed points of one map on sendings.** A state of the whole (sendings and stores) is at rest exactly when every store is at its resting level for the arrivals it gets and the sendings satisfy e = g(return(e) + f), where return(e) at place x is the sum over patches of the return table times ρ*(I_s(e))·I_s(e). State and prove the exact equivalence for the encoding you choose, and say what "at rest" means for the places (if a relaxation law for places is needed, use C-049's and say so).
2. **For patches that harden, that map is order-preserving.** If ρ* never falls as arrivals rise (C-045 item 2 gives this for hardening with loss: cite or prove), then more sending gives more return at every place.
3. **So the resting states have a least and a greatest member.** On the box of sendings bounded by the response's bound, the set of fixed points is non-empty and has a least element and a greatest element, each reached by iterating the map from the bottom and from the top of the box (iteration needs continuity: say exactly what is assumed). With no drive the least is silence.
4. **Memory of the whole, exactly.** Two different resting states for the same supply exist exactly when the least and greatest differ. Give the condition in a usable form if one is within reach (for example: the greatest is not silence exactly when some non-zero sending pattern is returned at least as large as itself by the map).
5. **Order is kept by runs** (if a law of change is fixed as in C-049, with the place relaxing toward its answer and the store following its law): a run that starts below another stays below it; a run that starts below the least rest or above the greatest converges to it. Prove what is true; if the two-timescale system is not order-preserving as it stands, say so with the example.
6. **Directions decouple.** If the tables respect directions (a place's sending reaches only patches of its own direction and returns only to places of its own direction, which is what C-041 item 5 says of the cast), the map is a product over directions and the resting states are exactly the combinations of each direction's resting states. So with m directions each having two resting states, the whole has 2^m: the surface can hold a different history in each direction.
7. **The ledger still balances** for this joined system: connect to `SurfaceBook` if its encoding fits without change; otherwise state exactly what would have to be added.
8. Check that C-049's example is the one-place, one-patch case of this, with least rest silent and greatest rest lit.

## Rules

- A new module `theory/proofs/lean/Obelisk/WholeSystem.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing existing modules and changing none. Axiom report `theory/proofs/lean/check/WholeSystemAxioms.lean` in the form of `check/RecordSharpeningsAxioms.lean`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.WholeSystem`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder at the same time: build only your own target; if a build fails on a file lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- Nothing is read as, or measures, activation. No meaning is proposed for any held item. The response, the store law and the tables are assumptions of the encoding, stated as such.
- Priority if time is short: 1, 2, 3, 6, 8, then 4, 5, 7.

## Deliverable

`records/runs/20261112-whole-system/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #166. End with one status line.
