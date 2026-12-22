# Inventory B: the run records (`records/`)

tracker #104 (the organization exercise). Wave 1, area B. Written 2026-10-29 by a reading agent for the head session. Nothing outside this file was changed, nothing was committed, and no script found in the records was run.

**How this was read.** I read the README, the one `history/` file, and in full every bookkeeping note: the 11 head batch plans and reports, the two handovers, the stand-down state note, the three merge records, the consolidated memo, the OODA memo, the two morning notes, and the head of the overnight audit. To read the other ~105 folders in full, I split them into eight groups. Eight read-only helper agents each read every `.md` file in their group and returned one structured line-set per folder. I checked their claims that mattered here against the files themselves (git history, sizes, hashes, `grep`): the rule-floor cache being committed, the sector cache copies, the code that points into run folders, the e-mail address, and the v4/v5 duplication. Section 5 says what was skimmed.

**Words used below** (the project's own labels, explained once):
- **Will**: the project owner.
- **The head**: the one lead session Will talks to. "Obelisk head" and "Obelisk head 2" are two such sessions.
- **The agents**: `alpha-trion` (theory and Lean), `ratchet` (software), `quintus-prime` (protocols), `skyfire` (sources), `starscream` (independent reviewer), `compass-47` (adviser).
- **W-NNN**: a ruling of Will's recorded in `theory/APPROVALS.jsonl`.
- **TC-NNN**: a "change record" in `theory/changes/` that carries a ruling into the theory files.
- **Carriers**: the theory text files (THEORY.md, CURRENT-POSITION.md and so on).
- **The register**: `theory/CLAIMS.jsonl`.
- **The drawings**: tent, sector, sweep (also called "slid cone"), blade or fin. These are candidate ways of drawing the region around the cone.
- **Queue item N**: one of 41 numbered questions the head left for Will across the batch reports.
- **"In force"**: a frozen protocol that governs a run.
- **The real-text line**: the attempt to test the theory on 1787–88 ratification essays. It was closed on 2026-10-29 (W-049), and anything further on real text is on Hold (W-058).
- **The sector cache**: a 3 MB numerical grid that the identifiability machinery needs.

---

## 1. What exists

### 1.1 The numbers

| Measure | Value |
|---|---|
| Run folders under `records/runs/` | **116**, plus `records/runs/README.md` and `records/history/` (one file) |
| Files | 8,980 under `records/runs/` (all tracked by git except one) |
| Size | **292.6 MB** of file content (307 MB on disk). git tracks 289.3 MB under `records/`, which is **94.5% of all bytes git tracks in the repository** (306.1 MB) |
| Dates in folder names | 2026-10-22 to 2026-10-29 (eight days) |
| Folders with all four of brief.md, RESULTS.md, a review file and a "tracker #N" citation | **52 of 116** |
| Folders with `brief.md` / `RESULTS.md` / a `review*.md` / a "tracker #N" | 68 / 63 / 76 / 91 |
| Reviewer probe scripts copied into folders (`review-probe-*`, `review9x-probe-*`) | 198 files |
| Untracked files | 1 (`20261027-ident-test-v5/work/sector_cache.json`, 3.1 MB) |
| Run folders that exist only on another branch | 1 (`20261028-3d-explorer`, on `claude/3d-explorer-33b46c`, tracker #79) |
| Run folders cited by code or theory outside `records/` | 50 distinct folders (by `grep`). Files in theory/ (18), package/ (15) and `.github/scripts/` (7) cite them |

### 1.2 The README and history

| Path | What it is | Owner / origin | Date | Size | State |
|---|---|---|---|---|---|
| `records/runs/README.md` | Seven-line rule: one folder per deliverable named `<YYYYMMDD>-<slug>`; `brief.md` (lead), `RESULTS.md` (owner), `review.md` (reviewer), other files. Keep failures. A folder is evidence, not approval. Earlier runs are in `.arkenos/runs/` | lead, 2026-10-22 | 10-22 | 1 KB | current but far too thin. It says nothing about bookkeeping folders, multi-issue folders, packets, caches, large data, supersession, or what goes to Will |
| `records/history/2026-10-17-S47-state-as-set-of-expressions.md` | A single note on a meaning that was overruled ("state = set of expressions", replaced by TC-016 option A). It quotes Will and cites a Hermes CLI session | Hermes (arkenOS side), 2026-10-17/19 | 10-26 (file time) | 0.7 KB | orphan. It is the only file of its kind. No README explains `records/history/`, and nothing in the repository links to it |

### 1.3 Every run folder

Column notes:
- **"Git dates"** are the first and last commit that touched the folder, in local time (-0500). Where they differ from the date in the folder name, the folder kept being edited after its day.
- **"Tracker"** lists the issue(s) the folder is *for*, according to the helpers' reading and my grep. "(pattern)" means the folder writes "Tracker #N" or "#N" without the exact "tracker #N" form the protocol asks for.
- **"Files held"** shows the three README files in order (brief / RESULTS / review), with "—" where a file is missing.
- **"Size"** is file content.

| Folder | Git dates (first→last commit, local time) | What it was | Tracker | Owner; reviewer | Files held (brief / RESULTS / review; other .md; scripts; data; subfolders) | Size / files | State | Biggest file |
|---|---|---|---|---|---|---|---|---|
| `20261022-cell-integration` | 10-22 | Wrote Will's 10-22 cell rulings (TC-020, W-016..W-029) into theory files, register, Lean Cells.lean, package | #6 (filed #7-#9) | worker session (no named agent); no reviewer | — RESULTS —; DECISIONS-FOR-WILL-lean-items.md | 50 KB / 4 | complete, unreviewed; holds an unanswered 9-item list for Will | lean-build.log (18 KB) |
| `20261022-drawing-rule-straight-line` | 10-24 | Checked a Perplexity answer: 'straight pull toward the cone never grows the gap' separates drawings | #10 (not cited as 'tracker #') | lead; starscream | brief RESULTS review; 2 scripts/patches; dirs: external/ | 529 KB / 10 | complete+reviewed; history | external/images/image_1.png (246 KB) |
| `20261022-height-measurement` | 10-22 | Pasted outside-style research report on measuring claim centrality; no provenance, never mentions Obelisk | none | unknown (lead session commit) | — — —; REPORT.md | 43 KB / 1 | unreviewed; orphan; background only | REPORT.md (43 KB) |
| `20261022-l2-recovery` | 10-26 | Scope (never started) for recovering activation from cell measurements, with Will's 10-22 picks | none in file (later called #12) | unnamed | — — —; SCOPE.md | 4 KB / 1 | abandoned (judged moot by W-055); branch still unmerged | SCOPE.md (4 KB) |
| `20261022-lean-cell-rules` | 10-22 | Lean CellRules.lean (155 declarations): heredity, sector laws, mixed move | mentions #8 only | worker session; no reviewer | — RESULTS — | 171 KB / 3 | complete, unreviewed; Lean of record (cited by claim map) | reproduce.log (144 KB) |
| `20261022-lean-local-setup` | 10-22 | Receipt: first local Lean build on this account | none | lead session | — RESULTS — | 1 KB / 1 | bookkeeping | RESULTS.md (1 KB) |
| `20261022-main-integration` | 10-22 | Merge record: lead branch + repo-work branch onto main (10-22) | none | lead (cranky-wright) | — RESULTS — | 3 KB / 1 | bookkeeping (merge record) | RESULTS.md (3 KB) |
| `20261022-nlab-prior-art` | 10-26 | nLab prior-art scan for the open drawing questions; refs 86-101 proposed | #14 | skyfire; starscream | brief RESULTS review; proposed-references.md, tracker-issues.md, errata-applied.md; 1 data | 81 KB / 7 | complete+reviewed; refs carried into theory/REFERENCES.md | RESULTS.md (44 KB) |
| `20261022-pplx-triage` | 10-23→10-26 | Ten rounds of Will's Perplexity questions triaged; smallest rule with both properties found | #16 | pplx-triage session; starscream | brief — review; PACKET.md, check_round_9.md, check_round_3.md, check_round_4.md…; 7 scripts/patches; dirs: external/ | 144 KB / 31 | complete+reviewed (review copied from 1023 set review) | PACKET.md (40 KB) |
| `20261022-ratification-reader` | 10-22→10-27 | Reader protocol for ratification-debate text, draft v3.7 (9 review rounds) + probe verification | #5, #44 | quintus-prime; head (#44); starscream | brief — review; probe-verification.md, PROTOCOL-v2.md, PROTOCOL-v1.md, PROTOCOL.md; 10 scripts/patches; 4 data | 571 KB / 24 | reviewed draft, NOT in force; real text on Hold (W-058) | PROTOCOL.md (128 KB) |
| `20261022-schreiber-reading` | 10-22→10-23 | Research packet on Will's reading list + a log of Will's tent preference | #15 | researcher session; starscream (review in 1023 folder) | — — —; PACKET.md, dialogue.md; 1 scripts/patches; dirs: external/ | 198 KB / 5 | complete+reviewed; dialogue.md is ruling-adjacent history | external/schreiber-toe-transcript.md (154 KB) |
| `20261022-shadow-vs-minkowski` | 10-22→10-26 | Packet: a plain property separating sweep from shadow; doubling property | #17 | researcher session; starscream (elsewhere) | — — —; PACKET.md; 3 scripts/patches | 42 KB / 7 | complete+reviewed; history | PACKET.md (17 KB) |
| `20261022-what-occupies` | 10-22 | What a cell is (polar view); fan and sector rules proposed; Will's 10-22 rulings D1-D16 | #6 (body only) | research session + lead; starscream (sections 0-10 only) | — — review; RECORD-PROPOSAL.md, FINDINGS.md, DECISIONS.md; dirs: evidence/ | 157 KB / 6 | partly reviewed; ruling record cited by theory and package; DECISIONS.md stale | FINDINGS.md (43 KB) |
| `20261022-worlds-viewer-cells` | 10-22→10-26 | Package and viewer built for cells (cells.py, polar.py, sector rule) | #7, #13 | ratchet; starscream | — RESULTS review; 1 scripts/patches | 104 KB / 8 | complete+reviewed (review after merge) | REVIEW.md (28 KB) |
| `20261023-carry-forward-plan` | 10-23 | Researcher's plan to the lead for packets #15-#20 (became #21-#29) | none | researcher session; no reviewer | — — —; PLAN.md | 9 KB / 1 | complete, unreviewed; executed; history | PLAN.md (9 KB) |
| `20261023-flow-tent-default` | 10-24 | Package regions.py, flow.py ('shrink fastest'), viewer flow page | #21 | ratchet; starscream | brief RESULTS review; 3 scripts/patches | 117 KB / 15 | complete+reviewed; _load.py still pinned by protocols | tests-all-output.txt (32 KB) |
| `20261023-measurement-from-a` | 10-23 | Packet: every drawn region is star-shaped about A; Lorentzian = reflected Euclidean | #19 (not cited as 'tracker #') | researcher session; starscream (elsewhere) | — — —; PACKET.md; 1 scripts/patches | 24 KB / 3 | complete+reviewed; later corrections by #25 not marked here | PACKET.md (14 KB) |
| `20261023-members-or-rules` | 10-23 | Packet: tent, sector, sweep as three answers to 'are members the rules' | #18 | researcher session; starscream (elsewhere) | — — —; PACKET.md; 1 scripts/patches | 36 KB / 4 | complete+reviewed; history | three-drawings.html (15 KB) |
| `20261023-research-packet-review` | 10-23 | starscream's set review of packets #15-#20 + errata list | #15, #17-#20 (no header number) | starscream | — — review; errata-applied.md | 38 KB / 2 | review-only folder (reviews other folders) | review.md (31 KB) |
| `20261023-where-cells-go` | 10-23→10-26 | Packet: where cells go under steepest shrinking (origin of W-030 law) | #20 | researcher session; starscream (elsewhere) | — — —; PACKET.md; 2 scripts/patches | 34 KB / 5 | complete+reviewed; later-result notes appended (good practice) | PACKET.md (13 KB) |
| `20261024-flow-protocol` | 10-24→10-26 | Frozen protocol for the first motion test, v1-v4 (+ v5 prepared) | #24, #39 | quintus-prime; starscream | brief — review; PROTOCOL.md; 3 scripts/patches | 101 KB / 7 | v4 in force for that test; v5 NOT in force | PROTOCOL.md (62 KB) |
| `20261024-flow-test` | 10-24→10-25 | First motion test run (v3): answer 'no'; plus fix/ (#26) and fix2/ (#28) | #26, #28 | ratchet; starscream | brief RESULTS review; driver-review.md, criteria.md, FINDINGS.md; 1 scripts/patches; 2 data; dirs: diag/ out/ pre-run/ logs/ fix2/ fix/ | 7.8 MB / 351 | superseded by 20261025-flow-test-rerun (not marked) | criteria.json (179 KB) |
| `20261024-ident-protocol` | 10-24→10-27 | Frozen protocol for the identifiability measurement, v1-v4 (+ v5/G5 prepared) | #27 (+#39, #36) | quintus-prime; starscream | brief — review; PROTOCOL.md; 7 scripts/patches | 190 KB / 22 | v4 in force for that test; v5 NOT in force; build_cache.py is the cache recipe | PROTOCOL.md (80 KB) |
| `20261024-identifiability-scope` | 10-24 | Scope: can the drawing be identified from motion; designs A/B/C | #22 | quintus-prime; starscream | brief — review; SCOPE.md; 1 scripts/patches | 65 KB / 5 | complete+reviewed; design A done, B/C never scoped | SCOPE.md (27 KB) |
| `20261024-lean-week-facts` | 10-24 | Lean WeekFacts.lean: five of six packet facts | #23 | alpha-trion; starscream | brief RESULTS review | 43 KB / 7 | complete+reviewed (errata not re-reviewed); Lean of record | review.md (11 KB) |
| `20261024-sources-flows` | 10-24 | Prior art on volume-shrinking flows; refs 102+ proposed | #25 | skyfire; starscream | brief RESULTS review; proposed-references.md; 1 scripts/patches; 1 data | 72 KB / 7 | complete+reviewed; refs not adopted | RESULTS.md (30 KB) |
| `20261025-flow-test-rerun` | 10-25 | Motion test rerun under v4 after fix: answer 'yes', 77/77 | #28 | ratchet; starscream | brief RESULTS review; driver-review.md, criteria.md; 1 scripts/patches; 2 data; dirs: out/ logs/ | 7.7 MB / 313 | complete+reviewed; the motion-test result of record | criteria.json (179 KB) |
| `20261025-ident-test` | 10-25 | Identifiability test v3 attempt, STOPPED at noise-free check after 157 s | #29 | ratchet; starscream | brief RESULTS review; driver-review.md, report.md; 3 scripts/patches; 2 data; dirs: out/ | 1.3 MB / 464 | superseded by 20261025-ident-test-v4 (said in v4, not here) | report.json (157 KB) |
| `20261025-ident-test-v4` | 10-26 | Identifiability measurement under v4: complete (0.04% error at blur 0.003, 1.9% at 0.01) | #29 | ratchet; starscream | brief RESULTS review; driver-review.md, report.md; 2 scripts/patches; 2 data; dirs: out/ | 53.8 MB / 1968 | complete+reviewed; the result W-032 is set against | report.json (769 KB) |
| `20261026-activation-speed` | 10-26 | Packet: a common activation speed only rescales time | #32 | researcher session; starscream (in 1026 set review) | — — —; PACKET.md; 1 scripts/patches | 14 KB / 3 | complete+reviewed; cited by APPROVALS | PACKET.md (6 KB) |
| `20261026-attraction-map` | 10-26 | Packet: two cells never push apart (proved on paper); close pairs meet | #30 | researcher session; starscream (elsewhere) | — — —; PACKET.md; 5 scripts/patches | 45 KB / 10 | complete+reviewed; cited by claim map and Lean | PACKET.md (15 KB) |
| `20261026-carrier-integration` | 10-26 | Put rulings already on record into carriers (TC-021) | #38 | alpha-trion; starscream | brief RESULTS review; errata-applied.md; 1 scripts/patches | 47 KB / 10 | complete+reviewed; ruling application | RESULTS.md (18 KB) |
| `20261026-lead-handover` | 10-26 | Handover from 'Obelisk main takeover' lead to the first single head | cites #8, #29 | lead | — — —; HANDOVER.md | 10 KB / 1 | bookkeeping (handover); superseded by later state notes | HANDOVER.md (10 KB) |
| `20261026-lean-proofs` | 10-26 | Prose proofs (no Lean despite the name): sector lean, T3 equivalence, 1/t^2 decay | #31 | researcher session; starscream (elsewhere) | — — —; PACKET.md; 2 scripts/patches | 30 KB / 5 | complete+reviewed; cited by claim map | PACKET.md (17 KB) |
| `20261026-lean-registration` | 10-26 | Registered WeekFacts.lean in the claim map; abstract T3 in Lean | #33 | alpha-trion; starscream | — RESULTS review; errata-applied.md; 2 scripts/patches | 385 KB / 12 | complete+reviewed; in force in claim map | reproduce-baseline.log (161 KB) |
| `20261026-nlab-references` | 10-26 | Added 16 nLab references (86-101) to theory/REFERENCES.md | #35 | skyfire; starscream | brief RESULTS review; errata-applied.md; 2 scripts/patches; 1 data | 68 KB / 8 | complete+reviewed; Will's ok was pending, merged on head's pick | review.md (23 KB) |
| `20261026-pictures-for-will` | 10-26→10-27 | Evidence pack + the head's plain-words question queue; Will's answers W-031..W-039 appended | #36 | alpha-trion + head; starscream | — — review; EVIDENCE.md, QUESTIONS.md | 99 KB / 3 | living queue and ruling record (edited to 10-27 night) | EVIDENCE.md (56 KB) |
| `20261026-research-contract` | 10-26 | Research-contract refresh after TC-020; checker hardened (simulated only) | #37 | ratchet; starscream | brief RESULTS review; errata-applied.md; 10 scripts/patches; 5 data | 179 KB / 29 | complete+reviewed; tooling in force | RESULTS.md (23 KB) |
| `20261026-research-packet-review` | 10-26 | starscream's set review of packets #30-#32 | #30-#32 | starscream | — — review; errata-applied.md | 32 KB / 2 | review-only folder | review.md (28 KB) |
| `20261026-software-housekeeping` | 10-26 | LAW_STATUS strings, 2.5x faster series, pin consequences | #34 | ratchet; starscream | brief RESULTS review; errata-applied.md; 1 scripts/patches; 4 data; dirs: review-scripts/ | 86 KB / 35 | complete+reviewed; code in force | review.md (16 KB) |
| `20261027-anchors` | 10-27 | Design + simulation: calibrating readers against anchor passages | #77 | quintus-prime; starscream | brief RESULTS review; predictions.md, DESIGN.md; 6 scripts/patches; 1 data | 983 KB / 18 | complete+reviewed; recheck errata partly unapplied; retired with real-text line | results77.json (636 KB) |
| `20261027-assumption-audit` | 10-27 | Ranked audit of 20 untested load-bearing assumptions, 3 probes | #52 | starscream as author; head reviewed | — — —; AUDIT.md; 4 scripts/patches; 1 data | 359 KB / 10 | head-reviewed only (no independent review) | probe_blur_rows.json.gz (305 KB) |
| `20261027-axiom-report-gaps` | 10-27 | Closed 9 of 21 axiom-report gaps in Lean reports | #71 | alpha-trion; starscream | brief RESULTS review; dirs: outputs/ | 81 KB / 17 | complete+reviewed; tooling in force | outputs/01-lake-build.txt (37 KB) |
| `20261027-blur-bias` | 10-27 | Measured how blur biases the gap per drawing | #65 | ratchet; starscream | brief RESULTS review; predictions.md; 1 scripts/patches; dirs: out/ | 404 KB / 9 | complete+reviewed; history | out/part1.tsv (145 KB) |
| `20261027-change-request-advice` | 10-27 | compass-47 advice on placing paragraphs that ask to change the Constitution (D7) | #46 | compass-47; starscream | brief — review; ADVICE.md; 2 data | 47 KB / 5 | complete+reviewed; advice for a held protocol | ADVICE.md (26 KB) |
| `20261027-check-all-lanes` | 10-27 | check_all.py: register-tests lane, node tests via external node_modules | #62 | ratchet; starscream | — RESULTS review; 3 scripts/patches; dirs: outputs/ | 1.6 MB / 373 | complete+reviewed; tooling in force | outputs/23-claim-map-rewording-with-carrier/register-tests-unittest.log (34 KB) |
| `20261027-check-proofs-axioms` | 10-27 | check_proofs.py enforces axiom-report coverage | #70 | ratchet; starscream | — RESULTS review; dirs: outputs/ | 51 KB / 13 | complete+reviewed; tooling in force (list later cut to 12) | outputs/04-diff.patch (14 KB) |
| `20261027-checker-scope` | 10-27 | First real run of the node research checker; scope to this repo; TC-022/023 refresh blocks | #41 (+#40, #47) | ratchet; starscream | brief RESULTS review; 19 scripts/patches; 12 data; dirs: outputs/ | 1.2 MB / 206 | complete+reviewed; LIVE TOOLING: check_all.py hard-codes a file here | RESULTS.md (52 KB) |
| `20261027-contract-refresh-2` | 10-27 | Documents pin 110->111 and statement snapshot re-pin | #61 | ratchet; starscream | brief RESULTS review; 3 scripts/patches; dirs: outputs/ | 169 KB / 39 | complete+reviewed; pin superseded by tc025 refresh | outputs/13-check-statements.txt (32 KB) |
| `20261027-contract-refresh-tc025` | 10-27 | tc025Refresh block; documents pin 111->112 | #83 | ratchet; starscream | brief RESULTS review; 8 scripts/patches; dirs: outputs/ | 646 KB / 140 | complete+reviewed; superseded by 20261029-apply-tc026-027 pins | outputs/12-check-all-run/register-tests-unittest.log (31 KB) |
| `20261027-corpus-count` | 10-27 | Counted writers with several dated essays on one subject: not enough supply | #81 | quintus-prime; starscream | brief RESULTS review; calls-log.md, predictions.md; 7 scripts/patches; 1 data; dirs: review-probe-adv/ | 466 KB / 19 | complete+reviewed; key fact behind closing the real-text line | corpus-metadata.json (105 KB) |
| `20261027-drawing-evidence` | 10-27 | One page per drawing (tent, sector, sweep) for Will's choice | #67 | alpha-trion; starscream | brief — review; EVIDENCE.md | 69 KB / 3 | complete+reviewed; partly stale (W-040 keeps four) | EVIDENCE.md (47 KB) |
| `20261027-drawings-in-play` | 10-27 | Applied W-040 'The four' (TC-025); Lean ReachInSweep | #80 | alpha-trion + head; starscream | brief RESULTS review; 7 scripts/patches; dirs: review-probe-check_all_run/ | 432 KB / 59 | complete+reviewed; ruling application in force | test-claims-register-after2.txt (47 KB) |
| `20261027-expression-residue` | 10-27 | THEORY line 49 fix about 'expression' (TC-023); 24 register notes | #47 | alpha-trion; starscream | brief RESULTS review | 55 KB / 16 | complete+reviewed; in force | review.md (16 KB) |
| `20261027-flow-test-v5` | 10-27 | Motion test rerun on v5 software: 77/77, 0 number differences | #45 | ratchet; starscream (review in ident-test-v5) | brief RESULTS —; criteria.md; 2 scripts/patches; 2 data; dirs: out/ pre-run/ logs/ | 8.0 MB / 318 | complete+reviewed; evidence for v5 (NOT in force) | criteria.json (181 KB) |
| `20261027-head-batch` | 10-27 | Head batch 1 report: rulings W-032..W-035, queue items 1-11 | #5, #35-#48 cited | head ('Obelisk head') | — — —; REPORT.md | 7 KB / 1 | bookkeeping; queue items 1-11 (front door) | REPORT.md (7 KB) |
| `20261027-head-batch-2` | 10-27 | Batch 2 plan+report (#49-#62); queue items 12-20 | none ('Tracker #49-#54' without 'tracker #') | head | — — —; REPORT.md, PLAN.md | 15 KB / 2 | bookkeeping; front door | REPORT.md (10 KB) |
| `20261027-head-batch-3` | 10-27 | Batch 3 plan+report (#63-#71); queue items 21-24 | none (pattern) | head | — — —; REPORT.md, PLAN.md | 7 KB / 2 | bookkeeping; front door | REPORT.md (5 KB) |
| `20261027-head-batch-4` | 10-27 | Batch 4 plan+report (#72-#74); queue items 25-26 | none (pattern) | head | — — —; REPORT.md, PLAN.md | 5 KB / 2 | bookkeeping; front door | REPORT.md (4 KB) |
| `20261027-head-batch-5` | 10-27 | Batch 5 plan+report (#75-#77); queue items 27-28 | none (pattern) | head | — — —; REPORT.md, PLAN.md | 5 KB / 2 | bookkeeping; front door | REPORT.md (4 KB) |
| `20261027-head-batch-6` | 10-27 | Batch 6 (first of 'Obelisk head 2'): #78, #79; queue item 29 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 5 KB / 2 | bookkeeping; front door | REPORT.md (4 KB) |
| `20261027-head-batch-7` | 10-27→10-28 | Batch 7 unattended night: #80-#84; queue items 30-34 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 14 KB / 2 | bookkeeping; front door; corrected after audit #90 | REPORT.md (12 KB) |
| `20261027-head-consolidated` | 10-27→10-28 | One-page memo to Will after 10-27 + two addenda (10-28) | none | head, head 2 | — — —; MEMO.md | 10 KB / 1 | bookkeeping; front door; partly superseded by its own addenda | MEMO.md (10 KB) |
| `20261027-ident-test-v5` | 10-27 | Identifiability rerun on v5 software: 0 differences over 21.1M values; holds the untracked sector cache | #45 | ratchet; starscream | brief RESULTS review; report.md; 3 scripts/patches; 2 data; dirs: out/ pre-run/ work/ post-review/ | 56.8 MB / 1979 | complete+reviewed; v5 NOT in force; work/ cache is a live input | work/sector_cache.json (2.9 MB) |
| `20261027-lead-handover-2` | 10-27 | Handover from 'Obelisk head' to 'Obelisk head 2' | none | head | — — —; HANDOVER.md | 8 KB / 1 | bookkeeping (handover); one claim now false (rule-floor cache) | HANDOVER.md (8 KB) |
| `20261027-lean-admissibility` | 10-27 | Lean CellAdmissibility.lean: never-raises results over cells | #59 | alpha-trion; starscream | brief RESULTS review | 53 KB / 9 | complete+reviewed; Lean of record | RESULTS.md (18 KB) |
| `20261027-lean-attraction` | 10-27 | Lean Attraction.lean: two cells never push apart (turning part) | #72 | alpha-trion; starscream | brief RESULTS review | 120 KB / 11 | complete+reviewed; Lean of record | claims-register-test-output.txt (42 KB) |
| `20261027-lean-drawings` | 10-27 | Lean NeverRaisesInstances.lean for tent, sector, sweep | #42 | alpha-trion; starscream | brief RESULTS review | 103 KB / 14 | complete+reviewed; Lean of record | RESULTS.md (24 KB) |
| `20261027-lean-heredity` | 10-27 | Lean Heredity.lean: covered cells add nothing | #51 | alpha-trion; starscream | brief RESULTS review | 88 KB / 13 | complete+reviewed; Lean of record | RESULTS.md (19 KB) |
| `20261027-lean-wedges` | 10-27 | Lean Wedges.lean: disjoint wedges give additive gaps | #66 | alpha-trion; starscream | brief RESULTS review | 200 KB / 13 | complete+reviewed; Lean of record | claims-register-test-committed-scripts-output.txt (54 KB) |
| `20261027-meaning-lenses` | 10-27 | compass-47 advice through five named lenses; 19 cheap tests | #53 | compass-47; head reviewed | — — —; ADVICE.md | 37 KB / 1 | head-reviewed only | ADVICE.md (37 KB) |
| `20261027-mixed-populations` | 10-27 | Synthetic pilot: groups with settling writers | #74 | quintus-prime; starscream | brief RESULTS review; predictions.md; 3 scripts/patches; 2 data | 267 KB / 14 | complete+reviewed; retired with real-text line | results74.json (78 KB) |
| `20261027-neighbour-map` | 10-27 | How much a neighbour moves a 'lone' cell; proposed loneness rule | #56 | ratchet; starscream | brief RESULTS review; PROPOSED-RULE.md, predictions.md; 4 scripts/patches; dirs: out/ dev/ | 2.8 MB / 27 | complete+reviewed; recount left half-applied | out/screen.jsonl.gz (2.6 MB) |
| `20261027-own-target-pilot` | 10-27 | Writers settling on their own target pass every check | #55 | quintus-prime; starscream | brief RESULTS review; predictions.md; 4 scripts/patches | 196 KB / 12 | complete+reviewed; history | own-target-output.txt (44 KB) |
| `20261027-pairwise-reader` | 10-27 | Pairwise-comparison reader design + sims (v1 flawed, v2); BLUR-STUDY design | #50, #58 | quintus-prime; starscream | brief RESULTS review; predictions-v2.md, BLUR-STUDY.md, predictions.md, DESIGN.md; 6 scripts/patches; 2 data | 397 KB / 23 | complete+reviewed; v1 superseded inside folder | pairwise_sim_v2_report.json (57 KB) |
| `20261027-prior-art-scan2` | 10-27 | Prior art: frontier envelopes, errors-in-variables, LLM pairwise judges | #54 | skyfire; starscream | brief — review; PRIOR-ART.md; 1 data | 103 KB / 4 | complete+reviewed; history | PRIOR-ART.md (49 KB) |
| `20261027-prior-art-scan3` | 10-27 | Prior art: short panels, shared rater error, population motion tests | #69 | skyfire; starscream | brief — review; PRIOR-ART.md; 1 data | 104 KB / 4 | complete+reviewed; history | PRIOR-ART.md (55 KB) |
| `20261027-protocol-repin` | 10-26 | v5 amendments for flow and ident protocols (written into the 1024 folders) | #39 | quintus-prime; starscream | brief RESULTS review; errata-applied.md; 1 scripts/patches | 50 KB / 6 | reviewed; NOT in force (Will's queue item 7) | review.md (17 KB) |
| `20261027-real-motion-scope` | 10-27 | Scope for a test on real motion in ratification essays; 4 pilots; 8 questions for Will | #43 | quintus-prime; starscream | brief — review; predictions-v2.md, predictions-v3.md, SCOPE.md, predictions-v4.md; 8 scripts/patches | 288 KB / 21 | reviewed; population parts superseded by -v2; line retired | SCOPE.md (78 KB) |
| `20261027-real-motion-scope-v2` | 10-27 | Scope rev 2.1: population design, pilot | #64 | quintus-prime; starscream | brief RESULTS review; SCOPE-V2.md, predictions.md; 5 scripts/patches; 2 data; dirs: dev/ | 1.8 MB / 23 | reviewed; retired with real-text line (W-049) | results.json (1.1 MB) |
| `20261027-register-check` | 10-27 | claims_register.py check --statements; 55 differences found | #57 | ratchet; starscream | brief RESULTS review | 193 KB / 12 | complete+reviewed; snapshot superseded by register-guard | review-fix-check-statements-head-export.txt (33 KB) |
| `20261027-register-guard` | 10-27 | Register builder refuses noted lines; citation check; register lane | #68, #63 | ratchet; starscream | brief RESULTS review; 3 scripts/patches; dirs: outputs/ | 6.2 MB / 690 | complete+reviewed; tooling in force (later re-pinned) | outputs/60-register-pin-stale/register-tests-unittest.log (360 KB) |
| `20261027-register-reconciliation` | 10-27 | Classified all 55 register/carrier differences; TC-024 notes | #60 | alpha-trion; starscream | — RESULTS review; RECONCILIATION.md; 2 scripts/patches | 244 KB / 15 | complete+reviewed; carrier change in force | register-tests-before.txt (45 KB) |
| `20261027-rule-floor` | 10-27 | Error floor with many looks is the rule's lean, not the data; pooling stands fixes it | #49 | ratchet; starscream | brief RESULTS review; predictions.md; 6 scripts/patches; 2 data; dirs: work/ dev/ | 36.8 MB / 26 | complete+reviewed; 36 MB cache committed though records say not | work/scores.json.gz (36.5 MB) |
| `20261027-settler-test` | 10-27 | Per-writer settler test design and pilot (four looks) | #76 | quintus-prime; starscream | brief RESULTS review; predictions.md; 7 scripts/patches; 3 data | 2.4 MB / 24 | complete+reviewed; followed by six-looks | calib76.json (1.9 MB) |
| `20261027-shared-bias` | 10-27 | How much shared reader distortion the pooled decision tolerates | #73 | quintus-prime; starscream | brief RESULTS review; predictions.md; 4 scripts/patches; 2 data; dirs: dev/ | 645 KB / 20 | complete+reviewed; retired with line | results73.json (327 KB) |
| `20261027-six-looks` | 10-27 | Settler test at six looks vs four | #78 | quintus-prime; starscream | brief RESULTS review; predictions.md; 10 scripts/patches; 3 data | 3.2 MB / 30 | complete+reviewed; retired with line | calib78.json (2.0 MB) |
| `20261027-sources-scout` | 10-27→10-28 | Web scout of larger essay collections; four web-conduct lapses recorded | #84 | skyfire; starscream | brief RESULTS review; 3 scripts/patches; 1 data | 144 KB / 8 | complete+reviewed; content partly marked 'not to be relied on' | RESULTS.md (62 KB) |
| `20261027-squeeze-tolerance` | 10-27 | Shared 3-7% squeeze tolerance at 10-80 writers | #75 | ratchet; starscream | brief RESULTS review; predictions.md; 4 scripts/patches; 1 data | 325 KB / 16 | complete+reviewed; retired with line | results75.json (156 KB) |
| `20261027-theory-place-fix` | 10-27→10-28 | TC-022: one-symbol THEORY fix, notes on CL-168..172 | #40 | alpha-trion; starscream | brief RESULTS review | 65 KB / 10 | complete+reviewed (final fixes not rechecked); in force | RESULTS.md (37 KB) |
| `20261027-uneven-spacing` | 10-27→10-28 | Six-look test on Hamilton's and Madison's real calendars | #82 | quintus-prime; starscream | brief RESULTS review; predictions.md; 13 scripts/patches; 4 data | 10.0 MB / 39 | complete+reviewed; retired with line | stands82.json (4.1 MB) |
| `20261028-counted-calendars` | 10-28 | Settler test on calendars the look-counting rule would produce | #87 | quintus-prime; starscream | brief RESULTS review; predictions.md; 13 scripts/patches; 4 data | 19.1 MB / 41 | complete+reviewed; retired with line | calib87.json (7.7 MB) |
| `20261028-direction-check-run` | 10-28 | THE one real-text run: Haiku reader, 672 paragraphs, verdict 'AGAINST at the bar' | #92 (+#93) | ratchet; starscream | brief RESULTS review; format_gate.md, blinding_variants.md, blinding_check-1-frozen-steps.md, format_gate-sidecheck.md…; 28 scripts/patches; 28 data; dirs: superseded-step0-v1.6-order/ mock/ step0c/ blinding_variants/ | 14.7 MB / 119 | complete+reviewed; closed by W-049; holds ~8.7 MB third-party text | reads_log.jsonl (4.1 MB) |
| `20261028-first-real-check` | 10-28 | Direction-check protocol: draft (#85), v1 in force (#91), amendments v2-v4 (#93, #94, #96) | #85, #91, #93, #94, #96 | quintus-prime; starscream | brief RESULTS review; predictions85.md, predictions91.md, predictions94.md, PROTOCOL-DRAFT.md…; 20 scripts/patches; 1 data | 688 KB / 57 | reviewed; was in force for one run only; finished | PROTOCOL.md (223 KB) |
| `20261028-head-batch-10` | 10-28 | Batch 10: #89, #90 audit; queue items 40-41 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 6 KB / 2 | bookkeeping; front door | REPORT.md (5 KB) |
| `20261028-head-batch-11` | 10-28 | Batch 11: the direction check on Will's word; queue item 42 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 6 KB / 2 | bookkeeping; front door | REPORT.md (4 KB) |
| `20261028-head-batch-8` | 10-28 | Batch 8: #85, #86; queue items 35-37 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 7 KB / 2 | bookkeeping; front door | REPORT.md (6 KB) |
| `20261028-head-batch-9` | 10-28 | Batch 9: #87, #88; queue items 38-39 | none (pattern) | head 2 | — — —; REPORT.md, PLAN.md | 7 KB / 2 | bookkeeping; front door | REPORT.md (6 KB) |
| `20261028-head-morning` | 10-28 | Morning note to Will (corrected) + the #90 audit of the head's night | #90 (audit has no folder of its own) | head 2; starscream (audit) | — — —; audit.md, MORNING.md | 46 KB / 2 | bookkeeping; front door | audit.md (35 KB) |
| `20261028-look-counting-rule` | 10-28 | Draft amendment: how to count 'looks' when essays are uneven (24 wordings) | #86 | quintus-prime; starscream | brief RESULTS review; AMENDMENT-DRAFT.md, predictions.md; 7 scripts/patches | 330 KB / 20 | reviewed; NOT in force | rule86-output.txt (98 KB) |
| `20261028-merge-1` | 10-28 | Merge record 1: main 779d15c -> ca300ff (W-041) | none in file | head 2 | — — —; MERGE.md | 3 KB / 1 | bookkeeping (merge record) | MERGE.md (3 KB) |
| `20261028-merge-2` | 10-28 | Merge record 2: -> 13afad7 (W-048) | #91-#96 | head 2 | — — —; MERGE.md | 4 KB / 1 | bookkeeping (merge record) | MERGE.md (4 KB) |
| `20261028-ooda` | 10-28 | Head's 'where we stand and what next' memo after Will's 'far removed from the core' | none | head 2 | — — —; MEMO.md | 9 KB / 1 | bookkeeping; front door; its pick became W-049 | MEMO.md (9 KB) |
| `20261028-rate-measurability` | 10-28 | Can a writer's pace (days to rule-time) be measured from his essays | #89 | quintus-prime; starscream | brief RESULTS review; predictions.md; 7 scripts/patches; 6 data | 8.2 MB / 32 | complete+reviewed; retired with line | stands89.json (5.4 MB) |
| `20261028-second-reader-run` | 10-28 | Second-reader replicate (Sonnet): gate failed, no essay read (W-047) | #95 (+#96) | ratchet; starscream | brief RESULTS review; DIFF.md, STATUS.md, RUNBOOK.md, DIAGNOSIS.md; 20 scripts/patches; 9 data | 654 KB / 63 | complete+reviewed; terminated | DIFF.md (78 KB) |
| `20261028-step-classing` | 10-28 | stepclass88.py: code that classes steps and gives the verdict | #88 | ratchet; starscream | brief RESULTS review; 8 scripts/patches; 3 data | 317 KB / 38 | complete+reviewed; LIVE CODE pinned by the protocol, lives in a run folder | stepclass88.py (50 KB) |
| `20261029-agent-tc` | 10-29 | Brief + review for TC-026 (agent ruling W-054); deliverable in theory/changes | #101 | alpha-trion; starscream | brief — review | 19 KB / 2 | complete+reviewed; no RESULTS by design | review.md (17 KB) |
| `20261029-apply-tc026-027` | 10-29 | Applied TC-026 and TC-027 to carriers with all re-pins | #103 | alpha-trion; starscream | brief RESULTS review; 6 scripts/patches; dirs: outputs/ | 927 KB / 141 | complete+reviewed; current pins in force | application.patch (144 KB) |
| `20261029-head-note` | 10-29 | Head's morning note 10-29: first synthetic loop result, W-050..W-056 | #97, #98, #101 | head 2 | — — —; NOTE.md | 6 KB / 1 | bookkeeping; front door | NOTE.md (6 KB) |
| `20261029-head2-standdown` | 10-29 | Stand-down state note of 'Obelisk head 2' | #104 | head 2 | — — —; STATE.md | 9 KB / 1 | bookkeeping; CURRENT state note | STATE.md (9 KB) |
| `20261029-l2-supplied-tc` | 10-29 | Brief + review for TC-027 (L2 supplied from outside, W-055) | #102 | alpha-trion; starscream | brief — review | 17 KB / 2 | complete+reviewed; no RESULTS by design | review.md (15 KB) |
| `20261029-merge-3` | 10-29 | Merge record 3: -> b40d4d6 (W-057) | #97-#103 | head 2 | — — —; MERGE.md | 5 KB / 1 | bookkeeping (merge record); latest | MERGE.md (5 KB) |
| `20261029-organization` | 10-29 | This exercise's brief (BRIEF.md, capitalised) and inventory/ | #104 | head | BRIEF.md — —; dirs: inventory/ | 2 KB / 1 | in progress | BRIEF.md (2 KB) |
| `20261029-predictions` | 10-29 | Candidate predictions in sign-or-order form + advice + sources | #100 | alpha-trion (+compass-47, skyfire); starscream | brief — review; SOURCES.md, ADVICE.md, PREDICTIONS.md; 1 scripts/patches | 174 KB / 8 | reviewed; 17 fixes not rechecked | PREDICTIONS.md (71 KB) |
| `20261029-real-text-close` | 10-29 | Closed the real-text line (LESSON.md), cut the queue (QUEUE-CUT.md), Q1-Q4 for Will | #97 (+#9 pictures) | head 2; starscream | brief — review; QUEUE-CUT.md, LESSON.md; dirs: pictures/ | 140 KB / 18 | reviewed (later pictures unreviewed); CURRENT decision list | pictures/q1-three-drawings.svg (52 KB) |
| `20261029-rival-dynamics` | 10-29 | First synthetic loop under rival made-up dynamics: drawings 'differ observably' | #98, #99 | quintus-prime + ratchet; starscream | brief RESULTS review; report.md, predictions98.md, PROTOCOL.md; 2 scripts/patches; 2 data; dirs: out/ dry-run-scratch-rescore/ dry-run-scratch/ pilot/ build/ | 20.9 MB / 690 | complete+reviewed; latest science result | report.json (1.7 MB) |

### 1.4 The ten largest files

| # | File | Size | In git? | What it is | Should it be in git? |
|---|---|---|---|---|---|
| 1 | `20261027-rule-floor/work/scores.json.gz` | 38.3 MB | **yes**, added at c765b53 (10-27), now on `main` | per-draw scores of a synthetic run | No. Its own RESULTS §7/§9 says "should not be committed unless the head says so". Head batch 2 §4 and the handover (`20261027-lead-handover-2/HANDOVER.md` §1) both say it is "not committed on purpose", which is false. This one file is 12.5% of the whole repository's tracked bytes |
| 2 | `20261028-counted-calendars/calib87.json` | 8.1 MB | yes | calibration data of a synthetic pilot | regenerable; doubtful |
| 3 | `20261028-counted-calendars/stands87.json` | 6.9 MB | yes | made-up writers' stands | regenerable; doubtful |
| 4 | `20261028-rate-measurability/stands89.json` | 5.7 MB | yes | made-up stands | regenerable; doubtful |
| 5 | `20261027-uneven-spacing/stands82.json` | 4.3 MB | yes | made-up stands; its hash is pinned by #87's gate | keep (pinned input), or keep hash plus recipe |
| 6 | `20261028-direction-check-run/reads_log.jsonl` | 4.3 MB | yes | every model reply in the one real-text run | keep (primary evidence of a real run) |
| 7 | `20261027-ident-test-v5/work/sector_cache.json` | 3.1 MB | **no** (untracked, not ignored) | the sector cache (see 3.3) | not in git, but it needs a documented home |
| 8 | `20261027-uneven-spacing/calib82.json` | 3.1 MB | yes | calibration data | regenerable |
| 9 | `20261027-neighbour-map/out/screen.jsonl.gz` | 2.7 MB | yes | screen of a synthetic grid | regenerable |
| 10 | `20261028-direction-check-run/superseded-step0-v1.6-order/paragraphs.jsonl` | 2.4 MB | yes | **third-party source text** (992 essay paragraphs) under an older blinding order, "kept as evidence, never an input" | duplicate of the live `paragraphs.jsonl` (2.3 MB) in all but order |

### 1.5 Where the bulk is

| Block | Size on disk | What it is |
|---|---|---|
| `20261025-ident-test-v4/out/` + `20261027-ident-test-v5/out/` | 59.4 + 59.4 MB | 1,956 gzipped job files each. v5 reproduced v4 with **0 number differences over 21.1 million values** (v5 RESULTS), but no file is byte-identical because metadata differs. So it is the same data twice |
| `20261027-rule-floor/work/` | 37.4 MB | the one cache file above |
| JSON data of the synthetic pilots of 10-27/28 (counted-calendars, rate-measurability, uneven-spacing, six-looks, settler-test, anchors, real-motion-scope-v2, shared-bias) | ~45 MB | calibration, plan, stands, results JSON |
| `20261029-rival-dynamics/` | 22.3 MB | real run `out/` 10.9 MB, plus two dry-run scratch folders (8.9 MB, 137 files). The `out/` of the two scratch folders are byte-identical copies of each other |
| `20261028-direction-check-run/` | 15.3 MB | ~8.7 MB of it is third-party essay text stored 3 to 4 times |
| The three flow-test `out/` folders (v3, v4, v5) | 7.7 + 7.8 + 7.9 MB | per-job JSON, v5 again equal to v4 |
| Check-tool output folders (`register-guard/outputs` 7.9 MB, `check-all-lanes/outputs`, `checker-scope/outputs`, `apply-tc026-027/outputs`, `contract-refresh-tc025/outputs`) | ~13 MB | hundreds of near-identical logs of check runs, many marked superseded inside the folder |
| All `*.gz` files together | 174 MB on disk | mostly job outputs |

### 1.6 Folders by kind (from the table)

| Kind | Count | Folders |
|---|---|---|
| Study, pilot or measurement with brief/RESULTS/review | ~45 | most 20261027-* and 20261028-* |
| Protocol or scope (no RESULTS by design) | 9 | ratification-reader, flow-protocol, ident-protocol, identifiability-scope, real-motion-scope, real-motion-scope-v2, protocol-repin, first-real-check, look-counting-rule |
| Research "packets" (PACKET.md instead of brief/RESULTS; review in another folder) | 9 | schreiber-reading, shadow-vs-minkowski, pplx-triage, members-or-rules, measurement-from-a, where-cells-go, activation-speed, attraction-map, lean-proofs |
| Review-only folders (review other folders' work) | 2 | 20261023-research-packet-review, 20261026-research-packet-review |
| Lean modules | 8 | lean-cell-rules, lean-week-facts, lean-registration, lean-drawings, lean-heredity, lean-admissibility, lean-attraction, lean-wedges |
| Applying a ruling to the carriers (TC records) | 9 | cell-integration, carrier-integration, theory-place-fix, expression-residue, register-reconciliation, drawings-in-play, agent-tc, l2-supplied-tc, apply-tc026-027 |
| Tooling (check scripts, pins) | 10 | research-contract, software-housekeeping, checker-scope, contract-refresh-2, contract-refresh-tc025, check-all-lanes, check-proofs-axioms, axiom-report-gaps, register-check, register-guard |
| Advice and audits | 5 | meaning-lenses, change-request-advice, assumption-audit, prior-art-scan2/3 (plus nlab-prior-art, sources-flows, sources-scout as source scans) |
| **Bookkeeping (not a deliverable)** | **24** | 11 head-batch, 2 lead-handover, head2-standdown, 3 merge, main-integration, head-consolidated, head-morning, ooda, head-note, lean-local-setup, carry-forward-plan |
| Orphans with no owner, brief or tracker | 2 | height-measurement, l2-recovery |

---

## 2. How it fits

**What `records/` depends on.**
- **Rules.** CLAUDE.md ("Run records" and "Tracker protocol") and `records/runs/README.md`.
- **Inputs.** Many studies take package code at pinned hashes. The identifiability work takes the untracked sector cache (rebuilt with `20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5`). The research checker takes a node_modules folder outside this repository and outside this user's home (`/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules`); this is hard-coded in `20261027-register-guard/planted.sh`, named in `20261029-apply-tc026-027/RESULTS.md` "How to check", and used by the check-all lanes. #37 used KaTeX from `~/.hermes/hermes-agent/node_modules`. The shared Python venv `~/.venvs/obelisk` imports the package from another worktree (`loving-vaughan-7a9d78`), so a plain pytest tests the wrong code (merge-2 record).
- **The tracker.** Every folder should map to a tracker issue. The tracker itself lives outside git, in a claude.ai artifact.

**What depends on `records/`.** Some run folders are not just evidence; other parts of the project use them:
- **Live tooling.** `.github/scripts/check_all.py` hard-codes `records/runs/20261027-checker-scope/resolve_external_modules.mjs` as the node resolve hook. Moving or renaming that folder breaks or silently skips a check lane.
- **Pinned code.** `20261028-step-classing/stepclass88.py` is the verdict code that the direction-check protocol pins by hash and that #92, #93 and #95 import. `20261023-flow-tent-default/_load.py` is pinned by the flow and identifiability protocols. `20261027-contract-refresh-2/compute_pin.py` was reused by #83. None of these is in `package/`.
- **Theory citations.** theory/ files cite 50 distinct run folders; the most cited are `20261022-what-occupies` (19 citations), `20261029-real-text-close` (12) and the Lean folders (8–10 each). `theory/proofs/claim-map.json` and `CLAIM-MAP.md` point at the Lean folders and the packets. `theory/APPROVALS.jsonl` points at `20261026-pictures-for-will/QUESTIONS.md` for the wording of W-031 to W-039.
- **Package citations.** Docstrings in `package/src/obelisk/` (cells.py, drawing.py, polar.py, regions.py, flow.py, worlds/rivals.py, worlds/rival_scoring.py) and five test files cite run folders as their specification. That is why `20261022-what-occupies/FINDINGS.md` and `20261029-rival-dynamics/PROTOCOL.md` carry weight.
- **Check pins.** `research_contract.current-edition.json` and `test_claims_register.py` cite RESULTS files in eight run folders as the reason for their pinned values.
- **Will.** Will reads the records only through what the head sends him, and the head sends him about 23 hub documents (see 3.4).
- **Outside readers.** Hermes (arkenOS) reads a copy at `/Users/Shared/obelisk-claude-review/repo`, refreshed after every merge.
- **Other worktrees.** The sector cache has been hand-copied into five other worktrees (3.3).

**Connections to the other inventory areas.** The theory area (TC records, APPROVALS, claim map) cites these folders. The software area (`package/`, `.github/scripts`) contains code that lives here, or that pins hashes of files here. The tracker area should map one-to-one to these folders, and today it does not (3.1). The environment area holds the sector cache, the venv and the outside node_modules on which reproducing these runs depends.

---

## 3. Problems, ranked

### 3.1 (Question 1) Naming and README rules are broken in about half the folders

- **Only 52 of 116 folders have all of brief.md, RESULTS.md, a review and a "tracker #N".**
  - 48 have no `brief.md`.
  - 53 have no `RESULTS.md`. That is by design for the 9 protocols, the 9 packets and the 24 bookkeeping folders, but the README does not say so.
  - 40 have no review file. These are the bookkeeping folders, the packets whose review sits in another folder, and 7 others.
  - 25 never write "tracker #N", including all 11 head-batch folders, merge-1, the OODA memo, the consolidated memo, both handovers and four 10-22/23 folders.
- **No brief.md, though the folder is a deliverable:**
  - cell-integration, lean-cell-rules, what-occupies, worlds-viewer-cells, lean-registration, check-all-lanes, check-proofs-axioms and register-reconciliation have none.
  - assumption-audit and meaning-lenses have no brief and no independent review either.
  - The briefs of flow-tent-default, nlab-references, neighbour-map, prior-art-scan2 and contract-refresh-2 were written after the fact. contract-refresh-2's brief narrates the outcome.
  - The briefs of lean-admissibility, -attraction, -heredity, -wedges, software-housekeeping and register-guard are "summaries; the full text is in the head's session". That means they are not the brief that was actually sent.
- **No owner, brief, tracker or review at all:** `20261022-height-measurement`, a 45 KB outside research report with no provenance that never mentions Obelisk, and `20261022-l2-recovery` (later called #12 in other files, never in its own).
- **Folder dates that are wrong or misleading:**
  - **Named for a day, edited for days after:** ratification-reader (10-22 name, edited to 10-27, 24 commits), flow-protocol and ident-protocol (10-24 name, v5 written 10-27), pplx-triage and schreiber-reading (10-23 content), and pictures-for-will (10-26 name, Will's answers to 10-27 night).
  - **First committed after the date in their name:** drawing-rule-straight-line (first commit 10-24), nlab-prior-art (10-26) and l2-recovery (10-26), all named 10-22.
  - **Named later than its first commit:** `20261027-protocol-repin` was first committed 10-26.
  - **Named for one day, run the next:** contract-refresh-tc025 and corpus-count (10-27 names, runs at 10-28 UTC).
- **Several issues in one folder:**
  - `20261028-first-real-check` holds five issues (#85, #91, #93, #94, #96), with five briefs named brief.md, brief91.md and so on, and RESULTS for #85 only. Its PROTOCOL.md is 228 KB with three appended amendments.
  - `20261024-flow-test` holds #26 and #28 (in `fix/` and `fix2/`).
  - `20261022-ratification-reader` holds #5 and #44.
  - Others: worlds-viewer-cells (#7, #13), pairwise-reader (#50, #58), register-guard (#68, #63), rival-dynamics (#98, #99), real-text-close (#97 and #9's pictures).
- **Results that live in a different folder:**
  - The #90 audit has no folder; it lives in `20261028-head-morning/audit.md`.
  - The #45 review for the flow rerun lives only in `20261027-ident-test-v5/review.md`.
  - The v5 amendments of #39 were written into the 10-24 protocol folders, not into `20261027-protocol-repin`.
  - The results for #91, #93, #94 and #96 are in the run folders of #92 and #95.
- **The README's three-file rule does not fit 40% of what is actually in `runs/`.** 24 folders are bookkeeping (batches, merges, handovers, memos), 9 are packets and 2 are review-only. None of these kinds is described anywhere.
- **Status lines go stale.** At least 15 RESULTS headers still say "uncommitted", "reviewer: to be named by the head" or "no review yet" after commit and review. Examples: lean-drawings, expression-residue, neighbour-map, pairwise-reader, own-target-pilot, theory-place-fix ("All of the above are uncommitted"), real-motion-scope-v2, rule-floor, squeeze-tolerance §8, register-reconciliation and step-classing ("not rechecked", though it was). The brief-mandated `STATUS:` line is missing in about 10 folders (scan3, register-check, -guard, -reconciliation, rule-floor, settler, shared-bias, six-looks, lean-wedges and others).

### 3.2 (Question 2) No reader can tell which folders still matter without reading all of them

Nothing in a folder's name or top line says whether it is current, in force, superseded or history. That state is recorded only in *later* documents, mainly `20261029-real-text-close/QUEUE-CUT.md` (which retires most of the 10-27/28 pilot picks "[retired with the line]") and `20261029-head2-standdown/STATE.md`.

From my reading, about 30 folders still matter going forward:
- **Current state and decisions:**
  - `20261029-head2-standdown/STATE.md` is the latest state note.
  - `20261029-real-text-close` holds LESSON.md and QUEUE-CUT.md, the current decision list for queue items 6–41.
  - `20261029-merge-3` is the latest merge.
  - `20261029-head-note` is the latest note to Will.
- **Latest science:**
  - `20261029-rival-dynamics` is the first synthetic loop; its result is the precision figure that the next real-text step, now on Hold, would need.
  - `20261029-predictions` holds the candidate predictions; two questions are parked with Will.
  - `20261028-direction-check-run` is the one real-text result, closed by W-049.
  - `20261027-corpus-count` is the supply fact.
- **Protocols:**
  - `20261024-flow-protocol` and `20261024-ident-protocol`: v4 governs the tests of record. v5 is NOT in force (queue item 7), and `build_cache.py` here is the recipe for the cache.
  - `20261022-ratification-reader` is the held reader protocol, with D1–D7 still Will's.
- **Results of record:** `20261025-flow-test-rerun` and `20261025-ident-test-v4`.
- **Ruling records:**
  - `20261022-what-occupies` (Will's 10-22 answers, the most-cited folder).
  - `20261026-pictures-for-will/QUESTIONS.md` (the wording of W-031 to W-039).
  - `20261022-schreiber-reading/dialogue.md` (the origin of the tent preference).
- **Carrier changes in force:** carrier-integration (TC-021), theory-place-fix (TC-022), expression-residue (TC-023), register-reconciliation (TC-024), drawings-in-play (TC-025), agent-tc / l2-supplied-tc / apply-tc026-027 (TC-026/027; these hold the current pins).
- **Lean of record:** the eight Lean folders, all cited by the claim map.
- **Live code and tooling:** checker-scope (the hook), step-classing (the verdict code), flow-tent-default (`_load.py`), register-guard (the pins check_all enforces), `20261027-ident-test-v5/work/` (the cache).

The other ~85 are history. That includes all the real-motion pilots (#43, #49, #55, #64, #73–#78, #81–#82, #86, #87, #89), which QUEUE-CUT retired with the line.

**An index scheme is proposed in 4.1.**

### 3.3 (Question 3) Caches, duplicates, and things that should not be in git

- **The sector cache** (`20261027-ident-test-v5/work/sector_cache.json`, 3,093,085 bytes, untracked, not gitignored; `.gitignore` holds only `.worktrees/`). The same file exists in six places on this machine: this worktree, `obelisk-head-2-a53011`, `3d-explorer-33b46c` (twice, once as `records/runs/20261028-3d-explorer/explorer/sector_cache.json`), and `flow-test-run-f86d00` (twice, in the `20261025-ident-test/work/` and `-v4/work/` folders). They are identical by size, and the stand-down note gives one checksum for all of them.
  - It is a live input to later runs: `mixed74.py` uses it as its default path, and rule-floor, shared-bias, squeeze-tolerance, six-looks and real-motion-scope-v2 reproduce from it.
  - It is documented only inside the v5 RESULTS ("should not be committed, following v4's practice"), in the 10-27 handover §3 (rebuild command) and in the stand-down note ("must be copied into new worktrees").
  - It shows up as the only `??` line in `git status`. Each new worktree either copies it by hand or recomputes for about a minute (build_cache.py 66.8 s), or for "hours" by the stand-down note's account.
- **A committed 38 MB cache that the records say is uncommitted** (`20261027-rule-floor/work/scores.json.gz`, see 1.4). The record and git disagree. Because it is on `main`, it is in history: removing the file now shrinks the working tree but not the repository.
- **The same data twice:** ident-test v4 and v5 `out/` (59 MB each), and flow-test v4 and v5 `out/` (8 MB each). Both pairs are numerically identical by their own comparison.
- **Exact copies** (the helpers' `diff`/`cmp` checks, plus my hash scan: 18 byte-identical files over 20 KB inside `runs/`, 1.9 MB):
  - `20261029-rival-dynamics/dry-run-scratch-rescore/out/` is identical to `dry-run-scratch/out/`.
  - `20261028-direction-check-run/mock/` duplicates eight frozen top-level files, and several `*-stdout.txt` duplicate the matching `*_report.txt`.
  - The two week-facts axiom reports in `20261026-lean-registration` are byte-identical.
  - `20261022-ratification-reader/PROTOCOL-v1.md` and `-v2.md` are superseded copies kept beside the live PROTOCOL.md.
  - `20261022-pplx-triage/review.md` is a verbatim copy of a section of `20261023-research-packet-review/review.md`.
- **Repeated exports and superseded outputs kept in place:**
  - `register-guard/outputs` holds 684 files (7.9 MB), with numbered superseded runs 01–40 kept beside final runs 50–99.
  - checker-scope keeps 15 near-duplicate adversarial contract JSONs across rebases.
  - rival-dynamics keeps three generations of dry-run report (`report-v3-build.*`, `report-v3.1.*`, `report.*`, about 1.7 MB each).
  - direction-check-run keeps `superseded-step0-v1.6-order/` (2.4 MB of essay text, "never an input").
- **The review-probe copies** (198 files, 1.8 MB) are small. The problem is that they are scripts that may write into the folder if re-run: the direction-check recheck warns that probe p2 "would write step sizes into the folder if run in place". The reviews also cite scratchpad paths, not the copies.
- **Third-party text in git:**
  - `20261022-schreiber-reading/external/schreiber-toe-transcript.md`: a 154 KB YouTube caption transcript, likely copyrighted.
  - `20261022-drawing-rule-straight-line/external/` (the Perplexity report and images) and `20261022-pplx-triage/external/` (nine verbatim Perplexity pastes).
  - `20261022-what-occupies/evidence/` holds two Letta-agent reports with a Letta chat URL and **a personal gmail address** (one occurrence, in `aggregation-characterization.md`). The stand-down note's rule 9 says no account e-mail goes in a repository file; this one predates it.
  - `20261028-direction-check-run` holds about 8.7 MB of founding-era essay text (Federalist via Project Gutenberg, public domain; the Anti-Federalist edition was not checked), stored three to four times.
  - `20261022-ratification-reader/probe-sources-*.json` and `20261027-change-request-advice/*-fetch.json` hold public-domain founding texts.
  - `20261027-sources-scout` keeps content taken from two sites whose robots files bar Anthropic's crawlers, marked "not to be relied on" but kept.
- **Records that depend on paths outside the repository:** the `/Users/founder/...` node_modules (above), `~/.hermes/...` KaTeX, and `20261024-flow-protocol/smoke.py`, which hard-codes another worktree's path (`blissful-wing-0015ba`). None of these can be reproduced from the repository alone.

### 3.4 (Question 4) There are about 23 "front doors" to Will, and no single one

Hub documents that each list what waits on Will (date written, and what they hold):

| # | Path | Date | Holds |
|---|---|---|---|
| 1 | `20261022-cell-integration/DECISIONS-FOR-WILL-lean-items.md` | 10-22 | 9 Lean-proved items to rule on. **No answer recorded anywhere** that the helpers found. The 10-26 handover still lists a related untracked file as awaiting Will |
| 2 | `20261022-what-occupies/DECISIONS.md` and `RECORD-PROPOSAL.md` §D, §M | 10-22 | Will's answers D1–D16. DECISIONS.md is stale and not marked |
| 3 | `20261023-carry-forward-plan/PLAN.md` §2 | 10-23 | ordered ruling queue |
| 4 | `20261026-lead-handover/HANDOVER.md` §1 | 10-26 | "Open decisions that are Will's" |
| 5 | `20261026-pictures-for-will/QUESTIONS.md` | 10-26 → 10-27 night | living queue with answers W-031..W-039 written into it |
| 6–16 | `20261027-head-batch/REPORT.md` §3 and `-2` … `-7`, `20261028-head-batch-8` … `-11` | 10-27 → 10-28 | queue items 1–42, spread over 11 files |
| 17 | `20261027-head-consolidated/MEMO.md` | 10-27, addenda 10-28 | one-page picture plus a pointer list to the batch queues |
| 18 | `20261027-lead-handover-2/HANDOVER.md` | 10-27 | "Will's decision queue: items 1–11 in batch 1 §3; 12–20 …" |
| 19 | `20261028-head-morning/MORNING.md` §2 | 10-28 | queue order 1–41 |
| 20 | `20261028-ooda/MEMO.md` | 10-28 | the four-step pick (became W-049) |
| 21 | `20261029-real-text-close/QUEUE-CUT.md` | 10-29 | items 6–41 decided by the head; four core questions Q1–Q4 |
| 22 | `20261029-head-note/NOTE.md` §3 | 10-29 | what waits on Will |
| 23 | `20261029-head2-standdown/STATE.md` | 10-29 | "Questions waiting on Will" |

The three merge records add "left open" lists. Outside `records/`, there are the tracker's issue #9 note (which lists the questions), the questions inside TC-026 and TC-027, and PREDICTIONS §8.

On top of the hubs, **about 39 run folders contain their own section addressed to Will**. Examples are "A line for Will", "Questions for Will", "For Will, in plain words" and "Decisions for Will D1–D7". They appear in anchors, corpus-count, mixed-populations, settler-test, shared-bias, six-looks, squeeze-tolerance, uneven-spacing, counted-calendars, rate-measurability, look-counting-rule, sources-scout, first-real-check, pairwise-reader (three), drawings-in-play, theory-place-fix, register-reconciliation, change-request-advice, protocol-repin, real-motion-scope (8 questions), -v2 (5), direction-check-run §15, second-reader-run §8.8, predictions (§0, §8 and ADVICE §6), ratification-reader §11, identifiability-scope §6, ident-protocol §11, carrier-integration, nlab-references, the six 10-22/23 packets and l2-recovery.

**Consequences:**
- Answers get written back into some of these places (QUESTIONS.md, ident-protocol §11, theory-place-fix item 3) and not others (identifiability-scope §6 still shows the questions unanswered).
- Item 1 above was apparently never answered.
- To know what is open for Will today, a reader must take STATE.md, QUEUE-CUT.md, the tracker and the TC files together.

### 3.5 (Question 5) Corrections are usually recorded in a later folder, and the original is often left unmarked

The project's habit is good inside a folder: the review's findings are applied with inline markers such as [F1], "(corrected after review F3)" or "withdrawn", and many folders keep superseded outputs with suffixes. **Across folders it is inconsistent.**

**Originals left unmarked:**
- `20261024-flow-test/RESULTS.md` still gives the overall answer "no". It is superseded by `20261025-flow-test-rerun` ("yes"), but nothing in the v3 folder says so.
- `20261023-measurement-from-a/PACKET.md`: `20261024-sources-flows` corrected "exact mirror image" to a half-turn and called one transcript line "inaccurate". Neither correction is marked in the packet.
- `20261026-research-packet-review/review.md`: its sentence about #29 ("There are no blur-versus-windows numbers") was flagged stale by pictures-for-will (flag A1) and is not marked.
- `20261022-what-occupies`: the §11 errata are listed only in a later §12, and RECORD-PROPOSAL §F lists FINDINGS passages "not to be cited" without marking them in FINDINGS. DECISIONS.md still shows defaults Will later changed.
- `20261029-predictions/ADVICE.md` still calls the "lean floor" "the strongest candidate". PREDICTIONS §12 demoted it, and ADVICE is not marked.
- `20261028-direction-check-run`: the frozen draw files carry a wrong "NOT_FROZEN" banner, corrected only by a sentence in RESULTS ("That label is wrong").
- `20261029-rival-dynamics`: PROTOCOL §2.9's pooled counts are wrong (34 of 60, not "40 of 60"). The errata sit in §18; §2.9 is unedited, and `report.json` is left with a wrong "incomplete" sentence on purpose.
- `20261028-first-real-check/PROTOCOL.md` never records W-047. Its header still reads conditionally.
- `20261027-neighbour-map`: the recount (20/8 rather than 19/7) is half-applied, so RESULTS contradicts itself. `20261027-anchors`: recheck R1/R2 were applied to DESIGN but not to RESULTS.
- `20261027-lead-handover-2` and `20261027-head-batch-2` both state the 38 MB rule-floor cache is uncommitted, which is wrong.
- `20261028-first-real-check/review93.md` has a hash correction spliced into the middle of the reviewer's text.

**Originals marked well (models to copy):**
- `20261023-where-cells-go/PACKET.md` has appended "Later results (2026-10-26, tracker #31 and #30)" and "Later result (… tracker #38)", ending "The sentences above are left as written."
- `20261022-nlab-prior-art/RESULTS.md` marks each passage "corrected 2026-10-26".
- `20261025-ident-test-v4/RESULTS.md` has an inserted, dated "*Later ruling (2026-10-26, W-032 …)* … The table itself is unchanged."
- `20261027-theory-place-fix` item 3 has "Answered … W-040", with the original kept below.
- `20261027-head-consolidated/MEMO.md` has an addendum naming the superseded sentence. The sentence itself is not marked.

**Errata applied but not rechecked:**
- `20261029-predictions` (17 fixes).
- `20261027-theory-place-fix` R1–R3.
- `20261024-lean-week-facts`.
- `20261026-research-contract` guard A.
- The final wording rechecks of #43, #49, #64, #73 and #76, applied by the head without a further check.
- The q0, q2, q3 and q4 pictures in `20261029-real-text-close` were added after the review.

### 3.6 Further problems, ranked after the five questions

1. **The records are most of the repository and grow fast.** 289 MB of 306 MB tracked, written in eight days. Most of it is generated, regenerable data: synthetic outputs, calibration JSON and check logs. Every clone and every worktree carries it (main, the shared Hermes clone, and the 18 worktrees).
2. **Run folders double as a code and tool location** (checker-scope hook, stepclass88.py, _load.py, build_cache.py, compute_pin.py). That ties the layout of the history to the working of the checks.
3. **Bookkeeping is mixed with deliverables** under one dated namespace: 24 of 116 folders are head notes, batches, merges and handovers. With a 10-day-old project and two heads, there are already two handovers, one stand-down note, three merge records and eleven batch reports, each partly superseded by the next.
4. **Review-only and packet folders scatter one deliverable over two folders.** A reader of `20261026-attraction-map` must know that its review and errata list are in `20261026-research-packet-review`.
5. **Records that cannot be reproduced on this machine alone** (outside node_modules, other worktrees' paths, an untracked cache).

---

## 4. Recommendations, ranked

Each recommendation says what to do and why, and then:
- **Risk**
- **Reversible?**
- **Needs Will's word?** The brief says anything that deletes, moves a carrier, or changes a rule needs his word.
- **What Will would see** afterwards.

**4.1 Add one index file for the run records: `records/runs/INDEX.md`.**

What: one row per folder with these fields:
- date
- slug
- tracker #
- kind (study / protocol / packet / review-only / Lean / ruling application / tooling / advice / bookkeeping)
- status, from one fixed word list: **current**, **in force**, **held** (needs Will), **superseded by `<folder>`**, **history**, **retired** (with the decision that retired it, e.g. QUEUE-CUT item N)
- "cited by" (theory / package / checks)
- "for Will" yes/no

Add a short "Start here" block at the top, listing the 5–10 folders that matter now (3.2). The table in 1.3 above is a first draft of it.

Why: it answers "what matters now?" without reading 116 folders, and it gives the tracker a place to point.
- Risk: it goes stale unless the head updates it at each merge. Make that part of the merge step.
- Reversible: yes (one new file).
- Needs Will's word: no for the file. A sentence in the README saying it must be kept up to date is a small rule change, so tell Will.
- What Will would see: one page, in plain words, with the few folders that matter at the top.

**4.2 Make one front door for Will.**

What: one file, or the tracker's `owner: will` issues (CLAUDE.md tracker rule 7 already says Will's decisions are issues), as the *only* list of what waits on him. Every older hub (3.4 items 1–23) gets a one-line dated note at the top: "Superseded as a list of open questions by `<path>` on `<date>`; answers to items here are recorded in `<path>`." Settle the never-answered 10-22 nine-item list (3.4 item 1) once: ask Will, or record it as dropped.

Why: today there are about 23 hubs plus about 39 per-folder sections, and there is no way to see what is open.
- Risk: low. It needs one pass by the head through STATE.md, QUEUE-CUT.md, the tracker and the TC files.
- Reversible: yes.
- Needs Will's word: yes, because it changes how he is addressed (a working rule).
- What Will would see: one list, each item with a picture and the head's pick, and nothing anywhere else claiming to be his queue.

**4.3 A rule for supersession and correction: mark the original, append-only.**

What: when any later folder corrects, supersedes or retires a result, the original's main file gets a dated line at the very top: "Superseded / corrected by `<folder>` on `<date>`: `<one line>`. The text below is left as written." This is the form `20261023-where-cells-go` and `20261025-ident-test-v4` already use. Back-fill the cases in 3.5. Never rewrite the original text.

Why: today a reader of the original cannot know it was overturned. The flow-test "no" is the clearest case.
- Risk: none to the science; touching old files changes their hashes. Check first that no pin covers them. The research contract's documents pin covers "Markdown outside run folders", so run folders are not pinned, but `stands82.json` and the protocol hashes are.
- Reversible: yes.
- Needs Will's word: yes, as a rule; the back-fill itself follows from it.
- What Will would see: a one-line warning on any old page that is no longer the answer.

**4.4 Stop putting regenerable bulk data in git; give the caches one documented home.**

What:
- (a) A rule in the README: generated data over about 1 MB is not committed. The folder keeps the script, the exact command, the input pins and the output's hash; the data goes to a named cache folder outside git (or, if Will wants it kept, to an archive outside the repository).
- (b) Add `.gitignore` lines for `records/runs/*/work/`.
- (c) Give the sector cache one documented home and one rebuild command (the recipe exists in `20261024-ident-protocol/build_cache.py`). New worktrees then link or rebuild it instead of hand-copying.
- (d) Decide about the 38 MB `scores.json.gz`, which its own record says should not be in git.

Why: 94.5% of the repository is records, and it doubles with every rerun.
- Risk: removing files from the working tree loses nothing (git history keeps them). Only rewriting history would shrink the repository, and that is irreversible and affects Hermes's clone and every worktree. **Do not rewrite history without Will's explicit word**, and probably not at all.
- Reversible: (a)–(c) yes; (d) yes if removal is from the tree only.
- Needs Will's word: yes for (a) and (d); (b) and (c) are the head's call.
- What Will would see: nothing day to day, except that the project stops growing by tens of megabytes per run.

**4.5 Move live code and tools out of run folders.**

What: move `20261027-checker-scope/resolve_external_modules.mjs` to `.github/scripts/` (and update `check_all.py`); `20261028-step-classing/stepclass88.py` to `package/` if it is wanted again (its own RESULTS proposes this); and `build_cache.py`, `_load.py` and `compute_pin.py` to `package/` or `.github/scripts/`. Leave a one-line pointer in the run folder.

Why: a history folder should not break a check if it is renamed.
- Risk: the hash pins on these files in finished protocols. Those protocols are finished, but their hashes are cited, so keep the run-folder copies unchanged and treat the moved copies as new files.
- Reversible: yes.
- Needs Will's word: moving `stepclass88.py` into `package/` needed his word by the records' own terms. The hook move is software only (ratchet, reviewed).
- What Will would see: nothing.

**4.6 Separate bookkeeping from deliverables.**

What: put head notes, batch plans and reports, handovers, stand-downs and merge records in their own place, for example `records/head/<YYYYMMDD>-<slug>.md` as single files and not folders. Keep one current `STATE.md` (the stand-down note's role) that each head updates, and one `records/merges.md` log in place of three merge folders. `records/runs/` then holds only deliverables with a tracker issue.

Why: 24 of 116 folders are not deliverables, and the newest state is spread over five kinds of note.
- Risk: moves break about 15 citations (CLAUDE.md, the stand-down note, five theory citations of head-batch, merge citations in theory). Update the citations in the same commit, or leave pointer files.
- Reversible: yes (git mv).
- Needs Will's word: **yes** (a move, and a change to how the head reports).
- What Will would see: one "where we are" page instead of a trail of notes.

**4.7 Settle the third-party and personal content.**

What:
- The personal gmail address in `20261022-what-occupies/evidence/aggregation-characterization.md`: mask it in the working tree, as the stand-down note's rule 9 intends. History still holds it, so say so to Will.
- The 154 KB YouTube transcript, and the Perplexity and Letta pastes: decide whether to keep them, replace them with a citation and a short summary, or move them out of git.
- The essay text stored three to four times in `20261028-direction-check-run`: keep one copy, or replace it with hashes and the fetch recipe.
- The sources-scout content from sites that bar our crawler (queue item 32, already Will's).

Why: copyright and privacy, and the repository is shared read-only with Hermes.
- Risk: low.
- Reversible: yes in the tree; not in history.
- Needs Will's word: **yes** (deletion of content).
- What Will would see: a short note of what was removed or masked and why.

**4.8 Rewrite `records/runs/README.md` to match what the records actually are.**

What: the README should describe:
- the kinds of folder (1.6), and which files each kind must hold (a protocol has no RESULTS; a review-only folder should not exist, and the review goes with the work);
- one issue per folder, or an explicit file-to-issue map at the top;
- "tracker #N" in every file;
- the folder date as the day opened;
- a RESULTS header whose status line is updated in the commit that changes the status;
- reviewer probes kept as data, with read-only names, never as runnable scripts that write into the folder;
- the data rule (4.4) and the supersession rule (4.3);
- what `records/history/` is for, or folding its one file into the index.

Why: the current seven lines fit 52 of 116 folders.
- Risk: none.
- Reversible: yes.
- Needs Will's word: yes for the rule changes (light; a single "ok").
- What Will would see: nothing, unless he opens it.

**4.9 Small fixes the head can make without Will (bookkeeping only).**

What:
- Correct the stale "uncommitted" and "reviewer to be named" status lines (3.1).
- Correct the two notes that say the rule-floor cache is uncommitted.
- Add the missing "tracker #N" to the head-batch, merge-1, OODA and memo files.
- Fix `20261029-rival-dynamics/RESULTS.md`'s pointer to the missing `rescore-stdout.txt` (renamed `rescore-stdout-v3-build.txt`).
- Note in `20261022-worlds-viewer-cells` that `review-of-branch-tip.md` is the file its RESULTS calls `review.md` (it was renamed because of a case clash with REVIEW.md).

Why: these are false statements in the record.
- Risk: none.
- Reversible: yes.
- Needs Will's word: no.
- What Will would see: nothing.

---

## 5. What I did not read

- **Not read by me in full; read by helper agents.** About 105 folders' Markdown was read by eight helper agents, which returned structured summaries. I verified a sample of their claims myself (those used in sections 3 and 4) and did not re-read every file.
- **Skimmed by the helpers rather than read in full:**
  - `20261022-ratification-reader/PROTOCOL.md` §1–§10 (headings only; §11–§13 and the change log read). PROTOCOL-v1/-v2 headers only. The bodies of the v3–v3.6 rechecks in `review-v2.md`. `probe-verification.md` (first 40 lines and addenda).
  - `20261028-first-real-check/PROTOCOL.md` (first 150 lines, the headings, §2.4–2.5 and the amendment headers; not §2.5(b)–(i), §4.1–§11 or the bodies of A2–A4).
  - `20261028-second-reader-run/DIFF.md` (first 60 lines).
  - `20261028-direction-check-run/format_gate.md` (first 60 lines); `blinding_variants/variant1-6.md` not opened.
  - The generated `report.md` files of ident-test, -v4, -v5 and rival-dynamics (first 40–150 lines).
  - `criteria.md` of the flow tests (headers).
  - In group 5 (prior-art-scan2/3, protocol-repin, real-motion-scope, -v2, register-*, rule-floor, settler-test, shared-bias, six-looks), the helper read with long lines truncated, read predictions files by headings, and read some review finding bodies in part.
  - In group 3, some long paragraphs were read truncated, and `20261027-checker-scope/review.md` only through its headers and verdict lines.
  - `20261022-height-measurement/REPORT.md` (references skimmed).
- **External pastes**: the external pastes in `20261022-pplx-triage/external/` and `20261022-drawing-rule-straight-line/external/` were opened only at their heads. The Schreiber transcript was opened only at its header. Images were not opened.
- **Scripts, data, logs**: for all scripts, JSON/JSONL/gz data, logs, check outputs and `out/`, `outputs/`, `dev/`, `work/`, `pilot/`, `build/`, `mock/` folders, I or the helpers looked at names, heads, sizes and in a few cases hashes. Nothing was run.
- **`20261028-head-morning/audit.md`**: I read its header, verdict, finding headings and recheck, not every finding body.
- **The live tracker** was not read (agents do not write it, and I did not open it read-only either). The tracker numbers in the table come from the files, not from the tracker, so I have not checked that every folder maps to an open or closed issue.
- **`20261028-3d-explorer`** exists only on branch `claude/3d-explorer-33b46c` and was not read.
- **The arkenOS run records** at `/Users/agent/Documents/obelisk/obelisk-repo/.arkenos/runs/` (named by the README as the home of earlier runs) were not read; they are outside this area.
