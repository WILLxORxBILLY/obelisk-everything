# Review: four Lean roots by group (tracker #222)

Reviewer: starscream (independent; not the owner). Written 2026-11-14 (agent-written).
Reviewed: branch `worktree-agent-a34fa0e84fc2fe7d1`, commits `4743bf6a` and `90ca4b61` on `main` `5b0c7141`
(whole change `git diff 5b0c7141 90ca4b61`). I compiled no Lean and downloaded nothing. My experiments ran in scratch
clones under `scratchpad/r222/` (`clone`, `plant`).

**Verdict: pass with changes (11 findings: 1 must-fix, 4 should-fix, 6 notes).**

No mathematics changed. The partition is complete and checked, and the build log supports what is claimed for it. The
weak points are three. The default root describes its group as more than the record supports. The owner's own
"not settled" rule is applied unevenly in the history group. And neither the download guard nor the tooling check is as
strong as its wording.

## Findings

**1. must-fix: the default root's description says more than the record supports.**
Files: `theory/proofs/lean/Obelisk.lean` lines 2-4; `ROOTS.json` `groups.approved-text.meaning`; `theory/proofs/README.md`
"The four roots" table row 1; `RESULTS.md` table.
The root says: "the 10 modules that the approved text ... or an approved claim rests on, and that do not rest on a
picture a ruling has ended". That is false in three ways.
(a) The approved text rests on more than these ten. C-083's own lean list is ConeMirror, CastGeometry, RightAngleLaw,
ConeSwitch, ConeFolds and TheWall. C-084 and C-085 add RectangleSplit and DriftDiffusion. Items 1 to 3 rest on the
instrument modules and on C-079's candidates (AnyMedium, ConeSwitch, SurfaceLoop, RecordSharpenings), and the
approved text takes its definition of hidden information from C-081 (HiddenInformation, a candidate). The owner's own
usage scan shows ConeMirror, FoldCondition and ArrowRate using declarations of eight candidate modules. That is said in
the README prose and in RESULTS "Not established", but not in the root file, which is the one place a reader sees.
(b) Two listed modules carry declarations of an ended picture. Geometry carries `cylinder`, `volume_cylinder`,
`volume_room` (W-092), `Placement` by content and expression (units withdrawn by W-018, its own header line 82) and
`Placement.OlderEncodingFixedRay` (W-017). Residual carries `residualVolume_le_room`, `cylinderNorm`,
`cylinderNorm_props` and `change_within_room`, all about "Will's cylinder" of W-088, superseded by W-092 (lines 57-95).
classification.md notes this for Geometry and Residual. The root and the README say the opposite.
(c) Four of the ten modules call themselves "ADDED candidate encoding, adopts nothing" (ConeMirror line 6, and likewise
in FoldCondition, ConeStateSpace and ArrowRate). C-082 to C-085 say "status: proved" and claim-map `[]`. The approved
text reports the results "under the encodings stated with it ... The encodings are agents'" (W-103). It does not adopt
the modules. Under the label "approved-text" the default root reads as adoption, which is the reading this job set out
to remove.
A fix must make the root comment, `ROOTS.json` and the README row say what holds. These are the modules whose own
records the approved text cites, or on which an approved claim rests. Results 4 to 6 also use declarations of eight
candidate modules (named), and results 1 to 3 are in the instrument root. Geometry and Residual carry cylinder and
older-encoding declarations that are history (named). The fix must also give the count of what `lake build` compiles
(76 modules, of them 26 history and 36 candidate). Renaming the group, for example to "cited-by-approved-text", is
optional. The wording above is required.

**2. should-fix: the "not settled" rule is applied unevenly in the history group.**
File: `ROOTS.json` history entries; `classification.md` history table.
The owner put ConeField in "not settled" because MERGED §3 keeps part of it and RuledOutBasesAudit allows some of its
constants, while MERGED §4 throws out the rest. The same conflict exists for modules filed as history:
- VersionReadings2. MERGED §3 (correction) says its result `split_never_merges` "stands", and §4 lists the module. This
  is the ConeField pattern exactly.
- Consequences. Its E7d theorems (`dual_roundCone_slope`, `roundCone_one_selfDual`, `selfDual_only_slope_one`: only the
  45° round cone is its own dual under the pairing from A) state the fourth condition of approved item 5 ("for the round
  cone, not only in the slice, this too holds exactly at 45°"). For that point W-103 "sets aside" W-091, and W-103 is
  the latest ruling. E7a (gap as symmetric-difference distance) rests on no ended picture, according to its own header.
  Only E7c rests on the cylinder. C-082 itself cites this October precedent. So the history root's single ground for
  Consequences, W-091, is partly overtaken by W-103.
- Interior and MoveKinds. `check/RuledOutBasesAudit.lean` `allowedConstants` allows `Interior.Plane`, `dirVec`,
  `toPoint` and `toPoint_axisDist`, and `MoveKinds.IsCell`, as untouched by the rulings. This is the same kind of
  evidence the owner used for ConeField.
- Cells. DOWNSTREAM §2 counts 32 of 93 declarations on the angle test. The 61 that are free include the `Cells`
  structure, `placesAt` and `departure_nonneg`, which is the cell encoding behind the approved text's units and
  departure. Its other ground (W-090: the structure lets a place change, LEAN.md gap 1) is real, but the module is mixed.
  MERGED §4 itself says "rest wholly or partly".
A fix must do one of two things for each of these. Either put the module in candidate as "not settled", citing both
sides as for ConeField, or state in `ROOTS.json` why the conflict is resolved for it and not for ConeField. The history
root's line "34 modules that rest on a picture a ruling has ended" must also say "wholly or in part" and name the
mixed modules. For Consequences, W-103's set-aside must be cited.

**3. should-fix: "never downloads" is stronger than the guard.**
File: `theory/proofs/reproduce.sh` lines 29-32; REPRODUCTION.md step 1; RESULTS item 4.
The script stops only if `.lake/packages/mathlib` is absent. `lake-manifest.json` pins nine git packages (mathlib,
plausible, LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, Cli). If one of the other eight is missing,
or a package checkout is at a revision other than the manifest's, `lake build` and `lake env` resolve dependencies
themselves and can clone or fetch. The script runs no download command. It cannot guarantee that Lake will not fetch.
A fix must guard every manifest package, preferably checking each revision against the manifest, or reword the claim
to "runs no download command; stops if mathlib is absent" and name the residual risk.

**4. should-fix: `check_proofs.py` checks that the build lines are present, not that they take effect.**
File: `.github/scripts/check_proofs.py` `roots_errors` lines 589-630. Plants made in my scratch clone at `90ca4b61`:

| plant | caught? |
|---|---|
| ConeField moved candidate→history in ROOTS.json only | yes (2 errors) |
| `import Obelisk.Interior` added to `Obelisk.lean` | yes |
| new `Obelisk/Planted.lean`, untracked | **no** (tracked files only, by the #214 design) |
| the same file staged with `git add` | yes (5 errors) |
| `exit 0` inserted before the axiom reports | **no** |
| `|| true` on the history `lake build` line and `set -eu` deleted | **no** |
| the history `lake build` line wrapped in `if false; then ... fi` | **no** |
| import dropped from the history root and left as a comment | yes |

The README says the check "fails if the roots, ROOTS.json and reproduce.sh disagree", and that much holds. RESULTS
item 4 says it checks "`reproduce.sh` builds every root and runs every module's axiom report", and that does not hold
against a script that has been neutralised. A fix must require `set -eu`, refuse `exit` before the final line, refuse
`|| true` and `;` tails on `lake` lines, and refuse `lake` lines inside conditionals. The simpler alternative is to
regenerate the script from `ROOTS.json` (make_roots.py already does this) and compare bytes. The untracked-file case
should be stated as a limit.

**5. should-fix: the stale "build root" lines in Lean headers are not flagged where Lean readers look.**
Files: ConeMirror.lean lines 12-13, ConeStateSpace.lean 12-13, FoldCondition.lean 12-13 and ArrowRate.lean 12 say
"Outside the build root (not imported by `Obelisk.lean`)". They are now listed in `Obelisk.lean`. Trunk.lean line 11
says "Brought into the build root (imported by `Obelisk.lean`)", and Trunk is no longer imported there. About 75 module
headers mention the root. LEAN.md and CLAIM-MAP.md each carry a note that such rows "describe the layout of [their]
date". No note exists for the module headers, and the brief rightly forbade editing them. A fix must add one sentence
to the README "four roots" section and to each root file's comment: what a module header says about "the build root"
describes its date, and ROOTS.json governs.

**6. note: the instrument group and the approved-text group are drawn by different rules.**
The instrument group takes C-080's whole lean list, including other records' own modules (WholeSystem is C-052's and
RoundTheAxis is C-059's). The approved-text group takes only each of C-082 to C-085's own module and leaves the rest of
C-083's lean list in candidate. Both choices can be defended, but the difference should be stated in ROOTS.json. I
checked that the nine instrument modules equal C-080's `lean:` list exactly.

**7. note: the log does not name its commit.**
`reproduce-222.log` contains no commit or tree id (grep for `4743`: 0 hits), so "of commit 4743bf6a" rests on the
receipt. Corroboration: all 118 fixed `echo` lines of the committed `reproduce.sh` appear in the log in order, and
`git diff 4743bf6a 90ca4b61` touches nothing under `theory/proofs/lean` or `reproduce.sh`. A future run should print
`git rev-parse HEAD` and `git status --porcelain`.

**8. note: the axiom counts reproduce, with one detail.**
By my own parse of the log: 103 `axiom-report` headers (approved-text 6, instrument 9, candidate 54, history 34); 10,527
axiom lines in all, of which 10,365 fall inside reports (the owner's figure) and 162 are printed during the builds; the
only axioms named are `propext` (10,209), `Quot.sound` (8,864) and `Classical.choice` (8,160); 306 "does not depend on
any axioms"; `sorry`/`sorryAx` absent; no `error` lines; four "Build completed successfully" (9001, 8968, 9013, 8964
jobs); `✔ Built Obelisk`; sha256 matches `bf9ad7ad…c449`. The script itself does not fail on a non-standard axiom. Only
`axiom_summary.py` run afterwards catches one. This predates the change but is worth saying in REPRODUCTION.md.

**9. note: a check now ties a history module to the default build.**
`check_proofs.py` (`PRESERVED_ROOT_REPORTS`) fails unless Interior stays in the default root's import closure, because
the preserved `check/InteriorAxioms.lean` imports `Obelisk`. As a result, a later cleanup that frees the default build
of history modules would fail the check. RESULTS discloses this. The README should state it too.

**10. note: the fetch opt-in was removed.**
`OBELISK_FETCH_CACHE=1` used to run `lake exe cache get`, and the absent-package case used to let Lake fetch. Both are
gone. This is safer and matches CLAUDE.md, but it changes a behaviour recorded in `STATUS.md` line 162, which is now
stale. It belongs in "decided for you" or a dated note.

**11. note: the usage scan has limits.**
`audit/usage_body.lean` follows types and values of definitions, theorems and opaques transitively, which is sound for
term dependence. It cannot see notation, macros, tactics or attributes declared in a history module, and it does not
attribute auxiliary `_proof_`/`_simp_` names. "Uses no declaration" means term-level use. Textually, Trunk,
WholeSystem, RoundTheAxis and ReplyConservation name no history namespace and open none, which agrees with the scan. I
did not rerun the scan. Also, `records/runs/20261114-lean-roots/audit/*.lean` puts Lean outside `theory/proofs/lean/`
(as a scan, not a proof). That is harmless, but CLAUDE.md says Lean lives only there.

## Checks requested, holds or does not hold

1. **No mathematics changed: holds.** `git diff --stat 5b0c7141 90ca4b61` over `lean/Obelisk`, `lean/check`,
   `upstream`, `lakefile.toml`, `lake-manifest.json` and `lean-toolchain` is empty. The `ls-tree` digest of those paths is
   identical at both commits (`086f45ac…`), with 107 module files. Under `theory/proofs` the only Lean files changed or
   added are the four roots, and they contain only comments and imports (no `sorry`, `admit` or `axiom`). `lean/history/`
   gains only `ROOT-NOTES.md`. The preserved originals are untouched.
2. **Classification: holds for the partition; does not fully hold for the grounds** (findings 1, 2, 6). I read all 10
   approved-text, all 9 instrument and all 34 history entries against their evidence. I sampled candidate and
   not-settled entries: CandidateLawFacts, ConeField, DepartureMeasures, FixedCells, HiddenInformation, CastGeometry,
   RightAngleLaw, ConeFolds, ConeSwitch, TheWall, RectangleSplit, DriftDiffusion, AnyMedium, SurfaceLoop,
   RecordSharpenings, InteriorStore, ArrivalProfile, StaleFactspace, PersuasionCoupling, SignalNoise and LandingKernel
   (21). Of the seven "not settled", CandidateLawFacts, ConeField, DepartureMeasures, FixedCells and HiddenInformation
   are fairly not settled. For PersuasionCoupling and SignalNoise, MERGED §3 keeps named results, so "not settled" is
   right. Model and Coverage encode no containment of every expression, so W-029 is not reopened; the expression-unit
   issue sits in Geometry's `Placement` (finding 1b).
3. **Roots and tooling: holds for agreement, not for strength** (findings 3, 4). My script confirms that each root's
   imports equal its group and that each of the 107 modules is in exactly one root, with none missing and none extra.
   The opening comments say that listing means compiled and axiom-checked and adopts nothing, and the history root
   names the rulings. The 26 non-blank lines of old notes appear verbatim in ROOT-NOTES.md. Building the group with
   `lake build Obelisk.<M> …` and then running `lake env lean <Root>.lean` is an honest check of a root file of imports,
   and the deviation is stated in the README, REPRODUCTION.md and each root. All 104 `check/*.lean` files are run, the
   same count as before. 53 unit tests pass in my clone.
4. **Build evidence: holds** (finding 8), with the provenance gap of finding 7. The README states plainly that the
   default build compiles 76 modules, Interior among them. The root file says only "including modules of the other
   groups" (finding 1).
5. **Documents: mostly hold.** The LEAN.md reconciliation ("listing ... adopts nothing; it records that the approved text
   rests on their results") is honest about adoption, but "rests on their results" repeats the incompleteness of
   finding 1a. Fixing the root wording removes the tension with gap (3).
6. **Left for others.** C-008 (status open; lean `Obelisk/Consequences.lean`) is Will's W-012 ruling "revise": "E7a,
   E7c and E7d follow from the rulings and go into the approved Lean project in a separate file marked consequences."
   It rests on Consequences, which is now in history. Of its three parts, E7d is the result W-103 re-admits (finding
   2), E7c rests on the ended cylinder, and E7a on neither. So C-008 is not simply "resting on a history module". Tracker
   #224 should treat its parts separately.

## Not checked

I compiled no Lean and reran neither the usage scan nor `RuledOutBasesAudit` (the brief forbade it). I did not run
`make check`, `check_docs.py` or `check_all.py`. I did not test whether Lake would in fact fetch in the cases of
finding 3; that is reasoned from how Lake resolves dependencies. I did not read the 54 candidate modules beyond the 21
sampled, nor the audit JSON files. I did not read the tracker; tracker #222 is taken from the brief.
