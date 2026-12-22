# Premise review, group A: F0_TRUNK_REBUILD.md and T1_RESULTS.md

Reviewer: independent premise reviewer (agent-written, 2026-11-14). I wrote none of the reviewed work. I checked what kind of thing each model is and whether what is said about Will's theory is warranted. I did not re-check the arithmetic.

Sources compared: `REPO/theory/CURRENT-POSITION.md` (all of it); `REPO/theory/APPROVALS.jsonl` rows W-054, W-055, W-082, W-083, W-090, W-093, W-095, W-097, W-098, W-099, W-100, W-101, W-103, W-104 (the "verbatim" field and, for standing, the "binding" field); `REPO/research/history/decisions.jsonl` row `dec-20261112-84cd99e6-landing-and-round-trip`; `REPO/theory/conjectures/C-050-balanced-or-driven.md` lines 1-40; `OUT/work/t1/t1_verify.py` lines 135-155 and 737-753.

**Quotations.** I compared every quotation of Will character by character with its source. Both are exact: F0's W-099 sentence (F0 line 124) is a substring of the W-099 verbatim, and T1's quotation of Will's question (T1 line 146) is identical to the ledger quote. Neither file misquotes him. The problems are stretches and attributions, listed below.

**What holds up.** Neither file ends on a question, a menu or a fork for Will. Neither mentions activation or L3, or gives the inside of the cone a meaning. Both label the store law, the answer law and the shared-out reply as encodings, not his choices. Both mark Shadow as a candidate somewhere and say nothing decides which landing is right (F0 line 176, T1 line 197).

## Findings, most severe first

### 1. Major. T1: the link to C-050 says the hidden patterns are "exactly such circulations", but they are a different object
- File: T1_RESULTS.md, line 57 (S1, "New relative to the records?").
- Passage: "The link to C-050 is direct: C-050 (item 2) characterises a driven law by "a closed walk ... along which the net current is positive". The patterns the flat Shadow cannot see are exactly such circulations, read on the cut points."
- What is wrong: C-050's closed walk is a walk *of places*: places are the vertices, and the current runs along the links *between* places (C-050 line 18, "a closed walk of places along which the net current is positive on every link"). In T1's circulations, each place is an *edge* between two cut points, and the pattern of sending *on* the places is what circulates. These are different graphs and different quantities: one is a current between places, the other a pattern of amounts on places. Will's question uses "hidden loop circulations (C-050)", so this sentence slides T1's object onto his phrase. One word ends up naming two things (question 9).
- Correction: "The flat Shadow's invisible patterns are cycles of a graph whose edges are the places and whose vertices are the cut points. C-050's loops are currents along links between places, on the place graph. The two share the word 'circulation' and nothing more is shown."

### 2. Major. Across the two files: "the switch" and "the round trip" mean different things, and read as a contradiction
- Files: T1_RESULTS.md lines 155, 158 and 182; F0_TRUNK_REBUILD.md lines 7, 155 and 156.
- Passages: T1: "For the loop with T symmetric, the switch is γλ > 1 with λ = top value of T" and "The switch is set by the Gram matrix K D Kᵀ of the surviving sector". F0: "The threshold itself is a fold at finite amplitude, because a store at zero sends nothing back. So no round-trip eigenvalue sets it." and "The round trip the trunk actually uses (shared out, on amounts) has largest value exactly 1, ... for every landing and every cut".
- What is wrong: T1's switch belongs to C-044's linear loop e ↦ g(Te + f), where a top eigenvalue does set the onset. F0's threshold belongs to the C-080 trunk with the store law, where it does not. T1's round trip T = K diag(wρ) Kᵀ has top values that differ by landing (0.82 against 0.785 at n = 4). F0's trunk round trip has value 1 for every landing, and its surface round trip S is a third operator. Neither file says which model "the switch" belongs to, so a reader of both sees "a round-trip eigenvalue sets the switch" next to "no round-trip eigenvalue sets it". T1's direct answer to Will (line 182) also names "C-052's sending map" as governed by K D Kᵀ, which is the very kind of model F0 shows is not set by an eigenvalue.
- Correction: in T1, say every time that the switch γλ > 1 is C-044's linear loop, and that in a store-law model (C-052, C-080) the onset is a fold that no eigenvalue fixes (F0 R18, E12). Narrow line 182 to "the resting states depend only on the arrivals". Do not say they are "fixed by the n × n matrix K D Kᵀ" for C-052.

### 3. Major. T1: the "No" to Will's last sentence rests on reading his "ratio" as a count of dimensions
- File: T1_RESULTS.md, line 7 ("The ratio between surviving and killed dimensions governs nothing"), line 158 (S8c) and line 182 ("The direct answer to the last sentence of Will's question. No.").
- What is wrong: Will asked "whether the ratio between the surviving boundary wave and the killed internal loops is actually what governs the switch". T1 reads "ratio" as dimension counts, n against n(n−1)/2. That ratio is the same constant for every landing in the class, so it cannot govern anything that varies among those landings; the test is empty by construction. A reading as an amount ratio (how much of a given sending pattern is in the visible part and how much in the hidden part) is not tested. With a medium acting between round trips (S8e), hidden patterns do become visible, so that amount could matter to runs. Nothing in T1 shows it does not affect the switch. "Governs nothing" is a universal claim made on one encoding (question 8).
- Correction: "Read as a count of dimensions, the ratio is the same for every landing in this class, and landings with the same count switch at different gains (S8c). In the round trip alone, any hidden part is erased after one trip (S8b), so no measure of it affects the resting states there. With a medium between trips, whether the hidden share of a pattern affects the onset is not tested."

### 4. Major. T1: the test stated for the candidate hidden-information number cannot fail
- File: T1_RESULTS.md, line 140 (S7, "Hypothesis and test").
- Passage: "Hypothesis: H_K measures what a record of arrivals under landing K cannot tell about the pattern of sending. Precisely, it is the excess log-loss ... of predicting the sending pattern from the arrivals by the maximum-entropy completion m* with base a. Test: ... compute m* from the recorded arrivals alone and compare the log-loss of m* against the recorded sending with H_K."
- What is wrong: H_K is defined as D(e‖m*), and D(e‖m*) is the excess generalised log-loss of m* against e. The proposed test compares the number with its own definition, so it passes whatever the data. The "precisely" sentence is a restatement of the definition, not a hypothesis. The sentence that follows ("Until such a test is set up, H_K is a plain quantity outside the model") is the right standing, but the test above it is empty. A second, smaller issue: the file uses "hidden information" both for C-081's number, which the approved text names (W-103: "Hidden information" names one number (record C-081)), and for H_K under other landings. Line 11 then says "item 6 does not carry over" on the strength of H_K under Shadow. Item 6 of the approved text is about C-081's number, so that comparison is between different quantities.
- Correction: drop the test, or replace it with a prediction that could fail, for example a claim about what some reply or estimator other than m* can recover. Mark H_K plainly as a quantity outside the model. Call the Shadow number "H_K under Shadow", not hidden information. Say that item 6 is about C-081's number under Two points, and that S7-g shows only that a Shadow analogue can rise.

### 5. Major. F0: the hypothesis for the angle-even profile leans toward one candidate, rests on a false "no extra choice", and has no test
- File: F0_TRUNK_REBUILD.md, line 183 ("Hypotheses and tests").
- Passage: "Hypothesis: a place spreads its sending evenly in angle inside its 90° cone. Test inside the model: the angle-even profile is the only one tried that the ray geometry fixes with no extra choice (C0c). The others need a surface measure. Test against the records: ... No such measurement exists."
- What is wrong: (a) "Fixes with no extra choice" is not true. Even in *planar* angle within one meridian slice is a choice. F0 uses this profile round the axis (R5, R8), where a place's own 90° cone would be a three-dimensional cone of rays. Spread evenly in solid angle, it would land on a two-dimensional patch of the cone, not only on the stretch [D, r] along one meridian. The stretch itself is a slice notion. (b) The "test inside the model" is an argument that the profile is natural, not a test that could fail. The "test against the records" is admitted not to exist. (c) This is the only profile given a hypothesis, and it is put as the one the geometry picks. That leans toward one agent-built candidate, while line 176 says nothing Will has said fixes one. It also gives the 90° of W-100 a meaning ("its 90° cone", filled with rays). W-100 says "cast a 90 degree angle straight down and straight across to reach two points on the cone": two arms, not a cone of rays.
- Correction: "Each Shadow profile (length-even, area-even, angle-even in the meridian slice) is a free choice. None is fixed by the geometry or by anything Will has said, and none has a test. They are reported side by side as plain alternatives."

### 6. Major. T1, S5: the d'Alembert heading oversells it, and the "turned around" reading mixes a wave field with amounts landing
- File: T1_RESULTS.md, line 94 (heading), line 96 (Picture), line 27 (claims row S5b), line 110.
- Passages: heading "A discrete d'Alembert formula: the two landings as the two halves of one propagation law (conditional on the wave reading)". Picture: "Turned around, a source at a place reaches the surface in two channels. One is an even split onto its two landing points; the other is an even deposit along its stretch." Line 110: "the even split (weights ½, ½) and the flat profile ... are forced".
- What is wrong: The model is a field φ over the places with the wave reading φ_rh = 0, which is a field moving like a wave. Its transpose is a dual map from patterns to data. Reading that transpose as "a source lands as Two points ... and as a flat deposit" brings the amounts-landing picture into the wave-field model (question 2). The heading tells the reader that the two landings *are* two halves of one propagation law. The body then says (line 110) "It does not make Shadow and Two points two halves of the theory's landing", and shows that the second channel is not Shadow at all: it is off by one cell and deposits nothing for a surface place (S5-c-NEG). The word "forced", next to W-098's even split, can be read as support for his choice derived from a wave law, though the paragraph does hedge it. The standing of the d'Alembert reading is otherwise stated correctly: conditional on a reading that is not a ruling, flat slice only, not new.
- Correction: heading "A discrete d'Alembert formula for split fields (conditional on the wave reading; flat slice)". Say that the transpose is the dual of the reconstruction map, not a landing of amounts. Drop "the two landings as two halves". Replace "forced" with "unique within this representation".

### 7. Major. T1 attributes the even split to W-097; W-097 explicitly leaves the shares undecided
- File: T1_RESULTS.md, line 110 ("W-097 records arrivals added at an even split by the two arms.") and line 197 ("W-097 records arrivals added at an even split by the two arms (Two points).").
- What is wrong: W-097's verbatim is "Yes, it adds them", and its binding says "Not decided by this row: in what shares the two arms' arrivals are added (the records' p and 1 − p)". The even split comes from W-098, which the approved text gives "in the session's words" ("an even split between the two arms"), accepted by his "Ok I accept your objections." Crediting W-097 with the split misstates what Will ruled where.
- Correction: "W-097: arrivals by the two arms add ('Yes, it adds them'). W-098: an even split between the two arms (the session's words, which he accepted). Together these are the records' Two-points landing."

### 8. Major. Both files: what Shadow reads into his what-if, and where it stands against the approved text, are not stated
- Files: F0_TRUNK_REBUILD.md line 5 ("'Shadow' is a candidate encoding of his what-if of 2026-11-10, not a ruling") and line 38; T1_RESULTS.md line 7 and line 197 ("'Shadow' comes from a what-if of Will's, not a ruling").
- What is wrong: Both files correctly call Shadow a what-if. Neither quotes the what-if or says what the encoding reads into it. His words make the shadow region "the boundaries of its interpretation"; both files encode it as *where the place's sending lands, spread by a profile*. That is a reading of "boundaries of interpretation" as a landing of amounts, and the reading is the agents'. Neither file says that Shadow sets aside two items of the approved text and the records' choices: W-100's approved sentence ("to reach two points on the cone") and W-098's "even split between the two arms". F0 line 173 lists the even split among "his accepted choices", then runs Shadow with the same store law, without noting that Shadow drops that choice. Stating this decides nothing between the landings. It gives each its correct standing: Two points is the records' encoding of approved text, and Shadow is a candidate reading of a what-if that departs from that text.
- Correction: add near the top of each file: "Shadow reads Will's what-if ('the region of the surface that its shadow casts to be the boundaries of its interpretation') as a landing of the sending over the stretch. That reading is the agents'. It departs from W-100's 'two points on the cone' and from W-098's even split, which the Two-points landing encodes."

### 9. Minor. F0: a two-decimal range is called "refuted" by a fourth-decimal difference
- File: F0_TRUNK_REBUILD.md, line 7 ("fails narrowly for the angle-even profile (2.9188 < 2.92)"), line 19 (R6 "refuted for angle-even (2.9188)"), line 92.
- What is wrong: The reported range is given to two decimals, and 2.9188 rounds to 2.92, as F0 itself says (line 92). "Refuted" overstates a difference within the precision of the claim (question 8). F0 also cannot say which profile gave the reported 3.06 (line 179).
- Correction: "Consistent with the reported range at two decimals. At four decimals angle-even settles at 2.9188, just below 2.92. No profile tried comes near 3.06."

### 10. Minor. F0: W-099 is read with L1 as distance from A, though the record leaves L1's meaning open, and its consequence for the two-point result is not stated
- File: F0_TRUNK_REBUILD.md, lines 124-128.
- Passage: "The surface running up to A with no cutoff is built into every landing here, because the bands reach ρ → 0."
- What is wrong: The two readings are rightly labelled "neither his". But the paragraph treats "(L1 > 0 approaching 0 ...)" as surface radius tending to 0. W-099's binding says "Not decided by this row ...: what "L1" denotes", and in the approved text L1 is operativity. There is a second gap. Under reading 2, the two-point limit of 2 (R1-R3) is carried entirely by the band touching A, the "faint ring at A" whose thickness per unit of surface diverges. F0 does not say, as a conditional, that reading 2 would remove the mechanism behind R2-R3.
- Correction: "These readings take the parenthesis's 'L1 approaching 0' as distance to A; what L1 denotes there is open (W-099 binding). If reading 2 held, the two-point landing with per-unit-of-surface counting would conflict with it, and the fall of the least gain toward 2 comes from exactly that band."

### 11. Minor. T1: a claim about the records' C-042 dial is made from an agent's walk
- File: T1_RESULTS.md, line 176.
- Passage: "So the C-042 turning dial does not keep hidden patterns hidden."
- What is wrong: The walk is "an agent's encoding, not the records' strip walk" (same paragraph), on n ≤ 5. The conclusion is still stated about C-042's dial.
- Correction: "In this agent-encoded four-heading walk (n ≤ 5), turning does not keep hidden patterns hidden. Nothing is shown for C-042's own walk."

### 12. Minor. T1, S8c: the profile is mislabelled, and weights from round the axis enter a part declared flat slice
- File: T1_RESULTS.md, line 158, against line 198 and `t1_verify.py` lines 740-741.
- Passage: "1/λ is 1.2199 for Two points and 1.2734 for the area-conserving flat Shadow at n = 4".
- What is wrong: The code compares `K_cons(n, [1]*n)`, the conserving profile even per band (F0's "length-even"), not an area-conserving one. It uses band weights D_k = (2k+1)/n², which are ring areas, while line 198 says every result is on one flat slice with unit place weights. The result (equal ratio, different switch) survives, but the label and the hybrid weighting are wrong or unstated.
- Correction: "the conserving Shadow even per band, with ring-area band weights D_k (a hybrid of slice places and round-the-axis band weights)".

### 13. Minor. The names for the Shadow profiles differ between the files
- Files: T1 "flat Shadow" (line 7: "lights the whole stretch ... evenly (the flat Shadow)"; the code gives weight 1 on every band, which is not conserving), T1 "conserving profiles c_k/N", T1 "area-conserving flat Shadow"; F0 "flat profile" (indicator), "length-even", "area-even", "angle-even".
- What is wrong: T1's lead says "evenly" for a landing in which every band of the stretch receives the whole sending, so a place is counted i − j + 1 times. F0's "length-even" is the conserving even spread. A reader of both cannot tell that T1's "flat Shadow" is F0's "flat profile" and not F0's "length-even" (question 9).
- Correction: use one table of names across the pieces. Say in T1's lead that the flat Shadow gives every band of the stretch the whole sending and does not conserve the amount.

### 14. Minor. Pictures are missing or incomplete for several results
- F0 line 13 (R0 "amounts; sharp landing; lands and replies": says nothing of how anything moves); F0 lines 24-30 (R11-R17 "bare linear algebra on the records' lattice", "linear algebra": no picture); T1 line 26 (S5a: no cone role); T1 lines 36-38 (S8a-c "lands and replies": nothing spread is named); T1 line 43 (D "bare linear algebra").
- Correction: name for each what is spread, how it moves (for the trunk: no motion between places, only send, land and reply with relaxation in time) and what the cone does. For the spectra, say they are surface-to-places-to-surface operators in the amounts picture.

### 15. Minor. Standing statements at the top are slightly off
- F0 line 5: "Everything below is a fact about the records' rules (an instrument fixture)". The Shadow kinds and the cell-average convention are candidates added to the records' rules, not records' rules (F0 line 34 says so). Correction: "facts about the records' rules and about candidate Shadow encodings added to them".
- F0 line 173: "Only the count, the per-unit-of-surface counting, the even split and the adding of arrivals are his accepted choices". Three of these are "in the session's words", accepted by "Ok I accept your objections." (W-098, CURRENT-POSITION line 273). F0 line 189 also says `CURRENT-POSITION.md` "was not read". Correction: add "(the session's wording, which he accepted)".
- T1: Shadow's standing as a what-if appears only at line 197. The lead (line 7) introduces "the flat Shadow" without it. Correction: say it in the lead.

### 16. Minor. T1: the hypothesis for the walk speaks of amounts travelling among places
- File: T1_RESULTS.md, line 207.
- Passage: "hypothesis: an amount travelling among places keeps its heading and turns with chance a".
- What is wrong: Line 199 says correctly that the S8 patterns are sendings carried by fixed places. The hypothesis, though, is worded as something moving between places, which is close to the corrected picture of content moving through or filling cells (W-090: "who ever said fills?").
- Correction: "the sending pattern on fixed places is redistributed by a persistent walk", which says it is a quantity defined on places, not an occupant moving.

### 17. Minor. The lead-ins use symbols and labels Will did not coin
- F0 line 7 (the whole lead): "2 + 4√(λ/(κn))", "gathered state", "at second order in the cut", "min(ρ,ρ′)(1 − max(ρ,ρ′)) with values 1/(mπ)² and patterns sin(mπρ)", "a multiplier plus a rank-one part", "round-trip eigenvalue", "C-079", "C-080 T7". It is also one paragraph of about 400 words.
- T1 title: "the Hodge split". T1 lines 10-14: "S5", "S7", "H_K", "item 6", "S8", "w·ρ > 0", "largest W-invariant subspace", "S8-g2-NEG", "told-apart readings".
- The "Picture." paragraphs in both files are plain and good. Correction: put the plain picture first in each lead, and move the formulas and labels into the body.

## Answers to the specific checks

- **Rules of the records slid into facts about the cone:** not found as a direct slide. The nearest are F0 line 5's blanket "records' rules" (finding 15) and T1's claim about C-042's dial (finding 11).
- **Shadow called a what-if, not a ruling:** yes in both, though in T1 only at line 197. What the reading adds to his words, and where it stands against W-100 and W-098, are not stated (finding 8).
- **Anything deciding between Two points and Shadow:** neither decides. F0's angle-even hypothesis leans toward one Shadow profile (finding 5). T1's d'Alembert heading suggests the two landings belong together (finding 6).
- **W-099 under each landing (F0):** the quotation is exact, and both readings are labelled "neither his". L1's open meaning, and the conditional consequence for the two-point limit, are missing (finding 10). T1 does not address W-099.
- **The d'Alembert reading (T1):** conditional, flat slice, not new; this is stated correctly in the body. The heading and the reading of the transpose overstate it (finding 6).
- **The candidate number for hidden information (T1):** called a candidate, not adopted, and finally "a plain quantity outside the model". Its stated test is circular, and the word "hidden information" is used for two numbers (finding 4).
- **Closing question or menu:** none in either file.
