# How all things Obelisk should be organized (tracker #104)

Written by the head session "Obelisk head", 2026-10-29, after reading everything: eight reading agents each read one area and wrote an inventory in `inventory/` (A theory text, B run records, C software and the machine, D rules and the tracker, E the arkenOS and Hermes side, F folders and git, G the chat transcripts and memory, H everything written for Will). Reviewed by starscream (`review.md`, verdict "pass with fixes", 17 findings) and rechecked (7 small further findings); this is the third version, with all of them applied. Every claim below names its inventory, where the evidence is. Nothing in this file is decided: it is a proposal, and every step that deletes, moves theory text, sends anything outward, or changes a rule waits for Will's word.

Will's instruction, verbatim: "you are now the head session. read literally everything. and then figure out how we should organize all things obelisk so that it is clean and coherent moving forward... consider everything like environment, folder roots, etc etc and keep in mind i'm not super technically savvy with all of this."

A few of the project's own words, explained once and then used freely among agents (none is used in the questions to Will in section 6). A *ruling* is an answer of Will's, kept one per row in `theory/APPROVALS.jsonl` with a key like W-031. A *change record* is a reviewed document that carries a ruling into the theory text (`theory/changes/`, keys like TC-026). The *tracker* is the issue list on the claude.ai page. A *worktree* is a separate working copy of the repository that one Claude session works in. The *head* is the one session Will talks to. *arkenOS* is the desktop agent app Will ran on this Mac from 20 to 22 October; *Hermes* is a different assistant, on the other Mac account, that talks to Will on Discord. *main* is the agreed copy of the project; nothing reaches it without Will's word. The *register* is `theory/CLAIMS.jsonl`, a sentence-by-sentence index of the approved theory with the ruling that approved each sentence.

---

## 1. The picture in one paragraph

The science is careful and the history is clean: every move of `main` since 22 October was a plain forward step, nothing was ever rewritten, the stash is empty, no remote exists, and 52 of the 116 run folders have all four of a brief, a result, a review and an issue number. The organization around the science is not clean. In eight days the project produced 30 separate pages addressed to Will, each claiming to say where things stand; 116 run folders with no index and no status line; 18 working copies of the repository of which 3 are in use; two theory texts that disagree in 16 places; a claims register whose own check fails and whose rebuild is forbidden; a Python environment that silently runs code from an abandoned copy; two 8-gigabyte proof caches; 26 of Will's own rulings and preferences that are in none of the designated records; and copies of the work leaving the machine by routes this repository never recorded. None of this is anyone's fault in particular. It is what happens when six sessions in eight days each add a page instead of updating one, and when nothing is ever removed. The fix is mostly subtraction and one habit: one home, one page for Will kept up to date in place, one index for the records, one way to run the checks, one working copy per task that disappears when the task is done, and a short written limit on what the head may decide alone.

## 2. What I found, ranked

| # | Finding | Evidence |
|---|---|---|
| 1 | **There is no front door.** The root README describes a different workspace (Canonicle) and never mentions Will's decisions, the head or the tracker. 27 pages for Will were written between 22 and 29 October, none updated in place; the same question appears under up to six names across at least ten numbering systems. | H §1a, §3 problems 1–2 |
| 2 | **Nobody can see what waits on Will.** The tracker shows 6 open issues owned by him. Counting every place a question sits (closed issues with "Will's" in the status text, two change records, a predictions file, an untracked file in an old worktree with ten register rows waiting since 22 October), one reader counts 40 questions and another 13. Section 7 reconciles them. | D §3 P1; H §4 |
| 3 | **Will's own words are not all on record.** 26 rulings, rules and preferences are in none of the designated records (the rulings file, CLAUDE.md, the memory notes, the handover notes); about ten of them survive only in run folders nobody would search, the rest only in the chat transcripts, which are not in git (they are in Time Machine). 38 of his 272 messages were clicks on wording a session drafted, and the record's "verbatim" field does not say which. Two of his arkenOS-era rules ("do not make Will a messenger to Hermes"; "a desktop interface is a requirement") exist only in arkenOS's notes. | G §1d, §3 problems 1–2; E §3 problem 3 |
| 4 | **The head's authority grew without a written limit.** About 24 of the last 29 rulings adopted the head's pick, most with a word or a short reply. Under "feel free to use your judgement", the head decided 18 queue items itself, took six questions about the theory's meaning off Will's list on its own reading of "Ok. Go.", applied two change records before Will's word, added an agent rule marked "Will to confirm" (never confirmed), and used another account's installed packages after a reviewer said that needed his ok. Each is marked; none is hidden; there is no one list he could scan to undo one. | D §3 P2, §1e; H §3 problem 7; review F3 |
| 5 | **The theory text has no single current edition.** The approved file keeps every old sentence in place with the ruling as a note beside it (one paragraph is about 1,000 words); the readable file calls itself "not a carrier" though Will approved sentences in it; four of his approved wordings from 15 October never reached the text ("nix the last sentence" is still there); four later rulings are in no carrier at all; the computer proofs still encode two withdrawn ideas (fixed height; agent as a cluster) and the checks forbid fixing them. A byte-identical second copy of the seven original proof files sits under `theory/formalization/lean/`. | A §3 P1, P2, P5 |
| 6 | **The claims-register machinery costs more than it returns.** Its check fails ("stale: run build") while build is forbidden; of the check-script suite's 135 tests, 21 fail: 17 because a Canonicle folder is missing, 1 from the Python version, 1 a dead whitespace test, and only 2 that say anything about Obelisk; every new ruling makes the register drift further; four change records (about 52 KB) existed only to annotate its rows; it forced ruling tags out of the theory text. | A §3 P3; C §3 problem 4; review F4 |
| 7 | **The environment is held together by memory.** The shared Python environment loads the package from an abandoned worktree 525 commits behind main; the one "known" test failure since 21 October is that, not the code. The document checks borrow libraries from the other Mac account's folder. Lean is not on the command path. A 3 MB cache is hand-copied into six places. The check command written in CLAUDE.md does not run on this Mac (no `python`; a dead test folder crashes collection). The run-everything command also fails on eight run records that contain stray dollar signs. | C §3 problems 1–3, 6; F §3 problem 2 |
| 8 | **Clutter outnumbers live work six to one.** 18 Claude worktrees, 3 in use; 12 branches "ahead of main", of which 7 are fully on main and 2 more (head 2's and a backup) hold commits that are not; 18 merged branches kept; folder names that do not match their branch; two 8 GB proof caches (16 GB of the 20 GB the project folder occupies); 7 GB of exports in a temporary folder; the disk 84% full. The start-up check reports the 12 branches as errors every session, so everyone ignores it. | F §1b–§1c, §3 problems 1, 4–6; D §1d |
| 9 | **The records are 94% of the repository and have no index.** 116 folders in eight days, 289 of 306 MB; about 30 still matter, about 85 are history, and nothing in a folder says which. Corrections usually live in a later folder with the original left unmarked (the first motion test still reads "no"; the rerun said "yes"). A 38 MB cache is committed while two notes say it is not. 24 folders are head bookkeeping, not deliverables. Live code that the checks depend on sits inside run folders. | B §1.1, §3.2, §3.5, §1.4, §3.6 |
| 10 | **The boundary with the other systems is not what the rules say.** CLAUDE.md says arkenOS works in the main checkout and Claude never touches it; arkenOS has been idle since 22 October and every Claude merge rewrites that checkout's files. arkenOS's own instructions still say it alone owns commits. The shared mirror for Hermes looks current but its visible files are 114 commits behind, its README describes 23 October, and its transcripts folder carries the account e-mail in 37 files, readable by every account on the Mac. | E §2, §3 problems 1–2; D §3 P8 |

## 3. Things Will should know that are not about organization

- **Obelisk was published to GitHub on 29 October from the other Mac account.** A "canonicle-desk" agent made two repositories under `/Users/founder/Developer/`: `obelisk-public`, whose own page says "This new public repository" and names as its source the shared review mirror this project writes for Hermes, and `Obelisk_real` (17 GB, a catalogue of every recovered source). Both have GitHub remotes under the WILLxORxBILLY account and both were pushed; `obelisk-public` also has a third remote named `legacy-private`. I only saw the local folders; I did not visit GitHub and cannot tell who asked for them. This repository's rule is no GitHub, and arkenOS's notes mention an unexplained GitHub bill of about 100 dollars last month that was to be audited. Because the mirror feeds that publication, the mirror's visible files were not refreshed until Will answered question 1 (W-059, "Yes, I did", 2026-10-29); they were then brought to `main`. (F §1d, §3 problem 3; review F1, F2; E §3 problem 3.)
- **A live API key sits in the project folder.** `tools/context/.env.local` in the main checkout holds the key for a dormant paid research tool whose allowance is spent. Not read; existence only. Its value is in neither git history nor the mirror. (C §3 problem 10; E §1a.)
- **The commit author's e-mail is on every commit.** The address that appears in one committed evidence file is the same address stamped as author on 599 commits of `main`. Masking the one file protects nothing; the real question is whether this repository's history may ever leave the machine. (Review F4 row 19; E §1d.)
- **Private material inside the project folder.** Will's Obsidian notes vault (non-Obelisk notes among them, with sync switched on; whether it reaches his phone was not verified) lives under `.arkenos/`; a 154 KB YouTube transcript and nine Perplexity pastes are committed; essay text is stored four times. (E §1a, §3 problem 7; B §3.3.)
- **The uncommitted ONTOLOGY.md edit of 21 October was discarded on Will's word** ("okay discard. yes.", 22 October 07:56 UTC); a patch copy survives in arkenOS's records. No mystery, but the records never said so. (G §1c; E §3 problem 5.)
- **Two leads are missing from CLAUDE.md's history**: the 22 October session that W-016 to W-023 cite, and the parent-folder session of 23–24 October that dispatched the researchers and wrote the takeover prompt. (G §3 problem 3.)
- **The computer proofs measure 11,944 lines in 26 modules** (counted by the reviewer; an earlier memo's "about 12,900" was unverified). (Review F4 row 18.)
- **Never-committed arkenOS code** (`tools/drifting_groups/`, 50 files) sits in the main checkout. (E §3 problem 5.)

## 4. The proposed organization

Each part says what it looks like afterwards, in plain words, and what a non-technical owner would see.

### 4.1 One home, and a name for everything else

*The* Obelisk is `/Users/agent/Documents/obelisk/obelisk-repo`, branch `main`. Will said so himself on 22 October: "real copy is arken. i mean claude code is running in founder" (the arkenOS checkout, not the older copy on the founder account). Everything else gets a one-line label, written at the top of the README:

| Place | What it is from now on |
|---|---|
| `/Users/agent/Documents/obelisk/obelisk-repo` on `main` | the project |
| `.claude/worktrees/obelisk-head-handover-a8d468` (the current head worktree, kept under its current name; renaming it would break the Lean build's links and the running session) | where the head works, permanently; the next head continues here |
| `.claude/worktrees/issue-<N>-<word>` | one per open task; removed when the task closes |
| `/Users/Shared/obelisk-claude-review/` | a read-only mirror for Hermes, refreshed by a script at every merge once Will has said what it may feed (section 6, question 1) |
| `/Users/founder/Developer/canonicle/oversight/obelisk/` | the ancestor (before 20 October); not authoritative; its README's claim to be "the authoritative Obelisk record" is Hermes's to correct |
| `obelisk-public`, `Obelisk_real` on GitHub | outward editions made from the mirror, if Will confirms them; otherwise unknown |
| `.arkenos/`, `.optimus/` in the main checkout | arkenOS's history; moved to an archive folder beside the project only if Will retires arkenOS, and only after the three things that read them are re-pointed (section 4.8) |
| `~/Documents/obelisk-archive/` (new) | where everything historical goes: the arkenOS record, the 20 October hand-off packets, old exports, a backup of the chat transcripts, and a bundle of every deleted branch |

What Will sees: one folder he opens, always showing the agreed state; one archive folder he never needs to open.

### 4.2 The shape of the repository

```
README.md        what Obelisk is and where things live, one page (rewritten; the Canonicle text goes to history)
STATUS.md        the one page for Will, updated in place; its first section says what the theory says now (section 4.7)
CLAUDE.md        the rules only, short; who leads now in two lines; LEADS.md keeps the history
SETUP.md         how to run the checks on this Mac, one page (section 4.3)
theory/
  CURRENT-POSITION.md     the approved text, cleaned up so current sentences stand alone (needs Will; section 4.6)
  THEORY.md               the readable account; stays, labelled honestly as holding approved sentences
  formalization/RULES.md  the formal companion
  APPROVALS.jsonl         Will's rulings, one file, append only; each row tagged by kind (theory / merge / spending / process)
                          and from now on "typed" or "clicked" (section 4.6)
  CLAIMS.jsonl            the register, frozen as a dated index if Will agrees (section 4.6)
  CONNECTED-RESEARCH.md, REFERENCES.md, conjectures/, changes/   stay as they are
  sources/                sealed private evidence; labelled "not licensed, do not publish"
  proofs/lean/            the only Lean; one build root that checks all 26 modules
  history/                everything superseded, dated, with an index
package/         the software; attic/ for the dormant modules
.github/scripts/ the local checks, unchanged in place (renaming would break 1,207 references); a one-line README says "there is no GitHub"
records/
  runs/INDEX.md    generated by script: one row per folder: date, issue, kind, status word, for Will yes/no
  runs/<date>-<slug>/   deliverables only, one issue per folder
  head/            head notes, merge records, handovers, stand-downs as single files (moved only with Will's word; about 15 citations updated in the same step)
  WILLS-WORDS.md   everything Will has said that rules, instructs or states a preference, verbatim, dated, typed or clicked marked; a record, not rules (needs his word to exist)
  tracker/issues.jsonl   an export of the tracker written by script at every merge
design/          the programme design and specs (status labels corrected: proposal or in force)
```

What Will sees: a top level of five files he can read and five folders whose names say what they hold.

### 4.3 The machine

- **No installed copy of the package at all.** Every run and every check sets its import path to its own working copy. The present editable install is what makes the environment follow an abandoned folder, and an install that followed the head's folder instead would bring the same trap back in every task worktree. Before anything changes, the software owner checks whether any recorded run since 24 October imported the old copy.
- **One Lean build** in the head worktree, Lean on the command path, and a build root that checks all 26 modules. The second 8 GB cache goes when head 2's worktree goes.
- **The document-check libraries** installed once into the project (7.5 MB, versions already locked), not borrowed from the other account's folder. This is a download, so it waits for Will's word.
- **Caches in one place outside the repository** (`~/Library/Caches/obelisk/`), with the rebuild command and checksum written in SETUP.md; the run-folder copy stays untouched because a script's default path points at it. Not committed, in keeping with the run's own stated practice.
- **The checks made honest**: the dead test folder skipped or removed, the math renderer told not to scan run records (or the eight stray dollar signs fixed, which edits records and so waits for Will), the 17 tests that test a missing Canonicle folder retired.
- **SETUP.md** says all of this in one page: which Python, which command, where Lean is, what the two real known failures are. CLAUDE.md's "Checks" section points at it.

What Will sees: one page that says "to check everything, run this one line", and checks that come back green or say in one sentence why not.

### 4.4 Sessions, roles, and the head's limits

- **One permanent head worktree** under its current name. A handover is "STATUS.md is current" plus a two-line prompt. Will starts the next head himself from the prompt, as he asked on 26 October ("no just give me the prompt").
- **One worktree per task**, named after its issue, created when the issue opens and removed by the head when the issue closes (the tracker rule already says "close only with the merge"; this adds "and tidy up"). Work lands by merging the branch, not by copying its commits, so git can tell what is merged.
- **What the head may decide alone**, written in CLAUDE.md in a few lines: methods, wording, bookkeeping, budgets inside an approved cap, which specialist does what. Never alone: theory text, agent rules, standing rules, outside code or sites, spending above the cap, deleting anything, sending anything outward, moving `main`, and taking a question about the theory's meaning off Will's list. Anything done under "use your judgement" goes on the STATUS page under "decided for you since you last looked", each with "say undo".
- **Rules for working with Will** gathered into one short section of CLAUDE.md, with the one contradiction settled by him: "one question at a time" (handovers) versus "three to six numbered questions" (memory). Three rules only in arkenOS's notes are put to him to keep or drop: no relaying through him to Hermes; a usable desktop interface is a requirement; keep agent evaluation simple. The memory notes are then consolidated so they stop contradicting CLAUDE.md (six of thirteen are stale).
- **Specialists** stay as they are (six, as subagents of the head; reviewer never the owner).

What Will sees: a sidebar with the head and at most a few task sessions named after issues; a two-line answer to "what can the head do without me".

### 4.5 The tracker and the branches

- Fixed status words (open, waiting on Will, done, dropped); real timestamps (86 of 206 are currently in the future); history in one note list; one issue per question for Will, owner "will". Statuses he owns (tracker #5) change only on his word.
- The start-up hook lists only branches with content not on `main`, and names the matching issue. Commits that lack an issue number get one in a mapping file, never by rewriting commits.
- An export of all issues into `records/tracker/` at every merge, so the tracker is not the only copy.
- The clean-up: 15 finished worktrees removed, about 28 branches deleted. Before any deletion, every branch tip is tagged and the whole set written to a bundle file in the archive, so any branch can be restored for good, not only until git's expiry. The arkenOS task worktree and branch are left alone (tracker #3).

What Will sees: a tracker whose open list matches what exists, and a branch list of three: `main`, the head, and whatever is in flight.

### 4.6 The theory text

- **What the theory says now, in plain words**, becomes the first section of STATUS.md (not a separate file, so there is no fourth account of the theory to drift). Each paragraph ends with the rulings it rests on, and the section is checked against the rulings each time one lands.
- **First, a small change record** applying the four overdue approved wordings of 15 October (W-004, W-006, W-009, W-011): Will's own words, nothing new, one nod.
- **Then the clean-up of the approved text**: current sentences only, every superseded sentence moved to history with its date and ruling, duplicates removed, one-line statements added for the rulings in no carrier (W-038, W-050, W-052; W-051 is a decision about how results are reported and is tagged as such). Done as a change record, reviewed, every sentence shown before and after. Needs Will's word because it rewrites a carrier.
- **The register** frozen as a dated historical index; its failing tests retired; the cheap citation check kept and taught to read the kind tags. Needs Will's word (it changes a rule and a carrier CLAUDE.md names).
- **The Lean**: ask Will whether the seven proof files kept letter-for-letter from the old project may be updated (section 6, question 10); either way add one build root that checks everything; delete the byte-identical duplicate under `formalization/lean/`.
- **Rulings stay in one file**, tagged by kind rather than split (splitting would break the citation check and add a fourth place for Will's words). A "typed" or "clicked" mark on every row from now on; appended rows marking the seven button rows already on record (W-031, W-036, W-045, W-046, W-048, W-057, W-058).
- **Dead material** (reading path, old status files, pointer records to the other workspace, frozen upstream copies) moved to `theory/history/` with an index.

What Will sees: a `theory/` folder whose current files are few, and one page that reads like an explanation.

### 4.7 Will's page and Will's questions

- **STATUS.md**, one page, updated in place by the head at the end of every working session and at every merge, with fixed headings: what the theory says; what was tested and found; what waits on you (at most about seven at a time, each with a short plain name, the head's pick and a picture); decided for you since you last looked (say undo); your standing "not yet known" answers (never asked again until something new comes in); where things live. For the rules it points at CLAUDE.md rather than copying them. Older versions are git history, not new files. Until Will says it is how he wants to be told things, it is a draft, adopted by nothing.
- **No more memos, morning notes, batch reports or handover pages addressed to Will.** Run folders keep their results for the record. The 27 existing pages are left untouched and listed once in STATUS.md as superseded (no edits to old records).
- **Questions reach him as now, one at a time in chat**, with three changes: a picture and the head's pick first; a plain name that stays the same everywhere, numbers for the records only; and the words recorded as his are only what he typed, with button clicks recorded as "clicked the button labelled X, which sends: …".
- **One name per drawing**, chosen with him once (the tent; the one that keeps each cell within its own distance from the top point; the one that hangs copies of the cone below each cell; the thin standing one), used everywhere, with a table of old names for agents.
- **The claude.ai pages** (tracker, 3D explorer) stay as windows, not homes: the explorer's branch merged and its grid file's rebuild command written so it opens from a file in the repository; the tracker exported into the repository at every merge.

What Will sees: one page, always the latest, and one question at a time.

### 4.8 The other side

- **arkenOS (Will's answer, 2026-10-29, W-061: "retire it but i want things to be set up such that arkenOS can pick up new work as i see fit. how can this be allowed for?").** The design that allows for it is in `ARKENOS-REENTRY.md` beside this file: retired as lead, its home left in place, a notice at the top of its instructions, and a short re-entry procedure. The paragraph below is the original question as put. His call, put with his own words of 22 October in front of him ("i just want everything to be integrated so arkenos can pick up work when it is working and claude can respectively"). If retired: a one-paragraph notice at the top of its two instruction files saying who leads and that `main` has moved on; its record moved to the archive after the three things that read it are re-pointed (the adviser agent's brief, the check script's default output folder, the records README's pointer) and after the notes vault is moved in Obsidian with Will, never by hand; the main checkout then becomes Will's reading copy of `main`. If paused: the same notice plus the rule that it works in its own worktree like any worker. Either way the CLAUDE.md wall paragraph is reworded to say truthfully that the head's merge updates the main checkout's files.
- **The mirror for Hermes**: refreshed by one small script at every merge (visible files current, date and commit at the top), once Will has said what it may feed; its README rewritten; its transcripts folder replaced by the curated words file (it carries the account e-mail and is world-readable; a plain permission change cannot make it founder-only without also cutting Hermes off, so this is put to him, not done). Will's rule "do not make Will a messenger to Hermes" put to him to keep or drop; if kept, Hermes's comments arrive in a drop folder the founder account owns under `/Users/Shared`, which the head reads; nothing on the agent side changes.
- **The GitHub editions** acknowledged in the README once Will says what they are; the old GitHub bill audit revived if he wants it.
- **The old hand-off packets and exports** (about 300 MB in `/Users/Shared`, 32 GB in the founder account's exports, 21.6 GB on the backup volume) are Will's to archive; this repository does not touch them.

## 5. The migration, in order

Each step says who does it and whether it deletes, sends outward, or changes a rule. Nothing of those three kinds happens before Will's word, and every deletion is tagged and bundled first so it can be undone for good.

**Step 0, now, head's call: deletes nothing in the project, sends nothing outward, changes no rule and no theory text.** Each item is a file the head may write or a correction of a false statement in the records. Two things outside the project are changed and said so: the stale notes Claude keeps between sessions are replaced by one current note (the old ones are copied to the archive first), and the installed copy of the package that points at the abandoned folder is removed (nothing is downloaded).
1. A draft STATUS.md (section 4.7), marked "draft until Will adopts it"; a generated `records/runs/INDEX.md`; the false status lines in the records corrected (B §4.9); the stale "NOT RUN" header of the 29 October results file corrected.
2. SETUP.md written; Lean put on the command path; the software owner's check of whether any recorded run since 24 October imported the old package (nothing re-pointed until that is known; the re-pointing itself is done without any download, by removing the editable install and setting import paths).
3. The tracker exported into `records/tracker/`; its five free-text statuses reworded without changing what they say is Will's; a mapping file for the commits without an issue number.
4. The start-up hook fixed to list only real unmerged work; `.gitignore` extended so caches stop showing as new work.
5. The memory notes consolidated: the stale state logs copied to the archive, then replaced by one short current note pointing at CLAUDE.md and STATUS.md; the question-cadence contradiction marked as waiting on Will.
6. Nothing in the mirror is touched (not even its README) until question 1 is answered.

**Step 1, needs Will's word, one sitting, in this order (section 6):** the questions.

**Step 2, after his word, deletes (tagged and bundled first):** close the stale sessions; remove the 15 finished worktrees and head 2's 8 GB cache; delete the landed branches; remove the 7 GB of temporary exports; move the arkenOS record and the dead theory files to the archive and `theory/history/` after re-pointing what reads them; withdraw the untracked decisions file; settle the third-party texts; install the document-check libraries.

**Step 3, theory and rules, each as its own reviewed change with his word:** CLAUDE.md shortened and the head's limits written; the rules for working with him gathered; the small change record for his four 15 October wordings; the clean-up of the approved text; the register frozen; the Lean build root and the duplicate removed; kind and typed/clicked tags in the rulings file; the records README rewritten with the supersession and bulk-data rules; the head's bookkeeping folders moved to `records/head/` with citations updated.

**Step 4, keep it clean:** INDEX.md, the tracker export and the mirror refreshed by script at every merge; STATUS.md updated at every merge and session end; one worktree per issue removed at close.

## 6. Questions for Will, in order, one at a time

Each in plain words, with the head's pick. Only the first is put now; the rest follow one by one, and each also goes on the STATUS page's list.

1. **Early this morning (29 October) something on your other Mac account (the "founder" account) made a public copy of Obelisk on GitHub.** Its own page says "This new public repository", and it was built from the copy of our work that we keep for Hermes to read. A second, private, 17 GB copy of every recovered source was pushed as well. Did you ask for this? Pick: none; only you know. If yes, I write them into the project's front page as outward copies and keep refreshing the copy they read from. If no, you should look at them, and I keep the Hermes copy frozen until you say.
2. **May I do the safe housekeeping now?** It writes a few new pages (a draft of your one page, an index of the records, a setup page), corrects false statements in the records, and tidies the notes Claude keeps between sessions. It deletes nothing, sends nothing outside the project, and changes no rule and no theory text. Pick: yes.
3. **arkenOS, the desktop app you ran from 20 to 22 October.** On 22 October you said: "i just want everything to be integrated so arkenos can pick up work when it is working and claude can respectively." It has not run since, and its own instructions still say it alone may change the project. Do you want it able to pick up work again, or shall I retire it and keep its records as history? Pick: retire it; the main folder then becomes the copy you open to read the agreed state.
4. **May I tidy away the finished working copies?** There are 18 and 3 are in use. I would first write down every name so any of them can be brought back, then remove the finished ones and free about 15 GB of disk. Three old Claude sessions are still open in them; you would close those first. Pick: yes.
5. **Three rules you gave the earlier system, not written anywhere Claude reads: keep or drop?** "Do not make Will a messenger to Hermes." "A usable desktop interface is a requirement; do not substitute command-line-only work." "Keep agent evaluation simple." Pick: keep all three; for the second, the 3D explorer page and your one page count as the interface, so it costs nothing to keep.
6. **One question at a time, or three to six numbered questions?** You have said both. Pick: one at a time, with a picture and my pick.
7. **What may the head decide without you?** My proposal: how a job is done, wording, bookkeeping, spending inside a cap you set, which of the six helper agents does what. Never without you: the theory text, the rules, anything outside the project, anything deleted, anything on the agreed copy, and taking a question about what the theory means off your list. Pick: as written. (What the previous heads already decided under "use your judgement" will be on your page, each with "say undo"; the five questions about the theory's meaning that a head took over on 29 October are put back on your list unless you say they are the head's.)
8. **May I clean up the theory's approved text so that every current sentence stands alone**, with the old sentences moved to a dated history? You would see every changed sentence before and after, and nothing new would be said. First, separately, your four 15 October wordings that never reached the text would be applied. Pick: yes to both, the small one first.
9. **May the head stop keeping the sentence-by-sentence index of the theory up to date?** It is an index that lists every approved sentence with the message of yours that approved it. It can no longer be rebuilt, its check fails every time, and keeping it has forced changes to how the theory text is written. I would keep it frozen as history, dated, and keep the one cheap check that every ruling cited actually exists. Pick: yes.
10. **The oldest computer proofs were written before 22 October.** They still describe two things you have since changed: they say a cell's height is fixed, and they say an agent is a cluster. They have been kept letter-for-letter as they came over from the old project, so we can show where they came from. May I update them to say what you have said since? I would keep a dated copy of the originals, so nothing is lost. Or should they stay frozen as history, with new proofs written beside them? Pick: update them and keep the dated copy.
11. **Nine results the computer proved on 22 October have been waiting for your word since then** (a tenth item is one sentence of the formal text that was drafted and never ruled on). For each: take it into the theory, take it in your own words, record it as "proved, not adopted", or reject it. They will come one at a time, in plain words, with a picture. Pick: "proved, not adopted" for all nine until the text clean-up (question 8) is done; then revisit.
12. **Your rulings as recorded: may I mark, on every one, whether you typed the words or clicked a button whose words a session wrote?** Seven on record were clicks. Nothing changes in what they decided. Pick: yes.
13. **The repository's history carries your personal e-mail address on every change, and a few committed files hold pasted text from other tools and a transcript of a talk.** Nothing needs doing while the history stays on this machine. Is the history ever to be published or copied off this machine? Pick: not as it stands; if ever, a cleaned copy is made, not the history itself.
14. **A key for a paid research tool, no longer used, sits in a file in the project folder.** Shall I ask you to revoke it, or leave it? Pick: revoke it (that is done on the tool's website, by you).
15. **Your notes vault**, the one the earlier system set up and switched on to sync (perhaps to your phone; not checked), sits inside the project folder with notes that are not about Obelisk. Do you still use it? If yes, we move it out together in the notes app; if no, it goes to the archive with the rest. Pick: move it out together, since its last note is from 21 October and it holds personal notes.
16. **On 22 October you said: "I say we just focus on measuring L2 because L3 is even more unmeasurable without L2."** On 29 October, asked whether L2 (how active the system is) is supplied from outside or worked out from the cells, you said "Keep it given from outside". Do both still hold, and if so, what does "measuring L2" mean now? Pick: none; a question of meaning.
17. **Where should Hermes's comments arrive?** If you keep "do not make Will a messenger to Hermes", the simplest is a folder your other account owns in the shared place, which the head reads. Pick: that folder.

18. **Will's words as a page in the project**: may the head keep one page quoting, dated and verbatim, everything you have said that rules, instructs or states a preference (leaving out the account e-mail, pasted text from other tools, and the one message of 22 October that the rulings file already leaves out)? It would be a record, not rules; nothing on it is adopted by being there. Pick: yes.
19. **On 22 October you asked "Why isn't the obelisk teacher being used"**; the session found nothing by that name and you never said where it lives. What is it? Pick: none.
20. **May the software be installed into the checking environment from the head's working copy?** Nothing would be downloaded (it was tried offline on 29 October and undone when the reviewer said an install needs your word). Without it, nine checks of the installed command fail for lack of an install, not for any fault; with it, the checks return to one known failure. Pick: yes.

The practical list and the questions of meaning that reader H built (section 7) are separate; they go on STATUS.md and come one at a time after these, never more than about seven showing at once.

## 7. The open-question count, reconciled

Reader D counted 40 questions waiting on Will plus one parked; reader H counted 13 plus five standing "not yet known" positions. Both are right about what they counted. D's 40 become H's 13 when: the ten register rows are one item (question 11 above); D's four "confirm what the head did alone" items go on the STATUS page as "decided for you, say undo" rather than being re-asked; "merge the CLAUDE.md change" is this exercise's own closing step; and the five standing "I don't know yet" answers are listed so nobody asks again, not counted as waiting. The five questions about the theory's meaning under tracker #9 that the head took over on 29 October (two cells at one point; coverage beside L2; directedness or intensity; zero activation; cell size) are **not** removed: they stay on Will's list until he says otherwise (question 7). The list that goes on STATUS.md is therefore H's seven practical and six meaning questions, plus those five, plus question 16 above, plus the five standing positions.

## 8. What this exercise did not read, and what it did not verify

The readers' own "not read" lists are in each inventory's section 5; the main gaps are the bodies of the 107 sealed source transcripts under `theory/sources/`, the 198 subagent transcripts, the bulk data and scripts in the run folders (names, sizes and heads only), the 11,540 files of arkenOS's run records (board and headings only), Hermes's own files (permission denied), and GitHub itself. Not verified: whether any recorded run imported the stale package through the shared environment (to be checked before anything is re-pointed); who opened the session seen in the stub head worktree on 29 October (no process is there now; most likely a reading agent); whether the GitHub repositories are visible to the public (their page says so; not seen). The one-page "current state" draft in H §4 is marked where unverified and will be checked line by line before it becomes STATUS.md. The reviewer's checks and their limits are in `review.md`.

tracker #104. Status: inventories complete and committed; proposal reviewed (pass with fixes) and revised; waits on Will's word on question 1.

Edit note (2026-10-29, after the step-0 review): dollar amounts spelled out as "dollars" in this file, in `review.md` and in `inventory/E-arkenos-hermes-export.md` so the document renderer does not read them as math; the mirror line in §3 and the count of tracker #9 questions (five, not six) corrected on the reviewer's findings.
