# C-044 The loop: when a pattern switches on

```text
id: C-044
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/SurfaceLoop.lean, Obelisk/SurfaceBook.lean]
assumptions: [places send toward the surface in response to what comes back to them; the round trip from places through the surface back to places is a non-negative linear map T; the response g is zero at zero with slope γ there, never decreasing, bounded above, and with g(y)/y strictly decreasing; where stated, T is symmetric with a positive leading pattern]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. The loop is an agent construction on top of the surface conjecture (W-095) and his statement that the door stays open to feedback between interior and exterior dynamics (ledger `dec-20261110-door-open-interior-exterior-feedback`). Nothing here is adopted.

## Statement

Write e for what the places send, T for the round trip (out to the surface, sent back, received), f for anything the inside itself sends out, and g for how a place responds: e = g(T e + f). λ below is a bound on T: either a number with w·T ≤ λ·w for some strictly positive weighting w of the places, or a bound on T's quadratic form; for a symmetric T with a positive leading pattern it is the largest value of T.

**The surface, patch by patch.**

1. **The price of return.** To get R back from a patch that sends back a share ρ > 0, R/ρ must arrive, and the surplus R(1 − ρ)/ρ is exactly what the patch takes in. A patch that sends nothing back cannot be made to return anything at any price. (`return_price`, `no_return_at_zero_share`)
2. **Both parts are bounded by what arrives** when both are non-negative; on the bare surface line they need not be (−5 sent back with 15 taken in also balances an arrival of 10), so non-negativity is a real assumption. (`share_parts_le`, `parts_need_nonneg`)
3. **Which way the surface carries.** If a patch lets the inside's field Ψ out in the same proportion as it takes the outside's in, net inflow is (1 − ρ)(I − Ψ): the patch takes in when the outside presses harder than the inside and gives out when the inside presses harder. If instead the inside's field always leaves in full, that sign rule holds for every arrival only when the patch sends nothing back. (`netIn_reciprocal`, `pressure_reciprocal`, `pressure_tau_one_iff`)

**The loop.**

4. **Below threshold nothing sustains itself.** If γλ ≤ 1, the only state with no drive from inside is silence. (`no_switch`)
5. **Above threshold a pattern switches on.** Here the bound runs the other way: if some non-negative, non-zero pattern v comes back at least μ-fold from the round trip (T v ≥ μ v) and γμ > 1, a non-zero state exists. For a symmetric round trip with a positive leading pattern, with λ its largest value, a non-zero state exists exactly when γλ > 1. That state is positive everywhere when every place is coupled to the rest; it is unique when, in addition, every place has a positive overlap entry or a positive drive; and it is reached from every positive start when, further, g is continuous. (`switch_on`, `switch_on_iff_symm`, `fixed_pos`, `fixed_unique`, `attracting`)
6. **A driven loop is never silent.** With any drive from the inside, a non-zero state exists at every gain. (`forced_exists`, `forced_unique_pos`)
7. **Taking in raises the threshold.** If a surface sends back less at every patch, the largest value of the round trip is no larger, so the gain needed to switch on is no smaller. (`loopM_quad_mono`, `top_mono`, `onset_rises`)
8. **But only where the pattern lives.** The strict version of item 7 is false: making one direction's patches absorb more does nothing to a pattern that lives in another direction, where no patch contains surface points of two directions. (*Corrected 2026-11-12*: this read "because directions share no surface (C-041)". C-041 proves that casts in different directions share no point of the surface; whether they share a patch depends on how patches are cut, and that condition is needed. C-055 item 9. The theorem `strict_fails_across` is unaffected.) It is strict when the leading pattern actually reaches a patch whose share fell. (`strict_fails_across`, `top_strict`)

In plain words: a surface that mostly takes in is expensive to get a response from (item 1) and hard to start a self-sustaining pattern on (item 7). A surface that mostly sends back is cheap and easy. And patterns in different directions around the cone are independent of each other as far as the surface is concerned (item 8); if they are joined, it is the inside that joins them.

## Why it matters for tests

- Items 4 and 5 predict a threshold: no self-sustained pattern below gain times return equal to one, and one above it. How large the pattern is just above the threshold was not proved here; for one place it now is, and it depends on how the response bends at zero: a straight line, a square root or a square, all inside this record's class (C-051 item 1, *added 2026-11-12*). For many places it is still not proved. Item 6 is the rival signature: if the inside drives, the response is present at every level and rises smoothly.
- Item 1 predicts the cost of a response: the arrivals needed per unit returned are 1/ρ, so regions where little comes back should show more arrivals per response.
- Item 8 predicts independence across directions through the surface. Coupling observed between patterns in different directions is then evidence about the inside, but only after shared outside supply is controlled: two unlinked places that follow the same varying supply move together with no coupling at all (C-051, cautions; *added 2026-11-12*).
- A caution on reading items 4 to 6 from a steady record: a lit state with no drive, fitted with a straight-line loop that sees only the local slope, is read as driven from outside, or at most as exactly at the switch, and never as above it (at one place, the local gain at a lit state is at most one and can equal one; C-055 item 10, *added 2026-11-12, C-055*). Telling a self-sustained state from a driven one needs the outside input to change (C-051, `lit_looks_driven`; *added 2026-11-12*).
- Below the threshold, with this record's positive weighting of the places, the weighted total of a driven state has a ceiling, what a straight-line loop would give; it is loose near the threshold (C-051 item 2; *added 2026-11-12*).

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/SurfaceLoop.lean`, outside the core build, 123 declarations, no gaps, only the three standard axioms; `check/SurfaceLoopAxioms.lean`. Results and corrections: `records/runs/20261111-formal-edition/SurfaceLoop-RESULTS.md`.
- Four of the five scratch statements were corrected or came out weaker. The positive leading pattern is assumed, not proved. Only the largest value is compared in item 7 here; that every value in order compares is now proved in C-055 item 7 (*added 2026-11-12, C-055*). Only non-negative states are covered. "The state rises smoothly under drive" is not encoded.
- The threshold in items 4 and 5 belongs to the whole loop (gain times return passing one). It is not a threshold at any single place or patch: each place is assumed to answer in proportion when little comes back and to level off higher up. A place or patch that answers only once enough has arrived is outside these hypotheses, and what the loop does then is not proved here.
- Every result here assumes that arrivals at a patch add and that the patch sends back a fixed share of their sum. That is the encoding's choice, not a result; nothing is proved about arrivals that do not add. *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* that arrivals at a patch add is now also Will's answer. Asked "Does the surface add up what arrives by the two arms?", his answer was "Yes, it adds them" (ledger `dec-20261113-203-worker-msg-2012`; the label of a reply button, typed or clicked not shown), carried into the approved text by TC-040 (W-097). That the patch sends back a fixed share of their sum stays the encoding's choice.
- Open and his: whether a patch that takes in easily also lets out easily (item 3 gives both cases), and the form of the response g.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `SurfaceLoop` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

The linear core of items 4 and 5 is the Perron–Frobenius theorem (Frobenius 1912, read in the original), which, for the linear core only, also supports the "exactly when" without symmetry. Item 3 is related to Kirchhoff's law of radiation, which needs thermal equilibrium; this record has no temperature, so the relation is only one of form. Item 7's source was not found in the pages read and is unconfirmed. Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.
