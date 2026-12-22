# End-to-end reconciliation, 2026-11-10

Read-only against current `main`. Nothing here was applied. No commit, push, or merge. `claims_register.py build` was not run. The one command that rebuilds a register does so in memory and writes only a scratch file outside the repository: `python3 .github/scripts/claims_register.py check --statements`. After that command the register hash was unchanged.

Tree: branch `reconcile/cone-dynamics`, HEAD `5b95917defc3b4305acb8a58ae11164001260cff`, same commit as `main`. The 16 Mac handoff files are staged and uncommitted. This file is the only new document.

## Premise check

The prompt said the Mac branch `neworigin/research/cone-3d-dynamics-20261109` (tip `6266cdf`) is based on `ef50064` and is 4 commits behind. The tip and the base are right. The distance is not.

```text
git rev-parse neworigin/research/cone-3d-dynamics-20261109
6266cdf6c0b64678fe02245f4ff16cb8296b8c64

git merge-base main neworigin/research/cone-3d-dynamics-20261109
ef50064ca57d088cd020e4ff5e088a98cc34bd49

git rev-list --count neworigin/research/cone-3d-dynamics-20261109..main
5
```

`git merge-base --is-ancestor ef50064 neworigin/research/cone-3d-dynamics-20261109` succeeded. The five commits on `main` after `ef50064` are:

```text
260eebb Specify the semantic-compiler contract
b296db0 Carry W-082/W-083 activation ruling and W-073 into carriers
ca8f29b Add ledger reconciliation and span manifest report
da48e2a Fold held-out application experiments into research/experiments/
5b95917 Fix 16 broken links in frozen experiment snapshots
```

The rest of this file uses 5, not 4. The three-dot path gate in Phase A still holds, so the handoff was brought onto current `main` rather than stopped.

There is no top-level `formalization/` directory. The formalization that exists is `theory/formalization/`. Section 4 uses that path.

## 1. Authority inventory

Counts below are from this checkout at `5b95917`. `wc -l` counts every line, including a possible trailing blank; `grep -c .` counts nonempty lines. For the two JSONL files those two numbers match.

### `theory/APPROVALS.jsonl`

`wc -l` = 130. `grep -c .` = 130. All 130 lines parse as JSON. 130 distinct `key` values, no duplicates. Every row has `key`, `verbatim`, `order`, `date`, `binding`, `source`, and `topic`.

`order` runs from 10 to 2400 and the 130 orders are unique, but the file is not strictly increasing. Two steps go backwards: line 34, key `INTERIOR-SCOPE`, order 999, after a row at 1000; line 92, key `W-054-tc`, order 2101, after a row at 2120. The register's notion of "latest" sorts by `(order, key)`, so file position is not chronology.

The rows this reconciliation leans on:

| key | line | `verbatim` (full) |
|---|---|---|
| W-019 | 54 | `activation is what L2 is measuring.` |
| W-027 | 62 | `L2 is a degree` |
| W-038 | 73 | `No` |
| W-050 | 85 | `The second` |
| W-073 | 112 | `Record all nine as proved under their stated assumptions, but not adopted into the theory. Use the existing proof records to retain each result's exact statement, assumptions, source version and verification evidence. Don't imply they've been rechecked under the proof changes currently running. Any later proposal to incorporate one into the theory can come separately, one at a time.` |
| W-082 | 128 | the typed salience / apathy paragraph (see TC-031; not re-quoted here in full) |
| W-083 | 129 | `remember we're not necessarily talking about social systems here. nothing in the theory requires human domain` |

Internal consistency. The file is a consistent ledger of verbatim rulings: it parses, keys are unique, and later carrier edits do not rewrite `verbatim`. Two `binding` paragraphs are stale as descriptions of the tree after later change records. W-050's binding says "No motion rule enters CURRENT-POSITION, RULES or CLAIMS." `theory/CURRENT-POSITION.md` line 275 now carries the hypothesis sentence, added by TC-029. W-082's binding says "The theory text (CURRENT-POSITION.md, THEORY.md) does not yet carry this." TC-031 has since appended the verbatim as a dated note. The binding was true when written. It is not a description of line 110 now. The `verbatim` fields themselves were not edited.

### `theory/CLAIMS.jsonl`

`wc -l` = 285. `grep -c .` = 285. All 285 lines parse. Kind and status, from a direct count of the parsed rows:

| kind | approved | retired | unapproved | total |
|---|---:|---:|---:|---:|
| carrier | 179 | 21 | 1 | 201 |
| conjecture | 2 | 0 | 37 | 39 |
| hypothesis | 0 | 0 | 17 | 17 |
| claim-map | 11 | 0 | 9 | 20 |
| editorial | 6 | 1 | 0 | 7 |
| approval-text | 1 | 0 | 0 | 1 |
| total | 199 | 22 | 64 | 285 |

Every approval key on a row exists in `theory/APPROVALS.jsonl`. No approved or rejected row lacks a key. W-038 and W-050 are the governing key of no row, and neither string occurs anywhere in the file. W-082 and W-083 occur inside the hand notes of CL-038 and CL-039, and are the governing key of no row.

The register is not consistent with a rebuild from the carriers. Section 2 records the 58 differences. It is an index. A row does not establish that a claim is true.

### `theory/CURRENT-POSITION.md`

`wc -l` = 293. This is the approval carrier the register is built from. It is where Will's later sentences were written into the theory text: W-054 on line 35, W-055 on line 273, W-050 on line 275, and the W-082 / W-083 notes appended on line 110 by TC-031 (`status: applied`).

Internal consistency. The file now holds two activation glosses in one place. Line 108 still opens the section from W-019 and W-027. Line 110 still states the earlier explanation and then appends the later ruling as notes. TC-031's own rule was "Old sentences stay." So the file is consistent with that change record, and inconsistent if the lead sentence is read as the latest word on what activation means. Locator drift against the register is in section 2. The file does not itself disagree with W-050: line 275 states the hypothesis and does not adopt a motion law.

### `theory/formalization/SIGNATURE.md`

`wc -l` = 141. Line 3: "Status: every item in this file is PROPOSED. Only Will's words change a status. This draft adds precision, not theory."

Table identifiers matching `^\| (Σ-…) \|`: 74, all unique. Tokens that appear only in prose, not as table rows: Σ-F26, Σ-F27, Σ-F28, Σ-P14. 78 identifiers in all.

The Basis column distinguishes R (content fixed by a ruling; encoding still proposed), O, ADDED, and Gn. That distinction is internally consistent with the PROPOSED header. Σ-F18 is not consistent with W-082 as a lead definition. See section 2.

### `theory/formalization/RULES.md`

`wc -l` = 168. Numbered table rows: 61, all unique: A1–A13, D1–D16, T1–T32.

The title says the encoding was "APPROVED by Will in five items, 2026-10-11, not ratified." The next paragraph says "The encoding itself stays PROPOSED until Will approves it." Both sentences are in the file. `theory/formalization/STATUS.md` then says the blanket PROPOSED headers do not reverse the five-part approval or the later interior adoption. Read together, the encoding has an approval at the scope of those five items and of the interior adoption, and the file status remains PROPOSED. That is one position stated three ways, not three rulings. A10 is withdrawn in place. Several later rows carry dated cell notes, which is why the register builder refuses them (section 2).

### `theory/formalization/ONTOLOGY.json`

`wc -l` = 1615. Parses. `"status": "PROPOSED"`. `"status_rule"` says only Will's words change a status, and that every node, edge, and invariant is PROPOSED. Counts: 42 `node_types`, 54 `edge_types`, 34 `invariants`. A `basis` of R on a node is the file's claim about where the content came from. It is not an approval of the ontology file. Internally consistent as a proposed ontology. Not adopted theory.

### `theory/proofs/claim-map.json`

`wc -l` = 3518. Parses. 33 claims. Status counts: `proved` 27, `encoding_limit` 3, `conditional` 1, `hypothesis_not_asserted` 1, `candidate_not_selected` 1.

`proved` here means the Lean development has a proof under the assumptions named on that claim. It does not mean the result was adopted into the theory. W-073 says that in so many words for nine of them. The map is internally consistent on that reading. It is not aligned with the register: 12 of the 27 proved ids have no register row, and 9 proved ids have a register row whose status is `unapproved` and whose approval key is empty. Section 2 separates those sets.

### `research/operating-state.json`

`wc -l` = 177. Parses. `schema_version` 1, `as_of` `2026-11-09`, `production_ready` false. Eight decisions, each `status: confirmed_direction` and `disposition: integrated`. The evidence paths named on those decisions and on the readiness gates were checked on disk; each exists, including the `.arkenos/runs/20261106-…` files the gates cite.

Readiness gates and their status values, copied from the file:

| id | status |
|---|---|
| current-authority | verified |
| repository-integrity | verified |
| full-history-accounting | open |
| semantic-compiler-contract | verified |
| compiler-implementation | not_implemented |
| recovery-and-portability | unverified |
| operating-burden | unverified |

The file is a consistent direction-and-readiness register. It is not a theory ratification, and its own `scope` sentence says so. The collision with the contract and the system spec is about the word `verified` on one gate, not about a second theory of shared project. Section 2.

### Adjacent authorities this inventory depends on

`research/system-spec.md` names `theory/current.md` and `theory/decisions.md` as the current conceptual account, and names itself as what the research system must support. `theory/current.md` states W-082 and W-083 as the settled activation meaning. `theory/decisions.md` records the same, and records the 2026-11-04 correction that shared project and goal-directedness are fundamental across systems. Those two guides are more current on activation than the lead sentence of CURRENT-POSITION §3. They are guides, not approval carriers. `theory/current-source/SOURCE-MAP.json` is an input the register builder reads. The statement check completed, so that file parsed. It was not re-audited sentence by sentence here.

`research/compiler-contract.md` line 3: "Status: design output, not adopted architecture."

## 2. Known-gap reconciliation

### 2.1 Three state collisions

These are collisions of status words across layers. They are not two Will rulings about one object.

**Shared project.** `research/operating-state.json` decision `direction-fundamentals` is `confirmed_direction`. Its summary: "Shared project and goal-directedness are fundamental across systems; configuration/state non-equivalence is not a discovery; activation is A-salience, not compliance." `research/system-spec.md` line 25 requires the conceptual account to retain shared project, and line 42 requires the mathematical-objects contract to specify objects for it. `research/compiler-contract.md` §3.3, the shared-project row: signature carrier "*none* — `GoalDirected` is primitive and agent-scoped; no project sort/relation is ruled"; status **unresolved**.

Disposition: **justified** as a direction, **unresolved** as a formal object. The confirmed direction says the concept stays in the account. The contract says no sort has been ruled. Treating `confirmed_direction` as a signature theorem would be the mistake. Closing the formal gap is a theory question.

**Composition.** `research/system-spec.md` line 25 says the conceptual account must retain composition. Line 42 says specify objects and relations for composition. `research/compiler-contract.md` §3.3, the composition row: "*none* — `project-composition-question` is an open investigation"; status **deferred**. `research/threads/composition.md` opens with "Status: conditional mathematical probe; semantic correspondence requires review, no ontology adopted."

Disposition: the requirement is **justified**. The formal relation is **candidate** (the probe) and **unresolved** (nothing ruled). The contract's "deferred" and the system spec's "must specify" describe the same gap from the requirement side and the design side.

**Source / IR / view.** Three texts:

- `research/operating-state.json`, gate `semantic-compiler-contract`, status `verified`. The same gate's `next_action` says the design passed review and "The contract adopts no theory, toolchain, backend or dependency."
- `research/system-spec.md` line 16: "No specific source/IR/view authority or backend has been adopted."
- `research/compiler-contract.md` line 3: "design output, not adopted architecture." §3.2 then chooses a concrete model (Markdown source, typed JSON plus Lean as IR, disposable views) inside that design output.

Disposition: **unresolved** as a status word, not as a hidden adoption. `verified` means the design document was written and reviewed. It does not mean the architecture was adopted. The contract and the system spec already say that. A reader who takes `verified` to mean adopted will misread the gate. Fixing the word is bookkeeping. Adopting the architecture would be a separate decision.

### 2.2 Activation wording

W-082 and W-083 are the latest word on what activation means. W-019 and W-027 remain true at their own scope: activation is what L2 measures, and L2 is a degree. They do not state the salience / apathy ruling.

`theory/CURRENT-POSITION.md` line 108:

> Will: "activation is what L2 is measuring." and "L2 is a degree": a system of identical cells at activation x has L2 = x whatever their number. Whether a cell with activation 0 is present in the configuration is open (D13). [W-019; W-027]

Line 110 still begins "The earlier approved explanation is: “L2 is how strongly the system takes A as its reference.”" and then, in the same line, carries `**Note 2026-11-09 (TC-031, W-082):**` with Will's typed paragraph and `**Note 2026-11-09 (TC-031, W-083):**`. TC-031 is `applied`. Its record says "Old sentences stay. Dated notes and register addenda are appended. No statement in `theory/CLAIMS.jsonl` was rewritten."

`theory/formalization/SIGNATURE.md` Σ-F18, the plain-reading cell, still leads with "Activation is what L2 is measuring (W-019) and L2 is a degree (W-027); activation is its magnitude." The same cell then appends the same two TC-031 notes. The Basis cell still says "whether it may be computed from cells is open (D5, "Unsure")" and, later in that same cell, "TC-027 (2026-10-29, W-055, "Keep it given from outside"): D5 answered; received, never computed by the theory, from cells, agents or anything else."

CL-039's statement is the "earlier approved explanation" sentence. It is still on line 110, so a substring check finds it. A rebuild refuses line 110 because of the TC-031 note, and would retire CL-039. Both are the current state. CL-039's governing key is still S41, not W-082.

`theory/current.md` line 21 says "Older carrier prose had not caught up with W-082." That sentence is now overstated. The note has caught up. The lead sentence was left on purpose.

Disposition: **stale-to-flag**. The ruling is in the carrier as a note. The lead citation is the older gloss. Replacing the lead sentence is theory text. TC-031 explicitly did not do it.

### 2.3 Register drift

Command: `python3 .github/scripts/claims_register.py check --statements`. Exit 1. Register not written. `register sha256 after: 8b5bd47635856516a6c73fb6bfc191e95686fc6b566d830ae16bd1c36018114b (unchanged)`.

```text
register theory/CLAIMS.jsonl: 285 rows, sha256 8b5bd47635856516a6c73fb6bfc191e95686fc6b566d830ae16bd1c36018114b
rebuild: 295 rows
FAIL: 58 differences (0 statement, 0 status, 1 approval, 19 gone, 0 returned, 10 added, 0 duplicate, 0 pointer_missing, 28 refused)
```

19 + 10 + 28 + 1 = 58. The prompt's parenthetical (19 vanished, 10 new, 28 refused) is the three large buckets. The 58th difference is the one approval mismatch, which that parenthetical does not name. There are 0 same-id statement differences. "Content-changed" is not a checker category. What moved is which lines the builder will still mint.

Also printed, and not part of the 58: hand-added `tc_applied` on 49 rows, hand-added `tc_note` on 19 rows. Pointer rows H-001 through H-017, all 17, present and not compared.

**1 approval.** CL-206. Register: key `INTERIOR`, quote "this was a valid pass and it belongs in the theory formally". Rebuild: key `W-026`, quote "same cell". The statement is the interior-share sentence. The line now also carries W-026, and the builder takes that tag as governing.

**19 gone** (in the register as a live row; a rebuild would retire it because the carrier line is no longer minted as that row): CL-007, CL-012, CL-016, CL-029, CL-034, CL-035, CL-039, CL-104, CL-166, CL-168, CL-169, CL-178, CL-179, CL-193, CL-194, CL-195, CL-198, CL-208, exterior-links. Each of these still has a hand note (`tc_applied` or `tc_note` or both). They are not ungoverned inventions. They are rows whose cited line the builder now refuses or no longer matches.

**10 added** (a rebuild would mint them; the register has no such row):

| label | kind | what the checker said |
|---|---|---|
| `theory/CURRENT-POSITION.md:31` (would be numbered CL-210) | carrier | approved under S54; the register already holds CL-009 (retired), CL-190 (retired), CL-193 (approved) on that line |
| attraction | claim-map | unapproved |
| cell-admissibility | claim-map | unapproved |
| cell-rules | claim-map | unapproved |
| cells | claim-map | unapproved |
| heredity | claim-map | unapproved |
| never-raises-instances | claim-map | unapproved |
| reach-in-sweep | claim-map | unapproved |
| wedges | claim-map | unapproved |
| week-facts | claim-map | unapproved |

Those nine claim-map ids are `proved` in `claim-map.json`. The checker would add them as unapproved, which is the right adoption status. They are not the W-073 nine.

**28 refused** (tracker #68: the builder will not mint a row). 27 carrier lines and 1 claim-map row.

Carrier lines: `theory/CURRENT-POSITION.md` 25, 27, 35, 37, 49, 69, 77, 91, 100, 102, 110, 140, 273, 275, 277, 279, 283. `theory/formalization/RULES.md` 26, 29, 51, 52, 139, 143, 144, 158, 159, 162. The claim-map row is `exterior-links`, refused because it is bound to RULES.md lines 139, 143, and 144.

Line 140 is the W-038 sentence ("would be approved under W-038"). Line 275 is the W-050 sentence ("would be approved under W-050"). Line 110 is the activation paragraph ("would be approved under S41", and the refusal reason is the TC-031 note plus the W-082 and W-083 tags). The builder refuses a line that carries a dated note, a change-record reference, or more than one W-tag, or that sits where a row was retired by hand. That is why sentences Will has already ruled never become rows.

**71 incomplete register rows.** Re-checked at this HEAD, not copied from `research/proposals/reconciliation-2026-11-09.md`. That earlier inventory said it was taken at `260eebb`. Theory changed after `260eebb` in `b296db0` (TC-031). `git diff ca8f29b..HEAD -- theory/` is empty, so the tree this file was committed into already included TC-031. The 71 were re-tested anyway.

Rule used: for each of the 285 rows, take the primary stored locator (first carrier with a path, else a location or source that has a line). The row is incomplete when the path does not resolve, or there is no integer line range, or the collapsed statement is not a substring of the collapsed cited line (`**` and backticks stripped). Result: the same 71 still fail. None of them newly pass.

The 71 are:

- 39 conjecture rows, C-001 through C-039. The stored line is line 1, the title. The statement is the body. For the files whose body is a short paragraph, a search finds statement-like text at line 16 or nearby (C-036 at line 28, C-037 at line 18, C-038 at line 20, C-039 at line 22). The register still points at line 1.
- 17 hypothesis rows, H-001 through H-017. Each `source.path` is `../experiments/register/hypotheses/H-00N-….md`. That path is outside this repository. `claims_register.py` already says a rebuild would retire them and that keeping or retiring them is Will's decision.
- 14 carrier-side rows whose cited line does not state the stored sentence: CL-006 (`CURRENT-POSITION.md:25`), CL-007 (`:27`), CL-009 (`:31`), CL-011 (`:35`), CL-032 (`:85`), CL-087 (`:273`; the sentence `No formula is selected.` is at line 132 and again at line 281), CL-088 (`:273`; the stored sentence was not found as a substring of any current CURRENT-POSITION line), CL-089 (`:277`; sentence now at 285), CL-090 (`:279`; sentence now at 287), CL-091 (`:281`; sentence now at 289), CL-182 (approval carrier is `theory/APPROVALS.jsonl` with no line; the THEORY.md location 369 is a different sentence), CL-184 (`theory/THEORY.md:59`), CL-194 (`CURRENT-POSITION.md:35`), CL-198 (`CURRENT-POSITION.md:275`; the geometric-state-space sentence is now at line 283).
- `full-cone-versus-bounded-solid`. Register status approved under W-001, map status `proved`. The stored locator has no line range.

14 + 39 + 17 + 1 = 71.

A stricter substring pass, which also treats "no line range" on the nine W-073 claim-map rows as incomplete, counts 103. That larger number is a different rule. The 71 above is the set that matches the known gap, re-confirmed. The nine W-073 rows are handled separately just below. They have a home in the map. Their register status is the adoption status. They are not missing.

**9 proved-but-unapproved proofs.** These are the nine W-073 names, and they are exactly the nine claim-map rows whose map status is `proved`, whose register status is `unapproved`, and whose approval key is null: `boundary`, `circle-segment`, `lipschitz`, `rel-departure`, `aperture`, `arrangement`, `diminishing-returns`, `rel-departure-recovery`, `finite-sandwich`. Each row's `note` copies W-073's verbatim. W-073 is not stored as the approval key, which is right: the ruling is "proved, not adopted," and an approval key would read as adoption. They are Lean proofs under stated assumptions. They are not adopted theory. They have not been rechecked under later proof changes; W-073 says not to imply that they have.

They are not the nine proved ids in the "added" list. Those nine (cells, cell-rules, week-facts, never-raises-instances, heredity, cell-admissibility, wedges, attraction, reach-in-sweep) are also `proved` in the map and have no register row at all. A rebuild would add them as unapproved.

Three further proved ids have no row of their own and are not in the "added" list: `e7a-gap-distance`, `e7c-room-hemisphere-slices`, `e7d-cone-dual-slope`. `theory/claims-bindings.json` says so on purpose: "No carrier section states it; the record C-008 links this id in its header claim-map field, and its register row carries the link." C-008 is approved under W-012, and its `claim_map` field is exactly those three ids. `header-status` is `encoding_limit` and the binding says it is not a theory claim.

**W-038 and W-050, in the text, no row.**

`theory/CURRENT-POSITION.md` line 140: `A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "No"). [W-038]`

`theory/CURRENT-POSITION.md` line 275: `The theory itself does not say how cells move. That cells move down the slope of the extra room around the cone is a hypothesis under test, not a claim of the theory (Will: "The second"). [W-050]`

`theory/APPROVALS.jsonl` line 73 is W-038, verbatim `No`. Line 85 is W-050, verbatim `The second`. Neither key governs a register row. The statement check lists both lines under refused, not under added: the builder sees the sentence and refuses to mint it. `theory/THEORY.md` line 59 ends with "Nothing here selects a law of motion (W-050)." That is a pointer, not a second statement of the hypothesis.

Disposition: **unresolved** as register rows, **justified** as carrier text. The sentences are already the theory's text. The missing rows are an index gap caused by the refusal guard, not a missing ruling. W-050 must stay a hypothesis under test. A row for it, if one is ever minted, has to say that. It must not say the motion law is a claim.

### 2.4 Dangling `See the source:` pointers

`rg -c 'See the source:' theory` sums to 51 matches in 22 files: 21 conjecture files, one each, and 30 lines of `theory/CLAIMS.jsonl`.

The 21 files, every one at line 16:

`C-014`, `C-015`, `C-016`, `C-017`, `C-018`, `C-019`, `C-020`, `C-021`, `C-022`, `C-023`, `C-024`, `C-025`, `C-026`, `C-027`, `C-028`, `C-029`, `C-030`, `C-031`, `C-032`, `C-033`, `C-034`.

The 30 register lines: 243–263 (C-014 through C-034, the same pointers copied into the row) and 275–283 (H-007 through H-015).

21 + 21 + 9 = 51. Unique target strings: 29. Every target is under `oversight/…` or `~/.hermes/cleanup-receipts/…`. There is no `oversight/` directory in this checkout. `oversight/research/obelisk/CONJECTURE.md` and `oversight/ideate/2026-09-18-obeliscal-semantics.md` are absent. `theory/sources/kant-20261012/dialogue/VISIBLE-TURNS.jsonl` is absent, which is the file the three Kant pointers name.

One namesake exists and the pointer does not use it. C-016 cites `oversight/research/obelisk/sources/six-lanes-20260924/{ANCHORS.md,DISPOSITION.md}`. This repo has `theory/sources/six-lanes-20260924/ANCHORS.md` and `DISPOSITION.md`. The cited path still does not resolve. The in-repo files were not byte-compared to a missing oversight original, so they are a possible retarget, not a resolution.

Disposition: **unresolved** as links. The conjecture files are records of open questions, not adopted claims (39 of 39 are in the incomplete-locator set; 37 are `unapproved`). The pointers document where the record was seeded. They do not make the missing files part of current theory.

C-007 and C-011 use "See the source." without a colon, so they are outside the 51. They are dangling in the same way. C-007's statement is "Extension E6. See the source." Its Location line names `oversight/research/obelisk/research-20261012/EXTENSIONS.md` section E6. That path is absent. C-011's statement is "Strong unproved implications. See the source." Its Location line names an oversight `CURRENT-POSITION.md` line 263. The in-repo line that says the same thing is `theory/CURRENT-POSITION.md` line 263: "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source. Their mapping remains unresolved."

## 3. Mac cross-check

The dossier is `research/handoffs/cone-dynamics-20261109/`, staged from `6266cdf`. It says it cites Obelisk at HEAD `ef50064`. `git diff --stat ef50064..HEAD -- theory/proofs/lean` is empty (`wc -l` of that stat is 0). The current Lean tree and the tree the Mac read are the same bytes. A citation that resolves here resolved there. The five later commits did not move these lines. What the five commits did change is the carrier: W-082 / W-083 notes, W-073 notes, the contract, the experiments fold, and link repair. The dossier does not know those commits.

Labels in the dossier, from `DYNAMICS-SPECIFICATION.md` line 5: "[M] proved (in UNIFIED, or in Obelisk's Lean at `ef50064`); [N] checked numerically only; [R] a reading." UNIFIED is `proofs/UNIFIED-MODEL-20261109.md`, a prose argument. An [M] that cites UNIFIED is a prose proof. An [M] that cites `Obelisk/*.lean` is a Lean theorem. A passing Python test is neither. On this machine, `python3 -B -m unittest test_cone_3d_law` from the `py/` directory reported `Ran 9 tests in 2.566s` and `OK`. Those nine tests check the candidate law's own code. They do not check Lean, and they are not evidence about a real system.

### W-050

Must remain a hypothesis under test. The dossier says so, in the places that govern the package:

- `START-HERE.md` line 14: the theory does not say how cells move, and a law of motion is a hypothesis under test, and everything in the package is offered on that footing.
- `DYNAMICS-SPECIFICATION.md` line 5: "On W-050's footing the whole law is a hypothesis under test. It is not a claim of Obelisk's theory."
- `CONJECTURE-RESOLUTIONS.md` lines 7 and 13 and 23–27: "resolved" means proved under the law, and "does not mean that Obelisk's record changes status." The table marks W-050 "consistent; not tested on data."
- `UNIFIED-MODEL-20261109.md` line 1051: "Consistent with W-050 as a hypothesis; not a claim of the theory, not tested on data."

The citation `theory/APPROVALS.jsonl:85` is the W-050 row. Verbatim is `The second`. That citation resolves. The dossier does not promote the law into the theory. Disposition of this one claim: **justified**. The law stays a candidate.

### C-036

Record: `theory/conjectures/C-036-quiescence-is-maintained-configuration.md`. Header `status: open`, `lean: []`. Line 20 is Will's sentence, and the dossier cites that line correctly: "Option A is the right answer. people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down."

The file's own proof status (line 41): "Part 1 follows from the carriers. Parts 2–4 are conjectures; no Lean."

The dossier (`CONJECTURE-RESOLUTIONS.md` line 17, `DYNAMICS-SPECIFICATION.md` line 112, UNIFIED line 1055): parts 1, 2, and 4 [M]; part 3 not modelled.

Part 3 "not modelled" matches the record. Parts 2 and 4 marked [M] do not match "no Lean." The [M] is a property of the candidate clock (no moment ticks, so places stay bitwise fixed; fatigue relaxes per the dossier's Ruling 1), shown by Python tests C3D4 and C3D5 and argued in prose. It is not an Obelisk proof, and it is not adoption of C-036. Part 1 in the conjecture is a reading of the carriers (nothing in the carriers relaxes a quiet configuration to the cone). The dossier's quiet-freeze is a stronger, law-specific claim.

Disposition: part 3 **justified** as not modelled. Parts 1, 2, and 4 **candidate**. The [M] label overclaims relative to the conjecture file.

### C-035, C-037, C-007, C-011

| id | record now | dossier label | what holds |
|---|---|---|---|
| C-035 | `status: open`, `lean: []`. Part 1 is "a conditional result from the literature, not proved here." Parts 2 and 3 are conjectures. A draft at `theory/formalization/draft/StateProbability.lean` is named; it is not the current `theory/proofs/lean` library. | [M] that configuration is a function of state; [N] that a quadrant record is not first-order Markov (`CONJECTURE-RESOLUTIONS.md` line 16; UNIFIED line 1054). | The [M] is true inside the candidate law by how that law defines state. It is not the conjecture's part 1, and it is not a Lean proof of C-035. The [N] is a numerical check of one record (0.868 vs 0.009 in UNIFIED §8.4). **Candidate.** |
| C-037 | `status: open`, `lean: []`. Part 1 is an application form on a fixed ray, and the file itself says that form is superseded: A10 is withdrawn, height and direction may differ between moments. Parts 3–5 are conjectures. The synthetic run in the file is "exploratory, not a lab result." | Partly [N]. Part 1's oscillating departure "not represented" (`CONJECTURE-RESOLUTIONS.md` line 18; UNIFIED line 1056; `DYNAMICS-SPECIFICATION.md` line 154). | "Not represented" matches the law they wrote (setpoint distance only closes). The conjecture's part 1 was already an old encoding. **Candidate.** The dossier's fixed-θ cells are a further restriction the theory does not make. |
| C-007 | `status: open`, `lean: []`. The statement is only "Extension E6. See the source." The oversight path does not resolve. | [N], not proved, winding number not computed (`CONJECTURE-RESOLUTIONS.md` line 14; UNIFIED line 1052). | The [N] is the right strength. The text they treat as E6 is `origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md` line 196, which is the heading "E6. Directional circulation as winding around the axis." The next lines are marked PROPOSED and talk about expressions traveling around the axis. That file is a 2026-10-11 proposal, not the current conjecture statement, and not a Lean theorem. `VERIFICATION.md` lines 69–73 already says the official pointer is not in the repository and that the 2026-10-11 copy is what they cited. **Candidate**, and the substitute source is **stale** relative to TC-020's unit. |
| C-011 | `status: open`, `lean: []`. Statement: "Strong unproved implications. See the source." In-repo carrier, line 263: mapping "remains unresolved." | [N] for circulation; [M] for "motion by construction" (`CONJECTURE-RESOLUTIONS.md` line 15; UNIFIED line 1053). | The [N] matches "unproved." The [M] means the candidate law moves cells in depth by its own level-motion rule. That is construction of a hypothesis, which is what W-050 requires, not a proof that the theory has this motion. **Candidate.** |

### Lean citations

Resolved against `theory/proofs/lean/Obelisk/` at this HEAD, which is byte-identical to `ef50064`. A second tree, `theory/proofs/lean/history/2026-10-29-canonicle-originals/Obelisk/`, has the same filenames and different text at the same line numbers (`Geometry.lean:179` there is a volume equation, not `def cone`). The citations below are the live `Obelisk/` files, which is what the dossier's paths name.

| citation | line in the current file | resolves |
|---|---|---|
| `Geometry.lean:179` `cone` | `def cone : Set Point := {p \| 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1 - p.2}` | yes, the unit cone the dossier describes |
| `Interior.lean:189` `slab` | `def slab : Set Point := {p \| 0 ≤ p.2 ∧ p.2 ≤ 1}` | yes |
| `Interior.lean:1403` `shadowOf` | `def shadowOf (p : Point) : Set Point := convexHull ℝ ({p} ∪ cone)` | yes, the tent |
| `Wedges.lean:139` `wedge` | `def wedge (p : Point) : Set Point := {y \| (1 - p.2) * ‖y.1‖ < inner ℝ y.1 p.1}` | yes |
| `Wedges.lean:197` `halfWidth` | `def halfWidth (p : Point) : ℝ := if ‖p.1‖ ≤ 1 - p.2 then 0 else Real.arccos ((1 - p.2) / ‖p.1‖)` | yes. The comment above it says ADDED, an application-verification encoding |
| `Wedges.lean:211` `mem_wedge_iff_angle` | `theorem mem_wedge_iff_angle … (hp : p.2 ≤ 1)` | yes. Hypothesis is height at most 1, as the dossier says |
| `Wedges.lean:261` `WedgesApart` | `def WedgesApart (p q : Point) : Prop := halfWidth p + halfWidth q ≤ angle p.1 q.1` | yes. Negation is angle strictly less than the sum of half-widths, as `START-HERE.md` line 42 says |
| `Wedges.lean:263` `wedgesApart_comm` | `theorem wedgesApart_comm` | yes |
| `Wedges.lean:268` `wedge_inter_wedge_eq_empty` | `theorem wedge_inter_wedge_eq_empty … (hp : p.2 ≤ 1) (hq : q.2 ≤ 1)` | yes |
| `Wedges.lean:280` `inter_subset_cone` | `theorem inter_subset_cone` | yes |
| `Wedges.lean:420` `unionGap` | `def unionGap` | yes |
| `Wedges.lean:442` `unionGap_union` | `theorem unionGap_union` | yes, under slab membership, apart wedges, and finite volume |
| `CircleSegment.lean:28` `segA` | `def segA (h d : ℝ) : ℝ := (1 - h) / ((1 - h) + d)` | yes |
| `CircleSegment.lean:632` `interior_share_single` | `theorem interior_share_single (p : Place) (_hp : p.Outside) (hh : p.height < 1) (hd : 0 < p.departure)` | yes. The formula equals `(α − sin α cos α) / π` when `α = arccos(segA)`, under those hypotheses. It is not an unconditional identity, and it is one of the nine W-073 results: proved, not adopted |
| `DynamicsCertificate.lean:85` `positive_gap_barrier` | `origin/origin-2026-09/founding-downloads/Archive/obelisk-proof-2026-09-20_072235/workstreams/17-dynamics-certificate/DynamicsCertificate.lean` line 85, `theorem positive_gap_barrier` | the name is at that line. The theorem is not about cells or setpoint distance. It is an ODE lemma: if `dq/dt ≥ −k q` on a finite interval and `q(a) > 0`, then `q` stays positive. There is no `positive_gap_barrier` under `theory/proofs/lean`. `START-HERE.md` line 47 attributes to this theorem the sentence "The setpoint distance stays positive for every finite number of moments." That sentence is the dossier's application of the lemma inside the candidate law (Python test C3D5), not the theorem's statement |
| `EXTENSIONS.md:196` | the origin 2026-10-11 copy, heading of E6 | the heading resolves. The official C-007 path does not. See the C-007 row |
| `CURRENT-POSITION.md:263` | the unproved-implications sentence | yes |
| `C-036` file line 20 | Will's Option A sentence | yes |
| `APPROVALS.jsonl:85` | W-050 | yes |

`halfWidth` equals `arccos(segA h d)` only when departure is `axisDist − (1 − h)`. That is `Place.departure` in `Geometry.lean` lines 48–56 (`coneRadius (h) := 1 - h`, `departure := axisDist - coneRadius height`). The equality is that definition, not a theorem named `halfWidth_eq_arccos_segA`. The Python tests check the equality in the dossier's own coordinates.

Other paths UNIFIED cites at its close (`design/PROGRAM-DESIGN.md:201`, `records/runs/20261028-direction-check-run/RESULTS.md:469`, `research/threads/measurement.md:41`, `research/threads/mechanisms.md:30`, `sources/primary/later-current-position.md:259`) exist and have text at those lines. They are not Lean theorems. `design/PROGRAM-DESIGN.md:201` is a paragraph about height and falsifiability, not a dynamics theorem.

### Where the dossier assumes a theory this tree no longer leads with

The geometric definitions it cites are still in the tree, at the cited lines, with the hypotheses above. These assumptions are not:

1. **Agent definition, `proofs/PROOF-DYNAMICS.md` line 38.** "Obelisk's definition, adopted: an agent is a cluster of content whose expressions form a pattern with a reference state as an attractor." Current line 35 of CURRENT-POSITION, under W-054: an agent "is not itself a cell" and "is not one cell and not a cluster of cells." The quoted definition is the pre-W-054 wording. It does not hold.
2. **Fixed azimuth.** `CONJECTURE-RESOLUTIONS.md` on C-007: "a cell's θ never changes." W-024 and W-025, carried in the theory, say direction and height may differ between moments. A law may hold them fixed as a candidate. The theory does not.
3. **Activation computed from firing.** `PROOF-DYNAMICS.md` line 33 defines a moment as `ds = (k₀ + k₁·activation) dt`. UNIFIED line 1296 cites W-082 and then says "in the field law it is the units' firing," while noting W-055 gives L2 from outside in the minimal law. Current line 273: "whether L2 may be computed from cells is answered (Will, "Keep it given from outside", W-055). … the theory's L2 is the value it supplies." Σ-F18's basis says the same. Identifying activation with firing is a candidate the ruling does not allow into the theory.
4. **Exchange rule as the theory's rule.** `START-HERE.md` line 43: "the exchange graph is derived from Obelisk's geometry, not chosen." `WedgesApart` is marked ADDED in the Lean file. CURRENT-POSITION line 277: the drawing rule stays unselected; four drawings remain in play (W-040); the tent is the working default (W-031), not the selected rule. Using the tent to decide who exchanges is a candidate drawing, not a theorem that the theory has chosen dynamics.
5. **`positive_gap_barrier` as a cell theorem.** Covered above. The archive lemma is real. The setpoint sentence is not what it says.
6. **E6 as the text of C-007.** The current record is a pointer. The 2026-10-11 page is a proposal about expressions, from before the cell ruling.
7. **Pin `ef50064` and paths under `/Users/wrm/Developer/`.** Lean bytes match. The carrier, the contract, and the activation notes do not; those landed in the five later commits. The absolute paths are the Mac's machine. They are not paths on this checkout.

What still holds: W-050 as the footing; the cone, slab, tent, wedge, half-width, and circle-segment citations at the lines above, under their hypotheses; C-036 part 3 not modelled; C-007 and C-011 not claimed as Lean proofs; the whole package labeled a hypothesis. What does not hold: the old agent sentence, activation-as-firing as theory, a selected exchange rule, and the archive lemma as a theorem about setpoint distance.

## 4. Line-level sweep

Method. `git ls-files theory research records` at this HEAD: 10307 tracked paths (313 theory, 516 research, 9478 records). Classification is by corpus, then by the files that claim to be current. Historical corpora named in the prompt are not rewritten and are not re-litigated line by line. A line is **justified** when it is one of the authority files in section 1, or a change record or binding that those files already cite, or a held historical corpus kept as history. It is **candidate** when it offers a definition, law, or proof the authority files have not adopted. **Stale** when it states an older wording as current. **Unresolved** when the authority files say the question is open. **Superseded** when a later file is the one the tools actually read.

### Held corpora, classified as history

| corpus | tracked files | standing |
|---|---:|---|
| `research/experiments/` | 446 | historical / held. Includes frozen snapshots. `5b95917` repaired links inside them. Not current theory. |
| `research/handoffs/` | 16 | the Mac dossier staged in this branch. Historical handoff. Section 3. Not adopted. |
| `research/run-reports/` | 1 | historical. |
| `origin/` | 517 (separate count, `git ls-files origin`) | founding and archived material. Not a current authority. The September `DynamicsCertificate.lean` and the 2026-10-11 `EXTENSIONS.md` live here. |
| `.arkenos/` | present on disk, gitignored | machine-local evidence. Operating-state cites specific run files; those cited files exist. Not a second theory. |
| `records/runs/` | 9226 | run records. Evidence when an approval names one. Not instructions. |
| `records/recovered/` | 36 | pre-reset recovery. Historical. |
| `records/tracker/` | 213 | tracker snapshot. Not theory. |
| `records/history/` | 1 | historical. |
| `theory/sources/` | 109 | archived sources and reconciliation maps. Several are explicitly archives (`ARCHIVED-HERE.md`). Not current claims. |
| `theory/history/` | 1 | superseded position text. |
| `theory/proofs/upstream/` | the frozen original formalization bytes. `theory/formalization/STATUS.md` says so. |
| `theory/current-source/s53/` and `theory/current-source/history/` | earlier editions of the position. Superseded by `theory/CURRENT-POSITION.md`. |

`records/WILLS-WORDS.md` says it is a record, not a set of rules, and that where it and `theory/APPROVALS.jsonl` differ, the approvals file governs. Justified as a record. Not an authority.

`records/hermes-comments/` is the comments log named in the old working agreement. Not theory.

### `theory/` outside the eight authority files

| path | class |
|---|---|
| `theory/current.md`, `theory/decisions.md` | justified as the guides `system-spec.md` names. `theory/current.md` line 21 is stale about the carrier not having caught up (section 2.2). |
| `theory/THEORY.md` | editorial explanation. Its header says it is not approval of new definitions. Line 59 still carries the pre-W-054 agent sentence and then a TC-026 note that answers it. Register locations that point into this file are widely stale (section 2.3). Candidate relative to the carrier, not a second authority. |
| `theory/claims-bindings.json` | justified as the register builder's binding file. It is why e7a/e7c/e7d and `header-status` are not minted as their own rows. |
| `theory/changes/` (34 files, including TC-031) | justified as change records. A TC is not itself a claim. TC-031 is applied and is the reason line 110 and Σ-F18 look the way they do. |
| `theory/conjectures/` C-001–C-039, plus README and template | unresolved records. 37 unapproved, 2 approved (C-001, C-008) with locators that still fail the line test. C-035–C-039 carry their own "not a lab result" or "no Lean" limits. |
| `theory/proofs/lean/` | the Lean development the claim map describes. A `proved` entry is a conditional mathematical result. It is not adoption, and it is not empirical support. This is the tree citations must use. |
| `theory/proofs/claim-map.json` | authority, section 1. `theory/proofs/CLAIM-MAP.md` is the prose companion. |
| `theory/formalization/SIGNATURE.md`, `RULES.md`, `ONTOLOGY.json` | authority, section 1, with the status tensions named there. |
| `theory/formalization/STATUS.md`, `GAPS.md`, `REVIEW.md`, `LEAN.md`, `SYNTAX.md`, `TRACE.md`, `ONTOLOGY.md` | companion notes from the 2026-10-11/12 formalization. GAPS.md is the pending-choice list the contract points at. Not a second signature. |
| `theory/formalization/lean/` | superseded. Seven files that also exist under `theory/proofs/lean/` differ in bytes (`Obelisk.lean`, `Core.lean`, `Geometry.lean`, `Interior.lean`, `Model.lean`, `Residual.lean`, `StateLaw.lean`). Forty-nine files exist only under `theory/proofs/lean/`, including every cell-era module and `Wedges.lean`, `CircleSegment.lean`, and the nine W-073 modules. A citation that hits `theory/formalization/lean` is the old tree. |
| `theory/formalization/draft/` (`StateProbability.lean`, `StateKernel.lean`, `L2.lean`, `Nested.lean`, `Controller.lean`) | candidate drafts. C-035 names `StateProbability.lean` as a bounded example, not a proof of the conjecture. |
| `theory/PROOFS.md`, `theory/proofs/README.md`, `REPRODUCTION.md`, `PROVENANCE.md`, `BUILD-RECEIPT.md` | justified as the proof entry. They say a passing Lean build is not empirical validity and not ratification. |
| `theory/READING-PATH.md`, `README.md`, `REFERENCES.md`, `CONNECTED-RESEARCH.md`, `RESEARCH-INTEGRATION.md`, `RECONCILIATION-20261020.md` | navigation and the 2026-10-20 reconciliation. Historical relative to this file and to `research/proposals/reconciliation-2026-11-09.md`. Not current claims. |
| `theory/current-source/CLAIMS.jsonl`, `RULINGS.jsonl`, `PRESERVATION.json`, `SOURCE-MAP.json` | source-identity inputs. `SOURCE-MAP.json` is on the register builder's read list. They are not the live register (`theory/CLAIMS.jsonl` is). |

### `research/` outside the held corpora

| path | class |
|---|---|
| `research/system-spec.md` | justified as the requirements baseline. It does not adopt a compiler architecture. |
| `research/compiler-contract.md` | candidate design output. Header says not adopted. §3.3 is the honest gap table for composition and shared project. |
| `research/operating-state.json` | authority, section 1. |
| `research/operations.md` | operating rules for the research system. Not theory. |
| `research/registry.json` | investigation registry. System-spec says it is not a theory authority. |
| `research/architecture.md`, `research/programme.md` | superseded. Operating-state marks both `historical_proposal`, superseded by `system-spec.md`. |
| `research/instrument-coverage.md`, `research/test-discovery.md` | instrument scope. A passing fixture is not theory. |
| `research/history/` | session ledger. Open gate `full-history-accounting` is still `open`. Unresolved as a completeness claim. |
| `research/threads/` (`composition.md`, `geometry.md`, `measurement.md`, `mechanisms.md`) | candidate investigations. Composition is the probe §3.3 defers. |
| `research/proposals/carrier-catch-up-2026-11-09.md` | the draft TC-031 applied. The applied record is `theory/changes/TC-031-carrier-catch-up.md`. The proposal is the draft, not a second authority. |
| `research/proposals/reconciliation-2026-11-09.md` | the prior span inventory. Its header says `260eebb`. The 71 incomplete rows still fail at this HEAD (section 2.3). It is an inventory, not an adoption. |
| `research/proposals/experiments-fold-in-inventory-2026-11-10.md` | inventory of the experiments fold. Not theory. |
| `research/arkenos-reviews/` (31 files) | reviews and deep passes. Advice and audit, not approval. `theory/decisions.md` points at some of them as evidence of directions, which does not adopt their reconstructions. |
| `research/README.md` | navigation. |

`package/`, `tools/`, and tests are software. A green test is a software check. It is not a claim of the theory. This pass did not re-run `make check`.

## 5. Gap-to-action

Each item is unresolved in the sense that the tree does not yet have one status for it. "Mechanically" means the sentences and rulings already in the authority files are enough to fix the index or the label, without a new theory sentence. "Will" means the theory text, or what counts as adopted, has to change, and that is his.

1. **Activation lead sentences** (`CURRENT-POSITION.md` line 108 and the start of line 110; SIGNATURE Σ-F18's first gloss). The W-082 / W-083 notes are already applied. Replacing the lead gloss is a change to theory text. **Will.** Flagging it, which is what TC-031 chose by keeping the old sentence, is already done.

2. **W-038 and W-050 have carrier sentences and no register rows.** The builder refuses lines 140 and 275. Minting a row that copies the existing sentence, with W-050 marked hypothesis-under-test, is index repair of text TC-029 already applied. **Mechanical**, once someone decides the refusal guard may be satisfied without rewriting the sentence. Adopting any motion law is **Will**, and is not this item.

3. **The 58 register differences.** Zero of them are same-id statement edits. They are refused lines (28), rows a rebuild would retire (19), rows a rebuild would add (10), and CL-206's approval key (`INTERIOR` vs `W-026`). Re-pointing locators and recording the builder's refusal list is **mechanical**. Choosing whether CL-206 is governed by the interior adoption or by W-026 is a reading of an already-approved line; it should be checked against the line before anyone treats W-026 as the new governing key. **Mechanical to list, Will if the governing key is actually changed.** Do not run `build` while refused lines exist: the script writes nothing in that case.

4. **The 71 incomplete locators.** The 14 carrier rows are moved or overwritten lines; the sentences that moved (CL-087, CL-089, CL-090, CL-091, CL-198) have known new line numbers. Re-pointing those is **mechanical**. The 39 conjecture rows point at the title instead of the body. That is a convention fix, **mechanical**, unless someone uses it as an occasion to rewrite the conjectures. The 17 hypothesis rows point outside the repository. Keeping or retiring them is already recorded as **Will's** (the register script says so). `full-cone-versus-bounded-solid` needs a line range stored on the row. **Mechanical.**

5. **Nine W-073 results.** Already ruled: proved under their assumptions, not adopted, one at a time if ever. The register rows match that. No action adopts them. Incorporating any one is **Will.**

6. **Nine proved cell-era claim-map ids with no row** (the "added" nine: cells, cell-rules, week-facts, never-raises-instances, heredity, cell-admissibility, wedges, attraction, reach-in-sweep). Adding them as unapproved rows would match the map and W-040 (drawings not selected). **Mechanical** as index repair. Selecting a drawing, or treating `WedgesApart` as the theory's exchange rule, is **Will.**

7. **e7a, e7c, e7d.** C-008 already links them under W-012. No separate row, by the binding. Leave them. **Justified.** A separate row would be optional bookkeeping, mechanical, and is not required to make the link true.

8. **Shared project as a formal object.** The direction is confirmed. The signature has no project sort. Specifying one is theory. **Will.** The contract row can stay `unresolved` until then. **No mechanical close.**

9. **Composition as a formal object.** Same shape. The thread is a conditional probe with no ontology adopted. Adopting a composition relation is **Will.** The probe can stay a candidate.

10. **`semantic-compiler-contract` gate word `verified`.** The contract and the system spec say the source/IR/view design is not adopted. The gate's own next-action says the contract adopts nothing. Renaming or glossing `verified` so it cannot be read as adoption is **mechanical**. Adopting that architecture is **Will.**

11. **`See the source:` , 51 occurrences, 29 targets, none resolving.** Plus C-007 and C-011's colon-less pointers. Retargeting C-016 at `theory/sources/six-lanes-20260924/` is possible only after a byte comparison this pass did not do. **Mechanical** to mark the pointers unresolved, which they already are by failing. Recovering the oversight and Hermes archives is not a theory edit, and it is not authorized by this reconciliation. **Leave the historical corpora in place.**

12. **`theory/formalization/lean/` versus `theory/proofs/lean/`.** The second is the live tree. The first is a partial older copy, 7 files differing, 49 files missing. Pointing readers and citations at `theory/proofs/lean/` is **mechanical**. Deleting the old tree is not part of this pass.

13. **`theory/current.md` line 21.** One sentence, now overstated. Updating a guide to say the note landed and the lead sentence was kept is a guide edit, not a new ruling. **Mechanical**, and only if a later pass is allowed to edit that file. This pass does not.

14. **Mac dossier.** Stays a handoff. W-050 footing is right. Do not fold the law, the firing-as-activation identification, the fixed-azimuth restriction, or the pre-W-054 agent sentence into the carrier. Any fold is **Will**, one claim at a time, and a motion claim stays a hypothesis until he says otherwise. The Python tests already pass (9/9). That does not close any of the above.

15. **CL-206 approval key** is called out again because it is the difference the prompt's "58" parenthetical dropped. Confirm which tag on the interior-share paragraph governs before a rebuild is trusted. **Mechanical to inspect, Will if the key changes.**
