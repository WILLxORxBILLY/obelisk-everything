# C-086 What the flat landing cannot see: arrival is a running total, and the blind patterns are exactly the circulations

```text
id: C-086
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/ShadowKernel.lean]
assumptions: [one flat slice through the centre line; the records' place lattice (C-057), places (i, j) with j ≤ i < n, i the band the arm down reaches and j the band the arm across reaches; unit place weights; the flat landing, in which every band of a place's stretch (bands j to i) receives the place's whole sending, an agents' reading of Will's what-if of 2026-11-10 about each place casting a shadow, not a ruling, departing from W-100's two points and W-098's even split; amounts sent by fixed places, nothing moving between places; nothing round the axis]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (`theory/changes/TC-044-the-model-as-he-holds-it.md`): he defines what the things are, mathematics determines what follows, and how the fields and the boundary behave is derived and tested, never picked. Source: `records/runs/20261114-foundations-onslaught/01_DEC_HODGE_SHADOW_KERNEL.md`, section S1 and the dictionary (session `22fdf85b`, filed under tracker #217), with its script `track1_verify.py` (checks S1-a, S1-b; 44 of 44 pass in that folder's `RUN-LOG.md`) and its reviews `reviews/t1_review.md`, `reviews/premise_A_review.md`, `reviews/recheck_track1.md`. `proved` means: item 1 is a Lean theorem (for whole-number patterns); items 2 to 4 are proved by hand in the source and checked in exact arithmetic by its script. **No landing is chosen, no law is chosen, and nothing is adopted.** No definition is motivated by Canonicle or any other application. This record is reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** Cut the cone through its centre line and cut the surface into n bands, with n + 1 cut points between and at the ends of them. A place whose arm across lands in band j and whose arm down lands in band i is drawn as an arrow along the surface, from cut point j to cut point i + 1. Every place is then exactly one arrow between two cut points, and every such arrow is a place. *Before*: a pattern of sending on the places, and a landing that lights every band under a place's stretch with that place's whole sending. *After*: at each cut point count what the arrows carry out minus what they carry in, and add these up from A outward; the running total at cut point k is what band k receives. A pattern the surface cannot see is one that, at every cut point, sends out as much as it takes in: a swirl. The surface reads the downhill part of a pattern and none of its swirl. The shape of the cone does not change; what is settled is exactly which patterns this landing loses.

## Statement

Bands k = 0..n−1, cut points c = 0..n; place (i, j) is the arrow a → b with a = j, b = i + 1. Flat arrival S_k(e) = Σ_{a ≤ k < b} e(a → b); divergence div_c(e) = Σ_b e(c → b) − Σ_a e(a → c).

1. **Running total.** S_k(e) = Σ_{c=0}^{k} div_c(e) for every band k, and Σ_c div_c(e) = 0. (`shadow_running`, `div_total`; Lean for integer-valued patterns, any number of cut points)
2. **The blind set is the circulations.** S(e) = 0 exactly when div(e) = 0: the patterns the flat landing cannot see are the cycle space of the complete graph whose vertices are the n + 1 cut points and whose edges are the places. Its dimension is n(n−1)/2; the landing's rank is n. (by hand from item 1; check S1-b, exact, n = 2 to 10)
3. **Spanned by triangles.** The blind set is spanned by t_{abc} = (a→b) + (b→c) − (a→c), a < b < c: two stretches that abut cannot be told from the one stretch that is their union. (by hand; check S1-b)
4. **In the language of a Hodge split** (bare linear algebra on the lattice): the places are the 1-cochains of the full simplex on the cut points, the flat landing reads exactly the gradient part, the harmonic part is zero, and its kernel is exactly the circulation part. A records' (+, −, −, +) unit square is the difference of two triangle boundaries sharing a surface place. (source, "The dictionary")

In plain words: under this landing the surface keeps how much flows downhill past each cut point and forgets every swirl.

## Why it matters for tests

- It is the exact statement of what one candidate landing forgets, and it is the input to C-087 (how this blind set meets the Two-points one) and C-088 (what a round trip forgets).
- The flat landing does not conserve the amount sent (a place is counted once per band); the landings that do are in C-087 item 4.

## What failed (from the source's own "What failed" and review logs)

- "Circulation" here is a pattern of amounts on the places, on the graph whose vertices are cut points. C-050's loops are currents along links between places, on the graph whose vertices are places. The two share a word, and nothing more has been shown (corrected after the source's premise review).

## Proof status and limits

- **Lean.** `theory/proofs/lean/Obelisk/ShadowKernel.lean`, outside the build root; `lake build Obelisk.ShadowKernel` and `lake env lean check/ShadowKernelAxioms.lean` in `theory/proofs/reproduce.sh`. The report prints 9 declarations (environment scan), every one on `propext`, `Quot.sound` and at most `Classical.choice`; `records/runs/20261114-baseline-records/RESULTS.md` has the build. Lean covers item 1 for whole-number patterns only; items 2 to 4 are by hand and checked. The identification of C-057's places with arrows a → b, and so of the Lean sum with the flat landing on the place lattice, is by hand: the Lean statement is about a bare integer pattern `e : ℕ → ℕ → ℤ`, zero unless a < b, and it also covers k = N − 1, which is not a band (harmless). (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 9):* the identification was not named as by hand.)
- **One flat slice, unit weights, the flat landing.** Nothing round the axis. Which landing the theory uses is not decided here; Two points is the records' encoding of approved text (W-097, W-098, W-100), the flat landing is the agents' reading of a what-if.
- This is a statement about an encoding. It gives no meaning to any item Will holds.

## Known law

The split of a 1-cochain on a complete graph into gradient and circulation parts, and dim of the cycle space E − V + 1, are classical (discrete Hodge theory); named for orientation only.
