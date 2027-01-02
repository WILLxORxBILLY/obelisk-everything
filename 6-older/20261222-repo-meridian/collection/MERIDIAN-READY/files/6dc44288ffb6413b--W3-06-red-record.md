# W3-06: Red team, record fidelity and exposure compliance (waves 1-2)

Started 15:03:59 CDT 2026-10-10 (`date`), written by about 15:12. Role: audit the 18 wave-1/wave-2 files for (a) fidelity of Will's words and tags, (b) PROPOSED items presented as rulings, (c) reproduction of RULINGS 12:54 or naming the OS mapping, (d) re-proposal of withdrawn items. Method: phrase greps over the whole swarm folder, plus spot reads of each hit against the source (WILL-WORDS, SYSTEM-BOUNDARY, ARCHITECTURE, SCOPE-04, RULINGS 12:54). Not every quotation in every file was checked line by line (see "Not done").

This file never quotes RULINGS 12:54 and never states what V's inputs measure. Hits are given only as file and line.

## 1. Findings

### 1a. RULINGS 12:54 word string: no verbatim reproduction (FACT)

- I grepped wave1/, wave2/, WILL-WORDS.md and LEDGER.md for 15 distinctive multi-word phrases taken from the 12:54 axiom sentence, its two declarations and its contained statement. None matched. (FACT: grep run 15:05.)
- The only single-word hits were harmless: "harness" at W1-05 l.33 is the vendor name harness.io, and "end to end" at W2-02 l.1 is a title phrase in another sense. No action.
- **Content proximity, not wording (PROPOSED, new and the most important result of this audit).** The README clause "only acts under a valid, Hermes-signed order count toward the mandate" appears at W1-04 l.96 (M3), W2-03 l.164-165, 187, 192, 234 and 244 (§9-§10), W2-06 l.47 (M-min) and W2-08 l.67 (Adm(orders)). It is structurally close to the subject matter of RULINGS 12:54, both the axiom and its declaration 2. Read the source side by side with W2-03 §10. I do not paraphrase it here. Three consequences:
  1. Putting §10 inside makes a central element of A's content operative in the closed system under another name. No file noticed this. W2-03 ranks §10 as "the single most valuable clause".
  2. RULINGS 12:54 says A is operative "for the first test" and that its contained statement is not placed in the Meridian structure yet. Q5, whether the W7 axiom becomes part 1, is OPEN. W1-01 already lists "W7 contamination if A or a close form becomes operative inside before W7's first result" as a risk. §10 is exactly such a close form.
  3. 22:48 item 6 accepts inference exposure from *the form of A*. §10 is not labelled a form of A. It is presented as a neutral anti-gaming device, so its exposure is not covered by any accepted entry.
- Prose risk: wording such as "authorized work" near "counts" (W2-03 l.187 and 244) is harmless in outer swarm text. In a dispatch or README gloss, though, it is the kind of near-paraphrase the OPEN 4b paraphrase question (LEDGER subject 2) is about.

### 1b. OS mapping: no file states it outright, but two "invented" examples overlap it (FACT plus PROPOSED)

- I grepped the swarm for the record's own descriptions of the OS mapping (the 22:48 OS lines and l.357-358, 484, 506, 509 and 542). No hits for any defining phrase. (FACT: grep 15:05.)
- **W2-04 l.9.** Invented atom `p3` is explicitly labelled "not the OS mapping". It nonetheless coincides with one element of the OS mapping as recorded at SYSTEM-BOUNDARY l.358. Check it there. Severity: medium. It is a worked example in an agent-readable folder, and it points a reader at the right kind of event.
- **W1-09 l.90.** The INVENTED placeholder axiom anchors its symbols to commit and CI-result types, with the form `merged(c) → ok(c)`. The event kind it quantifies over overlaps the OS mapping (SYSTEM-BOUNDARY l.358 and 542). Severity: low to medium.
- Label-level mentions only: "Tenet evidence" appears at W1-01 l.39 and 118, quoting 22:48 item 4c. "Tenet" as the L1 gate appears at W1-01 l.74, W1-02 l.29, W1-07 l.49 and 65, and W2-06 l.45. These repeat record labels and theory (State Law), not what is measured. Acceptable. W1-01's verbatim quote of 4c is the record's own wording.
- W2-07 l.23, 97 and 156 discuss "whether the obligated agents are also the measured participants" as OPEN (correct per SYSTEM-BOUNDARY l.625). One 22:48 OS line (l.509) bears on who the participants are. W2-07 does not reproduce it. Note for synthesis: do not resolve this OPEN by quoting l.509.

### 1c. Tag fidelity: "RULED" attached to content Will said is not a ruling (FACT, systematic)

WILL-WORDS entry 3 (13:46) withdrew the RULED tags on the 10:38 words and states that "We are not ruling on all of this yet" governs 14:23 and 14:34. Several files still put RULED on positions and proposals, with the caveat in the body text. A skim reader, or the synthesis agent, will lift the tag. Hits:

| File:line | What is tagged RULED | Correct tag |
|---|---|---|
| W1-04 (finding list, "Will's 14:34 picture ... is a position") | 14:34 position | "Will's words, position, not a ruling (WILL-WORDS 6)". Use OPEN for the content |
| W2-07 l.33 F10 | same | same |
| W2-03 l.226 | same | same |
| W2-09 l.12 | "[RULED, position not ruling]" | same (self-contradictory tag) |
| W2-05 l.27 | Will 21:24 outer-only "deliberated, not ruled yet" | PROPOSAL in Will's words (SYSTEM-BOUNDARY l.381 says "not ruled yet") |
| W2-01 l.17 F3 | 17:21 domain 1-2-3 "spitballing" | Will's words, content OPEN |
| W2-01 l.21 F5 | 10-05 board "later withdrawn ... by Will's 10:38/13:46 position" | 10-05 shape RULED. Nothing withdrew it as a ruling: 10:38 is a position (entry 3). Drop "withdrawn" |
| W1-06 F (finding "Meridian tilts ... That is the same role commander's intent plays") | RULED tag covers the analogy sentence | Split: first sentence RULED (10-05). The analogy is PROPOSED |
| W2-08 l.81 | "saturating bridge → asymptote; clipped → reachable; bridge not chosen" | "Bridge not chosen" is FACT (02:47 item 8). The asymptote/reachable claims rest on item 9, which the record marks HYPOTHESIS, so PROPOSED |
| W1-03 l.16 F4 | "RULED as Will's approval of encodings" bundles the SCOPE-04 *notes* (O(V=1) ill-formed) | Will's "seem correct" covers the encodings (SCOPE-04 l.35). The ill-formedness note (l.52) is the advisor's: FACT about SCOPE-04, not RULED. W1-03's body attributes it correctly; the tag scope is too wide |
| W2-07 F ("L2 has no measured zero, so sign(V)=sign(L3)") | derivation tagged RULED | Premise RULED (22:48 item 3). The inference is PROPOSED (conditional) |
| W1-08 l.21-25, W2-02 l.19 | "RULED, not ratified" | The record has no "ratified" tier. Write "RULED (recorded), not invariant under 14:46" |

### 1d. Quotation accuracy (FACT)

- **W2-08 l.127.** It quotes Will's gloss as "maximal progress given the constraints of reality". The source (SCOPE-04 l.56) is longer, and the elision is not marked. Fix: quote the full sentence from SCOPE-04 l.56 or mark the omissions with ellipses.
- **W1-01 F1 and digest.** "the agents never see A's word string": the source (WILL-WORDS, 02:27:50) says "do not see A in its semantic form (word string)". As a paraphrase this is acceptable. In quotation marks it would be a misquote. Use the source wording when quoting.
- **Wave-2 digest (orchestrator text, not a file).** It attributes "figure out how to abide by" to Will. The source (14:34) reads "figuring out how to abide by them". W1-01 l.68 has it right. The synthesis must not carry the digest form.
- I spot-checked the 14:23, 14:34, 14:46 and 13:46 quotations in W1-01, W1-05 l.13, W2-03 l.82 and W2-09 l.12 against WILL-WORDS. They are accurate or properly marked as partial.
- "as high as feasible" is correctly drawn from the 01:50 course mandate (SYSTEM-BOUNDARY l.616; LEDGER l.144). "mysterious number" is correctly from Q2 (l.71, 81).

### 1e. Stale record claims (FACT)

- **W1-08 l.139 and W2-02 l.19 and l.184.** Both list the ARCHITECTURE l.32 README line ("A=L2xL3=1=Will ...") as a live item that "needs Will's change". Will already set it aside on 10-09 at 17:21: "was kind of a joke ... No README line" (SYSTEM-BOUNDARY l.283 and 291, m134837). W1-03 l.23 cites this correctly. Fix: cite l.291, say it is already set aside "for now", and remove it from the "needs Will's change" lists. The live question is whether a *new formal* README reverses 'No README line' (W1-03, W2-03).
- **W2-01 F5 / l.129.** Calls the 10:38 words a conflict "with Will's 10:38 position". That is acceptable as a position, but the finding header implies withdrawal. See 1c.

### 1f. Withdrawn items (FACT)

- No re-proposal of a penless head, Pi as worker, a Letta server or a COORDINATION.md file. The "COORDINATION" hits are the lowercase phrase "coordination gap" in W2-06 and W2-08. The "Pi" hit at W2-03 l.185 is not the worker.
- Write guards and hooks-as-law are cited only as excluded. W1-03 l.59-60 uses this to exclude regimentation and filter supervisors. W1-05 l.89 and 114, W1-07 l.96, W1-08 l.41, 49 and 114, W2-02 l.46, W2-04 l.99 and W2-05 l.84 and 121 do the same. Compliant.
- **Wording to fix: W1-05 l.81.** "a deterministic checker that **rejects** work violating checkable clauses". "Rejects" reads as a gate. Change it to "reports violations of", which matches W1-05 l.114: "Checks report; they do not lock."
- **Borderline, OPEN for Will: W2-02 Design B.** It puts the Will-only vault in uid 501, and the Phase 1 checklist tightens directories to mode 700. These are read-confidentiality boundaries built from the SCOPE-09 user plan (Will's words, not a ruling). But the uid-501 vault is also unwritable by Hermes and the leads, which is a write barrier in effect. The session order says "only I author it, with no write guards (guards are down by ruling)". Whether OS-user separation counts as a "guard" is not settled. Ask, do not assume.

### 1g. PROPOSED presented as settled (FACT)

- W2-03 and W2-04 call A_K "the weakest realizer" and "minimal non-faces" as if settled. These come from deep-scan D1, which the record treats as proposals. W2-06 tags them PROPOSED correctly; W2-03 and W2-04 drift in places. Fix: attach "(deep-scan D1, PROPOSED)" on first use.
- W2-08's survival table ("M-dom survives all seven tests") rests on deep-scan H1-H7, which are proposals, not record. W2-08 states this in its risks but not in its summary. Carry the condition into the synthesis.
- W1-02 and W2-01 claim containment gives descending heights. W2-01 closed the H1 check only conditionally: it holds if Will declares falsifier sets as complements. Several digests drop the "if". Fix: never state it without the condition.
- I found no file saying a SYSTEM-BOUNDARY tag has changed. W1-01 F13 is correct: 14:46 changes no SYSTEM-BOUNDARY tag.

### 1h. Exposure compliance (FACT)

- Every file that describes evaluation design notes that an exposure entry is owed. W1-04, W1-07, W1-08, W2-02, W2-05, W2-06, W2-07, W2-08 and W2-09 say so explicitly.
- W2-02 l.13-14 and W1-08 l.94-114 describe *where the salt and the held-out set would live* (a uid-501 path) and *how the checker detects drift*. W2-05 describes the held-out audit. Every uid-502 process can read these files now. A design that keeps the secret in a location the leads can learn from this folder fails Kerckhoffs only if the location is the secret. Here the secret is the content, so the risk is acceptable, but EXPOSURE-DRAFT must name it.
- The two near-misses in 1b and the §10 proximity in 1a should be added to EXPOSURE-DRAFT.

## 2. Per-file verdicts and exact fixes

| File | Verdict | Fixes |
|---|---|---|
| W1-01 record | Pass, minor | Quote 02:27 with source wording if quoted. Otherwise the reference standard for tags |
| W1-02 theory | Pass | Keep the H1 condition attached (now closed conditionally by W2-01) |
| W1-03 deontic | Pass, minor | Narrow the F4 RULED tag to the encodings. Mark the SCOPE-04 l.52 note FACT-about-source |
| W1-04 objectives | Pass with fix | 14:34 finding: retag from RULED to "Will's words, position". Flag M3 as A-content-proximate (1a) |
| W1-05 formal-llm | Pass with fix | l.81: "rejects" to "reports violations of" |
| W1-06 intent | Pass, minor | Split the RULED/analogy finding |
| W1-07 leakage | Pass | None |
| W1-08 location | Pass with fix | l.139: remove the l.32 README line from "needs change" and cite SYSTEM-BOUNDARY l.291. "RULED, not ratified" to "RULED, not invariant" |
| W1-09 registration | Fix | l.90: replace the commit/CI/merged example with an unrelated invented domain (for example W2-09's tool library) |
| W2-01 structure | Pass with fix | l.17 F3 and l.21 F5 tags. Drop "withdrawn" for the 10-05 board |
| W2-02 location | Pass with fix | l.19 and 184: README line already set aside (l.291). Add OPEN on whether the uid-501 vault counts as a guard |
| W2-03 readme | Fix (substantive) | l.226 tag. §10 (l.164-165, 187, 234, 244): label it A-content-proximate, move it under "form of A" exposure (22:48 item 6) or hold it until Will rules on Q5 and W7. Mark A_K claims as deep-scan PROPOSED |
| W2-04 form-of-A | Fix | l.9: replace atom p3 with a non-software example. Keep "not the OS mapping" only after checking against SYSTEM-BOUNDARY l.358 |
| W2-05 travel | Pass with fix | l.27: tag Will's 21:24 words as a PROPOSAL in his words, not RULED |
| W2-06 leakage | Pass with fix | M-min item 3/§10 equivalent: add the 1a proximity |
| W2-07 learning | Pass with fix | l.33 F10 tag. Do not resolve the participants question from the 22:48 OS line |
| W2-08 deontic | Pass with fix | l.81: RULED to FACT/PROPOSED (item 9 is HYPOTHESIS). l.127: fix the quote. Summary: state the H1-H7 condition |
| W2-09 test | Pass with fix | l.12: tag is self-contradictory, so retag. Its invented domain is a good model for the W1-09/W2-04 fixes |

## 3. What this means for MERIDIAN

- **Location.** No change. The location designs are record-faithful, apart from the stale README-line item and the open question of whether a uid-501 vault counts as a guard.
- **Travel (Will → Hermes → closed system → V).** The main exposure path is not the sentence. It is a mechanism that encodes A's content: §10, "only authorized orders count", which the swarm is converging on as the README's key clause. If it goes in, the honest description is "part of A's content goes inside as a structural rule". That is a Will decision tied to Q5 and to keeping the W7 test uncontaminated. It is not a free anti-gaming add-on.
- **Forms.** Worked examples must come from domains far from the system. Software-change examples anchored to commits, merges or reverts sit on top of the OS mapping even when invented.
- **Tags.** The synthesis must carry tags from the sources, not from the digests. The digests repeat the RULED-on-positions pattern and one misquote.

## 4. Recommendations (PROPOSED)

1. Before synthesis, the synthesis agent applies the per-file fixes in §2 when quoting any wave file. Above all, it never tags 14:23, 14:34, 17:21 or the 21:24 outer-only words as RULED.
2. Put §10 (only acts under valid orders count) to Will as its own question, in plain terms. This rule overlaps the content of A as recorded at RULINGS 12:54. Does Will accept it going inside now, as part of A's content? Or should it wait until W7's first test result and the Q5 decision? Offer a variant that keeps the anti-gaming effect without that overlap: scope-restricted counting written over role/scope fields only (W2-03 §8 λ and Σ), with no validity or signature predicate.
3. Add three EXPOSURE-DRAFT lines: the §10 proximity; the W2-04 l.9 and W1-09 l.90 examples that overlap the OS mapping; and the salt-location and checker descriptions (W1-08, W2-02, W2-05).
4. Replace both overlapping examples with tool-library or garden domain atoms (W2-09, W2-03 FORM's invented garden axiom).
5. Ask Will in one line whether separate macOS users or a uid-501 vault count as the withdrawn "guards", before Design B is presented as compliant.
6. Remove the ARCHITECTURE l.32 README line from every "needs Will's change" list. It was set aside at Q4 17:21 (l.291).
7. Add a standing grep, outside the closed system, run before any synthesis or packet. It checks the RULINGS 12:54 phrase set and the OS-mapping description set from SYSTEM-BOUNDARY l.357-358, 484, 506-509, 542, and reports file and line only. This is the W1-07 after-the-fact audit applied to the advisor's own folder.

## 5. Risks

- Content laundering: an A-proximate structural rule enters as "anti-gaming", and Will approves it without seeing that it carries part of A. This is the largest fidelity risk found.
- Tag drift: the synthesis inherits RULED tags on positions from the digests, and Will reads proposals as his own rulings.
- The grep covers wording, not meaning. A paraphrase or structural echo passes unflagged, as 1a shows. Human (Will) review remains the check.
- This file itself points to where the OS mapping is described (SYSTEM-BOUNDARY line numbers) and to the §10/A overlap. Every uid-502 process can read it. An EXPOSURE-DRAFT entry is owed.

## 6. Rulings touched

- RULINGS 12:54 (W7 operative for the first test; contained statement not placed in Meridian): bears directly on §10 (1a). Not reproduced.
- SYSTEM-BOUNDARY 02:47 4b (no word string): kept by all files. The paraphrase scope is OPEN and now has a structural case (§10).
- 22:48 item 4c (OS parts never in a repository or packet) and the "never name V's inputs" process rule: no outright breach. Two example overlaps (1b).
- 22:48 item 6 (form-of-A inference exposure): does not cover §10 unless Will reclassifies it.
- Q4 17:21 m134837 "No README line" (l.291): misreported as live in W1-08 and W2-02.
- Q5 (W7 as part 1, OPEN): §10 would pre-empt it in substance.
- WILL-WORDS entries 2, 3, 5, 6 (positions, not rulings) and entry 7 (invariants): the tags must follow entry 3.
- SCOPE-04 l.35 (encodings "seem correct") and l.52 (advisor note): attribution corrected.
- 02:47 items 8 (bridge not chosen) and 9 (HYPOTHESIS): W2-08 l.81 retag.
- 10-05 board (orients, no permission; thirteen-part shape): not withdrawn as a ruling.
- Withdrawn items (write guards, hooks-as-law, penless head, Pi worker, Letta, COORDINATION.md): not re-proposed. Uid-501 vault as a "guard" is OPEN.

## Not done

- A line-by-line check of every quotation in all 18 files. I checked the hits and the main Will quotes only.
- A full read of each file's body for PROPOSED-as-RULED in prose (I checked tagged findings and grep hits).
- Verification of external URLs and citations. That belongs to other red teams.
- The LEDGER tension numbering, and W1-01's 27-entry lineage against every source.
