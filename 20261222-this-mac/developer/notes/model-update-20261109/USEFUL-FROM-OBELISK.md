# What obelisk-theory gives our model for measurement and the minimal law

Agent-written 2026-11-09 (CST). Billy's order, 2026-11-09: "see if it fills in any of the gaps we're still missing in terms of measurement options and the minimal law. again, your mandate is not to sit there and look at obelisk and say omg this needs updating or that is a confliction. we're finding out what's useful to our model here. when, if ever, it is time to totally reconcile the two, i'll handle that".

So this file lists only what is useful. It lists no conflicts and recommends nothing for Obelisk.

**Sources.**
- The repository: `/Users/wrm/Developer/obelisk-theory`, cloned read-only, HEAD ef50064 (2026-11-09 00:28 CST). Its theory is the same as the 11-08 zip; only housekeeping changed.
- The two full search reports:
  - `notes/model-update-20261109/obelisk-search/M-measurement.md` (measurement);
  - `notes/model-update-20261109/obelisk-search/L-law.md` (the law).
- "Checked" below means I opened the cited line in the repository and it says what is claimed. The rest is as the search reports it.

## 0. One key turns Obelisk's coordinates into ours

Obelisk's cells sit outside the cone (W-016, W-018), which is where our reality's cells are. So positions translate directly, with no reflection. The arithmetic is the searches'; I checked the Lean definitions it rests on.

| Obelisk | Ours (R9) |
|---|---|
| 1 − h | depth D |
| \|x\| | lean ρ |
| departure d = \|x\| − (1 − h) | ρ − D. The gap to the setpoint is d/√2, and σ² = d(d + 2D). |
| `halfWidth p` = arccos((1 − h)/\|x\|) (`theory/proofs/lean/Obelisk/Wedges.lean:197`, checked) | the cell's window, α = arccos(D/ρ) |
| `segA h d` = (1 − h)/((1 − h) + d) (`CircleSegment.lean:28`, checked) | D/ρ = cos α |

## 1. For the measurement map

**1a. Your own rulings, from October.**
- Measure from A, then triangulate. "We can use distance from A as the way to measure and then triangulate our way to "3" (W-022, 2026-10-22, `theory/APPROVALS.jsonl` line 57, checked; the row elides his first word). This is R9's construction: from A to the setpoint, then the gap.
- "We can still measure distance from the surface even if that isn't the reference point" (W-023, line 58, checked). This is the gap.
- A test that any depth reading must pass: "If X includes Y, X cannot sit strictly above Y. Ties and incomparables are allowed. Upside-down is the only fail." His words, as quoted in `design/PROGRAM-DESIGN.md:201` with Discord message 1555939319540097085 (checked).
- What activation means: W-082 (2026-10-30): how strongly cells recognize A, "friction against or contribution towards the salience of the A". This is the activation of R7, kept separate from stance and from persuasion.

**1b. Exact formulas, already proved in Lean.** Given a coded cell, these turn its position into R9's quantities with no further choices.
- The window, α = arccos(D/ρ): `halfWidth` (checked).
- Whether two cells' windows miss each other: `WedgesApart` (`Wedges.lean:261`, checked), which is the negation of R9's overlap test, and `wedge_inter_wedge_eq_empty` (line 268, checked).
- For cells whose windows miss each other, gaps simply add: `unionGap_union` (line 442, checked).
- The share of the order on a cell's side of its dividing line is (α − sin α cos α)/π: `interior_share_single` (`CircleSegment.lean:632`, checked, with segA = cos α).

**1c. A coding procedure that has already run.**
- The ratification reader's codebook (`records/runs/20261022-ratification-reader/PROTOCOL.md`) codes four things from text: height, two direction items (which give θ on the compass), departure, and stance kept separate from departure.
- Before a reader may code, it must pass a gate, including probes that catch a reader scoring approval instead of departure.
- It ran once. Re-read wobble was 0.061 of cone height for height and 0.358 steps for departure (`records/runs/20261028-direction-check-run/RESULTS.md:469-470`, checked).
- For depth on its own, a "revision impact" rubric measures our vertical axis directly (`records/runs/20261022-height-measurement/REPORT.md:71-124`, per the search). It was proposed, never run.

**1d. Test apparatus, ready to reuse.**
- **Controls** (`design/PROGRAM-DESIGN.md` §5, per the search): the A-swap, known-false controls, frozen hashes and the four-way verdict.
- **A qualification design for activation:** six case contrasts (`research/threads/measurement.md:41-48`, checked). One example: opposed and supportive cells both high in A-salience. That tests R7(b), activation separate from stance.
- **A known-false witness:** a two-player game in which no estimator built only from effects can be right (line 117, checked).

**1e. Staleness.** One randomized design delays truthful feedback to one arm, which makes a picture stale on purpose (`research/threads/mechanisms.md:30`, checked). It was never run.

## 2. For the minimal law

**2a. What Obelisk already rules out as a law choice.** Obelisk chose no law of motion (W-050, his verbatim "The second") and keeps activation given from outside (W-055). So nothing in Obelisk competes with our law. It supplies parts.

**2b. Parts that fit R1 to R9.**
- **Your Stokes remark, with a proof.** In a run record of 10-23, his words "also I just saw this stokes theorem wow this is very close in some ways to what we're trying to do" are quoted beside his triangulation words (`records/runs/20261023-measurement-from-a/PACKET.md`, lines 9 to 12, checked). The packet proves that Obelisk's gap can be read from A, direction by direction, as a flux. That is a forerunner of R8.
- **The condition that keeps the asymptote.** `positive_gap_barrier` (September archive: `origin/origin-2026-09/founding-downloads/Archive/obelisk-proof-2026-09-20_072235/workstreams/17-dynamics-certificate/DynamicsCertificate.lean:85`, checked). If the gap closes no faster than a rate proportional to the gap, the gap stays positive.
  - Our law must meet this to keep R4 and R9(d), "the edges never really meet".
  - The search reports that runs in which speed equals the pull reach the surface in finite time.
- **Quiet is maintained, not reached.** His ruling in C-036 (`theory/conjectures/C-036-quiescence-is-maintained-configuration.md:20`, checked): "Option A is the right answer. people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down."
  - In the repository's text, a cell whose loop stops leaves; it does not settle onto the surface.
  - This fits R8(b): what the cell registered stays in the order.
- **Memory lives in state.** TC-016 and TC-018 (`theory/changes/`, present) put memory in the state, not in position. TC-018's gap integrand, ½(R² − c²), is σ²/2: twice R9's triangle area.
- **A cell acts only on what it senses.** `theory/formalization/draft/Controller.lean` (present, a draft outside the build). This is R3: a cell acts on its picture.
- **Stigmergy: cells couple through a shared state, not cell to cell.** The repository's text: "Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open." (`sources/primary/later-current-position.md:259`, checked.) This is how cells can act on each other through the order, with no signal from it (R2, R8).

**2c. The smallest law these allow.** This is the search's sketch (`L-law.md` lines 289 to 302), with each line tagged by its source. It is a draft for the next step, not a result.

```
state of cell K in reality: q_K, s*_K, gap g_K, picture Π_K, activation a_K, trace   [R9; W-022/W-023; TC-016]
order:   dQ/dD = inflow from reality >= 0, deposited by cells' work                 [R8(b); R2(b); stigmergy]
field:   E(q_K) from Q and A's imprint, by Gauss; felt with weight a_K in [0, 1]      [R8(a),(f); W-082; W-055]
picture: Π_K changes only by signals from cells whose windows overlap K's,           [R3; R7(c),(d); R9(b); Wedges]
         at most min(I(F; O_J), π_K), used only if K takes J for persuadable
move:    K acts on (Π_K, E(q_K)) alone; clock ds = a_K dt; dg_K/ds >= -k g_K         [Controller.lean; positive_gap_barrier]
level:   g_K * |A s*_K| = σ_K²/2, so on a level closing the gap deepens the setpoint [R9(d)]
exit:    a cell whose loop stops leaves reality; what it registered stays            [C-036; R8(b)]
```

## 3. What Obelisk does not fill (still open for us)

- **What the field E is and what content ρ counts** (R8). Obelisk has no conserved current and no Gauss law.
- **A law for pictures and persuasion.** There is nothing beyond stigmergy, which is stated, not formalised. Obelisk adopted no measure of persuadability or persuasiveness.
- **Information preservation, and P-S** (whether cells learn the order only from other cells). Nothing on either.
- **A deterministic way to generate the order's content from an axiom stated in plain language.**
  - His requirement is on record (L18, 2026-09-30).
  - No method was chosen.
  - A propositional bridge exists only once the axiom is written in logic.
- **A qualified instrument for any coordinate or for activation.** The reader above has measured wobble but was never qualified to the reliability bar.
- **A way to infer a cell's setpoint from data.** The search reports that cells settling short of the surface could not be told apart by position alone (M-measurement.md M2.11). Setpoints may need behaviour over time, not one snapshot.
- **A measure of staleness.** The delayed-feedback design was never run.
- **Real data for any law.** Real text is on hold in Obelisk (W-058, per the search).
- **The cone's shape (D-5).** Obelisk's Lean is round only.
