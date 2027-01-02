# Review: draft of the first theory change from the physics hand-over (tracker #158)

Agent-written 2026-11-11 by starscream (independent reviewer, Opus 5.5 subagent) for the Claude Code session `e13cf057`. Owner of the work: alpha-trion. I did not do this work and edited none of it.

**What was reviewed.** Nothing is committed (branch `claude/session-e13cf057-20261111`, HEAD `ada0dae`). My standing rule is to review a committed version only; the lead's brief asks for a review pinned by content hash instead, and I have done that. This review holds only for the hashes listed at the end. Any change to those files needs a recheck of what changed.

## Verdict: hold

The Lean module is sound and builds clean, and I would pass it on its own. The change draft must not be shown to Will as written, for three reasons.

1. Its central claim about placement is false under the project's own claims register. A line placed after `[S30]` but before the section 6 heading is still bound to S30 ("Section 5 is accurate."), and the builder mints it as **approved**.
2. Form 2 quotes a sentence with the wrong date and unsettled provenance.
3. Both forms put a law of energy dynamics to him for a yes or no on approved text. His own condition was "if proven and validated", and the draft does not offer the option of leaving the sentence out of the approved text. It also misses the approved text's own statement that work/energy laws are open work.

All of this can be fixed without new research.

## Findings, ranked

### 1. Blocks showing it to him: the placement does not keep section 5's approval off the new line

**Evidence.** I made a scratch copy of the repository outside the checkout (no `.git`, no `.lake`), inserted Form 1 exactly as drafted at line 203 of the copy's `theory/CURRENT-POSITION.md`, and ran `claims_register.py check --statements --rebuild-out <scratch file>`. The results:

- Baseline on the unmodified tree: `FAIL: 62 differences (... 21 gone, ... 13 added, ... 28 refused)`.
- With Form 1 inserted: 63 differences, the extra one an added row. Its rebuilt record is `"id": "CL-214"`, `"status": "approved"`, `"approval": {"basis": "section approval", "key": "S30", "quote": "Section 5 is accurate.", ...}`, carrier line 203, section "5. Work, energy, and residual".

The reason is in `.github/scripts/claims_register.py`:

- `build()` gives every carrier block the approval of its section from `theory/claims-bindings.json` `section_approvals` (section 5 maps to S30, lines 752 to 758).
- A key-only line like `[S30]` only attaches its keys to the pending blocks above it (lines 318 to 324). It does not end the section.
- `[W-NNN]` matches no key pattern, so until a real W row exists the line's governing approval is S30. Once a row exists, `approvals.latest` would pick it, but S30 stays a candidate.

So the draft's sentence "so that approval does not appear to cover the new line" (CHANGE-DRAFT, "The proposed change") and RESULTS finding 1 ("so that the earlier approval does not seem to cover it") are false for the record's machinery. The same holds for any place in `CURRENT-POSITION.md`: every section has a section approval, so the approved text has no unapproved zone. This is exactly the "HOW it becomes authoritative" question in his bar.

The same file also shows a format point the draft does not state. The text already carries lines like `Will: "No cylinder. No need for it" [W-092]`, and those are rulings. Form 1 has the same shape, so a hedged statement ("i think, just broadly speaking", "something like") would read as a ruling.

**Correction.**
- Replace the placement claim with what actually happens: any line in section 5 is bound to S30 by the section binding, and a rebuild would mint it as approved under S30 until a W row governs it. Give the 62 to 63 result.
- Say that inserting it pending his word is impossible without that effect, so nothing may be inserted, even as a draft, before his word on the exact lines and a W row.
- Say that the quoted-line format is the one the text uses for rulings.

### 2. Blocks showing Form 2: the second sentence's date is wrong and its provenance is unsettled

**Evidence.** I searched every Claude transcript in this project for "rule about the surface, where the two fields meet". In session d4e1903d it first occurs at transcript line 1171. That is a queued user message (timestamp `2026-11-11T18:37:31Z`) which opens "fyi here is the continuation of the gemini thread:". The sentence sits inside the pasted text, directly after the Gemini reply "...or drafting something for your Claude session.". In that paste:

- The speakers are not labelled. That the line is his is inferred from the layout, though the lowercase style fits.
- Every later occurrence is an agent quoting it. It has no human-typed occurrence and no ledger row (`grep` on `decisions.jsonl` and `APPROVALS.jsonl`: 0).
- The uploaded 10 November Gemini transcript (generated 2026-11-10 23:16 CST) ends at turn 10, his "beautiful. exactly what i had in mind actually..." at 22:59 CST. It does not contain the sentence.

So the original turn falls somewhere between 22:59 CST on 10 November and the paste at 12:37 CST on 11 November. Its date is unknown, and the only source for "10 Nov" is the hand-over's `BRIEF.md` item W16. Form 2 nevertheless prints `Will, 2026-11-10:` as if it were fact, and puts that sentence before the energy sentence. The energy sentence was typed at 17:50 UTC on 11 November, before the paste. The order may still be right (his scare quotes around "rule" suggest he was referring back to it), but nothing shows it.

There is a further point. The "two fields meeting at the surface" picture he was answering is the other assistant's skeleton ("At each surface point two things meet: Phi_A(s,t) ... and I(s,t)", `BRIEF.md` section 3). Form 2 would bring that assistant's framing into the approved text through his echo of it.

**Correction.**
- Withdraw Form 2 from anything shown to him until the lead has recorded the sentence with its true provenance: "relayed by paste of his thread with Gemini on 2026-11-11; speaker inferred from layout; date of the original turn not known, after 22:59 CST 10 November".
- If Form 2 is kept as a record, change the attribution so it carries that provenance, not a bare date.
- State that "two fields" was the other assistant's framing, which his question at l1029 and the pasted line take up.
- Remove RESULTS question 2 (finding 8).

### 3. Blocks showing it to him: both forms put a law of energy dynamics to him for adoption, and a collision is missing

**Evidence.** His sentence says where energy goes at the surface and that what is absorbed changes the inside. That is a statement of energy dynamics. The approved text treats such laws as open:

- Line 269: "Open work includes empirical mappings, measurement and calibration, reconstruction of the aggregate expression, governing dynamics and work/energy laws, ..."
- Line 187: "The product does not specify the law that drives the change."
- Line 195: "This does not by itself select an energy unit, an aggregation rule, or a law that drives the change."
- Line 126: "The governing dynamics are a separate object: the law that drives that change."

Collision 3 quotes line 195 but deals only with its energy-unit clause. Lines 269, 187 and 126 are not mentioned anywhere.

Then the standing rule (`dec-20261111-law-of-dynamics-is-not-a-pick`): "No law of change is to be put to him as a choice." The draft offers exactly two forms, both of which insert the sentence into the approved text. Plainly: yes, the draft in effect puts a law of energy dynamics to him for a yes or no.

It is different in one respect. It is his own sentence, not an agent's pick among candidates, so it is not the "casual in passing" fault he named. It is not different in kind, though: a click would still settle a law by ruling.

His own stated route for the hand-over's findings is to validate them "and then make them part of the actual obelisk theory", and "this is a serious advancement of obelisk theory if proven and validated" (l1160). What the draft has proved is the agents' accounting, not the rule (finding 5). The format also turns his hedges into a ruling (finding 1).

**Correction.**
- Add the collision with lines 269, 187 and 126 in the draft's side-by-side form, without resolving it.
- Present "leave it out of the approved text for now" (kept as a recorded statement, the state it is already in) as one of the honest options, beside Forms 1 and 2, without recommending any of them.
- Say in one plain sentence that approving either form would make this the approved text's first law of energy dynamics, and that line 269 lists such laws as open.

### 4. Must fix: the plain-words picture says more than his sentence does

**Evidence.** In CHANGE-DRAFT, "The picture, before and after":

- "The room left over around the cone is untouched by the change, so any volume reading is unchanged by it." His sentence says nothing about the room left over. If the interior structure changes and the inside shapes what happens outside (his statement "the field it generates ... is very much determined by its innards"), expressions and the region drawn around them could change downstream. "Untouched" is the agents' reading, stated as fact. RESULTS finding 2 repeats it.
- "what goes in changes what lies beneath that patch". "Beneath that patch" is the encoding's one store per patch. He said "changes the interior structure".
- In collision 1, first reading: "line 15's last sentence is not engaged, because absorption does not vary the edges of the local domain (the surface stays where it is)". This takes "the edges of the local domain space" to be the cone's surface, which the text does not say. Line 71 places the state space's enclosing region around the cone and the expressions. The sentence weighs the collision in one reading's favour.

**Correction.**
- Say "his sentence says nothing about the room left over around the cone or any volume reading", not that they are unchanged.
- Drop "beneath that patch", or mark it as the encoding's.
- Rewrite the line 15 reading as a further condition ("and if the edges of the local domain are not changed by absorption"), not as a fact.

### 5. Must fix: the testable hypotheses are mostly theorems of the encoding, and one rests on the agents' own choice

**Evidence.**
- Hypotheses 1, 2 and 5 are `closed_never_gains` and `supplied_le_start_add`. Given the budgets and the surface line, a counterexample is mathematically impossible. An observed rise could only mean that the surface line fails, or that the metering is incomplete, and that metering would have to cover every place, both directions of the medium, and a store that no approved measure gives. The draft itself says they are "for now, a test of synthetic worlds and of any implementation of the rule". That makes them checks an implementation must pass, not hypotheses about anything. Hypothesis 5's "counts against" repeats hypothesis 1's.
- Hypothesis 3 restates `store_changes_by_taken`, which holds by definition (`storeRate := taken − own − lossStore`). It also adds a condition, "no flow inside from neighbouring patches", that the encoding does not have: the module has no exchange between patches at all.
- Hypothesis 4 is about "what the inside sends out". The draft itself flags the inside's own output as "the agents' choice", not his. It also has no theorem in `SurfaceBook` and comes from the hand-over's `j3-tensions`.

None of the five has an outcome that could count against his sentence on real records until there is a measure of energy and of interior structure. His bar ("whether there's a hypothesis and whether that's testable") is therefore not yet met, and the section should say so.

**Correction.**
- Retitle 1, 2, 3 and 5 as consistency checks of any implementation of the book.
- Drop hypothesis 4, or move it under the agents' encoding choices.
- State plainly that no test on real records follows yet, and why.

### 6. Should fix: what the Lean proves is accounting by construction, and two encoding choices are not flagged

**Evidence.** I rebuilt it myself (details under "What I ran"). The build is clean, the axiom report covers all 96 declarations, and the theorems say what the tables say. But:

- `book_balance` holds by construction. `lostIn` and `lostOut` are defined as exactly what the medium does not deliver, and the rates debit the cast from the place and the inside's output from the store. The identity is these definitions summed, plus the surface line.
- `closed_never_gains` does not assume its conclusion outright, but its hypotheses (`MediumBudget`, `FlowsNonneg`, `SurfaceLine`, together with the debit and credit definitions) jointly say that no part of the book creates energy. The remaining content is the derivative argument (`antitone_of_deriv_nonpos`).

CHANGE-DRAFT's phrase "internally consistent under its stated assumptions" is fair. RESULTS finding 4's "The accounting behind the rule is proved in Lean" is not: the conservation is put in by the agents' definitions, and his sentence supplies only the surface clause.

Unflagged encoding choices:
- One store per patch, with no exchange between patches inside the cone, which makes "changes the interior structure" local.
- No pass-through and no loss at the surface itself. This fits his "doesn't reflect, it absorbs", but it is a reading and should be marked as one.

Permissive points that do not affect the theorems:
- Shares are not required to be non-negative; `MediumBudget` bounds only their sums. A patch can therefore receive more than one place cast, or a negative amount, while the budget holds.
- `FlowsNonneg` constrains `back s + own s`, not `back` or `taken` separately, so `taken < 0` (the surface paying back out of the store) is allowed.

The prose ("share of place x's cast", "the medium delivers no more than was cast") reads as if shares lie between 0 and 1.

The adversarial check I tried: with `own s = −5` and `back s = 5`, the book stays balanced and the theorems hold. So the encoding is sound but wider than its prose.

**Correction.**
- In RESULTS and the support table, say "the accounting is consistent; its conservation is the agents' encoding, and his sentence is its surface clause".
- Flag the two choices (local store, no pass-through) beside the existing flag on the inside's output.
- Either add `0 ≤ inShare`, `0 ≤ outShare` and `0 ≤ back` to the stated assumptions, or say in the prose that they are not assumed and need not be.

### 7. Should fix: collisions that are missing or incomplete

**Evidence.**
- (a) Line 73: "The early account treats the reference surface as theoretical and approachable, rather than a completion that must actually occur." His sentence has energy reaching the cone and being absorbed. The draft lists the "approached but never reached" hypothesis only under "does not say". It belongs among the collisions: for both to stand, what arrives at the surface would have to be energy, not the expressions themselves reaching it.
- (b) His held statement on the third reading (`dec-20261110-l3-is-a-reading-hold`: "some reading of the relative positioning of charged expressionspace against the cone surface"). The surface is the very place his held reading looks, and line 126 ties the third reading to "the law that drives that change". The draft only says it does not speak about the third reading. It should state that the rule and the held reading meet at the surface, and that nothing in the rule may be read as settling what the third reading measures.
- (c) Activation. In his picture, places cast energy at the cone ("each pixel or node on the lattice grid is itself a cone casting energy onto the cone surface", `BRIEF.md` W6). That is easily read as actors engaging with A. W-082/W-083 say effort and resources are not activation by themselves, and W-055 keeps activation given from outside. The draft says no quantity is read as activation; it should add that what arrives at the surface must not be read as how strongly A figures in an actor's engagement.
- (d) R-16's side 2 also cites the Gemini turn 7 ("don't move but they update with new content") and `StaleFactspace`. The draft omits both. Minor.
- (e) Collision 4 cites `ConeField.kernelGen` without saying that the same module's pairing instance rests on the angle test, which W-091 struck (`ConeField.lean` line 47). `kernelGen` itself does not rest on it, so this is a note.
- (f) Context for his hedge. In the same pasted thread, his W17 (no ledger row) closes "i really do not know how and do not want to make leaps that are quacky", about absorbed work changing the supporting structure. The draft calls W17 "not needed". It is not needed for the lines, but it is his own caution on the same point and belongs beside row 1, marked as without a ledger row and relayed by paste.

None of these collides with W-090/W-093 ("a cell is a fixed place") or W-092 (no cylinder). The module has no geometry, no motion and no cylinder.

**Correction.** Add (a) to (c) as collisions in the side-by-side form. Add (d) and (e) to collisions 1 and 4. Add (f) to the table of his words.

### 8. Should fix: the questions listed for him

**Evidence.** RESULTS, "Questions that arise for him":
- Question 2 assumes one of the two forms goes into the text, offers no "neither", and rests on the sentence in finding 2. Drop it.
- Question 4 ("Does your rule say anything about the inside sending energy back out ...?") is partly answered already: "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics." and "the field it generates (as in physics) is very much determined by its innards" (both ledger rows exist), and W6's "getting some reflected projection back". Asking again risks making him repeat himself. It should cite those words and ask only what they leave open.
- Question 1 is a closed question about meaning, close to "did you mean". It is acceptable but should be put open-endedly.
- Question 3 is plain and not answered by his clarification, which is itself the sentence in question.

None of them uses a label he did not coin.

### 9. Note: the claims register result, now run

The brief asked for a baseline and reasoning. I ran it on a scratch copy outside the repository; I did not run `build` and edited no theory file.

- Baseline: 62 differences.
- With Form 1: 63, the one addition being the S30-approved row in finding 1. Moving lines 203 onward down by 2 adds no difference to `check --statements`, because rows are matched by statement text, not by line.
- The register's stored carrier line numbers go stale for 32 carrier entries at CURRENT-POSITION line 203 or later. Plain `check` already fails at baseline ("theory/CLAIMS.jsonl is stale"), so the result does not change.
- Records that cite line numbers after 201 (line 259, for example) would cite stale numbers, as the draft says.

The draft's "not run" can be replaced with this.

### 10. Note: scope

`git status --short` shows this work's files as the run folder and the two new Lean files. Every other modified or untracked path belongs to the earlier work, tracker #144 to #149, by the brief. Their modification times (local 15:54 to 16:05) are all within 6 minutes of this brief's (16:00 local), so timestamps cannot tell the two apart. `research/history/decisions.jsonl` and `STATUS.md` were last written at 16:04 to 16:05 local, after the brief was written. That fits the lead's own bookkeeping, and the owner reports no ledger write, but I cannot attribute those edits from the file system alone. `theory/CURRENT-POSITION.md` is unmodified against HEAD, with sha256 matching the draft's.

## What holds up

- **Quotes.** Every quotation the draft says is checked matches its source. I re-read `tests/quote_check.py`, which checks quotes as substrings, and separately confirmed that the l1133 ledger quote is his whole message, typed at 17:50:25Z on 11 November with origin `human`. The proposed Form 1 line is exactly `Will, 2026-11-11: "<that message>" [W-NNN]`, with no other added word.
- **Hand-over hashes.** All 81 pinned hashes verify (`shasum -a 256 -c input/SHA256SUMS`, no failures).
- **Labels.** "L3" is dropped and nothing in the module is named activation, L3 or density.
- **Corrections to the hand-over.** The six corrections are accurate where I checked them: the two-way budget, the non-negativity hypothesis, the weaker bounding condition, and the exact witness.
- **The witness.** `surface_line_alone_bounds_nothing` is genuine and every stated side condition is proved for it:
  - place rate `−v + (99/100)(3/2)v = (97/200)v`; store rate `(1/100)(3/2)v = (3/200)v`, which matches the derivative of `(3/97)e^{97t/200}`;
  - the outward budget holds and the inward one fails;
  - the total exceeds every bound.

## What I ran

- From `theory/proofs/lean` with elan on the PATH (`OBELISK_FETCH_CACHE` not set, `lake exe cache get` not run):
  - `lake build Obelisk.SurfaceBook`: `Build completed successfully (8924 jobs).` Cached.
  - A fresh elaboration of `Obelisk/SurfaceBook.lean` with `lake env lean`, which writes nothing: no output, so no errors and no warnings.
  - `lake env lean check/SurfaceBookAxioms.lean`: 96 reports. 90 name `propext`, `Classical.choice`, `Quot.sound` and 6 name `propext` only, as BUILD-RECEIPT says. No report names anything else, and none names `sorryAx`. My log's "depends on" lines are identical to `tests/ax_SurfaceBook.log`.
- I re-ran `tests/env_scan.lean`: identical output (96 declarations, none private). The `#print axioms` list in `check/SurfaceBookAxioms.lean` equals the scanned list exactly.
- A source grep found no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe` or `opaque` in either file.
- Sanity check: a scratch copy with `ring` replaced by `sorry` does report `declaration uses 'sorry'`, so a clean run is meaningful.
- The claims register runs in finding 9, and the transcript search in finding 2.

## What I did not check

- The hand-over's scripts and simulations (not re-run; the draft relies on no number of theirs).
- The sources it cites (not opened).
- Its packages beyond what the draft cites.
- The whole Gemini paste, beyond the context around the sentence.
- Whether the typed message l1133 was a reply button: the ledger's script does not distinguish, and the text is not a button label in any visible question.
- The tracker itself (the lead's to read and write).
- I did not run `build` for the claims register, and I did not run the repository's `make check`.

## Files reviewed (sha256; nothing committed, HEAD `ada0dae`)

```text
84c2f8d22d1c6736c5d8e64696f0a11d0fa207fe0492b702610c49bfb582f52c  theory/proofs/lean/Obelisk/SurfaceBook.lean
dddd06322d1f55acad62411b04653c37ba4377b3cc3468d398fb41fd3d040c7c  theory/proofs/lean/check/SurfaceBookAxioms.lean
01b9114af075b0ac7034770d9c6f1bdbc318e7f18a000fe1f4f0c2249d607a72  records/runs/20261111-surface-rule-change/brief.md
b044a976e12093bdd1187ed2a21f0470ffe7d2fa1b4ae2396b0042a356e532ce  records/runs/20261111-surface-rule-change/CHANGE-DRAFT.md
0accbc4c572658c3bf9af9962402f376c232447b3a802910138606d48fe2ea6b  records/runs/20261111-surface-rule-change/RESULTS.md
433dfb642cdd43d5b124d2f36d7ad57316713f8db9428c1d37060b3d8c13ed1e  records/runs/20261111-surface-rule-change/BUILD-RECEIPT.md
5eecb93aee16bafba7d1d8bb158d7baa254ac66aeec96685bd72972602523a1d  records/runs/20261111-surface-rule-change/tests/ax_SurfaceBook.log
de791166fc0414dd04e5324403cca98744b10e75122b8082e00052b952442e87  records/runs/20261111-surface-rule-change/tests/build_SurfaceBook.log
027122dfe647eda1c15106a5930d5ee03a2ca67abf94edbf1ea70f5a39256e47  records/runs/20261111-surface-rule-change/tests/env_scan.lean
53a513f21c67e78088658f11ede4c55dc84f19524fa410656136c74ef3c20ac2  records/runs/20261111-surface-rule-change/tests/env_scan.out
89174833234d87fbfa756caf7a5b18c55d9d0f82806c693e371da8a28c98b9b4  records/runs/20261111-surface-rule-change/tests/quote_check.py
e20ea7c8ad3ec10cf9d83b4a8a18d31a3a49791815ff08359f9e7457f976c550  records/runs/20261111-surface-rule-change/tests/quote_check.out
19d9111ed4bfefb6cf71bef9423f86e4eb2ce01cc60eb3ca216dc05486e776fe  records/runs/20261111-surface-rule-change/input/SHA256SUMS
b3eef1ff797f6befa942369a56d3e5d34f1e6bff235da72d4d2746ac3dcf6049  records/runs/20261111-surface-rule-change/input/HANDOVER-FULL-MANIFEST.sha256
aae59013c6455ac163d2957675ddc2e5bfa570ddecf46214b0c5e310aebd2cba  theory/CURRENT-POSITION.md
e29c9fbf9b97e9279174ac0fa0b6b12f97482c9db744c9991a9d0f8f09030cf8  research/history/decisions.jsonl
d123ad2dadb93c958448c15ae4538f3684e60d4703996b1b4d8d5e8078571b8c  theory/APPROVALS.jsonl
a8ec53fdf3d8ba1e1ab5d462a2b4960152f2689fd7badba7983b379a2bb5b1dc  records/runs/20261110-reconciliation/REGISTER.md
```

REVIEW: hold: the placement after [S30] still binds the line to S30 in the claims register (a rebuild mints it approved, CL-214); Form 2's sentence has an unsupported date and paste-only provenance; both forms put a law of energy dynamics to him for adoption without the "leave it out of the approved text" option and miss the collision with line 269. The Lean module itself passes.

## Recheck, 2026-11-11 (starscream; tracker #158)

**Verdict: pass with changes (4 findings, none blocking).** The hold is lifted. No line of the approved text is offered any more, the register's effect on any insertion is stated, Form 2 is gone with its provenance stated correctly, and the Lean change is comment-only. What remains is wording: one status the record gives itself without his word, two places that point toward a route to adoption, one paraphrase presented as settled text, and one question that leaves out words of his that bear on it.

**Rechecked, nothing else** (sha256; still uncommitted, HEAD `ada0dae`):

```text
033efa1f3c1fefa3ecf5dfdd9ea110afba9a9542cae46f7efe4d7a8c9302050d  records/runs/20261111-surface-rule-change/SURFACE-RULE-RECORD.md
4d34eaf56de14de64496034b1076a82313720243d09205ff6d0334e1d4c1948a  records/runs/20261111-surface-rule-change/RESULTS.md
46be32ac9e66158d2533b4e583b0f2c196d012263cd4c69c85b2bb19ac8b6a6e  records/runs/20261111-surface-rule-change/BUILD-RECEIPT.md
b182f1a09b2baf7288a8f503d561476651942cea7298667d2de5568629863ba1  records/runs/20261111-surface-rule-change/CHANGE-DRAFT.md (pointer)
900d4101d767cb013e258345100b89c71a6f79d13bc20122a197f11dfe39c4fc  theory/proofs/lean/Obelisk/SurfaceBook.lean
dddd06322d1f55acad62411b04653c37ba4377b3cc3468d398fb41fd3d040c7c  theory/proofs/lean/check/SurfaceBookAxioms.lean (unchanged)
```

**The Lean change.**
- To get the old file back, I rebuilt it from the text of my first read of it, kept in my session transcript. The rebuilt text hashes to `84c2f8d2...`, the reviewed version.
- `diff` against the current file shows only 18 lines added between lines 71 and 72, inside the module's opening `/-! ... -/` doc comment. Not one declaration changed.
- `lake build Obelisk.SurfaceBook` succeeds. A fresh `lake env lean` of the file prints nothing.
- The axiom report output is byte-identical to my first run, and the re-run environment scan is identical to `tests/env_scan.out` (96 declarations).
- `tests/quote_check.py` re-run: 0 failures. It now also checks lines 269, 187, 126 and 73, the l1160 excerpt, the inclusion-bar row and "those cells don't move but they update with new content". I confirmed each of these separately against the ledger.

### The ten findings

1. **Closed.** No line is offered. Finding 2 of the record states that the register binds every section to its approval, gives the S30 result, and states the ruling-format point. The old line is in an appendix marked "Not proposed", with my measured consequences.
2. **Closed.** Form 2 is removed. Its provenance is now stated as I found it: a paste sent 2026-11-11, speakers unlabelled, not in the 10 November transcript, date of the original turn unknown, and the "two fields" picture the other assistant's. Row 3 of his words also marks "two fields meeting at the surface" as the other assistant's picture.
3. **Partly closed.** The collision with lines 269, 187, 126 and 195 is added, quoted exactly and laid side by side. "Leave it out of the approved text" is now the default, and the law-of-dynamics point is stated. Open: new findings R1 and R2.
4. **Closed.** The picture now says only what his sentence says ("It says nothing about where inside that change happens, ... the room left over around the cone or any volume reading"). The line 15 reading is now a further condition, and the text notes that it does not say what the edges are.
5. **Closed.** "Nothing is testable on real records yet" is stated plainly, and the record says his inclusion bar is not yet met. The three remaining items are retitled as checks an implementation must pass, described as such, and the right ones were dropped or moved. "What a real test would need" lists only what would have to be observable and what would count against the sentence. It names no instrument, data, procedure or law, so it designs no experiment and chooses no law.
6. **Closed.** "Conservative by construction" is stated in the record, in RESULTS and in the module header. All five encoding choices are listed, including the shares not being constrained and `taken` possibly being negative.
7. **Closed, except a small residue (R3).**
   - Line 73 is quoted exactly, and the condition for both texts to stand is left unresolved.
   - The held third-reading statement is named as held, "stays untouched", and "nothing ... may be read as settling what the third reading measures". No meaning is proposed. Its "points at the cone's surface" restates the ledger row's own recorded wording ("relative positioning of charged expressionspace against the cone surface"), which is acceptable. It would be cleaner to say it is the ledger's wording, since that row holds no quotation from him.
   - R-16's other evidence, the `ConeField` angle-test note and W17 are all added.
8. **Closed, except R4.** The adoption question and the feedback question are dropped, with reasons. The remaining two are plain, use no label he did not coin, recommend nothing and are not "did you mean" questions.
9. **Closed.** My numbers are used and attributed to me. The record does not present them as re-run.
10. **Closed.** Since the first review this work changed only its run folder and the comment in `SurfaceBook.lean`. The lead's registration edits are the lead's (see the end of this section).

### New findings

- **R1. Must fix (one wording).** The record and RESULTS give the sentence a status without his word: record line 10, "carried as his recorded statement ... and as an open hypothesis until tests of it exist"; RESULTS finding 1, the same; record collision 2, "stay outside the approved text as a hypothesis (the default above)". "Open hypothesis" is a standing in the theory. The record's own Tests section says his bar for a hypothesis ("whether there's a hypothesis and whether that's testable") is not yet met. **Correction:** say only that it is his recorded statement (ledger row l1133), followed by what agents have and have not established. Drop "open hypothesis" and "as a hypothesis".
- **R2. Should fix.** Two places point toward a route to adoption. Collision 2 says "the sentence would have to enter as that open work's first result, by his word after the work, or stay outside", and the appendix opens "If, after the open work, he ruled the sentence into the text". Neither recommends adoption, but both lay out the path by which it would happen. **Correction:** in collision 2, state only the condition ("for both to stand, the sentence cannot be approved text while line 269 lists work/energy laws as open, unless line 269 changes"). In the appendix, open with "If he ever rules it into the text" and drop "after the open work".
- **R3. Should fix.** Collision 6's left column is headed "settled meaning (W-082, W-083; W-055 ...)" but is an agent paraphrase. "effort, resources and the like are not activation by themselves" comes from the working agreement's summary, not from W-082's verbatim text. **Correction:** either quote W-082 and W-055 exactly, or label the column "agent summary of W-082, W-083, W-055".
- **R4. Should fix.** RESULTS question 1 ("What, in your sentence, is the interior structure that absorbed work changes?") leaves out recorded words of his that bear on it. From the ledger row `dec-20261108-09-gemini-thread-his-statements`: "the inside is the space of order"; "definitely cell memory" (his answer to "where actually are new facts contained? ... those cells don't move but they update with new content?"). **Correction:** cite those words beside the question and ask only what they leave open. Do not rephrase them into a candidate meaning.

### The lead's registration edits (outside this recheck; looked at only for faults)

I found no fault in them:
- `check_proofs.py` lists `Obelisk/SurfaceBook.lean` in both `AXIOM_REPORT_MODULES` and `OUT_OF_ROOT_MODULES`, making 31 out-of-root modules, the count the notes in `LEAN.md` and `CLAIM-MAP.md` give.
- The `claim-map.json` inventory gives the module `{"structure": 2, "def": 16, "theorem": 17}`, which matches my own count of the source.
- Its ruling text says no ruling of Will's adopts the module.
- `reproduce.sh` builds the module and runs its axiom report.
- `python3 .github/scripts/check_proofs.py` ended `PASS` when I ran it. That holds only for that moment: the lead's edits may still be in progress, and this checker does not compile Lean.

**Not rechecked:** anything unchanged since the first review; the hand-over; transcripts beyond the context of the quoted ledger rows.

REVIEW: pass with changes (4 findings) — R1 drop the "open hypothesis" status (his recorded statement only); R2 drop the route-to-adoption wording in collision 2 and the appendix; R3 label the activation column as a paraphrase or quote it exactly; R4 cite "the inside is the space of order" and "definitely cell memory" beside question 1.

## Recheck of R1 to R4, 2026-11-13 (starscream; tracker #211, tracker #158)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; I wrote none of the fixes. Reviewed at commit `7c7d7fef` (the run folder is unchanged there since `e9daa0ef`). tracker #211. STATUS line 75 says these "last four wording changes were applied and not rechecked".

**Verdict: all four closed; nothing open.**
- **R1: closed.** Neither `SURFACE-RULE-RECORD.md` nor `RESULTS.md` contains "open hypothesis" or "as a hypothesis". Record item 4 says "It is his recorded statement (the ledger row it already has); what agents have and have not established about it is in this record."
- **R2: closed.** Collision 2 (record lines 45 to 53) states only the condition: "Both could stand only while the sentence is not approved text, or if a law of energy dynamics in the approved text were no longer open work". The appendix (line 133 on) opens "It is not being put to him" and lays out no route.
- **R3: closed.** The activation row quotes W-082 and W-055 exactly. I checked both strings as substrings of their `verbatim` fields in `theory/APPROVALS.jsonl`.
- **R4: closed, by the other route.** RESULTS line 62 drops the question and cites his words beside it, "whereas the inside is the space of order?" and "definitely cell memory.", from ledger `dec-20261108-09-gemini-thread-his-statements`. Both are verbatim substrings of `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`. It says what they leave open, a law of dynamics, which is not to be asked. That meets the finding.

**Bookkeeping, not a finding.** This recheck makes STATUS line 75's "the last four wording changes were applied and not rechecked" stale.

**What I did not check.** The Lean (no change since my first recheck; `SurfaceBook` is in the committed `reproduce.log`). Sections of the record no finding touched.

```
71086ba5336daeebc860527bba4f89253e912c5ba066d67fd01f6d16b62c59ce  records/runs/20261111-surface-rule-change/SURFACE-RULE-RECORD.md
4809e69f18c7e9742213f367a5094e5e10367ce8dd5ec2a8e49ea259bc628270  records/runs/20261111-surface-rule-change/RESULTS.md
```

RECHECK: 0 open
