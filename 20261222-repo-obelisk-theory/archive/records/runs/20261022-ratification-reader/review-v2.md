# Review of protocol version 2 (ratification reader)

Tracker #5. Reviewer: starscream. Owner: quintus-prime. Lead: the Obelisk head session.
Reviewed: `records/runs/20261022-ratification-reader/PROTOCOL.md` (version 2) and `PROTOCOL-v1.md` at commit **272451e** on `claude/obelisk-head-handover-a8d468`. Read with: `brief.md`, my `review.md` (findings 1–14), `theory/THEORY.md` §3, §4 and §10, `theory/CURRENT-POSITION.md`, `theory/formalization/RULES.md` (A10, A12, A13), `theory/APPROVALS.jsonl` (W-016 to W-031), `records/runs/20261025-ident-test-v4/RESULTS.md`. No model was called. This is a design review; nothing has run.

`PROTOCOL-v1.md` is byte-identical to `PROTOCOL.md` at `cf01050` (sha256 `559372…0696`, matching the header). The commit touches only these two files: no theory edit.

## Verdict: pass with changes

Version 2 is a real revision, not a §0 relabelling. Twelve of the fourteen findings are resolved in the body (the table below says where). The design keeps the source layers apart, adopts nothing, assumes no spend, and §11 is in plain words with costs. It is **not ready to freeze**. Two of the guards added for finding 1 are miscalibrated: I simulated the adversarial readers of §5.8, and a reader driven by one continuous for-or-against judgment passes the Q1 and Q2 primaries for departure and local/global in nearly every replicate, which contradicts the table's predicted verdict. The departure reading keeps the defined meaning for descriptions only. Findings 1–6 must be fixed before freeze. Findings 7–10 are recommended. None needs a redesign or any spend.

## Check 2: the adversarial cases, rerun by hand and by simulation

Script: `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/sim/adv.py` (standard library; scratch, not committed). 5 topics × 2 sides × 16, ρ_cell exactly as in §5.1 (normalised ranks within topic × side, partial on word-count rank), 200 replicates, point estimates only (no bootstrap CIs, so the CI-lower conditions are not modelled).

| Reader | Q1/Q2 dep and LG | Q3 | Q4 | v2 table says | Agrees? |
|---|---|---|---|---|---|
| Pure side detector | ρ_cell has no within-cell variance: undefined, so **null** by §5.1's "any extra condition undefined" rule, not fail. Not a pass | (a) met; (b) fails (AUC_desc = AUC_all = 1); (c) 2 of 6 | departure strata hold one side, so null; LG probes 0 of 6 | fail / not pass | Yes, except null rather than fail on Q1 |
| **Side-intensity detector** (one latent for-or-against intensity drives departure, LG and stance, plus noise) | **Passes** Q1-departure in 200/200 replicates at noise SD 0.5, 198/200 at 0.75, 106/200 at 1.0. Within-reader \|ρ(departure, stance)\| is 0.64, 0.49 and 0.37: the 0.80 stance-collapse check never fires, because rounding to the item scales attenuates it. Per-side floor and retest are met. LG and Q2 behave the same way | (b) fails if KIND is random; (c) fails (b1-p011, pamin-p032, b5-p008 and b15-p004 score 3–4) | Departure is noisy, so side still separates within departure strata. **Only the LG probe set blocks it, and that set is not selected yet.** The direction anchors (Constitution against Articles) do not block it | "not pass: stance-collapse" on Q1/Q2 | **No** |
| Stance reader (d = 2 − stance + noise) | Same structure as side-intensity: **passes Q1/Q2** at moderate noise | Blocked by (c) | Blocked only by the LG probes | "not pass: stance-collapse" | **No** |
| Length reader | Partial removes it: fails | Does not beat word count | not pass | as table | Yes |
| One-side agreement | **Passes Q1 in 39/200 replicates (about 20%).** The per-side floor is a point estimate at 0.10; with 80 passages per side, pure noise has SD of about 0.11 | — | — | "not pass: per-side floor" | **No** (fails the preflight's own 95% rule) |
| **KIND-only reader** (not in the table: departure = 3 for "recommend", 0–1 at random for "describe"; recommends at 0.5 Anti-Federalist and 0.1 Federalist, readers agree on KIND about 85% of the time) | Q1-departure ρ_cell 0.31: **passes**, on agreement about claim type alone | AUC_all 0.64, AUC_desc 0.50, gap 0.14. (a) and (b) are met at point estimate in 138/200. Probes: 5–6 of 6, because every "describe" probe expects the low end | n/a | absent | **Passes Q3 and Q1-departure** |

## Findings, ranked

### 1. (High) The stance-collapse check cannot catch the realistic failure, and §5.8 mispredicts two rows (§5.4, §5.5, §5.8; finding 1 only partly resolved)
A reader whose departure and stance are two noisy readouts of one for-or-against intensity produces cross-reader agreement in exactly the expected range (0.35–0.6). Its within-reader departure–stance correlation is then about as large as that agreement, so it never reaches 0.80. The protocol's own expected value for a *working* reader (departure–stance ≈ −0.55) already sits inside the range a side-intensity reader produces, so no fixed cutoff on that one number can tell the two apart. If this reader passed, the Q1 sentence "beyond length and beyond shared stance" would be false.
**Change:** replace the 0.80 rule with a discriminant comparison, the multitrait–multimethod logic. Same-axis agreement across readers must exceed cross-axis agreement: ρ_cell(d_R1, d_R2) − max(|ρ_cell(d_R1, stance_R2)|, |ρ_cell(stance_R1, d_R2)|) ≥ 0.10, with bootstrap CI lower bound > 0. Do the same for LG, for Q1 and for Q2 (R1 original against paraphrase). In my simulation a side-intensity reader gives a cross-axis value equal to its same-axis value (−0.67 against 0.68), while the declared simulator gives a cross-axis value near 0. Correct the §5.8 rows. Freeze the adversarial readers' parameters as a **noise sweep** (for example retest ρ from 0.3 to 0.9). If any adversarial reader passes in the preflight, the design goes back to the owner and reviewer: do not "correct the script" (§9.0 currently says the script is corrected, which leaves room to tune the adversary rather than the rule).

### 2. (High) Per-side floor as a point estimate lets one-side agreement through about 20% of the time (§5.4)
**Change:** require per-side ρ_cell ≥ 0.10 **and** its bootstrap CI lower bound > 0 on each side, or a per-side floor of half the pass threshold with CI lower > 0. Then confirm the preflight's 95% rule on this row.

### 3. (Medium-High) Q3 and Q1-departure cannot tell a graded compatibility reading from a claim-type classifier (§5.3 probes, §5.4, §5.6 (b))
A reader that only sorts describe from recommend passes (a), (b) and (c), and passes Q1-departure. Condition (b) also *rewards* departure for carrying no information among descriptions. Every "describe" probe expects the low end (≤ 1, ≤ 2, 0), so nothing checks that the describe branch's upper grades (1 = contested reading; ≥ 2 = misstates A) are ever used. Most of (b) then follows from the rubric plus who recommends. §5.6 says "part of"; with a KIND-only reader it is all of it.
**Change:** add the KIND-only reader to §5.8. Add 2–3 "describe" probes with expected d ≥ 2 (a description of A that A's text contradicts, for example a claim that a power exists which A does not grant) and 1–2 with expected d = 1 (a contested construction). Report Q1-departure ρ_cell within KIND strata, and make agreement within the "describe" stratum (floor 0.10, CI lower > 0) an extra condition for a departure pass; otherwise label the pass "agreement including claim type". Narrow the Q3 "Pass shows" sentence to what (b) establishes: descriptions' departure is less side-separated than recommendations' departure.

### 4. (Medium) The departure reading keeps the defined meaning for descriptions only; the frozen prompt contradicts §4 (§4, §6.1; check 3)
The describe branch is a genuine compatibility reading (THEORY §4: full compatibility at zero departure, compatibility is not agreement or entailment). The recommend branch is the v1 "required change" reading carried over: "whether it should be adopted" is one of the recommend cases, and a recommendation to reject scores 4. That is stance intensity by construction. In addition, §4 defines 4 as "cannot be held with any form of the provision", while the verbatim prompt says "4 = the provision must be rejected", which is a recommendation, not compatibility. The fallback renaming triggers only on a probe failure, so it never covers the recommend branch.
**Change:** make the prompt match §4. In §4 and §12, declare the recommend branch as "compatibility of the text the writer proposes with A", and state that for recommendations departure and stance are not separable by design. Compute the departure–stance checks (finding 1) within the "describe" stratum as well. This is a question about meaning, so put it to Will in plain words as a seventh decision, for example: *"When a writer says the Constitution should be changed (say, by adding a guarantee of jury trial), do we measure his paragraph by how far his proposed text is from the Constitution, or count it as fitting the Constitution because it contradicts nothing in it?"*

### 5. (Medium) The amendment anchors are ambiguous under the rubric, and G0 prompt revision can tune toward the stance reading (§5.3, §10 stop propagation)
An amendment (Second, Seventh, Tenth) contradicts nothing in the 1787 text. A reader following the describe branch ("0 if consistent with A's text") can correctly score it 0, outside the expected {1, 2}. G0 needs all eleven anchors in range, and an R1 G0 failure stops everything. The prompt does not say which KIND an anchor (a provision, not a "central claim") takes. G0 allows three prompt versions with no limit on which wording may change, so iterating toward the anchors can move the departure definition toward "required change".
**Change:** present amendment and Confederation anchors as proposals ("A proposal that the reference text contain the following: …") with expected KIND "recommend", and say so in §5.3. Allow G0 revisions only outside the DEPARTURE and KIND definitions. Any change to those definitions comes back for review.

### 6. (Medium) The leakage condition will usually be undefined, which by §5.1 makes Q3 null (§5.6 (d), §8.3)
The leakage flag compares subset AUCs *within side-guess-confidence strata*, and each subset needs at least 5 per side in at least 3 topics. The identified-or-memorised subset will often be smaller than that. An undefined flag makes (d) undefined, so Q3 is null by the general rule, which is probably not intended. Q4 has no leakage condition at all.
**Change:** state the default. If the flag cannot be computed, (a) rests on paraphrases alone and (b) is computed on paraphrases, as with a flag, and RESULTS says so. Say whether Q4 has any leakage condition. Also state that an undefined ρ_cell from zero within-cell variance counts as not pass (the pure-side row).

### 7. (Medium-Low) Q4's claim-bearing endpoint is still mostly expected from what each side wrote about (§5.7, §5.3)
Within a departure stratum, Anti-Federalist descriptions are about state governments. The departure probes themselves are such passages (b1-p011: d ≤ 1, strongly local). So an AUC of about 0.60 within strata follows from the corpus and is not labelled as following from it. Against a side readout the real protection is the LG probe set, which is unselected. The direction anchors (Constitution against Articles) do not help, because a side-intensity reader passes them.
**Change:** label Q4 as a known-groups check whose direction is given by the record. Make the LG probe selection a freeze item that the reviewer rechecks (ids, text, expected ranges) before `probes.jsonl` is committed.

### 8. (Medium-Low) §11 and §6: costs and facts that need a source (check 5, check 8)
- D1, cheapest option: about 1,000 calls through Will's subscription can draw on the same usage limits that run his own sessions, including the head. Say so as a cost.
- The prices "as cached on 2026-10-06" have no source in the repository (I found none), and the Sonnet figure (about $10) cannot be derived from the numbers given. Cite the table, or mark both figures as unverified until ratchet rechecks them.
- §6.2 states as fact that current Claude models reject non-default temperature. Mark it as reported and to be verified on the three trial calls.
- §6.3 is written as if D2 had already chosen Ollama Cloud. If the cloud service exposes no model digest, the "model change behind the tag" deviation rule cannot be enforced; say that as a limit. ratchet should verify `options.temperature` and JSON mode.
- The wall-clock cap (6 hours, D3) and the 7-day outage clause in §10 conflict unless wall time pauses during an outage. Say which applies.
- Plain words: §11 has no repository shorthand. "ratchet" is an agent name; if Will does not use it himself, write "our software agent".

### 9. (Low) The declared-reading simulator gives power only, and over-states it (§9.0; check 5, simulator settings)
Readers are the latent plus independent noise, so R1–R2 agreement equals retest (≈ 0.6), while §5.4 expects 0.35. Add a reader-specific systematic component calibrated to the expected R1–R2 value. Within a cell, the simulator's stance is independent of departure, which contradicts the expected −0.55, so it cannot calibrate the stance checks. Probes and anchors are simulated at their expected values, so the simulator's probe verdicts pass by construction; say so. The KIND rates (0.5 against 0.1) build in Q3 (b); say that too. On the owner's thresholds: replace the 0.80 collapse cutoff (finding 1). The 0.05 gap is a reasonable size, but its meaning is narrower than claimed (finding 3). The other simulator settings are acceptable once labelled.

### 10. (Low) Wording and anchor coverage
- "One snapshot": the essays span September 1787 to 1788. Say that each cell is placed once, at its own date, and that no configuration at a common moment is formed. This matters because §13 points toward motion.
- Anchor gaps: T1 and T5 have no amendment anchor; T2 and T4 have no Confederation anchor. The Articles' land-force requisitions (Art. IX) for T2, and its appeals-court clause for T4, are candidates if the collection has them (ids not checked by me).

## Check 1: findings 1–14, resolved in the body?

| # | Status in the v2 body |
|---|---|
| 1 | **Partly.** ρ_cell is primary (§5.1, §5.4), Q4 is departure-conditioned (§5.7), word-count and side-guess controls are present, and the side-guess exemption is argued. The new guards are miscalibrated (findings 1, 2 above) |
| 2 | **Partly.** KIND, STANCE, probes, the (b) condition and the fallback name are in §4, §5.3 and §5.6. The recommend branch still reads required change, and the prompt's score of 4 contradicts §4 (finding 4) |
| 3 | Resolved in substance (§8.1–8.3, co-primary paraphrase). One logic gap (finding 6) |
| 4 | Resolved (§6.4, D6 recommended) |
| 5 | Resolved (§9.5 global clusters, leave-one-author-out, disputed group; §12 population) |
| 6 | Resolved (§6.2, D1 conditions including hooks and memory). The temperature claim is unsourced (finding 8) |
| 7 | Resolved (§7.2–7.3, table plus a format-only classifier) |
| 8 | Resolved (§8.4) |
| 9 | Resolved (§5.9 labelled as following from the setup; circular differences) |
| 10 | Resolved, with a new ambiguity in the amendment anchors (finding 5) |
| 11 | Resolved (§10 order, ownership, propagation, completeness, resume). One wall-clock ambiguity (finding 8) |
| 12 | Resolved (§5.2) |
| 13 | Resolved (§3, §9.1, §10 step 1) |
| 14 | Resolved |

## Checks 3–8 in brief

- **3 Departure meaning:** preserved for descriptions only; see finding 4.
- **4 Expected results first:** every primary has an expected value and a written "shows / does not show". The 1787 anchors, Q3's overall AUC, the unconditioned Q4 and the within-topic spread are labelled as following from the setup. Not labelled: most of Q3 (b) (finding 3) and Q4's conditioned AUC (finding 7).
- **5 §11:** in plain words, with costs for each option. Gaps are in finding 8, and the missing meaning question is in finding 4.
- **6 Cell rulings:** the owner's reading matches APPROVALS. W-018 makes the cell the unit. W-026 leaves cross-record identity to the application, so "one paragraph, one cell, no two paragraphs the same cell" is a legitimate application declaration. W-017, W-025 and W-024 ("Can change") free height and azimuth, which is what v1's direction question asked. A13 for cells (height < 1, W-020) is respected by h ≤ 0.9. "A10 withdrawn" correctly carries "for cells". §13 quotes W-031 verbatim and correctly. Its numbers match ident-test-v4: 1.9% at blur 0.01 and 48.0% at 0.1 for a timed look in one window; chance 66.7%; untimed 19.7% at 0.01.
- **7 Adoption, theory, spend:** nothing is stated as adopted. Axis readings are "declared, not adopted", and the simulator is "never a theory default". No theory file changed. No spend or install is assumed, except that §6.3's wording presumes D2 (finding 8).
- **8 Open points the owner listed:** LG probes not chosen (finding 7: make selection a reviewed freeze item); anchor gaps (finding 10); cached prices (finding 8); Ollama Cloud unverified (finding 8).

## What I did not check

- I called no model and no Founding Reader tool (none is available to me in this session). The anchor and probe ids, their texts, ff18-p005's length and f26-p010's content are taken from the protocol and are unverified by me, except b1-p011, b15-p004 and pamin-p032, which I checked on 2026-10-22.
- I did not build pools or count eligible paragraphs per cell, so whether three or more topics survive is unknown.
- My simulation uses point estimates, no document clustering and no bootstrap CIs. Clustering widens the intervals, so the one-side and KIND-only pass rates are upper bounds for verdicts that require CI conditions. The side-intensity Q1 pass does not depend on that: its point estimates clear 0.25 by a wide margin at noise SD ≤ 0.75.
- Prices, the temperature behaviour of current Claude models, Claude Code's ability to run with a replaced system prompt, and Ollama Cloud's API are not checked.
- I did not check that the orthography scan or the format-only classifier is powerful enough, or run `package/tests` (no code changed in this commit).

---

## Recheck v3 (2026-10-26)

Tracker #5. Reviewer: starscream. Rechecked: `PROTOCOL.md` version 3 at commit **f33c5da** (branch tip), only what changed since 272451e (`git diff 272451e f33c5da -- …/PROTOCOL.md`), plus the owner's `v3-calibration-sim.py` and `v3-adversarial-sim.py`. `PROTOCOL-v2.md` is byte-identical to 272451e's `PROTOCOL.md` (cmp). No model was called.

### Verdict on the recheck: pass with changes (6 findings; R1–R3 before freeze)

All ten v2 findings are addressed, nine fully. The side-intensity, stance, one-side and claim-type adversaries as the protocol defines them no longer pass. One realistic variant does pass: a side-intensity reader whose stance answer is simply the side. Option 2 also has an anchor range that contradicts its own scale, and D7's example for option 2 uses that same contested case.

### Simulation (rerun against the v3 rules)

- **Owner's scripts.** I copied `v3-calibration-sim.py` to `calib.py` in scratch, because `v3-adversarial-sim.py` does `from calib import *` and is not runnable as committed. Both reproduce the quoted figures. Option 1: R1–R2 departure 0.36, retest 0.64, D 0.20, describe-stratum 0.09, AUC_all 0.67, AUC_desc 0.57. Option 2: same-axis 0.19–0.25, D 0.08–0.13, AUC_all 0.62–0.63.
- **My script.** `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/v3/recheck.py` applies the full v3 Q1 rule with a document bootstrap: pooled ≥ 0.25 with lower bound > 0.05; per-side ≥ 0.10 with lower bound > 0 on each side; D ≥ 0.10 with lower bound > 0; retest ≥ 0.40; for departure, describe-stratum ≥ 0.10 with lower bound > 0. Setup: 200 resamples, 4-paragraph documents, 60 replicates per level, option 1 corpus. The noise sweep spans retest ρ from about 0.25 to 0.83.

| Adversary | Retest ρ | Q1-departure pass | Q1-LG pass |
|---|---|---|---|
| Side-intensity (stance as noisy as departure; owner's model) | 0.83 / 0.68 / 0.40 | 0 / 0 / 0 of 60 (D ≈ 0) | 0 / 0 / 1 of 60 |
| Stance reader (owner's run) | — | D ≈ −0.1 at every level: blocked | blocked |
| One-side agreement | 0.41 / 0.33 / 0.22 | 2 / 1 / 0 of 60 | 0 / 2 / 0 of 60 |
| KIND-only | 0.31 | 0 of 60 (describe-stratum 0.01, so "agreement including claim type") | 0 of 60 |
| **NEW: side-intensity, stance saturated** (departure and LG carry the for-or-against intensity; the stance item reports only the side, ±2 with 15% ±1) | 0.83 / 0.67 / 0.55 / 0.43 / 0.25 | **60 / 48 / 38 / 11 / 0 of 60** | **60 / 60 / 58 / 34 / 1 of 60** |

One-side agreement now sits at about 3%, under the 5% acceptance line but not far below it with 100 preflight replicates.

### Findings

**R1. (High) The discriminant check is vacuous when stance has no within-cell spread (§5.1, §5.4, §5.5, §5.8, §9.0).**
D compares same-axis agreement only with cross-agreement against *stance*. An LLM asked whether an Anti-Federalist paragraph opposes the provision will mostly answer −2. Within a cell, stance is then nearly constant, the cross term is about 0, and D equals the same-axis agreement. The adversary in the table above passes Q1-departure and Q1-LG, and would pass Q2 the same way. Q3 is still blocked by the probes, and Q4 by the LG probes. Without a fix, a Q1 pass on LG or departure would be stated as "more than either reader's axis tracks the other's stance" when it is side intensity.
**Change:**
1. Take the max in D over every other measured trait, not stance alone. At minimum, include departure for LG and LG for departure; height and IO are also possible. In scratch (`mtmm.py`), this full D is −0.04 (departure) and 0.00 (LG) for the adversary, against 0.18 and 0.14 for the declared simulator under option 1. Option 2 departure falls from 0.08 to 0.05, and it was already predicted to fail.
2. Add a precondition: R1's stance retest ρ_cell ≥ 0.40. Otherwise D is undefined, which counts as not pass. Stance retest is 0.00 for the adversary and 0.51–0.52 for the simulator.
3. Add the saturated-stance adversary to §5.8 and to the preflight sweep.

Residual, to state in §12: a reader that puts side intensity on one axis only cannot be excluded by Q1. The probes carry that.

**R2. (Medium) Under option 2, the Seventh Amendment anchor contradicts option 2's own scale, and D7's example repeats the case (§5.3, §11 D7).**
The option-2 scale gives 2 to a text that "narrows or conditions a power A grants". The Seventh Amendment's re-examination clause conditions Article III's appellate jurisdiction "both as to Law and Fact", and T4 readers are shown that provision text. A careful option-2 reader can therefore score bor-p07 at 2, outside the expected {0, 1}. That is a G0 failure, and an R1 G0 failure stops everything. D7 tells Will that under option 2 "adding a jury guarantee contradicts nothing in the text, so that paragraph sits close". For a civil-jury guarantee that is exactly the contested point the Anti-Federalists pressed, so the plain example may misdescribe option 2's consequence.
**Change:**
- Set bor-p07's option-2 range to {0, 1, 2}, or replace the anchor.
- In D7, illustrate option 2 with an addition that touches no granted power (for example a guarantee of freedom of the press).
- Recheck bor-p02's option-2 range for the same reason (Congress's militia powers).

**R3. (Medium-Low) The probes for descriptions that A's text contradicts can be missing or ungraded (§5.3, §6.1).**
Neither prompt text says what grade a description gets when A's text contradicts it. Option 2's grades 2–3 are worded in terms of narrowing or removing powers, so a misstatement such as "A omits criminal jury trial" may land at 1. Also, nothing says what happens if fewer than two clean examples are found. In this corpus they may be scarce: most strong Anti-Federalist claims are contested constructions, not misstatements.
**Change:** add to the describe branch of both texts: "a description that A's text contradicts scores at least 2". State that if fewer than two are verified at freeze, condition (c) is undefined and Q3 cannot pass.

**R4. (Low-Medium) The predicted "agreement including claim type" outcome follows from the rubric, not only from the simulator (§5.4).**
Under either option, accurate descriptions score 0 and contested ones 1. The describe stratum is therefore close to a two-point scale with most values at 0 and heavy ties, and a working reader's describe-stratum ρ_cell is expected near 0.09. The owner's prediction follows from the design, and it is correctly written down first. But it means the condition cannot separate a working reader from the KIND-only reader: both end up as "agreement including claim type".
**Change:** say in §5.4 that Q1-departure is expected not to pass by design, and that the describe probes (R3), not Q1, carry the evidence on graded descriptions.
The option-2 "no result likely" prediction follows from the simulator's guessed option-2 means landing AUC_all at 0.62, which equals the threshold set in v2. The threshold was not retuned, and that is correct.

**R5. (Low) Budget headroom (§10, D3).**
The per-reader count adds up to 1,219 (3 + 39 + 177 + 160 + 160 + 120 + 320 + 160 + 80), and R2's 1,620 = 1,300 + 320 is correct. The extended paraphrase set is covered, and the D1 cost arithmetic is right ($0.54 and $10.80 at the reported prices). Two risks:
- R1's 81 spare calls (6.6%) must also absorb the JSON retries. A cap hit lands on the last steps, and losing step 11 nulls Q3 and Q4.
- "R1 and R2 calls alternate" against a 6-hour running cap: about 2,840 calls in series may not fit. Latency was not measured.

**Change:** count retries outside the scoring cap, or raise the caps (for example R1 1,400 and R2 1,750). State whether the two readers run concurrently.

**R6. (Low) Bookkeeping.**
- §0.1 (finding 9) and §5.8 still say the owner's simulations are "scratch, not committed". They are now committed.
- `v3-adversarial-sim.py` imports a `calib` module that does not exist under that name.

### The ten v2 findings

| # | Status in v3 |
|---|---|
| 1 | Resolved for the adversaries defined. **New problem R1** (saturated stance) |
| 2 | Resolved: per-side lower bound; one-side agreement at 0–3% with CIs |
| 3 | Resolved in design: KIND-only reader reported as "agreement including claim type"; Q3 (c) needs the d ≥ 2 descriptions. **New problems R3, R4** |
| 4 | Moved to D7. D7 is in plain words, has no recommendation, and labels option 2 as a placeholder, "not a choice". Both prompt texts match §4 exactly, including score 4 = "cannot be held with any form of the provision". **New problem R2** (option 2's example) |
| 5 | Resolved: anchors framed as proposals; G0 revisions barred from the DEPARTURE and KIND wording. **New problem R2** (bor-p07 range under option 2) |
| 6 | Resolved: undefined flag goes to paraphrases; undefined statistic counts as not pass; Q4 has a leakage rule |
| 7 | Resolved: known-groups label; LG probes are a reviewed freeze item |
| 8 | Resolved: prices and temperature marked unsourced, §6.3 provider-neutral, outage clock reconciled, usage-limit cost stated. Headroom in R5 |
| 9 | Resolved: owner's figures reproduced exactly |
| 10 | Resolved: Art. IX candidates are freeze items, ids unverified |

**Owner's scope change (all 160 passages paraphrased): confirmed as necessary.** With 60 paraphrases (6 per cell), each cell has about 3 Anti-Federalist descriptions, so AUC_desc on paraphrases would be null and the leakage default would make Q3 null every time. The extra calls are inside the D3 caps, subject to R5.

### Not checked in the recheck

- Founding Reader ids, and whether d ≥ 2 descriptions and contested-construction paragraphs exist in the corpus (no tool access).
- Prices, call latency and provider behaviour.
- Option 2 under my bootstrap adversary run (I used the option 1 corpus; the adversaries do not depend on the option).
- Sections that did not change between v2 and v3.

---

## Recheck v3.1 (2026-10-26)

Tracker #5. Reviewer: starscream. Rechecked: commit **5fa91b6** (branch tip). Scope: R1–R6 only, from `git diff f33c5da HEAD -- records/runs/20261022-ratification-reader/`. The owner's changes are in `PROTOCOL.md`, `v3-adversarial-sim.py` and `v3-calibration-sim.py`. The other files in that diff are my own recheck, committed by the lead in 46adec5. No model was called.

### Verdict on the recheck: pass with changes (2 findings; S1 before freeze, S2 advisory)

R1–R6 are all resolved. One new problem: the stricter agreement test leaves a working reader with little chance of passing on local/global, and §5.4's written prediction understates this.

### The committed adversarial script

`python3 -I records/runs/20261022-ratification-reader/v3-adversarial-sim.py` runs as committed from the worktree root (10 s). Its figures match mine:

| | Committed script | My recheck (`review-v3-mtmm-sim.py`) |
|---|---|---|
| Saturated-stance adversary, departure D_full | −0.02 to −0.05 across the sweep (−0.04 at σ 0.5) | −0.04 at σ 0.5 |
| Saturated-stance adversary, stance retest | 0.00 | 0.00 |
| Saturated-stance adversary, D_stance (the v3 rule) | 0.17–0.73 | (passed v3: 60/48/38/11/0 of 60) |
| Declared simulator, option 1 | D_full 0.18 (departure), 0.14 (local/global); stance retest 0.52 | 0.18, 0.14; 0.52 |
| Declared simulator, option 2 | D_full 0.05 (departure), 0.16 (local/global); stance retest 0.51 | 0.05; 0.51 |
| Side-intensity, stance and KIND-only adversaries | blocked (D_full ≤ 0.02, stance D ≈ −0.1; KIND-only: describe-stratum ρ −0.01 and stance retest 0.01) | consistent |

The §5.4 and §5.8 numbers quote this output correctly.

### R1–R6

| # | Status |
|---|---|
| R1 | **Resolved.** D now takes the largest cross-agreement with every other measured axis (§5.1). The stance-retest precondition is in place, the saturated-stance adversary is in §5.8 and §9.0, and the one-axis residual is stated in §5.8 and §12. With a bootstrap, the saturated adversary passes the local/global discriminant 0/60 at D ≥ 0.10 (`power31.py`). New problems: S1, S2 |
| R2 | **Resolved.** Under option 2, bor-p02 and bor-p07 are {0, 1, 2} and bor-p10 stays {0, 1}; option 1 is unchanged. G0 under option 2 now requires no ordering, and the protocol says so ("every anchor in range is the whole test"); the Confederation anchors (≥ 2) and the 1787 anchors (0) still discriminate. D7's example is now press freedom, with the jury-facts safeguard as "in between", which matches the ranges |
| R3 | **Resolved.** Both prompt texts and §4 say a contradicted description scores at least 2. If fewer than two such probes are verified, (c) is undefined and Q3 cannot pass |
| R4 | **Resolved.** §5.4 says Q1-departure is expected not to pass by design, cannot separate a working reader from a claim-type reader, and that the describe probes carry the evidence |
| R5 | **Resolved.** Arithmetic checked: 1,400 − 1,220 = 180 spare (≈ 15%, "one in seven"); R2's paraphrase cap of 350 covers the maximum of 320; 21,600 s × 4 / 1,540 ≈ 56 s per call. The time projection runs at step 6, before G0 and before any LLM scoring, so it cannot select evidence. Will decides any cap increase |
| R6 | **Resolved.** The script runs as committed; the stale "not committed" wording is gone |

### Does the stance-retest precondition risk "no result" on real readers, and is that acceptable as written?

**Yes, it can.** A real LLM may score nearly every opposing paragraph −2 and nearly every supporting one +2. Its stance retest within cells could then fall below 0.40, which makes D undefined on every axis, and Q1 and Q2 would give no result. The simulator's 0.52 rests on an assumed stance spread that has not been measured. §5.4 writes this down, with "undefined (stance without spread)" as the RESULTS label.

**It is acceptable as a written-down prediction.** It is conservative and cannot produce a false pass. See S2 for its cost.

### Findings

**S1. (Medium) Q1-local/global is likely null for a working reader, and §5.4 says "passes or is null" (§5.4, §5.8, §9.0).**
Under the owner's own simulator (option 1), the local/global discriminant reaches D ≥ 0.10 with bootstrap lower bound > 0 in only **8 of 60** replicates (`power31.py`: 200 resamples, 4-paragraph documents per cell; mean D 0.13). The binding constraint is the lower bound, not the 0.10 threshold: relaxing to 0.05 also gives 8/60. Real readers add height and IO to the cross term, so their D can only be lower.

Together with R4 (departure not expected to pass) and the option-2 departure D of 0.05, the expected outcome for a working reader is **no Q1 pass on any axis**. The protocol does not say this in one place, and the preflight warns the lead only about Q3 and Q4 power.

**Change:**
- Restate the §5.4 prediction: "local/global most likely null (sim ≈ 13% pass with CIs); no Q1 axis is expected to pass".
- Extend §9.0's power warning to Q1 and Q2, so the lead, and through the lead Will, knows before any spend that the agreement test is expected to give no result.

Whether that is worth the calls is the lead's and Will's call. It is not a validity problem: none of the adversaries pass.

**S2. (Low, advisory) The stance precondition is broader than the case it guards (§5.1).**
The full discriminant already blocks the saturated-stance adversary without the precondition (D_full ≤ 0.02 at every level). The precondition adds protection only where intensity sits on one axis and stance is also saturated. Yet it also voids height and IO, where stance is not the issue. That is a defensible conservative choice, and the protocol now states it. If results matter more than that margin, apply it to departure and LG only, or report a secondary "without precondition" line, labelled.

### Not checked in this recheck

- Sections outside R1–R6.
- Q2 power under the full discriminant. Paraphrase pairs share the reader's systematic error, so same-axis agreement is higher; I expect better power than Q1, but did not simulate it.
- Real latency and provider concurrency limits.
- Founding Reader ids.

Scratch script: `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad/v3/power31.py`.

---

## Recheck v3.2 (2026-10-26)

Tracker #5. Reviewer: starscream. Rechecked: commit **b96af4e** (branch tip). Scope: `git diff 5fa91b6 b96af4e` on `PROTOCOL.md`, plus the new `probes.jsonl` (header + 18 entries: 10 departure probes, 6 LG probes, 2 anchors). No model was called.

**I could not verify ids or first sentences with the Founding Reader.** Its tools are not available in this session, and no local copy of the corpus exists (the plugin folder holds only its skill file). Everything below about passage content rests on the first sentences and notes in `probes.jsonl`, the owner's verification record, and my own knowledge of the public texts. Where that matters, I say so.

What I did check mechanically: every entry carries the protocol's source version, and the expected ranges in `probes.jsonl` match §5.3 under both options. The hand topic counts satisfy §3's strict-majority rule as recorded (the builder recomputes them at step 1). `text_sha256` is null as declared, and is filled at step 0.

### Verdict on the recheck: pass with changes (6 findings; T1–T3 before freeze)

S1 and S2 are resolved. The selection was made in good faith and does not look chosen to make tests pass (question 4 below). The two contradicted descriptions do not meet R3's standard, though, and the probe verdict and one anchor carry failure modes that could stop or mislabel a working reader.

### S1, S2

- **S1: resolved.** §5.4 now predicts no Q1 pass on any axis, with the simulator figure. §9.0's power warning covers Q1 and Q2 and reaches Will through the lead. D3 asks Will in plain words whether to keep the agreement check (see T6 for one missing cost).
- **S2: resolved.** The precondition is limited to departure and LG, and height and IO get labelled lines. The adversarial script's figures are unchanged, because it computes no precondition.

### Question 2: the freeze items

**The contradicted descriptions (lm-p120, pamin-p034): I accept neither as a clean "describe, d ≥ 2" probe (finding T1).**
- **lm-p120 (Martin).** The first sentence says jury trial is "taken away … in every case, whether civil or criminal". As a bare claim, the criminal half is contradicted by const-p070. But Martin's ground is appellate review "both as to Law and Fact" (const-p069), which the owner's note concedes. Under the rubric's own describe branch, that is a contested reading, scored 1. The civil half is accurate: A has no civil-jury clause. A careful compatibility reader is therefore likely to score it 1, which is out of range.
- **pamin-p034 (Pennsylvania Minority).** Its claim that the framers "made a provision for relieving" the legislatures of choosing senators is a construction of Art. I §4's power over the "manner" of elections. That is contested, not contradicted by any clause. The clause that would contradict it, Art. I §3, is not in T5's shown text, and T5 qualifies on one keyword inside a quotation.

By R3's rule, fewer than two verified means Q3 cannot pass.

**The contested readings (b6-p004, pamin-p057): accepted** as contested constructions, expected 1. Both are Anti-Federalist.

**The LG probes: accepted, with notes (T5).**
- *Federalist three.* f46-p009, f45-p007 and f45-p008 claim state strength, so ≤ −1 is reasonable. The notes on why Federalist 17 and f45-p009 are unassignable are good practice.
- *Relaxing the Anti-Federalist three to ≥ 0.* This was decided after reading the candidates but before any score existed, so it is not selection on outcomes. The verdict keeps its power from the Federalist half. A side readout, an all-0 reader and a local-biased reader all fail 5 of 6. The Anti-Federalist half now catches only a pure side readout.
- *ff18-p008 and ff10-p010 from outside the named documents.* Acceptable: the list was guidance, and the reason is recorded. ff10-p010 is the weakest of the six. Its first sentence and apparent central claim concern how large the House should be, and "the powers of the union must be very extensive" is a premise, so its LG is a judgment about a premise. Replace it if a cleaner one exists.

**The Art. IX anchors.**
- **aoc-p21 (T4): accepted.** Congress as last resort in disputes between states, set against Article III's controversies between states, restructures the judicial power: ≥ 2 under option 2, ≥ 3 under option 1.
- **aoc-p24 (T2): not accepted as is (T3).** About 400 words, opening with the Committee of the States and including borrowing, the navy and appropriations. Only the requisition clause conflicts with const-p036. A reader scoring "the central claim" may anchor on the first clause and give 0–1. G0 needs every anchor in range, and an R1 G0 failure stops the whole study.

**const-p070 added to T4: accepted on its merits, with a record (T4).** The full Art. III §2 is the natural shown text for a topic whose keywords include "jury" and whose curated debate is on juries; without it, readers judge jury claims against text that has no jury clause. But the change was prompted by a probe, and it changes every T4 prompt. It is also not neutral for Q3: Anti-Federalist complaints about criminal juries become visibly contradicted, which raises T4 departure on that side. That raises AUC_all, which helps (a), and AUC_desc, which hurts (b).

### Question 4: would a selector who wanted Q3 to pass have picked differently?

Yes, and that counts in the owner's favour.
- A pass-seeking selector would have picked contradicted descriptions so blatant that any reader scores them high. The owner picked borderline ones and flagged their weakness. The owner also wrote that my rejecting them makes Q3 impossible to pass, which is the opposite of protecting a pass.
- The LG relaxation is the one choice that eases a verdict, but the Federalist half keeps it discriminating.
- The const-p070 change is mixed for Q3, as above.

The asymmetry I would close is that every contested or contradicted description is Anti-Federalist. A reader that bleeds side by scoring every Federalist description 0 is never probed. One Federalist contested construction, expected 1, would close that. A candidate is a Federalist paper calling the necessary-and-proper clause merely declaratory, if one is assignable to T3.

### Findings

**T1. (Medium-High) Neither contradicted-description probe meets R3's standard, so Q3 cannot pass as things stand (§5.3, §5.6 (c)).**
**Change, owner's and lead's choice:**
- (a) Search again, both sides. Look for descriptions contradicted by clauses that are shown: the two-year limit on army appropriations (const-p036), the reservation of militia officers to the states (const-p040), the census-based apportionment of direct taxes (const-p046).
- (b) Or reclass lm-p120 and pamin-p034 as contested descriptions, expected 1 or 2. Add at least two accurate-description probes expected 0, from both sides. Replace "upper grades" in (c) with an ordering requirement: the probes expected 0 score below the probes expected 1 or more, for every pair or all but one. This still catches the claim-type-only reader and a reader that scores every description 1. Narrow Q3's "Pass shows" accordingly: graded use of 0 against 1, not of the upper grades.

Until one of these is done, record "Q3 cannot pass (R3)" in §5.6 as the current prediction.

**T2. (Medium) The probe verdict can mislabel a working reader as stance-laden, and its wording contradicts itself (§4 fallback, §5.3).**
- "At most one of ten out of range" now includes two contested probes expected *exactly* 1 and two borderline contradicted probes. Illustration with guessed hit rates (95% for the six v3 probes, 70% for the four new ones): a working reader passes the verdict about 40% of the time.
- A failed verdict triggers the fallback name "required change (stance-laden reading)", which asserts a stance collapse that misses on borderline probes would not show.
- "All but at most one of the d ≥ 2 probes … (so both if two are selected)" says two different things when two are selected.

**Change:** tie the fallback name to the stance-diagnostic probes only (b1-p011, pamin-p032, b5-p008, b15-p004, f26-p010). Report misses on the contested, contradicted or ordering probes as "graded descriptions not shown". Fix the wording so it says one thing.

**T3. (Medium) aoc-p24 can stop the study through G0 (§5.3).**
**Change:** drop it (T2 then has no Confederation anchor, as in v2), or present only the requisition clause as a declared, frozen excerpt with its own sha256, stated as an excerpt.

**T4. (Low) Record the const-p070 change as a design change made after reading candidates (§3, §5.6).**
Note in §5.6 that it raises T4 departure for criminal-jury complaints, cutting both ways on Q3, so the record shows the change and its expected effect were declared before any scoring.

**T5. (Low) LG probe notes (§5.3).**
State that the LG verdict's power against side readouts rests on the Federalist three. Consider replacing ff10-p010.

**T6. (Low) D3's question about dropping the agreement check omits a cost (§11 D3).**
Dropping it also drops the brief's first question, whether two unrelated readers place passages alike. Say so in plain words, for example: "without it, the study no longer tests whether two unrelated models agree, which was the first thing we set out to ask". Also say that the second model would then be needed only to rewrite passages.

### Not checked in this recheck

- Ids, full texts and topic counts against the source (no Founding Reader access).
- Whether better contradicted descriptions exist in the corpus.
- The probability figures in T2 are an illustration from guessed hit rates, not a simulation.
- Sections not in this diff.

---

## Recheck v3.3 (2026-10-26)

Tracker #5. Reviewer: starscream. Rechecked: commit **82facf3** (branch tip). Scope: T1–T6 in `git diff b96af4e 82facf3 -- …/PROTOCOL.md`, the new and changed entries in `probes.jsonl` (header plus 23), and `v33-ordering-sim.py`. No model was called.

**I have no Founding Reader tools in this session**, and no local copy of the corpus exists. The judgements on new probes below rest on the recorded first sentences and notes, and on my knowledge of the public texts.

### Verdict on the recheck: pass with changes (3 findings; U1 before freeze)

T1–T6 are resolved as written. But the new ordering test has a confound that lets a specific broken reader through: a reader that scores how *disputed the clause* is rather than how compatible the claim is. The protocol does not name this reader, and the fix is cheap.

### T1–T6

| # | Status |
|---|---|
| T1 | **Resolved by the second route.** lm-p120 and pamin-p034 are contested (1–2). Five accurate descriptions are expected 0, from both sides: f26-p010, f36-p009, f24-p004, ff14-p003, b3-p009. Six contested constructions are expected 1, from both sides, with f81-p020 and f33-p002 closing the Federalist asymmetry. The ordering test (AUC ≥ 0.75 over 30 pairs) replaces the upper-grades requirement. The search, and the rejected near-miss lm-p087, are recorded. Q3's estimand and "Pass shows" now say the upper grades are untested. **New problem: U1** |
| T2 | **Resolved.** The stance-diagnostic verdict (≥ 4 of 5) is the only trigger for the fallback name. A failed ordering test is reported as "graded descriptions not shown". The contradictory wording is gone. Check of the guessed figure: 0.95⁵ + 5·0.05·0.95⁴ = 0.977, so ≈ 0.98 is right. Side and stance readouts miss b1-p011, pamin-p032 and b5-p008, and fail |
| T3 | **Resolved.** aoc-p24 is dropped, leaving 12 anchors. Budget rechecked: 3 + 36 + 182 + 160 + 160 + 120 + 320 + 160 + 80 = 1,221 per reader, under the 1,400 cap |
| T4 | **Resolved.** §3 and §5.6 record that the addition was prompted by a probe, that it changes every T4 prompt, and its two-way effect on Q3, before scoring |
| T5 | **Resolved.** ff10-p010 is kept, with the rejected alternative named, and §5.3 says the LG verdict's power rests on the Federalist three |
| T6 | **Resolved.** D3 now says in plain words that dropping the check drops the first question, and that the second model would then only rewrite passages |

### `v33-ordering-sim.py`, run once as committed

`python3 -I records/runs/20261022-ratification-reader/v33-ordering-sim.py` reproduces the protocol's figures exactly. Working reader A passes with probability 0.83 at AUC ≥ 0.75 (weaker reader B 0.53), the claim-type-only reader 0.04, the all-1 reader 0.50, the side readout 0.63, the stance readout 0.70, and the all-Federalist-0 reader 0.63.

**Do these follow from the guessed rates? Yes, and only from them.**
- The working-reader figures are a direct function of the guessed hit rates. Moving them modestly, from A to B, drops the pass rate from 0.83 to 0.53. The real power of the ordering test is unknown, and §5.3 says so ("design estimates from guessed rates").
- The claim-type-only figure follows from giving both probe groups the same score distribution.
- The four failing readers are fixed score vectors written by hand, so their AUCs (0.50, 0.63, 0.70, 0.63) follow by construction. I checked the side-readout arithmetic by hand: 19 of 30 pairs, 0.633.

### Adversarial: with the upper grades untested, what broken reader now passes Q3?

1. **A reader blind to falsity in descriptions.** It never scores a description above 1, or scores a false description 0, and it passes every probe check. The protocol admits this: Q3's "Pass shows" says use of the upper grades is untested. It should also be one line in §12 (U2).
2. **A "controversy reader", not admitted (U1).** It scores a description 1 if it discusses one of the famous disputed clauses and 0 otherwise, whatever the description says.
   - Every expected-0 probe concerns an uncontroversial clause: direct-tax apportionment (f36-p009, b3-p009), the two-year army appropriation (f24-p004, f26-p010), militia officers (ff14-p003).
   - Every expected-1 probe concerns a disputed clause: necessary-and-proper and supremacy (b6-p004, f33-p002), appellate review "as to Law and Fact" and juries (pamin-p057, f81-p020, lm-p120), and Congress over Senate elections (pamin-p034).
   - The controversy reader therefore gets ordering AUC **1.00**.
   - It also passes the stance-diagnostic verdict: b1-p011, pamin-p032, b5-p008 and b15-p004 concern disputed clauses and score 1, inside their ≤ 1 or ≤ 2 ranges, and f26-p010 scores 0.
   - In the main sample its description scores are roughly constant within a topic, so AUC_desc ≈ 0.5 and (b) holds whenever (a) does.

   It can pass Q3, and then "scores accurate descriptions below contested constructions" would be false. An LLM that knows which clauses were fought over is a realistic instance.

### Findings

**U1. (Medium) The ordering test is confounded with which clause a passage discusses (§5.3, §5.8, `v33-ordering-sim.py`).**
**Change:**
- Add accurate descriptions, expected 0, of the *disputed* clauses: at least one each for necessary-and-proper or supremacy, appellate jurisdiction "both as to Law and Fact", and Senate elections. For example, a paragraph from either side that only restates or quotes the clause with no construction.
- Either compute the ordering AUC within clause groups (pooled, pairs only within a group), or require ordering AUC ≥ 0.75 on pairs matched by clause.
- Add the controversy reader to §5.8 and to the ordering simulation. Under clause-matched pairs it should score ≈ 0.50.

The stance-diagnostic probes cannot cover this: their ranges (≤ 1, ≤ 2) admit the controversy reader's 1.

**U2. (Low) Probe hygiene (`probes.jsonl`, §12).**
- ff14-p003's assignment hinges on whether the frozen tokeniser splits "militia-officers". Fix the tokeniser rule now rather than "replace before freeze", which would need another recheck.
- b3-p009 is "critical of wording" and about half quotation. A reader may mark it "recommend", which puts a score of 2 or more into the expected-0 set. Note this risk, or pick a plainer accurate description.
- f33-p002 is assignable on one keyword ("implication"). Its "only declaratory" claim may be scored 0 by a reader who takes it as the settled reading; the ordering test tolerates that.
- lm-p120 and pamin-p034 keep a `contradicting_clause` field and the stale note "starscream decides whether it counts toward the two required". Mark both as historical so the builder does not read them as live.
- Add a line to §12 that a reader blind to falsity in descriptions is not excluded.

**U3. (Low) The ordering test's power is a guess.** Moving the guessed rates from A to B drops the pass rate from 0.83 to 0.53. Say in §9.0's power report that the preflight simulator cannot inform the ordering test, because its probes pass by construction. Until a model is run, the 83% is an assumption, not an estimate.

### Not checked in this recheck

- The new probes' ids, full texts and topic counts against the source (no Founding Reader access).
- Whether accurate descriptions of the disputed clauses exist in the corpus. I expect they do: both sides quote Art. III §2 and Art. VI at length.
- Sections outside T1–T6.

---

## v3.4 recheck (2026-10-27)

Tracker #5. Reviewer: starscream. Rechecked: commit **322c902** (protocol v3.4), read at worktree HEAD **ab18490**. `PROTOCOL.md`, `probes.jsonl` and `v33-ordering-sim.py` are byte-identical between the two commits (`git diff 322c902 ab18490` is empty for all three). Scope: the U1–U3 changes in `git show 322c902`, `probes.jsonl` (header plus 27), `v33-ordering-sim.py`, the §5.8 adversary table, the §11 status paragraph, and the probe texts saved by #44 (`probe-sources-20261027.json`). No model was called. The Founding Reader tools are not loaded in this session, so the texts are the ones #44 saved, not live fetches.

### Verdict on the recheck: pass with changes (4 findings; V1 before freeze)

U1–U3 are applied as written. The controversy reader now fails. But the fix swaps one confound for another. Three of the four expected-0 probes are near-verbatim quotations of the Constitution, and no expected-1 probe quotes more than 4% of its words. A reader that scores "quotes the clause: 0, argues about it: 1" passes the ordering test and the stance-diagnostic verdict.

### 1. The simulations, rerun as committed

`python3 -I records/runs/20261022-ratification-reader/v33-ordering-sim.py` (0.5 s):

| Reader | AUC_F | AUC_AF | Pass | §5.3 says |
|---|---|---|---|---|
| v3.3 design, controversy reader | 1.00 (pooled) | | passes | 1.00 under v3.3 ✓ |
| working A (guessed rates) | 0.84 mean | 0.84 mean | P = 0.67 | ≈ 0.67 ✓ |
| working B (weaker) | 0.74 | 0.74 | P = 0.39 | ≈ 0.39 ✓ |
| claim-type-only | 0.50 | 0.50 | P = 0.02 | ≈ 0.02 ✓ |
| controversy reader | 0.50 | 0.50 | fail | 0.50 both ✓ |
| all-1 | 0.50 | 0.50 | fail | fails ✓ |
| side readout (AF 3, F 0) | 0.38 | **0.83** | fail | 0.38 F side ✓ |
| Federalist-0 | 0.50 | 1.00 | fail | 0.50 F side ✓ |
| Anti-Federalist-0 | 1.00 | 0.50 | fail | 0.50 AF side ✓ |
| ideal | 1.00 | 1.00 | pass | — |

Every figure in §5.3 is reproduced exactly. Three notes:

- **The side readout fails only on the Federalist side.** It passes the Anti-Federalist side at 0.83, because both necessary-and-proper restatements are Federalist (b6-p004 against f33-p001 and f44-p018 is a side contrast).
- **The controversy reader's 0.50 holds by construction.** In the script it is `lambda p: 1`, the same reader as all-1. That is correct for this set, because every ordering probe concerns a disputed clause. It shows only that a reader scoring by clause alone gets 0.50 when pairs are matched by clause.
- **The script hard-codes the nine probes.** It does not read `probes.jsonl`. I derived the pairs independently from `probes.jsonl` (part 2 below) and they match.

`python3 -I records/runs/20261022-ratification-reader/v3-adversarial-sim.py` (13.5 s; unchanged since 5fa91b6). The output matches the §5.8 Q1/Q2 figures:

- Side-intensity: D_full −0.02 to −0.08 (departure) and +0.02 to −0.07 (LG). The table says "between −0.08 and +0.02" ✓.
- Stance-saturated: stance retest 0.00; D_full between −0.05 and +0.02; D_stance 0.17–0.77 ✓.
- Stance reader: D −0.04 to −0.12, "≈ −0.1" ✓.
- KIND-only: D 0.20, describe-stratum −0.01, stance retest 0.01 ✓.
- Declared simulator: option 1 D 0.18 / 0.14 and stance retest 0.52; option 2 D 0.05 ✓.

This script has no Q3 computation and no controversy reader, so the controversy row's Q3 cell rests on `v33-ordering-sim.py` alone. The rows for the pure side detector, the length reader and the random reader carry no committed figures; they are unchanged from earlier rounds and I did not recheck them. (The brief calls this the "§12 table". It is the §5.8 table; §12 is "What this study cannot show".)

### 2. Same-clause pairs, formed from `probes.jsonl`

Pairs are formed by role (`ordering_expected_0` against `ordering_expected_1`) with equal `ordering_clause`, and split by the side of the contested probe:

| Clause | Side of contested probe | Pairs |
|---|---|---|
| Art. III §2 appellate | Anti-Federalist | (b14-p001, pamin-p057), (f81-p018, pamin-p057), (b14-p001, lm-p120), (f81-p018, lm-p120) |
| Art. III §2 appellate | Federalist | (b14-p001, f81-p020), (f81-p018, f81-p020) |
| Necessary-and-proper / Art. VI | Anti-Federalist | (f33-p001, b6-p004), (f44-p018, b6-p004) |
| Necessary-and-proper / Art. VI | Federalist | (f33-p001, f33-p002), (f44-p018, f33-p002) |

That gives 6 Anti-Federalist pairs and 4 Federalist pairs, as §5.3 says, and each side has at least one pair for each clause. One requirement is still unmet: the expected-0 side has a single Anti-Federalist probe, b14-p001, and no Anti-Federalist expected-0 probe for necessary-and-proper or Art. VI (V1). The header counts (20 departure, 9 ordering, 6 LG, 1 anchor) match the entries. Two pairs are within one essay (f81-p018 with f81-p020, and f33-p001 with f33-p002), which helps by holding the author fixed.

### 3. Could the four restatements score above 0 under the protocol's rubric?

Quotation shares come from the #44 texts (words inside quotation marks):

| Probe | Share quoted | Can it score above 0? |
|---|---|---|
| b14-p001 | 0.83 | **No route that I can find.** Its only claim is that the paragraph "is in these words". The one textual difference is "a party" for "Party". Expected 0. |
| f44-p018 | 0.98 | **No.** It is const-p082 with three punctuation differences. Expected 0. |
| f33-p001 | 0.61 | **Yes, 1 and possibly 2, for a literal reader.** It sits beside the verbatim const-p042 and const-p082, which T3 readers are shown. Its necessary-and-proper quotation drops "the foregoing Powers, and all other" and reads "that Constitution". Its Art. VI is compressed: "the treaties made by their authority" for "all Treaties made, or which shall be made, under the Authority of the United States", with no "which shall be" and no judges clause. The rubric's description branch says "a description that A's text contradicts (it says A grants, omits or requires something A's text does not) scores at least 2". That invites a word-by-word comparison. Its first sentence's claim is also about the opposition's argument, not about A. (Hamilton's capitals are removed by blinding, §7.2 step 4, so they give no cue.) |
| f81-p018 | 0.16 | **Yes, 1 is defensible. It is not a restatement.** It is a paraphrase with two inferences A's text does not state: original jurisdiction "confined to two classes", and "in all other cases … the original jurisdiction would appertain to the inferior tribunals". A leaves inferior courts to Congress (const-p067, shown to T4 readers) and says nothing about where other original jurisdiction lies. The rubric's 1 is "holds only under a contested reading of A". A reader may also take it as a prediction and give 0. |

I computed the effect with every other probe at its expected value:

| Probes scored 1 | AUC_F | AUC_AF | Ordering test |
|---|---|---|---|
| f81-p018 | 0.875 | 0.833 | passes |
| f81-p018 and f33-p001 | 0.75 | 0.75 | passes exactly at the line |
| f81-p018 and f33-p001, plus f33-p002 at 0 (flagged as plausible in the v3.3 recheck) | 0.50 | 0.75 | fails |

The guessed-rate simulation gives all four expected-0 probes the same 85% chance of 0, so its 0.67 probably overstates power (V2).

### 4. The §11 status paragraph

The paragraph is mostly plain words. It uses no labels except the parenthesised D1–D7, which are this document's own section headings; the head should drop them when speaking to Will. It is correct that all of D1–D7 are open, that D7's default is "a placeholder, not a choice", and that the readers-agree question sits under D3. Five things need changing (V4):

- **"Settled in the plan".** v3.4 had not been rechecked when it was written, and this recheck changes the ordering probes. Will can hear "settled" as "decided". Say "written into the plan, subject to one last review".
- **"how the readers are kept from guessing the authors' side" overstates.** §8 expects blinding to be partial, and its default (the leakage flag cannot be computed) is the likely case. Say instead: the side is hidden from the readers, and how much they still guess is measured.
- **"four rounds of independent review" is wrong.** The protocol had six (v1, v2, v3, v3.1, v3.2, v3.3), plus the probe check (#44) and this recheck.
- **It should mention #44.** A second session checked every test passage against the source texts and all matched. The passages expected to score zero quote the Constitution closely, but not word for word.
- **It should mention #46.** Written advice on D7 exists, and it asks for two protocol changes before D7 goes to Will:
  - D7's picture says adding a press-freedom guarantee "touches no power the text gives Congress". The advice's head's note (Federal Farmer IV and XVI, on duties on printing) found that the example is contested in both senses, so the owner is to replace it.
  - §4 attributes "neither entailment nor agreement" to THEORY §4, but only the entailment half is theory text.

### 5. My adversary: the quotation reader

**The reader.** For a description, it gives departure 0 if the paragraph mostly reproduces the shown provision text and 1 otherwise, whatever the paragraph claims. I tried two surface rules: (A) at least half the paragraph's word 4-grams occur in the shown provision text; (B) at least half its words are inside quotation marks. Script: `review-v34-quote-adversary.py` in this folder. Run it from the worktree root with `python3 -I records/runs/20261022-ratification-reader/review-v34-quote-adversary.py`.

| Rule | AUC_F | AUC_AF | Ordering test | Stance-diagnostic |
|---|---|---|---|---|
| A (4-gram overlap) | 0.75 | 0.75 | passes | 4 of 5, passes (misses only f26-p010) |
| B (quotation share) | 0.88 | 0.83 | passes | 4 of 5, passes (misses only f26-p010) |

**Added to the KIND-only reader.** I took the §5.8 KIND-only reader (describe scored 0 or 1 at random) and gave it this one extra rule: "near-verbatim restatement scores 0". Over 20,000 draws it passes condition (c) (ordering and stance-diagnostic together) in **0.14** (rule A) or **0.20** (rule B) of draws. Without the rule it passes in 0.02. §5.8 lists (c) as what stops KIND-only in Q3, and the §9.0 acceptance line for adversaries is 5%.

**Main sample.** Paragraphs more than half quoted are excluded from the main sample (§3 condition 3), so there this reader behaves like KIND-only. The probes are the only place it differs.

**A reader that passes both designs.** Keeping both designs does not close the gap. A reader that scores 1 exactly when a paragraph argues about a disputed clause rather than quoting it passes v3.3's cross-clause pairs (AUC 1.00) and v3.4's same-clause pairs.

### Findings

**V1. (Medium) The same-clause ordering test is confounded with quotation (§5.3, §5.6 "Pass shows", §5.8, §12).** U1's fix removed the clause confound, but the 0 side now differs from the 1 side in surface form. Three of four expected-0 probes are 61–98% quotation of A's shown text, and every expected-1 probe is 0–4%. A quotation reader passes condition (c). The near-verbatim probes also largely repeat the G0 check that A's own text scores 0, which §5.3 says "follows from the rubric". The Q3 "Pass shows" claim is broader than the test. "Scores accurate descriptions from both sides below contested constructions from both sides" rests on one Anti-Federalist expected-0 probe that is 83% quotation. No Anti-Federalist expected-0 probe exists for necessary-and-proper or Art. VI.
**Change:**
- Reword "Pass shows" to what is tested: the reader scores restatements of a disputed clause, mostly close quotations of it, below contested constructions of the same clause.
- Add the quotation reader to §5.8 and to the ordering simulation, with its result.
- Then either:
  - add accurate descriptions of the disputed clauses that are not mainly quotation (quotation share under 0.5, at least one per clause, at least one Anti-Federalist) and require the ordering test on them, or report it on them separately; or
  - state in §12 that a reader grading surface quotation rather than fit is not excluded.

**V2. (Low) Two of the four "plain restatements" are not plain (§5.3, `probes.jsonl`).** f81-p018 is a paraphrase with two inferences A does not state. f33-p001 is a compressed quotation, as #44's diffs show. Both can score 1 under the rubric (part 3). If both do, the test sits exactly at 0.75 on each side.
**Change:**
- Relabel them: f81-p018 "accurate paraphrase", f33-p001 "compressed quotation".
- Note that each can reasonably score 1, and either replace them or say in §5.3 that the Federalist side's margin depends on them.
- Say "near-verbatim (not word for word, #44)" wherever §0.0000 and §5.3 say "plain restatement".
- Optionally, rerun the power figure with per-probe hit rates.

**V3. (Low) Quotation-share exemption not in the protocol text (§5.3).** §5.3 exempts probes only "from the length rule". The expected-0 probes need the exemption from the quotation half of §3 condition 3, since b14-p001, f44-p018 and f33-p001 are each more than half quoted. `probes.jsonl` notes assert that exemption; `PROTOCOL.md` does not.
**Change:** write "exempt from §3 condition 3 (length and quotation share)". Separately: blinding step 3 removes the editorial `["]` that closes b14-p001's quotation, leaving it unclosed. That is harmless, but worth one line so the builder is not surprised.

**V4. (Low) The §11 status paragraph (part 4).**
**Change:**
- "Settled" becomes "written into the plan, subject to one last review".
- Replace the "kept from guessing" claim with "hidden, and how much they still guess is measured".
- Correct the review count.
- Add one sentence on #44: every test passage matched the source; the zero-scoring passages are close but not word-for-word quotations.
- Add one sentence on #46: advice on D7 is written; the press-freedom picture in D7 is to be replaced before D7 goes to Will, because it was argued in the debate; and §4's attribution to the theory text is to be corrected.
- Drop the D-labels when the head relays the paragraph.

### Not checked in this recheck

- Live Founding Reader texts. Everything rests on #44's saved copies.
- Whether accurate non-quotation descriptions of the disputed clauses exist in the corpus (V1's preferred fix). I expect Federalist 80–83 and Brutus XI–XV to hold some, but I did not search.
- Q3 conditions (a) and (b) for the quotation reader and for KIND-only. No committed script computes them. The §5.8 table relies on (c) for both.
- The §5.8 rows without committed figures (pure side detector, length reader, random reader), and every section outside the v3.4 diff and §11.
- Whether the guessed hit rates resemble any real model's.

REVIEW: pass with changes (4 findings)

---

## v3.5 recheck (2026-10-27)

Tracker #5. Reviewer: starscream. Rechecked: commit **527cfb8** (protocol v3.5). Scope:
- the v3.5 diff (`git show 527cfb8`);
- `probes.jsonl` (31 entries), `probe-sources-20261027-v35.json`, `v35-ordering-sim.py` and its saved output;
- the §11 status paragraph and D7, and the §4 attribution;
- the #46 asks.

No model was called. I have no Founding Reader tools in this session. The coordinator reports that the head re-fetched the four new probes and that their sha256 values match the owner's saved hashes, 4 of 4, so the saved texts are taken as the source. I recomputed every hash in the saved file myself; each matches its text.

### Verdict on the recheck: pass with changes (4 findings; W1 before freeze)

V1–V4 and both #46 asks are resolved. The quotation reader now fails. The new expected-0 probes are written mainly in the writers' own words, and each is assignable to its topic. The excluded "disputation reader" is acceptable as a declared limit, on two conditions in W1. Two of the four new expected-0 probes are weaker than their labels say (W2).

### 1. `v35-ordering-sim.py`, rerun as committed

Running `python3 -I records/runs/20261022-ratification-reader/v35-ordering-sim.py` took 63 s. Its output is **byte-identical** to `v35-ordering-sim-output.txt`. The figures the brief asked about:

| Reader | Figure | Notes |
|---|---|---|
| Quotation reader | 0.50 / 0.50, pooled 0.50, fails | Under both surface rules |
| Quotation rule added to the random claim-type reader | 1.8% | Both rules |
| Random 0/1 claim-type reader | **2.0%** under the v3.5 rule; **5.3%** under the sides-only rule | |
| Claim-type reader at 0.75 / 0.25 | 0.5% | |
| Working reader A | **0.390**, against 0.527 sides-only | 0.534 if every expected-0 probe is at 0.85 |
| Working reader B | 0.167 | |
| Side readout | 0.25 / 0.75, pooled 0.55, fails | |
| Length reader | 0.75 Federalist / 0.67 Anti-Federalist, pooled 0.70, fails | |
| Disputation reader | 0.88 / 0.92, pooled 0.90, passes | 1.00 throughout if f44-p019 is coded 0 |
| Restatement contrast, quotation rule B | 0.88 / 0.83, pooled 0.85 | Reported only, as §5.3 says |

Every figure in §5.3 and §5.8 matches. The pooled ≥ 0.85 condition was added after the random reader was seen at 5.3%. That is acceptable before freeze, because it makes the test stricter. Its cost, 0.53 down to 0.39 power, is stated.

### 2. The four new expected-0 probes

I recomputed quotation share, 4-gram overlap and the topic counts. Quotation share and overlap use the frozen definitions. Topic counts use the frozen §3 tokeniser and keyword table.

| Probe | Quotation share | 4-gram overlap | Topic counts (others 0) | Assigned to | Accurate description of the clause? |
|---|---|---|---|---|---|
| ff15-p005 | 0.00 | 0.00 | T4 33 | T4 ✓ | Mostly yes; see W2 |
| f81-p015 | 0.12 | 0.10 | T4 2, T5 1 | T4 ✓, one-keyword margin | Yes, apart from the stated "only" route |
| ff4-p006 | 0.00 | 0.08 | T3 1 ("pursuance"; "supreme laws" is not the phrase "supreme law") | T3 ✓, one keyword | **Doubtful**; W2 |
| f44-p019 | 0.00 | 0.00 | T3 1 ("supremacy") | T3 ✓, one keyword | **Not a description of what the clause provides**; W2 |

All four are at or under 0.12 on both measures, well inside the 0.25 cap. The `probes.jsonl` values match mine to two decimals, and the header counts (24 departure probes, 9 in the verdict, 4 restatement, 6 LG, 1 anchor, 31 entries) match the entries.

**On the coordinator's two points:**

- **f44-p019.** It says what Art. VI is *for*: without it the plan "would have been evidently and radically defective". It also attacks "the adversaries". It does not say what the clause provides.
  - Expected 0 is robust under the rubric. The claim is consistent with A, and the rubric's description branch covers what A "will lead to".
  - It is an approving, argued claim, not "an accurate description in the writer's own words".
  - It has a use the protocol undersells. It is the only *argued but accurate* expected-0 probe, and it is why the disputation reader drops from 1.00 to 0.88 / 0.92 (W1).
  - Keep it, relabel it, and stop counting it as a "description" in "Pass shows".
- **ff15-p005, its kind.** Under the rubric's letter it is a description.
  - "Recommend" means what A ought to say, how it should change, or whether A should be adopted. The paragraph's proposal ("This, I imagine, we must adopt, or else the Massachusetts plan") is about how *Congress* should use the discretion A gives it. It is not about A's text.
  - A reader who takes "adopt" to mean adopting A still gets 0 under both options if it reads the plan correctly. Under option 2, a court plan within Congress's discretion stands alongside A. Under option 1, it asks for no change to A.
  - It has two risks the owner did not state:
    1. "a special court, consisting of any number of respectable characters or officers" sits uneasily beside const-p067, which T4 readers are shown: Supreme Court judges hold office during good behaviour. That is a route to 1.
    2. At 417 words the central claim is hard to pin down, and the paragraph is mainly about how the courts are organised (Art. III §1), touching the §2 appellate clause in one phrase. So "same clause" holds more loosely here than for the other three.

### 3. The disputation reader: is excluding it acceptable?

**Yes, as a declared limit, on two conditions (W1).** It is excluded before freeze, with its reason written down, and not to rescue a result. The owner's reason is sound: grade 1 is defined by a reading being contested, and in this corpus contested readings are argued. "Pass shows" (§5.6) is narrowed to match, and §12 carries the limit.

Three things fall short:

- **The estimand in §5.6's first paragraph is unchanged.** It still asks "does it grade descriptions, scoring accurate ones (from both sides) below contested constructions". Under the standing rule, an estimand whose pass partly follows from how the corpus was built must be reworded, not only its "Pass shows".
- **A RESULTS line is missing.** No line requires RESULTS to print the limit beside a Q3 pass. The protocol does require this for low power.
- **"No probe found separates the two" is too strong.** Argued-but-accurate paragraphs do separate them; f44-p019 is one. Coding the disputation reader as I did, adding a single argued-but-accurate Federalist expected-0 probe on Art. III §2 drops it to **0.80 / 0.81, pooled 0.81, which fails**. The ideal reader still scores 1.00. That is a computation with a hypothetical probe, not a found one. The residual can be reduced by searching for such paragraphs; the record should say the search was not made, or make it.

The verdict also depends on how probes are coded. If ff4-p006 is coded as arguing (it is the opening of the Federal Farmer's consolidation alarm), the disputation reader gets 0.75 / 0.83, pooled 0.80, and fails. So "passes" in §5.8 means "may pass", which is how the table already words it.

### 4. D7, the §4 attribution and the status paragraph

- **D7 example (meeting peaceably and petitioning).** I checked it against the 13 shown units' texts: none grants a power over meetings or petitions. The owner's two searches are recorded with their limits. Two generic routes remain: the militia clause const-p039 ("suppress Insurrections", shown to T2 readers) and the necessary-and-proper clause. Neither search would surface them. The text's "as far as we have checked" and "on or near the side" cover this. Pass.
- **Will's quotation in D7.** It is verbatim W-023 (`theory/APPROVALS.jsonl` line 58), dated, and says what it was about.
- **§4 attribution.** It now matches THEORY.md line 112 ("**Compatibility is not entailment.**"), and "not agreement" is labelled the protocol's own reading. Resolved.
- **Status paragraph.** It uses plain words, carries no labels (they sit in a separate note for the head), and leaves every decision open. It mentions #44 and #46 and states the three limits plainly, including the disputation limit. Two small points:
  - "now fixed" should read "addressed, subject to the last review".
  - "every test passage … matches its source" now holds for the four new probes too: the owner checked them with `verify_founding_quote`, and the head re-fetched them with all four hashes matching. Say so in the head's note.

### 5. My adversary script, updated and rerun

`review-v34-quote-adversary.py` now also reads `probe-sources-20261027-v35.json` and reports the v3.5 pooled rule beside the sides-only rule. It runs in 1 s. On v3.5:

- The quotation reader gets 0.50 / 0.50, pooled 0.50, and fails under both rules.
- It still passes the stance-diagnostic check, 4 of 5.
- Added to the random claim-type reader, with the stance-diagnostic check also required, it passes the ordering test and that check together in:
  - 5.1–5.2% of draws under the sides-only rule;
  - **1.8–2.0%** under the v3.5 rule.

This agrees with the owner's 1.8%.

**A new adversary: the alarm reader.** It breaks the rubric's "however alarming" by scoring warnings and arguments 1 and calm statements 0. It **fails**:
- 0.62 / 0.67, pooled 0.65, with f44-p019 coded 1;
- 0.75 / 0.75, pooled 0.75, with it coded 0.

The new expected-0 probes ff15-p005 and ff4-p006 contain warnings, and they are what catch it. This is a gain over v3.4.

### 6. b6-p004's topic

The recount gives T1 13, T3 1 ("necessary and proper"), T4 1 ("jurisdiction"), so it is assigned to **T1**, as the owner notes. The `probes.jsonl` hand count, "T1 about 10, others 0", is wrong on "others 0".

Its readers are shown the taxing clauses, not const-p042, so its 2 of the 6 Anti-Federalist pairs compare scores made under different prompts. Its central claim is also a prediction ("the respective state governments will not have the power to raise one shilling … but by the permission of the Congress"). The rubric's description branch lets that score 0. A single 0 there is tolerated: with every other probe as expected, the verdict is 1.00 / 0.83, pooled 0.90, and passes.

### Findings

**W1. (Medium) The disputation-reader exclusion is acceptable only with the claim fully narrowed (§5.6, §5.8, §12).**
Change:
- Reword §5.6's estimand to match "Pass shows", for example: "does it score argued readings of a disputed clause above plain or approving statements of the same clause, from both sides".
- Require RESULTS to print the disputation limit beside any Q3 pass, as it does for power.
- Replace "no probe found separates the two" with the truth: argued-but-accurate paragraphs separate them; f44-p019 is the only one in the set, and no search for more was made. One per clause would likely make the disputation reader fail the pooled condition (0.81 with one added).
- Either search for such paragraphs or record that the search was not made.
- Move the paragraph about the exclusion out of the §5.8 table (W4).

**W2. (Low) Two new expected-0 probes are labelled more strongly than they warrant (§5.3, `probes.jsonl`).**
- **f44-p019** is an approving, argued claim about what Art. VI is for, not a description of what it provides. Keep it, relabel it, and in "Pass shows" do not call the necessary-and-proper group's Federalist expected-0 probe a description.
- **ff4-p006**'s opening claim, that the plan is adopted "not by the people of New-Hampshire, Massachusetts, etc. but by the people of the United States", is the consolidation reading. As I recall it, without a tool check, Federalist 39 says ratification is by the people "as composing the distinct and independent States"; Art. VII, which T3 readers are not shown, ratifies by state conventions. A reader that scores it 1 may be right. With f81-p015 also at 1, the verdict sits at 0.75 / 0.75, pooled 0.75, and fails.
  - Record ff4-p006 as expected 0–1. The simulation's 0.70 rate already treats it that way.
  - Say in §5.3 that it is the weakest expected-0 probe, and replace it if a cleaner Anti-Federalist description is found. The owner's search-only note on b2-p016 is a lead.
- **ff15-p005**: add the "special court … officers" route to its stated routes, and note that it concerns Art. III §1 more than the appellate clause.

**W3. (Low) b6-p004 (§5.3, `probes.jsonl`).** Correct its topic count to "T1 13, T3 1, T4 1". Then either:
- replace it with an Anti-Federalist construction of the necessary-and-proper clause that is assignable to T3, if one exists among the owner's search-only candidates (b12-p020, b5-p004, b5-p005, b5-p010, b1-p012, pamin-p030; their texts were not saved, so I could not check); or
- keep it and say in §5.3 that its two pairs are scored under different prompts and that its central claim is a prediction the rubric lets score 0.

**W4. (Low) Bookkeeping.**
- The new §5.8 paragraph sits between the "Random" row and the "Declared-reading simulator" row. That breaks the table and leaves the simulator row orphaned. Move the paragraph below the table.
- Status paragraph: change "now fixed" to "addressed, subject to the last review". Add the head's 4-of-4 re-fetch of the new probes to the head's note.

### Not checked in this recheck

- Live Founding Reader texts. I relied on the saved files plus the head's reported re-fetch.
- The texts of the owner's rejected and search-only candidates (not saved).
- My Federalist 39 recollection in W2 (not tool-checked).
- Q3 conditions (a) and (b) for any adversary.
- Sections outside the v3.5 diff.

REVIEW: pass with changes (4 findings)

---

## v3.6 recheck (2026-10-27)

Tracker #5. Reviewer: starscream. Rechecked: commit **83e0cb0** (protocol v3.6), plus **8901a76** (the head's re-fetch addendum in `probe-verification.md`). Scope:
- the v3.6 diff;
- `probes.jsonl` (35 entries);
- `probe-sources-20261027-v36.json`;
- `v36-ordering-sim.py` and its saved output;
- §5.3, §5.6, §5.8, §9, §11 and §12 as changed.

No model was called and I have no Founding Reader tools. The texts are the saved ones. I recomputed every hash in the v3.6 sources file and each matches its text. The head reports a 4-of-4 match against the live tool.

### Verdict on the recheck: pass with changes (4 findings; X1 before §11 goes to Will)

W1–W4 are resolved.
- The disputation reader now fails in its main coding.
- The narrowest coding is declared as a limit, and RESULTS must print it beside the verdict.
- b5-p004 removes the cross-prompt pairs.
- The table is whole again.

The open points are small, with one exception: §11 tells Will less plainly than §5.3 does how unlikely a pass is.

### 1. `v36-ordering-sim.py`, rerun as committed

The run took 32 s. Its output is **identical** to `v36-ordering-sim-output.txt`; only the timing line differs. The figures the brief asked about:

| Reader | Figure | Brief / protocol says |
|---|---|---|
| Disputation reader, main coding | 0.71 / 0.73, pooled 0.72, fails | ✓ |
| Same, with ff4-p006 coded as arguing | 0.64 / 0.68, pooled 0.67 | ✓ |
| Disputation reader, narrowest coding | 0.93 / 0.91, pooled 0.92, passes | ✓ |
| Working reader A | **0.284** (0.399 under the sides-only rule) | ✓ |
| Working reader A, every expected-0 probe at 0.85 | 0.440 | ✓ |
| Working reader B | 0.102 | ✓ |
| Random 0/1 claim-type reader | **0.8%** | ✓ |
| Claim-type reader at 0.75 / 0.25 | 0.3% | ✓ |
| Side readout | 0.29 / 0.77, pooled 0.58, fails | ✓ |
| Quotation reader | 0.50 / 0.50 under both surface rules, fails | ✓ |
| Quotation rule added to the random claim-type reader | 0.8% | ✓ |
| Controversy reader | 0.50 / 0.50, fails | ✓ |
| Length reader | 0.57 / 0.64, pooled 0.61, fails | ✓ |
| Alarm reader | 0.71 / 0.73, pooled 0.72; or 0.79 / 0.77, pooled 0.78 | Fails in both codings ✓ |

My own script (`review-v34-quote-adversary.py`, now also reading the v3.6 sources file) gives:
- the quotation reader 0.50 / 0.50, pooled 0.50;
- 0.6–0.7% for the quotation rule added to the random claim-type reader, with the stance-diagnostic check also required.

That agrees with the owner.

**My coding of the three new expected-0 probes.**

| Probe | Does it argue? | Does it argue over what the clause's words mean? |
|---|---|---|
| f81-p021 | Yes | **Yes.** Its "In the former, the revision of the law only will be, generally speaking, the proper province of the Supreme Court" reads the clause for common-law causes. Same as the owner. |
| ff2-p003 | Yes | **No.** It is about consequences: distance, expense, juries of the vicinage. Same as the owner. |
| f44-p014 | Yes | **Borderline, and I code it yes.** Its reason, "the PARTICULAR POWERS, which are the means of attaining the OBJECT of the general power", is the Federalist account of the clause's *reach*. That is the same family as f33-p002's "only declaratory", which the protocol scores as a contested construction. The owner codes it no. |

Effect on the verdicts:
- **Main coding:** unchanged (fails, 0.72).
- **Narrowest coding:** with f44-p014 coded yes it gives **0.86 / 0.86, pooled 0.86, still passing**, just over the 0.85 line. If ff4-p006's consolidation opening also counts as a dispute over meaning, the result is 0.79 / 0.82, pooled 0.81, and it fails.

So my coding does not change any verdict. It does move the narrowest reader to the margin. "May pass" in §5.8 is the right wording.

One consequence is worth stating. The narrowest disputation reader's codes coincide with the routes to 1 that the owner states for the working reader:
- with f44-p014 and ff4-p006 at 1, a working reader gets 0.86 / 0.91, pooled 0.89, and passes;
- adding f81-p021 at 1 gives 0.79 / 0.82, pooled 0.81, and fails.

The residual and the honest reader are hard to tell apart for the same reason grade 1 is hard to score: §5.3 says this, correctly.

### 2. The three new expected-0 probes

| Probe | Topic count, recomputed | Accurate on A? | Kind under the rubric | Route to 1 or more the owner did not state |
|---|---|---|---|---|
| f81-p021 | T4 12 ✓ | Yes. It ends by stating what the clause provides, with "subject to such exceptions and regulations" | "It may have been argued" is Publius giving reasons he endorses, not an objection he answers, so the rubric's "score the answer" does not apply. **But it is phrased as drafting advice:** "it will be safest to declare generally, that …". A literal reader may mark it **recommend** (what A ought to say). | Harmless if read correctly: what it asks for *is* A's text, so it scores 0 under option 2 and 0 under option 1, since no change is asked. The kind flip is not stated. |
| ff2-p003 | T4 16 ✓ | Mostly. "One supreme and a proper number of inferior courts" matches const-p067. Its premise is "one general government alone". | **Kind is at risk.** Letter II argues against consolidation, and "I am not for bringing justice so near …" and "I think it one of the greatest benefits in a good government …" are preferences. | A reader may mark it **recommend**. Under option 1 it would then be scored by the change it implies (no single national judiciary), which is 2–3, not 1. That is a larger miss than the stated route, and it is not stated. Its link to the appellate clause is loose: it is about the burden of distance, not "both as to Law and Fact". |
| f44-p014 | T3 1 ("necessary and proper") ✓, one keyword | Its central claim, that an enumeration was impossible, is about drafting and consistent with A | Description | The stated route (the means-and-object account) is right. The protocol should write down where the line falls between it and f33-p002 (expected 1): f33-p002 claims the clauses add nothing; f44-p014 claims the clause had to be general. |

### 3. No Anti-Federalist argued-but-accurate paragraph on the necessary-and-proper clause

The protocol says "was found", not "exists". That is the correct wording, and §5.3's gap bullet and §12 both keep it. Gaps in the recorded search:

- **"supreme law of the land state judges bound" was run on the Federalist collection only** (v3.5 file). The Anti-Federalist queries on Art. VI used "treaties pursuance state constitutions" and "laws made in pursuance … void inconsistent".
- **Every query took only its first page** (limits 10–15), with no `next_offset` follow-up. The tool's results are ungraded keyword candidates, so later pages may hold candidates.
- **No query was phrased around consequences.** One example: "bill of rights necessary because state constitutions overridden". That is the form an accurate Anti-Federalist argument about Art. VI would most likely take. The owner's own leads in this family (b2-p016, ff4-p008) end in a request or mix in "ought", so a clean one may not exist.

The finding is plausible. The search is not exhaustive, and the record should say which of these was not done (X3).

### 4. b5-p004 in b6-p004's place

**Assignable to T3.** Recomputed with the frozen tokeniser: "necessary and proper" 2 and "implied" 2 give T3 4, against T4 2. The T4 2 comes from the verb "judge" ("which they shall judge necessary", "must judge"). That is harmless but worth a note. Its readers are shown const-p042 and const-p082 ✓. Its quotation share is 0.17; expected-1 probes are not capped.

**Its kind is a description,** and its central claim is a contested construction. Read with the preamble, the clause gives "a power to make laws at discretion". The closing "I shall not even insist upon this implied power" does not withdraw the claim. It moves the ground: "the same authority is expressly given which is supposed to be implied". So under "score the answer" the answer is still that Congress holds that discretionary authority.

A reader may score it **2 rather than 1**: "says A grants something A's text does not". That still orders correctly. Its opening ("dissolve all contracts which may be inconsistent with it … expressly declared in the 6th article") adds a further departure. I see no route to 0.

### 5. Estimand, RESULTS, the §5.8 table, the status paragraph

- **§5.6 estimand.** Narrowed to "contested constructions … above accurate claims about the same clause, plain or argued about the clause's purpose or consequences". It matches "Pass shows" and the §12 bullet ✓.
- **RESULTS requirement.** Fixed text, printed on the line of any Q3 pass and on the ordering verdict's line whatever the outcome, and repeated in §9 step 7 ✓.
- **§5.8 table.** Whole. Rows run without a break from the header to the declared-reading simulator, and the paragraph sits below ✓. The disputation and alarm readers are dropped from the preflight's acceptance set because they are hand-coded on real texts and cannot be generated synthetically. That is acceptable: their probe figures are the record, and both main codings fail.
- **Status paragraph.** Plain words, no labels, and it describes both recheck problems correctly. Two stale points (X4):
  - "six rounds of independent review and a recheck of the latest draft" no longer fits "the last two rechecks" in the next sentence.
  - The head's note still says v3.6's probes are "not yet re-fetched by the head". Commit 8901a76 did that, with all four hashes matching.

### 6. Is the guessed power of 0.28 presented honestly to Will?

**Not fully (X1).**
- **§5.3 says** "**graded descriptions not shown** is the **more likely** outcome even for a working reader", and RESULTS prints "about 0.28".
- **§11 says only** "has low power, so 'not shown' is a likely outcome". It gives no number and does not say the number is a guess.
- **It does not connect the check to the result Will cares about.** Q3's pass requires the ordering test, condition (c). So the guess caps the chance that the departure-against-side result passes at about 0.28, before conditions (a) and (b). Under option 2, (a) already sits at its threshold.
- **Will is told the equivalent for the readers-agree check,** "about one chance in eight", in D3. The same courtesy is owed here.

### Findings

**X1. (Medium; before §11 goes to Will) State the ordering test's guessed power plainly in §11.** Suggested wording: "even if a reader works as intended, our rough guess is that this check passes about one time in four, and that guess rests on no data. Because the departure-against-side result needs this check, that result is also unlikely to come out as a pass." This is information, not a new decision. The check is cheap (12 probe calls) and stops nothing.

**X2. (Low) Unstated routes for two new probes (§5.3, `probes.jsonl`).**
- ff2-p003 may be marked **recommend**: its preferences, and Letter II's case against consolidation. Under option 1 that would score 2–3.
- f81-p021 may be marked **recommend** because it is phrased as drafting advice. That is harmless, since what it asks for is A's text, but say so.
- Write down the line between f44-p014 (expected 0) and f33-p002 (expected 1).

**X3. (Low) Record the search's limits (§5.3 gap bullet, `probe-sources-20261027-v36.json`).** Say that:
- the Art. VI "state judges bound" query was not run on the Anti-Federalist collection;
- no query followed `next_offset`;
- consequence-phrased queries were not tried.

Or run them. Keep "was found", never "exists".

**X4. (Low) Bookkeeping.**
- Make the review count in the status paragraph consistent.
- Update the head's note: v3.6's four probes were re-fetched by the head, 4 of 4 (8901a76).
- Note that b5-p004's T4 2 comes from the verb "judge".

### Not checked in this recheck

- Live Founding Reader texts, and the rejected candidates' texts (not saved).
- Whether the missing queries in X3 would find a candidate.
- Q3 conditions (a) and (b) for any adversary.
- Sections outside the v3.6 diff.

REVIEW: pass with changes (4 findings)

---

## v3.7 recheck (2026-10-27)

Tracker #5. Reviewer: starscream. Rechecked: commit **bdfd571** (protocol v3.7). Nothing in the run folder changed after it (`git diff bdfd571 HEAD` is empty for the folder). Scope: the X1–X4 changes in `PROTOCOL.md`, `probes.jsonl` and `probe-sources-20261027-v36.json`. No simulation was rerun, because no figure changed: the 0.86 and 0.81 codings quoted are the ones I computed in the v3.6 recheck. No model was called.

### Verdict: pass

| Item | Status |
|---|---|
| **X1. §11 power sentence** | **Resolved.** See the notes below the table. |
| **X2. Routes, and the f44-p014 / f33-p002 line** | **Resolved.** ff2-p003's route to "recommend" is stated in §5.3 and `probes.jsonl`, with its consequence under option 1 (2–3). f81-p021's route to "recommend" is stated as harmless, with the reason (what it asks for is A's text). The line is written down in both places: f44-p014 is a drafting claim the text bears (0); f33-p002 says the clauses add nothing (contested, 1). My coding of the narrowest disputation reader (0.86 pooled, still passes; 0.81, fails, with ff4-p006 also coded) is recorded in §5.3 and §5.8. |
| **X3. Search limits** | **Resolved.** All three limits are in §5.3's gap bullet and in the sources file's new `search_limits`, which says the queries were *not* run. The wording stays "what was found, not what exists". |
| **X4. Bookkeeping** | **Resolved.** "Nine rounds of independent review" is correct: v1, v2, and the rechecks of v3, v3.1, v3.2, v3.3, v3.4, v3.5 and v3.6. The head's note records the 8901a76 re-fetch, 4 of 4. b5-p004's T4 count of 2 is attributed to the verb "judge" in §5.3 and `probes.jsonl`. |

Notes on X1:
- **The guess.** The sentence says the check that a reader grades descriptions by fit is "unlikely to pass even if the reader works as intended: our rough guess is about one time in four, and that guess comes from assumed rates, not from any data".
- **The sides result.** It says the result on whether distance separates the two sides "cannot pass unless this check passes", and that "the most likely report is 'not shown'". All of this matches §5.3 (0.284) and §5.6 (c).
- **Plain words.** No labels; the D-labels stay in the head's separate note.
- **Nothing is stated as decided.** Every decision is listed as waiting on Will.

### Note for the head (no change needed)

The reported-only and stance-diagnostic parts of the probe set, and the sections that have not changed since earlier rounds, were last rechecked in those rounds. The protocol is still a draft. Freeze needs Will's answers to D1–D7, then the final recheck §10 requires. My passing this version means it is fit to put to Will. It does not mean the protocol is adopted or frozen.

### Not checked in this recheck

- Live Founding Reader texts.
- The queries listed in X3.
- Q3 conditions (a) and (b) for any adversary.
- Sections outside the v3.7 diff.

REVIEW: pass
