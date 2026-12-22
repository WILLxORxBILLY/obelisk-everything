# Obelisk program design

**Status: PROPOSAL, not ruled.** Nothing in this file is a ruling. Will's checkpoint in [`theory/README.md`](../theory/README.md) ("Nothing decided") stands. No file moves, no profile, no configuration change follows from this file until Will rules and a separate change merges.

- Order: Will, #hermes [1560166210962722867](https://discord.com/channels/1544765860248555600/1544765940355567696/1560166210962722867), issue [#116](https://github.com/canonicledaddy/canonicle/issues/116). Earlier in the same thread: [1560164152872276069](https://discord.com/channels/1544765860248555600/1544765940355567696/1560164152872276069) (the `obelisk-theory` profile and the folder question).
- Companions: [PROGRAM-DESIGN-SOURCES.md](PROGRAM-DESIGN-SOURCES.md) (every source, link, contribution, verification) and [THEORY-TEXT-COMPARISON.md](THEORY-TEXT-COMPARISON.md) (the two theory texts, claim by claim).
- Author: Hermes (head), Desktop session, 2026-10-15. Base revision: `origin/main` `45d302bb`; first merged as PR [#118](https://github.com/canonicledaddy/canonicle/pull/118) (`eb2ec4c3`).
- Amended the same day for two issue comments that arrived during the first pass: test domains ([6185651002](https://github.com/canonicledaddy/canonicle/issues/116#issuecomment-6185651002)) and sources in the library ([6185682157](https://github.com/canonicledaddy/canonicle/issues/116#issuecomment-6185682157)). New sections 10 and 11; decisions D9-D11.

Will's words in the order: "obelisk is just conditional math and sound conjecture and a geometry that makes sense in theory right now. for it to have real meaning, there needs to be a robust testing apparatus. and that testing apparatus needs to be informed by the absolute best sources and methods, certain of which are also supposed to inform discussions around the theory itself".

## 1. The design in one screen

1. **One loop, six record types.** Theory statements produce **conjectures** (claims inside the mathematics) and **hypotheses** (claims about real systems under a declared mapping). Hypotheses are tested by **experiments** that use qualified **instruments**. Every experiment ends in **results**. Results produce **lessons**. A lesson routes to exactly one level: the record, the instrument, the mapping, an open choice, the hypothesis, or the core theory. Only a core-level lesson can produce a **theory-change proposal**, and only Will rules on it.
2. **Each record is one Markdown file** with a short header (identifier, status, links). Identifiers are `C-`, `H-`, `I-`, `E-`, `L-` and `TC-` plus three digits. Nothing is renumbered or deleted; a replaced record is marked superseded.
3. **The testing apparatus is a ladder.** An instrument climbs it before it may test a hypothesis: software checks, recovery on synthetic worlds with known truth, known cases on real material, reliability, then frozen blind prediction, then replication in a second period and a second local context. Human reference data comes after these tests and only on Will's order.
4. **The theory designs its own tests.** The core fixes what a valid test is. Example: because every admissible normalization is strictly increasing and maps zero to zero, the sign and the order of L3 do not depend on the normalization choice. Predictions stated in sign or order survive the open choice; magnitude predictions do not. Another example: the theory says a new axiom defines a new space, so an instrument whose readings do not change when the axiom is swapped is not reading relative to the axiom.
5. **Theory discussion uses the same rules.** The core (Will's ruled definitions) is distinct from the protective belt (mappings, instruments, drawing rules, normalizations, auxiliary hypotheses). A failed prediction is traced down the chain before anyone proposes a core change. A proposed change must predict something new.
6. **Folders:** add `hypotheses/` and `lessons/` beside `experiments/`; add `theory/conjectures/` and `theory/changes/`; keep instrument cards inside the application that owns the instrument. The retained record stays where it is.
7. **The `obelisk-theory` profile** owns theory text drafts, conjectures, proofs and theory-change drafts. It does not run experiments.
8. **Test domains:** institutions and social systems, publisher corpora of argumentative essays and blogs, and AI agentic operating systems. The other candidates in Will's messages are folded into these, placed in the apparatus, or deferred, with reasons (section 10).
9. **Every source goes to the library.** Obelisk relevance is a tag outside the library entry. Test corpora stay experiment data with their own manifest (section 11).
10. **The two theory texts** differ in sixteen places. They are listed for Will in [THEORY-TEXT-COMPARISON.md](THEORY-TEXT-COMPARISON.md). This design does not choose.

## 2. Where Obelisk stands (baseline)

The baseline comes from the record at `45d302bb`. Paths outside `program/` are written as repository paths.

**Defined and ruled, not ratified.** Axiom A, L1, L2, L3, the State Law, the cone geometry, the dual interior and its core results (`theory/THEORY.md`; `oversight/obelisk/theory/CURRENT-POSITION.md`; `formalization/STATUS.md`). Will approved the five-part formal encoding (S52, "APPROVED, not ratified").

**Proved under stated conditions.** The Lean project builds; [`theory/proofs/CLAIM-MAP.md`](../theory/proofs/CLAIM-MAP.md) binds claims to declarations. Seven claim-map items are declared open; Will confirmed those statuses as they stand on 2026-10-15 (issue [#44](https://github.com/canonicledaddy/canonicle/issues/44), closed). A proof establishes its statement under its assumptions, not an empirical mapping.

**Open by design.** The theory selects no drawing rule, no normalization formula, no compatibility formula, no measurement method for L2, no governing dynamics and no meaning for the 45° angle (`theory/THEORY.md` §§4-11). H1 (the asymptotic surface) is a hypothesis.

**Tested so far.** Four bodies of test evidence exist. None is a validation of an empirical mapping.

| Record | What it tested | What it showed | What it did not show |
|---|---|---|---|
| `research/sealed-20260923/` (September 23 diagnostics) | Source retention and a fixed-axiom comparator on 12 writer-authored synthetic essays | Exact retention 25/25 for the candidate; comparator 8/8 on supplied meanings; zero model calls | Meaning recovery on real essays; any population accuracy |
| `research/sealed-20260923/semantic-v1`, `semantic-v2`, `semantic-source-erratum` | Model-based extraction and comparison, frozen policies, 85 invocations | No measured complete-case improvement; one reference-scope erratum (K76); failures kept | Robustness, significance, human validity |
| Hanania height hand checks (Ideate thread 1555876666113269800) | Height labels against Will's inclusion rule | One label moved; Will: "The middle band was a word detector." (message 1555942922682376313) | The maps: "One pair plus one label fix is not a pass." (same message) |
| Fed dual-mandate real-data run 1 (local record `exports/obelisk-experiments-20261012/fed-dual-mandate/.../run1/REPORT.md`; Fed work is held and not released by this design) | Height, direction and departure readers on 501 Federal Reserve paragraph units (minutes, statements, testimony), three model families, 12 frozen hypotheses | Known-level order held (Kendall τ 0.90); 8 of 12 frozen predictions held; direction scales collapsed toward one axis; every window Unsigned because L2 evidence was incomplete | Interval qualification; any reading with a number |

**Lessons the record already holds.** Will, Ideate thread 1555712072325664878, message 1555724894799396937: "theres been a lot of failures due to both bad testing mechanics and bad testing material". The fixes the record already adopted are: freeze before exposure; keep every failure and denominator; separate source-only extraction from comparison; no inference-only veto; model-reviewed keys are not human gold; same-model contexts share errors (`research/sealed-20260923/semantic-v1/RESULTS.md`; skill `semantic-exam-preflight`).

**The founder positions that bind the testing program.** All quotes are Will's, from the Ideate founder records.

- "the axiom itself will never be part of this. it is a human process." (1556032268999336047)
- "the robustness of obelisk is literally the only lens through which we are judging the outcomes of the testing and algorithmic development and then we measure obelisk and evaluate it to then loop back and have the system learn from itself." (1556043280733569136)
- "let's stay away from human language as long as possible only until the shapes check out then the language can overlay the geometric meaning." and "even if that yields 5% of the model's accuracy, it is positive sum for the whole model because it shrinks the open space" (1555770669135036517)
- "the \"conclusion\" being the most identifiable and best place to start for mapping semantic meaning geometrically is a hypothesis that itself remains unproven." (1556047770333351988)
- "part of the testing will be about deriving the right ontology for the right corpus" (1556050085194895481)
- "this needs to be computational such that the same two passes over the same text would never not have two different results" (1557105617796079688)
- "wouldn't it make sense to have some tests that are isolated against an accuracy benchmark or something?" (1556054856794513429)
- "this seems like a fuck ton of machinery and scaffolding all rigidly bolted together ... how can we pretend to know what the architecture will be before knowing the foundational THINGS that we are even talking about" (1556032268999336047)
- Standing rulings: no human-judgment comparison finding is a premise (CONTINUITY.md, decision 5, Will [1560030763213389965](https://discord.com/channels/1544765860248555600/1544765940355567696/1560030763213389965)); tests come before human gold (Hermes user profile).

The last quote sets a design limit. The program must start from the things measured and the tests, and add machinery only when a test needs it.

## 3. Principles

Each principle names its source. "Hermes reading" marks a step that is this design's inference, not a source claim.

**P1. Hard core and protective belt.** In Lakatos's account, a research programme has a hard core and a belt of auxiliary hypotheses; "It is this protective belt of auxiliary hypotheses which has to bear the brunt of tests and gets adjusted and re-adjusted, or even completely replaced, to defend the thus-hardened core."[1] For Obelisk (Hermes reading): the core is Will's ruled definitions; the belt is every application mapping, instrument, drawing rule, normalization, unit of expression and auxiliary hypothesis.

**P2. A programme must keep predicting new things.** "Thus a research programme is degenerating if the successive theories do not deliver novel predictions or if the novel predictions that they deliver turn out to be false."[1] Popper's warning is the same at the level of one theory: a theory can be "saved from falsification by the addition of ad hoc hypotheses which made it compatible with the facts."[3] Every theory-change proposal therefore states one new prediction (section 6).

**P3. Tests hit bundles, not single claims.** Confirmational holism is "the claim that theories or hypotheses can only be subjected to empirical testing in groups or collections, never in isolation."[4] Meehl calls the bundle the derivation chain, "a conjunction of theoretical and auxiliary premises that are necessary to predict observable outcomes."[15] Every experiment protocol writes its chain out (section 5.5).

**P4. Defend a theory only when it has earned it.** "Defense and amendment of an apparently falsified T are appropriate strategies only when T has accumulated a good track record (“money in the bank”) by making successful or near-miss predictions of low prior probability".[5] Obelisk has no money in the bank yet (Hermes reading of section 2). Early failures must be read first as instrument and mapping lessons, but the core gets no blanket immunity.

**P5. Severe tests only.** "if little has been done to rule out flaws in inferring a claim, then it has not passed a severe test."[7] Meehl: "A th eory is co rroborated to th e ex tent that we have su bjected it to su ch risky tests" (PDF text layer spacing as retrieved).[6] Every prediction declares the outcome that would count against it and shows that the pipeline can produce that outcome (section 5.6).

**P6. Rival hypotheses in every test.** Strong inference: "Devising a crucial experiment (or several of them), with alternative possible outcomes, each of which will, as nearly as possible, exclude one or more of the hypotheses".[9] Chamberlin's method of multiple working hypotheses is the older source.[10] For Obelisk, one rival is always the trivial reader: a surface-feature detector (word counts, hedge words, length, date). Will named this failure: "The middle band was a word detector." (1555942922682376313)

**P7. Measurement before hypothesis testing.** "Forcing researchers to prematurely test hypotheses before they have established a sound “derivation chain” between test and theory is counterproductive."[15] Quantitative science has two tasks: "the scientific one of showing that the relevant attribute is quantitative; and the instrumental one of constructing procedures for numerically estimating magnitudes."[23] Measurement choices that are not reported "raise doubts about the validity of the measures, and ultimately the validity of study conclusions."[25] Hence instrument qualification is its own experiment type (section 5.4).

**P8. Keep construct disputes apart from measurement disputes.** Adcock and Collier "draw a clear distinction between measurement issues and disputes about concepts."[26] Jacobs and Wallach: operationalization "introduces the potential for mismatches between the theoretical understanding of the construct purported to be measured and its operationalization."[27] For Obelisk: a dispute about what height means goes to the theory; a dispute about whether a reader measures height goes to the instrument record.

**P9. Freeze before exposure; hide the answer.** "Preregistration distinguishes analyses and outcomes that result from predictions from those that result from postdictions."[28] Flexible analysis "dramatically increases actual false-positive rates"[30], and forking paths occur "even in settings where researchers perform only a single analysis on their data."[31] Blind analysis prevents analysts "from knowing the answer until the analysis is complete."[33][32] Canonicle already freezes inputs by hash before model calls (`research/sealed-20260923/semantic-v1/RESULTS.md`; Fed run 1 `INPUT-FREEZE.json`).

**P10. Report across every admissible choice.** A multiverse analysis performs "all analyses across the whole set of alternatively processed data sets corresponding to a large set of reasonable scenarios."[34] Specification-curve analysis adds joint inference across specifications.[35] Twenty-nine teams with one data set reached different conclusions: "Twenty teams (69%) found a statistically significant positive effect, and 9 teams (31%) did not".[36] Obelisk leaves the drawing rule, normalization and departure definition open by ruling. Hermes reading: the multiverse is therefore not an extra; it is the honest form of every Obelisk result.

**P11. Model-based readers are instruments, not judges.** LLM annotation performance "varies across annotation tasks due to prompt quality, text data idiosyncrasies, and conceptual difficulty."[56] Identical input can give different output.[57] Configuration choices alone can produce wrong conclusions ("LLM hacking").[58] LLM judges show "position, verbosity, and self-enhancement biases".[63] Surrogate labels "are often imperfect and biased", and downstream inference must correct for that.[64][65]

**P12. Keep every result and how it was made.** "Rule 1: For Every Result, Keep Track of How It Was Produced".[88] Keep a dated record.[89] When a decision is reversed, "keep the old one around, but mark it as superseded."[93]

**P13. Formal models force the theory to say what it means.** Modeling forces researchers "to conceptually analyze, specify, and formalize intuitions that otherwise remain unexamined".[14] "A strong link between theories and hypotheses is best achieved by formalizing theories as computational models."[16] A theory can gain "minimal plausibility even before contact with empirical data".[13] Obelisk already has this for its geometry (Lean). It does not yet have it for dynamics (section 5.12).

**P14. Small and growing, not a machine.** Will's objection to a rigid machine (section 2) and the record of failed gold sets point the same way. Hermes reading: start each record type as a plain file; add a check script only after the files exist and a real error shows the need.

## 4. The loop

### 4.1 Record types

| Type | Prefix | What it is | Who writes | Settled by | Home (proposed) |
|---|---|---|---|---|---|
| Theory statement | (claim-map id) | A ruled definition or result in the theory text | Will rules; `obelisk-theory` drafts | Will | `theory/THEORY.md`; ids from [`theory/proofs/claim-map.json`](../theory/proofs/claim-map.json) |
| Conjecture | `C-` | A claim inside the formal model | `obelisk-theory` | Proof or countermodel | `theory/conjectures/` |
| Hypothesis | `H-` | A claim about real systems under a declared mapping | Anyone; registered by the experiment owner | Experiments | `hypotheses/` |
| Instrument | `I-` | A procedure that turns observations into an Obelisk quantity | Experiment owner | Qualification experiments | `applications/<app>/instruments/` |
| Experiment | `E-` | One frozen protocol, its runs and its results | Experiment owner | Its own decision rules | `experiments/E-NNN-<slug>/` |
| Lesson | `L-` | What one or more results teach, routed to one level | Experiment owner; theory profile for core level | Routing | `lessons/` |
| Theory-change proposal | `TC-` | A proposed change to the theory text, for Will | `obelisk-theory` | Will's words | `theory/changes/` |

Conjecture versus hypothesis is the central split (Hermes reading of `theory/THEORY.md` §11). A conjecture is true or false inside the mathematics; Lean or a countermodel settles it. A hypothesis is about the world and needs an application mapping; only an experiment can count against it. H1 shows both sides: its formal never-zero form is a conjecture with an equivalent interior form under the hull or shadow rule; its empirical form (research note HY1, the relative-shrink bound) is a hypothesis.

### 4.2 Identifiers

- Format `<prefix>-<NNN>`, for example `H-007`. Numbers are never reused.
- A file name adds a short slug: `H-007-stigmergy-persistence.md`. The slug can change; the identifier cannot.
- A revision of a hypothesis that changes its meaning gets a new identifier and the old record becomes `superseded-by: H-0NN`. A revision that only fixes wording keeps the identifier and adds a dated change line.
- A prediction inside an experiment is `E-NNN/P<n>`. The Fed run's local H1-H12 become `E-NNN/P1`-`P12` with the old names kept as aliases.
- Old names stay as aliases in the header (`aliases: [HY3, E5]`). Nothing in the retained record is renamed.

### 4.3 Status models

| Type | Statuses | Notes |
|---|---|---|
| Conjecture | `open` → `proved` / `disproved` / `withdrawn`; `proved` → `adopted` (Will) | `proved` lists the Lean declarations and every assumption. |
| Hypothesis | `proposed` → `specified` → `under-test` → `corroborated` / `refuted` / `inconclusive` / `insufficient-evidence`; any → `withdrawn` / `superseded` | `corroborated` carries a count: severe tests passed, periods, contexts. There is no `confirmed`. |
| Instrument | `draft` → `in-qualification` → `qualified (scope)` / `failed`; → `retired` | A qualification names its scope: material, period, context, quantity. Outside the scope the instrument is `draft`. |
| Experiment | `draft` → `frozen` → `running` → `complete` / `aborted (reason)` | Results of an aborted experiment are kept. |
| Lesson | `open` → `routed` | Routed means each consequence has its own record. |
| Theory-change proposal | `draft` → `with-Will` → `ruled (verbatim)` → `applied (PR)` / `declined` | "Ruled, not ratified" stays the convention. |

### 4.4 Links

Each header carries typed links. The minimum set:

- Hypothesis: `from:` (theory section, conjecture or lesson), `needs:` (instruments and added assumptions), `rivals:`, `tested-in:`.
- Experiment: `tests:` (hypotheses or instruments), `uses:` (instrument versions), `axiom:` (the fixed A or toy axiom and its hash), `freeze:` (manifest hash).
- Lesson: `from:` (experiments), `level:` (one of the seven in section 6.2), `produces:` (new or revised records).
- Theory-change proposal: `from:` (lessons or conjectures), `touches:` (theory sections and claim-map ids), `ruling:` (Will's message id).

The links make the loop traceable: theory → conjecture or hypothesis → experiment → result → lesson → (new hypothesis, revised instrument, new conjecture or theory-change proposal) → Will → theory.

### 4.5 One trace (illustration, not a filed record)

1. Research note HY3 says that where stigmergy holds, shrinking windows tend to follow shrinking windows (`research-20261012/HYPOTHESES.md`). It becomes `H-003`, `from: C-0NN (stigmergy, E5)`, `needs: work measure (Q4 open), drawing rule`.
2. `H-003` stays `proposed` because Q4 (the form of work) is unanswered. A lesson cannot change that; only Will's answer to Q4 can.
3. Meanwhile `E-0NN` qualifies a gap instrument on a synthetic world (section 5.12). Its result shows the sign of the gap change flips between the hull and shadow rules in 30% of windows (invented number for illustration).
4. `L-0NN`, level `open choice`, produces `H-0NN`: "for windows where the two rules disagree in sign, neither sign is reported as a finding". No theory change follows.

## 5. The testing apparatus

### 5.1 The evidence ladder

An instrument climbs the ladder for one declared scope. A hypothesis can be tested only with instruments qualified at rung 4 for that scope. Each rung is an experiment with its own protocol.

| Rung | Name | Question | Pass condition (set in the protocol) | Sources |
|---|---|---|---|---|
| 0 | Formal | Does the claim follow inside the model? | Lean proof or countermodel | [99][100] |
| 1 | Software | Does the code compute what the theory defines? | Unit and property tests; State Law outcomes on constructed windows | [39][88] |
| 2 | Synthetic recovery | Given a world with known truth, does the instrument recover it? | Recovery within declared error; calibration of stated uncertainty | [38][41][42] |
| 3 | Known cases | On real material with known order or known contrast, does it get the known answers, and does a trivial rival fail? | Known order held; discriminant contrasts held; surface-feature rival does worse | [50][67][70] |
| 4 | Reliability | Is it stable across repeats, model families, unit boundaries and configurations? | Test-retest and cross-family agreement above declared floors; configuration multiverse reported | [45][46][58] |
| 5 | Blind prediction | Frozen hypotheses on material the analyst has not seen | Decision rules in section 5.11 | [28][29][33] |
| 6 | Replication | Same protocol on new material; then a different instrument on the same question; then another local context | Same verdict, or a recorded difference with a lesson | [96][97] |

Human reference data is not a rung. It can be added after rung 4 for one instrument, and only on Will's order (decision D4). Pangakis and colleagues argue that every LLM annotation process "must validate the LLM's performance against labels generated by humans"[56]; that recommendation conflicts with the current ordering rule and is listed for Will, not adopted. Studies that compare model labels with crowd or expert labels[62][54][52] are cited here as method sources only. Their comparative findings are not premises of this design.

### 5.2 Three kinds of material

The Ideate testing-environment model (sealed 2026-10-07, not reviewed; local cache `testing-environment-wiki-20261003/model.json`) defines three corpus roles. This design reuses them unchanged:

- **D, development and challenge:** "Build and break vocabularies, references, instruments, and candidate conditions." It cannot support population performance or fresh confirmation.
- **H, historical evaluation:** estimates performance in the admitted past after the condition is frozen. It cannot stay fresh for a version changed in response to H.
- **Q, prospective holdout:** "Final fresh confirmation in a registered future interval after full system and evaluation freeze." Repair requires a new future interval.

Will approved "a three-month prospective holdout as planning defaults" for the corpus (Ideate thread 1555710415227584543, message 1555863687670145025). Rung 5 uses H; the strongest form uses Q.

### 5.3 How each Obelisk object gets a measurement

| Object | Measured? | What a test can check | Constraint from the theory |
|---|---|---|---|
| **Axiom A** | Never measured, never fitted. Will fixes it before material is read. | Freeze A's text and hash in every protocol. **A-swap control:** run the same material under a second fixed axiom; readings that do not change are not readings relative to A. | "If the axiom changes, the space it defines also changes." (`theory/THEORY.md` §2). "A is the only truly independently replaceable component" (Will, 1555765457682960407). |
| **L1** | Evidence of operativity, declared per application | Rate of contradictory windows (L1 and L2 disagree) as an instrument-health measure | No automatic detector; contradictory data gets no verdict (§§2, 7). |
| **L2** | One scalar per window, from declared evidence | Known-high versus known-low windows; missing versus known zero kept apart; Unsigned rate | Never computed from agents, coordinates or the gap (§5). |
| **L3** | From two endpoint gaps and a declared normalization | Report sign and order first (invariant, see below); magnitude only per normalization; both drawing rules | Not a time derivative; endpoint records only (§6). |
| **Height** | Instrument per application | Known-level order; Will's inclusion rule; hedge-word rival; interval tests | True scale 0 to 1, A at 1 (§4). |
| **Direction** | Instrument per application | Anchored quadrant examples; separation of the two pole pairs | Placement is not a claim of independence (§4). |
| **Departure** | Instrument per application | Zero-inflation; agreement on flagged units; A-swap | d ≥ 0; zero on the surface; compatibility strictly decreasing (§4). |
| **Expression unit** | Unitizing rule per application | Unitizing reliability; deterministic chunking modes; conclusion-as-unit is a hypothesis | No smallest unit is prescribed (§3). |
| **Content identity** | Declared per application | Stability of identity across records | Required for interior comparisons (§8). |
| **State space and gap** | Calculated from expressions and a drawing rule | Hull and shadow side by side; zero sets agree under both | No rule selected (§4). |
| **Interior share ι** | Calculated | Never a reading; reported only as geometry | Not in L3, V or the State Law (§8). |
| **State Law** | Not an empirical claim | Software tests and Lean only; outcome rates (Absent, Inoperative, Unsigned, contradictory) as data-quality figures | "a calculation on well-formed windows, not an empirical law" (§7). |

**Invariance results the tests can use** (Hermes derivation from `theory/THEORY.md` §§6-7; candidate conjecture for Lean, not in the claim map):

1. For any admissible normalization n, n(0) = 0 and n is strictly increasing. So sign(L3) = sign(Δg). Since L2 > 0 in a reading, sign(V) = sign(L3).
2. Within one application and one n, Δg₁ > Δg₂ implies L3₁ > L3₂. The order of L3 across windows does not depend on which admissible n is chosen.
3. The order of V across windows can depend on n, because L2 varies.
4. Under the hull and shadow rules, the zero sets of the gap and of IRV agree (claim map `exterior-links`, conditional). A prediction about zero gap is therefore the same under both rules; a prediction about the sign of Δg is not.

Consequence: the most severe fair predictions available before a normalization is chosen are about the sign and order of L3 and the sign of V. Magnitude predictions wait for a normalization ruling or are reported across a declared family of normalizations.

**Height needs its own measurement work.** THEORY says height is a true scale with equal steps (§4). Research question Q2 asks whether that scale is absolute or interval (`research-20261012/QUESTIONS.md`). Measurement theory treats "showing that the relevant attribute is quantitative" as a scientific task, separate from building a procedure.[23] Hermes reading: an instrument's interval claim is a hypothesis to test (for example with independent difference judgments and nonlinear rivals that keep the endpoints), not a property the instrument inherits from the theory. Conjoint measurement is the classical route for such tests.[24] Stevens's scale types are the classical vocabulary.[22]

**Height and falsifiability.** In the essay application, Will set a test rule for height: "If X includes Y, X cannot sit strictly above Y. Ties and incomparables are allowed. Upside-down is the only fail." (1555939319540097085). THEORY §10 says inverse falsifiability is an application interpretation of height, not its general definition. Hermes reading: the inclusion rule is a constraint test for any height instrument in an application that adopts the falsifiability reading. Whether the reading is general is conflict K14 in the comparison file.

### 5.4 Instrument qualification

An instrument card (proposed form in Appendix A.3) records the quantity, the material, the procedure, the code and model versions, the rung reached and the scope. It follows the pattern of datasheets and model cards: document "motivation, composition, collection process, recommended uses"[94] and "benchmarked evaluation in a variety of conditions".[95] Qualification is not general: a reader qualified on FOMC minutes is `draft` for essays.

Required checks before rung 4 is passed, each with a declared floor in the protocol:

1. **Known order** on reference material (Wordscores' logic: compare new texts with "reference texts with “known” policy positions"[50]; scaling over time[51]).
2. **Discriminant contrasts**: cases where the instrument must not fire (Fed run 1 H4 and H5 are examples).
3. **Meaning-preserving and meaning-changing edits**: paraphrase must not move the reading beyond tolerance; polarity flips, scope changes and condition reversals must move it (skill `semantic-exam-preflight`, procedure step 2).
4. **Surface-feature rival**: a simple reader using only words, hedges, length or date must do worse.
5. **A-swap control** (section 5.3).
6. **Test-retest** on hidden duplicates (Fed run 1 used 25).
7. **Cross-family agreement**: Krippendorff's alpha is the standard coefficient for coding reliability[44][43]; weighted alpha-like coefficients "may be more appropriate for many corpus annotation tasks".[45] For units, use the unitizing form.[46]
8. **Configuration multiverse**: prompt variants, model families, temperature, unit boundaries (P10, P11).

### 5.5 Protocol, freeze and preregistration

Each experiment folder has a `PROTOCOL.md` frozen before exposure. Freezing means: a `FREEZE.json` lists SHA-256 hashes of the protocol, inputs, code, prompts, instrument versions and the axiom text; the freeze commit is pushed before the first run. This is tamper-evident versioning, not access control (skill `semantic-exam-preflight`, step 9).

The protocol states, in this order:

1. Question and the hypotheses or instrument under test, with rivals.
2. **Derivation chain**: every premise from the theory, the mapping, the instrument, the open choices and the data that the prediction needs.[15][5]
3. Material and its corpus role (D, H or Q); exclusions; denominators.
4. Predictions as `P<n>`: the predicted region, the refuting region, the inconclusive region.
5. Severity checks (section 5.6).
6. Analysis plan, including the multiverse of admissible choices.
7. Decision rules (section 5.11).
8. What the result will not show.

A deviation after the freeze is written in `RESULTS.md` under "Deviations", with its reason. A changed protocol is a new experiment. This follows the logic of Registered Reports, in which "study proposals are peer reviewed and pre-accepted before research is undertaken."[29] Hermes reading: Obelisk has no external reviewer; the frozen protocol pushed before the run plays that role, and Will can review a protocol before it runs when he wants to.

### 5.6 Severity checks

Each prediction gets at least one check that shows the pipeline can fail it:

- **Known-false control:** run the frozen pipeline on material where the hypothesis is false by construction (shuffled dates, permuted labels, a swapped axiom, a synthetic world with the opposite dynamic). The prediction must fail there.
- **Control condition for change claims:** a claimed change must appear in the genuine condition and be "absent or reduced in a suitably matched control condition, in which no change can possibly have taken place."[70]
- **Empty and all-unresolved strategies cannot pass.** The September 23 diagnostics already used this rule ("No all-unresolved strategy passes"; `research/sealed-20260923/RESULTS.md`).
- **Severity statement:** one sentence on how likely the pass would be if the hypothesis were false, with the control result as evidence. Mayo's severity requirement is the source.[7][8]

### 5.7 Robustness across admissible choices

Every reported Obelisk result lists the admissible choices it depends on: drawing rule (hull, shadow), normalization family, departure definition, unit rule, model family. A result is **robust** when it holds across the declared set; **conditional** when it holds for some choices; **fragile** when its sign changes. Robustness analysis is "the search for predictions common to several independent models", and robust theorems can carry "a degree of confirmation, despite the lack of direct empirical evidence for their truth".[37] Hermes reading: robustness across choices is support of a different kind from a passed severe test, and the two stay separate in the record.

### 5.8 Replication

Replication is "a study for which any outcome would be considered diagnostic evidence about a claim from prior research."[96] The program uses four kinds:

1. **Re-run:** the frozen bundle reproduces its own outputs (deterministic gates; Will 1557105617796079688). For non-deterministic model calls, the re-run reproduces the distribution, and the record says so.
2. **Direct:** same protocol, new material from the same population (a later period).
3. **Conceptual:** a different instrument for the same quantity.
4. **Cross-context:** another local context with its own fixed axiom (section 5.9).

Large replication projects found that "about one-third to one-half of the original findings were also observed in the replication study."[97] A corroboration count in a hypothesis header counts only independent tests.

### 5.9 Validity over time and across local contexts

**Over time.** Meaning changes; instruments can drift. Diachronic NLP evaluates change detectors "against known historical changes"[67] and treats evaluation as "the most pressing problem" because gold standards are scarce.[69] Proposed laws of change can be artefacts of the representation method[70], and word-vector methods that assume fixed meanings fail on small, changing corpora.[71] Required checks:

1. **Anchor items** re-read in every period's batch, so drift of the instrument is visible apart from change in the material.
2. **Matched no-change control** for every change claim (section 5.6).
3. **Order invariance** of known-level documents across periods.
4. **Model knowledge leakage** (Hermes reading, not from a cited source): a model trained after the period can know the outcome. Mask names and dates where the protocol allows (Fed run 1 removed chair names and vote lists), and prefer a Q holdout after the model's training cutoff.

**Across contexts.** Each axiom defines its own space; the cone shape is shared, but a coordinate in one space is not automatically comparable with a coordinate in another (`theory/THEORY.md` §2). Measurement invariance asks whether a construct is measured equivalently "across groups or across time"[74]; it "is a logical prerequisite to conducting substantive cross-group comparisons".[73] The standard ladder is configural, metric and scalar invariance[74][72]. Hermes reading for Obelisk: a cross-context claim needs (1) the same unit rule working in both contexts, (2) anchor material read with equal behaviour in both, and (3) known contrasts holding in both. Without them the claim is reported per context only.

### 5.10 Model-based (LLM) annotation

The rules below come from P11 and the Canonicle record:

1. Record model, version, provider route, prompt hash, settings, date and every failure. Keep raw output unchanged.
2. Use at least two model families and hidden duplicates; report agreement and test-retest.
3. Run a configuration multiverse; a finding that depends on one prompt is fragile.[58]
4. Keep source-only extraction apart from comparison against the axiom (`research/sealed-20260923`; decision 020 in `semantic-source-erratum/current-decision-020.md`).
5. The model that writes a reference key never takes the blind test; preparing a key exposes it (skill `semantic-exam-preflight`).
6. Check judge biases (order, length, self-preference) with swapped presentation.[63]
7. Test codebook adherence explicitly; off-the-shelf models may not follow an operationalization.[60]
8. Keep one open-weight model as a reproducibility anchor where quality allows. Spirling: "Researchers should avoid the lure of proprietary models and develop transparent large language models to ensure reproducibility."[66]
9. Downstream estimates that use model labels need a correction with a labeled sample: design-based supervised learning[64] or prediction-powered inference, which works "without making any assumptions on the machine-learning algorithm that supplies the predictions."[65] Under the current ordering rule the labeled sample comes from synthetic truth and known cases. A human-labeled sample waits for Will's order (D4).
10. Best-practice guides for LLM annotation exist and should be checked per protocol.[59][61]

Will's own view of quasi-deterministic classifiers ("jev or similar, while LLM inference, is quasi deterministic when used properly to classify along explicit dimensions", 1557119036448313426) is a hypothesis about an instrument class. It enters as an `H-` record and is tested at rung 4.

### 5.11 Verdict rules

Each prediction gets exactly one verdict:

| Verdict | Condition |
|---|---|
| **Corroborated** | Validity checks passed; outcome in the predicted region; the rival's region excluded. |
| **Refuted** | Validity checks passed; outcome in the refuting region. |
| **Inconclusive** | Validity checks passed; outcome in neither region, or precision too low to decide. |
| **Invalid (no verdict)** | A validity check failed: instrument outside its scope, freeze broken, severity control passed when it should fail, data defect. The result produces an instrument or record lesson and says nothing about the hypothesis. |

Hermes reading: "Invalid" mirrors the State Law's treatment of contradictory data, which gets no verdict and is never converted to a number. Verdicts from tuned material and fresh material are never pooled (`semantic-v2/RESULTS.md`).

### 5.12 Synthetic worlds from belief-dynamics models

Rung 2 needs worlds with known truth. Belief-dynamics models supply them, and they also supply rival hypotheses for the governing dynamics that the theory leaves open:

- Bounded confidence: "High thresholds yield convergence of opinions towards an average opinion, whereas low thresholds result in several opinion clusters".[76][77]
- Cultural dissemination: "local convergence can generate global polarization."[78]
- Statistical-physics reviews cover opinion, cultural and language dynamics.[75] A unifying framework enables "theoretical and empirical comparisons of different belief dynamic models".[80] Cultural evolution has its own methods programme.[81]

Use (Hermes reading): a generator places agents' expressions in Obelisk coordinates relative to a declared toy axiom, runs a known dynamic, and writes records. Instruments and calculations must recover the known gap trajectory, the State Law outcomes and the sign and order of L3. This is the parameter-recovery and simulation-based-calibration logic of computational modeling[41][38], applied to Obelisk's quantities. The same models become `H-` records for governing dynamics, to be tested against real trajectories.

Two warnings from the field: social-influence research "suffers from a strong imbalance between a proliferation of theoretical studies and a dearth of empirical work."[79] And agent-based models face hard validation problems.[87] The program must not grow simulations faster than it tests them. Pattern-oriented modeling is a general strategy for designing, testing and analyzing such bottom-up models.[84] Its use of several observed patterns at once, as a check against a model that fits one pattern by accident, is from general knowledge of the method and was not reread here.[unverified] Model descriptions follow the ODD protocol.[85]

Will's direction fits this order: "stay away from human language as long as possible only until the shapes check out" (1555770669135036517). Synthetic worlds test the shapes without language. Text instruments come next.

### 5.13 The environment

The Ideate design froze a six-room environment (governance, acquisition, forge, custody, contestant execution, protected evaluation), a lifecycle and interface forms (local cache `testing-environment-wiki-20261003/model.json`; frozen room model v1.0, lifecycle v0.3, interface forms v0.3; vocabulary, metric, reference, calibration and promotion rules are drafts). Will then objected to building that machine before the foundational things are known (1556032268999336047). This design keeps the room model as the target and does not build it now. The minimum that works today: a git branch per experiment, a frozen and pushed protocol, separate fresh model contexts for blind roles, raw outputs committed or hash-bound, and results written after the run. Each room is added when a real experiment needs its boundary.

## 6. Methods that also govern theory discussion

### 6.1 Core and belt for Obelisk

| Level | Contents (Hermes reading) | Who can change it |
|---|---|---|
| Core | A fixed and immutable per invocation; L1, L2, L3 definitions; the State Law; the cone, departure and interior definitions; ruled results | Will |
| Belt: open choices | Drawing rule, normalization, compatibility formula | Will selects; experiments report across them meanwhile |
| Belt: mapping | Application vocabulary, coordinate mappings, units of expression, content identity | Application owner, recorded; Will on request |
| Belt: instruments | Readers, prompts, models, segmentation | Experiment owner |
| Belt: auxiliary hypotheses | Dynamics, stigmergy forms, cycle references, residual forms | Proposed by anyone; tested |

### 6.2 Routing a failed prediction

A refuted or invalid prediction goes down this list, in order. The first level that the evidence implicates gets the lesson. Each step needs evidence, not assertion.

1. **Record:** data defect, transport failure, lost records.
2. **Instrument:** out of scope, failed a validity check, drift.
3. **Mapping:** the application's translation of a primitive.
4. **Open choice:** the result depends on the drawing rule or normalization.
5. **Auxiliary hypothesis:** the added dynamic or condition.
6. **Hypothesis itself.**
7. **Core.**

Duhem's holism explains why the order matters: the test hit the whole chain.[4] Meehl's principle explains when defending the core is rational.[5]

A **core-level lesson** may produce a theory-change proposal only when all of these hold (proposed rule):

1. The failure replicated in at least two experiments with different instruments.
2. The instruments were qualified for the scope.
3. The relevant auxiliaries were tested elsewhere and held.
4. The result holds across the admissible choices.
5. The proposed change states a new prediction that the old core did not make (P2).

A belt change needs only the lesson and the next experiment.

### 6.3 Other methods for theory discussion

- **Theory construction methodology:** identify the phenomena first, then the prototheory, the formal model and a test of "explanatory adequacy" — whether the model reproduces the phenomena.[11] For Obelisk, robust phenomena that any belief-and-meaning map must reproduce get `H-` records with `kind: phenomenon`.
- **Formal theory as a toolkit**: Meehl's criticisms and a practical path forward.[12] A model "is a logical engine for turning assumptions into conclusions."[18]
- **Generalizability:** verbal and statistical forms of a hypothesis must "refer to roughly the same set of hypothetical observations."[17] Every `H-` record states both forms, as the research notes already do.
- **Robust theorems** count as support of their own kind, separate from tests (section 5.7).[37]
- **Adversarial collaboration** for disputed points: both sides agree on the empirical tests in advance and run them with an arbiter.[98] For Obelisk, rival readings of a theory point (for example the K-items in the comparison file, where empirical) can be turned into a joint protocol.
- **Nomological network:** a construct's meaning is the "interlocking system of laws" it takes part in.[19] Validity theory has developed since; Messick's unified view and Borsboom's causal view are the main later positions (identity verified; content not reread here).[20][21]
- **Will's theory-discussion rules** apply unchanged: "dimensions first; one question; full 3D/no labels"; "Will supplies stone/face; strains need spans" (skill `source-faithful-editing`, `references/theory-discussion-rules.md`).
- **Record form:** a theory-change proposal is a decision record with context, options, decision and consequences; a reversed decision stays and is marked superseded.[93]

### 6.4 What corroboration does not do

A corroborated hypothesis does not ratify the theory. Ratification and adoption stay Will's words. A proved conjecture is `proved`, not `adopted`, until Will adopts it. This keeps the existing convention: "RULED, not ratified".

## 7. Folder structure

### 7.1 Proposed layout inside `program/`

```text
program/
  README.md, ARCHITECTURE.md, LICENSE.md          (existing)
  theory/                                         (existing; checkpoint unchanged)
    THEORY.md, CONNECTED-RESEARCH.md, REFERENCES.md, README.md
    conjectures/   C-NNN-<slug>.md   + README.md (index table)
    changes/       TC-NNN-<slug>.md  + README.md (index table)
  hypotheses/      H-NNN-<slug>.md   + README.md (index table, statuses)
  experiments/     README.md (index) + E-NNN-<yyyymmdd>-<slug>/
                     PROTOCOL.md  FREEZE.json  code/  inputs/ (or hashed pointers)
                     runs/<run-id>/ (raw, never edited)  RESULTS.md
  lessons/         L-NNN-<slug>.md   + README.md (index)
  applications/<app>/instruments/  I-NNN-<slug>.md   (instrument cards)
  proofs/          (existing; the only live Lean copy; claim-map.json ids)
  src/, tests/, docs/, intake/   (existing)
```

Index tables are plain Markdown. A check script that validates identifiers and links is a later step (P14).

### 7.2 Reconciliation with the accepted architecture

The five accepted dependency rules in [ARCHITECTURE.md](ARCHITECTURE.md) stay unchanged:

1. **Applications use the shared implementation.** Instruments are domain-specific measurements, so their code and cards live in the owning application, not in `src/`. A general method moves to `src/` only when it holds across applications.
2. **Experiments use the implementation, not the reverse.** Experiment code stays in its experiment folder until it becomes supported functionality. `hypotheses/` and `lessons/` hold text only and nothing imports them.
3. **Proof verification is separate.** `theory/conjectures/` links to `proofs/`; nothing in an application run needs Lean.
4. **Tests depend on the implementation.** Unchanged.
5. **CI uses local commands.** A future register check is a script under `.github/scripts/` that contributors can run locally.

ARCHITECTURE lists "Detailed file layouts and the final contents of `theory/`" as open. This proposal fills that gap for Will's ruling. It does not amend the theory checkpoint's content-object list; it adds two subfolders for records that the checkpoint did not cover. Issue [#60](https://github.com/canonicledaddy/canonicle/issues/60) records that placement is decided "when \"Obelisk theory work\" becomes active again" (Will, m165794). This proposal is input to that decision.

### 7.3 The retained record and history

Facts at `45d302bb`: `oversight/records/obelisk/` holds 2,011 files; about 100 are in `program/`. `formalization/lean/` and `oversight/obelisk/theory/proofs/lean/` are byte-identical (`diff -rq` reports no difference; 13 files). Conjecture text is spread over `CONJECTURE.md`, `research-20261012/` and both theory texts.

Three options for the retained record are in decision D2. The recommended option moves nothing. It makes `program/` the only live tree by rule, keeps `formalization/lean/` as record (the live copy is `oversight/obelisk/theory/proofs/lean/`), and seeds the new record folders with pointer records that cite the original location instead of copying text. A move would change paths that hashed manifests and source maps bind (`current-source/SOURCE-MAP.json`, `PRESERVATION.json`, the retained-record manifest test), for little gain.

### 7.4 Seed inventory (proposed first records, created only after D1 and D2)

| Existing item | Location | Proposed record |
|---|---|---|
| H1, the surface is an asymptotic limit (Will, S50) | Both theory texts | `C-` (formal never-zero form) and `H-` (relative-shrink form, alias HY1) |
| HY2 no free shrink; HY3 stigmergy persistence; HY4 cycling reference; HY5 nested agents | `research-20261012/HYPOTHESES.md` | `H-` records, status `proposed`; HY3 and HY4 depend on conjectures |
| E1 cycle reference; E2 configuration distance; E3 drawing rules; E4 sufficient condition for H1; E5 stigmergy; E6 circulation; E7 implied theorems; E8 drifting reference | `research-20261012/EXTENSIONS.md` | `C-` records; E1, E8 also wait on Will's Q1, Q3 |
| Q1-Q7 research questions | `research-20261012/QUESTIONS.md` | `TC-` drafts in `with-Will` state; Q1 is unanswered |
| Seven declared-open claim-map statuses (confirmed by Will, #44 closed) | [#44](https://github.com/canonicledaddy/canonicle/issues/44), `proofs/claim-map.json` | Linked from `C-` records; statuses unchanged |
| Held research: 525 extraction experiment, 528 concept lattice, 529 radial reader, 532 dated L3 readings, 533 dated-set invariance | [#120](https://github.com/canonicledaddy/canonicle/issues/120) (carried from #60) | 525 → `E-` (held); 528, 529 → `I-` drafts; 532 → experiment rule (keep comparable dated readings); 533 → `E-` on invariance |
| W2 sentence-splitting pilot | [#55](https://github.com/canonicledaddy/canonicle/issues/55) | `E-` (held until Will gives the method) |
| September 23 diagnostics, semantic-v1, v2, erratum | `research/sealed-20260923/` | `E-` records, status `complete`, pointer only |
| Fed run 1 | local export (held) | `E-` record only when Will releases Fed |
| Hanania height checks | Ideate thread 1555876666113269800 | `L-` (hedge-word band is a word detector; inclusion rule) |
| Units of semantic attribution schema | Ideate thread 1557086221648535663 | `I-` draft (schema × deterministic gates) and `H-` (conclusion as unit) |
| Stigmergy; internal motion; conscious-receptor and Tenet condition | Both theory texts | `C-` records (scope question for the last) |

## 8. The `obelisk-theory` profile

Will asked for a profile "entirely focused on working on the model and the proofs and theory and conjecture" (1560164152872276069). Proposed scope:

**Owns (writes):** drafts of `theory/THEORY.md` changes on a branch; `theory/conjectures/`; `theory/changes/`; `proofs/` (Lean sources, claim map, build receipts); `TC-` drafts; comments on theory issues.

**Reads:** everything in the program and the retained record; lessons routed to the core level; experiment results.

**Does not:** run experiments or instruments; read corpus material to fit anything; edit hypotheses' verdicts, results or instrument cards; merge to `main` without the merge rule; change the theory text without Will's words.

**Boundary with experiment work.** The theory profile derives predictions and may draft `H-` records marked `from: theory`. The experiment owner specifies, freezes and runs them. A lesson at the core level returns to the theory profile, which drafts the `TC-` for Will. One writer per file set: the theory profile never writes `experiments/`, `hypotheses/` verdicts or `lessons/`; experiment work never writes `theory/`.

**Proposed SOUL rules (draft text for Will's ruling):**

1. Will rules on theory. You propose. A theory sentence changes only on Will's words and a merged PR.
2. Read `theory/THEORY.md` at `origin/main` before any theory statement. Do not quote theory from memory.
3. Label every statement: definition, conditional result, conjecture, hypothesis, application choice or history.
4. A is fixed by Will. Never fit it, infer it or select it from data.
5. A mathematical claim is `proved` only with a Lean build and a claim-map entry that lists every assumption.
6. Every theory-change proposal states its level, its routing evidence, one new prediction, at most three options and one recommendation.
7. Follow Will's theory-discussion rules: dimensions first; one question; full 3D, no labels; Will supplies stone and face; strains need spans.
8. No human-judgment comparison finding is a premise.
9. Plain English, short sentences, one question at a time.
10. Do not run experiments. Do not change experiment, hypothesis-verdict or lesson files.

**Skills (existing):** `source-faithful-editing` with `references/theory-discussion-rules.md`, `semantic-geometry-and-limits.md`, `proof-closure-and-lossy-abstraction.md`, `primitive-inventory-and-dependencies.md`, `theory-evaluation-and-explanation.md`; `grounded-citations`; `arxiv`. **New skill (proposed):** `obelisk-theory-ops` — record forms from Appendix A, the routing rule of section 6.2, and the Lean build and claim-map procedure from [`theory/proofs/REPRODUCTION.md`](../theory/proofs/REPRODUCTION.md). Lean practice in large projects uses a blueprint whose dependency graph links statements to formal proofs.[100][101][102] mathlib describes "the architecture and design decisions of the library and the social organization" behind it.[99] A blueprint for Obelisk can start as the existing claim map.

**Model and tools:** from `config.yaml` at creation, not fixed here. Tools: files, terminal (for `lake build`), web read, GitHub. No browser login, no Discord posting outside its lane.

## 9. First iteration and the long horizon

**Minimum first loop (recommended in D7):** one synthetic world, no corpus, no human language.

1. `C-001`: the sign and order invariance of L3 (section 5.3), proved in Lean as a consequence file.
2. `I-001`: the explicit-window calculation as the reference calculator (rung 1 already exists).
3. `E-001`: a bounded-confidence world mapped to a declared toy axiom; generator, records, State Law outcomes and L3 sign and order recovered; both drawing rules; known-false controls (reversed dynamic, shuffled time).
4. `L-` records from the result; at least one new `H-` or `I-` revision.

This exercises every record type and every link once, with the smallest machinery. Text instruments follow under the same forms (W2 when Will gives the method; Fed when released).

**Long horizon (Hermes reading).** Each cycle should end with (1) a verdict table, (2) routed lessons, (3) an updated index of hypothesis statuses, and (4) a short programme check: novel predictions made since the last check, how many were corroborated, and which belt changes were made. The programme check is Lakatos's progress test in practice.[1] A run of belt changes without new corroborated predictions is the signal that a core question must go to Will.

## 10. Test domains

Added for the issue amendments [6185651002](https://github.com/canonicledaddy/canonicle/issues/116#issuecomment-6185651002) (test domains) and [6185682157](https://github.com/canonicledaddy/canonicle/issues/116#issuecomment-6185682157) (sources go to the library).

Will named three domains, #hermes [1560171176628584509](https://discord.com/channels/1544765860248555600/1544765940355567696/1560171176628584509): "institutions (social systems more broadly); corpora of publishers of argumentative essays and blogs; ai agentic operating systems."

### 10.1 The three domains

For each domain the table names the Obelisk objects as the domain would supply them. These are candidate mappings for an application to declare, not rulings.

| | Institutions and social systems | Publisher corpora (argumentative essays, blogs) | AI agentic operating systems |
|---|---|---|---|
| **Axiom A** | A founding text fixed by Will for the invocation (example: a statutory mandate) | The author's stated axiom, fixed by Will before the corpus is read (approved corpus frame: Will 1555863687670145025) | A written constitution fixed by Will (example: the founder rules an agent system runs under) |
| **Expressions** | Institutional texts and acts | Authored conclusions and other units (the unit is itself a hypothesis, Will 1556047770333351988) | Agent messages, actions and changes |
| **Records and time** | Dated documents; meeting cycles | Dated posts; six historical months per publication and a three-month prospective holdout as planning defaults | Session stores, logs and commits with exact timestamps |
| **L2 evidence** | Decision activity, appearances, question turns (Fed run 1 lacked these) | Publication and argument activity, declared per corpus | Activity per window, declared per system |
| **Known-change material** | Dated policy events; known-level documents | Dated author statements of change | Dated founder rulings that change the rules: natural known-change events with before and after periods |
| **Main validity threat** | Model knowledge of historical outcomes (section 5.9) | Instrument tuned on its own key; author-meaning fidelity | Self-measurement: an agent system reading its own records; use a different model family for every reader role |
| **Existing record** | Fed run 1 (held) | September 23 diagnostics; semantic-v1/v2; Hanania checks; corpus frame (Ideate thread 1555710415227584543) | None as an Obelisk test |

Will's own question fits the third domain: "whether we're talking about the equipment for the testing or the equipment being tested" (1555755794849472633). In that domain the answer is both, so the instrument and the system under test must be kept apart by design.

### 10.2 The other domains found in Will's messages

The amendment lists seven more candidates from the session stores. Each one is placed here. Row numbers are `state.db` message rows as cited in the amendment.

| # | Candidate | Placement | Reason |
|---|---|---|---|
| 1 | Fed / central bank (default row 143964) | **Folded into institutions.** Held. | It is an institution with a statutory mandate. The Fed session owns it; this design does not release it. |
| 2 | Nation-states over history (ideate rows 5649, 33694: "at least 30 different samples across different cycles and eras… it must be econometrically rigorous") | **Folded into institutions, later stage.** | Same objects at a longer horizon. It needs the validity-over-time checks of section 5.9 and a systematic historical data source; Seshat shows the kind of databank that makes such tests possible.[82] It comes after an institutions instrument reaches rung 4 on one period. |
| 3 | Historical individuals (ideate row 32168: Washington, Dostoevsky) | **Folded into publisher corpora, as historical author corpora.** | The measurable material is their authored text. Older language raises the invariance problem of section 5.9; anchor material must cover the period. |
| 4 | Schools of thought and belief formation (default rows 25889, 23359: "it's just a rock if there is no school about its axis") | **In scope as the explanatory target across domains, not a separate domain.** | It names what the map is for: how a school relates to the ideal it holds. In Obelisk terms it bears on L1 (operativity). Its claims enter as `H-` records of kind `phenomenon` and are tested inside the institutions and corpus domains. |
| 5 | Living systems and biology (default row 84096: "\"expression\" which can be a gene") | **Out of the first test domains; in the scope of the theory.** | THEORY says the general language extends to any system and that gene and verbal expression need different mappings (§3). The program holds no biological data or instruments. Revisit after one domain passes rung 5. Row 43417 (Levin) is a user-role row inside a run of consecutive long user rows with empty assistant turns; its text matches no assistant message in the default store, so its authorship is unresolved. Row 84096 is used instead. |
| 6 | Simulated societies (default row 71477) | **In the apparatus, not a domain.** | Simulations supply synthetic worlds with known truth (rung 2) and rival dynamics (section 5.12). They cannot corroborate a hypothesis about a real system. |
| 7 | Podcasts | **Removed.** | Will: "the podcasts aren't for testing. those are for sourcing new sources and should be in library." ([1560171973420777513](https://discord.com/channels/1544765860248555600/1544765940355567696/1560171973420777513)) |

## 11. Sources and the library

Will, [1560171973420777513](https://discord.com/channels/1544765860248555600/1544765940355567696/1560171973420777513): "literally all sources should go to library. i think they should be tagged somehow when deemed relevant in some way to obelisk." The library boundary ruling keeps external knowledge in the library and project meanings in `oversight/library/seats/relevance/` (`oversight/library/seats/LIBRARY-BOUNDARY-20261012.md`, final correction [1557941610229145762](https://discord.com/channels/1544765860248555600/1557924903682842737/1557941610229145762)).

### 11.1 The five readings in the amendment, tested

Checks run against `origin/main` at `eb2ec4c3`.

| Reading | Check | Result |
|---|---|---|
| (1) The library has no per-source catalog | `oversight/library/` holds the discipline tree, `layer4.json` (2,585 literature paths) and field pages. Sources exist only as `anchors` inside paths: 3,470 distinct anchor URLs. The only per-source list is `oversight/library/sources/catalog/advisor-capture/manifest.jsonl` (3,470 capture records, status "captured; not read"). | **Holds.** Issue [#119](https://github.com/canonicledaddy/canonicle/issues/119) phase 1 builds the catalog. |
| (2) `theory/REFERENCES.md` and `theory/CONNECTED-RESEARCH.md` become views over tagged library entries | `REFERENCES.md` is a numbered bibliography that the program's research check binds by source number and exact URL (`.github/scripts/research_contract.json`, `check_research.mjs`). `CONNECTED-RESEARCH.md` is explanatory prose, not a list. | **Holds for `REFERENCES.md`, with a contract change** (the generated file must keep numbers and URLs stable, or the contract must change with an account of the change). **Does not hold for `CONNECTED-RESEARCH.md`**: prose cannot be a view; its citations can resolve to library ids. |
| (3) One intake path for podcasts, #links, arXiv and session-cited sources: capture, then read, then tag | Matches the standing intake rule that a drop triggers nothing and timers run extraction (skill `research-intake-design`) and the capture record's separation of capture from reading. | **Holds.** Add one rule: "read" needs a recorded passage, as in [PROGRAM-DESIGN-SOURCES.md](PROGRAM-DESIGN-SOURCES.md). |
| (4) A tag holds library id, Obelisk target, relation, status and tagger | The fields cover the loop's needs. Missing: the evidence passage behind `read` and `used`; the date; a `rejected` status (read and judged not relevant), so that negative reads are not repeated. | **Holds with three additions** (section 11.2). |
| (5) Hypotheses and theory claims cite library ids, so links run both ways | Two lists that must agree can drift. | **Holds if one side is authoritative.** Proposed: the tag record is authoritative; record headers list library ids; a later check verifies that both sides agree. |

### 11.2 Proposed tag model

One tag is one line in a tag file outside the library entry. Proposed home: `oversight/library/seats/relevance/obelisk-tags.jsonl` (decision D10).

```text
tag:        T-NNNNN
library:    <library catalog id from #119>
target:     {kind: claim | conjecture | hypothesis | instrument | method | domain | design-section, id: <claim-map id | C- | H- | I- | domain name | section>}
relation:   supports | contradicts | method-source | context
status:     candidate | read | used | rejected
evidence:   <verbatim passage and locator; required for read, used and rejected>
tagger:     Will | <agent and session>  (an agent tag is an agent reading, not a ruling)
date:       <ISO date>
```

The 102 sources of this design are the first batch: each becomes a library entry through the #119 catalog and gets tags with `relation: method-source` and its design section as target. After that, [PROGRAM-DESIGN-SOURCES.md](PROGRAM-DESIGN-SOURCES.md) is a view over those tags and stops being a separate list.

### 11.3 Test corpora are not library entries (recommendation for the open question)

The amendment leaves open whether test corpora are experiment data with their own manifest or library entries tagged as test data. Recommendation: **experiment data with their own manifest**, linked to a library entry only where the same document is also cited as literature. Reasons:

1. A prospective holdout must stay unseen until its run (section 5.2). Library entries are read by advisors and agents; a holdout in the library is exposed.
2. Corpus material carries corpus roles, rights, denominators and freezes. Library entries carry none of these.
3. The library boundary keeps the library for external knowledge; a corpus is data under test.

## 12. Known risks

| Risk | Where it came from | Guard in this design |
|---|---|---|
| Testing material too easy | Will: the maps passed "a almost-empty check" (1555941053146595520) | Severity checks; known-false controls; rung 3 rival |
| Instrument tuned on its own key | semantic-v1/v2 | D/H/Q roles; no pooling; new interval for repair |
| Machinery before things | Will, 1556032268999336047 | P14; rooms added when needed |
| Fitting A | Will, 1556032268999336047; record "corpus-fit circular" | A frozen per protocol; A-swap control |
| Human-judgment premises | Decision 5 | Human data off the ladder until D4 |
| Theory drift by repetition | Two theory texts (comparison file) | One text of record after Will rules K1 |
| Simulation outrunning data | Flache et al.[79] | Each synthetic world must feed an instrument rung |

## 13. Decisions for Will

Each decision has at most three options. The first option is the recommendation.

- **D1. Adopt the loop record types and identifiers (section 4).** (1) Adopt as proposed. (2) Adopt hypotheses, experiments and lessons only; conjectures and theory changes stay in the theory text. (3) Hold.
- **D2. Folder layout and the retained record (section 7).** (1) New folders inside `program/`; no move of the retained record; `oversight/obelisk/theory/proofs/lean/` is the only live Lean copy. (2) The same, plus one move of the retained record into `oversight/records/obelisk/history/` with path repairs. (3) Hold.
- **D3. Where instrument cards live.** (1) Inside the owning application. (2) A new top-level `program/instruments/`. (3) Inside each experiment.
- **D4. Human reference data.** (1) Tests first; human reference data only after an instrument passes rung 4, one instrument at a time, on your order. (2) No human reference data in the program. (3) Allow it now for LLM instrument validation.
- **D5. `obelisk-theory` profile scope (section 8).** (1) Theory, conjectures, proofs and theory-change drafts; no experiments. (2) The same plus experiment design (protocols), no runs. (3) Defer the profile.
- **D6. Who runs experiments.** (1) The head, one issue per experiment, until volume needs a lab profile. (2) A separate lab profile now. (3) The theory profile.
- **D7. First iteration (section 9).** (1) Synthetic world, no corpus, no language. (2) Restart W2 under your new method (#55). (3) Fed run 2 (needs Fed release).
- **D8. The theory-text conflicts (comparison file, K1-K16).** (1) Rule them one at a time at theory reopen, K1 first. (2) Rule K1 only now and treat the rest at theory reopen. (3) Hold all.
- **D9. Test corpora (section 11.3).** (1) Experiment data with their own manifest, linked to a library entry only where the document is also literature. (2) Library entries tagged as test data. (3) Hold.
- **D10. Obelisk tags (section 11.2).** (1) Adopt the tag model, tags in `oversight/library/seats/relevance/obelisk-tags.jsonl`, tag record authoritative. (2) The same model, tags inside `program/`. (3) Hold until the #119 catalog exists.
- **D11. First real-data domain, after the synthetic first loop.** (1) Publisher corpora of argumentative essays (corpus frame approved; instruments and failures on record). (2) AI agentic operating systems (complete records; dated rule changes as known-change events). (3) Institutions through Fed run 2 (needs the Fed release).

## 14. What this change does not do

The design is three files under `program/` (this file, its sources and the theory-text comparison). It moves no file, edits no existing file, creates no profile, changes no configuration, SOUL or skill, and runs no experiment. Fed, Q5, the A profiles and other parked items stay parked. The two theory texts are compared, not reconciled.

## Appendix A. Record forms

Each form is the header plus the named sections. Headers use simple `key: value` lines in a fenced block at the top of the file.

### A.1 Hypothesis (`hypotheses/H-NNN-<slug>.md`)

```text
id: H-NNN
status: proposed | specified | under-test | corroborated | refuted | inconclusive | insufficient-evidence | withdrawn | superseded
kind: hypothesis | phenomenon
aliases: []
from: [theory §, C-, L-]
needs: [I-, added assumptions]
rivals: [H-, "trivial reader"]
tested-in: [E-NNN/Pn]
corroboration: {severe-tests: 0, periods: 0, contexts: 0}
```

Sections: Statement (plain); Statement (formal); Added assumptions; What would count against it; Status history (dated lines).

### A.2 Experiment protocol (`experiments/E-NNN-<yyyymmdd>-<slug>/PROTOCOL.md`)

```text
id: E-NNN
status: draft | frozen | running | complete | aborted
tests: [H-, I-]
uses: [I-NNN@version]
axiom: {text: <path>, sha256: <hash>} | {toy: <declaration>}
corpus-role: D | H | Q | synthetic
freeze: FREEZE.json sha256 <hash>, commit <sha>
```

Sections: Question; Derivation chain; Material and denominators; Predictions (P1..Pn with predicted, refuting and inconclusive regions); Severity checks; Admissible-choice multiverse; Decision rules; What this will not show.

`RESULTS.md`: Verdict table (one row per prediction); Validity checks; Deviations; Raw output index with hashes; Limits.

### A.3 Instrument card (`applications/<app>/instruments/I-NNN-<slug>.md`)

```text
id: I-NNN
status: draft | in-qualification | qualified | failed | retired
quantity: height | direction | departure | L2 evidence | unit | identity | comparator
scope: {material: , period: , context: , language: }
rung: 0-6
code: <path>@<commit>
models: [<provider/model@version>]
qualified-by: [E-NNN]
```

Sections: Procedure; Inputs and outputs; Known failure modes; Checks passed (with floors); Not qualified for.

### A.4 Lesson (`lessons/L-NNN-<slug>.md`)

```text
id: L-NNN
status: open | routed
from: [E-NNN]
level: record | instrument | mapping | open-choice | auxiliary | hypothesis | core
produces: [H-, I-, C-, TC-]
```

Sections: What happened; Routing evidence (why this level and not a lower one); Consequences.

### A.5 Conjecture (`theory/conjectures/C-NNN-<slug>.md`)

```text
id: C-NNN
status: open | proved | disproved | withdrawn | adopted
aliases: []
claim-map: [<claim id>]
lean: [<declaration names>]
assumptions: []
```

Sections: Statement; Why it matters for tests; Proof status and limits.

### A.6 Theory-change proposal (`theory/changes/TC-NNN-<slug>.md`)

```text
id: TC-NNN
status: draft | with-Will | ruled | applied | declined
from: [L-, C-]
touches: [THEORY.md §, claim-map ids]
level: core | open-choice
ruling: <Will's message id and verbatim words>
```

Sections: Context; Routing evidence; New prediction; Options (at most three); Recommendation; Will's ruling (verbatim); Consequences.

## Sources

Every external source in this file is in [PROGRAM-DESIGN-SOURCES.md](PROGRAM-DESIGN-SOURCES.md) with its contribution and verification status. Numbers match that file.
