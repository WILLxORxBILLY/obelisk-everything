# Verification of the package

Agent-written 2026-11-08, from about 23:10 CST, by the coordinating Raphael Rooms session. It replaces the version of 21:39, which was wrong by the time the reports below were written. Nothing in it is Billy's words. Paths are relative to `/Users/wrm/Developer/billy/` unless absolute.

## Where this stands

- Billy's order, 22:11:07: "i don't trust you. go back and verify before i do any sort of handoff".
- Four independent agents checked the package read-only (V1 to V4 below). Three agents then rewrote the package from those reports. This session rebuilt the checker and wrote this file.
- A fifth agent, given none of this session's reasoning, re-checked the rewritten package against the four reports and on its own (V5, last section). Its findings were fixed. A sixth agent then checked those fixes (V6, last section), and what it found was fixed too.
- Nothing has been committed, pushed or sent.

## How to re-run the checker

~~~~text
python3 -E -s -B /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/check_package.py
~~~~

Standard-library Python, any working directory. It writes nothing; `-B` keeps bytecode out of the model folders. The test suite takes most of its time. Exit code 0 on PASS, 1 on FAIL.

## What the checker checks

- **Checksums.** Every file in the four model folders (`notes/cone-model/`, `notes/reconciliation-20261107/`, `notes/ontology-handoff-20261107/`, `notes/ontology-cube/`), raw data and pickles included, every file in this package except `CHECKSUMS.sha256` itself, and the obelisk-theory zip, `/Users/wrm/Downloads/obelisk-theory-main.zip`. Only `.DS_Store` and `__pycache__` are left out. The session transcripts are not hashed, because live sessions append to them; the rulings builder re-reads them and checks every entry against them instead. The list's first line says when it was written and over how many files.
- **Paths.** Every path in the package's `.md` files, backticked or not, quoted or not. An absolute path must exist. A relative path must resolve to exactly one file, from the file's own folder, a folder named in the section heading, this package, `/Users/wrm/Developer/billy/` or its `notes/` and `handoffs/` folders; two or more matches count as ambiguous, not found. A path written `zip:` is checked against the listing of `/Users/wrm/Downloads/obelisk-theory-main.zip`, read with zipfile and never extracted. Inside a section whose heading cites a `zip:` source, a path that does not resolve on this Mac is looked up in the zip.
- **Verbatim text.** Lines inside `~~~~text` fences are another source's words and are not path-checked. A path is checked under each heading it appears in, not only the first. Any other path that cannot resolve must be listed, with a reason, in `path-exceptions.tsv`. The checker prints every exception; none is hidden.
- **Tests.** The Python suite in `notes/cone-model/py/`, run with `-E -s -B`.

What the version of 21:39 got wrong, found by V4: it accepted paths by file-name search, skipped quoted lines, checked only backticked paths, and left raw data, pickles and figures out of the checksums. Its PASS of 22:08 was real but narrower than the package claimed.

## Output of the run recorded here

The output of the run made right after `CHECKSUMS.sha256` was regenerated, with the test time left out because it changes on every run:

~~~~text
check_package.py: /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108

(a) checksums (four model folders, all files; this package, except CHECKSUMS.sha256; and the obelisk-theory zip)
  recorded 386, present now 386; changed 0, missing 0, new 0

(b) every path in the package's .md files (backticked or not; quoted or not; zip: paths against the zip)
  940 path checks (each path once per file and section): 64 absolute exist, 811 relative resolve to exactly one file, 61 zip: paths found, 0 missing, 0 ambiguous, 4 excepted by path-exceptions.tsv
  excepted RULINGS-ALL.md:1492: no/ (inside Billy's verbatim words of 2026-09-30 (legacy Obelisk L14), not a path)
  excepted RULINGS-ALL.md:2452: PROTOCOL.md (inside the Topic field of zip APPROVALS row W-045, verbatim; the zip holds five files named PROTOCOL.md under records/runs/ and the row does not say which one)
  excepted RULINGS-ALL.md:2840: tools/context/ (inside the Topic field of zip APPROVALS row W-075, verbatim; names a folder of the obelisk-theory repository, not of this Mac)
  excepted RULINGS-ALL.md:2921: records/runs/20261030-activation-measurement-scope/WILL-CLARIFICATION.md (inside the Input field of zip APPROVALS row W-082, verbatim; the folder is in the zip but this file is not, and the row says it was at commit 709ea8a on branch arkenos/issue-108-activation-scope, which the zip does not hold)

(c) test suite: -E -s -B -m unittest discover -s /Users/wrm/Developer/billy/notes/cone-model/py -p test_*.py
  Ran 121 tests; OK

VERDICT: PASS (checksums unchanged, every path resolves to exactly one existing file, tests OK)
~~~~

The 386 files are the four model folders, this package and the obelisk-theory zip. The 21:35 freeze named three of the four model folders; it did not name `notes/ontology-handoff-20261107/`. Since the freeze, the Three-axis session wrote 15 files into `notes/cone-model/`, and this session wrote five note files into `notes/ontology-handoff-20261107/`. No other file in the four folders changed, apart from Python bytecode, which no checksum list covers. `FREEZE-20261108.md` lists all twenty with their times.

The four exceptions printed above are each a path quoted verbatim inside Billy's words or inside a field of the zip's approvals register. None of them is a path on this Mac, and each line gives its reason.

## Not covered by the checker

- **Whether Billy's words are read right.** The checker sees paths and bytes, not meaning. V1 did that check by hand against the transcripts; V5 repeats it.
- **The page suite.** `notes/cone-model/model/test.html` passed 508 of 508 in the built-in browser at 21:36. It was not re-run after that. V4 confirmed the pages answer with HTTP 200 on port 8932.
- **Pipeline scripts.** None was run by this session, on purpose: each re-touches data or splits (`FREEZE-20261108.md`, "Not run, on purpose").

## The four reports and what was done with them

The reports are in `verification/`, unchanged since they were written. The package as they read it is kept in `verification/package-as-verified-20261108-2235.tar.gz`.

**V1, Billy's words against the raw transcripts** (`verification/V1-billys-words.md`). It checked 305 quoted occurrences. It found 12 not verbatim, 8 with times off by more than two minutes, 34 of Billy's messages missing from the rulings record, and 12 misreadings, where an agent's inference was recorded as his ruling.
- `RULINGS-ALL.md`, `rulings.csv` and `TIMELINE.md` were rebuilt by script from the seven transcripts, no longer from notes. The builder is `tools/build.py`; it checks every entry verbatim and to the minute against the transcripts.
- Every misreading became an open decision in `OPEN-ITEMS.md` or was withdrawn. The main ones: "okay so what now" is not a choice (D-1); the Obelisk_real message is a question (D-4); "If you proved it why are you still asking questions?" did not rule the cone round (D-5).

**V2, numbers and claims against their sources** (`verification/V2-numbers-and-claims.md`). Of 96 numbers, 81 were confirmed, 7 wrong, 6 stale and 2 weaker than stated. Of 28 claims tagged proved, 6 were weaker than stated and one named a test that checks something else.
- `STATE-OF-THE-MODEL.md` was rewritten with every claim retagged. H3's Holm p is now 0.66, as in the run's own results. Claims whose test does not check them are tagged PROVED-UNTESTED.
- The second generalization run is tagged EXPLORATORY, because its patterns were changed after the first run's data were seen. Both runs failed all four hypotheses.
- The scoring of both runs had no gate line in Billy's words. That is stated as a fact. Whether it breached his rule, and whether the result stands, are his decisions (D-3).

**V3, claims about the obelisk-theory zip against the zip** (`verification/V3-obelisk-claims.md`). Of 34 factual claims, 16 were confirmed, 5 wrong and 13 overstated.
- The zip proves that the slope-1 round cone is the only self-dual one under the ruled pairing. Its own approved text says what the 45 degrees means "stays OPEN". The package no longer says the proof settles the meaning (D-25).
- The sentence about the perfect right cone is not Obelisk ruling S8. Its source in the zip is `zip:theory/sources/geometry-20260930/seal.md`.
- The zip records Obelisk_real as a 17 GB raw archive whose "backup only" status is an open owner question. Whether this model needs it is open (D-4).
- `CROSSWALK-TO-OBELISK.md` now states the zip's own current position: organization and semantic authority come before further science, and the bridge is a research proposal, not adopted theory.
- "Rules = entropy" is Billy's own, from his MERIDIAN draft of 2026-10-16. That draft is quoted in `blob/agent-pulldowns/how-will-reasons.md`, a compilation by Hermes dated 2026-10-18, which also records his correction that the phrase is his. He used it again in the second fork of this session.

**V4, adversarial read and checker audit** (`verification/V4-adversarial-and-checker.md`). It found 4 blocking problems, 11 misleading and 7 cosmetic.
- The order of first actions conflicted between files. `PROMPT.md`, `START-HERE.md` and `FIRST-ACTIONS.md` now give one order: orient, run this checker, bring Billy D-1, then the rest one at a time, and do no modelling or data work until he answers.
- Instructions to run the generalization test, which has already run, were removed from the bodies rather than contradicted by appended updates.
- Decisions closed on an agent's reading were reopened (D-1 to D-4).
- The checker was rebuilt as described above.

## What remains open

Every open decision is Billy's and is listed in `OPEN-ITEMS.md`, section (a), with his words where there are any. The first four, in the order to ask:
- **D-1.** Rethink the law of motion, or test it as it stands.
- **D-2.** Which open question his 21:25 "yes" answered: sealing the package, running the generalization test, or both.
- **D-3.** Whether the ungated generalization score stands as the record.
- **D-4.** Whether Obelisk_real holds anything this model needs that the zip does not.

## V5, the fresh re-check

`verification/V5-recheck.md`, written read-only by an agent given none of this session's reasoning. It re-checked about 210 findings of V1 to V4 and ran its own checks.

**What it confirmed.** Billy's messages in the seven transcripts number 173 typed, plus 17 turns inside two pastes; the last is at 22:13 CST and none came after. None is missing from `RULINGS-ALL.md`, and none has wrong words or a wrong minute. It recomputed 64 numbers from the raw files, and all matched. It re-checked 52 claims about the zip. The checker passed, and its output matched this file.

**What it found, and what was done.**
- **Blocking: two items were marked closed by Billy's words that his words do not close.** "One clock or two" rested on "You tell me. Reconcile it logically and without violation", and the plane as compass on "Okay prove it then". Both are orders, not rulings. They are now open decisions D-26 and D-27 in `OPEN-ITEMS.md`.
- **Which question the 21:25 "yes" answered** was open in two files and decided in three. The builder notes were corrected, so the rebuilt `RULINGS-ALL.md` and `TIMELINE.md` leave it open (D-2). `RULINGS-ALL.md` and D-2 also quote his own 21:23 question proposing the seal; `rulings.csv` marks the reply as one whose object is unclear.
- **His earlier words on the 45 degrees**, from the zip's approved row S49, are now quoted in D-25 and in `CROSSWALK-TO-OBELISK.md`.
- **Sentences in his voice that were agent readings.** `PROMPT.md` now quotes his actual words for each instruction and lists their sources. `START-HERE.md` rule 3, D-3 and `STATE-OF-THE-MODEL.md` now say the wider gating and normalising rule is an agent's reading.
- **"The four later runs each went through gates with his words"** was removed from the builder; the gating of those runs is open (D-3, D-23, D-24).
- **"Each cell holds a wave amplitude"** is retagged an agent reading. His answer was about the retired wave-facet network.
- **This file's own freeze sentence** contradicted itself. It now states that the freeze did not name the note folder, and lists what was written there.
- **Two frozen notes still call the Obelisk_real question a verification.** They are named in `CROSSWALK-TO-OBELISK.md`, in the CAPSULE entry of `OPEN-ITEMS.md`, and in work item OW-32 for after the freeze lifts.
- **Cosmetic.** The approvals count was corrected to 119 rows carrying his words. The Obelisk_real sentence now says the restored repository lives in a local folder. The third stale version label was added to the housekeeping. The blob source is described as a Hermes compilation that quotes his draft. The BLM runs are described correctly. D-21 quotes his words. The PROVED-PARTIAL wording was fixed, and "Show me first" is no longer a ruling.
- **Checker.** It now checks a path under every heading it appears in; that exposed 14 bare file names in `INVENTORY.md`, now written as full paths. The checksum list now covers the zip and starts with a dated line.

**Still open, by design.**
- Slips inside frozen files are not fixed. They wait on Billy's word on the freeze (BG-7) and are listed in OW-28 and OW-32.
- The checker does not read line references such as "line 104"; V5 checked every one cited for the zip by hand and found them right. It does not check meaning or agreement between files; the re-checks do that.
- Obelisk_real is not on this Mac, and the 508-test page suite was not re-run.

## V6, the check of the fixes

`verification/V6-fixes-check.md`, written read-only by a sixth agent. It checked each V5 finding against the edited files, and every new quote and claim at its source.

**What it confirmed.** About 20 of Billy's quotes in the changed text are verbatim and right to the minute. D-26 and D-27, the S49 words, the approvals counts, the zip and blob lines, and every line number in OW-32 are right. No file still calls Z-1 or Z-4 closed. The 20 files written into the model folders after the freeze are exactly the ones FREEZE lists. It found no error in the code changes to the builder or the checker. It found nothing blocking.

**What it found, and what was done.**
- **The order of decisions in `FIRST-ACTIONS.md` skipped D-26 and D-27.** They are now in it.
- **Four sentences still called the ungated scoring a breach of his rule as a fact.** They are reworded in `FIRST-ACTIONS.md`, `FREEZE-20261108.md`, `STATE-OF-THE-MODEL.md` and this file. Each now says it had no gate line in his words, and that whether this breached his rule is D-3.
- **The 21:25 reply was still half-decided.** D-2 now quotes his own 21:23 question proposing the seal. `rulings.csv` and `RULINGS-ALL.md` mark the reply as one whose object is unclear, and the rule heading no longer presumes the seal.
- **Cosmetic.** The counts in `OPEN-ITEMS.md` were corrected. The cross-references between D-26, D-27 and OW-4 now agree. S49 is dated in CDT. The `~/Developer/obelisk` folder is said to be on the machine the zip came from, since there is none on this Mac. The PROVED-UNTESTED wording counts lines and claims separately. "Run ml-pipeline process" is described as a button he picked, so the wording is the agent's and the choice is his. The pasted rendering spec's 1:1 principle is now recorded on its entry. Stale counts of files and reports were fixed.

**Still open, by design.** The checker's exceptions are keyed by file and path, not by line. `rulings.csv`, `tools/` and `verification/` are not path-checked. The interpreter is not hashed. None of these changes what an agent would read as decided.

