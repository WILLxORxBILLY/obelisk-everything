# Review: own-target pilot (tracker #55)

```text
tracker: #55   owner: quintus-prime (second instance)   reviewer: starscream
reviewed: predictions and script at f8cb96c; results at 8540403 (the last commit touching this folder;
  worktree HEAD at review time 8b854d3, folder and its inputs clean)
date: 2026-10-27
verdict: PASS WITH CHANGES (8 findings). The counts are right and the core result holds. Three findings
  (F1-F3) concern what RESULTS §8 and the drafted SCOPE wording (§9) say beyond the run. Fix them before
  any of §9 is applied to SCOPE.md.
```

## What I did

- **Provenance.** `predictions.md` at f8cb96c hashes to `eb53eba2…` and `own_target_pilot.py` to `2e1e935e…`. Both match the run's first line and RESULTS. The run printed HEAD f8cb96c, the predictions' commit, the grid blob 5ec09901ab51, and only its own output as uncommitted. f8cb96c is the parent of 8540403 in the commit graph. Nothing in the folder, `20261027-real-motion-scope/` or `package/src` has changed since.
- **Undisclosed blurred scoring.** I looked for blurred scoring before the predictions and found none. In the owner's scratch, the planning scripts call `V.job` only with sigma 0.0. The smoke test ran 2 seeds and 1 draw, as disclosed.
- **Choice rule unchanged.** `tally` in the pilot matches v4's `tally` for candidate (b) line by line in every check and decision (`ok = m_ok and g1 and g2`, k_min(60), the three arms, the tie keys). It only adds reporting.
- **Controls.** My own parser compared the `[equal]` and `[decel_in]` blocks against `timescale-v4-output.txt`: 16 blocks each, 0 differences.
- **Reproduction.** I reran own_chord (factor 0.6) at blur 0.01, all three target directions, n = 2 and 5, ×1.0 and ×1.25, through the committed module. I used 3 workers, the grid with blob 5ec09901ab51, and an empty working directory. All 24 output lines are identical to `own-target-output.txt`.
- **Numbers checked by hand.** I checked every headline number against the output. These include 8/8/8 for every shape at 0.01 with five windows; 329 of 351; 210 of 314; 169 of 479 against v4's 33 of 475; and route 318/6/27. I also checked every Q0–Q7 range. The Q1 miss is 161 against a top of 160. The Q4 misses are 368 and 328 against 330 and 290. Q2 and Q5 each miss one bound (sector route arm 98.6% and 97.7% against 97%).
- **Part 2.** I spot-checked two rows' decade exponents and times (tent seed 4 `gradient`; sector seed 0 `gradient_x_departure`). The 1/2 and 3/2 exponents follow from the law (flow.py: under `gradient` the pull goes as the square root of departure; `gradient_x_departure` multiplies speed by departure). The table bears them out. The 1.7-fold and 5.2-fold figures are 3^0.5 and 3^1.5.
- **W-030 quote.** It is identical, character for character, to the `scope` field of W-030 in `theory/APPROVALS.jsonl`. "okay agreed" is its `verbatim`. SCOPE.md is untouched, and nothing is presented as adopted.
- **Adversarial runs.** I ran the off-route probes below. They took about 50 s each on 3 workers.

## The adversarial case: a target off every drawing's route

**Design.** Each run is a reviewer probe, not committed to beforehand. The worlds use v4's starts, the own_chord shape (P_k = H + (P_0 − H)·0.6^k) and the same noise draws, checks and tally. The target is H = start + L·(cos φ, sin φ) in the stand's (r, h) half-plane, with L ~ U(0.1, 0.6) and keys `starscream55|<mode>|seed|col`. The three columns are three independent target sets (their labels mean nothing). There are three variants:
- **off_out:** departure rises, so the stand moves against the rule.
- **off_in:** departure falls, any direction.
- **off_quad:** inward and downward only (dr < 0, dh < 0). These are the signs the scope's proposed rule-fit check (SCOPE §3.4) accepts. L is capped so the target's departure stays ≥ 0.03. The target's direction lies a median 10° from the nearest drawing's 5-look route direction (quartiles 3.9° and 21.3°, max 36.5°). For seed 0 the routes are at about −150° (sector), −130° (tent) and −124° (sweep).

**Results at 0.01, five windows, ×1.0** (cells of 480 per column; batches of 8 per column):

| variant | cells passing W, M, G1, G2 | batches naming a drawing | pooled names, route arm | pooled names, per-cell rate arm |
|---|---|---|---|---|
| off_out | 5 / 6 / 5 | 0 / 0 / 0 | – | – |
| off_in | 304 / 300 / 290 | 8 / 8 / 8 | sweep 8; sector 8; sector 7 | sweep 8; sector 8; sector 8 |
| off_quad | 415 / 410 / 415 | 8 / 8 / 8 | **tent 8; tent 8; tent 8** | **sector 8; sector 8; sector 8** |

Off_out is stopped at a hundredth, by G2: 5 to 9 of 480 cells pass G2. It leaks at 0.03 (five windows, ×1.0: 9 of 24 batches name a drawing).

Off-route settling *within the rule's own signs* is not stopped. More of those stands pass than true tent motion (415 against 320 of 480). Every batch names a drawing, and the pooled answer is the same in all 24 batches, yet the per-cell route answers are close to chance (64% "error"). The route arm names the middle route (the tent) and the timed arm names the sector, so the two arms disagree here too. 

Probe files: `review-probe-offroute.py` (script) and `review-probe-offroute-output.txt` (outputs of all four variants, with a header naming which script version produced each); the probe was not committed in advance of its runs.

## Findings, by severity

**F1 (major): RESULTS §8 and the drafted §9 wording rest on targets placed on the drawings' routes, and an off-route target contradicts §8.**
- §8 says: "A target off every route would show as a stand moving against the rule, the case the scope's rule-fit check addresses (§3.4), not tested here." That is true only for targets that move outward or rise (off_out above). An inward-and-downward target off every route passes the rule-fit check's sign test, the checks and the batch rule in 24 of 24 batches.
- **What the off-route answers are.** Per cell, neither answer follows the target's direction. Per batch, both are confident and drawing-specific: the route-only answer names the tent everywhere, the timed answer the sector everywhere.
- **Two drafted sentences are artefacts of the placement.** "By the direction of his target in the route-only answer" and "[the answers] disagreed only when it lay in the tent's [direction]" both follow from putting targets on routes.
- **Required:** delete or correct §8's off-route sentence. Qualify both §9 sentences with "for targets on a drawing's own route". Name the off-route inward-downward case as an untested, plausibly worse member of row 12's class, or run it under predictions of its own.

**F2 (moderate): the route-only result is expected by construction, and is listed as established.**
- **Expected, not circular.** E-a in the predictions says so: a chord between two points of route X departs from route X only by the route's bend. §8's "does not establish" list discloses it too. So nothing is hidden.
- **But it is still presented as a finding.** §1 ("so it reflects where his target happens to lie"), §8's "Establishes" bullet ("The route-only answer reflects the direction of the target") and §9 present it as something the pilot measured. It measures nothing about the checks.
- **Required:** move it from "Establishes" to "follows from the construction (E-a)".
- **Leave as is:** the timed answer's behaviour (sweep for tent-direction targets; it shifts to the tent at factor 0.8). That was a genuine test (K3).

**F3 (moderate): the drafted SCOPE §3.3 parenthesis and the row-12 text say more than the run shows.**
- **"Passed these checks about as often as the rule's own motion."** That holds for own_chord and own_route at 0.01. own_chord_08 passed 162–177 of 480 against true motion's 320/320/474, about half as often. At 0.03 own_chord passed five times as often as true tent motion.
- **"A drawing was named in every batch."** This holds only at a blur of 0.01 with six looks. own_chord_08 gave 0 of 8 at 0.03 and with three looks. own_chord at 0.03 with three looks also gave 0 of 8.
- **"Real behaviour of the kind the adviser's lenses expect."** The row-12 draft promotes the adviser's expectation to a fact about writers. RESULTS §8 itself says nothing here shows that writers settle.
- **Required:** state the blur and looks; give the range ("from about half as often to more often, by shape and blur"); and write "behaviour the adviser's lenses expect of real writers (#53; not observed)".

**F4 (minor): the prediction scoring labels are inconsistent.**
- Q1, Q2 and Q5 each have one stated range outside its prediction, but are marked "held".
- Q4, with two such ranges, is marked "missed".
- Score them on one rule, for example "partly held (one range missed)" for Q1, Q2 and Q5. The misses themselves are reported honestly and correctly.

**F5 (minor): "a quickly settling writer is passed more often than true tent motion (169 of 479 against 33 of 475)" is a property of the checks' definitions and the declared settling rate.**
- **G1 favours paths that are not at constant speed.** G1 rejects paths straight at constant speed, and the tent's route over six looks is nearly that. Any strongly slowing path passes G1 more readily. A first step with median 0.15 shrinking by 0.6 per look is such a path.
- **G2 is relative.** It asks whether the rule beats the line, so a path the line fits badly passes G2 easily: off_quad passed G2 in 470 of 480 cells.
- **Required:** word the comparison as conditional on the declared factor and step size, and add one sentence saying that G1 and G2 favour strongly slowing paths by construction.

**F6 (minor): the "8 of 8 batches" are 8 blur draws over one fixed draw of 60 targets and d* values, not 8 independent groups of writers.**
- The batch consistency therefore shows robustness to blur for that one target set. My off_in columns show the pooled answer set by the target set: different columns give different drawings, each 8 of 8.
- v4 inherits the same convention. §8 should say so where it reports "every batch".

**F7 (minor, informational): the own_route tent figure mixes two kinds of stand.**
- I split it by stand (0.01, five windows, ×1.0, per-cell rate arm):
  - The 40 stands held within the looks are named sweep in 210 of 281 decided cells and tent in 44.
  - The 13 never held, which are true tent motion throughout, are named tent in 33 of 33.
- The per-stand effect is stronger than "210 of 314" suggests. Report the split.

**F8 (trivial): small wording points.**
- RESULTS' header and STATUS line still say RESULTS.md and the output are uncommitted; they are committed at 8540403.
- In §7, "the gap shrinks by a fixed fraction per look" describes the exponential shape only; the stop-short shape halts abruptly.
- "never (run to 64/256)" is the law's consequence (departure falls as 1/t², so it reaches zero only as t grows without bound), not something the finite run shows. The text already ties it to the law, so this is borderline.

## Answers to the brief's specific questions

- **Do the predictions provably precede the run?** Yes, within what the record can show:
  - the commit graph;
  - the printed HEAD and hash;
  - planning that was noise-free only;
  - a byte-identical reproduction of a subset by the committed script.
- **Controls.** They match character for character (16 of 16).
- **Passes W, M, G1, G2, 8 of 8 at 0.01 with six looks, every shape and direction.** Confirmed from the output, and reproduced for own_chord.
- **Route-only answer.** Expected by construction, not circular. It is mislabelled as established (F2) and does not hold off-route (F1).
- **Timed answer.** Sweep for tent-direction targets: 329 of 351, confirmed.
- **own_route tent.** 210 of 314, confirmed (see F7).
- **The 0.03 comparison.** 169 of 479 against 33 of 475, confirmed; the wording should be conditional (F5).
- **Prediction scoring.** Honest in substance, inconsistent in labels (F4).
- **Part 2 exponents.** They follow from the law, are labelled as such, and the numbers check.
- **The drafted SCOPE wording.** It says more than the run shows (F1, F3).
- **W-030.** Quoted exactly.
- **Adoption.** Nothing is presented as adopted.

## What I did not check

- **Not rerun.** The other shapes (own_chord_08, own_route) and blur 0.03. I read their figures from the output; only own_chord at 0.01 was rerun. The controls were compared as text, not rerun.
- **Part 2.** Two rows checked, not all eighteen.
- **Planning.** The planning model's calibration and the noise-free planning outputs.
- **Provenance outside this folder.** v4's own provenance (its output is taken as reviewed under #43), and ADVICE.md (#53) beyond what RESULTS quotes.
- **The leftover-misfit report.** Whether SCOPE §3.3's report ("the best fit's leftover misfit is within / beyond what the measured blur explains") would flag off-route settlers. It is a reported field, not a gate, and I did not compute it.
- **The adversarial probe's own robustness.** It used one settling factor, one length range and one target set per column. Its numbers are a reviewer probe, not committed in advance.
- **Resources.** Memory was not measured. The runtime reported covers the whole process, including startup.
- **The tracker.** I did not read it (no tracker tool in this session); #55 is taken from the brief.

REVIEW: pass with changes (8 findings)

## Recheck (wording only), RESULTS.md at af0b0c1

Scope: RESULTS.md as committed at af0b0c1 against 8540403, read for wording only. I did not rerun anything. I checked every figure that F1–F8 added against the run's output, the probe output and my split.

**Closed as worded:**
- **F2.** Route-only naming is moved out of "Establishes" into "follows from the construction (E-a)". §1 says the same.
- **F4.** One labelling rule is stated and applied (Q1, Q2, Q5 "held except one range"; Q4 "held except two ranges"). Q3, Q6 and Q7 are in range.
- **F5.** The 169-of-479 comparison is now conditional on factor 0.6 and the first-step median 0.15. The roles of G1 and G2 are stated.
- **F6.** "8 blur draws over one fixed set of 60 targets" appears in §1, §4.1, §8 and row 12.
- **F7.** The split is quoted correctly: 40 held stands, sweep 210 of 281 and tent 44; 13 never held, tent 33 of 33; the 7 still stands decide nothing. It is attributed to the reviewer and not recomputed by the owner.
- **F8.** §7's signature is now limited to the exponential shape. "Never" is tied to the law.

**F3 closed:**
- Blur and looks are stated.
- The pass-rate range is given ("from about half as often to more often"). The figures check: 351–353 and 314–391 against 320 / 320 / 474; own_chord_08 162–177.
- "Real behaviour" has become "behaviour the adviser's lenses expect of real writers (#53; not observed)".
- The 0-of-8 settings are listed correctly.

**F1 closed in substance:**
- §8's false sentence is now marked as contradicted.
- The first §9 parenthesis separates targets on a route from inward-and-downward targets off every route.
- The probe is cited as a reviewer probe, not committed before it ran and not reproduced by the owner. The figures quoted from it are correct: 415 / 410 / 415, 24 of 24, tent and sector, 64%, median 10° (quartiles 3.9° and 21.3°, max 36.5°), off_out 5 / 6 / 5, and 9 of 24 at 0.03.

**Remaining:**
- **R1 (minor; the error is mine).** RESULTS §1, §8 and the row-12 draft say targets that move "outward or upward" were stopped at a hundredth. The probe's off_out variant was defined as *departure rises* (`dr + dh > 0`), not "outward or upward". My own F1 text above says "move outward or rise", and the owner took the wording from it.
  - Targets that rise while departure still falls were in the off_in variant. Its quartile directions run from 135° to 278°, which includes rising-and-inward directions. That variant passed: 290–304 of 480 cells and 24 of 24 batches at 0.01 with six looks.
  - The scope's proposed rule-fit check would reject rising stands, but the pilot's checks W, M, G1 and G2 did not.
  - Required: replace "outward or upward" with "away from the surface (departure rising)" in all three places.
- **R2 (minor).** The second drafted §3.3 sentence reads "for targets off every route (a reviewer's probe) they disagreed". That holds for the inward-and-downward probe (off_quad: tent against sector).
  - It does not hold for off_in, where the pooled route-only and timed answers agreed: sweep, sector and sector, apart from one route batch named the tent.
  - Required: write "for targets inward and downward but off every route". Agreement in off_in, from targets off every route, also supports the sentence's own conclusion that "agreement clears nothing".
- **R3 (trivial).** The header ("this version … uncommitted by the owner"), the Files list ("uncommitted") and STATUS ("this revision uncommitted") are stale. The revision is committed at af0b0c1.

**Overclaim check.** Nothing else overclaims. Nothing is presented as adopted, and SCOPE.md is untouched. The §9 drafted lines no longer rest on targets placed on the routes, except for R2's missing qualifier. Fix R1 and R2 before any of §9 is applied to SCOPE.md.

REVIEW: pass with changes (3 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-own-target-pilot/review.md
