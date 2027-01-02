# Review: lattice of fixed places, laws of change, field readings (tracker #144, #145, #146)

Reviewer: starscream (independent; not the owner). Written 2026-11-11. Owner: Claude Code session
`e13cf057` (`DriftDiffusionConvergence.lean` by an alpha-trion subagent).

## Version reviewed

**Nothing is committed.** Branch `claude/session-e13cf057-20261111`, HEAD `ada0dae`; every file
below is untracked. My standing rule is to review a committed version only. The lead asked for the
review on the working tree, so this review is **provisional and pinned to these sha256 hashes**. It
carries over to a commit only if the committed files hash the same; any changed file needs a
recheck of that file.

```
c1f4b798b2451a6cd30e4af6a6feccf6c2b4cbd2152d5d70d616de8dcbaa2058  Obelisk/DriftDiffusion.lean
37a256207ce435f4efd54940ca9da47a9b1d1659bda31a9475e17b1540002b06  Obelisk/DriftDiffusionConvergence.lean
3c6f8a94f78ddbdef0d3ee60870509f24fdda0ddbd3d6d47e2c17f515804603b  Obelisk/PlaceLattice.lean
e769f46939d31666560b106ea6540250ed1e3af155b423322e825251034c2b34  Obelisk/LatticeDynamics.lean
035a307a5c1932de07487387fed4c785babd3f7fa3cf483365dd148f6695891f  Obelisk/FieldReadings.lean
5da983468717b0c28b1e59878a2a85760c6e4c3beb3c8fecaf8eb6c7ebfca810  check/RuledOutBasesAudit.lean
de1e46c2d3ffd2b2d0813f7eaad6bdd3491c7dacf3be0b621aae8cbbf48b281b  records/.../RESULTS.md (appeared during the review)
93cc5de0...  t1_grid.py   f65f577a...  t2_readings.py   2fa1a827...  t3_field.py
```

## Verdict: pass with changes (15 findings)

The Lean holds up. All five modules build, with no warnings from the new files. The axioms are the
standard three. There is no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe` or
`implemented_by`. The dependency audit is sound as far as it reaches: I removed its exemption and
fed it known angle-test declarations, and it flagged them. The three scratch tests reproduce
byte for byte and agree with the Lean. I found no false Lean statement. I recomputed the
arithmetic of `crossover` by hand and it is right.

The changes are about what the prose claims. Some header sentences say more than the theorems do,
or something different. Several results are true by construction and are not flagged. The
deliverables named in the brief (the axiom reports) do not exist. The geometry of the worked
example quietly uses the old cylinder wall as its outer boundary. None of this blocks the
mathematics. Findings 1 and 2 block a merge.

## Findings, by severity

**1. (Blocking for merge; process) Untracked work, and a moving target.** Everything is
untracked. `RESULTS.md` did not exist when I first listed the run folder and appeared partway
through the review. Fix: commit, then confirm that the committed hashes equal the ones above
(`git hash-object` or `shasum -a 256`). Recheck any file that differs. Name the commit when the
lead records this review.

**2. (Blocking for merge) The axiom reports cited everywhere do not exist.**
`DriftDiffusion.lean:8`, `PlaceLattice.lean:9`, `LatticeDynamics.lean:9` and `FieldReadings.lean:8`
say "axioms in `check/<M>Axioms.lean`". The brief (line 20) and `RESULTS.md` (Files table, line 73)
list them as deliverables. None of the five files is in `check/`. There is also no `reproduce.sh`
step and no claim-map entry; `grep` finds none of the module names in `reproduce.sh`. `RESULTS.md:57`
says the `make check` and `check_proofs.py` results are "under 'Checks' below", but there is no
such section. Fix: write the five reports from an environment scan that covers every declaration
(as `tests/env_scan.lean` already makes possible; it omits `DriftDiffusionConvergence` and should
not). Add the `lake build` and `lake env lean check/...` steps. Or remove the claims. Note:
`check_proofs.py` passes on the working tree (output below), but it does not see these modules.

**3. (Medium) `FieldReadings.lean:35-41`: "needs places in more than one direction" is too weak and
misleading.** `mirror_reads_same` assumes `p.1 ∈ sliceLine`, and `sliceLine = ℝ ∙ dirVec globalDir`
is a whole line through the axis. It therefore covers places in the direction of the slice and in
the opposite direction. A lattice with places at directions θ and θ + π is "in more than one
direction" and is still blind to the mirror image. The header also says "one upright half-plane",
which is less than the theorem proves. The run's own `t3` test A shows that one slice of 10
places does recover up to 8 weights when the positions are known. So the blind spot is about
positions (mirror pairs), not about weights. Fix: say "places not all in one upright plane through
the axis". Say it is necessary, with sufficiency open (numerical evidence only). Say it concerns
insides whose positions are unknown.

**4. (Medium) `FieldReadings.lean:39-40`, `mirror_ne`: "the mirror image is a different inside" is
proved only label by label.** The theorem says `(mirrorInnards I).q i ≠ I.q i`. Counterexample to
the plain words: two facts at `q` and at its mirror, with equal weights. The mirror image is the
same weighted set of points with the labels swapped. It reads the same everywhere and is not a
different inside in any observable sense. (Label identity is also the thing W-090 withdrew for
cells; it should not carry weight here either.) Fix: state it as "differs label by label". Better:
prove that some place off the plane reads differently for a non-symmetric inside. `t3` B shows this
numerically.

**5. (Medium) Will's sentence under reading (a) is close to circular, and the module text does not
say so.** `DriftDiffusion.lean:50-53` says "In that sense Will's sentence holds under reading (a), at
the settled state". The docstring of `drift_settled_log_gradient` (l. 351) is titled "**Will's
sentence under reading (a).**" `LatticeDynamics.lean:125` does the same. Reading (a) is *defined*
as "the field sets where expression collects". Its rate `exp(β(Φj−Φi)/2)` was built to balance
against `exp(βΦ)`. That the field fixes the settled log-gradient is the construction. The content
is (i) uniqueness, so that every settled state has this gradient, and (ii) convergence from any
start. `RESULTS.md` finding 2 does label it "the agent's reading of his sentence", which is good.
The Lean headers and docstrings do not. Two further points of precision: what the field fixes is
the gradient of the *logarithm* of the amount, up to the free scale β; and at the settled state no
net passing takes place, so "diffusion gradient" there means the balanced amount gradient. Fix: in
both headers and both docstrings, write "the agent's reading of Will's sentence". Add one line on
what is by construction and what is content.

**6. (Medium) `LatticeDynamics.lean:47-52`, the crossover at 5/3 is a fact about units, not
about the cone.** My hand check: at `plS` (height 1/2, separation 1/2), departure is 0 and the
fall-off is `1/(1+1/4) = 4/5`, so the sum is `4w/5`. At `plE` (separation 1), departure is 1/2 and
the fall-off is `1/(1+1) = 1/2`, so the sum is `1/2 + w/2`. Then `plE < plS` iff `w > 5/3`. That is
correct, and it matches `t2` at w = 2 (fields 1.6 and 1.5; with strength +4, 0.2512 at the surface
against 0.1684 at the edge). But the two fields are added with no common unit. Scale the shape
field by λ and the threshold becomes 5λ/3. Flip the sign of β and the conclusion reverses. "What
sits inside the cone decides which end of the row expression collects at" is true for this sum
with this scale. The number 5/3 has no meaning of its own. `RESULTS.md` finding 5 does call it a
consequence of two candidate choices. Fix: add the scale dependence in one sentence to the header
and to `RESULTS.md`, and report `crossover`/`row_settles_*` as an arithmetic witness.

**7. (Medium; rulings) The old cylinder wall comes back as the worked example's boundary and
vocabulary.** `sliceGrid` restricts places to `i ≤ N`, that is, separation at most 1
(`PlaceLattice.lean:194-196`). `OnEdge` (l. 113-114) calls separation exactly 1 "the outer edge".
`LatticeDynamics` names `plE` "the edge place" and has `row_settles_at_edge`. Separation 1 is
exactly the cylinder wall (W-092: "No cylinder. No need for it"), and it is the region of the
right-angle statement, which is a statement and not a ruling (`obeysLaw_iff`). The structure itself
keeps `ObeysLaw` a predicate, which is correct. But the one worked grid, and its names, take that
wall as the edge of the space, and `sliceGrid_obeysLaw` then holds only because the grid was cut
there. Fix: say in the `sliceGrid` docstring that its extent is a choice that coincides with the
right-angle region and the old cylinder wall. Rename `OnEdge`/"edge place" to "at separation 1".
Optionally, let the extent be a parameter `M ≥ N`.

**8. (Low-medium) `PlaceLattice.lean:37-41`: the header claims more than the grid theorems prove,
and the `t1` comparison is uneven.** "Every place where a row or column meets the surface or the
outer edge is a grid place" is not what `sliceGrid_onSurface_iff`/`sliceGrid_onEdge_iff` say. They
say which grid places lie on the surface or the edge. The claim is true (row j meets the surface at
i = N − j), but it is not proved, and it holds by the choice of a 45° cone with equal spacing.
`t1_grid.py` compares a 2-D (separation, height) grid with a 3-D Cartesian grid. The 2-D Cartesian
grid in the plane y = 0 *is* the slice grid. The fair 3-D comparison, rings around the axis, was not
made, and it has uneven spacing around the axis. Fix: reword `RESULTS.md` finding 4 and the header
to "a grid in (separation, height) is aligned with the 45° side by construction; a 3-D Cartesian
grid is not; a 3-D cone-aligned grid is not built". Note that finding 3 shows that this slice alone
cannot tell an inside from its mirror image.

**9. (Low) `PlaceLattice.lean:60-62`, the correction to the seal agenda is right but unproved.**
AGENDA item 11 says "closed under a slide with 0 < r ≤ 1 therefore has every departure 0". At r = 1,
`slideStep` uses factor 0, which lands on the surface at the same height and direction, and a
surface place maps to itself. So `{P, slide P}` is a closed finite set with `P` off the surface. The
header is correct, and the agenda's argument (the points m(1−r)ⁿ are all different) fails at r = 1.
But "this fails" is stated as established, and there is no Lean witness. Fix: add a short witness
lemma, or write "checked by hand, not in Lean". `RESULTS.md` finding 8 says "The true statement,
proved, is for 0 < r < 1", which is accurate.

**10. (Low) Misleading names.** `energy` (`DriftDiffusion.lean:532`) is `∑ u²/π`, a weighted
spread. The ledger records Will's statement that coordinates "fundamentally represent ...
gradients of energy" (`dec-20261110-coordinates-represent-gradients-of-energy`), so a reader can
take `energy_flowStep_le` as being about his energy. Rename it to `spread` or `weightedSq`.
`collectRate` presumes its outcome. `driftRate` is one of many rates with the same settled state:
any `g` with `g(x)/g(−x) = e^{βx}` gives it. That makes the settled result stronger than the module
says, and is worth one sentence.

**11. (Low) The true-by-construction lists are incomplete.** `DriftDiffusion.lean:70` lists only
`Balanced.settled` and `inPlace_local`. `PlaceLattice`, `LatticeDynamics` and `FieldReadings` have
no list, apart from scattered "True by construction" docstrings. `RESULTS.md` has a fuller list but
misses several (see the last section). Fix: copy the list from the last section of this review
into each header.

**12. (Low; quotes) W-093 is paraphrased under "What is Will's".** At `PlaceLattice.lean:14-15`,
"one fixed spot, the same as a pixel or voxel, the canvas is all of them (W-093)" is the session's
wording. Will typed "1st" (APPROVALS W-093). Fix: write "(W-093: Will chose the first of the
session's two readings, '1st')". `DriftDiffusion.lean:19` puts an agent sentence ("How expression
at a place changes ... is open") under "What is Will's"; move it. I checked every other quoted
string against `research/history/decisions.jsonl` and `theory/APPROVALS.jsonl`, and each one is
there verbatim. "pixels ... and clusters" has a line break in the original, and "moments of
distribution ... diffusion" is an elision marked with "...".

**13. (Low) The audit's limits are not stated.** The method follows every Obelisk constant through
types and values, transitively. An allowed node exempts only itself, not what it depends on. So it
does catch real dependence. My adversarial runs: with the exemption removed, it flags
`slide_closed_on_surface` (22 nodes in `SlideLaw`, `MoveKinds`, `InsideInfluence`,
`DepartureMeasures`); `ConeField.outside_sees_exactly_resultant` has 19 nodes that are not allowed,
including `Interior.pair` and `ContentLink.resultant`. **`isAux` is sound.** Auxiliary names are
still descended into. The four it admits are `Interior.pair._proof_1 : (1 + 1).AtLeastTwo`, the
same proposition under `ConeField.triDir._proof_1`, and `SlideLaw.slideStep._proof_1` and
`MoveKinds.mvSlide._proof_1`, which are trivial interval facts reached only through the exempt
theorem. `qAxis_strict` reaches only `cone`, `Point`, `Plane`, `qAxis` and the `AtLeastTwo` proof.
`toPoint_axisDist` reaches only `Place` and its fields, `toPoint`, `dirVec`, `norm_dirVec` and the
same proof. Neither touches a ruled-out basis. **No audited declaration depends on the exempt
theorem.** I checked every one. The exemption is justified, since the theorem states a fact
*about* the old map. Stated limits are missing, though: (i) the audit is syntactic, so a ruled-out
idea re-encoded from scratch in a new module passes; (ii) for inductive types only the type's own
signature is followed, not the field types of its constructors, which is low risk here because
the only such allowed type is `FixedCells`; (iii) a prefix entry in `allowedConstants` also
admits any future `X.*` declaration as a node, though its dependencies are still checked. Fix: put
three lines in the file header.

**14. (Low) The convergence results are standard, and "strict inequality is needed" is
overstated.** `settled_unique`, `energy_flowStep_le` and `flowRun_tendsto` are the standard facts
for a finite reversible (detailed-balance) chain, formalised here. They are real proofs, not
discoveries, and should be reported as such. `DriftDiffusionConvergence.lean:22-23`: what is
needed is that each place keeps a positive own weight. With a self-link `k i i > 0`, equality in
`hsmall` still gives `stepWeight i i = τ k i i > 0`. Fix: write "the strict bound is used; equality
can fail, e.g. two places swapping".

**15. (Low; standing check D2) `t2` follows from the equations, so it checks code rather than a
premise.** The expected outcome was written down beforehand (AGENDA item 6: "(a) settles with the
logarithm of the amount following the potential; (b) settles even"), which is good. But the
`RESULTS.md` table calls `t2` the test of the premise "the three readings settle differently". It
simulates the same update equation and compares it with its own closed form. Fix: call it a
consistency check of the simulation against the Lean statement.

## Mechanical checks (run by me, from `theory/proofs/lean`)

`lake build Obelisk.FieldReadings`: `Build completed successfully (8968 jobs).`, exit 0. The 164
log lines contain only replayed deprecation warnings from older modules (e.g. `Obelisk/Cells.lean:675`).
No line names any of the five new files.

Grep of the five modules and the audit for `sorry|admit|axiom|native_decide|unsafe|implemented_by`:
the only matches are the four header lines "axioms in `check/<M>Axioms.lean`" (see finding 2).

Axioms (scratch file in the session scratchpad, outside the repo, `lake env lean`), verbatim:

```
'Obelisk.DriftDiffusion.flowRun_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.settled_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.drift_settled_log_gradient' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.drift_ease_settled_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.energy_flowStep_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LinkedPlaces.sliceGrid_connected' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LinkedPlaces.no_finite_lattice_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LinkedPlaces.slide_closed_on_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LatticeDynamics.crossover' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LatticeDynamics.row_settles_at_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LatticeDynamics.collect_run_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LatticeDynamics.pass_run_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.FieldReadings.exists_hidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.FieldReadings.mirror_reads_same' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.FieldReadings.slice_same_collectRate' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.FieldReadings.hidden_has_both_signs' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.LatticeDynamics.row_settles_at_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.inPlaceRun_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`lake env lean check/RuledOutBasesAudit.lean`, exit 0, verbatim:

```
Obelisk.DriftDiffusion: 124 declarations audited, resting on 0 earlier Obelisk declarations, all allowed
Obelisk.DriftDiffusionConvergence: 50 declarations audited, resting on 0 earlier Obelisk declarations, all allowed
Obelisk.PlaceLattice: 84 declarations audited, resting on 43 earlier Obelisk declarations, all allowed
Obelisk.LatticeDynamics: 52 declarations audited, resting on 45 earlier Obelisk declarations, all allowed
Obelisk.FieldReadings: 17 declarations audited, resting on 30 earlier Obelisk declarations, all allowed
exempt (skipped, reasons in the file): [Obelisk.LinkedPlaces.slide_closed_on_surface]
```

Adversarial copy of the audit (scratchpad only; exemption removed; extra probes): it flags only
`slide_closed_on_surface` (22 nodes). Modules reached: `FixedCells, MoveKinds, ConeField,
RightAngleLaw, Geometry, InsideInfluence, Interior, SlideLaw, DepartureMeasures, TwoPartState`. The
last four are reached only through the exempt theorem. Nothing prints "DEPENDS ON EXEMPT".

Python (`python3 -I`, each of t1, t2, t3): exit 0, and the output is byte-identical to the stored
`.out` files. In `t2` the (a) rows equal `exp(strength·field)/sum` to 4 decimals for every field and
both signs. At w = 2 the summed field is 1.6 at the surface and 1.5 at the edge, matching
`summedField_S = 4w/5` and `summedField_E = 1/2 + w/2`. With strength +4 the surface place holds the
most (0.2512 against 0.1684), as `row_settles_at_surface` says. In `t2` the step bound holds
(τ · out-rate ≤ 0.05 · 2 · e^{0.25} ≈ 0.13 < 1).

`python3 .github/scripts/check_proofs.py`: exit 0, "PASS: preserved Lean sources, claim map,
imports, and proof placeholders". It does not see the untracked modules.

Edge cases I checked by reading the statements. Empty `ι`: every convergence or tendsto statement
takes a place `i`, so the type is non-empty; `settled_iff_smul` asks for `[Nonempty ι]`. `N = 0`:
`SliceIx 0` is empty, so `sliceGrid 0` is the empty lattice and its theorems are vacuously true,
which is harmless. `β = 0`: `driftRate_zero`; `drift_ease_settled_zero` correctly requires `β ≠ 0`.
`τ = 0`: excluded where it matters (`flowStep_eq_self_iff`, `inPlaceStep_eq_self_iff`). Links that
are not symmetric are allowed in the general part through `Balanced`, and the lattice forces
symmetry. A lattice with no links is not `Connected` unless it has one place, so the lattice
corollaries do not apply to it, and `no_links_settled` covers it. `hpos` in the log-gradient
results is not vacuous: every settled state with a positive total is positive. The strict
`hsmall` in the lattice corollaries can always be met by taking τ small.

## Real findings vs true by construction (for reporting to Will)

**Real, proved content (standard mathematics, newly formalised here; none of it a discovery):**
- `settled_unique`, `settled_iff_smul`, `settled_eq_share`: on a connected set the settled state is
  unique up to its total.
- `flowRun_tendsto`, and through it `collect_run_tendsto` and `pass_run_tendsto`: every run
  converges, at a geometric rate whose constant is not computed.
- `energy_flowStep_le`, `energy_sub_flowStep`: the weighted spread never increases.
- `drift_ease_settled_zero`: (a) and (b) share no settled state except zero when the field varies
  and β ≠ 0. This is a corollary of the two uniqueness results.
- `no_finite_lattice_closed`, `slide_closed_on_surface`: elementary, and they correct the agenda at r = 1.
- `exists_hidden`, `hidden_has_both_signs`, `reading_pos`: counting plus sign. With signed weights,
  finitely many places always have a blind spot. (Whether weights may be negative is open; AGENDA 5(d).)
- `mirror_reads_same`, `slice_cannot_tell_mirror`, `slice_same_collectRate`: a symmetry fact.
  Places all in one upright plane through the axis cannot tell mirror images apart (see findings 3 and 4).

**True by construction or bookkeeping (do not report as findings):**
- `total_flowStep`, `total_flowRun`, `sum_netFlow`: conservation is built into the form of `netFlow`.
- `Balanced.settled`, `driftRate_balanced`, `drift_settled`, `collect_profile_settled`: the rate was
  built to balance against `exp(βΦ)`.
- The *shape* of the settled state in `drift_settled_log_gradient`, `drift_settled_lt/gt`,
  `drift_field_from_settled`, `collect_log_gradient`, `sliceGrid_settled_share`, and the limit shape
  in the convergence corollaries. Only "every settled state" and "every run" are content.
- `easeRate_balanced`, `ease_even_settled`; the evenness in `ease_settled_even`/`pass_settled_even`
  (symmetric ease balances against 1).
- `inPlaceStep_eq_self_iff`, `inPlaceRun_sub`, `inPlace_local`, `inPlace_total`,
  `inPlace_total_kept_iff`, `inPlaceRun_tendsto`: the one-line recurrence of reading (c).
- `toFixedCells`, `ofFixedCells*`, `no_links_settled`, `connected_iff` (`Iff.rfl`).
- `obeysLaw_iff`, `departure_le_height_of_obeysLaw`: restatements of `RightAngleLaw.place_law_iff`
  and `departure_le_height_of_law`. `sliceGrid_obeysLaw`: the grid was cut at separation 1.
- `sliceGrid_onSurface_iff`, `sliceGrid_onEdge_iff`: the grid's spacing was chosen to match the
  45° side.
- `shape_surface_even`, `shape_surface_most/least`: departure is zero on the surface by definition;
  the rest is reading (a).
- `shape_and_axisFact_oppose`, `crossover`, `row_settles_at_surface/edge`: arithmetic on chosen
  witness points; the threshold 5/3 depends on the arbitrary relative scale of the two fields.

**Rulings and holds, checked.** No new module imports the angle test from A, a drawn region or
tent, a moving cell or the cylinder *as a rule*. The audit and my adversarial copy agree on this.
The one old step map is used only by the exempt theorem. The cylinder's region comes back as the
worked grid's extent and vocabulary (finding 7). L3, V, the residual space, the density line and H1
are not named or given a meaning anywhere. `shape_surface_*` and `row_settles_*` compare settled
amounts at surface places with amounts elsewhere. That is close to L3's ground ("some reading of
the relative positioning of charged expressionspace vs the cone surface"). The modules define no
reading or measure and say so (`LatticeDynamics.lean:28-31`; `RESULTS.md` finding 5), which keeps
them on the right side of the line. A report to Will must not present them as an answer about L3.
β, rates and amounts are explicitly not activation. The right-angle statement is a predicate
(`ObeysLaw`), never a field of the structure.

## What I did not check

- That the proofs are idiomatic or minimal. Lean accepting them was the test.
- `make check` / package tests (no package code changed).
- The full declaration coverage of axiom reports, which do not exist yet (finding 2).
- `t3` sections A and C beyond rerunning them. I did not re-derive the Jacobian or test the rank
  claims with other seeds.
- Whether `convergence-RESULTS.md`'s build-log hash matches a retained log. Its source hash
  matches the file reviewed.
- The tracker. I do not write it.

STATUS #144/#145/#146 review: pass with changes, 15 findings
REVIEW: pass with changes (15 findings)

## Recheck of findings 1 to 15, 2026-11-13 (starscream; tracker #211, tracker #144, #145, #146)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; I wrote none of the fixes. Reviewed at commit `7c7d7fef` (equal to `main`). tracker #211. RESULTS.md line 82 says the fixes were "Not rechecked by the reviewer". I read the five modules' headers and the docstrings the findings name, the audit file and RESULTS.md. No Lean compiled.

**Verdict: all fifteen closed; nothing open.**
- **1: closed.** The files are committed (`e9daa0ef`).
- **2: closed.** All five `check/<M>Axioms.lean` files exist. Each module has its build and report steps in `reproduce.sh` and its entries in `claim-map.json`. The committed `records/runs/20261113-head-integration/reproduce.log` runs all five reports, with only the standard axioms.
- **3: closed.** `FieldReadings` lines 35 to 46: "not all lie in one upright plane through the axis", "This is necessary; whether it is enough is open", and "The blind spot concerns positions".
- **4: closed.** `mirror_ne` is described as "a difference label by label only" (header and docstring, line 171), and the header says that no theorem shows a non-symmetric inside reads differently.
- **5: closed.** "The agent's reading of Will's sentence" appears in both headers and both docstrings (`DriftDiffusion` lines 54 and 367, `LatticeDynamics` line 136), with what is by construction and what is content.
- **6: closed.** `LatticeDynamics` lines 47 to 53 and the `crossover` docstring, and RESULTS finding 5: an arithmetic witness, scale λ moves it to 5λ/3, and a negative strength reverses it.
- **7: closed.** `AtSepOne` replaces `OnEdge`, and `row_settles_at_outer` replaces `row_settles_at_edge`. The grid's extent is stated as a choice that coincides with the old cylinder wall (`PlaceLattice` lines 45 to 47 and 296). No old name remains in `Obelisk/`, `check/` or `claim-map.json`.
- **8: closed.** `PlaceLattice` lines 39 to 43 and RESULTS finding 4: "aligned with the 45° side by construction", and a cone-aligned grid round the axis "is not built here".
- **9: closed.** `PlaceLattice` line 70: "checked by hand, not in Lean".
- **10: closed.** `weightedSq` replaces `energy`, marked "not an energy in any sense of Will's". `DriftDiffusion` line 60 adds the note that any g with g(x)/g(−x) = exp(βx) balances against the same profile.
- **11: closed.** A "True by construction (not findings)" list is in the headers of `DriftDiffusion`, `PlaceLattice`, `LatticeDynamics` and `FieldReadings`.
- **12: closed.** `PlaceLattice` line 14 says W-093 is "1st", with the session's wording marked as the session's. `DriftDiffusion`'s agent sentence is moved under "What is the agent's" (line 27).
- **13: closed.** `check/RuledOutBasesAudit.lean` lines 17 to 20 state the three limits.
- **14: closed.** `DriftDiffusionConvergence` lines 22 to 26 say what the strict bound does and why equality can fail, and call these the standard facts formalised. RESULTS finding 3 says the same.
- **15: closed.** RESULTS line 37 calls `t2` "A consistency check of the simulation against the closed forms".

**Not a finding.** `DriftDiffusion` line 14 heads "What is Will's (statements, not rulings…)" over a bullet that says "(W-090, a ruling)". The bullet labels itself, so nothing is misread; it predates this recheck.

**Bookkeeping, not a finding.** RESULTS.md line 82's "Not rechecked by the reviewer" is stale with this recheck.

**What I did not check.** No Lean compiled. Proof bodies. The three scratch tests were not rerun (unchanged since my review reran them).

```
935ef0ca03d8d35b1e7125be239af9ac619dbaf17eb27e2ddbd00d899decd6a6  records/runs/20261111-lattice-and-law/RESULTS.md
d8a4f1ca39e12bc877acce9487d605a521a73a9488029ce5c1a1da4f5f49d729  theory/proofs/lean/Obelisk/DriftDiffusion.lean
49d4e99cd0a9dc49c60507a7f01dcaec3cde8155a62086274186fa2f2b58c40b  theory/proofs/lean/Obelisk/DriftDiffusionConvergence.lean
1e1e5a5d2051e652c34a43c36a9e1a925fd38b41624282728bb029d4a34181c6  theory/proofs/lean/Obelisk/PlaceLattice.lean
445703b7a363e59583f2b1b8c14226e2176d0dbd186846882c3607683ad439e9  theory/proofs/lean/Obelisk/LatticeDynamics.lean
947c2d1518c6c5efaaca56cf846bf789eb98723e463ab1d4872eaf744c63a331  theory/proofs/lean/Obelisk/FieldReadings.lean
40cbccfd646a7b8d10c0ad7a48770b729108fd2d00949e9b823eb6685ba89713  theory/proofs/lean/check/RuledOutBasesAudit.lean
```

RECHECK: 0 open
