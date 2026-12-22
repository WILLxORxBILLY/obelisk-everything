# C-091 The reflected share of one model boundary: one formula, its sharp limit, and how it moves with contrast and thickness

```text
id: C-091
status: open
approval: W-106
aliases: []
claim-map: []
lean: []
assumptions: [one wave field in one dimension, ψ'' + k(x)²ψ = 0, with k² = k_out² + (k_in² − k_out²)/(1 + e^(−2x/L)) (one particular smooth step of thickness L between an outside wave number k_out and an inside wave number k_in, both real and positive); a wave arriving from outside; nothing fills cells and no surface stores; this is a candidate picture of a boundary, not a law of boundaries and not Will's]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044): how the boundary behaves is derived and tested, not picked. Source: `records/runs/20261114-foundations-onslaught/02_COUPLED_CONE_INTERFACE.md`, Part A sections E1 to E4 (E1 to E3 for items 1 to 4, E4a and E4-NEG for item 5; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 11):* this first said "Part A sections E1 to E3") (session `22fdf85b`, filed under tracker #217), script `track2_verify.py` (97 of 97 pass in `RUN-LOG.md`; checks E1-a to E1-f, E1-NEG, E2-a to E2-e, E3-a to E3-c, E3-NEG). **Status `open`:** the formula (item 1) is the classical Epstein layer result, checked here against three independent integrations and a second exact form, not rederived in the source; items 2 and 3 are proved from it. **No law of the boundary is chosen; nothing is adopted.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** *Before*: the boundary as a sharp line, where a wave bounces or goes in by the step rule. *After*: the boundary has a thickness L over which the wave's character changes smoothly from outside to inside. A thin one reflects like the step; a thick one lets the wave through almost untouched, faster than any power of the thickness. More contrast reflects more; matched sides reflect nothing. What is not reflected goes in or is used up inside, and the parts always add to the whole.

## Statement

1. **The share (classical; checked).** R = sinh²(πL(k_in − k_out)/2) / sinh²(πL(k_in + k_out)/2), and T = 1 − R. The source proves that a reviewer's Gamma-function amplitude reduces to this for real k (E3c) and checks the formula against an independent integration on 48 cases to 8e−12 (E1-a); the orchestrating session's own integration agrees to 3·10⁻¹³ (that figure is reported in `records/runs/20261114-foundations-onslaught/00_EXECUTIVE_BREAKTHROUGHS.md`, line 90, not in `02_`; *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 11)*: this first gave it without saying where it is from). A third integration, by alpha-trion for the correction of 2026-11-14 (DOP853, rtol 1e−12, from a pure transmitted wave deep inside back to the outside), agrees to 1.0e−12 to 1.7e−12 at (k_in, k_out, L) = (0.05, 1, 1), (0.2, 1, 1), (3, 1, 1), (10, 1, 1); `records/runs/20261114-baseline-records/RESULTS.md` has the script and its output.
2. **Limits (proved from item 1).** As L → 0, R → ((k_in − k_out)/(k_in + k_out))², the sharp step's squared contrast; as L → ∞, R = e^(−2πL·min(k_in, k_out))(1 + o(1)).
3. **Monotone (proved from item 1).** With a = πL/2, u = a(k_in − k_out), v = a(k_in + k_out): ∂_{k_in} log|R| has the sign of k_in − k_out, so R rises with the contrast on either side of the match; ∂_a log R < 0, so R falls as the layer thickens; R = 0 at k_in = k_out. At fixed L, R < 1 for every k_in > 0 (since |u| < v), but R → 1 as k_in → 0⁺ (at k_in = 0, u = −v): on the side k_in < k_out, R rises toward 1 as the inside's wave number falls, and its supremum there is 1, not attained. On the side k_in > k_out, sup R = e^(−2πLk_out) < 1, approached as k_in → ∞ and not attained. (E2-a to E2-e; no violation in 19,890 random cases by the reviewer)

   *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 1):* this item first said "at fixed L, sup R = e^(−2πLk_out) < 1" with no restriction on the side, which is false. The slip is also in the source's claims table (`02_COUPLED_CONE_INTERFACE.md`, line 52); the source's body (line 127) states both limits correctly. Recomputed by alpha-trion's own integration of ψ'' + k(x)²ψ = 0: at k_in = 0.05, k_out = 1, L = 1, R = 0.7098717472 (the formula agrees to 1.1e−12), against e^(−2π) = 0.0018674; at k_in = 10 on the other side, R = 0.0018674427, equal to the bound to ten digits (the formula puts it below by about 10⁻¹⁵). In plain words: a layer of fixed thickness never reflects everything, but it comes as close as you like when the inside's wave number falls toward zero; only when the inside is the faster-turning side is there a ceiling below one.
4. **Conservation (proved).** For real k, R + T = 1 (constant flux j = Im(ψ̄ψ')); with an inside that uses up energy, R + T + A = 1 with A = ∫Im(k²)|ψ|²dx/(k_out|A_inc|²). The naive complex continuation of the sinh² form is not exact (off by 1e−4 to 2e−3); the lossy share is a Gamma-function formula derived by the reviewer and checked numerically, not rederived. (E3, E3c, E3-NEG)
5. **No sign from wave physics.** ψ ↦ cψ leaves R unchanged, so R depends on energy only through a law E ↦ (k_in(E), L(E)) for how the inside answers; d log R/dE = 2[a(coth u − coth v)k_in′(E) + ((u coth u − v coth v)/a)a′(E)], and simple laws give either sign. (E4a, proved; E4-NEG)

In plain words: for this one smooth step, reflection is one formula; more contrast reflects more, more thickness reflects less, matched sides reflect nothing, and whether taking in energy makes it reflect more or less is not a fact of waves but of how the inside answers.

## Why it matters for tests

- It is one derivable answer to "what is reflected and what is transmitted" (approved text section 2 since W-105: the balance at the boundary is to be derived from governing equations). C-092 uses it.
- The sign of the feedback is exactly the open constitutive question; one candidate closure (a double-well structure field whose kink is the layer, E4b) gives a rising R, with its energy, coupling and measure all chosen.

## What failed (from the source)

- The pasted brief's "dR/dE > 0 is an exact feedback sign" of wave physics: false (item 5).
- The source's own first wording called the thickness rule of the candidate closure "not picked by hand"; it is one chosen closure.
- "The fold's squaring rule explains why the outside is an irreversible projection of the inside": not supported in either encoding; the identity holds for any operation that undoes itself (E7a, E7d).

## Proof status and limits

- Not in Lean. Item 1 is classical and checked; items 2 to 5 are proved by hand from it in the source.
- **Scope.** One wave in one dimension crossing one particular smooth step in its wave number. Not a law of boundaries in general, not round the axis, not in two or three dimensions, and not tied to the records' trunk. "Absorbs" in W-095 is read here as everything not reflected; which reading is meant is Will's. It gives no meaning to any item he holds.

## Known law

The reflection coefficient of the Epstein (Eckart) layer is classical (Epstein, 1930; a standard exactly solvable case in texts on wave scattering), named from memory for orientation only and not read at a source for this record.
