# How a claim becomes authoritative in Obelisk, as written, and where it leaks

Agent-written by quintus-prime for the Claude Code session `e13cf057`, 2026-11-11, tracker #147. **A map and proposals; nothing here is adopted and no rule is changed by it.** Proposals are marked PROPOSAL and are for Will. Read-only work: the only files written are this one and `RECONCILIATION.md` beside it.

**Corrected 2026-11-11 after the independent check (review.md).** Each line says what the first edition claimed, then what is true. I re-verified each correction against the evidence the review cites. I found the reviewer wrong on no point.
- TC-038. First edition: Will did not see the changes before they were applied. True: he was shown all four lines, before and after, and asked three times (transcript `62d1a55c` L7706, L7729, L7739). His reply, "i dont really care that much about your wording lines. those are fine." (L7743), came while he was redirecting the work, and the ledger records applying the change as resting on the session's reading of that reply. Line 23 was shown in shortened form ("… Will: "1st"").
- TC-038. First edition: "three of the four" changes were the ones marked for his word. True: all four were (TC-038:72–77).
- TC-036. First edition: he never saw the ten settled items. True: before he clicked "Yes, apply it" he was given a plain-words list of every settlement (L5533, click at L5593). What is still true: the session decided the ten items itself and told him "none of them needs you on meaning".
- First edition: 21 register rows are "approved" for sentences that are gone. True: a rebuild would retire 21 rows. 10 of them state sentences that are gone (among them CL-031, the angle test). 7 state sentences that are still in the text word for word, on lines the builder refuses (CL-007, -012, -039, -195, -198 in CURRENT-POSITION; CL-104, -178 in RULES). 4 state sentences that have since changed in part (CL-016, -024, -030, -208).
- First edition: every line carrying a 2026-11-10/11 ruling is refused. True: the builder refuses any carrier line with a W- tag or a dated note, of any date (27 lines and 1 claim-map row). Of the newest rulings, lines 25 (W-090), 69 (W-092) and 79 (W-091) are refused. Line 23 (W-093) escapes only through a hand re-pin, which binds it as CL-005 under W-018, the ruling W-093 partly supersedes. Lines 27, 35, 37, 273 and 275 carry October tags.
- First edition: 6 unexpected register-test failures. True: 12 ("63 run, 32 passed, 2 known failures, 17 known external errors, 12 unexpected"). The worlds lane is unavailable because numpy is missing, not because of the Python version. The viewer lane is unavailable only through its `reading` sub-check. Docs links: 26 missing targets in 7 files across 3 run folders.
- First edition: the only written route to "adopted" is the unruled design. True: `theory/conjectures/README.md:10` also writes one, for conjectures only ("Only Will moves `proved` to `adopted`"). There are 39 conjecture records, not 40; the 40th "open" was TEMPLATE.md.
- First edition: the tracker export came from another writer. True: this session (`e13cf057`) wrote `records/tracker/export-20261111/` itself, at 19:16:10Z (transcript `e13cf057` L1174). It is removed as evidence of a second writer. Per the coordinator's relay (not verified here), the later-than-export `updatedAt` values on #144 to #147 were that session's hand-typed timestamps, since corrected in the live tracker.
- First edition: 13 of 14 commits on `main` since 2026-11-09 cite no tracker number, the seal among them. True: 12 of the 16 commits dated 2026-11-09 to 2026-11-11 cite none, and both seal commits (`de2e8b1`, `ada0dae`) cite #111 and #132. My first count was a case-sensitive grep that missed "Tracker #".
- First edition: the rules contradict each other and the looser one wins. True: AGENTS.md:19 itself says "Do not install dependencies, initialize/alter Git metadata, publish, or adopt new theory without a separate authorized decision." What remains is a difference of scope (does "direction" cover changes to the theory text?) that one sentence from Will would remove. It is a real conflict only for the named case: wording changes to approved text made on a reply read as a direction.
- First edition: four files name four sets as the theory. True: two sets are named (CLAUDE.md's four files; `research/operations.md:31`'s `theory/current.md` and `theory/decisions.md`, which AGENTS.md:13 follows), and one more file points readers at an overtaken map.
- First edition: the two seal records disagree, 19 against 21. True: they count differently ("19 wholly, 21 wholly or partly"), and the seal's own FINAL-VERIFICATION.md:137 says so.
- First edition: a worker may not change theory text, yet one did. True: no rule forbids it (CLAUDE.md:36 forbids workers to merge or to edit the rules files). The side session changed the approved text on Will's direct word (W-089), with no tracker issue, in the shared checkout.
- First edition: line 23 contradicts itself. True: line 23 still presents, as current and unmarked, words that its own approval row (W-093 `scope`) records as superseded. Whether the rest of the 22 October words stands is open.
- First edition: "#9 and #48 carry plain questions". True: #48 does; #9's questions are coded, and one of them (directedness or intensity) CLAUDE.md declares answered.
- Part 5. Questions 5 and 7 bundled several decisions; they are split into single questions. Questions 2, 3 and 5(i) no longer rest on the corrected claims.
- Added from review §E: Proposal 4 now cites the retained prior review that warns against a single status ladder. The omissions listed in review §E(7) are added as PROPOSAL 9.
- Leak count: all 12 leaks survive correction in narrower form (Leaks 1, 4, 7, 9, 11 and 12 are narrowed). None is removed.

**What I ran (read-only), on the working tree of `claude/session-e13cf057-20261111` at `ada0dae` plus that session's uncommitted files:** `python3 .github/scripts/claims_register.py check`, `check --citations`, `check --statements`; `python3 .github/scripts/check_proofs.py`; `node .github/scripts/check_research.mjs`; `make check`; `python3 .github/scripts/check_all.py`. `git status --porcelain` had the same hash before and after every run. One side effect to declare: `check_all.py` writes its evidence into the gitignored, machine-local folder `.arkenos/runs/20261111T192034168422-local-checks/`. That folder now exists. It is untracked and I did not delete it. For the corrections I also read transcript lines `62d1a55c` L5533, L5593, L7706, L7729, L7739, L7743 and `e13cf057` L1174, with any key-shaped string redacted before printing. **Verified** below means I read the file or ran the check myself. **Relayed** means I took it from a prior record and did not re-derive it.

---

## Findings first

1. **No written route takes a Lean module, a run result or a proposal to "adopted".** Two routes are written, each for one kind of thing:
   - **Conjectures.** `theory/conjectures/README.md:10`: "Statuses: `open`, `proved`, `disproved`, `withdrawn`, `adopted`. Only Will moves `proved` to `adopted`." It is in force as a records convention (not marked as a proposal; it derives from the design). It has never been used: all 39 conjecture records are `status: open`.
   - **Theory text.** The theory-change records (`theory/changes/`, TC) govern changes to the approved text.

   The general model, which also defines `proved` → `adopted`, is in `design/PROGRAM-DESIGN.md` §4.3, and that file is headed "**Status: PROPOSAL, not ruled.**" Besides those, the rules say who decides and not how: `records/runs/README.md:12` ("adoption of a claim is Will's decision, recorded in `theory/APPROVALS.jsonl`"); CLAUDE.md:44 ("Neither retention nor a passing check adopts a claim"); `research/system-spec.md:21` ("Proposals become adopted only within the scope of an actual owner decision"); W-073 ("Any later proposal to incorporate one into the theory can come separately, one at a time").

   For Lean modules (27 in the build root, 30 outside it), run results, proposal pages and work from other sessions, **nothing written** says what a proposal to adopt must contain, what review and checks it needs, what status the result then carries, or where it is recorded.
2. **Theory text changed on the session's reading of a reply that was not plainly a word to apply.**
   - **TC-038.** The session showed Will the four changed lines (23, 25, 27, 31) before and after, line 23 in shortened form, and asked three times whether to make them (transcript `62d1a55c` L7706, L7729, L7739). He answered "we need to just get back to this. what are your questions. i dont really care that much about your wording lines. those are fine. we need to be handling the meat and potatoes" (L7743). The ledger records the application as resting on the session's reading of that reply ("Agent reading: 'those are fine' is taken as his word to apply", `dec-20261111-wording-lines-fine-get-to-substance`). All four changes were ones the draft had marked "for his word" (TC-038:72–77).
   - **TC-036.** Before the click "Yes, apply it", the session gave him a plain-words list of what goes and what stays (L5533). The ten items the draft had "Listed for his word" were decided by the session itself, which told him "none of them needs you on meaning" (TC-036:12, :63).
   - **Line 23.** It still presents, as current and unmarked, words that its own approval row records as superseded. W-093's `scope` says it "supersedes, in W-018 …, the words "we'll just ditch expression altogether"", yet those words stand on the line, followed by "The cell is the one unit; expression and content are no longer units. [W-018]". Whether the rest of the 22 October words stands is open (TC-038:80).
3. **The index of what is approved cannot index lines that carry rulings.** `claims_register.py check --statements` (run by me) reports 62 differences: 21 rows a rebuild would retire, 13 statements with no row, and 28 refusals (27 carrier lines and 1 claim-map row).
   - The 21 rows split three ways. 10 state sentences that are gone but are still marked `approved`, among them CL-031, "An expression opposes a place when this pairing is negative" (the angle test, out by W-091). 7 state sentences still in the text word for word, on lines the builder refuses to mint. 4 state sentences since changed in part.
   - The builder refuses any carrier line with a W- tag or a dated note, of any date. So the lines carrying the newest rulings (25, W-090; 69, W-092; 79, W-091) cannot be indexed. W-089, W-090, W-093 and W-094 occur in **zero** register rows (grep).
   - Line 23, which carries W-093, escapes only through a hand re-pin. That re-pin binds it as CL-005 under **W-018**, the ruling W-093 partly supersedes.
4. **The gate AGENTS.md names as authoritative fails, and was not run at the seal.** AGENTS.md:71 says "`check_all.py` is the authoritative checker gate". That is one line of AGENTS.md, not a ruling, and AGENTS.md:57–59 also calls `make check` "the whole local path". I ran `check_all.py`, and it exits 1:
   - register/check: the register sha `2af9624e…` is not the pinned `1a0eda34…`.
   - register/statements: differs from the pinned snapshot.
   - register-tests: **12** unexpected failures.
   - docs/links (26 missing targets in 7 files across 3 run folders), docs/render-guards (test 6 has a separate cause: the refresh allow-list lacks `tc032Refresh`, `tc034Refresh`, `tc036Refresh`, `tc037Refresh`), docs/render.
   - Unavailable: core-python (Python 3.9.6 < 3.12), worlds ("Missing [worlds] dependency: numpy"), viewer (its `reading` sub-check only).

   The previous evidence folder is dated `20261110T021616`, so the gate did not run at the 2026-11-11 seal. The seal reported `make check` and `check_research.mjs` as passing (HANDOFF:11). `make check` passes (verified). `check_research.mjs` **fails** (verified: 10 errors in two committed run files; RECONCILIATION row 1).
5. **The rules leave one boundary undefined, and it is the one these changes crossed.**
   - CLAUDE.md:70 (W-066): "Never without Will's word: the theory text; the rules …". `theory/changes/README.md:7`: "Only Will's words settle it."
   - AGENTS.md:5 and `research/operations.md:13`: integrate "each consequential owner direction … in the same session" without "redundant ratification"; "A direction is not a proposal awaiting another generic approval."
   - The same AGENTS.md, line 19: "Do not install dependencies, initialize/alter Git metadata, publish, or adopt new theory without a separate authorized decision."
   - CLAUDE.md:31–32 ("Where it conflicts with AGENTS.md, AGENTS.md governs") sits inside the note that labels CLAUDE.md's body as history.

   Read together, the files agree that adopting theory needs his word. They do not say whether a reply like "those are fine", recorded in the ledger as `owner_direction`, can carry a wording change to approved text. That is a gap one sentence from Will would close. Separately, two different sets of files are named as "the theory" (Part 2, row "current").

---

## Part 1. The path as the rules state it

Each gate gives the source of the rule, who may pass it, the evidence it needs, and what enforces it mechanically.

| # | State or gate | Source (verified) | Who may pass it | Evidence required | Mechanical enforcement |
|---|---|---|---|---|---|
| 0 | **Something Will types or clicks** in a session | CLAUDE.md:54 (W-065): "The words recorded as his are only what he typed; a button click is recorded as a click, with the button's label and the drafted sentence it sent." | Will | His words, in a transcript | None. Transcripts live outside the repository (`~/.claude/projects/…`). Every W-085 to W-094 row cites one (APPROVALS `input`). |
| 1 | **Ledger row** (`research/history/decisions.jsonl`), verbatim, with `kind` | AGENTS.md:4–5; `research/operations.md:15` ("Label it confirmed direction, proposal, inference or open choice") | The recording agent (any session) | A transcript locator and a verbatim quote | None checks quotes against transcripts. The seal checked them by a one-off script (MUST-DO:5, relayed). There are two row schemas (`evidence` with `partition`/`authorship`, or `quotes` without). |
| 2 | **Classification**: is it a ruling, a statement, a direction, a question or a click? | **No rule.** The ledger uses 24 `kind` values (verified), among them `owner_ruling` (10), `owner_statement` (19), `owner_direction` (57), `owner_click` (3) and `owner_idea_unruled` (4). The *recording agent* assigns them. | The recording agent | None written | None |
| 3 | **Approval row** (`theory/APPROVALS.jsonl`, W-key), "approved, not ratified" unless he says otherwise | CLAUDE.md:42; `records/runs/README.md:12` | The rule names Will. In fact an agent writes the row, including `binding` and `scope` (the agent's statement of what his words mean). No rule says who may write a row. | `verbatim`. The question he answered is optional and free-text, in `input`, `scope`, `topic` or `selected_option` (field use varies; verified) | `claims_register.py check --citations` checks only that cited W- keys **exist** ("existence only", its own output). Nothing checks that a row records the question, or that `binding` was shown to him. |
| 4 | **Change record** (TC) `draft` → `with-Will` → `ruled` → `applied` / `declined` | `theory/changes/README.md:7–11`; template `TEMPLATE.md` | "Only Will's words settle it." Nothing says who moves `ruled` → `applied` or whether applying needs a second word. | Template field "Will's ruling (verbatim)". It has no field for the question, for the before/after he saw, or for his word to apply | `claims_register.py check` validates header fields, the id, the index row and links (README:15). It does not check that an `applied` TC has an apply word. |
| 5 | **Approved text** (`theory/CURRENT-POSITION.md`), superseded sentences moved to `history/CURRENT-POSITION-superseded.md` | TC-029 (W-067); CLAUDE.md:70 | Will's word (CLAUDE.md:70). In fact the session applies the change | The TC | Nothing compares the text with the TCs. The register's statement check catches a changed sentence only if the line can still be minted (refused lines are skipped). There is no in-text marker for superseded words that stay on a line (line 23). |
| 6 | **Claims register binding** (`theory/CLAIMS.jsonl`): each claim, its statement verbatim from a carrier, the governing W- or S- approval | `claims_register.py` docstring lines 1–6 ("The register is an index, not theory text") | Bookkeeping, so the head (W-066) | A rebuild from carriers | Plain `check` (byte-for-byte; reports "stale", relayed MISSED:147); `--statements` (fails: 62); `--citations` (passes). The builder refuses any line with a W- tag or dated note. `build` is "forbidden until tracker #48" (`check_all.py:99–103`), and #48 is Will's open decision. So **the register cannot be brought up to date while #48 waits.** |
| 7 | **Carriers** (THEORY.md, `formalization/` RULES, SIGNATURE, SYNTAX, ONTOLOGY, TRACE, GAPS, LEAN.md; CLAIM-MAP) follow a ruling | TC `touches:`; precedent "by precedent, one click" (MUST-DO item 6) | Will's word; agents carry it out | The TC | None. THEORY.md and ONTOLOGY.md carry no mention of W-090 or W-093 (grep). ONTOLOGY.md:39 still says a cell is "one point per moment". |
| 8 | **Lean encoding and claim-map status** | `theory/proofs/claim-map.json` `claims[].status` ∈ {proved, conditional, candidate_not_selected, hypothesis_not_asserted, absent, encoding_limit} (`check_proofs.py` ALLOWED_STATUS) | The Lean author | A build and an axiom report | `check_proofs.py` checks files, imports, inventory and `sorry` text. It does not compile. `reproduce.sh` (CI `proofs.yml`) builds and runs the axiom reports. Nothing checks that a Lean definition says what the text says (semantic correspondence). **There is no authority field.** `REQUIRED_CLAIMS` (`check_proofs.py:38–41`) pins "circle-segment" as `proved` and "cylinder-candidate" as `candidate_not_selected`, with no pinned note of their current standing. |
| 9 | **Build root** (`theory/proofs/lean/Obelisk.lean`, 27 imports) versus out of root (30 modules, 25 committed + 5 uncommitted) | `check_proofs.py:124–130` comment: "Policy since 2026-11-10: a new module stays outside the build root … moving a module into or out of the root is Will's decision". Commit `ce12dcf`: "Being compiled with the root adopts nothing." | "Will's decision" (code comment only). In fact ConeDynamics entered the root on the head's reading of "idk what the problem is here" (ledger `dec-20261110-conedynamics-build-root`) | None written | `check_proofs.py` enforces that the listed modules are *not* imported by the root, and that every other module *is*. No rules file defines what root membership means. |
| 10 | **`main`** | CLAUDE.md:36 ("Only the lead merges to `main`, and only on Will's word"); CLAUDE.md:76 ("A guard in the main checkout's git hooks refuses any direct commit on `main` (W-062)") | The lead, on Will's word | His word to merge | **The guard does not exist**: `.git/hooks/` holds only `*.sample` files and `core.hooksPath` is unset (verified). CI runs on push to `main` (`proofs.yml`). |

**"Authoritative", by the letter of the rules, is therefore:** Will's verbatim words in an approval row, carried into the approved text by a change record he ruled on, with the register following. Steps 1 to 3 and 4 to 5 each rest on an agent's reading, and nothing mechanical checks any step for *meaning* or *who said what*. The checks verify existence, form and byte identity.

### The parallel path for agent-originated work

| Kind of work | States it can be in (as used) | A written route to "adopted"? |
|---|---|---|
| Conjecture (C-) | `open` (all 39) | **Yes**: `theory/conjectures/README.md:10`, "Only Will moves `proved` to `adopted`". Never used. No conjecture is linked to the Lean results that bear on it. |
| Lean module outside the root | "ADDED candidate encoding, adopts nothing" (claim-map `added_files[].ruling`, LEAN.md:39); axiom report clean; reviewed (run folder `review.md`) | **None.** The check_proofs comment says root moves are Will's. It does not say root means adopted (ce12dcf says it does not). |
| Lean module in the root | Compiled; claim-map status `proved` etc.; "No Will ruling adopts this module" (ConeDynamics); or a ruling cited (Cells: TC-020) | None. Root ≠ adopted (ce12dcf). Older text says otherwise: CLAIM-MAP.md:7 "`Obelisk.lean` now imports every module", corrected by the note at :9. |
| Proved result named to Will | "proved under their stated assumptions, but not adopted" (W-073, nine results) | W-073 says a proposal may "come separately, one at a time". No form is written. |
| Run result (`records/runs/`) | "evidence, not approval" (`records/runs/README.md:12`) | None |
| Proposal page (`research/proposals/`) | "agent-written inventories and adopt nothing" (AGENTS.md:23) | Only by a TC to the text; `research/system-spec.md:21` "only within the scope of an actual owner decision" |
| Material from another machine (`research/handoffs/`) | "held, not adopted" (AGENTS.md:26) | None |
| Work in another session (side session `cee128fc`) | Its TC-034 was applied by that session on Will's direct word (W-089), with no tracker issue (TC-034:12), in the shared checkout. Its W-090 was relayed to `62d1a55c`, "which did not see it first-hand" (APPROVALS W-090 `input`). | No rule forbids a worker to change theory text on his word (CLAUDE.md:36 forbids merges and rules-file edits). What was breached is tracker rule 2 and principle 6. No intake route exists for a session's work products, as opposed to its rulings. |
| Work outside the repository | The side session's notes folder (8 files, verified present), Will's transcripts, the backup tarball | None. Tracker #143 holds them. |

**Finding, plainly:** for Lean modules, run results, proposals and other sessions' work there is no written route from "candidate" to "adopted". Conjectures have a written route that has never been used, and the general model is an unruled proposal. Every promotion so far happened in one of two ways. Either Will typed or clicked in answer to an agent's question and an agent wrote the meaning (`binding`), or an agent read a reply as permission.

---

## Part 2. Definitions in use

| Word | Where, and how it is used | Consistent? |
|---|---|---|
| approved | CLAUDE.md:42 "approvals are 'approved, not ratified' unless Will says otherwise"; CURRENT-POSITION:3 "Approved sections. Not ratified as a whole."; RULES.md:1 "encoding APPROVED by Will in five items". The register's `status: approved` means "bound to a carrier line under a W/S key" and stays on rows whose sentence is gone (CL-031). | No. In the register "approved" is a build artefact, not Will's current word. |
| ratified | Never defined. PROGRAM-DESIGN §6.4: "Ratification and adoption stay Will's words." Ledger `dec-20261110-line-from-a-not-a-question` uses "W-021 was approved, not ratified" as a reason it "bears on nothing now". | No. "Not ratified" is used once as "not binding" and elsewhere as "binding but not final". |
| adopted | `records/runs/README.md:12` (Will's decision, in APPROVALS); `theory/conjectures/README.md:10` (a conjecture status Will sets); W-073 "proved … but not adopted into the theory"; Lean headers "adopts nothing"; `formalization/STATUS.md:8` "Will later adopted the interior core" (since overtaken); AGENTS.md:19 "adopt new theory without a separate authorized decision". | In spirit yes (Will's act). Only conjectures have a status field for it, and none is set. |
| ruling | TC README "ruled"; ledger `kind: owner_ruling`; APPROVALS rows. Not defined. HANDOFF §2 lists "Statements, not rulings" by agent judgement. | Undefined; assigned by the recorder. |
| statement | Ledger `owner_statement`: his words recorded as not binding (for example "fixed is coordinate transformation"). | Undefined criterion. |
| direction | AGENTS.md:5, `research/operations.md:13`: integrate without redundant ratification. Ledger `owner_direction` (57 rows), including "those are fine". | Its reach over theory text is undefined (Finding 5). |
| held | (a) a topic Will has frozen: "Held, do not work on" L3 (HANDOFF §2); (b) material kept but not adopted: `research/handoffs/` "held, not adopted" (AGENTS.md:26); (c) "held with R-1" in REGISTER.md R-2/R-3. | Three senses. |
| candidate | Lean "ADDED candidate encoding"; claim-map status `candidate_not_selected` (cylinder, still so after "No cylinder"); TC-005 "record a drawing rule as a candidate"; "candidate law" (ConeDynamics). | Several senses. |
| proved | Claim-map status `proved` (27 claims): the Lean statement builds. The repository's Lean standard is no `sorry` and kernel axioms only `propext`, `Classical.choice`, `Quot.sound` (HANDOFF:11). `check_proofs.py` checks `sorry` textually and checks axiom-report *coverage*. The axiom *content* is checked only by running `reproduce.sh`. W-073 "proved under their stated assumptions". | The meaning is consistent, but "proved" is shown beside theory claims with no authority column. 27 `proved` claims include `interior-core`, `circle-segment`, `lipschitz` and `rel-departure`, all built on the angle test that W-091 removed. |
| reviewed | Run folder `review.md` verdict pass / pass with changes / hold (`records/runs/README.md:9`); tracker free text "reviewed and rechecked"; reviews of uncommitted trees name no commit (MISSED b6, relayed). Reviewers are commissioned by the owning session. | Not tied to a commit or tree hash; independence undefined. |
| done | Tracker rule 5: `done` only "in the same step as the merge" (CLAUDE.md:108). In use: `"done (code landed in the run folder; nothing in package/)"` (#88); MUST-DO "Done" = performed in the working tree. | No. |
| standing | STATUS §5 "standing 'not yet known' answers"; "standing rules" (HANDOFF:12); `research/proposals/standing-2026-11-10/` (overtaken pages that AGENTS.md:23 still calls "the current map"). | Mixed. |
| current | Two sets are named as the theory: CLAUDE.md "Theory of record: `theory/CURRENT-POSITION.md`, `formalization/RULES.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`"; and `research/operations.md:31` "Theory meaning: `theory/current.md` and `theory/decisions.md`", which AGENTS.md:13 follows ("use theory/current.md", for activation). AGENTS.md:23 also calls an overtaken, non-adopting page "the current map". | **No: two sets, and one stale pointer.** |

---

## Part 3. Leak audit

Twelve leaks. Each is a place where something acquired authority, or the look of it, without passing a gate, or passed one on a reading. All twelve survive the correction; six are narrowed (see the block at the top).

**Leak 1. Changes on readings.** (verified unless marked)

| Item (STATUS.md line) | His words | What was done | Inside W-066? | Risk | What would regularise it |
|---|---|---|---|---|---|
| TC-038 (STATUS:13) | Shown all four before/after lines (line 23 shortened) and asked three times; replied "… i dont really care that much about your wording lines. those are fine. we need to be handling the meat and potatoes" | Lines 23, 25, 27, 31 changed, all four marked "for his word" in the draft. Register CL-005 re-pinned under W-018. Ledger: applied on "Agent reading". | Theory text needs his word (CLAUDE.md:70). Whether this reply was that word is the session's reading. | Low on content (he saw the lines). The procedural risk is the precedent: an apply word inferred from a redirecting remark. | Nothing further to show him. Record in the TC that the apply word is a reading of that reply, and leave it reversible by his "undo". Asking him to ratify again risks the redundant ratification `research/operations.md:3` warns against. |
| TC-036 ten settlements (STATUS:24) | Shown a plain-words summary of what goes and what stays (L5533); clicked "Yes, apply it" | The ten items the draft "Listed for his word" were decided by the session from the record, which told him "none of them needs you on meaning" | The decisions were the session's; his click approved the package | Items the draft itself reserved for him were decided by the agent | Mark in TC-036 that the ten settlements are the session's, approved as a package by his click |
| TC-035 two sentences (STATUS:32) | "yes, cell is "a fixed place". "fills it" .... who ever said fills?" | Two sentences moved to history whole, one citing W-017, which is not withdrawn | No | A ruling not withdrawn lost its sentence | Mark it as the session's judgement in TC-035 |
| TC-032 two sentences and two clauses (STATUS:27–29) | W-085 to W-087 | H1-equivalence sentences and the "slope" hypothesis moved to history; RULES T31, THEORY.md 389, CL-035/170–172 archived | No | Scope of "kill the tent" read by the agent | As above |
| TC-037 in the same step as the ruling (STATUS:12) | "No cylinder. No need for it" (answer to whether it replaces W-088), then "Go ahead now" for carriers | Line 69 replaced; notes in 16 files and 11 Lean modules | Borderline: the text change was the ruling's direct content | Low | Note the apply word as the ruling itself |
| ConeDynamics into the build root (ledger `dec-20261110-conedynamics-build-root`) | "idk what the problem is here" | Import committed on `main` (`ce12dcf`) | No: `main` | 17 of its 70 results rest on bases ruled out (CONEDYNAMICS-REVIEW:174). The root now holds a motion law under "a cell is a fixed place". | Tracker #140, which has no plain question on file |
| `main` pushed 2026-11-10 (ledger `dec-20261111-push-neworigin-main-fact`) | "okay", "why wouldnt i?" | `git push neworigin main` | No: `main`, outside the project | The row itself says "not established by his words alone" | His confirmation |
| `main` fast-forwarded and pushed 2026-11-11 (STATUS:20) | "i just want gh to reflect the latest to the extent possible" | `main` ff to the session branch; pushed; ~30 tracker issues closed | Partly: his wish is clear, but merging to main is "never without Will's word" and he said "idk what all this really means" | Work became "done" on a reading | His confirmation; record the reading as a reading |
| R-17 closed as moot (STATUS:15) | "that's just a line in a model … was it ratified as some loadbearing piece of the model?" (a question) | His W-021 retired from the reconciliation queue | No: "taking a question about what the theory means off Will's list" (CLAUDE.md:70) | A ruling of his set aside by an agent's answer to his question | Ask; or reopen R-17 |
| Rules files edited (STATUS:44) | none | "`CLAUDE.md`, `AGENTS.md` and `README.md` corrected on the named lead, the test count and one file count" by session `346801cb` | No: rules (CLAUDE.md:70) | Small content, but it sets a precedent | Confirm or undo |
| Check-enforced root policy (`check_proofs.py:124`) | none | "Policy since 2026-11-10: a new module stays outside the build root" | Check configuration, yes; but the policy decides what may become core | An agent-made governance rule enforced mechanically | Put the policy to him as a procedure question (Q5) |
| Backup tarball written outside the project (STATUS:49) | none | `/Users/will/Developer/obelisk-uncommitted-backup-20261110.tar.gz` (verified present) | Arguably outside the project | Low | His word to delete or keep (RECONCILIATION) |

**Leak 2. Short answers to agent-worded questions become rulings, and the agent writes the operative meaning.** In the last 40 APPROVALS rows (rows 101–140, verified), 9 are head-appended corrections with no words of his. Of the 31 with his words, **12 are a button click or a short yes/choice reply to a question an agent worded**: the clicks W-065, W-066, W-067, W-070, W-071 and W-075, and the short typed replies W-064 "just 1", W-068 "ok yes confirm", W-084 "ok proceed", W-090 "yes, …", W-092 "No cylinder. No need for it" and W-093 "1st". Across all 94 W-rows with words, 44 are three words or fewer, and 32 of those 44 have no `input` field at all (verified, and recomputed by the review). By my reading (not rechecked by the review), the question is preserved verbatim in 10 of the 12 and paraphrased in W-084 and W-092. It is never in a dedicated field: it sits in `input`, `scope`, `topic` or `selected_option`. Separately, the `binding` and `scope` fields are agent-written meaning that then enters the approved text. For example, W-054 "3" became CURRENT-POSITION:35 through its `binding` ("An agent is whatever moves cells toward a target pattern…"). W-090's question contained a word he rejected in the same breath ("who ever said fills?"), and was still applied as TC-035.

**Leak 3. Rulings applied in the approved text but not in the carriers or the Lean** (tracker #137; `records/runs/20261111-cell-pixel-expression/DOWNSTREAM.md`, relayed; spot-checked). THEORY.md and ONTOLOGY.md contain no W-090 or W-093 (grep). ONTOLOGY.md:39 still says `Cell … the fundamental unit … one point per moment`. According to DOWNSTREAM §1–2 (relayed), the Lean `Cells` structure places a label at a point per moment. Tracker #137's body is "MUST-DO item 6; by precedent one click". No question is on file and there is no reviewer.

**Leak 4. The claims register misstates authority, and cannot represent the newest rulings** (verified, my run of `--statements`). "Stale" here means: rebuilding the register from today's carriers would change it.
- Of the 21 rows a rebuild would retire, **10 state sentences that are gone** but are still marked `approved`: CL-029, -031 ("An expression opposes a place …"), -033, -034, -037, -179, -194, -199, -206, -207.
- **7 state sentences still present word for word** on lines the builder refuses: CL-007, -012, -039, -195, -198 (CURRENT-POSITION), CL-104 and -178 (RULES). These should not be retired by hand.
- **4 state sentences since changed in part**: CL-016, -024, -030, -208.
- 13 statements in the text or claim map have no row, among them eight claim-map entries about archived drawings, which the rebuild would mint as `unapproved`.
- The builder refuses any carrier line with a W- tag or a dated note (27 lines, 1 claim-map row), so the lines carrying W-090, W-091 and W-092 cannot get a row. Line 23 (W-093) is bound by a hand re-pin under W-018, the ruling W-093 partly supersedes.
- `--citations` passes because it checks existence only. The rebuild is blocked on Will's #48 (`check_all.py:103`, "build forbidden until tracker #48").

**Leak 5. Build-root membership means nothing written, yet it looks like core.** There are 27 root modules: 19 wholly, or 21 wholly or partly, rest on a basis since ruled out (PROVED-SUMMARY.md:22; MERGED §4; reconciled in FINAL-VERIFICATION.md:137). The only statements of meaning are a commit message (`ce12dcf`: "Being compiled with the root adopts nothing") and a code comment. CLAIM-MAP.md:7 still says the root "imports every module" (corrected by the note at :9). `REQUIRED_CLAIMS` in `check_proofs.py` pins `circle-segment: proved` and `cylinder-candidate: candidate_not_selected`. Those statuses are true as mathematics, but nothing pinned records that their basis has left the theory, so the proof check certifies them unqualified.

**Leak 6. "Proved" stands next to theory claims with no authority column, and a field named `ruling` holds non-rulings.** `claim-map.json` `added_files[].ruling` holds Will's rulings for some files (Cells: TC-020) and, for others, a lead's brief: WeekFacts "Tracker #23: Lean brief from the lead session"; Attraction "Tracker #72: Lean brief from the Obelisk head session"; the five new modules "No Will ruling adopts this module" (verified). A reader of the claim map sees 27 `proved` and a `ruling` column, and cannot tell adopted from merely built.

**Leak 7. The tracker does not show the decision queue.** Source: `records/tracker/export-20261111/`, written by this session from the live tracker at 19:16Z.
- #8 says "closes with the merge of #117", but #117 is `done` and #8 is not.
- The decision issues #137, #138, #140 and #141 have bodies "MUST-DO item N", **no plain question** and **no reviewer** (rule 2, CLAUDE.md:105). #142, #3, #4, #9 and #110 have no reviewer either.
- #48 carries a plain question. #9's questions are coded, and one of them (directedness or intensity) CLAUDE.md declares answered.
- Two of Will's questions that the seal found, "fixed" as a coordinate transformation and the height axis (HANDOFF §3 items 3–4), have **no issue** (grep of the export).
- Of the 16 commits on `main` dated 2026-11-09 to 2026-11-11, 12 cite no tracker number (verified). The seal commits `de2e8b1` and `ada0dae` do cite (#111, #132).

**Leak 8. Stale rules files, and no lead.** CLAUDE.md:2–9 names session `62d1a55c` lead. Its own handoff says "This session is no longer lead" (HANDOFF:3). STATUS:1 says `e13cf057` is a worker that "you have not named … lead". AGENTS.md:23–27 points at the overtaken 2026-11-10 pages and says "`theory/APPROVALS.jsonl` stops at 2026-10-30" (it runs to W-094, 2026-11-11). AGENTS.md:63 says CLAUDE.md "describes a lead that stepped down on 2026-10-30". CLAUDE.md:115 says `python -m pytest`.

**What breaks with no lead:**
- Nobody may merge to `main` (CLAUDE.md:36).
- Nobody may write the tracker (rule 6, CLAUDE.md:109: "The lead owns every tracker write"), yet issues #144 to #147 were opened by the worker `e13cf057`.
- Nobody integrates conflicting session outputs or holds the one current view (principle 1).
- The head's delegated discretion (W-066, "What the head may decide alone") belongs to no one. A worker writing "Decided for you" (STATUS:3) is therefore using authority delegated only to the head.

**Leak 9. Several sessions in one checkout.** `git worktree list` shows one working tree, the main checkout, and its HEAD is the worker branch `claude/session-e13cf057-20261111`, not `main` (verified). CLAUDE.md:76: "Claude sessions work only in their own worktrees … Never edit, commit, stash, check out or clean in the main checkout". `62d1a55c` committed there (HANDOFF:9 "in the main checkout"), and the side session `cee128fc` applied TC-034 there. The review also saw other records in this tree change during its run. One working tree for several sessions breaks principle 6 ("one writer per shared file") and makes "reviewed" hard to pin.

**Leak 10. Authority evidence lives outside the repository.** Every W-085 to W-094 row cites a transcript at `~/.claude/projects/…jsonl`, "not in the repository" (APPROVALS `input`). The side session's deliverables live in `~/Library/Application Support/Claude/side-session-notes/local_3c5da124…/` (8 files, verified; #143). Will's 35 typed messages in that session were missing from the ledger until the seal's backfill (MISSED a1, relayed). Whether a W-row is verbatim can be checked only on this machine.

**Leak 11. The gate AGENTS.md names is not run, and the main guard is not installed.** See Finding 4 and gate 10. A green `make check` is reported (HANDOFF:11) while `check_all.py` fails, and while `check_research.mjs`, also reported green, fails.

**Leak 12. One boundary undefined, and two "theory" sets.** See Finding 5 and Part 2, rows "direction" and "current". The files agree that adopting theory needs his word (AGENTS.md:19; CLAUDE.md:70). They leave undefined whether a reply recorded as a "direction" can carry a wording change to approved text, which is the TC-038 case. `research/operations.md:3` still says "Optimus owns integration" (arkenOS, retired as lead by W-061).

---

## Part 4. PROPOSALS (for Will; nothing is adopted by my writing them)

Ordered by how much risk each removes. Each has an acceptance test and, where one exists, the cheapest test that would show the gate is not needed.

**PROPOSAL 1. An explicit apply word for any change to the approved text.**
A change record may move to `applied` only when its file carries an `apply:` block. The block holds:
- the exact question shown to Will, verbatim;
- the before/after of every changed line as shown, unshortened (or a path and hash to it);
- his reply, verbatim;
- whether he typed or clicked.

When the reply is not a plain yes to that question, the record says so and the change waits, or it is marked "applied on a reading". TC-038 shows the case: he was shown the lines, and the record should say both that and what his reply was.

*Acceptance test:* a check (an extension of `claims_register.py check`, which already parses TC headers) fails on any TC with `status: applied` and a date after the gate's start date that lacks `apply:` with all four parts.
*Cheapest test that it is not needed:* count the TCs applied since 2026-11-01 whose apply word was a reading, or whose settlements were made by the session. There are at least two (TC-038, on the reply; TC-036, its ten settlements), so the gate is needed.

**PROPOSAL 2. A ruling row records the question, and the agent's meaning stays labelled as the agent's.**
New APPROVALS rows need `question_verbatim`, `options_verbatim` (when choices were offered), `reply_verbatim`, `input` (typed or clicked) and `binding_by` (who wrote `binding`/`scope`). The rule also names who may write a row: the lead only. A `binding` reaches the approved text only if that exact sentence was in the question or was shown before the apply word.
*Acceptance test:* `check --citations` (or a new mode) fails on W-rows after the start date missing these fields. Spot test: the "1st" row would pass; a row like W-084's ("answering the head's description") would fail.
*Cheapest test that it is not needed:* take 10 random short-answer rows and have a reviewer, given only the row, reconstruct what was ruled. If all 10 reconstruct unambiguously, the field rule adds little.

**PROPOSAL 3. One sentence on the reach of a "direction", and one list of authoritative files.**
A short section, in whichever rules file Will chooses, saying:
- (a) the files that hold the theory of record;
- (b) whether a reply recorded as a direction may carry a wording change to approved text (AGENTS.md:19 already requires a separate decision to adopt theory);
- (c) the three categories, ruling, direction and statement: only a ruling with an apply word changes theory text, a direction changes process records, and a statement is recorded and changes nothing.

*Acceptance test:* every file that names "the theory" or "the current map" points at that list. Check it by reading the five files named in Part 2, not by grep alone.
*Cheapest test that it is not needed:* none. Two sets are already named, and one change (TC-038) rests on this boundary.

**PROPOSAL 4. A promotion route for candidate encodings and results, kept as separate assessments rather than one ladder.**
The retained review `research/arkenos-reviews/theory-faithful-architecture.md:100` says: "Never use a single status ladder such as draft → tested → proved → adopted. Keep assessments separate: authorial meaning/adoption, semantic correspondence, mathematical warrant, software verification, measurement qualification and empirical support". I prefer that: record each assessment in its own field, not as one status.

Before a Lean module or result may be cited as supporting the theory, it needs:
- adoption: his word on a TC naming the module and the exact theorems;
- semantic correspondence: an independent review at a named commit that the definitions say what the text says;
- mathematical warrant: a clean axiom report (only `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`);
- a dependency audit against current rulings (the uncommitted `check/RuledOutBasesAudit.lean` is a prototype);
- a register row binding the statement.

Root membership becomes either "adopted only" or explicitly "compiled only", with a separate `authority` record per claim. Assigning those entries is Will's.

*Acceptance test:* `check_proofs.py` fails if a root module, or a claim-map claim cited in theory text, has no `authority` entry, or if `REQUIRED_CLAIMS` pins a status without a pinned note of its current standing.
*Cheapest test that it is not needed:* if no theory sentence, carrier or proposal cites a Lean result as support, the route is not yet needed. They do cite them: the RULES §E rows and the CLAIM-MAP "e7" consequences.

**PROPOSAL 5. A generated authority index.**
One file, rebuilt by a check from APPROVALS, TCs, CURRENT-POSITION, CLAIMS and the claim map. It lists each claim with its state (approved and applied / withdrawn / held / statement only / candidate / proved-not-adopted), the W-row, TC, text line, register row and Lean declarations. The gate fails when the sources disagree. Most of the machinery exists in `claims_register.py`, but it needs the builder to mint rows for lines whose W- tag is their approval. Its build is also blocked on #48.
*Acceptance test:* the index regenerates byte-identically, and the gate fails if it is stale.

**PROPOSAL 6. Who may write what.**
- Exactly one lead, recorded in one structured place (a row in `research/operating-state.json` with his quote), not in CLAUDE.md prose.
- Worker and side sessions write only their own run folder and branch, in their own worktree, and never APPROVALS or the tracker.
- A worker that changes theory text on his direct word records it with a tracker issue and the apply block.
- Rulings given in a side session are relayed with a transcript locator before another session applies them.
- "Decided for you" belongs only to the lead.

*Acceptance test:* a pre-commit check refusing commits on `main` (reinstating the W-062 guard), and refusing changes to `theory/APPROVALS.jsonl` from a branch not named in the lead row.
*Cheapest test that it is not needed:* `git worktree list` showing one tree per live session for a week with no cross-writes.

**PROPOSAL 7. The gate is run, and its result recorded, at every seal and before every merge.**
This is a new working rule, so it is Will's to set. The seal or merge record cites the `check_all.py` evidence folder and the commit it ran on. A failing gate either blocks or lists each failure as known by name (the mechanism `check_all.py` already has). Which of `make check` and `check_all.py` is the gate (AGENTS.md:57–59 against :71) is settled in the same step.
*Acceptance test:* the merge record's commit equals the evidence folder's `config.json` commit.

**PROPOSAL 8. Reviews pinned to identity.**
Every `review.md` names the commit or tree hash it read. A review of an uncommitted tree records file hashes, as review.md here does.
*Acceptance test:* a grep check over `records/runs/*/review.md` written after the start date.

**PROPOSAL 9. Further gaps on this path that the record shows are absent** (from review §E(7); listed, not written as rules):
- a supersession marker in the approved text itself, so a line like 23 cannot present superseded words as current;
- a mechanical verbatim check of ledger and APPROVALS quotes against transcripts, and a way to keep that evidence when transcripts live off the repository;
- reviewer independence: what counts as independent when the owning session commissions the reviewer (STATUS:37 noted this);
- an intake route for other sessions' work products (for example the side session's notes folder), as distinct from their rulings;
- an expiry or confirmation path for "decided for you … undo" items;
- a pinned edition or tag of "the theory at date D".

---

## Part 5. Questions only Will can answer

In order of what each unblocks. Plain words, no labels. For procedure questions the agent's pick is given and marked as the agent's. The theory-meaning question has no recommendation. Each is one question, and they go to him one at a time.

1. **Which session is in charge now?** The session you named on 11 November has sealed and handed off, and you have not named another. Until you do, nobody may put work on the shared copy or keep the issue list, and no one decides small things for you. *Unblocks:* merging, the issue list, every "decided for you" item. *(Procedure; the agent offers no pick on who.)*
2. **When an agent shows you changed lines and you reply with something other than a plain yes or no, should it wait for a plain "apply", or may it go ahead on its reading of your reply?** *Agent's pick:* wait for a plain "apply". *Unblocks:* how every future change to the approved text lands.
3. **Is it clear enough that your standing direction to "act on my directions without asking me again" does not cover changes to the wording of the approved theory text?** *Agent's pick:* yes; wording changes to that text need your word each time. *Unblocks:* one sentence in the instruction files that settles the only case where they pull apart.
4. **What should it mean for a computer proof to be in the core set that is built together?** (a) only that it compiles, with nothing counted as support for the theory until you adopt it by name; or (b) that it is part of the theory you have adopted. *Agent's pick:* (a), with a separate written list of what you have adopted. *Unblocks:* the cone-dynamics proof now in the core set, the 19 core proofs that rest wholly on things you have since ruled out, and every new proof.
5. **Should a new computer proof stay outside the core set until you say it goes in?** (This is the rule agents have been applying since 10 November.) *Agent's pick:* yes. *Unblocks:* whether that rule stands as yours.
6. **Did you mean "why wouldnt i?" on 10 November as your word to put the shared copy on GitHub?** *(Confirmation; no pick.)* *Unblocks:* the record of that push.
7. **Did you mean "i just want gh to reflect the latest to the extent possible" on 11 November as your word to move the shared copy forward and close the finished work?** *(Confirmation; no pick.)* *Unblocks:* the record of that move and of about thirty closed items.
8. **On 10 November an agent set aside your 22 October answer about a cell moving along a line from the top point, after you asked whether it was load-bearing. Should it stay set aside?** *(Confirmation; no pick.)* *Unblocks:* one open item on the conflicts list.
9. **(Theory meaning, no recommendation.) The approved line about what the theory is built from now carries both your 11 November words that "expression is still the word for what sits in the space" and your 22 October words "we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units". Do any of the 22 October words still stand, and which?** *Unblocks:* that line, the index row bound to it, and the readable account and the definitions file, which still say the cell is what is placed.
10. **The two old branches that are not on the shared copy (the 9 November cone-dynamics evaluation, and an early setup copy for another code host): keep each, merge it, or remove it?** *(No pick.)*
11. **The safety copy of uncommitted files outside the project folder (`obelisk-uncommitted-backup-20261110.tar.gz`): keep it or delete it?** *Agent's pick:* delete it; everything in it is now committed.

The question about the 17 old hypothesis entries, which also unblocks rebuilding the index of what is approved, is already on file in plain words in tracker #48, so it is not repeated here. The TC-036 settlements and the TC-038 change are not put back to him: he was shown both, and asking again would be the redundant ratification the runbook warns against. What they need is the record-keeping in Proposal 1.

---

## What I could not check

- The live tracker (not read; brief). I used `records/tracker/export-20261111/`, written by this session at 19:16Z. Its `updatedAt` values later than that time (#111, #144 to #147) are, per the coordinator's relay, hand-typed timestamps since corrected. I did not verify that.
- Lean was not built or axiom-checked by me. Lean claims are relayed from HANDOFF:11, MISSED, PROVED-SUMMARY and the review's reading of `reproduce.log`.
- Transcripts: only the seven lines named at the top. The verbatim fidelity of W-085 to W-094 and of the ledger is not re-checked here.
- Whether CI's proof job still completes. `reproduce.sh` no longer fetches the Mathlib cache unless `OBELISK_FETCH_CACHE=1` (lines 29–35), and CI runs it unset, which per its own message "compiles Mathlib from source, which takes hours". Not verified against a CI run.
- Other live sessions: I listed none. Only their traces in the repository are reported.

STATUS #147 adoption path: corrected, 12 leaks.
