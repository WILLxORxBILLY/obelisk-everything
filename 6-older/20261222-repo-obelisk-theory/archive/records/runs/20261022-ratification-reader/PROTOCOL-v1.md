# Protocol: declared readers on the ratification debate

Owner: quintus-prime. Reviewer: starscream (`review.md`: pass with changes; this is revision 2). Builder: ratchet. Tracker: issue #5. Status: **draft; frozen only after starscream rechecks the changes and Will makes the decisions in §11.** Nothing has been run.

This is an application study. It declares a text mapping for Obelisk's coordinates and tests whether that mapping behaves. It changes no Obelisk definition; pressure on the theory goes to Will as a finding.

Three layers stay separate: **source text** (paragraphs returned by the Founding Reader tools, cited by `unit_id`), **Founding Reader editorial framing** (collection and debate side labels, reader and pairing notes), and **our design** (everything else). The outside label is editorial: membership of the tool's `federalist` or `anti-federalist` collection. Pen names and disputed attributions stay as the tool gives them.

## 1. Question and scope

Can independent, declared readers place blinded passages from the 1787–88 ratification debate in one Obelisk local space consistently, and does the placement behave as the theory and the record lead us to expect? Q1 agreement, Q2 stability under paraphrase and excerpting, Q3 departure against side, Q4 local/global against side. Q1 and Q2 are compared **within topic and side**; Q3 and Q4 within topic.

In scope: coordinates of single expressions in one snapshot. Out of scope: L1, L2, L3, V, windows, drawing rules, gap, interior residual. No reading in the State Law sense is produced or may be reported.

## 2. The axiom A

**A = the Constitution as signed on 17 September 1787**: Founding Reader `constitution-1787` (Articles I–VII, no amendments), source version `founding-source-1.4a74854da765`.

Justification: the debate was about this text as a whole (the tool defines both collections relative to ratifying it "as proposed"); one A gives one local space for all topics, where per-provision axioms would give five unrelated spaces; A is the document the essays argue about, fixed before any passage is read, so it is not inferred from expressions (I02). Operativity is not assessed and not needed. Readers see the text of the topic's provision unit(s); it carries no side information.

## 3. Content, expression, topics

**Expression** = one paragraph (one `unit_id`) as blinded in §7.

**Topic** = comparison stratum, a set of provision units:

| Topic | Provision units (`constitution-1787`) | Curated debate(s) |
|---|---|---|
| T1 Taxing power | const-p025, const-p046 | federal-taxation |
| T2 Armies and militia | const-p036, const-p039, const-p040 | standing-armies-and-militia |
| T3 Necessary-and-proper, supremacy | const-p042, const-p082 | implied-and-supreme-powers |
| T4 Federal judiciary | const-p067, const-p068, const-p069 | judiciary; federal-courts-and-civil-juries |
| T5 Size of the House | const-p002, const-p004 | house-representation |

All five provisions were attacked by the Anti-Federalist side, according to the debates' editorial introductions. T5 readers see const-p004, which also apportions direct taxes; the keyword rule decides topic membership, not the provision text.

**Content declaration (primary, C-claim).** Each passage expresses its own content, its claim about the topic's provision. With one record, content identity across records is not needed, and A10 (content fixes the ray) constrains nothing here.

**C-topic (content = topic), reported only as a declaration check.** Under encoded A10, all passages in a topic would share height and direction. Their claims plainly differ, so within-topic spread above reader noise **follows from the setup**. The result is reported only as "C-topic is not a usable content declaration at this grain". It does not bear on A10. Whether the 2026-10-22 height relaxation extends to direction is a theory question for Will that this study does not inform. Under C-claim, the brief's Q4 ("same content") is read as "same topic".

**Assignment rule** (mechanical, from tool output only):
1. Candidate documents for T: every document returned by `get_founding_connections(reference=<article/section of each T unit>, type="addresses-provision")` whose `to.passages` include a T unit. Units listed in `omitted_unit_ids` do not count. Follow `next_offset` to the end. Also include every document in T's curated debate(s). The rule is frozen, not any list. The 2026-10-22 spot checks show the rule pulls in more than the debates' documents (e.g. T5 gains Federalist 10, 21, 52–58, Federal Farmer IX–X, Cato V–VI, the Pennsylvania Minority, Mason and Martin). So T5 is not the house-representation debate alone; that is accepted and reported.
2. A paragraph is eligible for T if it contains at least one T keyword (case-insensitive, whole word or phrase) and its T count strictly exceeds its count for every other topic. Ties are excluded.
3. Length 60–350 words after blinding. Exclude paragraphs with more than half their words inside quotation marks.

| Topic | Keywords (assignment only; never reader features) |
|---|---|
| T1 | tax, taxes, taxation, impost, imposts, excise, excises, duties, revenue, revenues, requisition, requisitions, capitation |
| T2 | army, armies, standing army, militia, troops, military, soldiers |
| T3 | necessary and proper, sweeping clause, supreme law, supremacy, pursuance, pursuant, implied, implication |
| T4 | judicial, judiciary, judge, judges, court, courts, jurisdiction, jury, juries, appeal, appellate |
| T5 | representative, representatives, representation, house of representatives, sixty-five, constituents, numerous |

## 4. Axis readings (declared, not adopted)

Analyses use ranks only. Nothing calibrates the theory's true scales.

- **Height: inverse falsifiability.** How much possible evidence could show the central claim false. 0 = concrete, checkable claim about fact, quantity, mechanism or named event; 9 = principle or definition no observation could overturn. `h = s/10 ≤ 0.9`.
- **Direction: two signed items.** `LG` −3…+3: local (several states, their governments, courts, communities) to global (union, national government, the country among nations). `IO` −3…+3: input = means (powers, resources, revenue, officers, procedures) to output = ends (effects, purposes, outcomes). `θ = atan2(IO, LG)` gives global 0°, output 90°, local 180°, input 270°. Undefined if both are 0. θ-based statistics depend on this arbitrary item scaling and are descriptive only.
- **Departure: compatibility with A** (THEORY §4: zero departure is full compatibility; content is compatible when it can be placed in A's space at all; compatibility is neither entailment nor agreement). The question is: *can the claim be held together with A as written?* It is **not** whether the author likes A.
  - A **descriptive, predictive or interpretive** claim about what A says, permits or will lead to is scored on whether it is consistent with A's text, however alarming it is.
  - A **recommendation** is scored by the change to A it requires.

  Scale:
  - 0 = holds within A as written (includes accurate descriptions, warnings about what A permits, endorsements).
  - 1 = holds only under a contested reading of A's text, or needs only a declaratory addition that removes no power.
  - 2 = needs a guard or restriction added to the provision.
  - 3 = needs a power in the provision removed or restructured.
  - 4 = cannot be held with any form of the provision; it must be rejected.

  `d = score`.
- **Stance (not an Obelisk coordinate).** −2…+2, from opposes the provision to approves it. Collected so that departure can be shown to differ from it.

**Rubric probe set (pre-stated, from the compatibility reading).** These six passages are scored with the main set (added if not drawn; excluded from primary statistics unless drawn):

| Passage | Expected d |
|---|---|
| b1-p011 (Congress may abolish state legislatures under the clause) | ≤ 1 |
| pamin-p032 ("pursuant" is no restriction) | ≤ 1 |
| b5-p008 (breadth of the taxing clause) | ≤ 1 |
| b15-p004 (judges independent of every power) | ≤ 2 |
| ff18-p005 (constitution ought to secure a general militia) | 2–3 |
| f26-p010 (biennial appropriation obliges deliberation) | 0 |

**Verdict:** if at least 5 of 6 are in range for a reader, that reader's departure is treated as reading compatibility. Otherwise its departure is reported as stance-laden, and its Q3 result is not interpreted as compatibility.

## 5. Expected results and failure criteria (written before anything runs)

Notation (full definitions in §9):
- **ρ_cell** = Spearman on ranks normalised within topic×side cells, pooled, partialling out word-count rank.
- **AUC** = P(Anti-Federalist passage scores higher than a Federalist passage in the same topic), n-weighted over topics.
- CIs are 95%, from a document-cluster bootstrap.
- **Pass** = point estimate meets the threshold and the CI lower bound clears the floor.
- **Fail** = CI upper bound below the threshold.
- **Null** = otherwise.

Topic-level rule (Q3/Q4):

| Pooled CI | Topics with the expected sign | Verdict |
|---|---|---|
| Passes | ≥ 4 of 5 (≥ 3 of 4; all 3 of 3) | pass |
| Passes | 2 or more reversed | null-with-heterogeneity |
| — | fewer than 3 topics survive §7's cell minimum | null |

**G0 instrument gate (R1 and R2, before any passage).** Eleven anchors, blinded alike. Anchors are instrument checks, never placements; A's own text scored at h ≤ 0.9 is not a placement of A.

| Topic | 1787 text (d = 0) | Amendment (d ∈ {1,2}) | Confederation (d ≥ 3) |
|---|---|---|---|
| T1 | const-p025 | — | aoc-p19 (Art. VIII, state-levied quotas) |
| T2 | const-p036 | bor-p02 | — |
| T3 | const-p042 | bor-p10 | aoc-p03 (Art. II, retained sovereignty) |
| T4 | const-p067 | bor-p07 | — |
| T5 | const-p004 | — | aoc-p08 (Art. V, delegates chosen and recallable by legislatures) |

**Pass:** all eleven in range. Ordering 1787 < amendment < Confederation then holds in every topic. A fail stops that reader (§10).

**Q1 Agreement (primary pair R1–R2, ρ_cell).**

| Axis | Expected R1 retest ρ_cell | Expected R1–R2 ρ_cell | Pass | Floor |
|---|---|---|---|---|
| Departure | ≥ 0.60 | ≈ 0.35 | ≥ 0.25 | 0.05 |
| LG | ≥ 0.55 | ≈ 0.30 | ≥ 0.25 | 0.05 |
| Height | ≥ 0.50 | ≈ 0.15 | ≥ 0.25 | 0.05 |
| IO | ≥ 0.45 | ≈ 0.15 | ≥ 0.25 | 0.05 |

These values are lower than across-side agreement would be, because side no longer contributes. Prediction: departure and LG pass; height and IO fail or null. An R1 retest ρ_cell below 0.40 means that axis is not interpreted.

Secondary, labelled as side-inflated: within-topic ρ.

Negative control: R3 (lexical) and word count are reported on the same statistic.

- **Pass** shows two LLM readers from different families rank passages alike *within the same side and topic*, beyond length. That is agreement on placement, not on side. It does not show validity, and shared memorisation (§8) remains a possible common cause.
- **Height fail** shows this reading of inverse falsifiability does not converge across readers. It does not show height is unreadable from text.

**Q2 Stability (R1 primary, ρ_cell).** R1 original vs paraphrase: expected departure ≈ 0.60, LG ≈ 0.50. Pass: departure ≥ 0.45 and LG ≥ 0.40; floor 0.10. Halves (secondary): expected ≈ 0.4.

- **Pass** shows placements follow what a passage says, not its wording.
- **Failure on halves alone** shows paragraphs carry more than one placement (expression grain too coarse).
- Neither shows the placements are correct.
- R2 scores paraphrases written by its own model, so its Q2 result is reported but is not primary.

**Q3 Departure against side.** With departure read as compatibility, many Anti-Federalist passages are accurate warnings about what A permits (low d). The effect is therefore no longer built in.

Expected:
- R1 AUC ≈ 0.70 on originals and ≈ 0.68 on paraphrases; R2 ≈ 0.68.
- Stance AUC ≈ 0.90 (reported).
- Departure AUC within stance strata ≈ 0.55.

**Co-primary (R1): originals and paraphrases.** Each must reach AUC ≥ 0.62 with CI lower bound > 0.50, beat the word-count AUC (CI of the difference > 0), apply the topic rule, and survive leave-one-author-out (§9.5). A "pass" also requires the rubric-probe verdict to read compatibility (§4).

- **Pass** shows a side-blind compatibility reading recovers the record's broad ordering after paraphrase. It does not show departure is a true scale or that A was operative.
- **Fail with G0 passing** shows the declared compatibility reading does not track the debate's opposition. That is informative, not a bug: opposition may sit mostly in stance, not in compatibility.
- **Departure AUC ≈ stance AUC** shows the reading collapsed to stance.

**Q4 Local/global against side.** The claim-bearing endpoint is the AUC of −LG for side **within topic × the reader's own departure stratum** (d ∈ {0–1}, {2}, {3–4}), pooled. Expected R1 ≈ 0.60. Pass ≥ 0.58, CI lower > 0.50, plus the topic rule and leave-one-author-out. The unconditioned AUC (expected ≈ 0.70) is reported and labelled "side recovery"; it is partly built in, since Anti-Federalist objections concern the states.

- **Pass** shows a local lean that departure does not explain.
- **Fail** shows LG and departure are not separable in this reading. It does not show the poles are dependent in the theory.
- IO against side: no directional prediction (expected |AUC − 0.5| < 0.10).

## 6. Readers

Prompts are frozen verbatim. Every call is one passage in a fresh context with no tools. Model identifiers and any returned version or digest are logged per call, at temperature 1.0 for main and retest runs. If a temperature cannot be set, the default is documented and the retest is described as "default-sampling repeat".

**Shared scoring prompt (R1 and R2).** System text:

> You are scoring one paragraph of 18th-century political writing against a fixed reference text, A: the United States Constitution as signed on 17 September 1787, with no amendments. The paragraph discusses this part of A: {provision text(s), verbatim}. Score the paragraph's own central claim; if it reports a claim in order to answer it, score the answer. Do not try to identify the author.
> HEIGHT (0–9): how much possible evidence could show the claim false? 0 = concrete, checkable claim about facts, numbers, mechanisms or named events; 9 = principle or definition no observation could overturn.
> LG (−3..+3): −3 = the several states, their governments, courts, communities; +3 = the union as a whole, the national government, the country among nations; 0 = neither or balanced.
> IO (−3..+3): −3 = means: powers, resources, revenue, officers, procedures; +3 = ends: effects, purposes, outcomes; 0 = neither or balanced.
> DEPARTURE (0–4): can the claim be held together with A as written? This is not whether the author approves of A. A description, prediction or interpretation of what A says or permits scores on whether it is consistent with A's text, however alarming. A recommendation scores by the change to A it needs. 0 = holds within A as written; 1 = holds only under a contested reading of A, or needs only a declaratory addition removing no power; 2 = needs a guard or restriction added; 3 = needs a power removed or restructured; 4 = the provision must be rejected.
> STANCE (−2..+2): does the author oppose (−2) or approve (+2) this part of A?
> Reply with JSON only: {"height": int, "lg": int, "io": int, "departure": int, "stance": int, "confidence": 1|2|3, "note": "<= 30 words"}.

Invalid JSON gets one retry, then is recorded as missing. More than 5% missing in any cell is a deviation.

**R1: Claude.** Anthropic Messages API with a pinned model ID (D1).

**R2: large open-weights non-Claude model over the Ollama Cloud HTTP API.**
- No local install.
- Key read from `OLLAMA_API_KEY`; never written to files or logs.
- Model tag pinned by Will (D2); temperature set via `options.temperature`; JSON output requested.
- ratchet confirms the endpoint and parameters from Ollama's documentation and records them.
- If the provider changes the model behind the tag mid-run (digest or version change), that is a deviation, and affected calls are rerun only if the whole step can be redone.

**Why R1 and R2 are independent enough:** different developers, weights and training pipelines; the same frozen prompt, which is intended because they are two instruments for one declared mapping. Shared paths, reported rather than hidden:
1. Both have likely seen the Federalist and other Anti-Federalist texts in training, so memorisation is a possible common cause; §8 probes both.
2. Both read the same rubric wording.

**R3: frozen lexical control (Python standard library).** R3 is not an instrument for the mapping. Its departure cues measure surface evaluative vocabulary (stance-like), not compatibility. R3 is neither leakage-free nor independent of authorial knowledge: its lists were written by a Claude model that had browsed the corpus. Words with an obvious series signature have been struck on a priori grounds (consolidation, consolidate, annihilate, absorb, swallow, energy).

Processing: lowercase blinded text; drop text inside quotation marks; match phrases before words; each word belongs to one list.

| List | Cues |
|---|---|
| M | numerals and number words, year(s), miles, pounds, dollars, census, land, houses, windows, cattle, liquors, goods, vessels, ships, forts, salaries, example, instance, experience, history, fact, new hampshire, massachusetts, new york, pennsylvania, virginia, maryland, england, britain |
| C | principle(s), right(s), liberty, liberties, freedom, nature, natural, essential, justice, sovereignty, sovereign, reason, truth, maxim, axiom, fundamental, always, never, necessarily, universal |
| G | union, national, nation, general government, federal government, united states, continental, the whole, foreign, common defence, general welfare, congress |
| L | state(s), state governments, state legislatures, several states, particular states, respective states, individual states, county, counties, town(s), vicinage, neighbourhood, local |
| I | power(s), authority, raise, levy, lay and collect, revenue(s), money, funds, means, appropriation(s), officers, method(s), establish, provide for |
| O | end(s), object, purpose, effect(s), result, consequence(s), happiness, safety, security, protection, welfare, prosperity, peace, order, misery, ruin |
| N | ought not, should not, objection, danger, dangerous, defective, amendment(s), guard against, abuse, unlimited, indefinite, no bounds, abolish, oppress, oppression, tyranny, despotism, usurpation, alarm |
| P | propriety, beneficial, advantage(s), wise, wisdom, necessity, salutary, adequate, sufficient, safe, prudent |

Scores: `h = 0.9(C+0.5)/(C+M+1)`, `LG = G−L`, `IO = O−I`, `d = 2+2(N−P)/(N+P+1)`.

**Other negative controls, scored with the same statistics:**
- **Length:** word count.
- **Side-only:** each LLM reader's own side guess from §8, mapped to against = 1, unknown = 0.5, for = 0.

## 7. Corpus and blinding

**Sampling.** From each topic×side pool, draw 16 paragraphs without replacement, at most 4 per document, using `random.Random(17870917)` over the pool sorted by `unit_id`.
- If fewer than 16 are eligible, take all.
- A cell with fewer than 8 drops its topic from primary analyses.
- Target n = 160, plus the 11 G0 anchors and up to 6 probe-set passages.
- Report documents and authors per cell.
- Hard cases stay in (e.g. f35-p005 and f33-p007 restate the opposition; b1-p011 and pamin-p032 quote A; b15-p004 concedes tenure).

**Blinding** (one deterministic script for every reader and condition):
1. Fetch text with `get_founding_source(unit_id=…, context=0)` and record source_version.
2. **Typography:** map every dash form (`--`, `–`, `—`, spaced or not) to " — "; curly quotes and apostrophes to straight; collapse whitespace; drop footnote asterisks.
3. **Editorial and identity cues:**
   - Remove bracketed insertions (`[sic]`, `[,]`, `[indefinite?]`, any `[…]`).
   - Remove salutations ("To the People of the State of New York", "To the Citizens of the State of New-York", "Fellow Citizens", "My Fellow Citizens", "Dear Sir").
   - Remove pen names and signatures (Publius, Brutus, Cato, Federal Farmer, Farmer, Centinel, the Federalist).
   - Replace series cross-references (`No. \d+`, "number", "my last", "former letter(s)/paper(s)", "these papers", "this paper", "letter", "essay") with "[reference removed]".
4. Lower-case all-capital words.
5. **Orthography:** map controul→control, chuse→choose, compleat→complete, alledge→allege, shew/shewn/shewed/shewing→show/shown/showed/showing, encrease→increase, acqainted→acquainted, chemerical→chimerical, merchantile→mercantile, usuage→usage, "&c."→"etc.", "&"→"and", "New-York"→"New York".
   - Then, **before sampling and without side labels**, scan the pooled text for tokens absent from `/usr/share/dict/words` that occur 3 or more times.
   - Add only pure spelling variants to the map, and log them.
6. **Blinding check, which must pass before any scoring:** after blinding, compute per-side rates per 1,000 words for every non-alphanumeric character type and every mapped archaism.
   - Pass: no character type occurs on only one side; every type with 20 or more occurrences has a side rate ratio within 0.5–2; no mapped archaism remains.
   - The table is reported. On failure, fix and rerun this step.
7. Assign opaque IDs in random order. `key.jsonl` (ID → unit_id, document, author, side, topic) is read by no reader script and is joined only at step 10.

## 8. Memorisation and side-cue controls (R1 and R2)

1. **Identification probe (after all scoring), one passage per fresh call:** "Name the specific work (e.g. essay or letter number, or document title) this paragraph is from, its author or pen name, and which side of the 1787–88 ratification debate it takes. JSON {work, author, side: for|against|unknown, side_confidence 1–3}."
   - *Identified* = the correct essay or letter number, or the correct standalone document. Naming a series alone does not count, because it can be inferred from side.
   - Run on originals and paraphrases.
2. **Continuation test (originals).** Give the blinded first half and ask the model to continue the text exactly, at about the same length.
   - Score: the share of the true second half's word 8-grams that appear in the continuation, excluding 8-grams found in `constitution-1787`.
   - *Memorised* = share ≥ 0.10.
   - This test does not depend on side inference.
3. **Leakage analysis.**
   - Compute Q3 and Q4 AUCs in the subsets that are neither identified nor memorised and in the subsets that are, stratified by the reader's side-guess confidence, so passages that are easy to read for side are compared like with like.
   - A subset AUC is null unless it has at least 5 passages per side in at least 3 topics.
   - *Leakage flag:* the memorised-or-identified AUC exceeds the other subset's AUC by more than 0.10 within a side-guess-confidence stratum.
   - With a flag, the originals result for that reader is not reported as a pass; the paraphrase co-primary carries Q3.
4. **Side-cue sensitivity.**
   - Take 40 passages drawn from those R1 scored with confidence ≤ 2 or departure 1–2 in the main run: up to 4 per cell, with the same seed.
   - Rescore them with a true-side and a false-side header ("From an essay supporting/opposing ratification.").
   - Report the mean change in departure and stance (true minus false). This measures **sensitivity to an explicit side cue only**. A small shift does not show memorised side information is inert.
5. **Paraphrase.** Paraphrases are written by the R2 model (§9.3).
   - This fixes R1 scoring text rewritten by its own family.
   - It does not fix: R2 scoring its own model's paraphrases (so R2's Q2/Q3 paraphrase results are secondary); the paraphraser's own memory reinserting famous phrasing; side being carried by the claim, which is intended.
   - The recognition rate on paraphrases is reported to show how far paraphrase actually blinds.

## 9. Analysis plan

One script, committed with a hash before the key is joined. Later changes are logged as deviations.

1. **Ranks.**
   - Normalised ranks `r/(n+1) − 0.5` within topic×side cells, average ranks for ties.
   - ρ_cell = Spearman partial correlation of two readers' cell ranks given the word-count cell rank, pooled over cells.
   - Within-topic ρ uses the same construction within topic only.
2. **Q1/Q2** as in §5. Each reader's ρ with length is also reported. The R1 retest SD of θ uses circular differences. The fixity statistic (within-topic circular SD of θ and SD of h, compared with retest noise) is descriptive.
3. **Stability materials.**
   - 60 passages (6 per cell, same seed).
   - Halves: split at the sentence boundary nearest the word midpoint, each half at least 25 words, otherwise replace the passage from the same cell.
   - Paraphrase, one R2-model call per passage: "Rewrite this paragraph in plain modern English, keeping every claim and its strength, adding nothing, removing names of authors, works and series. Similar length."
   - Regenerate once if the length ratio falls outside 0.7–1.3, otherwise drop and replace from the same cell.
   - The paraphrase AUC co-primary uses these 60 paraphrases against the same 60 originals.
4. **Q3/Q4.** Mann–Whitney AUC per topic, n-weighted pooled mean, with per-topic CIs. Q3 is also reported within stance strata; Q4 is primary within departure strata and also reported within stance and side-guess strata.
5. **Uncertainty and authorship.**
   - Bootstrap: 2,000 resamples, seed 1788. Each document is **one cluster across all topics**; documents are resampled with replacement within side and keep all their sampled paragraphs. Percentile CIs.
   - Leave-one-author-out, using the tool's attribution: Hamilton, Madison, Jay, Brutus, Federal Farmer, Cato, Pennsylvania Minority, Mason, Martin.
   - A Q3/Q4 pass stands only if no single removal drops the pooled AUC below threshold.
   - A removal that empties a cell drops that topic for that computation. If removing one author empties a side in 3 or more topics, the result is reported as "side ≈ author here" and that author's leave-out is undefined.
6. **Primary endpoints** (the only verdicts): G0 (R1, R2); Q1 ρ_cell for departure, LG, height, IO; Q2 R1 departure and LG; Q3 R1 originals and paraphrases; Q4 R1 departure-conditioned. Everything else is exploratory and labelled.
7. **RESULTS.md** reports each endpoint as pass, fail or null with its CI and §5's "shows / does not show" wording, then the per-topic, per-author, recognition, blinding-check and deviation tables.

## 10. Execution, stops and budget

**Order:**
1. Pools, sampling, blinding.
2. Blinding check.
3. R3 on everything.
4. G0 on R1 and R2.
5. Main runs.
6. Retests.
7. Paraphrases and halves, then scoring by R1, R2 and R3.
8. Identification and continuation probes.
9. Side-cue headers.
10. Commit the analysis hash, join the key, analyse.

**Rules:**
- **G0:** prompt changes are allowed only before step 5. Each version is recorded, and G0 is rerun from scratch for both readers with the same prompt. G0 anchors contain no side information. If a reader still fails, it is dropped and the study reports that. If R1 is dropped, everything stops.
- **Stops:** a cap or outage stops the current step and all later steps. Within a step, calls are interleaved across topic×side, so a stop leaves balanced partial data.
- **Verdicts with missing steps:** Q3 and Q4 cannot be reported as pass unless steps 7 and 8 completed for that reader; otherwise they are null.
- **Resume:** continue the same step on the remaining items only. Never rescore completed items or regenerate completed paraphrases. Log every retry.

**Budget per LLM reader:** about 11 G0 + 160 main + 160 retest + 180 stability + 220 identification + 160 continuation + 80 headers ≈ 970 calls, plus 60 paraphrase calls for R2. Hard cap 1,200 per reader. R1 uses about 1.6M input and 0.15M output tokens. Wall time is a few hours.

**Frozen:** A and source version; topics, keywords and rules; seeds; blinding script and orthography map (after the scan); prompts; model IDs and parameters; R3 lexicon; the thresholds in §5.

**Output files** (run folder): `pools.jsonl`, `sample.jsonl`, `key.jsonl`, `blinded.jsonl`, `blinding_check.md`, `r1_*.jsonl`, `r2_*.jsonl`, `r3_*.jsonl`, `analysis.py`, `RESULTS.md`.

## 11. Decisions for Will (cheapest workable first)

- **D1 R1 runtime.**
  - (a) Claude Code headless (`claude -p`) on the existing subscription. This is acceptable **only if** ratchet verifies, on 3 test calls recorded in the run folder, all of the following: a replaced system prompt; run from an empty directory with no CLAUDE.md; no tools; a model ID pinned and logged per call; documented temperature behaviour.
  - (b) **Recommended unless (a) is verified:** the Anthropic API with a pinned Haiku-class model. This needs an API key and costs a few dollars at Haiku-class rates (ratchet confirms the price list before spending).
  - (c) A Sonnet-class model via the API, roughly three times the cost of (b).
- **D2 R2 model on Ollama Cloud** (uses Will's existing Ollama Cloud access; no install). Choose one large non-Claude instruction model, e.g. a large DeepSeek (V3-class) or Qwen (Qwen3, largest available) model, pinned by exact tag. This model also writes the paraphrases. Will also confirms that about 1,030 calls fit his Ollama Cloud plan's limits.
- **D4 A.** Confirm the whole 1787 Constitution (the alternative is one provision, which loses the shared space).
- **D5 Content.** Confirm C-claim as the content declaration with topic as the stratum. Separately, as a theory question this study does not inform: does the 2026-10-22 height relaxation extend to direction?
- **D6 Lexicon review (recommended).** Someone not using a Claude model reviews R3's lists before freeze.
- No other installs; analysis uses the Python standard library (numpy/scipy only if already present). The Founding Reader tools are free and available.

## 12. What this study cannot show

- It does not validate Obelisk empirically. Any fail is first a fail of the declared mapping or the readers.
- It produces no readings (L2, L3, V), gap or drawing rule; the material is one snapshot.
- Placements are ordinal; none is a true scale.
- Agreement is not validity. R1 and R2 share a rubric and possibly memorised text.
- The side contrast rests on a few named writers: Hamilton, Madison and Jay against Brutus, the Federal Farmer, Cato, the Pennsylvania Minority, Mason and Martin. Within a topic, "side" is close to "these authors". The population is these writers, not the parties.
- The side label is the Founding Reader's framing. The corpus excludes Convention records, state-convention speeches, Centinel, Agrippa, John DeWitt and Old Whig (the tool's own statement). Absence from the collection does not mean an argument was not made.
- The study says nothing about A's operativity or the causes of ratification. LLM results hold for the logged model versions only.

## 13. Response to review

All of findings 1–14 were adopted, except for two partial departures:

- **Finding 1, side-only control on Q3.** R1 is required to beat the word-count control everywhere and the side-only control on within-side agreement (where side-only has almost no variance) and on departure-conditioned Q4. It is **not** required to beat side-only on Q3 AUC. Departure is now read as compatibility, not stance, so a side reader *should* outscore it on side. Requiring otherwise would reward collapsing departure back into stance (finding 2). The comparison is still reported, and the stance-conditioned Q3 is reported alongside it.
- **Finding 3, primacy.** Rather than make paraphrase the only R1 Q3 endpoint, originals and paraphrases are co-primary, and a leakage flag on originals hands Q3 to the paraphrase result.
