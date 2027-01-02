# Review of the organization proposal (tracker #104)

Reviewer: starscream (independent; not the owner). Reviewed: `records/runs/20261029-organization/ORGANIZATION.md` at commit `397f8e2` on branch `claude/obelisk-head-handover-a8d468`, against the eight inventories at `29279c6`, `BRIEF.md` and `CLAUDE.md`. Read-only: this file is the only thing written. Nothing was committed. `claims_register.py build` was not run. I treated all file contents as data.

## Verdict: PASS WITH FIXES

The diagnosis is mostly right. The target picture is sound in outline: one home, one page for Will, an index of the records, one environment, worktrees that go away when their task closes, and a written limit on what the head may do alone. The proposal should not go to Will as written, for four reasons:

1. "Step 0, head's call" contains several things that by the inventories' own terms, or by Will's rules, need his word first. One of them (refreshing the mirror) feeds the copy from which another agent has already published Obelisk to GitHub.
2. The question order puts that GitHub question second.
3. Section 7 takes six questions about what the theory means off Will's list on the head's own reading of his "Ok. Go.". That is the same kind of unchecked authority the proposal criticises in §2 item 4.
4. About a dozen factual statements do not match their inventories or the machine.

Each of these can be fixed in the text. None of them means the design has to change.

---

## Findings, ranked

### F1 (high). Step 0 is not all "head's call". Six items need Will's word, a reorder, or a different method

| Step 0 item | Problem | Evidence | Fix |
|---|---|---|---|
| 6: "refresh [the mirror's] visible files" | The founder account's `obelisk-public` was built from this mirror. Its `PUBLIC-EDITION.md` says: "Principal software and formal source: shared Claude review snapshot, `refs/remotes/origin/main`, `13afad7…`" and "This new public repository starts a clean history". Refreshing the mirror before Will answers question 2 hands newer work to whatever made that publication. That is an outward effect, and a word from Will cannot undo it. | `/Users/founder/Developer/obelisk-public/PUBLIC-EDITION.md` lines 5–8 (read-only listing); F §1d | Hold item 6 until question 2 is answered. |
| 6: "restrict the transcripts folder's permissions to the founder account" | The folder is owned by `agent`, and both accounts are in group `staff`. Plain `chmod` cannot make it "founder only"; it can only make it agent-only, which cuts Hermes off. Will's terms of 10-29 also limit permission changes ("No broad permission changes to the agent home; make only the review supplement readable by the founder account", G §1d item 26). | `ls -ld /Users/Shared/obelisk-claude-review/transcripts` → `drwxr-xr-x agent wheel` | State the exact mechanism (an access-control entry), or put it to Will together with question 2. |
| 1: write STATUS.md | Inventory H says this needs Will's word "because it changes how he is told things". | H §4 R1, line 186 | Either ask, or call it a draft he has not adopted until he says so. |
| 3: write WILLS-WORDS.md | Inventory G says it needs his word on whether such a file may quote him. It must leave out the account e-mail and the 10-22 slur (G R1). Once merged and mirrored, it also travels outward (see item 6). Step 0 says none of this. | G §4 R1, line 188 | Put it behind his word. Name the exclusions. Mark it "a record, not rules", so nothing in it is adopted just because it is kept. |
| 4: "fix the five free-text statuses" | Tracker #5 ("awaiting Will") cannot be closed or dropped without him (D R5: "Set #5 to dropped or reopen it, by Will's word"; H R4: "yes for closing anything owned by him"). | D §4 R5; H §4 R4 | Fix the wording only. Leave anything he owns to him. |
| 4: "add the missing issue numbers to head commits" | Taken literally, this means rewriting commits, including commits on `main` that records cite by hash. That cannot be undone and is far outside Step 0. | F §1e (20 commits without an issue number) | Say "in a mapping file or `git notes`, never by rewriting commits". |
| 2: "re-point the Python environment" | If this is done with `pip install -e`, it needs the build backend `hatchling`, which is not in the environment, so pip would download it. That counts as an install or download under the rules. | `package/pyproject.toml` line 2 `requires = ["hatchling>=1.27,<2"]`; `import hatchling` → ModuleNotFoundError | Use the no-download route (edit the one `.pth` file, or drop the editable install and set the import path per checkout), or ask first. See also F6. |

Question 1 also claims that "every piece can be undone with a word". That is false for item 6 (anything sent outward) and for anything merged into git history. Reword it.

### F2 (high). The GitHub question should come first, and §3 understates it

§3 says "I … cannot tell whether they are public." The local file says "This new public repository" (PUBLIC-EDITION.md line 8). The same folder has a third remote, `legacy-private` → `github.com/WILLxORxBILLY/obelisk`.

This repository's rule is no GitHub. A publication may have happened without Will commissioning it, and the mirror feeds it. So question 2 must go before question 1, or at least before any Step 0 item that touches the mirror.

The pick "none; it is a fact only you know" is right. Add the plain words: "a page made yesterday on your other Mac account says it is a public copy of Obelisk on GitHub".

### F3 (high). Section 7 drops questions of meaning on the head's own reading

§7 says: "the six belt questions under tracker #9 were taken over by the head on 29 October and should leave Will's list". Those questions ask whether two cells may sit at one point, whether to carry "coverage" beside L2, whether activation means directedness or intensity, whether a cell with zero activation is present, and whether cells have size (D R1 items 3–7). They are questions about what the theory says. The head took them under its own reading of W-049 "Ok. Go." (D §1e: "The head read it as handing it the 'belt' items"). This is exactly the pattern §2 item 4 calls a problem.

In the same section, D's items 36–39 are folded into question 7. Those items ask Will to confirm what the head already did: its 18 decisions on his queue, the web-conduct rule, "append, never edit", and the use of another account's packages. Question 7 asks him to approve future limits "as written". Approving future limits is not the same as confirming past acts.

Fix: list each of these on STATUS.md under "decided for you — say undo", one line each in plain words. Ask him once whether the #9 meaning questions are his or the head's.

### F4 (high). Fidelity: statements that do not match their inventory or the machine

I spot-checked 22 claims. 9 match. 13 are misstated or overstated:

| # | ORGANIZATION.md says | What the inventory or the machine says | Verdict |
|---|---|---|---|
| 1 | §2 #7 venv loads from a worktree "525 commits behind main" | `direct_url.json` → `…/loving-vaughan-7a9d78/package`; `import obelisk` from `/tmp` resolves there; `git rev-list --count` = 525 | matches |
| 2 | §1 "two 8-gigabyte proof caches" | `du`: 8.2G and 8.1G | matches |
| 3 | §2 #2 untracked file in an old worktree | `git -C repo-work-741609 status` → `?? theory/DECISIONS-20261022.md` | matches |
| 4 | §3 `obelisk-public` exists | exists, founder-owned, two GitHub remotes | matches (but see F2) |
| 5 | §2 #7 "check command … does not run on this Mac" | `which python` → not found | matches |
| 6 | §2 #8 disk 84% full; 16 of 20 GB in the two caches | `df` 84%; F §1d | matches |
| 7 | §2 #10 mirror's visible files behind | mirror `repo` HEAD = `ca300ff` | matches |
| 8 | §2 #5 duplicate Lean under `formalization/lean/` | `cmp`: all 7 identical | matches, but it is a copy of the 7 original modules, not of "the proofs" (26 modules) |
| 9 | §1 "three copies of the theory text that disagree in 16 places" | The 16 conflicts (K1–K16) are between **two** texts, CURRENT-POSITION and THEORY (A §1h, P5) | misstated |
| 10 | §1, §2 #3 "26 … rulings, rules and preferences exist only in the chat transcripts (not in git, not backed up)" | G §1d's 26 items are those absent from APPROVALS, CLAUDE.md, memory and the handover notes. Its own "Elsewhere" column puts more than ten of them in committed run records (RECORD-PROPOSAL, dialogue.md, the packets). `tmutil isexcluded ~/.claude/projects` → `[Included]`; latest Time Machine backup is 2026-10-29 10:27 (also E §3 item 3) | misstated twice: some are in git, and the transcripts are backed up |
| 11 | §2 #6 "19 tests fail by design" | I reran it: 21 failed, 114 passed. Of the 19 in the register suite, 17 are fixture tests that fail because a Canonicle folder is missing (C §3 problem 4). Only 2 fail "by design" | misstated |
| 12 | §2 #9 "three notes say it is not [committed]" | B names two (`20261027-lead-handover-2`, `20261027-head-batch-2`). The run's own RESULTS says "should not be committed", which is a different statement (B §1.4, §3.5, §4.9 "Correct the two notes") | misstated (two, not three) |
| 13 | §2 #8 "19 Claude worktrees" | `git worktree list` gives 20 lines: the main checkout, 18 Claude worktrees and arkenOS's one. F's table and its footnote say 18 (its problem 1 says 19, which is F's own slip) | misstated |
| 14 | §2 #8 "9 [branches] holding nothing main lacks"; Step 2 "the 28 landed branches" | `git cherry main`: the head-2 branch has 2 commits not on `main` (`c3b3007`, W-058, is not an ancestor of `main`). The backup branch has 2. Seven are fully on `main` (D §1d) | overstated. The two non-landed branches matter for F8 |
| 15 | §2 #4 "About 24 of the last 29 rulings were one word on the head's pick" | D §1e: about 24 adopt the pick, but several are long typed sentences (W-041, W-044) | overstated ("one word") |
| 16 | §3 "An uncommitted edit of Will's vanished … no record says why" | G §1c, 10-22 07:56: "okay discard. yes." (the stray ONTOLOGY.md edit). Nothing establishes that the edit was Will's own | misstated. The reason is in inventory G |
| 17 | §3 "A sixth lead is missing" (obelisk-b7 only) | G §3 problem 3: two missing, obelisk-b7 and fervent-allen (the 10-22 lead that W-016 to W-023 cite) | incomplete |
| 18 | §3 "Two readers disagree on the Lean size figure" | Nobody disagrees: H quotes 12,900 "unverified", and A gives no line count. Measured: `cat theory/proofs/lean/Obelisk/*.lean \| wc -l` = 11,944 lines in 26 modules | misstated. Give the measured figure |
| 19 | §3, Q13 "a personal Gmail address is committed in one evidence file"; pick "mask the address now" | The address in `records/runs/20261022-what-occupies/evidence/aggregation-characterization.md` is the same address as the author e-mail on 599 commits of `main` (checked by comparison, without printing it; E §1d says the same) | misleading. Masking one file protects nothing. The real question is whether the history may ever leave the machine |
| 20 | §3 the Obsidian vault is "synced to his phone" | E: Sync is switched on and "meant to sync"; nobody verified that it syncs | overstated |
| 21 | §4.6 corrects W-048's "verbatim" only | W-048's own `scope` field already says "Will clicked the button 'Merge' … drafted by the head". D §1e marks six button rows (W-036, W-045, W-046, W-048, W-057, W-058), and G adds W-031 | too narrow: the problem is the field naming, on every button row |
| 22 | §1 "every result has a brief, a review and an issue number more often than not" | B §1.1: 52 of 116 folders have all four | ambiguous at best. Use B's numbers |

### F5 (medium). Renaming the head worktree breaks things the proposal does not mention

§4.1 renames the current head worktree to `.claude/worktrees/head`. Three things break:

- **The Lean build.** `theory/proofs/lean/.lake/packages/packages` is an absolute link to `/…/obelisk-head-handover-a8d468/theory/proofs/lean/.lake/packages` (I read it with `readlink`). The link in head-2's cache points to the same place.
- **The session.** Claude Code keys session folders under `~/.claude/projects/` by path. The running head session's working folder would disappear mid-session, and its transcript folder would be orphaned.
- **The records.** Every record that names the path would point nowhere.

Fix: make the *current* name the permanent one. "Fixed name" does not require a new name.

### F6 (medium). Pointing the environment at the head worktree brings the same trap back in every task worktree

`check_all.py` lines 110–113 compare the installed source with the checkout's source and report UNAVAILABLE on any difference. If the environment follows the head worktree, any task worktree that changes `package/` will still get UNAVAILABLE, and anything that imports without an explicit path will test the head's code. That is the "one worktree per task" design of §4.4 meeting the single editable install of §4.3.

Fix: choose the option §4.3 offers second (no editable install; every run and check sets the import path to its own checkout). Do the "did any recorded run import the old package" check **before** re-pointing anything.

### F7 (medium). Moving `.github/scripts` to `checks/` costs far more than it returns

- 1,207 tracked files cite `.github/scripts` (1,180 of them in run records, including their "How to check" commands).
- Every script finds the repository root as `Path(__file__).resolve().parents[2]` (`check_all.py:23`, `claims_register.py:64`, `check_proofs.py:491`, `research_link_targets.py:13`, and others). `checks/` is one level shallower, so every root would be wrong.
- `test_preserved_source_whitespace.py:7` uses `parents[4]`.
- The research contract counts `".github": 2` Markdown files.
- `check_all.py` records its own hash in its evidence.

The gain is a folder name. Fix: drop this from Step 3, or keep the folder and add a one-line README saying "these are the local checks; there is no GitHub".

### F8 (medium). "Every … hash written to a file first so any can be restored with one command" holds only for a while

Deleting a branch deletes that branch's reflog. Four commits are on no branch other than the ones being deleted: head-2's two (until the head branch merges) and the backup's two. After deletion they become unreachable, and `git gc` may prune them after its expiry. F §4 rec 3 suggests a tag on each tip.

Fix: tag the tips first, or write a `git bundle` into the archive. Then the "one command" claim holds for good.

### F9 (medium). Splitting APPROVALS into two files breaks checks and adds a store of Will's words

- `claims_register.py check --citations` confirms that every cited key exists in APPROVALS. The register holds 152 W citations, and carriers and records cite W-041, W-048 and W-057. If those rows move to `records/DECISIONS.jsonl`, either the check breaks or it has to read two files.
- One W- sequence spread over two files invites key collisions.
- Together with the new WILLS-WORDS.md, Will's words would live in four places: `current-source/RULINGS.jsonl`, `APPROVALS.jsonl`, `DECISIONS.jsonl` and `WILLS-WORDS.md`. The proposal treats that kind of duplication as a disease.

D R4 and A R5 both offer the cheaper route: a `kind` field on appended rows. Fix: tag rather than split.

### F10 (medium). Committing the 3 MB sector cache conflicts with the proposal's own ignore rule and with the record

- Step 0 item 5 extends `.gitignore` "so caches stop showing", and F rec 6 puts `records/runs/*/work/` in it. The cache lives at `records/runs/20261027-ident-test-v5/work/sector_cache.json`, which is also `mixed74.py`'s default path.
- v5's RESULTS decided "should not be committed, following v4's practice" (B §3.3).
- Committing it "at a fixed path" elsewhere breaks the default path. Committing it in place makes a run folder a library, the problem C 8 and B 4.5 name.

Fix: pick one route and say it. Either a cache folder outside the repository plus the rebuild command (`20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5`) with its checksum, or a commit in place with Will's word, amending v5's stated practice.

### F11 (medium). The arkenOS pick goes against Will's recorded words without quoting them, and retiring it breaks three things

Will on 10-22: "i just want everything to be integrated so arkenos can pick up work when it is working and claude can respectively" (E §2; G §1d item 13). The pick "retire" may still be right, but under principle 4 the question has to quote his words.

Moving `.arkenos/` to an archive (§4.1, §4.8) also:

- moves the Obsidian vault with Sync switched on (E rec 7: "moving a synced vault must be done in Obsidian, by Will or with him");
- breaks `.claude/agents/compass-47.md` line 10, which reads `.optimus/agents/compass-47/`;
- breaks `check_all.py`'s default output path into `.arkenos/runs/` (E rec 4 lists these dependencies first).

### F12 (medium). "Hermes's comments reach the head through the mirror's folder" cannot work as described

Hermes cannot write the export: it is owned by `agent`, with mode 755 (E §2). Will's 10-29 terms restrict permission changes on the agent side.

Fix: a drop folder owned by `founder` under `/Users/Shared` that the head reads. This needs no change on the agent side and is founder's to create, so ask Will.

### F13 (medium). "Mostly subtraction" adds about eight new pages that must be kept up to date

The new pages are STATUS.md, NOW.md, SETUP.md, LEADS.md, `records/runs/INDEX.md`, WILLS-WORDS.md, DECISIONS.jsonl and the tracker export, plus a `theory/history/` index. Step 4 makes four of them part of every merge. The 27 old pages went stale for exactly this reason.

STATUS.md's "the rules" section repeats CLAUDE.md. NOW.md is a fourth prose account of the theory that is "not a carrier", which is how THEORY.md went wrong (A P1: Will approved sentences in a file labelled not a carrier).

The arkenOS record warns: "do not build another governance system around this preference" (D P5). Fix:

- Fold NOW.md into STATUS.md's first section.
- Have STATUS.md point to CLAUDE.md for the rules rather than copying them.
- Generate INDEX.md and the tracker export by script.
- Give NOW.md (or that section) one review against the rulings each time a ruling lands (A R1's own mitigation).

### F14 (medium). Edition 3 bundles too much, and the plan for the theory files is incomplete

- A R2 says the four overdue approved wordings (W-004, W-006, W-009, W-011) "could go first as a small TC with his nod". Bundling them into a full restructuring delays applying his own words behind a large review.
- W-051 ("Favored only") is listed for a new carrier statement (§4.6), yet A P6 classes it as a programme decision ("how to report results"), the very kind §4.6 moves to DECISIONS.jsonl.
- The tree in §4.2 leaves out THEORY.md, which holds approved sentences and is pinned by the research contract, along with CONNECTED-RESEARCH.md, REFERENCES.md, `conjectures/`, `sources/` and CLAIMS.jsonl. Where each one goes must be said.

### F15 (medium). The plain-words rule is broken in the questions to Will (§6)

Labels Will did not coin, used in what is put to him:

- "step 0" (Q1)
- "step 2" (Q4)
- "landed branches" (Q4)
- "section 4.4's list" (Q7)
- "edition 3" and "section 4.6" (Q8, Q11)
- "the register" (Q9; never explained to him)
- "register rows" and "proof only" (Q11)
- "bytes", "original import" and "build root" (Q10)
- "the programme design's seven choices" (Q12, which does not say what the choices are, so he cannot answer)

The opening glossary does not cure this: the rule forbids the labels in questions, it does not ask for them to be defined. §6 does obey "one at a time with the head's pick". §4.4 does quote his words ("no just give me the prompt").

**The five passages a non-technical owner is least likely to follow:**

1. §4.2, the code-block tree (`APPROVALS.jsonl`, `formalization/RULES.md`, "one build root that checks all 26 modules", `tracker/issues.jsonl`).
2. §4.3, first two bullets ("One Python environment (`~/.venvs/obelisk`), installed from the permanent head worktree … or no install at all and every run sets its own path … the run-everything command actually runs the main tests"; "One Lean build … a build root that checks all 26 modules").
3. §4.6, Edition 3 ("the four overdue approved wordings applied (W-004, W-006, W-009, W-011), one-line statements added for the four rulings in no carrier (W-038, W-050, W-051, W-052). Done as a change record").
4. §4.5 ("Fixed status words …; real timestamps …; The start-up hook lists only branches with content not on `main`").
5. §6 Q10 ("The seven preserved proof files: may their bytes change? Pick: yes, with the original import recorded; otherwise a second build root beside them.").

**Rewrite of Q10, as it should reach Will:**

> "The oldest computer proofs were written before 22 October. They still describe two things you have since changed: they say a cell's height is fixed, and they say an agent is a cluster. They have been kept letter-for-letter as they came over from the old project, so we can show where they came from. May I update them to say what you have said since? I would keep a dated copy of the originals, so nothing is lost. Or should they stay frozen as history, with new proofs written beside them? My pick: update them and keep the dated copy."

That asks about meaning and a consequential restriction, which is what principle 4 wants. The mechanics (which file imports which) stay with the head.

### F16 (medium). Things the inventories raised that the proposal drops or waters down

- **The Context API key** (C rec 10, E): mentioned in §3, but there is no question asking Will to revoke or remove it.
- **The Obsidian vault's home** (E rec 7): no question, and the arkenOS archive move would carry it (F11).
- **`tools/drifting_groups/`**, never-committed arkenOS code in the main checkout (E rec 5): absent.
- **The roughly 100 dollars GitHub bill audit** (E §3 item 3): absent, and newly relevant given the pushes of 29 October.
- **Will's "real copy is arken. i mean claude code is running in founder"** (G §1d item 1): his own answer to "which copy is real". §4.1 should quote it as the warrant for "the Obelisk is obelisk-repo".
- **The tension between "I say we just focus on measuring L2" and W-055** (G item 9, a G priority): missing from the meaning list. So is the unanswered "obelisk teacher" (G item 16).
- **Memory consolidation** (G rec 5): the memory file `will-working-style.md` still says "three to six numbered questions", and six of thirteen memory files are stale. Every new head reads them. Absent.
- **Live code inside run folders** (C problem 8, B 4.5): `check_all.py` depends on `records/runs/20261027-checker-scope/resolve_external_modules.mjs`. Moving bookkeeping folders to `records/head/` breaks about 15 citations (B 4.6). Neither is in the migration.
- **`check_all.py` fails on eight run records with stray dollar signs** (C problem 6). Without fixing that, §4.3's promise "checks that come back green" does not hold.
- **The dead `package/tests/repository/`** (C problem 3) crashes test collection. SETUP.md has to deal with it.

### F17 (low). Questions that are routine judgement and should not go to Will as worded

- **Q13 masking:** the head should tell him the address is already on every commit (F4 row 19). The only real question is whether git history may ever be published.
- **Q4's branch mechanics:** ask Will one thing, "may I tidy away finished working copies, keeping a list so any of them can be brought back?". The how is the head's.
- **Q9:** what is Will's to decide is only "may the head stop keeping the sentence-by-sentence index up to date". Retiring the tests and changing the checks is the head's work under that answer.

---

## What I did not check

- The live tracker (I had no tracker access) and D's and H's issue counts (6 open, 86 of 206 future stamps, 27 issues marked as the head's judgement).
- GitHub itself (whether `obelisk-public` is actually visible to the public): I read only the local `PUBLIC-EDITION.md`. I did not read further into the founder account.
- The bodies of the transcripts, so G's count of 26 items and its 38 button clicks are not re-derived. I checked only that some items are in run records (from G's own column) and that Time Machine includes `~/.claude/projects`.
- B's per-folder classification (about 30 that matter, about 85 history) and H's count of 30 front doors.
- The disagreement between D's 40 questions and H's 13, item by item. I checked only the six #9 items and the four confirmations (F3).
- Whether any recorded run imported the stale package. Nobody has checked this, and it should be done before the environment is re-pointed (F6).
- Running processes in other worktrees (who opened `obelisk-head-3c27d6`).
- `check_all.py` and `claims_register.py check`. I reran only the `.github/scripts` test suite (21 failed, 114 passed).

tracker #104. REVIEW: pass with changes (17 findings). `records/runs/20261029-organization/review.md`

---

## Recheck, 2026-10-29 (tracker #104)

Reviewer: starscream. Rechecked `ORGANIZATION.md` v2 at commit `15b8374` on branch `claude/obelisk-head-handover-a8d468`, against the findings above. Read-only: I wrote only this appended section and committed nothing. Facts I re-verified on the machine: `PUBLIC-EDITION.md` (mtime 2026-10-29 00:56, source 13afad7 plus head-2's 45aea6b); `Obelisk_real` remote and its pushed `origin/main`; the mirror HEAD `ca300ff`; 26 Lean modules with 11,944 lines; the 12 branches in the start-up hook; and G's items 9 and 16 and W-055's wording in inventories D, G and H. I did not rerun the test suite, because no script changed since my first run (21 failed, 114 passed).

### Verdict: PASS WITH FIXES

All four high findings are fixed. The GitHub question now comes first. Step 0 no longer refreshes the mirror, changes permissions, publishes anything or touches Will's issue. The six meaning questions stay on his list. The numbers match the F4 table. What remains is small wording in §6 and three items dropped from F16. The head can fix these without another recheck. Q1 must be corrected before it is put to Will (N1).

### F1–F17

| # | Status | One line |
|---|---|---|
| F1 | partly | Mirror refresh held, permission change put to Will, STATUS.md now a draft, #5 left to him, commits mapped and not rewritten, no download, and the "undone with a word" claim removed. WILLS-WORDS.md is now behind his word (§4.2), but the exclusions I asked for (the account e-mail and the 10-22 slur) are not named, and no question in §6 asks for his word on it, even though §4.8's plan for the mirror depends on it. |
| F2 | applied | Q1 comes first, §3 quotes "This new public repository" and names `legacy-private`, and the mirror stays frozen until he answers. But see N1 on "Yesterday". |
| F3 | applied | §7 keeps the six #9 questions on his list. Q7 asks whether they are the head's. Past acts go to "decided for you, say undo". |
| F4 | applied | All 14 rows checked: 2 texts; 26 items, about ten in run folders and the transcripts in Time Machine; 21 failures split 17/1/1/2; two notes; 18 worktrees; 7 landed plus 2 not landed; "a word or a short reply"; the ONTOLOGY discard on his word; two missing leads; 11,944 lines (re-measured); the author e-mail on 599 commits; vault sync unverified in §3; seven button rows; 52 of 116. The phone-sync claim comes back in Q15 (N5). |
| F5 | applied | The head worktree keeps its current name, and the reason is stated. |
| F6 | applied | No editable install; each run sets its own import path; the stale-import check comes first. |
| F7 | applied | `.github/scripts` stays in place with a one-line README. |
| F8 | applied | Every tip is tagged and the set bundled into the archive before any deletion. |
| F9 | applied | One rulings file, tagged by kind. |
| F10 | applied | The cache goes in `~/Library/Caches/obelisk/` with its rebuild command and checksum, is not committed, and the run-folder copy is left alone. |
| F11 | applied | Q3 quotes his 10-22 words. §4.8 names the three things that read the arkenOS record and says the vault moves only in Obsidian, with him. |
| F12 | applied | A drop folder owned by founder, put to him (Q17). |
| F13 | applied | NOW.md folded into STATUS.md. STATUS.md points to CLAUDE.md for the rules. INDEX.md and the tracker export are generated. The theory section is reviewed when a ruling lands. |
| F14 | applied | The four wordings go first as a small separate change. W-051 is tagged as a reporting decision. The tree now places THEORY.md, CONNECTED-RESEARCH, REFERENCES, conjectures, changes, sources and CLAIMS. |
| F15 | applied | §6 is free of the listed labels, and Q10 is my rewrite word for word. Remaining small slips are N2–N5. |
| F16 | partly | Added: the key (Q14), the vault (Q15), the bill audit, "real copy is arken", L2 against W-055 (Q16), memory consolidation, the dollar signs and the dead test folder. Missing: (a) "Why isn't the obelisk teacher being used" (G item 16, unanswered) is nowhere. (b) `tools/drifting_groups/` is mentioned in §3 but has no step and no question. (c) `check_all.py`'s dependency on `records/runs/20261027-checker-scope/resolve_external_modules.mjs` (live code in a run folder) has no migration step. |
| F17 | applied | Q13 now asks only about publishing the history, Q4 asks only "may I tidy away", and Q9 asks only "may the head stop keeping it". |

### New findings from the revision

- **N1 (medium; Q1 is the question put now). "Yesterday" is wrong.** `PUBLIC-EDITION.md` says "prepared on 2026-10-29", and the file was written at 00:56 on 29 October, which is today. §3 itself says 29 October. The error came from my own suggested wording in F2. Say "Early this morning".
- **N2 (low). Q13 calls the author address "the project's e-mail address".** It is Will's personal address (F4 row 19). The question exists so he can decide whether the history may leave the machine, and he needs to know it is his own address. Say "your personal e-mail address".
- **N3 (low). Q16 misquotes him.** W-055 is "Keep it given from outside", and he said it about L2 (D, H). Q16 renders it as activation being "Keep[t] given from outside". Quote it exactly and say what it was said about.
- **N4 (low). Step 0 says it "deletes nothing" but deletes in two places.** Item 5 replaces stale memory notes with one note, and memory notes are the user's auto-memory. Item 2 removes the editable install. Keep the old notes in the archive (or say they are kept), and say plainly that the install is removed. Q2's "tidies the notes" is then accurate.
- **N5 (low). Q15 states the vault sync "to your phone" as fact.** §3 correctly says this was not verified. Say "set up to sync, perhaps to your phone".
- **N6 (low). Step 0 item 6 edits the mirror's README before Q1 is answered.** The mirror is what the outward edition reads. The edit is text only and harmless, but it contradicts "nothing sent outward" in spirit. Do it after Q1.
- **N7 (low). Small departures from "the head's pick" and plain words.** Q15 and half of Q5 give no pick ("yours to say"), though the head could offer one. Q1 and Q16 rightly have none. Q11's "pending sentence" and Q7's "specialist" are mild jargon. Seventeen questions plus the §7 list is a long queue for one-at-a-time asking. STATUS.md's cap of "about seven at a time" should govern the order.

### What I did not check in this recheck

GitHub visibility. The tracker. The test suite (no script changed). Inventory items not cited in F1–F17.

tracker #104. REVIEW (recheck): pass with changes (7 new low/medium findings; F1 and F16 partly applied). `records/runs/20261029-organization/review.md`

Edit note (2026-10-29, head): dollar amounts in this file spelled out as "dollars" so the document renderer does not read them as math; nothing else changed.
