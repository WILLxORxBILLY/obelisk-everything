# Axiom-report gaps in added reports closed (tracker #71)

Owner: alpha-trion. Worktree `obelisk-head-handover-a8d468`; brief at HEAD `fca92de`. The head
committed other run folders while this ran (HEAD `7078c3e` at the Lean run, `4d41723` at the end);
none of those commits touched `theory/` or `.github/` (`git log fca92de..HEAD -- theory .github` is
empty). Nothing here is committed. Source: tracker #70 (`records/runs/20261027-check-proofs-axioms/`).

## 1. In plain words

Each Lean file has a companion "axiom report": a short file that asks Lean, for every listed result,
"which basic assumptions of logic did this rest on?". The check script `check_proofs.py` (from #70)
requires every result the claim map lists to be asked about in its own file's report, and every
question in a report to be about a result of that file. At #70 nine places broke the rule and were
let through on a written exception list: eight results had no question asked about them (four
definitions and supporting lemmas in the aperture, circle-segment, Lipschitz and relative-departure
files), and the consequences report asked about one result that lives in another file (the volume of
the room between the cylinder and the cone, `volume_room`, which is declared in the geometry file).

Now the eight questions are asked, Lean answers each with only the three standard assumptions
(`propext`, `Classical.choice`, `Quot.sound`), and the foreign question is dropped from the
consequences report. The exception list shrinks from 21 to the 12 gaps in the preserved Interior
report, which cannot be edited because it is pinned by hash.

No shape changes. This is bookkeeping: no Lean statement or proof, no claim, no approval and no
claim-map entry changed. Nothing about the cone, the room or any reading moved; the check simply
covers more of what was already proved.

## 2. Lines added and removed

All names are in `namespace Obelisk.Interior` in their source files (confirmed against the sources
and the claim map entries for claims `aperture`, `circle-segment`, `lipschitz`, `rel-departure`).

| Check file | Change |
|---|---|
| `theory/proofs/lean/check/ApertureAxioms.lean` | + `#print axioms Obelisk.Interior.apertureA` |
| `theory/proofs/lean/check/CircleSegmentAxioms.lean` | + `Obelisk.Interior.segA`, `Obelisk.Interior.baseCap`, `Obelisk.Interior.volume_baseCap` |
| `theory/proofs/lean/check/LipschitzAxioms.lean` | + `Obelisk.Interior.relDepPlace`, `Obelisk.Interior.F`, `Obelisk.Interior.L` |
| `theory/proofs/lean/check/RelDepartureAxioms.lean` | + `Obelisk.Interior.segA_eq_aOf` |
| `theory/proofs/lean/check/ConsequencesAxioms.lean` | − `#print axioms Obelisk.volume_room`; + one comment line saying it is printed in `check/Axioms.lean` |

**`volume_room` (task 2).** There is no `check/GeometryAxioms.lean`, so the line was dropped, not
moved. Creating one was out of scope, and `check_proofs.py` would reject it until Geometry is added to
`AXIOM_REPORT_MODULES`. `volume_room` keeps its axiom report in the preserved
`check/Axioms.lean` (line 17, `#print axioms volume_room` under `open Obelisk`), which
`reproduce.sh` runs and which is hash-pinned in `SOURCE-MANIFEST.json`, so that line cannot be
removed without `check_proofs.py` failing on the manifest. Output here:
`'Obelisk.volume_room' depends on axioms: [propext, Classical.choice, Quot.sound]`. What it does not
have: Geometry is still outside the per-module coverage rule (no report of its own, per #70).

## 3. Lean run

Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`),
Lake 5.0.0-src+293d5d0, Mathlib pinned at `5ed2965256430c3649e86755f9576b54eca72435`. From
`theory/proofs/lean/` with `export PATH="$HOME/.elan/bin:$PATH"`, 2026-10-27T22:29Z.

| Command | Result |
|---|---|
| `lake build Obelisk.Aperture` | success, 8930 jobs |
| `lake build Obelisk.CircleSegment` | success, 8928 jobs |
| `lake build Obelisk.Lipschitz` | success, 8929 jobs |
| `lake build Obelisk.RelDeparture` | success, 8930 jobs |
| `lake build Obelisk.Consequences` | success, 8928 jobs |
| `lake build Obelisk.Geometry` | success, 8924 jobs |

Warnings: 165, all replayed from the existing build (145 in `Obelisk/Interior.lean`, 20 in
`Obelisk/CircleSegment.lean`: deprecations and linter notes). No source was changed, so none is new.
Build log `outputs/01-lake-build.txt`, SHA-256 `b976c663c5951554a4e204fbe15f2ee061b194f1e08984925f019ba5b106b529`.

Axiom reports (`lake env lean check/<X>Axioms.lean`, all exit 0):

| Report | Lines | Only propext, Classical.choice, Quot.sound | No axioms | sorryAx |
|---|---|---|---|---|
| `ApertureAxioms.lean` | 5 | 5 | 0 | 0 |
| `CircleSegmentAxioms.lean` | 7 | 7 | 0 | 0 |
| `LipschitzAxioms.lean` | 6 | 6 | 0 | 0 |
| `RelDepartureAxioms.lean` | 4 | 4 | 0 | 0 |
| `ConsequencesAxioms.lean` | 10 | 10 | 0 | 0 |
| `Axioms.lean` (unchanged; run for `volume_room`) | 26 | 24 | 2 (`Spaces.space_injective`, `Configurations.stateless_of_unexpressed`) | 0 |

The nine names of this brief, verbatim:

```
'Obelisk.Interior.apertureA' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.segA' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.baseCap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.volume_baseCap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.segA_eq_aOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.relDepPlace' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.F' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.Interior.L' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.volume_room' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The definitions (`apertureA`, `segA`, `baseCap`, `relDepPlace`, `F`, `L`) depend on the three
because they are built from real-number operations; that is expected, not a finding.

## 4. Script and test changes

`.github/scripts/check_proofs.py`:
- `AXIOM_REPORT_UNPRINTED` now holds only `Obelisk/Interior.lean` with its 12 names; the Aperture,
  CircleSegment, Lipschitz and RelDeparture entries are gone.
- `AXIOM_REPORT_FOREIGN` is now empty (`{}`), kept so the stale-entry logic still runs.
- The comment above the lists now says 12 (not 21) and names tracker #71. No logic changed.

`.github/scripts/test_check_proofs.py`:
- `BASELINE_EXCEPTIONS` (the pinned list) now holds the 12 Interior pairs; the comment above it
  records the 21 at `1904238` and what #71 closed.
- `test_exceptions_are_fixed_at_the_baseline_21` is renamed `test_exceptions_are_fixed_at_the_12_interior_gaps`
  and asserts 12. Since the pinned list is now exactly the 12, the subset check makes it an identity pin.
- **Outside "pinned list only", needed for OK:** two tests built their case by editing the reports
  this brief changed, and failed once the edits were real. `test_closed_gap_must_leave_the_pinned_list`
  (appended `apertureA`, now already printed) and `test_removed_foreign_line_must_leave_the_pinned_list`
  (removed `volume_room`, now already gone) now patch the exception list back in with
  `mock.patch.object` against the real tree, and expect the same stale-entry errors as before. Their
  purpose (a leftover exception is an error) is unchanged. The head should accept or revert this.

| Command (from worktree root) | Result | Log |
|---|---|---|
| `python3 -I .github/scripts/check_proofs.py` | PASS, exit 0 | `outputs/08-check_proofs.txt` |
| `python3 -I -m unittest discover -s .github/scripts -p test_check_proofs.py -v` | Ran 31 tests, OK | `outputs/09-test_check_proofs.txt` |
| Scratch copies via the test's `snapshot`: drop `apertureA` line; drop `L` line; re-add `volume_room` to Consequences | each gives exactly one error (omits apertureA; omits L; prints a name not declared in Consequences) | `outputs/10-scratch-negative.txt` |

Before the test edits the suite gave 3 failures (the two tests above and the count of 21); after, 31 OK.

## 5. Diff check

`git diff --stat` (`outputs/11-diff-stat.txt`) shows the seven files of this brief plus
`records/runs/20261027-real-motion-scope-v2/SCOPE-V2.md`, which this run did not touch: it is being
edited concurrently by another session in this shared worktree (earlier, `records/runs/20261027-blur-bias/RESULTS.md`
was modified the same way and has since been committed by the head). This run's own patch is
`outputs/12-diff.patch` (check files and the two scripts only); file hashes in `outputs/13-hashes.txt`.

## 6. What this does not establish, and carrier notes

- The axiom report says what logical assumptions a result's proof uses. It does not say the
  definitions mean what the theory intends or that any application meets the hypotheses.
- Interior's 12 gaps stay open (hash-pinned preserved report). Geometry, Core, Coverage, Model,
  Residual and StateLaw still have no per-module report; `check/Axioms.lean` covers parts of them.
- `reproduce.sh` was not run end to end; only the six module builds and six reports above.
  `check/Axioms.lean` was run against the existing build of the default `Obelisk` target, which was
  not rebuilt in this run (no source it imports changed).
  `python -m pytest package/tests` and `check_all.py` were not run (no package file touched).
- **Carrier note (applied by the head at 3f3f6d8, identically in CLAIM-MAP.md and claim-map.json; the f5fab6b commit message said it was in that commit, but it landed in 3f3f6d8):** `theory/proofs/CLAIM-MAP.md` line 312 (claim E7c, whose
  declarations include `volume_room`) cites `check/ConsequencesAxioms.lean` as the kernel-axiom source.
  For `volume_room` the source is now `check/Axioms.lean`. Suggested wording:
  "(check/ConsequencesAxioms.lean; `volume_room` in check/Axioms.lean)". CLAIM-MAP.md line 5 already
  names `check/Axioms.lean`, so the map stays true as a whole. Claims e7a and e7d also point at the Consequences report for declarations from Residual and Interior; those are covered only through the theorems that use them (pre-existing; pointer precise for e7c only).
- **Brief arithmetic:** the brief said 13 remain; 21 − 9 = 12 (the 12 Interior gaps). The test asserts 12.

## Reproduce

```
cd theory/proofs/lean && export PATH="$HOME/.elan/bin:$PATH"
for m in Aperture CircleSegment Lipschitz RelDeparture Consequences; do lake build Obelisk.$m && lake env lean check/${m}Axioms.lean; done
lake build && lake env lean check/Axioms.lean | grep volume_room
cd ../../.. && python3 -I .github/scripts/check_proofs.py
python3 -I -m unittest discover -s .github/scripts -p test_check_proofs.py
```

STATUS: done, not run: reproduce.sh end to end, package tests, check_all.py; committed at f5fab6b (report lines, scripts) and 3f3f6d8 (claim map); review pass with changes (3, record only); run folder records/runs/20261027-axiom-report-gaps/
