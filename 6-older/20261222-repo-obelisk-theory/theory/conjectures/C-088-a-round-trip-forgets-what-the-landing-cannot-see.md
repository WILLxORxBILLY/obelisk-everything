# C-088 A round trip forgets what the landing cannot see; resting states depend only on what lands

```text
id: C-088
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/TheWall.lean, Obelisk/SurfaceLoop.lean]
assumptions: [amounts sent by fixed places, landed on the surface bands by a landing K with K ≥ 0, and replied; any step of the form e_{t+1} = Φ(K e_t), that is, the sending acts on the next step only through what lands (this covers C-044's linear loop, and C-052's and C-080's sending maps when what reaches each band is K e and stores and replies depend on e only through it); for item 3 a linear medium W = I + τL between round trips, L the records' DriftDiffusion.netFlow generator; one flat slice where a landing on the lattice is named; nothing round the axis, except the ring-area band weights of item 4, a stated hybrid]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). Source: `records/runs/20261114-foundations-onslaught/01_DEC_HODGE_SHADOW_KERNEL.md`, section S8 (session `22fdf85b`, filed under tracker #217), script `track1_verify.py` (checks S8-a to S8-i4). It answers, in the records' own terms, Will's question typed 2026-11-12 (ledger `dec-20261112-84cd99e6-msg-547`) on whether the round trip mixes the hidden (+, −, −, +) squares back and whether the ratio of surviving to killed governs the switch. `proved` means proved by hand in the source and checked by its script; items 3b and the medium-walk line are checked only and marked so. **No law, landing or medium is chosen; nothing is adopted.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** *Before*: a pattern of sending, part of which the surface can see and part of which (C-086, C-087) it cannot. *After one round trip* (out to the surface and back): what comes back is built only from what landed, so the unseen part is gone and never returns. Anything that rests is fixed by what lands. To bring an unseen pattern back, something has to move sending among the places between trips, and whether it does depends on that medium. The shape of the resting states does not depend on the unseen part at all.

## Statement

1. **No mixing back by the round trip alone.** For any step e_{t+1} = Φ(K e_t): if K h = 0, the runs from e_0 and e_0 + h agree from t = 1 on; the resting states e = Φ(K e) correspond one to one with the fixed points of y ↦ K Φ(y) on arrivals, by e = Φ(y); when Φ is monotone and K ≥ 0 the correspondence keeps order, so the quietest and loudest resting states are images of the quietest and loudest fixed arrivals. (by hand, immediate from the form of the step; S8-b, exact rational run)
2. **The round-trip operator.** T = K diag(wρ) Kᵀ (`SurfaceLoop.loopM`): if every wρ > 0, then ker T = ker K and im T is the visible sector; with one band at ρ = 0 this fails (kernel 7 against 6 at n = 4). (by hand; S8-a, S8-a2-NEG)
3. **A medium between trips.** (a) Under C-072 item 5's conditions (half cells, one forward-rate profile and one back-rate profile on both kinds of link) and Two points, K L = L₁ K, so no unseen pattern ever becomes visible (from `TheWall.addArr_flowStep`, C-072 item 6). (b) *Checked only:* with unequal rates, whole cells, or the flat landing, every unseen pattern becomes visible within n ticks (exact computation for n = 3 to 7, the dimension profiles tabled in the source; general n open). (S8-d, S8-d2, S8-e, S8-e2, S8-e3)
4. **The count does not govern the switch.** Every landing of C-087 item 5 has n visible and n(n−1)/2 killed directions; in C-044's linear loop (switch at γλ > 1, λ the top value of T) landings with the same counts switch at different gains (1/λ at n = 4 with ring-area band weights D_k = (2k + 1)/n², the source's stated hybrid of places from one flat slice and band weights from round the axis, source finding B12: 1.2199 Two points, 1.2734 equal-share Shadow, 1.0647 area-conserving Shadow). In the store models (C-052, C-080) the onset is a fold that no eigenvalue fixes, and the count is the same for every such landing. What survives in both: item 1. (by hand plus a spectral identity; S8-c, S8-c1, S8-c2a, S8-c2-NEG)
5. **The hidden share of a starting pattern, linear loop.** With s ticks of a medium between trips the onset is γ ρ(T W^s) > 1, a property of the composed operator, not of the start; with one tick K W Kᵀ = K (P_V W P_V) Kᵀ exactly, so the medium's route through unseen patterns does not enter; with two or more ticks a route visible → hidden → visible appears, which can move the onset (one worked instance: +5.6e−4 in the onset gain) and cannot when band weights are equal under Two points. The worked instance's size comes from the small step τ = 1/16 (the route is second order in τ); across 300 random media and band weights (n = 4, s = 2) the relative shift runs from −2.5% to +1.1% and takes both signs (the source's recheck, `reviews/recheck_track1.md`, item S8i.5; its finding 4). *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 7):* this item first gave the +5.6e−4 alone, and item 4 first said "ring-area band weights" without naming the hybrid against the assumptions' "nothing round the axis". (by hand; S8-i1 to S8-i4)

In plain words: one trip out and back loses everything the surface could not see; what rests depends only on what lands; and the number of lost directions is the same for every landing of this kind, so it is not what sets the switch.

## Why it matters for tests

- It separates two readings of Will's question of 12 November: as a count (answered by item 4) and as the hidden share of a given pattern (answered by items 1 and 5 for the round trip and the linear loop). C-090 is the same fact one level up, for the instrument in continuous time.

## What failed (from the source)

- "A round-trip operator mixes hidden loops back in over several ticks": the round trip alone never does (item 1); a medium among the places may (item 3).
- "The ratio of surviving wave to killed loops governs the switch and the ladder": as a count it is the same for every landing of this kind and governs nothing (item 4).
- "Mixing starts only at squares that touch the surface": holds when the surface records down and across arrivals separately (half proved, half checked to n = 7, n = 8 by the reviewer), not for the flat landing in general (S8f, S8g; refuted unconditionally by S8-g2-NEG).
- The statement that the switch is gain times the round trip's top value above one belongs only to C-044's linear loop, not to the store models, whose shared-out round trip has largest value one for every conserving landing (C-089 item 6).

## Proof status and limits

- Items 1, 2, 3a, 4 and 5 are proved by hand in the source and checked; 3a rests on Lean in `TheWall` (C-072 item 6). Item 3b and the four-heading walk (an agent's encoding; nothing about C-042's own walk) are checked only; general n is open.
- Not tested: the store models with a medium between trips, where the start can decide which resting state is reached.
- One flat slice where a lattice landing is named; nothing round the axis. No law, landing or medium is chosen. It gives no meaning to any item Will holds.
