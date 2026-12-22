# Portfolio stress-test: content claims (tracker #109)

```text
tracker:   #109 (owner: head; reviewer: starscream). Brief: brief.md beside this file (head commit 70cfde5).
scope:     content only: claims, numbers, caveats, attributions, Lean statements and excerpts. Controls, layout,
           privacy and deployment are the head's (controls-privacy.md).
reviewed:  the arkenOS portfolio under /Users/agent/Documents/obelisk/obelisk-repo/.arkenos/artifacts/
           (obelisk-portfolio/ with 10 files, obelisk-portfolio-portable.html, obelisk-portfolio.zip).
sources:   commit e03099a9459e64b903823caa6eaff831fd954474, read via `git archive e03099a` into a scratch folder.
verdict:   pass with changes (14 findings: 0 critical, 1 high, 4 medium, 9 low)
```

**Version reviewed (recorded exception).** These files are untracked: `.arkenos/` is git-ignored. As a recorded exception to "review a committed version", the head accepted in writing that the version under review is the one pinned by SHA-256 in `PINNED-VERSION.sha256`, committed at 70cfde5. I checked all 12 hashes with `shasum -a 256 -c PINNED-VERSION.sha256` before I started and again after I finished. All 12 were OK both times, so there was no mismatch and the files did not change during the review.

The ZIP's 10 members are byte-identical to the folder's files. The portable HTML has the same visible text as `index.html`, and its embedded data equals `data.json`. `data.js` equals `data.json`. So the findings below apply equally to all three editions.

**Source pins.** All nine SHA-256 values listed in `data.json` `sources[]` match the blobs at e03099a.

## Findings

### High

**H1. The résumé line credits Will with the technical execution, and its caveat does not travel with it.**
- *Location:* `README.md` line 20 (the résumé wording) and `index.html` line 21 (masthead "Independent research").
- *Claim:* "Obelisk — independent research into geometric representations of systems and change, combining computational geometry, controlled synthetic experiments and conditional formalization in Lean."
- *Evidence:*
  - The Lean, the package code, the protocols and the run reports were produced by AI agents. `CLAUDE.md` at e03099a, "The team": `alpha-trion` owns "derivations, proof structure, Lean" and `ratchet` owns "`package/`, … simulations".
  - Both run records name their owners. `records/runs/20261025-ident-test-v4/RESULTS.md` line 4 has "owner: ratchet", and `records/runs/20261029-rival-dynamics/RESULTS.md` line 4 has "owner ratchet, reviewer starscream".
  - The interior result the formal tab shows was adopted "in the Claude research session on October 12" (`theory/CURRENT-POSITION.md` line 77).
  - The modules under it were "imported from canonicle on 2026-10-20" (`theory/changes/TC-030-oldest-proofs-into-the-cell-era.md` line 16).
  - Will's recorded role is direction and rulings (`theory/APPROVALS.jsonl`).
  - README line 22 ("This describes the programme, not sole authorship …") is a note to Will. It does not appear on a résumé.
- *Fix:* Replace line 20 with: "Obelisk (2026–): self-directed research programme on a geometric representation of systems and change. I set the questions and ruled on every claim; AI agents (Claude Code) under my direction built the geometry code, ran controlled synthetic experiments and wrote machine-checked Lean proofs. Interactive research portfolio available."
- *Masthead:* Keep "Independent research" only if Will confirms it means "not commissioned by an institution". Otherwise use "Self-directed research".

### Medium

**M1. The contribution note calls the AI's part "assisted", which understates who produced the work.**
- *Location:* `index.html` lines 82–83; `evidence-notes.txt` line 130.
- *Claim:* "Research programme led by Will, with AI-assisted analysis, implementation and independent agent review." The footer reads "AI-assisted research and implementation".
- *Evidence:* The same as H1. The code, proofs, experiment protocols and run reports were written by AI agents, not by Will with AI help. The pre-repository interior proofs came from the canonicle import and the October 12 Claude session.
- *Fix:* "Research programme directed by Will. The code, Lean proofs, experiment protocols and run reports were produced by AI agents (Claude Code; earlier, the arkenOS lab) under his direction, and reviewed by a separate AI reviewer agent. Will set the questions and rules on every claim."

**M2. "Independent reviewer" reads as external peer review.**
- *Location:* `index.html` line 61 ("Its independent reviewer reaggregated 616 report cells"), line 64 ("The independent reviewer reproduced all 1,008 primary scoring cells"), line 71 ("followed by independent review"); `data.json` lines 125 and 139; `evidence-notes.txt` lines 22 and 28.
- *Evidence:* Both reviews were done by `starscream`, a Claude agent inside the same project (`records/runs/20261025-ident-test-v4/review.md` line 5; `records/runs/20261029-rival-dynamics/review.md` line 584). None of the work has external or human peer review.
- *Fix:* Replace each "independent reviewer" or "independent review" with "a separate AI reviewer agent (not external peer review)". Say it once in full and use "the reviewer agent" after that.

**M3. The real-text paragraph mislabels the line's status and leaves out its negative verdict.**
- *Location:* `index.html` line 78 ("A retained lesson from real-text work").
- *Claim:* "That line was put on hold, rather than treating reader outputs as empirical validation."
- *Evidence:*
  - The line was closed, not held: `records/runs/20261029-real-text-close/LESSON.md` line 57, "**The line is closed** (W-049)".
  - W-058 "Hold" (`theory/APPROVALS.jsonl` line 95) concerns a different, not-yet-scoped step: "real text in a domain with a computable mapping".
  - The line did produce a verdict: "AGAINST at the bar, by the thinnest margin the rule allows" (13 of 19 moved steps went the other way; LESSON.md line 26). The lesson routes that verdict to the instrument and the mapping, "not evidence against the theory and not evidence for it" (line 58).
  - The page's wording suggests the outputs might have looked supportive. That sits badly with its own line 39: "A negative or incomplete result is kept as such."
- *Fix:* "A real-text check on the historical ratification debate (one language-model reader) gave a verdict against the expected direction of motion: 13 of 19 clear moves went the other way, the thinnest margin the frozen rule counts. The record attributes this to the instrument and the mapping (too coarse, not repeatable, not qualified), not to the theory. That line was closed, and any further real-text step waits on Will."

**M4. The identification study's caveats are incomplete: it needs the right speed law as well as known timing.**
- *Location:* `index.html` line 60 ("What this establishes"); `data.json` line 49.
- *Claim:* "More observations and known timing can help; the claim does not transfer automatically to a real system or a different motion rule."
- *Evidence:* `records/runs/20261025-ident-test-v4/RESULTS.md`:
  - Line 168: "With the wrong speed law the timed rule fails badly: 24.8% even with no blur at all. The timed separation rests on our declared speed law."
  - Line 167: route-only error is "about 10 times larger at 0.01" (19.7% against 1.9%).
  - Line 30: the rule is "a plug-in approximation and so an upper estimate".
  - Line 31: it is "not evidence … about which drawing is right".
  - "Can help" understates a tenfold gap and omits the speed-law dependence entirely.
- *Fix:* "What this establishes: under one declared synthetic motion rule, timing is what makes the drawings distinguishable. At a hundredth of the cone's height, one timed window errs 1.9% and the route alone 19.7%. Timing helps only with the right speed law: with the wrong one the error is 24.8% even with no blur. These are upper estimates from a simple decision rule, and they say nothing about real systems or about which drawing is right."

### Low

**L1. The source line range for `Cells.iotaE_mem` is off by one.**
- *Location:* `data.json` line 96; `evidence-notes.txt` line 61.
- *Claim:* "lines 150–151".
- *Evidence:* At e03099a, `theory/proofs/lean/Obelisk/Cells.lean` line 150 is the doc comment, line 151 the statement and line 152 the proof term `Interior.iotaE_mem _`. The excerpt shows line 152.
- *Fix:* "lines 150–152".

**L2. The Lean excerpts are faithful in tokens but reformatted, and the changes are not marked.**
- *Location:* `data.json` lines 75, 85 and 95 (`proof-code`, `index.html` line 70).
- *Evidence:* All three excerpts have the same tokens as `Cells.lean` lines 156–157, 182–183 and 151–152. However:
  - the statements are re-wrapped across lines;
  - a `-- Context: C : Cells Label M; s : M` line was added that is not in the source (and `s` is in fact an explicit binder, not context);
  - the doc comments within the cited ranges are omitted.
  - Only the omitted proof of `irv_eq_zero_iff` is marked.
- *Fix:* Use the caption "Excerpt, re-wrapped; the first comment line is added for context and is not in the source; doc comments omitted; omitted proofs marked". In the Context line, drop "; s : M".

**L3. The page never states the interval's confidence level.**
- *Location:* `index.html` line 64; `data.json` line 55.
- *Claim:* "[0.143, 0.230]".
- *Evidence:* `records/runs/20261029-rival-dynamics/PROTOCOL.md` line 202 defines the interval as a cluster bootstrap with 2,000 resamples and bounds [v₄₉, v₁₉₅₀], i.e. a 95% percentile interval. The value is right: I recomputed `report.json` null/n2 R1 sector–sweep at σ 0.01 as E 0.1867, interval [0.1433, 0.2300].
- *Fix:* "a 95% cluster-bootstrap interval of [0.143, 0.230]".

**L4. The rendered table drops the source's precision.**
- *Location:* `index.html` line 61 (`ident-rows`, rendered by `portfolio.js` lines 169–170 via `String(value)`); also `error-value`.
- *Evidence:* The source writes 48.0%, 46.0%, 60.0% and 0.000% (`RESULTS.md` lines 20–25). JavaScript renders the numbers 48.0, 46.0 and 60.0 as "48", "46" and "60", and renders "0", which reads as an exact zero rather than "none observed".
- *Fix:* Store the cells as source strings ("0.000", "48.0", …) or format each to the source's decimals.

**L5. Adversarial case: some recorded claims are hard-coded, not driven by the data.**
- *Location:* `portfolio.js` lines 96–98 (uncertainty note) and 112 ("Chance error · 66.7%"); the static "0.01 1.9%" in `index.html` line 60.
- *Test:* I traced what happens if `data.json` changes (for example the arkenOS bridge re-renders on a watched edit, `portfolio.js` line 182). The note still asserts "275 errors in 14,400 … 1.9%" whenever index 2 is selected, whatever value the data now holds there. A bad data file would pass with a stale caption beside it.
- *Fix:* Read the note and the chance label from `data.identification.uncertainty` and `chanceErrorPercent`. Or drop the bridge for the public edition.

**L6. The theory's approval status is not stated.**
- *Location:* `index.html` line 43 ("Defined framework · Open construction choices"); `data.json` line 101 ("Current theory").
- *Evidence:*
  - `theory/CURRENT-POSITION.md` line 3: "**Approved sections and adopted interior result. Not ratified as a whole.**"
  - W-069 (`theory/APPROVALS.jsonl` line 107) approved the present edition as "organizational cleanup" only.
  - The page reads as settled definitions.
- *Fix:* Under the Theory heading, add: "Working position: sections approved by the author, not ratified as a whole; the drawing rule, activation measurement and dynamics are open."

**L7. The research question presupposes motion toward the reference, which the theory does not claim.**
- *Location:* `index.html` line 34.
- *Claim:* "What does it mean for a system to move toward a reference?"
- *Evidence:*
  - The theory "does not establish that every trajectory approaches" the surface (`CURRENT-POSITION.md` line 71).
  - It does not say how cells move (line 275, W-050).
  - What it defines is signed change in the extra room around the cone (line 126).
  - No source states this as the research question.
- *Fix:* "How can a system's change be measured relative to a fixed reference, and what does the measurement assume?"

**L8. In the Experiments tab, "declared synthetic motion rule" is jargon and does not say whose rule it is.**
- *Location:* `index.html` line 58.
- *Evidence:*
  - W-030 adopts the law "ONLY as a declared synthetic law for driving test worlds … labelled ours and is not a claim about real systems" (`APPROVALS.jsonl` line 65).
  - W-050: it is "not a claim of the theory" (line 85).
  - The Open-questions tab (line 77) says this. Study 1, where a reader meets the rule, does not.
- *Fix:* "A lone cell follows a motion rule the project made up for test worlds (each cell moves so its drawn region shrinks fastest). The rule is not part of the theory and is not claimed for real systems."

**L9. The bundled MIT notice names an account, while the page credits "Will".**
- *Location:* `MIT.txt` line 3: "Copyright (c) 2026 canonicledaddy and contributors".
- *Evidence:* The file is byte-identical to `LICENSES/MIT.txt` at e03099a. It is faithful to the source, but the public page then carries an account handle that the credit line does not explain.
- *Fix:* Referred to the head's privacy check. Either confirm the handle is meant to appear publicly, or have Will decide the copyright line. Do not edit the repository's license without his word.

## Checked and found correct

- **Identification table:** all 24 values, chance 66.7%, 1,956 jobs and COMPLETE match `20261025-ident-test-v4/RESULTS.md` lines 14–27. Also correct:
  - 275 of 14,400 = 1.91%, with the 99% interval 1.63–2.22% (line 45);
  - "616 report cells" and "did not rebuild the sector grid or rerun" (`review.md` lines 5 and 64–65);
  - "five windows are consecutive";
  - v5 (`20261027-ident-test-v5/RESULTS.md`) is bit-identical to v4, so nothing supersedes the table.
- **Rival dynamics,** recomputed from `report.json` at e03099a:
  - null/n2 R1 sector–sweep has B = 0.320 at σ 0 ("32%") and E = 0.1867 [0.1433, 0.2300] at σ 0.01;
  - 158 primary cells are INCOMPLETE;
  - one dropped start (k020, CPU limit);
  - the 15 unresolved-window cells;
  - the outcome is INCOMPLETE;
  - the tenth-precision reading headline rests on the 0.999 height ceiling under the reversed rule (`RESULTS.md` lines 335, 366–376);
  - 1,008 cells were reproduced (`review.md` line 469);
  - the selected cell's verdict does not change under imputation (line 480).
- **Lean:**
  - The three statements (`Cells.irv_eq_zero_iff`, `share_single_le_half`, `iotaE_mem`) match `Cells.lean` at e03099a token for token. They carry no extra hypotheses; their only assumptions are the `Cells` structure's fields (`outside`, `height_lt_one`).
  - None of the three is among the 18 TC-030 fixed-ray results or W-073's nine, and the page does not call them adopted.
  - I rebuilt the project in the head worktree, whose `theory/proofs/lean` is identical to e03099a (`git diff e03099a HEAD -- theory/proofs/lean` is empty). `lake build` reported "Build completed successfully (8951 jobs)".
  - `lake env lean check/CellsAxioms.lean`: all 92 reports name only `propext`, `Classical.choice` and `Quot.sound`.
  - `Obelisk.lean` imports 26 modules.
  - The page's account of the handover is faithful (`20261029-organization/HANDOVER.md` section 3): the recorded build; the fixed-ray restatements; the unresolved agents-docstring and checksum-pin issues.
- **Slider geometry:**
  - r = 1 − h + d and distance √(r² + (1 − h)²) agree with `package/src/obelisk/cells.py` lines 23–25 and `departure()`. I recomputed four points: (0.45, 0.30) → 1.012, (0.1, 0) → 1.273, (0.9, 0.8) → 0.906 and (0.5, 0.25) → 0.901.
  - The SVG cone is 45° (apex (220, 35), half-base 220).
  - The sliders stay inside the cell domain (h 0.1–0.9).
- **Theory statements:** these match `CURRENT-POSITION.md` lines 13, 23–27, 39–61, 67, 69, 81–89, 102, 120 and 269–279:
  - unit cone and 45° sides; cells outside or on the cone, height below 1; identity by label; three axes;
  - interior pairing and "not a reading, not compatibility";
  - activation supplied from outside (W-055, W-077: no method approved);
  - no dynamics, work/energy or target-update law;
  - tent, sector and sweep built and the fin unbuilt;
  - the tent a working default, not selected (W-031, W-051 "Favored only");
  - containment open (W-029).
- **Adoption:** nothing on the page presents an unadopted, proposed or favoured result as adopted. The real-text step is not presented as active. No ML gain or empirical validation is claimed.
- **Private sources:** none of Will's words are quoted. Nothing from `theory/sources/`, `records/WILLS-WORDS.md`, transcripts or the vault appears. Hermes is not named.

## What I did not check

- Controls, layout, mobile widths, privacy of paths and hashes, and deployment (the head's half).
- Whether "Independent research" fits Will's affiliation; that is for Will to say.
- Who "canonicledaddy" is, and whether Hermes or another party is owed credit (the repository's license authority cites a #hermes channel, `LICENSE.md` lines 72–74).
- The other run folders the brief named (`20261025-flow-test-rerun`, `20261027-rule-floor`, `20261027-corpus-count`, `20261028-direction-check-run` beyond its verdict line). The page cites none of them.
- `theory/THEORY.md` in full. The page does not cite it.
- The rival-dynamics simulations themselves. I recounted only from `report.json`.

**Side effect.** My `lake build` ran in the head worktree's `theory/proofs/lean`. It was incremental, recompiled nothing and wrote only to the ignored `.lake/`. No tracked file changed.

REVIEW: pass with changes (14 findings)
