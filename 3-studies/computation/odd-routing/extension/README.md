# Does continuing a history determine the order of formation?

[Follow the eight writes](Encounter.html) · [Local test](Encounter.lean) · [Moving the division](Handoff.lean) · [Reversing both actions](Mirror.lean) · [Verification](replay.log)

**One crossed encounter can force relative order.** Give continuation the operational meaning that a stored contribution has the same effect whether delivered together or in parts. Then the formation law follows the existing register action everywhere on active pairs. With the register used in v7 the continuing history u receives v as vu. Naming the roles and requiring exact return of everything borrowed still allows both orders.

## What is being assumed

This continues the [moving division study](../seams/README.md) with stored histories in Q₈ × C₂. The low two bits are the visible label. A vacancy is the identity 0. No visibly empty result may retain a hidden history. Sources must have different nonzero labels. Each write has a destination, a source on its own field and a source across the boundary. A proposal to write at x forms f(u,v) and applies that contribution to x. The ordinary action in ExchangeSelectors.Return.step is g acting by gx. Write k for its convention, r for the formation convention. True means the second argument multiplies on the left. These parameters compare laws in a proof. Neither is a time varying input to the experiment.

The [previous classification](../seams/Words.lean) requires the third visible label, formation by a word in the two complete source histories, and recovery of which site was forming after arbitrary permitted moves of the division. These are Legal, Pure and Good. They imply exactly two uniform choices, uv and vu. They do not derive the history group or the available sites from two bare fields.

## Two originals, two vacancies

The [search](probe_search.py) paired the two candidate executions and looked for a difference in permissions that could be followed by complete restoration under both laws. It gave [this sequence](search.log). It supplies a test schedule. No clock or sign flag is stored by the participants. The proof does not generate the schedule, the routing or the vacant sites.

Field P holds U = u and a blank A. Field Q holds V = v and a blank B. Use the following commands, each applied to the indicated destination's current value. The first two use unchanged originals and can be exchanged.

| Write | Destination | Sources in role order |
|---|---|---|
| 1 | A | U, V |
| 2 | B | V, U |
| 3 and 4 | A | U, B |
| 5 and 6 | B | V, A |
| 7 | A | U, V |
| 8 | B | V, U |

After write 3, consider Q's two sites with A as the contributor. Under the native stationary action the following table uses u = 9 and v = 10. Numbers are stored history codes. The minus sign toggles the quaternion sign, so −9 has code 13.

| Formation | U, A, V, B | Can retire cleanly | After write 8 |
|---|---|---|---|
| vu | 9, 13, 10, 3 | B, the newly formed site | 9, 0, 10, 0 |
| uv | 9, 9, 10, 7 | V, the original site | 9, 0, 10, 0 |

At this checkpoint the test reads a permission. It does not take the branch. The alternative site would leave 4, a visibly empty site with a hidden minus sign. The original sites are never written during the test. After write 5 the other field shows the corresponding distinction. [Continuing.crossed and Continuing.restored](Encounter.lean) check every active pair, both conventions for each action, all eight permissions and both final vacancies. The [finite run](short.log) independently covers 384 restorations.

The reason is short. The two first products a and b are inverses. The update of a by the command formed from u and b gives −u if the conventions agree, u if they disagree. Substituting this response for u in the contact (b,v,u) either cancels the new formation or makes the original eligible to retire. For any single active pair, the condition that the new formation can retire is equivalent to agreement on **all** active pairs under the previous classification.

## Which meaning of continuation?

[Choice](Choice.lean) proves that three requirements are equivalent to agreement with the native action under Legal, Pure and Good.

- Giving v then w has the same effect as delivering the stored result of those two stationary writes, whenever both ways are active. In symbols, f(f(u,v),w) = f(u,wv).
- Every active sequence acting trivially on the stationary register returns the moving history.
- One such sequence, [10,9,7] starting from 13, returns 13.

[Continuing.roleMeaning](Encounter.lean) connects these to the new site's permission to retire. The condition refers to an effect of writes. It requires no independently chosen direction in space. Both candidates are internally associative, and both restore the whole four-site board. Neither property supplies the requirement.

There is a genuine competing interpretation. [Handoff](Handoff.lean) proves that requiring the original site to remain eligible selects the opposite order. The triple with A substituted for U can be reached by the previous division moves exactly in this opposite case, where A carries u unchanged and the empty sequence suffices. In the agreeing case A carries −u and the previous address decoder flips. This is a new contribution to the triple. Treating it as a mere movement of the old division would contradict the earlier address invariant.

## What no such observation can fix

[Mirror](Mirror.lean) gives an explicit relabelling, inversion followed by a sign change when the extra C₂ coordinate is set. It fixes 0 and all three primitive generators 9, 10 and 11 individually. It reverses multiplication, keeps visible labels and vacancies, and intertwines each local proposal and permission after both conventions are reversed. By induction, for any wiring and any finite list of requests, visible states and permission answers coincide from those fixed inputs. The result concerns these observations and writes. A calibrated full history reading is a different observation.

All new collision and minimum repair theorems use Obelisk.recovery_iff_constant_on_fibres directly. [shortPrice](Handoff.lean) gives zero extra bits to read the formation convention from retirement with k fixed, one bit if k is unknown. [mirrorPrice](Mirror.lean) gives the same one-bit lower and upper bounds for the two agreeing laws even with all such future probes. This is a global convention bit for identifying an absolute description. No such bit is needed to operate by the relative law. [Sensors](Sensors.lean) gives the corresponding bounds for the other finite tests.

## Independent checks and limits

[Parity](Parity.lean) proves that at each active transfer the rival accumulates one extra minus sign. All live sequences with contributions carrying the primitive extra bit and stationary effect equal to identity have even length. They cannot distinguish the two by final return. Packing the last two contributions of [10,9,9,10] into 7 makes an odd length stationary identity. [Circuit](Circuit.lean) constructs 7 locally, carries the history around three sites and clears the temporary register. [Exhaustive checks](checks.log) cover 1,536 inputs per convention pair and 384 active regroupings. The seven-site test's single retirement probe catches 768 of 1,536 mismatches per disagreeing pair. The other half have odd extra parity at the probe. The four-site test above resolves that limitation.

[General](General.lean) drops the word restriction. For a legal law satisfying both internal and stationary regrouping, agreement is equivalent to being able to distinguish incoming histories given the old and new history. The proof compares f(w,f(v,w)) and f(w,wv). Discarding the incoming extra C₂ bit gives a counterexample if this distinguishability is omitted. It passes both regroupings, every stationary cancellation and the prior vacancy recovery condition, yet confuses 2 and 10 when u = 1.

The [Obelisk driver](check_extension.py) derives equalities on 96 local choices from earlier opposite-site collisions and adds a stationary choice. With a common phase fixed, phase_fold counts [four assignments](synchrony-0.json) before cancellation, [two](synchrony-2.json) after, and [zero](synchrony-4.json) with disagreement also required. force_graph checks the forced relation and infeasibility. The three requests run separately to stay within the deterministic work limit. [The short test](encounter.py) checks the exact traces, permissions and finite repairs through [native finite](encounter-readings.json) and [local core_compile](encounter-local.json). The other [native](discriminators.json) and [local](local-readings.json) readings cover the seven-site probe and lost donor bit.

Run `sh replay.sh` here with the prior side studies and their caches in place. Use `sh replay.sh --controls` to also replay the earlier controls. Lean 4.36.0 checks the modules serially with `lean -j1 -DwarningAsError=true`. The [audit](proof.log) checks 48 new theorems, the recovery theorem and three prior results against the three standard axioms. The [viewer](Encounter.html) is generated from the exact four traces by [view.py](view.py). This work stays in the side study. The v7 registry is unchanged.
