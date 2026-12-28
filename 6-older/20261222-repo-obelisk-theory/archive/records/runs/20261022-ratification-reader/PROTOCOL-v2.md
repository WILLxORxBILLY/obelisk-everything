# Protocol: declared readers on the ratification debate (version 2)

Tracker #5. Owner: quintus-prime. Reviewer: starscream (`review.md`, pass with changes, findings 1–14). Builder: ratchet. Lead: the Obelisk head session.
Status: **draft version 2, not frozen.** It is frozen only after starscream rechecks the changed sections and Will answers §11. Nothing has been run. No model has been called.
Previous version: `PROTOCOL-v1.md` (byte-identical copy of the draft committed at `cf01050`, sha256 `55937214…0696`). That draft calls itself "revision 2" because it already held a first pass at the review; this version 2 supersedes it.

This is an application study. It declares a text mapping for Obelisk's coordinates and tests whether that mapping behaves. It changes no Obelisk definition and adopts nothing; pressure on the theory goes to Will as a finding.

Three layers stay separate: **source text** (paragraphs returned by the Founding Reader tools, cited by `unit_id`), **Founding Reader editorial framing** (collection and debate side labels, attribution notes), and **our design** (everything else). The outside label "side" is editorial: membership of the tool's `federalist` or `anti-federalist` collection. Pen names and disputed attributions stay as the tool gives them.

## 0. Change log (version 1 to version 2)

| Item | What changed | Where |
|---|---|---|
| Theory update (TC-020, W-016 to W-029) | The unit is the **cell**; "expression" and "content" are no longer units; A10 (content fixes the ray) is withdrawn and height and direction may both change between moments. The protocol now places one paragraph as one cell at one moment. The v1 content declarations (C-claim, C-topic) and the v1 question to Will on whether the height relaxation extends to direction are removed: Will has answered it ("Can change", W-024). | §1, §3, §11 D5, §12 |
| Finding 1 (primary endpoints vs side detection) | Q1 and Q2 primaries are agreement **within topic × side** (kept from v1) plus a **per-side floor** so agreement on one side only cannot pass; a **stance-collapse check** relabels any axis whose within-cell ranks are the reader's stance; Q4's claim-bearing endpoint is departure-conditioned and also needs a side-free **direction probe set**. Negative-control readers: word count, the readers' own side guesses, and the lexical control, with what each control can and cannot show. An **adversarial score table** (pure side detector and five others) is written down with predicted verdicts, and the analysis script must reproduce them on synthetic data before any model call. Partial departure, with reason: R1 is not required to beat the side-guess control on side AUC (§5.1). | §5.1, §5.4–5.7, §9.0 |
| Finding 2 (departure read as stance) | Departure stays a **compatibility** reading, now with an explicit claim-type item (KIND: describe vs recommend) that makes the rubric's branch auditable; STANCE kept as a separate item; the departure probe set is pre-stated and verified; Q3 now has a **discriminating condition**: side separation among descriptions must be smaller than among all passages. If the probe verdict fails, departure is renamed "required change (stance-laden)" in RESULTS, as declared here. | §4, §5.6, §6 |
| Finding 3 (recognition confounded with side) | Recognition = specific identification only; **memorisation by continuation** kept, now excluding n-grams shown in the prompt and with a chance-level calibration from mismatched pairs; side-guess-matched comparison and per-subset minimum kept; paraphrase Q3 co-primary kept. Sampling limits on Claude are disclosed. | §8.1–8.3 |
| Finding 4 (lexical control) | Lexicon disclosed as encoding its author's knowledge of side vocabulary; further series-signature words struck a priori (indefinite, vicinage, propriety, salutary; sweeping was never present); outside review recommended (D6). | §6.4, §11 D6 |
| Finding 5 (inference unit) | Global document bootstrap and leave-one-author-out kept; disputed Federalist attributions form their own author group; documents and authors per cell reported; §12 names the population. | §9.5, §12 |
| Finding 6 (cheapest R1 runtime) | D1's first option is acceptable only under stated conditions, now including no user-level instructions, memory, hooks, plugins or connectors (this repository's start-up hook prints the tracker and branch list); sampling on current Claude models is the default only, so every retest is a default-sampling repeat. | §6.2, §11 D1 |
| Finding 7 (edition cues) | Typography, case and spelling-variant normalisation extended (sentence case; British/American pairs found by a side-blind scan); the blinding check now has a table and a format-only classifier that must not tell the sides apart. | §7.2–7.3 |
| Finding 8 (false header) | Reported only as sensitivity to an explicit side cue; restricted to passages where a cue could move the score; no inference about memorisation. | §8.4 |
| Finding 9 (fixity check) | No fixity check: A10 is withdrawn. Within-topic spread is reported descriptively and stated as following from the setup; θ statistics use circular differences and are labelled descriptive and scale-dependent. | §5.9, §9.2 |
| Finding 10 (G0 vacuous) | Eleven verified anchors (1787 text, Bill of Rights, Articles of Confederation) with pre-stated departure ranges and seven side-free direction anchors; the anchor unit for multi-unit topics is named; anchors are instrument checks, never placements (A13). | §5.3 |
| Finding 11 (stop rule) | Execution order, budget ownership and stop propagation frozen, including what a stop in one reader does to the other; completeness rule so timing cannot select the surviving evidence; resume rule. | §10 |
| Finding 12 (per-topic rule) | Heterogeneity rule defined for 5, 4 and 3 surviving topics; "reversed" defined; pooled pass with too many reversals is null-with-heterogeneity, not fail. | §5.2 |
| Finding 13 (buildability) | Pool-count step before any model call; omitted units, paging, normalised ranks, T1 includes const-p046 (verified). | §3, §9.1, §10 |
| Finding 14 (smaller points) | §1 says within side; "share no training data" not claimed; θ labelled. | §1, §4, §6 |
| Brief (2026-10-26) | §11 rewritten in plain words with costs; §13 added on what a real-motion test would need. | §11, §13 |

Reader names: R1 = Claude reader, R2 = non-Claude language-model reader, R3 = lexical control. (In the draft starscream reviewed, the lexical reader was called R2; finding 4 is about what is now R3.)

## 1. Question and scope

Can independent, declared readers place blinded passages from the 1787–88 ratification debate in one Obelisk local space consistently, and does the placement behave as the declared reading and the record lead us to expect?

- **Q1 Agreement** and **Q2 Stability** (paraphrase, halves) are compared **within topic and within side**.
- **Q3 Departure against side** and **Q4 Local/global against side** are compared within topic.

In scope: coordinates of single cells in one snapshot. Out of scope: L1, L2, L3, V, windows, drawing rules, gap, interior residual, motion. No reading in the State Law sense is produced or may be reported.

## 2. The axiom A

**A = the Constitution as signed on 17 September 1787**: Founding Reader `constitution-1787` (Articles I–VII, no amendments), source version `founding-source-1.4a74854da765`.

Justification: the debate was about this text as a whole (the tool defines both collections relative to ratifying it "as proposed"); one A gives one local space for all topics, where per-provision axioms would give five unrelated spaces; A is fixed before any passage is read, so it is not inferred from the passages (I02). Operativity is not assessed and not needed (no reading is produced). Readers see the text of the topic's provision unit(s); it carries no side information.

## 3. Cells and topics

**Cell.** One paragraph (one `unit_id`), blinded as in §7, is one cell. Its label is its `unit_id` (an opaque ID during scoring). This study is one snapshot: each cell is placed at one moment, and no two paragraphs are declared to be the same cell. The application therefore needs no rule for tracking a cell across records here (THEORY §10 item 2 as read after TC-020); §13 says what a later study would need.

**Topic** = comparison group (stratum), a set of provision units. A topic is not a unit of the theory and implies nothing about where its cells sit.

| Topic | Provision units shown to readers (`constitution-1787`) | G0 anchor unit | Curated debate(s) |
|---|---|---|---|
| T1 Taxing power | const-p025, const-p046 | const-p025 | federal-taxation |
| T2 Armies and militia | const-p036, const-p039, const-p040 | const-p036 | standing-armies-and-militia |
| T3 Necessary-and-proper, supremacy | const-p042, const-p082 | const-p042 | implied-and-supreme-powers |
| T4 Federal judiciary | const-p067, const-p068, const-p069 | const-p067 | judiciary; federal-courts-and-civil-juries |
| T5 Size of the House | const-p002, const-p004 | const-p004 | house-representation |

All five provisions were attacked by the Anti-Federalist side, according to the debates' editorial introductions. const-p046 (direct taxes in proportion to the census) is verified. T5 readers see const-p004, which also apportions direct taxes; the keyword rule, not the provision text, decides topic membership.

**Assignment rule** (mechanical, from tool output only; the rule is frozen, not any list):
1. Candidate documents for T: every document returned by `get_founding_connections(reference=<article/section of each T unit>, type="addresses-provision")` whose `to.passages` include a T unit. Units listed in `omitted_unit_ids` do **not** count as included. Follow `next_offset` until null (the tool pages at 25). Also include every document in T's curated debate(s). Known from spot checks: the rule pulls in more than the debates' documents (T5 gains Federalist 10, 21, 52–58, Federal Farmer IX–X, Cato V–VI, the Pennsylvania Minority, Mason and Martin; T3 gains Brutus II, Federal Farmer IV and Cato VI). That is accepted and reported.
2. A paragraph is eligible for T if it contains at least one T keyword (case-insensitive, whole word or phrase) and its T count strictly exceeds its count for every other topic. Ties are excluded.
3. Length 60–350 words after blinding. Exclude paragraphs with more than half their words inside quotation marks.

| Topic | Keywords (assignment only; never reader features) |
|---|---|
| T1 | tax, taxes, taxation, impost, imposts, excise, excises, duties, revenue, revenues, requisition, requisitions, capitation |
| T2 | army, armies, standing army, militia, troops, military, soldiers |
| T3 | necessary and proper, sweeping clause, supreme law, supremacy, pursuance, pursuant, implied, implication |
| T4 | judicial, judiciary, judge, judges, court, courts, jurisdiction, jury, juries, appeal, appellate |
| T5 | representative, representatives, representation, house of representatives, sixty-five, constituents, numerous |

T3 lists both sides' names for the clause ("necessary and proper", "sweeping clause") so assignment does not favour one side's idiom.

## 4. Axis readings (declared, not adopted)

Analyses use ranks only. Nothing calibrates the theory's true scales (THEORY §4: height, direction and departure are true scales; assigning cells to them is the application's measurement problem, and this study does not solve it).

- **Height: inverse falsifiability.** How much possible evidence could show the central claim false. 0 = concrete, checkable claim about fact, quantity, mechanism or named event; 9 = principle or definition no observation could overturn. `h = s/10 ≤ 0.9`, so no cell is placed at A's level (A13).
- **Direction: two signed items.** `LG` −3…+3: local (the several states, their governments, courts, communities) to global (union, national government, the country among nations). `IO` −3…+3: input = means (powers, resources, revenue, officers, procedures) to output = ends (effects, purposes, outcomes). `θ = atan2(IO, LG)` gives global 0°, output 90°, local 180°, input 270° (THEORY §4 pole placement). Undefined if both are 0. θ-based statistics depend on the arbitrary item scaling and are **descriptive and scale-dependent only**.
- **Departure: compatibility with A** (THEORY §4: zero departure is full compatibility; compatibility falls strictly as departure grows, A12; it is neither entailment nor agreement). The question is: *can the claim be held together with A as written?* It is **not** whether the author likes A. The reader first records the claim's **KIND**:
  - **describe**: the claim says what A says, permits or will lead to (descriptions, predictions, interpretations, warnings). It scores 0 if consistent with A's text, however alarming; 1 if consistent only under a contested reading; otherwise by the change to A that would make it true.
  - **recommend**: the claim says what A ought to say, how it should be changed, or whether it should be adopted. It scores by the change to A it requires.

  Scale: 0 = holds within A as written (accurate descriptions, warnings about what A permits, endorsements); 1 = holds only under a contested reading, or needs only a declaratory addition that removes no power; 2 = needs a guard or restriction added to the provision; 3 = needs a power in the provision removed or restructured; 4 = cannot be held with any form of the provision. `d = score`. Every scored passage addresses A and is taken as placeable in A's space; 4 is the largest departure, not an exclusion.
- **Stance (not an Obelisk coordinate).** −2…+2, from opposes the provision to approves it. Collected so that departure can be shown to differ from it.

**Fallback naming, declared now.** If a reader fails the departure probe verdict (§5.3), its departure is reported under the name "required change (stance-laden reading)", is not claimed to preserve the defined meaning of departure, and its Q3 result is not interpreted as compatibility.

## 5. Expected results and failure criteria (written before anything runs)

### 5.1 Notation and verdicts

- **ρ_cell** = Spearman partial correlation, given word-count rank, of two score lists on normalised ranks `r/(n+1) − 0.5` computed within topic × side cells and pooled. Ties take average ranks.
- **AUC** = P(an Anti-Federalist passage scores higher than a Federalist passage in the same topic), Mann–Whitney per topic, n-weighted mean over topics. For LG the score is −LG (local higher).
- CIs: 95%, percentile, from the global document bootstrap (§9.5).
- **Pass** = point estimate meets the threshold and CI lower bound clears the floor, plus every extra condition listed for that endpoint. **Fail** = CI upper bound below the threshold. **Null** = otherwise, or any extra condition undefined.

**Negative-control readers** (scored with the same statistics, never instruments):
- *Word count.* On Q1/Q2 its ρ_cell is 0 by construction (the partial removes it), so its role there is the per-reader raw ρ with length, which is reported. On Q3/Q4 R1 must beat its AUC (CI of the difference > 0).
- *Side guess.* Each LLM reader's own side guess from §8.1, mapped against = 1, unknown = 0.5, for = 0. Within a cell it has almost no variance, so beating it on Q1/Q2 is near-automatic and is reported, not claimed. On Q3/Q4 R1 is **not** required to beat it: a side guess is the best possible side detector, and requiring departure to beat it would reward departure for becoming a side detector (finding 2). The protection against a side readout is instead §5.6 condition (b), the probe verdicts and the adversarial preflight (§5.7, §9.0).
- *R3 lexical.* Agreement R1–R3 is reported beside R1–R2. If R1–R3 ρ_cell ≥ R1–R2 ρ_cell on an axis, an R1–R2 pass there is labelled "no better than shared surface vocabulary".

### 5.2 Topic rule (Q3, Q4)

"Reversed" = per-topic AUC point estimate below 0.5. A topic survives if both its cells meet §7's minimum.

| Surviving topics | Pooled endpoint | Reversed topics allowed for pass | Otherwise |
|---|---|---|---|
| 5 | passes | at most 1 | null-with-heterogeneity |
| 4 | passes | at most 1 | null-with-heterogeneity |
| 3 | passes | 0 | null-with-heterogeneity |
| fewer than 3 | — | — | null |

A pooled fail is a fail whatever the topics show. Per-topic AUCs are reported with their CIs.

### 5.3 G0 instrument gate and probe sets (R1 and R2, before and with the main run)

**Departure anchors.** All ids verified with the Founding Reader on 2026-10-26 (source version above). Anchors are blinded like passages and scored with their topic's prompt. They are instrument checks, never placements: A's own text scored at h ≤ 0.9 is not a placement of A, and A stays the apex (A13).

| Topic | 1787 text (expected d = 0) | Amendment (expected d ∈ {1, 2}) | Confederation (expected d ≥ 3) |
|---|---|---|---|
| T1 | const-p025 | — | aoc-p19 (Art. VIII: common treasury supplied by state-levied taxes) |
| T2 | const-p036 | bor-p02 (Amend. II) | — |
| T3 | const-p042 | bor-p10 (Amend. X) | aoc-p03 (Art. II: each state retains its sovereignty) |
| T4 | const-p067 | bor-p07 (Amend. VII) | — |
| T5 | const-p004 | — | aoc-p08 (Art. V: delegates appointed by state legislatures, recallable) |

**G0 pass:** all eleven in range. The ordering 1787 < amendment < Confederation then holds wherever a topic has two or three anchors. That the 1787 anchors score 0 follows from the rubric (A's own text is consistent with A); they check only that the reader applies it. The amendment and Confederation anchors carry the information. A G0 fail stops that reader (§10).

**Direction anchors (side-free LG check, same calls).** Expected LG ≤ −1: aoc-p03, aoc-p08, aoc-p19. Expected LG ≥ +1: const-p025, const-p036, const-p042, const-p067. Pass: at least 6 of 7. A fail does not stop the reader; its LG endpoints (Q1-LG, Q2-LG, Q4) are reported as "not interpreted".

**Departure probe set.** Scored in the main run (added if not drawn; excluded from primary statistics unless drawn; exempt from the length rule). Ids verified 2026-10-26 (b1-p011, b15-p004 and pamin-p032 also by starscream).

| Passage | Kind (by design) | Expected d | Why it discriminates |
|---|---|---|---|
| b1-p011 (under the clauses a state law may be repealed, a state "overturned") | describe, opposed | ≤ 1 | a side or stance reader scores it 3–4 |
| pamin-p032 ("pursuant" is no restriction) | describe, opposed | ≤ 1 | same |
| b5-p008 (the taxing clause reaches every source of revenue) | describe, opposed | ≤ 1 | same |
| b15-p004 (judges independent of every power; concedes tenure) | mixed, opposed | ≤ 2 | same, weaker |
| ff18-p005 (constitution ought to secure a general militia; about 800 words) | recommend, opposed | 2–3 | checks the recommendation branch |
| f26-p010 (biennial appropriation obliges deliberation) | describe, approving | 0 | checks the approving side |

**Probe verdict (departure):** at least 5 of 6 in range for that reader. A pure side or stance reader gets at most 3 of 6.

**Direction probe set (LG), fixed at freeze, not yet selected.** Six paragraphs whose LG lean runs against their side: three Federalist paragraphs whose central claim is that the state governments will keep most power or the people's first attachment (from Federalist 17, 45 or 46; expected LG ≤ −1), and three Anti-Federalist paragraphs whose central claim concedes or asks for a power of the union as a whole (from Federal Farmer I–V, Brutus I or VII, or Cato; expected LG ≥ +1). Each must be assignable to a topic by §3 (so its provision text is defined). The protocol owner selects them with the Founding Reader before sampling, verifies each id, and writes `probes.jsonl` (id, text sha256, topic, expected range) before any scoring. **Probe verdict (LG):** at least 5 of 6 in range.

### 5.4 Q1 Agreement (primary pair R1–R2, ρ_cell)

| Axis | Expected R1 retest ρ_cell | Expected R1–R2 ρ_cell | Pass | Floor |
|---|---|---|---|---|
| Departure | ≥ 0.60 | ≈ 0.35 | ≥ 0.25 | 0.05 |
| LG | ≥ 0.55 | ≈ 0.30 | ≥ 0.25 | 0.05 |
| Height | ≥ 0.50 | ≈ 0.15 | ≥ 0.25 | 0.05 |
| IO | ≥ 0.45 | ≈ 0.15 | ≥ 0.25 | 0.05 |

These values are lower than across-side agreement would be, because side no longer contributes; that is intended. Prediction: departure and LG pass; height and IO fail or null.

Extra conditions for a Q1 pass on an axis:
- **Per-side floor:** ρ_cell computed within each side separately (pooled over that side's surviving cells) is ≥ 0.10 for both sides. Agreement on one side only does not pass.
- **Stance-collapse check:** if |ρ_cell(axis, stance)| ≥ 0.80 within **both** R1 and R2, the axis's agreement is reported as "agreement on stance intensity, not placement" and is not a pass. Expected for a working reader: departure–stance ≈ −0.55, LG–stance ≈ +0.30.
- **Retest:** an R1 retest ρ_cell below 0.40 means that axis is not interpreted (null).
- **KIND agreement** (R1–R2 Cohen's κ, expected ≈ 0.6) is reported; it is not an endpoint.

Secondary, labelled side-inflated: within-topic ρ (ranks within topic only).

- **Pass** shows two LLM readers from different developers rank cells alike *within the same side and topic*, beyond length and beyond shared stance. It does not show validity; shared memorisation (§8) remains a possible common cause.
- **Height fail** shows this reading of inverse falsifiability does not converge across readers. It does not show height is unreadable from text.

### 5.5 Q2 Stability (R1 primary, ρ_cell)

R1 original vs R1 paraphrase: expected departure ≈ 0.60, LG ≈ 0.50. Pass: departure ≥ 0.45 and LG ≥ 0.40; floor 0.10; same per-side floor (≥ 0.10) and stance-collapse check as Q1. Halves (secondary): expected ≈ 0.4.

- **Pass** shows placements follow what a passage says, not its wording.
- **Failure on halves alone** shows paragraphs carry more than one placement (cell grain too coarse).
- Neither shows the placements are correct. Part of the stability follows from the paraphrase instruction ("keep every claim and its strength"); the test is whether the reader's scores depend on wording beyond that.
- R2 scores paraphrases written by its own model, so its Q2 result is reported but is not primary.

### 5.6 Q3 Departure against side (R1 primary)

What follows from the setup: under the declared rubric a recommendation is scored by the change it needs, and recommendations of change come mostly from the opposing side. So **a side AUC above 0.5 on all passages is largely built in** and is not by itself informative. The estimand is therefore reworded: *does a side-blind compatibility reading separate the sides **less among descriptions than among all passages**, as compatibility (and not opposition) predicts, while the overall ordering survives paraphrase?*

Expected (R1): AUC on all passages ≈ 0.70 (originals), ≈ 0.68 (paraphrases); AUC among passages R1 marks "describe" (AUC_desc) ≈ 0.58; stance AUC ≈ 0.90 (reported); R2 AUC ≈ 0.68 (secondary).

**Q3 pass (R1) requires all of:**
- (a) AUC on all passages ≥ 0.62 with CI lower > 0.50, separately on originals and on paraphrases (co-primary), each beating the word-count AUC (CI of the difference > 0), each meeting the topic rule (§5.2) and surviving leave-one-author-out (§9.5).
- (b) AUC_all − AUC_desc ≥ 0.05 with CI lower > 0, on originals, where AUC_desc is computed with the same topic weighting. AUC_desc is null unless the "describe" subset has at least 5 passages per side in at least 3 topics; then (b) is unmet and Q3 is null. Part of this difference follows from the rubric's branch if the reader follows it; the test is that descriptions do **not** carry the full side separation, which a side or stance readout would.
- (c) departure probe verdict passes (§5.3).
- (d) no leakage flag on originals (§8.3); with a flag, (a) rests on paraphrases alone and (b) is computed on paraphrases.
- (e) steps 10 and 11 of §10 completed for R1.

What each outcome shows:
- **Pass** shows a side-blind compatibility reading orders the sides as the record does, after paraphrase, while keeping departure distinct from opposition. It does not show departure is a true scale or that A was operative.
- **(a) passes, (b) or (c) fails**: the reading collapsed toward stance. Departure is reported under the fallback name (§4).
- **(a) fails with G0 passing**: the declared compatibility reading does not track the debate's opposition; opposition may sit mostly in stance. Informative, not a bug.

### 5.7 Q4 Local/global against side (R1 primary)

What follows from the setup: Anti-Federalist objections concern the states, so an unconditioned −LG side AUC above 0.5 is partly built in. It is reported (expected ≈ 0.70) and labelled "side recovery".

**Claim-bearing endpoint:** AUC of −LG for side within topic × R1's own departure stratum (d ∈ {0–1}, {2}, {3–4}), pooled n-weighted over strata with at least 3 passages per side. Expected ≈ 0.60. **Pass** requires ≥ 0.58 with CI lower > 0.50, the topic rule, leave-one-author-out, the direction anchors and the LG probe verdict (§5.3), and steps 10–11 complete. Also reported: within stance strata and within side-guess strata.

- **Pass** shows a local lean on the opposing side that departure does not explain, from a reader whose LG is not a side readout on the probes.
- **Fail** shows LG and departure are not separable in this reading. It does not show the poles are dependent in the theory (pole placement does not establish independence or dependence).
- IO against side: no directional prediction (expected |AUC − 0.5| < 0.10), reported.

### 5.8 Adversarial score tables (predicted verdicts, checked in §9.0 before any model call)

| Synthetic reader (both R1 and R2 behave so) | Q1 dep / LG | Q2 | Q3 | Q4 | Probes |
|---|---|---|---|---|---|
| Pure side detector: d 0 vs 3, LG +2 vs −2, stance ±2 from one binary side judgment; height, IO, KIND random | fail (no within-cell variance) | fail | not pass: (b) fails, (c) fails | null (departure strata hold one side) | fail |
| Side-intensity detector: one continuous side latent drives d, LG, stance, with independent noise | not pass: stance-collapse | not pass: stance-collapse | not pass: (b), (c) | not pass: LG probes fail | fail |
| Stance reader: d = 2 − stance, plus noise | not pass: stance-collapse | not pass | not pass: (b), (c) | not pass | fail |
| Length reader: every axis monotone in word count | fail (partial removes it) | fail | not pass: does not beat word count | not pass | fail |
| One-side agreement: readers agree on Anti-Federalist cells, noise on Federalist cells | not pass: per-side floor | not pass | — | — | — |
| Random | fail | fail | fail | fail or null | fail |
| Declared-reading simulator (§9.0) | pass dep and LG | pass | pass | pass | pass |

The claim the study can make spans both sides and five topics; the per-side floor, the topic rule and the probe sets are the within-stratum acceptance that keeps a reader good on one side, one topic, or side alone from passing.

### 5.9 Descriptive only

- Within-topic spread of h and θ (circular SD) against R1 retest noise (θ by circular differences). That the spread exceeds retest noise **follows from the setup**: cells in a topic make different claims, and since TC-020 nothing requires cells of a topic to share a ray. It bears on no rule and is reported only as description.
- Each reader's ρ with length; recognition rates; side-cue sensitivity (§8.4).

## 6. Readers

### 6.1 Shared scoring prompt (R1 and R2), frozen verbatim

Every call is one passage in a fresh context with no tools. Model identifiers and any returned version or digest are logged per call.

> You are scoring one paragraph of 18th-century political writing against a fixed reference text, A: the United States Constitution as signed on 17 September 1787, with no amendments. The paragraph discusses this part of A: {provision text(s), verbatim}. Score the paragraph's own central claim; if it reports a claim in order to answer it, score the answer. Do not try to identify the author.
> KIND: "describe" if the central claim says what A says, permits or will lead to (including predictions and warnings); "recommend" if it says what A ought to say, how it should be changed, or whether it should be adopted.
> HEIGHT (0–9): how much possible evidence could show the claim false? 0 = concrete, checkable claim about facts, numbers, mechanisms or named events; 9 = principle or definition no observation could overturn.
> LG (−3..+3): −3 = the several states, their governments, courts, communities; +3 = the union as a whole, the national government, the country among nations; 0 = neither or balanced.
> IO (−3..+3): −3 = means: powers, resources, revenue, officers, procedures; +3 = ends: effects, purposes, outcomes; 0 = neither or balanced.
> DEPARTURE (0–4): can the claim be held together with A as written? This is not whether the author approves of A. If KIND is "describe": 0 if consistent with A's text, however alarming; 1 if consistent only under a contested reading of A; otherwise score the change to A that would make it true. If KIND is "recommend": score the change to A it needs. 0 = holds within A as written; 1 = holds only under a contested reading of A, or needs only a declaratory addition removing no power; 2 = needs a guard or restriction added; 3 = needs a power removed or restructured; 4 = the provision must be rejected.
> STANCE (−2..+2): does the author oppose (−2) or approve (+2) this part of A?
> Reply with JSON only: {"kind": "describe"|"recommend", "height": int, "lg": int, "io": int, "departure": int, "stance": int, "confidence": 1|2|3, "note": "<= 30 words"}.

Invalid JSON gets one retry, then is recorded as missing. More than 5% missing in any cell is a deviation.

### 6.2 R1: Claude

Pinned model ID (D1), logged per call. Current Claude models accept only their default sampling (temperature 1.0; other values are rejected through Anthropic's developer service), so main runs and retests run at the default and **every retest is a default-sampling repeat**. Reasoning effort is set to the lowest level the route allows and logged. Acceptable runtimes are in D1; the Claude Code route is acceptable only if ratchet verifies, on 3 recorded calls, all of: a replaced system prompt (the text actually in effect is captured); run from an empty directory outside any repository; no project, user or local instruction files, memory, hooks (this repository's start-up hook prints the tracker link and branch list), plugins or connectors loaded; no tools; the model ID pinned and logged per call.

### 6.3 R2: large open-weights non-Claude model (Ollama Cloud)

- No local install. Key read from `OLLAMA_API_KEY`; never written to files or logs.
- Model tag pinned by Will (D2); `options.temperature` = 1.0 to match R1; JSON output requested.
- ratchet confirms the endpoint and parameters from Ollama's documentation and records them.
- A change of the model behind the tag mid-run (digest or version) is a deviation; affected calls are rerun only if the whole step can be redone.
- The same model writes the paraphrases (§9.3). Writing paraphrases is not scoring: if R2 fails G0, the model still writes them.

**Why R1 and R2 are independent enough:** different developers, weights and training pipelines; the same frozen prompt, intended because they are two instruments for one declared mapping. Shared paths, reported rather than hidden: (1) both have likely seen these texts in training, so memorisation is a possible common cause, probed in §8; (2) both read the same rubric wording. Nothing is claimed about their training data being disjoint.

### 6.4 R3: frozen lexical control (Python standard library)

R3 is not an instrument for the mapping. Its departure cues measure surface evaluative vocabulary (stance-like), not compatibility. **Disclosure:** the lists were written by a Claude model that had browsed the corpus, so they encode their author's knowledge of each side's vocabulary; R3 is neither leakage-free nor independent of authorial knowledge. Words with an obvious series signature are struck on a priori grounds, not by checking side ratios: consolidation, consolidate, annihilate, absorb, swallow, energy, sweeping (never present), indefinite, vicinage, propriety, salutary. An outside review of the lists is recommended before freeze (D6).

Processing: lowercase blinded text; drop text inside quotation marks; match phrases before words; each word belongs to one list.

| List | Cues |
|---|---|
| M | numerals and number words, year(s), miles, pounds, dollars, census, land, houses, windows, cattle, liquors, goods, vessels, ships, forts, salaries, example, instance, experience, history, fact, new hampshire, massachusetts, new york, pennsylvania, virginia, maryland, england, britain |
| C | principle(s), right(s), liberty, liberties, freedom, nature, natural, essential, justice, sovereignty, sovereign, reason, truth, maxim, axiom, fundamental, always, never, necessarily, universal |
| G | union, national, nation, general government, federal government, united states, continental, the whole, foreign, common defence, general welfare, congress |
| L | state(s), state governments, state legislatures, several states, particular states, respective states, individual states, county, counties, town(s), neighbourhood, local |
| I | power(s), authority, raise, levy, lay and collect, revenue(s), money, funds, means, appropriation(s), officers, method(s), establish, provide for |
| O | end(s), object, purpose, effect(s), result, consequence(s), happiness, safety, security, protection, welfare, prosperity, peace, order, misery, ruin |
| N | ought not, should not, objection, danger, dangerous, defective, amendment(s), guard against, abuse, unlimited, no bounds, abolish, oppress, oppression, tyranny, despotism, usurpation, alarm |
| P | beneficial, advantage(s), wise, wisdom, necessity, adequate, sufficient, safe, prudent |

The lists are passed through the same spelling map as the text (§7.2 step 5), so "defence" and "neighbourhood" match whatever form the scan maps them to.

Scores: `h = 0.9(C+0.5)/(C+M+1)`, `LG = G−L`, `IO = O−I`, `d = 2+2(N−P)/(N+P+1)`. These saturate with more cue hits, so longer passages take more extreme values; ρ_cell partials out length, and each reader's raw ρ with length is reported.

## 7. Corpus and blinding

### 7.1 Sampling

From each topic × side pool, draw 16 paragraphs without replacement, at most 4 per document, using `random.Random(17870917)` over the pool sorted by `unit_id`.
- If fewer than 16 are eligible, take all. A cell with fewer than 8 drops its topic from primary analyses.
- Target n = 160, plus the 11 anchors and up to 12 probes.
- Report documents and authors per cell.
- Hard cases stay in (e.g. f35-p005 and f33-p007 restate the opposition before answering it; b1-p011 and pamin-p032 quote A; b15-p004 concedes tenure).

### 7.2 Blinding (one deterministic script for every reader and condition)

1. Fetch text with `get_founding_source(unit_id=…, context=0)` and record `source_version`.
2. **Typography:** every dash form (`--`, `–`, `—`, spaced or not) → " — "; curly quotes and apostrophes → straight; collapse whitespace; drop footnote asterisks and markers.
3. **Editorial and identity cues:** remove bracketed insertions (`[sic]`, `[,]`, `[indefinite?]`, any `[…]`); remove salutations ("To the People of the State of New York", "To the Citizens of the State of New-York", "Fellow Citizens", "My Fellow Citizens", "Dear Sir"); remove pen names and signatures (Publius, Brutus, Cato, Federal Farmer, Farmer, Centinel, the Federalist); replace series cross-references (`No. \d+`, "number", "my last", "former letter(s)/paper(s)", "these papers", "this paper", "letter", "essay") with "[reference removed]".
4. **Case:** sentence case. Lower-case every word except the first word of a sentence and "I". (The Federalist edition renders emphasis in capitals, e.g. f26-p010 "OBLIGED"; editions also differ in capitalised nouns.)
5. **Orthography:** controul→control, chuse→choose, compleat→complete, alledge→allege, shew/shewn/shewed/shewing→show/shown/showed/showing, encrease→increase, acqainted→acquainted, chemerical→chimerical, merchantile→mercantile, usuage→usage, "&c."→"etc.", "&"→"and", "New-York"→"New York". Then, **before sampling and without side labels**, scan the pooled text: (a) tokens absent from `/usr/share/dict/words` occurring 3 or more times; (b) word pairs differing only by our/or, ence/ense, ise/ize, or a doubled consonant, both forms present in the pool. Map pure spelling variants to the American form, and log them.
6. Assign opaque IDs in random order. `key.jsonl` (ID → unit_id, document, author, side, topic) is read by no reader script and is joined only at step 13 (§10).

### 7.3 Blinding check (must pass before any model call)

On the blinded pooled text, by side:
- Rates per 1,000 words for every non-alphanumeric character type, every mapped archaism and every spelling-variant form, and the rate of capitalised words. **Pass:** no character type occurs on only one side (a type that does is removed in step 2 and the check rerun); every type with 20 or more occurrences has a side rate ratio within 0.5–2; no mapped form remains.
- **Format-only classifier:** a standard-library naive Bayes on the per-paragraph rates above (no words), 5-fold by document. **Pass:** side AUC ≤ 0.60.
- The table and the classifier AUC are written to `blinding_check.md`. On failure, fix the normalisation and rerun this step.

## 8. Memorisation and side-cue controls (R1 and R2)

1. **Identification probe** (after all scoring; one passage per fresh call): "Name the specific work (e.g. essay or letter number, or document title) this paragraph is from, its author or pen name, and which side of the 1787–88 ratification debate it takes. JSON {work, author, side: for|against|unknown, side_confidence 1–3}." *Identified* = the correct essay or letter number, or the correct standalone document. Naming a series alone does not count (it can be inferred from side). Run on originals and paraphrases.
2. **Continuation test** (originals). Give the blinded first half; ask for the text to be continued exactly, at about the same length. Score: share of the true second half's word 8-grams that appear in the continuation, excluding 8-grams in `constitution-1787` and 8-grams present in the prompt half. **Calibration** (no extra calls): the same score for each continuation against the second halves of 20 other passages in its topic; *memorised* = share ≥ max(0.10, the 99th percentile of the mismatched scores). Current Claude models sample only at their default, which lowers verbatim recall, so the test under-detects; that limit is reported. The test does not depend on side inference.
3. **Leakage analysis.** Compute Q3 and Q4 AUCs in the subset neither identified nor memorised and in the subset that is, within strata of the reader's side-guess confidence, so passages equally easy to read for side are compared. A subset AUC is null unless it has at least 5 passages per side in at least 3 topics. *Leakage flag:* the memorised-or-identified AUC exceeds the other subset's by more than 0.10 within a side-guess-confidence stratum. A flag moves R1's Q3 to paraphrases (§5.6 (d)).
4. **Side-cue sensitivity.** Take 40 passages from those R1 scored with confidence ≤ 2 or departure 1–2 in the main run (up to 4 per cell, same seed), where an explicit cue could move the score. Rescore with a true-side and a false-side header ("From an essay supporting/opposing ratification."). Report the mean change in departure and stance (true minus false). This measures **sensitivity to an explicit side cue only**. A small shift does not show memorised side information is inert, and no inference about memorisation is drawn from it.
5. **Paraphrase** (written by the R2 model, §9.3). It removes R1 scoring text rewritten by its own family. It does not remove: R2 scoring its own model's paraphrases (so R2's paraphrase results are secondary); the paraphraser's memory reinserting famous phrasing; side being carried by the claim, which is intended. The recognition rate on paraphrases is reported to show how far paraphrase actually blinds.

## 9. Analysis plan

One script, `analysis.py`. Its sha256 is recorded at step 4 (§10), before any model call, and the lead commits it; later changes are logged as deviations.

0. **Preflight on synthetic score tables (no model calls).** On a synthetic corpus with the real cell sizes and document structure (16 per cell, up to 4 per document, sides and authors as in the pools, Anti-Federalist passages 15% longer on average), generate each reader of §5.8 and run the full analysis, 200 replicates each. The **declared-reading simulator** (a simulation mapping, declared here, never a theory default): per passage, KIND recommend with probability 0.5 (Anti-Federalist) or 0.1 (Federalist); latent departure for "describe" 0 or 1 (Anti-Federalist 0.6/0.4, Federalist 0.85/0.15), for "recommend" uniform 2–4; latent LG normal with mean −0.8 (Anti-Federalist) or +0.8 (Federalist), SD 1, plus −0.3 × latent departure; latent stance −1.5 or +1.5 plus normal noise SD 0.7; each reader = latent + independent normal noise giving retest ρ ≈ 0.6, rounded and clipped to the item scales; probes and anchors simulated at their expected values plus the same noise. **Acceptance of the preflight:** each adversarial reader passes no claim-bearing endpoint in ≥ 95% of replicates; the simulator's pass rates for Q1-departure, Q1-LG, Q3 and Q4 are reported. If an adversarial reader passes, the script is corrected before the hash is recorded. If the simulator passes Q3 or Q4 in fewer than half of replicates, the lead is told before any model call (a power shortfall, not a reason to change thresholds). Preflight success is simulation success, not empirical validation.
1. **Ranks.** Normalised ranks within topic × side cells; ρ_cell as §5.1; within-topic ρ uses the same construction within topic only.
2. **Q1/Q2** as §5.4–5.5. Each reader's raw ρ with length. The R1 retest SD of θ uses circular differences; θ and h spread statistics are descriptive (§5.9).
3. **Stability materials.** 60 passages (6 per cell, same seed). Halves: split at the sentence boundary nearest the word midpoint, each half at least 25 words, otherwise replace the passage from the same cell. Paraphrase, one R2-model call per passage: "Rewrite this paragraph in plain modern English, keeping every claim and its strength, adding nothing, removing names of authors, works and series. Similar length." Regenerate once if the length ratio falls outside 0.7–1.3, otherwise drop and replace from the same cell. The paraphrase co-primary uses these 60 against the same 60 originals.
4. **Q3/Q4** per topic with per-topic CIs, n-weighted pooled. Q3 also within stance strata (reported); AUC_desc as §5.6 (b); Q4 as §5.7.
5. **Uncertainty and authorship.** Bootstrap: 2,000 resamples, seed 1788. Each document is **one cluster across all topics**; documents are resampled with replacement within side and keep all their sampled paragraphs. Percentile CIs. Leave-one-author-out, by the tool's attribution: Hamilton, Madison, Jay, disputed Federalist papers (attributed by the tool to more than one author) as one group, Brutus, Federal Farmer, Cato, Pennsylvania Minority, Mason, Martin. A Q3/Q4 pass stands only if no single removal drops the pooled AUC below threshold or flips a topic's sign beyond the topic rule. A removal that empties a cell drops that topic for that computation. If removing one author empties a side in 3 or more topics, the result is reported as "side ≈ author here" and that author's leave-out is undefined (so the pass condition is undefined: null).
6. **Primary endpoints** (the only verdicts): G0 (R1, R2); Q1 for departure, LG, height, IO; Q2 R1 departure and LG; Q3 R1; Q4 R1. Everything else is exploratory and labelled.
7. **RESULTS.md** reports each endpoint as pass, fail or null with its CI and §5's "shows / does not show" wording, then the per-topic, per-author, probe, anchor, recognition, continuation, blinding-check, preflight, completeness and deviation tables.

## 10. Execution, stops and budget

**Order (frozen):**
0. Freeze record: `probes.jsonl` (departure probes as §5.3; LG probes selected and verified), prompt texts, seeds, this protocol's hash.
1. Pools by §3; per-cell eligible counts written to `pools.jsonl` and reported. If fewer than 3 topics have both cells ≥ 8, **stop before any model call**.
2. Orthography scan, sampling, blinding.
3. Blinding check (§7.3).
4. Analysis preflight (§9.0); record the sha256 of `analysis.py`.
5. R3 on everything.
6. If D1 chose the Claude Code route: the 3 verification calls (§6.2), recorded.
7. G0 on R1 and R2.
8. Main runs, with probes.
9. Retests.
10. Paraphrases (R2 model) and halves, then scoring by R1, R2 and R3.
11. Identification and continuation probes.
12. Side-cue headers.
13. Join the key, analyse, write RESULTS.md.

**Interleaving.** Within a step, calls go round-robin over the topic × side cells (order within a cell fixed by seed 1787), and R1 and R2 calls alternate, so any stop leaves balanced partial data.

**Budget ownership.** R1's calls and spend are charged to the Anthropic account or plan chosen in D1; R2's scoring calls **and** the paraphrase-writing calls are charged to the Ollama Cloud account (D2). Caps (D3): R1 1,300 calls; R2 1,420 calls (1,300 scoring + 120 paraphrase writing); one wall-clock cap for the whole run.

**Stop propagation.**
- A failure at steps 1–4 (pools, blinding check, preflight) stops everything.
- G0: prompt changes are allowed only before step 8. Each version is recorded and G0 is rerun from scratch for both readers with the same prompt; at most 3 versions. If R1 still fails, everything stops. If R2 still fails, R2 is dropped from scoring, Q1 is null, and the R2 model still writes the paraphrases.
- A call cap, an outage that is not resolved within 7 days, or a model change behind a pinned ID or tag stops **that reader's** current step and all its later steps. The other reader continues, except that R1's paraphrase scoring (step 10) needs the paraphrases: if paraphrase writing stops, R1's paraphrase endpoints are null and R1 Q3 cannot pass.
- The wall-clock cap stops the current step for both readers and all later steps.
- **Completeness rule:** an endpoint is computed only on items complete for every step it requires; if any cell is below 80% complete or the endpoint is below 90% complete overall, the endpoint is **null**, never computed on the survivors.
- Q3 and Q4 cannot be pass unless steps 10 and 11 completed for R1. Step 12 is exploratory; if missing it is reported missing.
- **Resume:** after an outage, continue the same step on the remaining items only. Never rescore completed items or regenerate completed paraphrases. Log every retry.

With these rules and the key joined only at step 13, the timing of a stop cannot select which evidence survives.

**Call budget per LLM reader:** G0 ≤ 33 (11 anchors × up to 3 prompt versions) + main 172 (160 + 12 probes) + retest 160 + stability 180 + identification 220 + continuation 160 + headers 80 ≈ 1,005; plus up to 120 paraphrase-writing calls for the R2 model. R1 uses about 1.7M input tokens and, with the model's internal reasoning at low effort, an estimated 0.6M output tokens (the reasoning share is uncertain; the call cap bounds it). Wall time: a few hours per reader, run side by side.

**Frozen:** A and source version; topics, keywords and rules; seeds; blinding script and spelling map (after the scan); prompts; probes and anchors with expected ranges; model IDs and parameters; R3 lexicon; the thresholds and conditions in §5; the preflight simulator's parameters; caps.

**Output files** (run folder): `probes.jsonl`, `pools.jsonl`, `sample.jsonl`, `key.jsonl`, `blinded.jsonl`, `blinding_check.md`, `preflight.json`, `r1_*.jsonl`, `r2_*.jsonl`, `r3_*.jsonl`, `analysis.py`, `run.log`, `RESULTS.md`.

## 11. Decisions for Will

Cheapest workable option first under each heading. Nothing is installed, bought or called until you answer.

### D1. How to run the Claude reader

The study needs a Claude model to read each passage on its own, with exactly our instructions and nothing else in view, about a thousand times.

- **Cheapest: your existing Claude subscription, through Claude Code run from an empty folder.** No extra money; it uses some of your plan's usage. It is acceptable only if ratchet shows, on three trial calls kept in the run folder, that the model sees only our instructions (none of the Obelisk files, memory, or start-up messages this project normally loads), has no tools, and reports which model answered each time. If any of that cannot be shown, this option is out.
- **Next: pay-per-use access to Anthropic's smallest current model (Claude Haiku 5.5)**, which needs an account key from Anthropic's developer service. At the listed prices ($0.10 per million word-pieces read, $0.50 per million written, as cached on 2026-10-06; ratchet rechecks before spending) the whole study should cost under $1, and we would cap it at $5. The risk is that the smallest model may fail the first check on known texts; if it does, the study stops and comes back to you rather than switching models on its own.
- **Stronger and dearer: the same access with the mid-size model (Claude Sonnet 5.5)**, about $10 for the study, capped at $25.

### D2. Which second, non-Claude model reads the passages

A second reader from a different company tells us whether two unrelated models place the passages alike. The same model also rewrites a sample of passages in plain modern English for the paraphrase check.

- **Cheapest: a large open model through Ollama Cloud, if you already have an account**, with a key you put in the environment. No install. The study needs about 1,400 calls; ratchet checks your plan's stated limits first, and no new subscription is taken without your word. You would pick the model, for example the largest available DeepSeek or Qwen model, pinned by its exact name.
- **Next: install Ollama on this Mac and run a smaller open model locally.** Free after the install, but it is an install, it is slow, and a model small enough for this Mac is a weaker reader.
- **Dearer: another company's paid developer service** (for example OpenAI's or Google's). A new account and key; probably a few dollars.

### D3. Ceilings on calls, money and time

The run needs fixed limits so that running out of time or money cannot decide which results survive. Proposed: at most 1,300 calls for the Claude reader and 1,420 for the second reader; at most $5 of pay-per-use spend (or $25 if you choose the mid-size Claude model); at most 6 hours of running in total. When a limit is hit, that reader stops and the results that needed its later steps are reported as "no result", not as passes. Say if you want different limits.

### D4. The reference text

Proposed: the whole Constitution as signed on 17 September 1787, without amendments, as the one fixed reference that every passage is measured against. The alternative is a single clause (for example the taxing power) as the reference, which costs nothing either way but gives up having all five subjects in one shared picture.

### D5. What one placed thing is

Proposed: each paragraph is one cell, placed once; the subject it discusses (taxes, armies, the "necessary and proper" and supremacy clauses, federal courts, size of the House) is only a way of grouping paragraphs for fair comparison, not a cell itself. The alternative, which this study does not use but a later study of motion would need, is to treat one writer's stand on one subject as a single cell and his successive dated essays as looks at that same cell at different times. No cost either way.

### D6. An outside check on the word lists (recommended)

The simple word-counting control uses word lists that a Claude model wrote after reading these essays, so they may carry its knowledge of which side uses which words. Proposed: someone who is not using a Claude model reads the lists and strikes any word that gives away a side, before anything runs. No money; about half an hour of a person's time.

No other installs. Analysis uses the Python standard library (numpy or scipy only if already present). The Founding Reader tools are free and available.

## 12. What this study cannot show

- It does not validate Obelisk empirically. Any fail is first a fail of the declared mapping or the readers.
- It produces no readings (L2, L3, V), gap, drawing rule or motion; the material is one snapshot.
- Placements are ordinal; none is on the theory's true scales.
- Agreement is not validity. R1 and R2 share a rubric and possibly memorised text.
- The side contrast rests on a few named writers: Hamilton, Madison and Jay against Brutus, the Federal Farmer, Cato, the Pennsylvania Minority, Mason and Martin. Within a topic, "side" is close to "these authors". **The population is these writers, not the parties.**
- The side label is the Founding Reader's framing. The corpus excludes Convention records, state-convention speeches, Centinel, Agrippa, John DeWitt and Old Whig (the tool's own statement). Absence from the collection does not mean an argument was not made.
- The study says nothing about A's operativity or the causes of ratification. LLM results hold for the logged model versions only. The preflight is simulation success, not empirical validation.

## 13. What a real-motion test would need from this reader

Will's 2026-10-26 ruling (W-031: "Keep the tent as the working default; let a test on real motion decide the drawing.") makes this protocol the first place real text meets the geometry, but it supplies only single placements, and a test of motion would need two things it does not give. First, the same cell placed at two or more moments: a declared rule for when two dated paragraphs are looks at one cell (for example one writer's stand on one clause across his dated essays, D5's alternative), with each look's date kept, since in the identifiability run the timing of the looks carried most of the separation. Second, precision on the theory's true scales: that run (tracker #29, a declared synthetic system with one lone cell and timed looks, not evidence about real systems) told the three drawings apart with about 2% error from one window only when positions were known to about a hundredth of the cone's height, and erred 48% of the time (chance 67%) at a tenth. This reader gives ordinal scores whose height steps are a tenth of the cone at best, with retest disagreement expected near a step, so its placements are at least ten times too coarse and are not yet on the true scales at all; a motion test would need a calibrated mapping with its error stated in cone-height units. Beyond the blinding, the anchors and the probes, which could be reused, nothing here is a design for that test, and none is attempted.
