# Setup and checks

## Current state (measured 2026-11-09)

This repository runs on this Mac, user `will` (`Wills-Mac-mini.attlocal.net`), at
`/Users/will/Developer/obelisk`. Every value below came from a command run in that
checkout at the time of writing (2026-11-08 21:48 CST, 2026-11-09 03:48 UTC).

The 2026-10-29 section at the bottom of this page describes the machine before the
factory reset of 2026-11-03. It is kept for its reasoning, not for its commands.

### Python

- `package/.venv/bin/python3` — **Python 3.12.16**. The interpreter for the package
  test suite, the checking scripts, and `check_all.py`.
- `python3` — **Python 3.9.6** at `/usr/bin/python3`. Enough for `tests/`, the
  dependency-free tools, and the `.github/scripts` suite.
- `python` — **does not exist** (`python not found`). Write `python3`.

`package/.venv` is gitignored, so a fresh clone does not have it. Recreate it from
`package/pyproject.toml`.

`import obelisk` works from the repo root without `PYTHONPATH` because the virtualenv
carries an editable install: `package/.venv/lib/python3.12/site-packages/_editable_impl_obelisk.pth`
holds one line, `/Users/will/Developer/obelisk/package/src`, and `import obelisk`
resolves to `/Users/will/Developer/obelisk/package/src/obelisk/__init__.py`.

Two consequences, both measured:

- That path is **absolute**, so it points at this checkout. A second clone elsewhere
  needs `PYTHONPATH=package/src` or its own venv.
- **System `python3` cannot import `obelisk`** (`ModuleNotFoundError: No module named
  'obelisk'`). That is the environment, not the repository — see [TESTING.md](TESTING.md).

### Running the tests

Both suites use **`unittest`**, not pytest. `python3 -m pytest` fails with
`No module named pytest`; that is expected, not a missing dependency. (The package venv
does carry pytest 9.2.0, but neither suite is written for it.) See [TESTING.md](TESTING.md).

```
python3 -m unittest discover -s tests -p 'test_*.py'
# Ran 101 tests — OK

cd package && ./.venv/bin/python3 -m unittest discover -s tests -p 'test_*.py'
# Ran 241 tests — OK (skipped=2)
```

The package suite is the slow one: 42 s alone, 69 s with the machine busy. The 2 skips
are marked `@unittest.skipUnless(LONG, ...)` in `test_flow.py` and `test_flow_world.py`,
and run only with `OBELISK_LONG=1`.

### The full path in one command

```
make check
```

`make check` is `test verify` — both suites, then `verify_repository.py` and
`operating_state.py check`. Nothing else. It takes **under a minute**
on a warm machine; the package suite dominates and runs 35–60 s depending on
cache.

**It exits 0 on the measured 2026-11-08 state**: 101 root tests and 241 package
tests pass (2 skips), `verify_repository.py` reports 0 errors in 426 canonical
files, and `operating_state.py check` passes. Before this repair the verifier
had no `__main__` block, so its documented invocation exited 0 without checking
anything. The later 916-link finding was not repaired by rewriting historical
citations. The review corpus and primary snapshots are now explicitly historical
and hash-covered. A separate exact-target ledger retains 389 unavailable citation
occurrences; the historical corpora contain 602 local-link occurrences, of which
537 are unavailable. These remain explicit availability limitations, not resolved
evidence or semantic validation. See `TESTING.md`, `sources/README.md`, and
`CURRENT.md`.

**It does not build Lean.** The `lean` target only prints a pointer to
`theory/proofs/REPRODUCTION.md`, and **Lean is not installed on this machine**: `lake` is
not on the path and `~/.elan/bin/lake` does not exist. So the run is slow but bounded —
if it passes two minutes, it has not hung.

The dependency-free tools run on system python:

```
python3 tools/verify_repository.py        # exit 0; unavailable citations remain explicit
python3 tools/operating_state.py check    # "check passed (structural checks only)", exit 0
```

### The full checker lane

```
package/.venv/bin/python3 .github/scripts/check_all.py --output /some/new/folder
```

Measured: **overall exit 0.** Always pass `--output`; without it the evidence lands in
`.arkenos/runs/`, which belongs to arkenOS.

One lane is **`KNOWN`, not passing**: `register/check` exits 1 because
`theory/CLAIMS.jsonl` is stale, and `check_all` accepts that only because the file is
byte-identical to its pinned sha256 `1a0eda34…`, the statement snapshot matches, and
every citation resolves. **Do not run `claims_register.py build` to silence it** —
building is forbidden until tracker #48 is decided.

This distinction matters, because a bare run is not green:

```
python3 -m unittest discover -s .github/scripts -p 'test_*.py'
# Ran 140 tests — FAILED (failures=2, skipped=17)
```

The 17 skips are the old canonicle fixture tests. The 2 failures are the two outcomes
`check_all` accepts **by name and exact text** (`REGISTER_TESTS` in `check_all.py`):
`test_committed_register_is_current` (the staleness above) and
`test_every_claim_map_id_has_a_row_or_a_reason` (the `cells` id in the proofs' claim map
has no row in the register). They are the same "2 real ones" the 2026-10-29 page listed.
So: `check_all` passes; a bare discover does not. Use `check_all` as the gate.

`check_docs.py` exits 0 (574 tracked Markdown documents), `check_research.mjs` exits 0,
and `node --test test_research.mjs` gives 16 pass, 0 fail.

### Node

Node **v22.23.4**; `.github/scripts/node_modules` is **present** (10 entries, including
`markdown-it`, `katex`, `github-slugger`). It is gitignored (`.gitignore:11 node_modules/`),
so run `npm ci --prefix .github/scripts` after a fresh clone.

### Lean

Not installed here; see the `make check` note above. `theory/proofs/reproduce.sh` is what
CI runs after installing elan, with toolchain `leanprover/lean4:v4.34.0` pinned in
`theory/proofs/lean/lean-toolchain`. There are **151 tracked `.lean` files** in three
places: **57** under `theory/proofs/lean/` (the current development), **15** under
`theory/formalization/`, and **74** under `origin/origin-2026-09/` (the September 2026
origin bundle, kept as historical source). The build was not run for this page.

---

## History: the 2026-10-29 environment (no longer current)

> **This section describes a machine that no longer exists.** It is kept because it
> explains why the environment is shaped as it is. Everything below was true on
> 2026-10-29 and is false today: the `agent` account became `will` in the factory reset
> of 2026-11-03, `~/.venvs/obelisk` is gone, the package venv is Python 3.12.16 rather
> than 3.14.8, `import obelisk` works without `PYTHONPATH`, the suites report 92 + 241
> tests OK rather than 238 passed / 1 failed / 2 skipped plus known checker failures, and
> the run-every-check command passes rather than ending in FAIL.
>
> For the current invocation read the section above and [TESTING.md](TESTING.md).
>
> The original title was *Setting up and checking Obelisk on this Mac*. What follows is
> that document **verbatim**, from just after its title.


tracker #104 (step 0 of the organization exercise). Written 2026-10-29 by ratchet. Every command below was run that day in the head's worktree, except where a line says it was not.

## In plain words

Obelisk's software is a small Python program plus a set of checking scripts. It runs on this one Mac, user `agent`. Four things outside the repository make it work:

- **One Python** for everything: `~/.venvs/obelisk/bin/python`, Python 3.14.8. The plain command `python` does not exist on this Mac, and `/usr/bin/python3` (3.9) is too old for the package. A few checkers use it on purpose.
- **Lean**, the proof checker, lives in `~/.elan/bin/`. That folder is not on the command path, so type `~/.elan/bin/lake`, not `lake`.
- **The document checks use three small Node libraries** (`markdown-it`, `katex`, `github-slugger`), installed under `.github/scripts/node_modules` from `.github/scripts/package-lock.json`. That directory is gitignored, so run `npm ci --prefix .github/scripts` after a fresh clone.
- **A 3 MB cache file** that some measurement scripts read. It is not in git and has to be copied, or rebuilt, wherever it is needed.

Expected results today: the package tests give 238 passed, 1 known failure and 2 skipped. The check-script tests give 21 known failures, and only 2 of those say something about Obelisk itself. The full "run every check" command ends in FAIL, and the reasons are known (section 6). The organization exercise proposes to make all of this simpler. Nothing on this page changes anything; see [ORGANIZATION.md section 4.3](archive/records/runs/20261029-organization/ORGANIZATION.md).

**The trap that was here, and what was done about it (2026-10-29, afternoon).** Until today `~/.venvs/obelisk` had the package installed from an old abandoned working copy, `.claude/worktrees/loving-vaughan-7a9d78`, so a command that imported the package without the `PYTHONPATH=package/src` prefix tested that old copy. The tracker #104 import check found that no recorded result depended on it (`archive/records/runs/20261029-organization/step0/IMPORT-CHECK.md`; one recorded test count did, and its record now says so). The head then removed that install. Because the package reads its own version from installed metadata (`package/src/obelisk/__init__.py`), the environment keeps the package's metadata only, with no path to any copy: `import obelisk` fails unless `PYTHONPATH=package/src` is set, which is the point. Every command below sets that prefix, and it always tests the working copy you are standing in. (For a few minutes on 2026-10-29 the head had re-installed the package from its own working copy, offline, nothing downloaded; the reviewer pointed out that an install needs Will's word, so it was reduced to metadata. Whether to install from the head's copy is queued as a question to Will.)

## The commands

Run everything from the top folder of your working copy, the folder that holds `CLAUDE.md`.

### 1. Package tests (the main check)

```sh
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository
```

Expected (measured 2026-10-29 at `1d2af3d`, 42 s): **238 passed, 1 failed, 2 skipped, 38 subtests passed.**
- With the metadata-only environment (2026-10-29 afternoon onward) the count is **233 passed, 9 failed, 2 skipped**: the 9 are all in `test_installed.py`, which runs the installed `obelisk` command and `python -I -m obelisk` (isolated mode ignores `PYTHONPATH`), so they need an installed package and say nothing about the code. Before 2026-10-29 the count was 238 passed, 1 failed (the same file's example test, an environment fault called "known" since the 2026-10-21 baseline). Once Will allows an install from the head's working copy, the count returns to 238 / 1 / 2.
- The 2 skips are long tests (`test_flow.py`, `test_flow_world.py`). They run only with `OBELISK_LONG=1` in front of the command. They were not run for this page.
- `--ignore=package/tests/repository` is needed. That folder tests folders of the old canonicle repository that do not exist here, and without the flag pytest stops at "1 error during collection".
- `-p no:cacheprovider` keeps pytest from writing a cache folder. `CLAUDE.md`'s shorter command, `python -m pytest package/tests`, does not work on this Mac.

### 2. Check-script tests

```sh
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider
```

Expected (measured, 10 s): **21 failed, 114 passed, 76 subtests passed.** The 21, in four groups:
- **17** `test_claims_register.py::FixtureTests::*`: they need a fixture folder from the old canonicle repository (`../experiments/register`), which is not here.
- **1** `test_check_all.py::...test_register_suite_accepts_only_pinned_outcomes`: Python 3.11 and later print test names in a different format from the one the test expects. It passes under `/usr/bin/python3` (3.9).
- **1** `test_preserved_source_whitespace.py`: a dead test. It looks for a canonicle file five folders up, outside the repository.
- **2 real ones:** `test_committed_register_is_current`, because the register of claims is stale by design until Will decides tracker #48 (never run `claims_register.py build` to make it pass), and `test_every_claim_map_id_has_a_row_or_a_reason`, because the `cells` id in the proofs' claim map has no row in the register.

### 3. Viewer tests

```sh
cd package/viewer && PYTHON=~/.venvs/obelisk/bin/python node --test tests/*.test.mjs
```

Not run for this page: this worktree has no `package/viewer/node_modules`. Today the only installed copy is in `.claude/worktrees/loving-vaughan-7a9d78/package/viewer/node_modules` (91 MB). The inventory measured 12 of 12 passing with `PYTHON` set, and 10 of 12 without it. Installing them here is a download, so it waits for Will's word.

### 4. Lean (the proofs)

```sh
cd theory/proofs/lean && ~/.elan/bin/lake build --no-build
```

Expected (measured, 7 s): **"All targets up-to-date (8932 jobs)"**, with deprecation warnings from Mathlib names. `--no-build` only checks that the build is current. Drop it to compile, which takes a long time if anything changed. Toolchain `leanprover/lean4:v4.34.0`. A built `.lake` folder exists in two worktrees only: this one (`obelisk-head-handover-a8d468`, 8.2 GB) and `obelisk-head-2-a53011` (8.1 GB). Anywhere else, Lean has to rebuild from the Mathlib cache first.

### 5. Document checks and their borrowed Node libraries

The math-rendering checks need `markdown-it`, `katex` and `github-slugger`, installed under `.github/scripts/node_modules` at the versions pinned in `.github/scripts/package-lock.json`. That directory is gitignored: run `npm ci --prefix .github/scripts` to populate it. If the modules live somewhere outside this checkout, set `OBELISK_NODE_MODULES` to that folder and `check_all.py` maps the three names to it through the loader hook `archive/records/runs/20261027-checker-scope/resolve_external_modules.mjs`; the hook's position inside a run record is a known wart.

### 6. Run every check at once

```sh
  /usr/bin/python3 -B .github/scripts/check_all.py --python ~/.venvs/obelisk/bin/python --output /some/new/folder
```

Without `--output`, it writes its evidence into `.arkenos/runs/`, which is arkenOS's folder. Always give a new folder. Measured 2026-10-29, overall **exit 1**. Lane by lane:
- **PASS:** `proofs-structure` (the proof files' layout; not a Lean compile), `register` (one part is a labelled KNOWN state: the register is stale by design until tracker #48), `register-tests`, and `docs` guards, scope and links.
- **FAIL:** `docs/render-guards` and `docs/render`. The math renderer reads every Markdown file, run records included, and stops at stray dollar signs. Today 8 run records from 10-27 and 10-28 trip it (three files of the organization exercise did too and were fixed the same day). Nothing is wrong with the software.
- **UNAVAILABLE:** `viewer` build (no `node_modules`); `context-offline` (the dormant paid research tool's environment exists only in the main checkout). With the metadata-only environment the `core-python` and `worlds` lanes report UNAVAILABLE (no installed source to compare with the checkout); use command 1 instead. (With an install from the head's copy they would run in the head's worktree and report UNAVAILABLE in any worktree whose package differs.) `proofs-structure/guards` fails on the Python-version test-name format (the one check-script test above), not on the proofs.

### 7. The sector cache

Some measurement scripts (identifiability v5 and its followers) read a precomputed grid, `archive/records/runs/20261027-ident-test-v5/work/sector_cache.json`. It is 3,093,085 bytes with md5 `785bade3bd4508ad64d813d7c850f3ab`. It is not in git (now ignored by `.gitignore`), so a new worktree lacks it. Copy it from a worktree that has it, or rebuild it (about 67 s):

```sh
/usr/bin/python3 -u archive/records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5 archive/records/runs/20261027-ident-test-v5/work/sector_cache.json
```

The arguments are the grid steps (0.005 and 0.005), the range (1.9), the number of workers (5) and the file to write. The rebuild was not run for this page. Tracker #39 rebuilt it on 10-27 and got the same file: git hash `5ec09901ab5199ccddd8946c2c515a40c839dfb9`, which is also the hash of today's copy. After any copy or rebuild, check it with `md5 archive/records/runs/20261027-ident-test-v5/work/sector_cache.json` (expect the md5 above) or `git hash-object` (expect the git hash).

## What is fragile, and what the organization exercise proposes

| Fragile today | Proposed in [ORGANIZATION.md section 4.3](archive/records/runs/20261029-organization/ORGANIZATION.md) (not done) |
|---|---|
| The environment imported the old copy unless `PYTHONPATH` was set (removed 2026-10-29; metadata only now; nine installed-command tests fail until an install is allowed) | Every run and check sets its own import path; whether to install from the permanent head worktree is Will's question |
| Lean is off the command path; two 8 GB builds | One build in the head's worktree; Lean on the path; the second build removed when head 2's worktree goes |
| Node libraries borrowed from another account's folder, through a hook in a run record | Install them once into the project (a download, so it waits for Will) |
| Cache hand-copied between worktrees | One cache folder outside the repository, `~/Library/Caches/obelisk/`, with this rebuild command and checksum |
| Checks that can never pass (17 canonicle fixtures, a dead test, dollar signs in records) | Retire or skip them so the result is green or says in one sentence why not |
| `CLAUDE.md` gives a check command that does not work | Its "Checks" section points here |
