# C-073 The product reply: silence at every gain, and the least start that lights

```text
id: C-073
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ProductReply.lean, Obelisk/LandingKernel.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean]
assumptions: [the lattice of places of C-057: one flat slice, n surface cells; sharp casting at an even split; every patch sending back the same share; a reply that is in no other record: a place hears the product of what its two patches send back; an answer that never decreases, is zero at zero, is at most its argument and is bounded by a ceiling; every place counted as one unit unless stated; no stores, no drive; the loop repeated in discrete rounds]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #187), sixth record of the sequence proposed under tracker #182 on Will's typed direction to promote the thought-experiment session's results (ledger `dec-20261112-promote-2am-results-to-formal-records`). `proved` means the statements below are Lean theorems under the stated assumptions. **The reply studied here is an encoding, stated for its consequences, like the counts of C-061 and C-070. It is not a law put forward for choice, and no record uses it.** Nothing is adopted, and nothing here gives a meaning to A or to the 45° angle. Independently reviewed at `1820039f` (pass with changes, findings 199 to 203 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `2fbff998` and `11768be5`.

## Where it comes from

The statements, their numerical checks and the proof routes for items 1 to 4, and the first half of item 5 (that a level start is not returned level), are the thought-experiment session's (its entries 3.4 and 4.3 and section C of its hand-off brief; branch at `05d82a34`, not merged). Item 6's upper bound and item 7 are this session's additions.

**A picture first.** A place sends; its sending lands on two patches; each patch totals what it receives and sends back a share. In every other record a place hears the sum of the two replies, so a faint pattern is returned faintly, in proportion, and the loop lights when that proportion passes one. Here a place hears their product: something comes back only when both of its patches reply. A faint pattern is then returned as the product of two faint things: a sending half as strong comes back a quarter as strong. So nothing small can tip silence, at any gain. A sending that is strong enough is returned at least as strong on a block of places, and the loop then never falls back to silence. Between the two there is a least start that lights, and its size is set by how many places stand along each of a place's two arms.

## Statement

A round takes a pattern e to the pattern whose value at a place is the answer to c × (the total of e over the places sharing its down cell) × (the total of e over the places sharing its across cell), with c = gain × share²/4. G is c times the square of the number of cells.

1. **Order.** On patterns that are nowhere negative a round preserves order and keeps every value between zero and the answer's ceiling. So there is a least and a greatest resting state, every resting state lies between them, and the least is silence. For a continuous answer, rounds repeated from the ceiling converge to the greatest. (`reply_mono`, `reply_maps_box`, `least_greatest`, `least_eq_zero`, `ceil_tendsto_greatest`)
2. **Silence holds at every gain.** If every place sends at most ε and G·ε is below one, then after one round every place sends at most (G·ε)·ε, and repeated rounds converge to silence at every place. So every start below 1/G everywhere ends silent, whatever the gain, and at every gain there is a level below which every start ends silent. For a positive c, a resting state that is nowhere negative and is not silence has some place sending at least 1/G. (`reply_le_G`, `iterate_le`, `tendsto_silence`, `silence_stable`, `fixed_eq_zero`)
3. **One number.** A round depends on gain and share only through c. Before the answer bends, doubling a pattern quadruples what is returned, and rescaling c is the same as rescaling the pattern. (`reply_cOf`, `quad_smul`, `quad_scale`, `quad_iterate_scale`)
4. **The first reply to a level pattern is a count of pairs.** Before the answer bends, a level pattern s is returned, at the place with down cell i and across cell j (cells numbered from zero), as c·s²·(i + 1)·(n − j): the number of places sharing its down cell times the number sharing its across cell. On the surface place of cell k that is c·s²·(k + 1)·(n − k). (`quad_level`, `quad_level_surface`, `dnL_level`, `acL_level`, `reply_level`)
5. **Level patterns do not stay level, unless the answer is already at its ceiling.** For two or more cells, a positive c and a positive level, the first reply is not level before the answer bends, and not level for any answer that is strictly increasing. For an answer that cuts off at a ceiling, a level pattern large enough is returned as the level pattern at the ceiling. (`quad_level_not_level`, `reply_level_not_level`, `clip_level`)
6. **A lit resting state, and the least level start that lights.** There is an explicit pattern, a level value on the block of places whose down cell is in the upper half and whose across cell is in the lower half and zero elsewhere, that a round does not lower once G and the level meet an explicit condition; every start at or above it stays at or above it, and the greatest resting state is then not silence. For the answer b/(1 + b), an even number of cells and G at least 16: every level start below 1/G ends silent, and no level start at or above 8/G does. The level starts that end silent are a lower set. (`block_le_reply`, `stays_above`, `not_tendsto_zero`, `greatest_ne_zero`, `level_lights`, `answerOne_threshold`, `level_silent_of_le`)
7. **Per unit of surface the number of cells drops out.** If each total is divided by the number of cells, a round is the same map with c in place of G: every start below 1/c ends silent, and for the answer b/(1 + b), an even number of cells and c at least 16, no level start at or above 8/c does. (`replyU_eq`, `replyU_silence`, `replyU_threshold`)

In plain words: if a place heard only the coincidence of its two patches' replies, there would be no gain at which a whisper lights the cone. Silence would hold against everything small, and the cone would light only from a start above a threshold of its own, between one and eight over G for the answer law worked out. In the count of one unit per place that threshold falls as one over the square of the number of cells, one factor for each arm; per unit of surface it does not depend on the number of cells at all.

## Why it matters for tests

- Item 2 separates this reply from the summed replies by what holds near silence. Under a summed reply, above the switch, a lit resting state exists, so silence is no longer the only resting state (C-044, C-057); what small starts do in time is not proved in those records. Under the product reply, at every gain, every start below a fixed level ends silent.
- Items 6 and 7 say what the "one over depth squared" is: a property of counting each place as one unit. A record that shows the least lighting start falling as places are added behind each patch would fit that count; one that shows it fixed would fit the count per unit of surface. This is the same fork as C-070's.
- Item 5 says that a level record is not to be expected under this reply except at the ceiling.

## Corrections this record makes

1. The brief stated that level patterns do not stay level. That is false for an answer that cuts off at a ceiling (item 5).
2. The thought-experiment session's "the same G gives the same start whatever gain, share and depth are" holds only at a fixed number of cells: its own pinned output gives 0.04180 at 24 cells and 0.04267 at 48 for the same G. What is exact is that gain and share enter only through c (item 3).
3. The mapping (tracker #182) proposed "two-sided bounds on the least start". Proved for one answer law, an even number of cells and G at least 16, with constants 1 and 8; the computed value is about 2.2 over G.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/ProductReply.lean`, outside the core build, 154 declarations by environment scan (85 named), no gaps, only the three standard axioms (rebuilt by this session); `check/ProductReplyAxioms.lean`. Results and build receipt: `records/runs/20261112-product-reply/RESULTS.md`. Numerical checks: the thought-experiment session's pinned outputs in `records/runs/20261112-twoam-promotion/input/` (`log_check_output.txt` part I, `wall_check_output.txt` parts K4 and K5).
- **An encoding, not a proposal.** No record says a place hears a product; the approved text says nothing on it. This record does not compare the product reply with the summed reply as better or worse.
- **Numerical only:** the least level start that lights times G is 2.120, 2.167, 2.209, 2.232 at 12, 24, 48, 96 cells, and a continuum reduction divides at 2.2552. No closed form is known. The proved bounds are 1 and 8.
- **Not proved: a middle resting state**, or that every run converges. So "silent, a divide, lit" is proved only as: silence attracts everything small, and something else is at rest above. Whether the order arguments of C-065 carry over is not addressed.
- The answer tanh is not proved to be in the class used (the two facts needed were not found in the library); b/(1 + b) and a cut-off at a ceiling are.
- Item 6's bounds are for an even number of cells and G at least 16. "Lights" means the rounds do not converge to silence; the proof also shows they stay at or above the block pattern.
- That (k + 1)(n − k) is the lattice form of C-041's receiving rectangle is a reading; the Lean proves the count.
- Discrete rounds, sharp casting at an even split, a uniform share, identical places, no stores.
- This is a statement about an encoding. It gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041), so this record, in one flat slice, is a worked example throughout, true as stated, not the theory's count; its even split is the theory's split (the same row). Its product reply stays an encoding stated for its consequences; which reply holds Will has not decided (C-070; it is being worked from the head's reading of his surface conjecture W-095 (C-079), which is not his formalization; tracker #211, workstream R). Nothing proved here changes.

## Known law

That an order-preserving map on a box has a least and a greatest fixed point is Knaster–Tarski, as in C-052. That a map quadratic at zero has zero as an attracting fixed point at every strength is elementary. No source was opened for this record.
