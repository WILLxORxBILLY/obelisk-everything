# Review R1: the trunk (C-080), the reply that conserves (C-079), and the build-root move

**tracker #211**, review R1. Reviewer: starscream (independent; not the owner of any workstream reviewed).
Commit reviewed: `ca5393e06ebf18c0e08af91e2547bb8946033471` on `claude/head-b7231f99-20261113`,
read with `git show ca5393e0:<path>` and built from a `git archive` export of that commit (another
agent is editing the working copy). Date 2026-11-13. Agent-written; nothing here is Will's word, and
nothing in it adopts, approves or verifies a claim beyond what the builds below show.

## Verdict: pass with changes (11 findings: 7 changes, 4 notes)

The Lean is sound and says what its docstrings say. Both modules compile from the commit's sources.
Every axiom report covers every declaration the module adds (my own environment scan matches the
`#print axioms` lists name for name: 127 and 146). Only `propext`, `Classical.choice` and `Quot.sound`
appear, and the diff adds no `sorry`, `admit`, `axiom`, `native_decide` or `instance`. The other
Lean edits in the commit are docstring notes only, so no existing statement or hypothesis is
weakened. The rfl checks of the restated definitions hold against freshly built originals. T6 and
T7 are correct as stated, and I checked T7's run, its positivity for t ≥ 0 and the sign identity
by hand. The exact fractions in `closed_forms.py` reproduce. The root `lake build` passes, and
`check_proofs.py` and its 48 tests pass. The policy check still has teeth: six deliberately bad
edits each fail it.

The changes are about authority and wording. One has to be settled before `main` moves: the
build-root move goes against the checker's own written policy (259). The rest say more than the
Lean does. The claim that only the shared-out reply conserves holds inside one family of replies,
not "of all the ways" (260). The step from W-095 is written as if it followed from his sentence
(261). The family store law is called "your store" or "the theory's store", and in one heading
"the store Will chose" (262). "Multiplies near A on every lattice" is false on one and two bands
(263). Headers still say "outside the build root" (264), and some lines lack qualifiers (265).

## Findings, ranked by severity

**259 (change; settle before `main` moves). The build-root move is made without Will's word, against the checker's stated policy.**
Evidence at `ca5393e0`:
- `.github/scripts/check_proofs.py`, the comment above `OUT_OF_ROOT_MODULES`, says: "moving a module into or out of the root is Will's decision, not the checker's".
- The W-098 binding lists among the things that are "Not his word by this row": "a single core Lean module".
- The precedent is ledger `dec-20261110-conedynamics-build-root`: the head held back a single import into the root and asked him first.
- The commit nonetheless imports 28 modules into the root. The thirty-third notes (`theory/formalization/LEAN.md`, `theory/proofs/CLAIM-MAP.md`), the note in `Obelisk.lean`, the new comment in `check_proofs.py` and C-080 ("In the build root") all say "the move is the head's, on its brief".
- As a result `check_proofs.py` now carries two comments that contradict each other.

Fix, one of the following:
- (a) Put one plain question to Will before merging, with the head's pick first. Suggested wording: "My pick is yes. Should the proof file for the trunk, and the 27 earlier proof files it rests on, be compiled together with the main proof build, as the plan you condoned asked, instead of each being checked separately outside it?" Record his answer verbatim. Then replace "the move is the head's, on its brief" with a citation of that ledger row in five places: the `Obelisk.lean` note, the `check_proofs.py` comment, both thirty-third notes, and C-080's "In the build root" bullet. Amend the policy sentence to read "…is Will's decision (for tracker #211's move, ledger `<id>`)".
- (b) Revert the move:
  - Drop the 28 imports and the note from `Obelisk.lean`.
  - Return the 26 modules to `OUT_OF_ROOT_MODULES` and add `"Obelisk/ReplyConservation.lean", "Obelisk/Trunk.lean"` to it.
  - Restore "out-of-root" in the 26 `reproduce.sh` echo lines and use it for the two new steps.
  - Change "in the core build" (FORMAL-STATEMENT K5l, PANEL-BRIEF C-080 row), C-080's bullet, the Trunk.lean header sentence "Brought into the build root…" and the 28 claim-map notes to "outside the build root".

**260 (change). "Only shared out conserves" is proved inside one family of replies, and the plain-words lines claim more.**
- What the Lean proves (`conserves_sent_iff`, `shared_only`, `trunk_shared_only`): uniqueness among replies in which place x gets `K x k · w k` of band k's reply, that is, one weight per band with each place's part proportional to its link. It also needs conservation for share profiles that silence every band but one.
- Adversarial case, on the trunk's own lattice (n = 3, p = 1/2, an arbitrary sending, exact fractions): two replies outside that family both hear back exactly what is sent back (46/315 against 46/315), and neither is the shared-out weight. One is an echo, where place x hears `K x k · e x / arrive k` of band k's reply. The other is heard equally by every place that feeds the band.
- With every share equal, uniqueness fails on a general medium. Take two places and two cells with every link one half: the weights (3/2, 1/2) conserve every one-place sending. Round the axis, the place on each band's diagonal rescues it (`axis_conserves_iff`).
- Within the family, conservation is one linear condition per band on one unknown per band, so the uniqueness is a normalization. The record's "Known law" already says as much.

Exact fixes:
- C-079, "In plain words", first sentence → "Among replies in which each place's part of a band's reply is in proportion to how much of its own sending lands on that band, one weight per band, the only one that reaches the places without being multiplied or lost, for every sending and every share profile, is the one shared out in proportion to what each place feeds; replies of other forms are not compared."
- PANEL-BRIEF C-079 row, first sentence → "Of the ways a patch's reply could reach the places that fed it in proportion to how much of each place's sending lands on it, one weight per patch, only one hears back exactly what the cone reflects: sharing it out in proportion to what each place feeds. Replies of other forms (for instance one that returns to each place what it sent this time) are not compared."
- C-080 assumptions, "used because it is the only reply that conserves under the head's reading of W-095 (C-079)" → "used because, among replies with one weight per band and each place's part in proportion to its link, it is the only one that conserves under the head's reading of W-095 (C-079)".
- C-079 "Proof status and limits", add a bullet → "Within that family conservation is one linear condition per band on one unknown per band, so the uniqueness is a normalization. Outside it other replies conserve (an echo returning to each place in proportion to what it sent; a reply heard equally by every place that feeds the band) and are not compared. The uniqueness needs conservation for share profiles in which all bands but one send nothing back; with every share equal it fails on a general medium, and round the axis it holds through the place on each band's diagonal."
- The merge commit message should not repeat "only the shared-out reply conserves what the cone reflects (Will's W-095 conjecture)" unqualified.

**261 (change). The step from W-095 is written as following from his sentence.**
C-079, "Where it comes from": "what the cone does not reflect it absorbs, so what it reflects should come back to the places in full, neither multiplied nor lost". His sentence fixes what is absorbed. In the encoding that is met by every reply weight: each band's arrival splits into `ρ · arrival` sent back and `(1 − ρ) · arrival` kept, whatever `w` is. Where the reflected part goes is not in his words. Elsewhere (the header, the assumptions, Proof status, the Lean header, J5i) the reading is correctly labelled as the head's.
Fix: replace that sentence with → "This record asks which reply keeps the books under the head session's reading of his surface conjecture. His sentence, that what the cone does not reflect it absorbs, is met by every reply weight, since each band's arrival splits into what it sends back and what it keeps (`balance`); the reading adds that what is reflected comes back to the places in full, neither multiplied nor lost. That addition is the head's, not his."

**262 (change). The family store law is presented as Will's store, or the theory's.**
W-098 is his word for what a store responds to (arrivals per unit of surface). The bracket (`dens_lit*`, `dens_no_lit*`) is proved only for C-045's family store law with C-049's answer, and both are unapproved. The places that present it otherwise:
- C-079, "In plain words": "with the theory's store a lit resting state appears…".
- C-079, "Why it matters": "Item 4 brackets the theory's store".
- C-070's P4 note: "answers this record's open question for the theory's store…". That contradicts the note just above it, which says "what the theory's store does under a shared-out reply is not proved".
- PANEL-BRIEF C-079 row: "with your store, the cone lights…". Its limits cell also omits that the store law and the answer are not his.
- PANEL-BRIEF C-080 row: "with your store between…".
- RESULTS.md heading "**4. The store Will chose, under the shared-out reply**". This is contradicted by the same file's correction 5.
- The commit message's "Will's store lights".

Fixes:
- C-079 → "with C-045's family store law and C-049's answer (neither his choice) counting arrivals per unit of surface, a lit resting state appears…", and "Item 4 brackets the family store counting per unit of surface under the shared-out reply."
- C-070 note → "and it answers this record's open question in part: under the shared-out reply nothing lights at gain at most one for any store, and for C-045's family store law with C-049's answer (both unapproved) counting per unit of surface there is a bracket on every lattice (…); for other store laws that count per unit of surface it stays open".
- PANEL-BRIEF C-079 → "with a store that counts per unit of surface as you chose, under the family's store law and answer (not your choices), the cone lights…". Add to its limits cell: "The store's law and the answer law are not your choices."
- PANEL-BRIEF C-080 → "with the family's store law counting per unit of surface, between…".
- RESULTS.md heading → "**4. The family store counting per unit of surface (the counting is W-098; the store law and the answer are not his), under the shared-out reply**".
- The merge commit message should not repeat "Will's store".

**263 (change). "Multiplies a band's reply near A … on every lattice" is false on small lattices and at other splits.**
`surf_hearing_A` gives the factor at the band nearest A as `(1 − p) n + (2p − 1)/(2n)`.
- At an even split that is 1/2 on one band, so the reply is lost, not multiplied, and exactly 1 on two bands.
- At p = 3/4 on two bands both factors are 5/8 (`surf_const_two`), and at p = 1 the factor is `1/(2n)`.
- "Loses half at the rim" holds only at an even split. What holds at every split is that the rim is heard at less than one (`surf_hearing_rim_lt`).

Fixes:
- C-059's P4 note, "per unit of surface multiplies a band's reply near A and loses some of it at the rim on every lattice" → "per unit of surface hears the rim band's reply at less than one on every lattice and every split, and at an even split, from three bands on, multiplies the reply of the band nearest A (n/2 times on n bands)".
- PANEL-BRIEF C-079 row, "the reply per unit of surface multiplies a band's reply near A and loses half of it at the rim, and heard in full loses almost all of it, on every lattice" → "the reply per unit of surface loses part of the rim band's reply on every lattice (half of it at an even split) and, at an even split from three bands on, multiplies the reply of the band nearest A; heard in full loses almost all of it on every lattice".

**264 (change; its form depends on 259). Module headers and claim-map rulings still say "outside the build root".**
- `Obelisk/ReplyConservation.lean`, new in this commit, says at lines 10 and 11: "Outside the build root (not brought in by `Obelisk.lean`)". Its sha256 at `ca5393e0` equals the one RESULTS.md recorded before the move, so it was never updated.
- 24 of the 26 moved modules say the same in their headers: AnyMedium, ArrivalProfile, BalancedOrDriven, CastGeometry, CheckLoopSwitch, ConeLitState, ConeSwitch, ConeWithStores, CoupledMemory, DriftDiffusion, DriftDiffusionConvergence, Expressionspace, InteriorStore, MediumWalk, RecordSharpenings, ReplyCount, RightAngleLaw, RoundTheAxis, SurfaceBook, SurfaceLoop, WholeSystem, WholeSystemExistence, WholeSystemFlow and WholeSystemRuns.
- The 26 claim-map `ruling` fields still say "kept outside the build root by policy" in the present tense. Only the appended note corrects them.

Fix, if the move stands:
- Add to `ReplyConservation.lean` after its header paragraph → "*Note 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, workstream P4; docstring only, no statement or proof changed):* imported by `Obelisk.lean` since the trunk (C-080) uses it, so "Outside the build root" above is overtaken; being in the root adopts nothing."
- Add one sentence to both thirty-third notes → "The module headers that say a moved module is outside the build root are overtaken; the claim-map notes carry the current state." (Or put the same one-line note in each header.)
- Append "(until 2026-11-13; see the note)" to the 26 ruling fields.

If 259 ends in a revert, the ReplyConservation header becomes true again. Only Trunk.lean's "Brought into the build root…" then needs changing.

**265 (change). Missing qualifiers.**
- FORMAL-STATEMENT K5l, "on two bands or more the only level resting state is silence, so the loudest is lit everywhere and not level" → "…so for every gain at least 1 + 2√(2λ/κ) the loudest is lit everywhere and not level". Below the lower end the loudest resting state is silence, which is level (`trunk_below_endsSilent`, `trunk_silent_below`).
- C-080, "In plain words", Runs bullet, "which above the upper end is lit everywhere and not level" → "which above the upper end is lit everywhere and, on two bands or more, not level". On one band there is a single place.
- PANEL-BRIEF C-080 row, "one run from every start, keeping order" → "one run from every start in the box, keeping order".
- `IsFlow` (WholeSystemFlow.lean line 180) covers t ≥ 0 only. So "exactly one run for all time" in C-080 (In plain words and T4) and "one run for all time" in K5l → "for all later time", as C-063's claim-map note says. The Trunk.lean and TrunkAxioms docstrings can follow at the next rebuild.

**266 (note). T7: the hidden information comes from the medium's own resting pattern; "the count alone makes it" says more than two bands and one encoding.**
The medium rests at the trunk's count (1 : 6 : 3) (`ring_rests_at_count`), and that pattern, unfolded on amounts, is not a product (`ring_rest_hidden`). The run from (1, 2, 1) moves toward it, so shared information has to become positive. The theorem is right and the record names this cause ("rings further out hold more room"). But "Why it matters" concludes "the count alone makes it", and only one medium encoding on two bands was examined. Measured per unit of ring volume, the resting pattern would unfold to a product, and that measure was not tried. (Floats, not claimed anywhere: shared information along the run is 0.131 at t = 1 and 0.129 at t = 3, so it is not monotone in either direction.)
Suggested wording → "…is not by itself evidence against that medium: on two bands, under this encoding, the medium's own resting pattern at the trunk's count carries hidden information measured on amounts (`ring_rest_hidden`), and the run from a folded product moves toward it. Whether hidden information measured per unit of ring volume also rises is not examined."

**267 (note). The P4 run folder has logs only.**
`records/runs/20261113-trunk/` holds five logs and no `brief.md`, RESULTS or receipt, and none of the logs cites tracker #211. The house rule puts `tracker #N` in the run folder's `brief.md`. There is also no toolchain, commit or sha256 receipt for the trunk build; RESULTS.md has one for workstream R. Also, `build_trunk.log` and `axioms_trunk.log` ran `check/TrunkAxioms.lean` against an `ArrowRate` olean built before this commit's docstring note. That is harmless, and I reran it against fresh builds.
Fix: add `brief.md` (an agent-written summary of the P4 brief, tracker #211, owner, reviewer) and a short receipt: toolchain, `ca5393e0`, and the sha256 of `Trunk.lean` and `check/TrunkAxioms.lean`, pointing to C-080 for results.

**268 (note). RESULTS.md (workstream R), two wording points.**
- "let one place inside send one unit". The approved text puts a cell at "a point outside the cone" (W-018), and C-079's own picture says just "let one place send one unit". Use the latter.
- "Every statement of section 4 holds with κ · sc in place of κ (the scale only multiplies the uptake)" is a reading of the definitions, not a Lean theorem. Append "(by reading the definitions; not proved in Lean)". C-061's P4 note ("with the same store") rests on it for scales other than one.

**269 (note). C-079 and C-080 have no claims-list row.**
`theory/CLAIMS.jsonl` at `ca5393e0` has no row for either record, and the README note says rows exist for C-040 to C-078. `claims_register.py` reads `theory/conjectures/`, so a rebuild would emit them. When the claims files are next touched, add both as unapproved claims. I did not run the statement check.

## What I ran

- **Export.** `git archive ca5393e0` of `theory/` and `.github/` into my scratchpad, with the worktree's `.lake` cloned copy-on-write. Nothing was written in the worktree except this file, nothing was downloaded, and there was no `lake update` or `cache get`.
- **Root build.** `lake build` at the root: "Build completed successfully (8980 jobs)", exit 0. Every job replayed from trace-matched oleans.
- **The two modules, compiled fresh.** `lake env lean Obelisk/ReplyConservation.lean` and `lake env lean Obelisk/Trunk.lean` both exited 0 with no messages.
- **Touched out-of-root modules.** `lake build` of Obelisk.ArrowRate, FoldCondition, KeepsTime, LandingKernel, LitPatchRests, OutAndBack, TheWall, Trunk and ReplyConservation: 9003 jobs. The eight touched or dependent modules rebuilt from the commit's sources, with no errors.
- **Axiom reports.**
  - `check/ReplyConservationAxioms.lean`: 127 lines (83 on all three axioms, 10 on `propext` and `Quot.sound`, 34 on `propext`).
  - `check/TrunkAxioms.lean`, rerun after the fresh ArrowRate: 146 lines (112, 5, 29). All rfl examples elaborate.
  - No other axiom is named and there is no `sorryAx`. The output is identical to the run-folder logs.
- **Environment scan.** A Lean meta command listed every constant whose module is `Obelisk.ReplyConservation` or `Obelisk.Trunk`: 127 and 146. The sorted lists equal the `#print axioms` lists exactly.
- **Diff checks.** grep for `sorry`, `admit`, `axiom`, `native_decide` and `instance` in both modules found none. The diff of the seven other Lean files is docstring notes only.
- **Policy checker.**
  - `python3 .github/scripts/check_proofs.py` gives PASS.
  - `python3 -m unittest test_check_proofs`: 48 run and 47 pass in the export. The one failure, `test_lean_build_cache_is_ignored`, needs a git repository, so I ran its `git check-ignore --no-index theory/proofs/lean/.lake/Probe.lean` in the worktree: exit 0.
- **Adversarial edits against `check_proofs.py`.** On copies, six bad edits each FAIL with the right message:
  - a new module that is neither listed nor imported;
  - removing `import Obelisk.Trunk`;
  - removing `import Obelisk.Expressionspace`;
  - removing one `#print axioms` line from TrunkAxioms;
  - a `sorry` in Trunk.lean;
  - removing `lake build Obelisk.Trunk` from `reproduce.sh`.
- **Import closure.** Trunk's transitive Obelisk imports are 44 modules, and all 26 moved modules are among them. The root reaches 55 of 106 modules, and the 51 it does not reach equal `OUT_OF_ROOT_MODULES` exactly. `Obelisk.lean` has 55 direct imports, and `reproduce.sh` has 103 `lake env lean check/` lines, as the notes say. All 26 moved modules keep their reproduce steps, and `lake build Obelisk.ArrowRate` precedes `check/TrunkAxioms.lean`.
- **Exact fractions and floats.**
  - `closed_forms.py`: "all checks passed", matching its log.
  - `least_gain.py 1 2 4`: 3.828427, 3.445836 and 3.340895, matching the log. Note that 4 to 6 of the 34 bisection steps per lattice were undecided and counted as dark.
- **T7 by hand.**
  - (1, 6, 3) is at rest.
  - (1, 2, −3) and (−2, 3, −1) are eigenvectors with eigenvalues −8/3 and −5.
  - The run equals (1, 2, 1) at t = 0, and its ODE residual is below 2e−10 at t = 0, 0.1, 1 and 3.
  - Its coordinates stay positive for t ≥ 0. The bounds used are b ≥ 12/5 − 24/35 and c ≥ 6/5 − 3/7. For t < 0 they are not positive, and nothing is claimed there.
  - dShared at (1/2, 2, 1) is 0.270310, which equals (2/3) log(3/2).
  - The identity 1225(AC − B²) = −196(1 − s)(6 − s) − (s − r)(1792 − 96s − 16r) holds at random points.
- **Adversarial replies for 260.** `adv_reply.py`, exact fractions, n = 3, p = 1/2.
- **Ledger and approvals.** The quote cited for W-095 is a verbatim substring of `dec-20261111-d4e1903d-l1133` and of CURRENT-POSITION line 263. I read the W-098 binding and scope, and `dec-20261113-trunk-choices-gemini-text-condoned`, `-accept-objections` and `-prove-it-with-math`. Will's words in C-079, C-080, J5i, K5l, the PANEL-BRIEF rows and the C-059, C-061 and C-070 notes appear only verbatim or by ledger id. The session's own words that he accepted are labelled as the session's.
- **Held items and activation.** C-079, C-080 and the carried rows give no meaning to the 45° angle, the density line, "approached but never reached" or the room left around the cone. "A" appears only as a position ("the band nearest A"), and activation appears only in disclaimers. One wording point here is finding 268.

## What I did not check

- `reproduce.sh` end to end, `make check` and `check_all.py`. I did not rerun the axiom reports of the 26 moved modules (their sources are unchanged in this commit) or of the seven docstring-noted out-of-root modules (I only built them).
- `lit_shape.py`, `least_gain_n24.py` and `least_gain.py` beyond n = 1, 2 and 4.
- Whether `ringRate` matches the #203 falsifier's `t3d_ring.py` (not read).
- Will's quotes against the session transcripts, which are not in the repository. I checked them only against `decisions.jsonl` and `APPROVALS.jsonl`.
- The other workstreams in this commit: TC-041, the register builder and its pins (P3), the recheck sweeps (C2, P6), and the dated notes in C-044 to C-078 other than those in C-059, C-061 and C-070. The same goes for the docstring notes in ArrowRate, LandingKernel and the other five out-of-root modules, beyond confirming they are docstring-only.
- The claims statement check (`claims_register.py check --statements`).
- The Hermes comments folder (the lead's checkpoint).

## sha256 of the files reviewed, at `ca5393e0`

```
66e1aa37b7df9f746639545326c9ed887735511c08626374bbc033b649723f6b  theory/proofs/lean/Obelisk/ReplyConservation.lean
3dd099a02d3cc0a4b042e4192d3babb32e51b174c3c9d7c40e7193b228557899  theory/proofs/lean/check/ReplyConservationAxioms.lean
0d36aeddd8a036240741e9adaed5eb288e933c934b23112b90628c7f032db01a  theory/proofs/lean/Obelisk/Trunk.lean
a5c0b3f7652d847645c650499999be5f0c72df0b9fefbcdaa76e5a5067291fb0  theory/proofs/lean/check/TrunkAxioms.lean
5ea20c2c878e4192d1ffc018dab11999df62337a88279836b0b66a49342e7938  theory/proofs/lean/Obelisk.lean
150e7f41ac0a9478eda39fdf719e3e9ef9dfec1dc07551388a2ea0ea57e950a3  .github/scripts/check_proofs.py
ce791d028789b00fed4be9639bfea5bd6f2c6a8c29ed4cc6b122fd09f4245e01  .github/scripts/test_check_proofs.py
bade4172faf6fe8ad0b10191f04c90669e76a7d0bb13df9d1e1402e49ac0cf70  theory/proofs/claim-map.json
6c560f965975483b742fcad1a99669b15f00f14ad81003b07fc1c238da97123d  theory/proofs/reproduce.sh
64c16809335e41f6636451c080928ebed8897ff94849d17f659022d845a32f01  theory/proofs/CLAIM-MAP.md
c4eeed772fc35d964ba327c00f8c12f6f7d001bba12cece7ffa4d43f255eb5be  theory/formalization/LEAN.md
c0bd7b004eba1da9ace4b49fb3ca5e693e476f26936eaf876a8fa2b105b5c814  theory/conjectures/C-079-the-reply-that-conserves.md
8b8770b0ba1c6da2b2ddd38299e15452d0f3a53bcb6014f5860e3bf35bc13d26  theory/conjectures/C-080-the-trunk.md
be35a5dcc12560d328c2c37eed7b639c5fd59a8952e36d356e37fd97327b96b6  theory/conjectures/README.md
2e4b416a8353ac13b1d7e138297f0fabaec56e129910ba51c11de9823a679306  theory/conjectures/C-059-round-the-axis.md
d623d75bce52e9323eacbeae17d48da8b6b3088ff180fab66e7f72568f2653c7  theory/conjectures/C-061-stores-round-the-axis.md
a8476cfa77eb99516e932a288d30bc9b9cd276e3591cc001407e8b48a7db41b0  theory/conjectures/C-070-the-replys-count.md
05b745602fc1424f2310065346fb1667acf2498c2257816c147a730382caad6f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
995f9ecdb5eaead363ee26191199c21c07d44f3912161bacd71f164524063642  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
44061f8a6b69fa2fd0e953712753edb65b132645c9882c9b3181494a4d889e1d  records/runs/20261113-reply-conservation/RESULTS.md
9c23ff5de196894b6bdb33069f92877e100ee7e80eae3ec805c7a172d0eb8b1f  records/runs/20261113-reply-conservation/closed_forms.py
```

Toolchain used: the project's `lean-toolchain` (`leanprover/lean4:v4.34.0`) through `~/.elan/bin`, with the worktree's built packages cloned and nothing fetched.

REVIEW: pass with changes (11 findings)

## RECHECK, 2026-11-13 (tracker #211)

Agent-written 2026-11-13 by starscream for the head session `b7231f99`. Nothing here is Will's word.

**What was rechecked.** The working copy `.claude/worktrees/head-b7231f99`, uncommitted on top of `ca5393e0`, with the fixes made by workstream P5 and the head. Its fingerprint at 10:14Z is the sha256 of `git diff ca5393e0`: `59c76400f6df7c7aea38dfacf5f37406c379b6f945a7624bb88550cc5eafffe9`. Untracked files are not covered by that hash. They include this file, `brief.md` beside it and the register-sync files named in R2's recheck. The commit that lands these fixes should reproduce the fingerprint. If it does not, recheck only the difference.

### Verdict: still pass with changes. Finding 259 is not closed and still has to be settled before `main` moves.

The wording fixes are in, mostly in the words I gave. The Lean changes are comments only. Finding 259 was closed by reading Will's word as wider than the record shows. That reading also put a misquotation into the ledger (N1).

| Finding | Recheck |
|---|---|
| 259 | **Not closed.** See below. |
| 260 | Closed. The wording is applied as given in four places: C-079 "In plain words", the PANEL-BRIEF C-079 row, the C-080 assumptions, and C-079's new "Within one family of replies" bullet. Also qualified: the C-079 title and its index row ("among replies split by link"), the `ReplyConservation` docstrings, J5i and C-080's T1 and "Why it matters". The merge commit message is not written yet; the reminder stands. |
| 261 | Closed, verbatim. |
| 262 | Closed in the seven places named. The fix to one neighbouring sentence created a new overreach (N2). |
| 263 | Closed, verbatim (C-059's P4 note and the PANEL-BRIEF C-079 row). C-079's plain words and J5i ("n/2 times at the band nearest A and half at the rim (even split)") agree with `surf_hearing_A`. |
| 264 | Closed. `ReplyConservation`'s header is rewritten in place. None of the 26 moved headers says "outside" any more (checked by grep). Both thirty-third notes have the sentence. All 26 claim-map `ruling` fields carry "(until 2026-11-13; see the note)". One place my review missed is N3. |
| 265 | Closed. K5l, C-080's runs bullet and the PANEL-BRIEF "in the box" are fixed. "Later time" now appears in C-080 (plain words and T4), in K5l, and in the `Trunk.lean` and `TrunkAxioms` comments. |
| 266 | Closed, verbatim in C-080 "Why it matters". |
| 267 | **Partly closed.** `brief.md` exists (untracked) and cites tracker #211. It does not name the owner (alpha-trion, P4) or the reviewer (starscream, R1). It leaves the receipt (toolchain, commit, sha256 of `Trunk.lean` and `check/TrunkAxioms.lean`) to `records/runs/20261113-head-integration/`, which does not hold it yet because `reproduce.sh` is still running. Fix: add "Owner: alpha-trion (workstream P4). Reviewer: starscream (R1)." Also name the file in the head-integration folder that will hold the receipt once the run ends. |
| 268 | Closed. Both points are applied verbatim, with a dated note. |
| 269 | Closed. `theory/CLAIMS.jsonl` has C-079 and C-080 as unapproved conjecture rows. |

**259, not closed.** The fixer chose neither (a), asking Will, nor (b), reverting. The new text appears in nine places: the `Obelisk.lean` note, both `check_proofs.py` comments, both thirty-third notes, C-080's "In the build root" bullet, the `Trunk.lean` header, the W-098 binding and a dated note on ledger row 466. It says the move "rests on Will's condoning of the plan … whose step 2 said "Integrate it directly into the core build" (… the session's objections did not contest that step) and on his "Ok I accept your objections" …; it is not a theory choice". The binding's list "Not his word by this row" no longer includes "a single core Lean module". Three reasons it does not close:

- **It states the head's reading as his word.** In the head transcript, line 3221 (07:51:58Z), the session's objections end with "The rest I'll carry as your word, without Gemini's extra phrases:" followed by exactly four theory choices. The core build is not among them. He accepted that message. Step 2's third bullet was therefore neither objected to nor listed as something carried as his word, and silence about it is not his decision. When the head made the same kind of reading before (ledger `dec-20261110-conedynamics-build-root`), it labelled it "That reading is the head's". The new sentences carry no such label.
- **The W-098 binding now contradicts itself and four other records.** The binding still says "his word stands for the four choices the objections carried, and for nothing else in the block". It then says the move rests on the block's step 2. Four records keep the narrower reading:
  - the binding's own `topic`: "which carried exactly these four choices";
  - CL-224's new `tc_note`: "limits it to the four choices the session's objections carried";
  - FORMAL-STATEMENT J6″: "which carried exactly these three choices and arrivals that add";
  - C-080's preamble: "his recorded word is for four choices only".
- **"Not contested by the session's objections" is true only of the third bullet of step 2** (N1).

Fix, one of the following. I recommend (a), because the merge needs his word anyway.
- **(a) Ask him with the merge.** Add to the merge question the plain question in R1 259 (a), the head's pick first, and record his answer verbatim. Then cite that ledger row in the places above. Until he answers:
  - In the five places and the policy comment, use: "The move is the head's reading of the condoned plan's step 2 ("Integrate it directly into the core build"), which the session's objections neither contested nor listed among what it would carry as his word; it is put to Will with the merge question."
  - In the W-098 binding, put "a single core Lean module" back into "Not his word by this row". Replace its core-build sentence with: "The head reads the plan's step 2, "Integrate it directly into the core build", as condoned because the session did not object to it; that reading is the head's and is put to Will with the merge (tracker #211)."
- **(b) Revert**, as in R1 259 (b).

### New problems, ranked

**N1 (change; goes with 259). The dated note on ledger row 466 misstates the objections.** The note says: "the plan's step 2, "Compile a single, canonical core Lean module ... Integrate it directly into the core build", was not among the session's objections". The ellipsis drops "proving the headline results (threshold, lit states, non-level states, and the arrow) for the 3D object as one unified piece". That is exactly what objection 1 contested: "So I can't "compile a module proving the headline results for the 3D object"" (transcript line 3221). Step 2's first bullet ("Strip out the 39 conditional "if-then" Lean proofs …") is what objection 3 contested. Only the third bullet was not objected to. Fix: replace the note's text with → "[Dated note, 2026-11-13 (agent-written; tracker #211, review R1 finding 259): the third bullet of the plan's step 2, "Integrate it directly into the core build", was neither objected to by the session nor listed among the four choices it said it would carry as his word; the step's first two bullets were objected to (objections 3 and 1). The head reads the third bullet as condoned; that reading is the head's and is put to Will with the merge.]"

**N2 (change). The PANEL-BRIEF C-070 row now says more than is proved.** P5 changed "is not proved" to "what a store counting per unit of surface does under a shared-out reply is now proved in C-079 and C-080". What is proved is a bracket, and only for C-045's family store law with C-049's answer. The least gain and the shape are not proved, and other store laws are open. Fix → "for C-045's family store law with C-049's answer (neither your choice), counting per unit of surface, a bracket on the least gain that lights is now proved under the shared-out reply (C-079, C-080); for other store laws it is not proved".

**N3 (change, low; my review missed it). Both pages still define "proved" as "outside the core build".**
- FORMAL-STATEMENT line 11: "**Proved**: a Lean theorem under the assumptions stated beside it, in a module outside the core build."
- PANEL-BRIEF line 3: "\"Proved\" always means a Lean theorem under stated assumptions, in a module outside the core build".

Both now contradict their own K5l and C-080 rows ("in the core build"), and are false for every record whose module moved. Fix: append to each "(since 2026-11-13 some are in the build root; see the dated notes; being in the root adopts nothing)". Its form depends on 259, as 264's did.

**N4 (note, low). J5i: "With J6″'s store under the shared-out reply: lit for every gain …".** J6″ is his choice of counting per unit of surface, but the bracket needs the family store law. The limits cell corrects this. Suggested → "With the family store law counting per unit of surface (J6″) under the shared-out reply".

### What I ran

Everything below ran in the working copy, read-only. Nothing was built and nothing was downloaded.

- **Lean, comments only.**
  - 44 Lean files differ from `ca5393e0`. I stripped `--` and nested `/- -/` comments, kept string literals, and compared token streams: all 44 are identical.
  - The comparison has teeth. On a copy, an injected `sorry` changes the stream; extra words and a nested comment in a docstring do not.
  - No added line contains `sorry`, `admit`, `axiom` or `native_decide`.
  - No statement changed, so I did not compile. The changed docstrings of `shared_only` and `trunk_run_existsUnique` match their statements.
- **Policy and docs checks.** `python3 .github/scripts/check_proofs.py`: PASS. `check_docs.py`: PASS (1129 documents).
- **Unit tests.** `cd .github/scripts && python3 -m unittest test_claims_register test_check_all test_claim_succession test_reconciliation_bindings test_check_proofs`: 144 run, OK, 17 skipped. The tree's status and the `git diff ca5393e0` hash were the same before and after.
- **Transcript.** I read the head transcript (`~/.claude/projects/-Users-will-Developer-obelisk/b7231f99-….jsonl`) at lines 3194, 3221, 3237, 3241 and 3248, and ledger rows 466 to 470 and `dec-20261110-conedynamics-build-root`.
- **Stale phrases.** Grep of `theory/`, `records/runs/`, the ledger and `.github/` for the phrases R1 named: none left outside the new instances above.

### Not checked

- `reproduce.sh` (running; its receipt is not yet written), `make check` and `check_all.py`.
- The docstring notes in `InteriorDynamics`, `TwoPartState` and the other modules changed for other rechecks: comments only, but I did not read them for accuracy.
- The TC-036, TC-038 and interior-dynamics edits from other rechecks.
- The merge commit message, which is not written yet.

RECHECK: 6 open (259, N1, N2, N3, N4, 267); 259 and N1 before `main` moves.
