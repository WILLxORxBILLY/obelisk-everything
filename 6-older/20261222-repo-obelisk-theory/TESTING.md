# Running the tests

Both suites use **`unittest`**, not pytest. There is nothing to install to run the
first one, and the second needs the package environment.

## The two suites

```bash
# tests/ — behavioural, differential and end-to-end checks of the tools.
# Standard library only. Runs on the system Python.
python3 -m unittest discover -s tests -p 'test_*.py'
# 101 tests

# package/tests/ — checks of the installed package. Requires the
# project virtualenv, because these tests import `obelisk`.
cd package && ./.venv/bin/python3 -m unittest discover -s tests -p 'test_*.py'
cd ..
# 241 tests, 2 skipped (~2 min)
```

## The failure to expect, and what it means

Running `package/tests/` with the system interpreter fails with:

```
No module named obelisk
```

**That is a missing environment, not a broken repository.** Those tests exercise
the installed package and need `package/.venv/`, which is gitignored and must be
recreated from `package/pyproject.toml` if absent.

Similarly, `python3 -m pytest` fails with `No module named pytest` — the suites
are not pytest suites. Use `unittest` as above.

## The rest of the check

The repository's own verification tools are dependency-free:

```bash
python3 tools/verify_repository.py
python3 tools/operating_state.py check
```

`verify_repository.py` exits **1** when the repository has errors and prints a
per-file count of each error class. Until 2026-11-08 this file had **no
`__main__` block**: the invocation above printed nothing and always exited 0,
so citing it as evidence of repository health was a false green. It now has a
real entry point, and `tests/test_research.py` runs it as a script to keep it
that way. **An exit code that cannot fail is not a check** — before reporting
"X exits 0", establish what X executes.

As of 2026-11-08 it passes with **0 errors in 426 canonical files**, covering
**65 source entries** and **1,764 local-link occurrences**. This is not a claim
that all historical citations resolve. `sources/catalog.json` declares
`research/arkenos-reviews/**` and `sources/primary/**` historical and requires
hash coverage of every retained file. Their **602** local-link occurrences
include **537 unavailable** and **65 present** targets.

`sources/unavailable-targets.json` separately records **389 unavailable
occurrences** in 10 exactly declared source files: **354 Kant occurrences** and
**35 residual occurrences**. It checks source hashes, full verbatim targets
including anchors, and occurrence counts. Changed bytes, newly missing or
restored targets, unsafe links, and unrecorded missing targets fail. The ledger
records local availability, not nonexistence, invalidity, or evidence recovery.
See `sources/README.md` and `CURRENT.md`.

The original 916-link finding was **not** a relocation regression: committed
review files are byte-identical to historical originals whose targets already
dangled in place. Blanket depth rewriting would falsify citations without
restoring evidence. Two genuinely repairable links in `formal/README.md` were
corrected to `theory/proofs/`; historical originals remain unchanged.

`research/run-reports/` is deliberately untracked run output and is no longer
graded as repository integrity. Tracked files inside it are still verified,
and if version control cannot say what is tracked the scanner keeps scanning
rather than hiding committed content.

`operating_state.py check` verifies structural continuity, including that
`README.md` and `AGENTS.md` link the generated `CURRENT.md`.

The documentation and script checks CI runs are listed under
"Check this revision" in [README.md](README.md). Their policy excludes the
historical corpus and preserved-source areas; their pass is not equivalent to
resolving the stock verifier's historical or ledger citations.

## Expected result

342 passing, 2 skipped, zero failures.

The package suite is slow — about two minutes — because it builds and exercises a
real installation.

## Notes

- `package/.venv/` is gitignored — a fresh clone does not have it. Recreate with
  the package's own install instructions if you need `package/tests/`.
- The Lean build is separate and is not run by these tests. See
  `theory/proofs/REPRODUCTION.md`.

## The viewer lane of check_all (2026-11-13, tracker #212)

*Agent-written by the head session `b7231f99`.* `check_all.py`'s viewer lane (types and build) needs the viewer's Node packages in `package/viewer/node_modules/`, which git ignores. On this machine they are installed in the main checkout (`package/viewer/node_modules`, about 91 MB); a working copy can use a clone of that folder (`cp -cR`), which downloads nothing. In a fresh clone the lane reports UNAVAILABLE until `npm ci` is run in `package/viewer` from its `package-lock.json`, which downloads packages and so needs Will's word. With the packages present, `check_all.py` exits 0 with every lane passing (run of 2026-11-13).

## After an approved edit: `make pins`, and no hand-kept pins (2026-11-13, tracker #214)

*Agent-written by ratchet for the head session `b7231f99`.* An approved edit of the theory text, a new row in
`theory/APPROVALS.jsonl`, a new `theory/conjectures/C-NNN` or `theory/changes/TC-NNN` record, or a new run folder needs
no hand step beyond one command:

```bash
git add <new files>   # the checks read what git tracks; staged files count, untracked drafts are ignored
make pins             # missing record-index rows, theory/CLAIMS.jsonl and CLAIMS-refused.jsonl, records/runs/INDEX.md
make check
python3 .github/scripts/check_all.py
```

A check that fails because a derived file is out of date says so and names `make pins`. Nothing refers to the theory
text by line number: claim-map bindings, successions and THEORY.md locations in `theory/claims-bindings.json` quote the
words they bind, and the register's recorded lines are carried through the unchanged lines when the text grows. The
checks no longer hold the register's sha256, its difference fingerprint and map hashes, the checked-document count and
its `atCommit`, THEORY.md's section digests, whole-file hash and formula hash (the per-change refresh blocks), the
current bibliography's count and hash, or the `linkBases` sha256 pins; the frozen bibliography, the historical
checkpoint and the preserved Lean sources stay pinned. `records/runs/20261113-stable-refs/RESULTS.md` lists every check
removed or loosened and why. All checks read only tracked files: `check_docs.py`, the research checker's link targets,
the claims register's record folders, `records_index.py`, `check_proofs.py`'s Lean files and `verify_repository.py`
(when git can say what it tracks; otherwise every file, as before).

After review (2026-11-13, `records/runs/20261113-stable-refs/review.md`), what the pins guarded is checked against git,
with no pin. `make pins` also writes `theory/CLAIMS-refused.jsonl`, the lines the register will not take, by their
words, and its last step lists the untracked files under `theory/` and `records/runs/` it ignored. Two failures are not
settled by `make pins`. `REGISTER HISTORY:` means `theory/CLAIMS.jsonl` no longer agrees with itself at the merge-base
with `main` (an id gone, a `CL-` id's or a retired row's statement changed, a row retired that was never committed);
restore the file from git and run `make pins` again. `NEW REFUSED ENTRY:` means an approved edit holds a sentence the
register cannot bind; a person tags it with its W- key or binds it in `cp_span_approvals`. When the edit only rewords
a refused sentence known at the base, in the same section, it may instead be declared in `refused_rewordings` in
`theory/claims-bindings.json` (tracker #219): the declaration pins the old and new sentences by the sha256 of their
complete words, and names a NEW approval (a key this branch adds to `theory/APPROVALS.jsonl`, tied to the ledger as
below) whose row cites a NEW change record (a file this branch adds; `git add` it first), which names the approval and
holds the new sentence's complete words, whitespace collapsed. A declaration that fails a condition fails with
`REWORDING DECLARATION REFUSED:`, a declaration already on `main` accepts nothing, and nothing else new is accepted.

*Since 2026-11-15 (`CLAUDE.md`): these two rules check that the approved text quotes Will correctly and that nothing leaves it silently. They never decide whether his word counts: his latest word on the model governs, and where the approved text is behind it, the text is what is wrong.*

**Approved claims: the two rules (tracker #219 after review-219-GR3, and tracker #224; agent-written by ratchet,
2026-11-14).** A claim is an approved register row's statement (whitespace collapsed) with its approval key, and, for a
claim-map row or a candidate or hypothesis record, its id too. They are compared with the claims approved in the
register at the merge-base with `main` (local `main`, else a remote's `main` when the remotes that have one agree, the
output naming which; during an open merge of a commit `main` holds, that commit), in plain `check`, in `make pins` and
in `check --statements`:

- **New claims.** Every approved claim that was not approved at the base needs a licence: its approval is a key this
  branch adds to `theory/APPROVALS.jsonl`, whose row names in its `input` field a ledger row of
  `research/history/decisions.jsonl` that quotes its `verbatim`, and cites in its `tc` field a change record this branch
  adds (tracked or staged) that holds the claim's complete statement, whitespace collapsed. *Quotes* means: the
  `verbatim`, whitespace collapsed, is one or more whole sentences or whole lines of one quote of that ledger row, in
  order and next to each other. A quote is cut into units by splitting it on line breaks, dropping a leading list
  number or bullet from each line ("1. ", "2) ", "- ", "* ", "• "), and splitting each line after a ".", "!" or "?"
  followed by a space; a quote with none of these is one unit. So his whole "sure" ties, and so do the first three
  sentences of a longer message, but a fragment that starts or ends inside a sentence (or "e") does not. The tie cannot
  show that the words approved are the words he meant: whether his sentence approves this claim is for a person
  reading both.
- **Claims that leave.** Every claim approved at the base that is no longer approved is accounted for: by a declared
  retirement in `retirements` in `theory/claims-bindings.json`, by being the predecessor in `claim_successions` of a
  new row whose claim is licensed, by a licensed new claim on the same id, or by a reject ruling that carries the same
  licence as a new claim (a key this branch adds, tied to the ledger, citing a change record this branch adds that
  names the row).
- **Approvals at the base.** Every row of `theory/APPROVALS.jsonl` at the base is in the file unchanged, field for
  field. A failure starts `APPROVAL CHANGED SINCE THE BASE:`. **To correct an approval, add a new row; never edit or
  remove one** (before 14 November agent-written fields such as `binding`, `input` or `topic` were sometimes edited in
  place; that is no longer accepted). The smallest correction row that passes names a new key, the row it corrects and
  the field, with the corrected value, for example:
  `{"key": "W-105-input", "date": "2026-11-15", "order": 2611, "verbatim": null, "source": {"platform": "Claude Code"},
  "corrects": "W-105", "field": "input", "input": "<the corrected text>"}`
  (`W-054-tc` is such a row). A correction row has no `verbatim` of his, so it licenses nothing.

Change records are read as they render: words inside an HTML comment do not count.

A line that only moved keeps its claims. A line cut into other pieces, joined, re-bound or re-keyed makes new claims:
to change one sentence of an approved paragraph, bind the paragraph under the new approval, quote it whole in the
change record, and name the old row as its predecessor. A failure of the first rule starts `APPROVED WORDS WITHOUT A NEW
APPROVAL:` and says which part of the licence is missing (including "the change record exists but is not tracked: git
add it"); of the second, `APPROVED ROW LEFT WITHOUT A DECLARED RETIREMENT:`, which ends "say which ruling ended it and
where its words are kept, or restore the line". `make pins` then writes nothing, and `check --statements` exits 6.

A retirement is declared as `{"id", "ruling", "tc", "moved_to", "reason"}`: the row's id at the base; the key of the
ruling in `theory/APPROVALS.jsonl` that ended it (it may predate the base); a change record this branch adds that names
the id; a tracked file under a folder named `history` that holds the row's complete statement as it stood at the base;
and a reason in plain words. The id is declared once, and the rebuild must hold the row only as retired (its words, its
binding or its record gone). `make pins` writes the row as it stood at the base, retired, with the note `retired by
declaration in TC-…, which names W-… (Will, date) as the ruling that ended it; its words are kept in …; the id stays
reserved` and the fields `retirement_ruling`,
`retirement_tc`, `retirement_moved_to` and `retirement_reason`; from then on the history rules keep it retired with all
its fields, and the declaration, once on `main`, is spent. A declaration that fails a condition fails with `RETIREMENT
DECLARATION REFUSED:` naming the row and the condition. The check confirms the declaration's form and that the words are
kept, not that the ruling it names bears on the row: that is for the change record and its review. When git cannot say
what the base is (no local `main` and no remote's `main`, remotes that disagree, or no register at the base), `check`,
`make pins` and `check --statements` stop with `STOPPED:` and say what to do; the base is never the branch's own last
commit, and nothing is "not checked" and passes. A malformed row of `theory/APPROVALS.jsonl` is a plain error naming its
line. `check --statements` exits 0 when the rebuild matches the register, 1 when they differ (the known state of refused
entries, which `check_all.py` tells apart by its summary, or a hand edit of the register), 2 when it cannot complete (no
base, an invalid declaration, a build error; 2 wins over 6), 3 if the register changed during the check, 4 on a crash, 5
for a refused `--rebuild-out`, and 6 when a rule on approved claims is broken.

*What the two rules do and do not establish (agent-written by starscream, review-219-GR4, for the head to put to Will;
shortened here by the three routes that review found and that are now closed).* What the check now makes sure of:
every approved sentence in the register is either one that was already approved on `main` with the same approval, or it
comes with three new things on the branch: a new approval entry, that entry pointing to one of your recorded decisions,
and a new change note that contains the whole sentence. Changing even one character of an approved sentence (a minus
sign, a "≤", a "not") without those three things stops the build. And every approved sentence that leaves is accounted
for: by a declared retirement naming a ruling, a new change note and a history file that keeps its exact words; or by
being replaced by a new sentence that has the three things; or by a new reject ruling. For the 30 rows retired today,
the check confirms each one's exact words are kept in the history files and that nothing else in the register changed.

What it does not make sure of: that you said the new sentence. The link to your decisions only checks that whole
sentences of a recorded quote of yours are copied into the approval entry (since the head's decision on this review;
before, a few characters were enough); a whole short answer of yours, such as a "sure" given about something else, can
still stand behind any sentence, and the decisions file can itself be edited. It does not check that the ruling named for a
retirement has anything to do with that row; the register will then write your name and that ruling's date on it. So
the check guards against slips and silent edits; whether you approved a sentence, or ended one, still rests on a person
reading your words.

Build the register on the same branch as the text change: once the text and its approval are on `main` with the
register not rebuilt, the rebuild on a later branch finds the approval already at the base and fails. `make check` also
runs `.github/scripts/check_governance.py`: when CURRENT-POSITION, THEORY, RULES or APPROVALS changed since the
merge-base with `main`, a `theory/changes/TC-*` record or a new approval row must change with them ("approved text
changed without a change record or approval").

**The State Law's formulas (tracker #220, agent-written by ratchet, 2026-11-14).** `make check` also runs
`.github/scripts/test_check_state_law.py` and `.github/scripts/check_state_law.py`. The check reads the State Law's
formulas from `theory/CURRENT-POSITION.md` on every run (V = L2 · L3, V's range, L3 = n(gap at t′ − gap at t), L3's and
L2's ranges, V = 0 ⇔ L3 = 0; no pin, no line numbers, no hashes) and fails, with `STATE LAW FORMULA:`, when THEORY.md,
RULES.md, SIGNATURE.md, SYNTAX.md, ONTOLOGY.md, GAPS.md, LEAN.md or `theory/current.md` states a formula with the same
left-hand side and a different right-hand side, or when THEORY.md states no V formula. Plain-text and LaTeX spellings
are made equal first (the rules are in the script's docstring); nothing else is, so the same formula written in other
words or through another name differs, and no quotation or archived passage is skipped. The remedy it prints: make the
carrier agree with the approved text, or change the approved text with a change record. `--report` lists every formula
found and whether it is equal. `check_all.py` runs both in its `state-law` lane.

`make check` still needs the gitignored `.arkenos/` evidence of the main checkout: without it `verify_repository.py`
reports links into `.arkenos/` as broken and `operating_state.py check` fails. A working copy can clone it
(`cp -cR`), as it clones `package/.venv`.

## Which `obelisk` did the tests import? (2026-11-14, tracker #231; agent-written by ratchet)

A working copy that clones `package/.venv` with `cp -cR` inherits an editable install whose file `.venv/lib/python3.12/site-packages/_editable_impl_obelisk.pth` names the root folder's `package/src` by absolute path, so the package tests there import and test the root folder's code, not the working copy's, and pass or fail without saying so. `make test-package` (and so `make check`) now sets `PYTHONPATH` to the tree's own `package/src`, and `package/tests/test_source_tree.py` fails when `obelisk` is imported from outside the tree under test with source that differs from it. To see which source was imported, run `PYTHONPATH="$PWD/package/src" package/.venv/bin/python3 -c "import obelisk; print(obelisk.__file__)"` (drop the `PYTHONPATH` to see what an unguarded run would use); `check_all.py`'s `core-python/runtime` probe reports the same difference as UNAVAILABLE.

**The baseline (tracker #229, agent-written by ratchet, 2026-11-14).** `make check` also runs
`.github/scripts/test_check_baseline.py`. `make baseline` runs `.github/scripts/check_baseline.py`, and `check_all.py`
runs both in its required `baseline` lane. The check fails, each line starting `BASELINE` with the file, the line, the
ended picture, its ruling and the fix, when a current zone (listed in `.github/scripts/baseline_zones.json`) states a
picture a ruling has ended (`theory/superseded-pictures.json`) outside the exemptions of
`records/HISTORY-CONVENTION.md`; when an entry page does not point to `theory/current.md` and
`theory/CURRENT-POSITION.md`, or calls "current" a page that is history or older than the newest approval; when
`CURRENT.md`'s "As of" date or the date of `STATUS.md`'s top section is older than the newest dated row of
`theory/APPROVALS.jsonl`; and when `theory/current.md`'s section "Superseded pictures: do not use as current" and the
JSON do not name the same rulings (skipped while that section is absent), or `theory/proofs/lean/ROOTS.json` or
`package/ERAS.json` does not parse (skipped while absent). Every ruling key, quote and replacement sentence in the JSON
is verified against the approvals and the approved text on every run; nothing is pinned. On `main` at `5b0c7141` the
lane fails for real reasons, listed in `records/runs/20261114-baseline-check/RESULTS.md`.

## Pushing to `main` (2026-11-14, tracker #236; agent-written by the head session `b7231f99`; revised the same day after review)

A push to `main` is finished when GitHub is green for that commit, not when `git push` returns. On 2026-11-14 nine pushes went out on green local checks while GitHub's workflows failed on every one, for three reasons the local checks did not look at: trailing whitespace in new commits, a package test that compared paths with the platform's separator (the Package workflow also runs on Windows), and a Lean build script that stops when the pinned packages are absent (a fresh runner has none).

Push with `sh .github/scripts/push_main.sh <commit>` from a working copy. It runs `make check` and `python3 .github/scripts/check_all.py` on the commit itself, then `.github/scripts/check_ci_parity.py` against the remote being pushed to, pushes, moves local `main` only after the push is accepted, waits for the runs GitHub starts for the commit (including ones that start late) and exits 0 only if every one succeeded. Exit 2: a run did not succeed; fix it before anything else is pushed. Exit 3: GitHub's result is not known (no run appeared, or `gh` could not be read): look at the Actions page; it never reports green on a result it could not read. Batch work into few pushes.

What the local checks do and do not cover. `check_ci_parity.py` (also in `make check`) covers three things: the workflow's whitespace command over the commits not yet on the remote's main and over the working tree; platform path text in `package/tests`; and that every workflow cancels its older run, limits every job's time and, if it runs `reproduce.sh`, provisions the runner first. It does not cover, and nothing on this machine does: the package build, install and tests on Linux, macOS and Windows under Python 3.12 to 3.14 (they need downloads this machine does not make), `npm ci`, and the Lean build on a fresh runner. Those are seen only by waiting for GitHub after the push, which is why the wait is part of the push. On the runner `check_all.py` may exit 2 (coverage unavailable there) and the workflow accepts it, so a lane that goes from passing to unavailable on the runner is not noticed there.

Verbatim evidence (logs, transcripts, passages moved word for word) lives under `records/runs/`, `research/handoffs/` or `theory/history/`, which `.gitattributes` exempts from the whitespace check as whole folders, authored pages in them included; everything else is checked. When a workflow file gains a step that the local checks do not run, add it to `check_ci_parity.py` in the same change, or say here that it is covered only by the wait. A tracked hook, `.githooks/pre-push`, refuses a push to `main` that fails `check_ci_parity.py` or does not come from the commit checked out; it is in force only in a clone where `git config core.hooksPath .githooks` has been run.
