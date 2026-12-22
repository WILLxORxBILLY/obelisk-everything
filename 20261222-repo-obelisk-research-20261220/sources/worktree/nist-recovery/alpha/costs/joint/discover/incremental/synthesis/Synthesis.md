# Can the record obtain what it needs next?

18 December 2026 · Obelisk cross-session review · [Interactive count experiment](Fork.html) · [Exact checks](Evidence.md) · [Coverage](coverage.tsv)

**Yes, the results fit together once the reader's access is specified. I would change one conclusion in our own NIST report.** A new direction can be indispensable for one isolated summary while every value along that direction is already recoverable from the collection of summaries we actually stored. The next experiment should cut access to the source at a known time and measure what the retained state can make possible before that cut.

## The correction

The [incremental study](../REPORT.md) stored a vector for every feasible leaf of every depth-two tree. A leaf describes a possible group of candidates. These groups overlap extensively. For candidate i, the table includes a leaf containing i alone. If an old sensor r has nonzero coefficient at i, then

    saved value at {i} = rᵢ × weightᵢ
    weightᵢ = saved value at {i} / rᵢ

Consequently the whole table can reproduce any aggregate on a group of these candidates, given the coefficients. An isolated vector for one group has no such guarantee. The phrase “positive repair dimensions make recovery from the former summary alone impossible” in step 4 needs **from a single block's vector for arbitrary independent mixtures**. Everything here assumes fixed candidate identities and one coherent weight vector behind all leaves in a context.

I ran the division above without giving the decoder weights, raw shots, or new sums. The scorer held those out for equality checks. It provided the selected new coefficient rows to the decoder. Finding those rows and learning a new target remain separate costs.

| Study | Transition | New local row directions, summed across contexts | Entire new columns reproduced from old table | New entries reproduced, including empty slots |
|---|---|---:|---:|---:|
| Tomography | A → B | 932 | 894 | 51,867 |
| Tomography | B → C | 293 | **293** | **26,537** |
| Network tables | A → B | 5 | **5** | 407 |
| Network tables | B → C | 0 | 0 | 0 |

[Direct policy check](direct.py) took only the earlier singleton slots as its source of weights. Given calibrated target words and the same legal questions, it minimized errors over both levels again. [It reproduced](direct.log) all 772 tomography optima at C and D with 9,426 total errors at each stage. The five network optima gave 16, 12 and 12 errors at B, C and D. Degenerate one-candidate contexts have zero loss. The incumbent plans were used only to check these minima.

Neither dataset added a row at C → D. For tomography A → B the 38 outstanding rows come from just 18 contexts containing 40 candidates. There was no A sensor in those contexts. With arbitrary independent integer weights and no external totals, the complete requested table there requires 40 scalar rational linear measurements. Every weight has some nonzero requested coefficient on its singleton. Thus this table would recover all 40 weights, forcing full column rank by clearing denominators in a null vector. Reading each weight attains it. This bound concerns producing the entire table. A final prediction can be cheaper.

At B, **all 4,141 candidates in all 613 nontrivial tomography contexts** and all 33 network candidates have a readable singleton. The remaining 159 tomography contexts have one candidate each and never need a new direction here. At the prior two-byte width, the 140,503 stored tomography B slots occupy 281,006 bytes. One count per nontrivial candidate would take 8,282 bytes, excluding shared support, code, lookup and work buffers. That is a storage calculation. Reading or rebuilding many requested sums may still cost CPU. It sets a much stronger control for the next test.

## Three prices for one change

| Question for tomography B → C | Exact answer under the stated rules |
|---|---|
| How many rational additive rows extend an isolated block for every mixture and future append? | 293 summed over 772 contexts. The previous proof stands. |
| If only aggregate threshold counts are available on that block, how many readings supply those rows? | 358 summed over contexts. In 46 contexts the price strictly exceeds rank. |
| How many new source readings reproduce the entries if the existing shared table stays readable? | Zero once the desired coefficients are given. |

The first two prices count dimensions or measurements per independent block summed across contexts, never multiplied by the number of leaves. The last question uses a different input promise. None counts additional binary probes available to an individual detector shot. Even restricting the reader to one vector, a fitted lookup on the frozen support had zero B → C loss or tie-broken prediction conflicts across 22,532 tomography and 344 network leaves. The pinned finite engine compiled and applied those decoders in sample. This simpler result alone would not prove recovery on a changed distribution.

## Force an actual decision

I allowed the unchanged leaf or one directed relocation of a count among its candidates. These are **constructed** changes to the observed weights. The leaf, its mass and the updated A+B vector are available. Other leaf records are inaccessible. Demand a prediction that minimizes the eight-bit loss in this leaf, allowing either answer on ties. Equal old records with opposite strict majorities on any bit have no common optimal prediction.

| B → C | Cases incl. unchanged | Leaves with unavoidable prediction conflict | In selected optimal policy |
|---|---:|---:|---:|
| Tomography | 830,780 | 342 across 89 contexts | 1 of 2,365 |
| Network tables | 4,112 | 0 | 0 of 20 |

**When a read helps.** At histogram 11, total 58, the optimal leaf A < 30 has nine counts. Move one (21,37) to (22,36), or instead one (27,31) to (28,30). Both return [8,18,10,18,15,30,23]. Their unique best prediction bytes are 13 and 29, with losses 20 and 19. Bit 4, counting from zero, must differ. One aggregate count A ≥ 22 gives 9 and 8 respectively. It also resolves all other ambiguities among the 43 possible histories here. A ≥ 28 works too. Exactly eight histories in four record classes need a read. They have no assigned probability.

Every optimum in this context contains a vulnerable leaf. If we must preselect a two-question tree that avoids vulnerable leaves, the exact minimum nominal loss rises **34 → 37**. Keep the initial cut A ≥ 31 and its yes-branch cut A ≥ 32. Change the no-branch cut from 30 to 27. This protects the ability to give a leaf-optimal answer after the allowed change. It does not promise a globally reoptimized post-change policy or exact loss recovery. No other context has an unavoidable nominal cost. With shared records accessible this particular tradeoff disappears.

**When the choice of read matters.** At histogram 3, total 46, A ≥ 21, one ambiguous record allows exactly the successful cuts 22, 23, 28, 29. Another allows only 25 or 31. The sets are disjoint. Two precommitted counts suffice, 22 and 25. Seeing the old record first reduces the worst case to one. Try records 2 and 5 in the [second view](Fork.html).

**An explicit one-bit controller.** In this example the only input to the actuator can be a bit computed from the seventh and eighth old sums. For this particular leaf, read A ≥ 25 if R₇ − R₈ is 3 modulo 4. Otherwise read A ≥ 22. More generally, subtract the nominal difference and test whether the remainder is 2 instead. The centered version works on both neighboring leaves A ≥ 21 and A ≥ 20. Using the uncentered version unchanged on the neighbor fails. This matters because the baseline must be known and priced. The [centered rule](port.py) and [native decoder](rule.log) pass all 111 + 133 constructed histories. This is a fitted rule for these two leaves. It always reads once, even in unambiguous cases. The decoder still sees the old vector.

Across the 342 leaves, 319 require one read either way, 15 drop from two to one, and eight still need two. **None of the 15 occurs in any nominally optimal policy.** The gain is real relative to precommitment. An ordinary adaptive lookup achieves the same result. No distinct cone advantage follows.

## How the other sessions constrain this conclusion

| Line of work | What carries over | What would overstate it |
|---|---|---|
| [Matched geometry](../../../../../REPORT.md), [costs](../../../../REPORT.md), [composition](../../../REPORT.md), [discovery](../../REPORT.md) | With identical histories, any deterministic choice of next question fits an unrestricted classical adaptive tree. The joint and subsequent methods reached the optimum. The compiled rivals were faster. | Exact composition alone establishes a speedup. It remains useful as a way of obtaining witnesses and lower bounds. |
| [Recovery and future menus](/Users/will/Developer/obelisk-v6-wt/session-review-2026-12-16/Flags.md), [q = 32](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/Report.md) | The minimum description for a fixed menu need not be obtainable by the installed probes. In five q = 32 families, fixed ternary membership queries miss the bit minimum. | This fixed-query obstruction also settles every adaptive protocol. |
| [Continuation readout](/Users/will/Developer/obelisk-v6-wt/continuation-readout/README.md), [December 17 comparison](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/SESSION-JOINS-2026-12-17.md) | The named completion tests use seven fixed or five adaptive queries with fresh starts. One irreversible run has at most four transcripts for 16 possibilities. Three identical preparations suffice and are necessary. | Fresh starts are free, or a physical Boolean measurement has been derived. |
| [Reusable machines](/Users/will/Developer/obelisk-v6-wt/repair-lattice/SharpHorizons.md), [without endpoint composition](/Users/will/Developer/obelisk-v6-wt/repair-lattice/WithoutReuse.md), [weaker guards](/Users/will/Developer/obelisk-v6-wt/repair-lattice/FiniteGuards.md) | The joint horizon changes from 7 to 9 as composition is removed. Weakening other assumptions lets the need for a sixth symbol appear as late as write 12 in a witness. | A bound proved for one machine class is universal. Some uniform horizons are still intervals. |
| [Internal reading](/Users/will/Developer/obelisk-v6-wt/participation-trace/inner-reading/README.md), [acquisition](/Users/will/Developer/obelisk-v6-wt/exchange-visibility/Acquisition.md), [exhaustion](/Users/will/Developer/obelisk-v6-wt/encounter-bridge/Renew.md) | A retained difference can make an actual contact possible. When two quiet callers have the same partner, one reply opens contact between them. Under a different gain-only rule all finite fixed-carrier runs halt. | Having a distinction automatically initiates a unique encounter or sustains activity indefinitely. The update and any scheduling assumption matter. |
| [Boundary return](/Users/will/Developer/obelisk-v7/research/v7/boundary-return/README.md), [setpoint flow](/Users/will/Developer/obelisk-v7/research/v7/setpoint-flow/Flow.lean), [odd routing](/Users/will/Developer/obelisk-v6-wt/odd-routing/Review18.md) | The same two depths in opposite orders answer a return differently. Comparing two runs can expose relative order under a shared preparation and matching promise. | The geometry itself issues a call, supplies a clock or prepares the second run. |
| [Quantum record](/Users/will/Developer/obelisk-v7/research/v7/record-optimum/README.md), [reuse cost](/Users/will/Developer/obelisk-v7/research/v7/record-optimum/Reuse.md), [boundary closure](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/README.md) | At the specified 20% public bit noise, optimizing three qubits for all interval pairs erases every four-position interference term. In the braid example changing the allowed closure can expose previously invisible information. | These are different mechanisms. A hidden response may still exist. An erased response cannot be decoded by changing the question. Neither result implies quantum advantage on NIST. |

**The newest setpoint result sharpens the distinction.** In the [delayed channel study](/Users/will/Developer/obelisk-v7/research/v7/setpoint-flow/Channel.md) a fixed channel on dimension 2ᵐ, maximal early sharp questions carrying no information on every definite input, and field covariance allow the same early observations with different future answers. After 2m steps the observable is −λA. Conservation of the simultaneous exchange sign sets λ = 1. Covariance alone leaves the whole interval [−1,1]. This is a particularly clean example of exactly which additional law buys a future prediction. I checked the [11 native examples](checks/channel.log), including the noisy echo. The all-dimensions result is a written deduction in that study. The presence of an update is still an input.

## My next attack

**Can the record select and obtain its own indispensable next observation before the source disappears, in a policy that is itself optimal?**

The precise obstruction is easy to test. For each observed state r let G(r) be the cuts that resolve every incompatible pair still possible there. Ignore states requiring no read. If every G(r) is nonempty and their intersection is empty, one conditional read succeeds and no single precommitted read works. Now restrict the controller to the part of r it can actually access locally. For each class of records that look the same to that controller, the intersection of G(r) over the class must be nonempty. This is necessary because the controller makes one choice for the class, and sufficient by choosing any member. The reader of the answer still has r. If the reader also loses r, the collision test must be repeated on its reduced input. The two disjoint sets above force at least two different controller states if these cases must be handled. A single routing bit suffices for the histogram 3 example once the host has computed it. I also [exhausted all subsets of old coordinates](ports.json) in the actual stored basis. Of the 15 improvements, four need only one old sum to select a cut, nine require two, and two require three. This prices which raw sums the selector can inspect. It is a different resource from the number of bits sent to the actuator.

Begin with the two disjoint sets of successful cuts above as a positive control. Use histogram 11 as a negative control for whether selection is needed, and the whole table as a negative control for whether any acquisition is needed. Then solve the joint problem on both fixed supports, with the target announced after initial storage. Retain only charged state. Allow a single final source contact before disconnection. No uncharged singleton table, sibling read, second preparation or schedule index. If the required cut is already determined by a retained relation, exhibit the update that enables that cut. Deleting that relation must remove the ability.

For a clean test, fix an admissible family of changes in advance and keep the original two binary deployment answers. Enumerate the frontier of nominal error, persistent bits and paid aggregate contacts. Compare the identical inputs under precommitment, an optimal adaptive classical controller, direct per-candidate counts and the Obelisk implementation. Include mapping, construction, memory traffic and decoder cost. A positive mechanism requires an operating point where **every** optimal policy needs the record-dependent choice. A specifically Obelisk computational gain further requires lower charged cost against the strongest matched implementation. If a compact count table or a classical rule duplicates the result within budget, close that claim. If no such operating point exists, the useful result is a lower bound or impossibility theorem.

This targets the remaining gap between a difference being present, changing which interaction can happen, and making a measurable difference to the best attainable result.
