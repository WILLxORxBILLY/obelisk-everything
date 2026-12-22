# Trial merge of tracker #225 and #226 with main's layout (tracker #237)

Agent-written, 2026-11-14, by ratchet for the head session `d1e4e452` (tracker #237, head intake, item 5). A trial
only: nothing here is on `main`, nothing was pushed, local `main` was not touched, and this adopts nothing. The brief
is the head's message to ratchet of 2026-11-14 (not filed separately).

## Setup

Both working copies cut from `main` at `98502ed6`:

- `.claude/worktrees/integ-225-d1e4e452`, branch `claude/integ-225-d1e4e452`
- `.claude/worktrees/integ-226-d1e4e452`, branch `claude/integ-226-d1e4e452`

In each, cloned with `cp -cR` from the root folder: `package/.venv`, `.arkenos`, `.optimus`, `package/viewer/node_modules`,
`.github/scripts/node_modules`, `tools/context/.venv` (all present). The single line of
`package/.venv/lib/python3.12/site-packages/_editable_impl_obelisk.pth` was rewritten from
`/Users/will/Developer/obelisk/package/src` to the working copy's own `package/src`. Confirmed: in `integ-225`,
`import obelisk` resolves to that working copy's `package/src/obelisk/__init__.py` with and without `PYTHONPATH`.

## Tracker #225: `claude/stokes-hermitian-cone-c382c2` at `72fb6aa9`

Merge commit `84ce70f7` (`git merge --no-ff`). Conflicts in four files, resolved as follows
(`resolve.py` in this folder did the hunk selection):

| File | Conflict | Resolution |
|---|---|---|
| `.github/scripts/check_proofs.py` | hunk 1: `AXIOM_REPORT_MODULES`, main's ShadowKernel line (tracker #221) against the lane's three modules | both kept: the lane's comment line and `StokesCone`, `FoldClosure`, `FoldBridge` added after ShadowKernel |
| `.github/scripts/check_proofs.py` | hunk 2: main's ROOTS.json block (tracker #222) against the lane's copy of the old `OUT_OF_ROOT_MODULES` list with its three modules added | main's side kept; the list no longer exists on main (replaced by `ROOTS.json`), so the lane's lines were dropped |
| `theory/proofs/claim-map.json` | three hunks (`added_files`, `inventory`, the ruling/note block): main's ShadowKernel entries against the lane's six entries | both kept, main's first; the file parses |
| `theory/proofs/reproduce.sh` | main's generated script against the lane's hand-added steps | main's taken, then regenerated (below) |
| `records/runs/INDEX.md` | five hunks | main's taken, rebuilt by `make pins` after `git add` |

Registrations made (all in the merge commit):

- `theory/proofs/lean/ROOTS.json`: `StokesCone`, `FoldClosure`, `FoldBridge` added to `modules.candidate` (kept in
  alphabetical order; the file's diff is three added lines), each with the note "ADDED candidate encoding (header:
  'adopts nothing'), tracker #225; records/runs/20261114-stokes-fold-breakthrough/LEAN-NOTES.md. Registered in this
  group on the trial merge of tracker #237 (agent-written, ratchet for the head session d1e4e452): no candidate record
  names it." No `reports` entry: the generator's default `check/<M>Axioms.lean` is the lane's report file for each.
- `python3 .github/scripts/lean_roots.py --write` (exit 0) regenerated `theory/proofs/lean/ObeliskCandidates.lean`
  (54 to 57 modules; three imports) and `theory/proofs/reproduce.sh` (the candidate `lake build` line and three
  `report check/<M>Axioms.lean` steps). Neither was edited by hand.
- `check_proofs.py` `AXIOM_REPORT_MODULES` and the claim map's three blocks: as in the table.
- `make pins`: rebuilt `records/runs/INDEX.md`; `theory/CLAIMS.jsonl` and `CLAIMS-refused.jsonl` came out unchanged.

Not changed: any `.lean` proof text, any theory text, `theory/APPROVALS.jsonl`, `theory/CLAIMS.jsonl`, `CLAUDE.md`,
`.claude/agents/`.

## Tracker #226: `claude/obelisk-breakthrough-ff14e7` at `f73a5c0c`

Merge commit `eb584e7d` (`git merge --no-ff`), on `claude/integ-226-d1e4e452`. The lane adds 245 files, all under
`records/runs/` (`20261114-surface-state/`, `20261114-interface-closure/`, `20261114-finite-accuracy/`). One conflict,
`records/runs/INDEX.md`: main's taken, rebuilt by `make pins` after `git add`. No other registration was needed;
`theory/CLAIMS.jsonl` came out unchanged.

## Checks (run on the merge commits, before this folder was added)

Driven by `runchecks.py` in this folder, both working copies at once; full output in `logs-225/` and `logs-226/`,
exit codes and times in each `exit-codes.txt`.

| Check | #225 (`84ce70f7`) | #226 (`eb584e7d`) |
|---|---|---|
| `make check` | exit 0 (108 OK; 259 OK, 2 skipped; 28 OK; 58 OK) | exit 0 (same counts) |
| `python3 .github/scripts/check_all.py` | exit 0 | exit 0 |
| `python3 .github/scripts/check_proofs.py` | exit 0 ("PASS: preserved Lean sources, claim map, imports, and proof placeholders") | exit 0 |
| `python3 .github/scripts/check_docs.py` | exit 0 | exit 0 |
| `make baseline` | exit 0 ("0 failure(s) (none); 0 skipped rule(s)") | exit 0 |

`check_all.py` in both reports the known state of the statement check (6 refused entries, tracker #68), which it labels
"KNOWN STATE (accepted, not a pass of that check)"; it is the same on `main`. No failing lines, so no registration
fixes beyond the merge were needed, and no lane report was rewritten. After this folder was added, `make pins` was
rerun and the checks named in the commit that adds it were rerun on that commit; see the end of this file.

## What would need a content change

Nothing fails. One wording point, for the lane's owner or the head, not applied here: the lane's three claim-map
`ruling` entries say the modules are "kept outside the build root by policy (OUT_OF_ROOT_MODULES in
.github/scripts/check_proofs.py)", and the `note` entries say "reproduce.sh builds it with lake build Obelisk.<M>".
Since tracker #222 that list is gone and the modules are built in the candidate group's single `lake build` line. Main's
own ShadowKernel entry (tracker #221) carries the same older wording, so the merged tree is consistent with main; the
check does not read those sentences.

## Not run

- No Lean: `lake`, `lean` and `reproduce.sh` were not run (a full Lean build was running on this machine). The three
  modules are compiled only as the lane's own records say (standalone, `LEAN-NOTES.md`); in the merged layout they are
  not compiled or axiom-checked yet. `check_proofs.py` does not compile Lean.
- No GitHub workflows (nothing pushed). What the local checks do not cover is in `TESTING.md`, "Pushing to `main`".

## The Lean build for the head, in `integ-225`

The working copy has no `theory/proofs/lean/.lake`, and `reproduce.sh` stops if the pinned packages are absent, so clone
the packages only (none of the root's built Obelisk files, which are under `.lake/build`):

```sh
W=/Users/will/Developer/obelisk/.claude/worktrees/integ-225-d1e4e452
mkdir -p "$W/theory/proofs/lean/.lake"
cp -cR /Users/will/Developer/obelisk/theory/proofs/lean/.lake/packages "$W/theory/proofs/lean/.lake/packages"
cd "$W/theory/proofs" && sh reproduce.sh > "$W/records/runs/20261114-head-intake-integration/reproduce-225.log" 2>&1; echo "exit $?"
```

Never with `OBELISK_FETCH_CACHE=1`. It builds all four roots, Obelisk's own modules from source in that working copy.
`integ-226` changes no Lean file, so its build is main's.

## Reproduce

```sh
git -C /Users/will/Developer/obelisk worktree add -b claude/integ-225-d1e4e452 .claude/worktrees/integ-225-d1e4e452 98502ed6
cd /Users/will/Developer/obelisk/.claude/worktrees/integ-225-d1e4e452
git merge --no-ff --no-commit claude/stokes-hermitian-cone-c382c2
python3 resolve.py .github/scripts/check_proofs.py both,ours
python3 resolve.py theory/proofs/claim-map.json both,both,both
git checkout --ours theory/proofs/reproduce.sh records/runs/INDEX.md
# add the three modules to ROOTS.json modules.candidate, then:
python3 .github/scripts/lean_roots.py --write && git add -A && make pins && git add records/runs/INDEX.md
```

For #226: `git merge --no-ff --no-commit claude/obelisk-breakthrough-ff14e7`, `git checkout --ours records/runs/INDEX.md`,
`git add -A`, `make pins`, `git add records/runs/INDEX.md`. Checks: `python3 runchecks.py <working copy> <log folder>`.

## Rerun after this folder was added (commit `8b2c6e71`)

All five checks again on `claude/integ-225-d1e4e452` at `8b2c6e71` (this folder and the rebuilt INDEX.md included):
`make check` exit 0, `check_all.py` exit 0 (same known state of the statement check), `check_proofs.py` exit 0,
`check_docs.py` exit 0, `make baseline` exit 0. Logs in `logs-225-after/`. The commit that adds this section and that
folder changes only this run folder; `check_docs.py` and `make baseline` were run on it as well (see the report).
