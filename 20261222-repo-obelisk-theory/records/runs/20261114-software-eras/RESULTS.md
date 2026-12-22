# RESULTS: the software says which picture each part belongs to (tracker #231)

Agent-written by ratchet, 2026-11-14, for the head session `b7231f99`. Tracker #231. Authority: Will's typed direction of 2026-11-14 to the head session, tracker #231: "we need the whole repo to be on the same page and not regressive and entropic". Bookkeeping; it adopts nothing, retires nothing, deletes nothing. Base: `main` at `5b0c7141` (branch `worktree-agent-a6331b6b323df4f6e`, fast-forwarded to it).

## What changed

- `package/ERAS.json` (new): every module under `package/src/obelisk` (20 Python files and the packaged example), every world and the viewer, each in exactly one of `current` (7), `history` (13), `not-settled` (2). Each entry has `says` (plain words) and `evidence` (the ruling quoted, or for `current` the lines and words of `theory/CURRENT-POSITION.md`, or for `not-settled` exactly what is unsettled). A module with parts in another group lists them by function under `parts` (`geometry.py`, `cells.py`, `polar.py`, `sorting.py`, the viewer).
- The docstring of each of the 20 Python modules opens with its label (group, the picture or the lines, the rulings with dates, "Agent-written 2026-11-14", where the current model is stated). The original text stays below it unchanged. `__main__.py` had no docstring and gained the label as one.
- `package/src/README.md`, `package/viewer/README.md`, `package/tests/README.md` open with the label. In `src/README.md` the October summary now sits under a dated "History" heading and a new "Current state (2026-11-14)" section opens ahead of it. In the viewer README the "Use" heading says it is the October picture. No other word of those READMEs changed.
- `package/tests/test_eras.py` (new, 6 tests, runs in `make check`).
- Run folder: `brief.md`, `AUDIT.md` (the table), `build_eras.py` (writes the JSON and the labels), `plant.py` and `plants.txt`, the check logs.

Not changed: any code path, function, test, CLI text, output, `window.py`'s `sources` strings (they cite `theory/THEORY.md` and are pinned by tests), any viewer JavaScript, the viewer baseline, any theory file. No file renamed or moved.

## The table (module, group, evidence in short; full words in `ERAS.json` and `AUDIT.md`)

| Module | Group | Evidence in short |
|---|---|---|
| `__init__.py`, `__main__.py`, `cli.py`, `window.py` | current | State Law, CURRENT-POSITION section 4 lines 166 to 191; gap = volume - cone volume, line 77 |
| `normalize.py` | current | line 138, "No formula is selected." |
| `geometry.py` | current; parts history | cone, departure, cell domain lines 25, 67, 73, 77; `pairing_b`, `opposes` ended by W-091; `is_expression_position` pre-W-020 |
| `examples/synthetic-window.json` | current | the CLI's example window |
| `cells.py` | history; `Cell`, `Configuration` not-settled | W-090 "a fixed place" withdraws W-024/25/26; W-091 |
| `polar.py` | history; `RuleVolume`, `in_cone` current | W-091, W-085, W-086, W-028 |
| `regions.py` | history | W-085, W-086 (tent and drawing rules archived), W-091 |
| `drawing.py` | history | W-085, W-086, W-028 |
| `flow.py`, `worlds/flow_world.py` | history | W-090, W-085, W-086; W-030's scope (declared synthetic law) kept |
| `worlds/__init__.py`, `planted.py`, `reading.py`, `rivals.py`, `rival_scoring.py` | history | W-090, W-091, W-085, W-086 |
| `worlds/sorting.py` | history; sorting dynamics not-settled | as above; W-090 leaves "how cells are identified across records" open |
| viewer (`package/viewer`) | history; `src/reading.js` current; shell not-settled | W-090, W-091, W-085, W-086, W-092 |
| `meg.py` | not-settled | W-082, W-083, W-055, W-077 |
| `worlds/planted_agents.py` | not-settled | as `meg.py`, and what an agent is on a fixed grid |

## The `not-settled` list and what is unsettled in each

1. `meg.py`: whether goal-directedness toward a declared utility (MEG) is activation as W-082 defines it ("how strongly the actors ... recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors"); W-083 says effort, endorsement and success "do not by themselves establish this activation"; W-077 makes a justified measure a research priority and "approves no particular measurement method"; L2 stays supplied (W-055).
2. `worlds/planted_agents.py`: the same, plus what an agent is in the fixed-place picture (`CURRENT-POSITION` says an agent "drives what is expressed across cells" and "is not itself a cell"; what one agent containing another means is not yet said).
3. `cells.py` parts `Cell`, `Configuration`: W-090 leaves open "what a fixed place carries; what, if anything, changes between moments; how cells are identified across records"; the text says each application declares cell identity.
4. `worlds/sorting.py` parts (`ArrayWorld`, `build_mdp`, `enumerate_states`, `simulate`, `random_world`): how an application whose items change place maps onto cells that are fixed places (W-090's open list).
5. The viewer's shell (`stage.js`, `workbench.js`, `view-state.ts`, `style.css`, `index.html`): no ruling speaks of it; its upstream provenance is not established (`package/viewer/PROVENANCE.md`).

Judgement calls the head may want to check: `worlds/sorting.py` as history rather than not-settled (its reading chain runs through the archived drawings); `flow.py` as history although W-030 kept its "declared synthetic law" scope; `RuleVolume` and `in_cone` as current parts of `polar.py`.

## Tests and checks

**A trap found and fixed.** The cloned `package/.venv` is an editable install whose `.pth` file named the main checkout's `package/src` by absolute path, so my first runs imported the main checkout's code, not the code I edited, and `check_all.py`'s runtime probe (installed source equals checkout source) reported `UNAVAILABLE`, exit 2 (log kept: `check_all-first-run-unavailable-venv-pointed-at-main.txt`; first baseline kept: `baseline-package-tests-first-run-imported-main-checkout.txt`). I changed the one line of the clone's `_editable_impl_obelisk.pth` (an ignored file inside my worktree, not tracked, nothing installed or downloaded) to name this worktree's `package/src`. Every number below was taken after that. Anyone cloning the venv into a worktree has the same trap.

Package suite before: run on `git archive HEAD` of `package/` (code at `5b0c7141`, none of my edits), `PYTHONPATH` set to that copy's `src` (`baseline-package-tests.txt`): `Ran 241 tests`, `OK (skipped=3)`, exit 0 (one more skip than in the working copy: the copy lacks the repository files that test skips on). After, in the working copy (`make-check.txt`): `Ran 247 tests`, `OK (skipped=2)`, exit 0. The difference is the 6 tests of `test_eras.py`; the 241 existing tests pass unchanged and no existing test file was edited. The `tests/` suite (108 tests) and the State Law guard (22 tests) pass.

| Command | Exit |
|---|---|
| `git add -A package records/runs/20261114-software-eras` then `make pins` | 0 |
| `make check` (log `make-check.txt`) | 0 |
| `python3 .github/scripts/check_all.py` (log `check_all.txt`; every lane PASS, `register/statements` the accepted KNOWN STATE of 19 refused entries, tracker #68) | 0 |

`check_all.py` needed two more ignored clones from the main checkout (`cp -cR`, nothing downloaded): `.github/scripts/node_modules` (docs render lane) and `tools/context/.venv` (context-offline lane). Before they were cloned its second run exited 2 with those two lanes UNAVAILABLE (log `check_all-second-run-docs-render-and-context-unavailable.txt`). The viewer's `check_all` lane ran types, build, entry test and the State Law parity test (`viewer/reading`); the viewer's browser and export checks (Playwright) were not run. The code of every module is AST-identical to `HEAD` apart from its module docstring (`code_identity.py`, `code-identity.txt`, problems: 0).

## Planted failures (log `plants.txt`)

Each was planted, run, seen to fail, then reverted (the restored tree passes). All 10 were caught:

1. `meg.py` removed from `ERAS.json`: "modules under package/src/obelisk missing".
2. `window.py` listed a second time (in history): fails on the duplicate, on "history ... names no ruling" and on the label.
3. A listed path that does not exist (`normalise.py`): "does not exist".
4. A history entry (`flow.py`) with an empty `rulings`: "is history and names no ruling".
5. A history entry (`regions.py`) naming `W-9999`, not a row of `theory/APPROVALS.jsonl`: fails.
6. `cells.py` moved to `current` while its docstring says history: fails on the label and on the missing lines.
7. `window.py` docstring with its label paragraph deleted: "does not open with its label".
8. `window.py` docstring opening "ERA: history." while `ERAS.json` says current: fails.
9. A new unlisted module `zz_unlisted.py`: "missing from package/ERAS.json".
10. `package/src/README.md` without its label: fails.

## What is not verified

- The classes rest on my reading of the rulings; the head or a reviewer (not me) should read the five judgement and not-settled items above.
- The viewer's JavaScript carries no label comment (its sources are dense single-line files and some are byte-compared elsewhere); its groups are in `ERAS.json` and the viewer README only. The viewer's own browser and export checks (Playwright, Chrome) were not run; `check_all.py`'s viewer lane (types, build, entry and reading tests) is the only viewer check run.
- Line numbers of `theory/CURRENT-POSITION.md` in `ERAS.json` are as of `5b0c7141` and will drift; the quoted words are the binding part.
- Docstrings elsewhere in the modules (for example `geometry.py` "Section 8: B is the Euclidean pairing") still cite `theory/THEORY.md` sections as they stood; the label above them says which picture that is. I did not reword them.

## Reproduce

```bash
git merge --ff-only main            # base 5b0c7141 or later
cp -cR /Users/will/Developer/obelisk/package/.venv package/.venv      # ignored material, nothing downloaded
python3 records/runs/20261114-software-eras/build_eras.py write       # package/ERAS.json
python3 records/runs/20261114-software-eras/build_eras.py inject      # labels (idempotent)
cd package && ./.venv/bin/python3 -m unittest tests.test_eras         # 6 tests
cd .. && python3 records/runs/20261114-software-eras/plant.py         # the planted failures, each reverted
make pins && make check && python3 .github/scripts/check_all.py
```

## Fix forward after review.md (starscream, pass with changes, 5 findings; agent-written 2026-11-14)

`review.md` is copied here unchanged. What was done per finding:

1. **Must-fix, the W-083 quotation.** The sentence "Causal coupling, mentions, endorsement ..." is in `theory/current.md`, not in a row of `theory/APPROVALS.jsonl`. `meg.py`'s entry and docstring, and `planted_agents.py`'s, no longer quote it. They now quote only words found in the rows: W-082 verbatim and binding ("Mere mentions, endorsement or agreement, compliance or rule use, effort or resources, and successful effects do not by themselves establish activation"), W-083 binding ("coupling, regulation or rule use is not thereby activation"), W-077 ("This approves no particular measurement method"), W-055 ("Keep it given from outside"). Group stays not-settled.
2. **`polar.py`.** `RuleVolume` is history with the module (it carries the shadow, sector and hull rule names; its gap is the rule's own empty volume, not pi/3). Only `in_cone` is a current part. `says` corrected.
3. **`geometry.is_expression_position`.** Group stays history; the reason is now said as it is: W-020 is today's rule, implemented by `is_cell_position`; this is the package's own pre-TC-020 domain, kept for the viewer and the worlds. W-020 is quoted from its row (verbatim and scope) and from CURRENT-POSITION.
4. **The test checks content now** (`package/tests/test_eras.py`, 17 tests; before: 6). Every listed quotation must be found, whitespace aside, in the row of the key it is given under or in CURRENT-POSITION.md, and must appear in the entry's evidence; each part's group is stated in the docstring label (`names (group)`); every public function and class of a module with parts is named in a part or in `other_names`; `says`, `evidence` and quotations have minimum lengths; each README label must match the one listed in `ERAS.json` in full. The seven plants the review found uncaught (P2, P5, P6, P7, P8, P11 and the W-083 misquote) are tests that now fail the data (`PlantedFailures`, 15 plants in all, `plants.txt`). **Not catchable by a test, and not claimed to be:** P4, a real ruling quoted correctly and cited coherently in the entry, label and docstring that does not bear on the module (for example normalize.py moved to history on W-092). `KnownLimit` in the test documents that this passes. A green run is not proof of the classification; a person reads that.
5. **Notes.** `flow.py` and `flow_world.py`: "W-030 is not withdrawn; the drawings it was paired with are archived by W-085 and W-086" replaces "unchanged". The sorting dynamics and MDP code (and the viewer shell) are not-settled with the reason "no ruling speaks of it". The viewer entry now lists `scripts`, `tests`, `public` and has parts for them. The `src/README.md` current-state section lists `geometry.py` by parts. Each `current` label says that citations to `theory/THEORY.md` are to it as it stood when the module was written and that the approved text is `theory/CURRENT-POSITION.md`.
6. **The venv trap.** `Makefile`, `test-package`: `PYTHONPATH="$(CURDIR)/package/src"` added to that one command, nothing else. New `package/tests/test_source_tree.py` fails when `obelisk` is imported from outside the tree under test with differing source. Three sentences in `TESTING.md`. Shown in a scratch copy with the root's venv cloned and `signed_unit_fraction` deliberately broken: before the fix `make test-package` exits 0, `Ran 247 tests OK` (the root's code was tested, `venv-demo-before-fix.log`); after the fix it exits 2, `FAILED (failures=12)` (`venv-demo-after-fix.log`). `make check` runs `make test-package`.

Drift check (tracker #229's `check_baseline.py`, `--only` the three package READMEs): 1 hit before my last edit (`package/viewer/README.md:1`, the label's own description of the tent in a sentence with no history marker), 0 after: the description is now inside "(History: ...)". On the first version of this branch the check had also reported 4 hits under `package/` (the viewer README "Use" section), fixed in 48d16f9b.
