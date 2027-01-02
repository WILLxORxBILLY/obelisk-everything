# Review: the surface as an open conjecture, conjecture records C-040 to C-047, five Lean modules (tracker #160, tracker #158)

Reviewer: starscream (independent; not the owner). Agent-written 2026-11-11 for the Claude Code session `e13cf057`. I edited nothing except this file.

**Version reviewed:** branch `claude/session-e13cf057-20261111`, commit `49b1d6c89e136192e76f98fa7de191d8e3b02520` (on top of `597c773d`). Diffs are against the base `2ebf0a84`. The working tree was clean apart from the untracked `records/runs/20261108-link-disposition-checks/viewer-dist/`, which is outside scope. Hashes are at the end.

## Verdict: pass with changes (18 findings, none blocking)

- **The theory change passes.** TC-039 inserts exactly his sentence plus the closing sentence and the tag, and changes no other line of `theory/CURRENT-POSITION.md`. W-095 is honest about what he typed.
- **The Lean passes.**
  - All five modules build with no warnings of their own. No `sorry`, `admit` or `axiom` was added, and no existing Lean file changed.
  - Every axiom report names only `propext`, `Classical.choice` and `Quot.sound`, or fewer.
  - Every theorem name cited in C-040 to C-047 exists in the modules listed.
- **The records need changes before a panel sees them.** Four must-fix items, each with an exact correction below. None of them is a defect in the Lean.
  - Two plain-language claims are false against the encodings. One is that the balanced laws "relax without oscillating"; I give a counterexample. The other is that the wave walk and the field-biased diffusion are "two ends of one law".
  - One record drops the hypotheses its threshold theorems depend on.
  - One headline identifies two different splits without the change of variables that would connect them.

## Item 1: TC-039, the inserted lines and W-095

- `git diff 2ebf0a84 49b1d6c8 -- theory/CURRENT-POSITION.md` gives one hunk, `@@ -258,6 +258,10 @@`. Four lines are inserted (the heading, a blank line, the text line and a blank line), and nothing is removed. A script check found the quoted sentence in `CURRENT-POSITION.md` byte-identical to `quotes[0]` of ledger row `dec-20261111-d4e1903d-l1133`. "Every line from the old line 261 on moves down by four" is correct.
- **W-095.** I read transcript line 4173 of session `e13cf057` (message `e17a5088-…`, 23:46:13.992Z, origin `human`). It begins "yes add it, and fucking explore and add the substantive math and physics behind it. …".
  - The verbatim field "yes add it" is accurate. The row says the rest of the message is not reproduced.
  - The four quotes in ledger row `dec-20261111-surface-conjecture-yes-add-it` are each contiguous substrings of that message.
  - The preceding assistant message (23:41:42Z) showed him exactly the heading and text line now in the file, except the `[W-095]` tag. That message also told him the subsection would be bound to his yes, so adding the tag is bookkeeping he was told about.
- The binding is `claims-bindings.json` `"The surface — open conjecture": "W-095"`. The `changes/README.md` row is correct.
- See finding 12 for one quotation in TC-039 that has no ledger row.

## Item 3: Lean (rebuilt by me)

`export PATH="$HOME/.elan/bin:$PATH"`, run from `theory/proofs/lean/`. No cache download.

| Module | `lake build Obelisk.<M>` | Axiom report | Axiom sets printed | Coverage against an environment scan |
|---|---|---|---|---|
| CastGeometry | success (warnings only in `Cells.lean`, pre-existing) | exit 0 | 42 × {propext, choice, Quot.sound}, 1 × {propext} | 43 of 43 |
| MediumWalk | success | exit 0 | 68 × all three, 11 × {propext, Quot.sound}, 1 × {propext}, 1 with none | 81 of 84 (finding 15) |
| SurfaceLoop | success | exit 0 | 80 × all three, 42 × {propext}, 1 with none | 123 of 123 |
| InteriorStore | success | exit 0 | 54 × all three, 18 × {propext} | 72 of 72 |
| WaveOnLattice | success | exit 0 | 45 × all three, 2 with none | 47 of 50 (finding 15) |

- **Scans.** `grep` over the five modules and five reports finds no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by` or `@[extern]`. The diff touches no existing `.lean` file, so no existing statement or hypothesis was weakened.
- **Modules the records also cite.** I rebuilt and ran the reports for `PlaceLattice`, `DriftDiffusion`, `DriftDiffusionConvergence`, `LatticeDynamics`, `FieldReadings` and `SurfaceBook`, which C-040, C-046 and C-047 cite. All build, and all print only the three standard axioms. `check/RuledOutBasesAudit.lean` passes.
- **Dependency audit (adversarial).** C-041 says `CastGeometry` imports `RightAngleLaw` but uses none of its cylinder theorems. I checked this with a transitive scan of the constants it uses. It rests on 35 earlier Obelisk declarations: 18 from `RightAngleLaw` (the rays, the meeting predicates, `Law`, `law_bound`, `arm_eq_departure`), 11 from `Geometry`, 5 from `Interior`, and `MoveKinds.IsCell`. `IsCell` is the static predicate "outside and below A", not a moving cell. None of the 35 mentions a cylinder, the angle test from A or a drawn region. The claim holds.
- **Satisfiability.** The hypotheses I examined can be satisfied. For `Response`, `g(y) = γy/(1+|y|)` with `γ > 0` works; I checked this by hand, and the module has no Lean witness. `Response` forces `γ > 0` implicitly. No theorem I read is vacuous. Several are true by construction, which findings 6 and 8 cover.

## Item 4: checks (my runs at `49b1d6c8`)

- `python3 .github/scripts/check_proofs.py`: `PASS: preserved Lean sources, claim map, imports, and proof placeholders`, exit 0.
- `python3 .github/scripts/claims_register.py check --statements`: `FAIL: 71 differences (0 statement, 0 status, 0 approval, 21 gone, 0 returned, 21 added, 0 duplicate, 0 pointer_missing, 29 refused)`, exit 1, register sha256 `2af9624e…` unchanged.
  - I ran the same command on a scratch export of `2ebf0a84` (`git archive`, outside the checkout). It printed `FAIL: 62 differences (… 21 gone, … 13 added, … 28 refused)`.
  - The rise of 9 is accounted for. Of the 8 more `added`, all are `added C-040` to `added C-047`: conjecture records with no register row. The 1 more `refused` is `refused theory/CURRENT-POSITION.md:263`, the new line, refused because it carries a ruling tag. This confirms the lead's account.
- `claims_register.py check --citations`: `PASS: every cited TC- record, W- approval, approval key and successor id exists (existence only).`, exit 0.
- `python3 .github/scripts/check_docs.py`: `PASS: local file links in 933 tracked Markdown documents`, exit 0.
- `node .github/scripts/check_research.mjs`: exit 0.
- Extra runs:
  - `node .github/scripts/test_research.mjs`: 18 tests, 18 pass.
  - `python3 -m unittest test_check_proofs test_check_docs` (run in `.github/scripts`): 64 tests, OK.
  - I did not reproduce the lead's "20/20" because I don't know which suite it names.
- I did not run `claims_register.py build`. After all runs, `git status` was unchanged.

## Findings, by severity

### Must fix

**1. C-046 and C-043 say the balanced laws "relax without oscillating" and "cannot oscillate". That is false for the law in Lean.**

`flowStep τ k u i = u i + τ · netFlow k u i` (`DriftDiffusion.lean:105`). Take two places, `k = 0.9` each way, `τ = 1` and `π = (1, 1)`. The law is balanced and connected, and `τ Σ k = 0.9 < 1`, so every hypothesis of `flowRun_tendsto` holds. From `(1, 0)` the run is `(0.1, 0.9)`, `(0.82, 0.18)`, `(0.244, 0.756)`, `(0.7048, 0.2952)`, …, a damped oscillation; I computed this directly. `flowRun_tendsto` proves convergence, which excludes persistent cycles. It does not exclude oscillation.

The test sentences in C-046 ("a record that shows persistent cycles … rejects this whole family") survive. The sentence "every balanced law relaxes without oscillating" in C-046 does not, nor does "The relaxing laws of C-046 cannot oscillate" in C-043. Neither does "travelling fronts or persistent oscillation at short range … what C-046 alone forbids": travelling fronts are not addressed by any theorem.

*Correction:* "Every run converges to the settled pattern (`flowRun_tendsto`), so no persistent cycle is possible. A damped overshoot is possible when the step is large." In C-043, cut "travelling fronts" from what C-046 forbids, or say it is unproved.

**2. C-043 plain words: "'waves of charge or expression' and 'the field determines the diffusion gradient' are not two models. They are the two ends of one law with one number in it."**

The walk in `WaveOnLattice` has no field. At `a = 1/2` it is unbiased neighbour averaging. "The field determines the diffusion gradient" is C-046's collecting law, whose bias comes from a field Φ (`drift_settled_log_gradient`). No theorem connects the two, and `WaveOnLattice-RESULTS.md` itself says "Nothing says the cast field obeys the wave reading". The next sentence, "Over short distances expression travels like a wave … over long distances it spreads like diffusion", is stated as fact about the theory's expression. The same record's limits call that open and his.

*Correction:* "Under the two-heading walk (an agent encoding), one number runs the law from a pure wave (`a = 0`) to plain unbiased averaging (`a = 1/2`). A field-biased version, which would connect it to C-046, is not formalized." Make the second sentence conditional ("If expression followed this walk, …").

**3. C-043's headline "The cast's two arms are the directions a wave travels along", item 5's "which is the split of item 1", and the range of `a`.**

- Item 1 (`latticeRule_iff_split`) is a split `F(i) + G(j)` in two space coordinates with no time.
- Item 5 (`walk_zero_split`) is a split `u₀.1(x − t) + u₀.2(x + t)` of a walk on a line in time.
- Making them the same fact requires choosing `i = x − t`, `j = x + t` and identifying those characteristic lines with the down and across arms. That step is in no Lean statement and no record.
- "One parameter runs from wave to diffusion" holds for `a ∈ [0, 1/2]` only. At `a = 1` the law reads `p_{t+2} = p_t`, everything bouncing back and forth, and on `(1/2, 1)` the walk is anti-persistent.

*Correction:* retitle item 1 to "A field with no mixed change splits into a part along each arm". Then add a sentence: "Reading one arm as time turns this into the travelling-wave split of item 5. That reading is the agent's, not a theorem." State the range `0 ≤ a ≤ 1/2` for "wave to diffusion".

**4. C-044 leaves out the hypotheses its loop theorems rest on.**

- **The response.** The assumptions line says only "the response g is zero at zero with slope γ there". `Response g γ` (`SurfaceLoop.lean`) also requires `g` non-decreasing, bounded above, and `g(y)/y` strictly decreasing on `y > 0`. These are what make item 4 strict, item 5's existence and items 5 and 6's uniqueness true. A linear `g` would give a continuum of states at threshold, and an unbounded `g` loses existence.
- **Item 4.** It is stated for "λ the largest value of T". `no_switch` actually assumes a strictly positive left vector `w` with `wT ≤ λw`. For a reducible `T` at `γλ = 1` such a `w` need not exist, so the record's form is not what is proved. For `γλ < 1` the record's form can be reached by perturbing `λ`, but that step is not in Lean either.
- **Item 5.** It says "where every place is coupled to the rest". `fixed_pos` uses `Irreducible T`, while `fixed_unique` and `attracting` use a weaker row condition, and `attracting` also needs `g` continuous and a positive fixed point to exist.

*Correction:* list in the assumptions line: "g non-decreasing, zero at zero, bounded, g(y)/y strictly decreasing with limit γ at 0". In item 4 write "if some strictly positive weighting w has wT ≤ λw and γλ ≤ 1". State the conditions of item 5 per theorem.

### Should fix

**5. C-044 tests: "a pattern among places appears abruptly as gain times return crosses one, not gradually".**

What is proved is that a non-zero state exists if and only if `γλ > 1` (in the symmetric case). Nothing is proved about how large the state is near the threshold. Under these hypotheses it is expected to grow from zero, which is gradual. The limits line already says "rises smoothly" is not encoded.

*Correction:* "A self-sustaining pattern exists only above the threshold. How large it is just above the threshold is not proved."

**6. C-045 overstates its barrier and pulse results.**

- **Item 4.** `push_crosses_iff` is true by construction. `stirRate s λ u = s − λu` is a linear relaxation, so from `u(0) = s/λ + Δ` with `Δ ≥ 0` the run only falls, and it reaches `u*` exactly when it starts at or above `u*`. No release is encoded. "Barrier" and "release" are names for a level on a relaxing variable.
- **Plain words.** "The theorems say exactly what: a patch that softens as it fills, or a store … released by a barrier" goes beyond what is proved. Item 3 gives a necessary condition (softening) within this one-variable family. Item 5 shows only that a pulse is not a gradient flow. Nothing shows a barrier is needed or sufficient.
- **Tests.** "A barrier or a supply must be present" is not proved. A non-gradient flow such as a rotation, or inertia, would also pulse.
- **Item 5 wording.** "Any run that returns to where it started" is weaker than what is assumed. `gradient_no_pulse` assumes `u(t + P) = u(t)` for every `t`.
- "The simplest reading of his sentence" ranks the agent's encoding.

*Correction:*
- Item 4: say "true by construction: under steady stirring the level only relaxes, so it crosses u* only if it starts there".
- Plain words: replace "exactly what" with "a necessary condition (item 3) and one excluded class (item 5)".
- Tests: replace "a barrier or a supply must be present" with "the inside is not a downhill flow on any landscape".
- Item 5: "a run that repeats with a period".
- "The simplest reading": "the plainest agent encoding".

**7. C-040 tests add a direction and a link that are not in his sentence.**

- "What is taken in changes the inside so that the surface answers differently afterwards": his sentence stops at "changes the interior structure". That the surface's response changes is the agent's link. It is needed for any outside test, and C-047 limits what the outside can learn.
- "The chance that a new arrival is sent back should rise with the accepted work": this is the hardening direction, an agent construction from C-045. C-045 item 3 makes softening equally compatible with his sentence.

*Correction:* label both as the agent's added premises, and state the rival direction (falls with accepted work) next to the one predicted.

**8. C-041: plain words, and which items are true by construction.**

- **Plain words.** "His right angle is not an extra rule laid on the cone … the angle of the cone and the right angle of the cast are the same fact." Lean proves (`arms_equal_iff_angle`) that, given a cast straight down and straight across, the two arms are equal if and only if the half-angle is 45°. The cast directions are part of the definition. Nothing derives them from the cone.
- **Item 4.**
  - `mem_strip_iff` is the definition of `strip` unfolded on the surface: a surface point at radius ρ is in a place's strip if and only if `‖s‖ ≤ ‖p‖` and `1 − ‖s‖ ≤ p.2`.
  - `receiving_rectangle_area` is the Lebesgue measure of `Icc ρ 1 ×ˢ Icc (1 − ρ) 1`. That this rectangle is "the places whose arms both land" is a hand step from items 1 and 4.
  - "Lit" means "has this point in its strip". It is a claim about influence only together with C-042's medium.
- **Item 5.** `strips_meet_only_at_apex` also assumes both places are at or below A's height (`p.2 ≤ 1`).
- **Items 6 and 7.** Item 6 (`bridge`) is a ring identity with no hypotheses, and `d = r + h − 1` by definition. Item 7 divides two defined classical formulas, and the module says the circumference is "not derived here".

*Correction:*
- Plain words: "Given the cast straight down and straight across, the two arms are equal for every place exactly when the cone's half-angle is 45°; the theorem does not derive the cast from the cone."
- Item 4: mark it as by definition, and the area as a computation of a named rectangle.
- Item 5: add the height hypothesis.
- Items 6 and 7: mark them "true by construction".
- Tests: "checkable wherever places and patches can be located, under the reading that what a place sends lands in its strip (C-042)".

**9. C-047 item 2: "there are two different insides that give exactly the same reading".**

`exists_hidden` gives a non-zero, signed change of weights `w` whose reading is zero at every place. Item 3 shows it has both signs. Turning it into two non-negative insides with equal readings needs a base inside whose weights are large enough. That is easy but not formalized, and the record's insides carry non-negative weights in item 1.

*Correction:* "There is a non-zero change of weights that no reading place sees. Added to any inside whose weights are large enough, it gives two different non-negative insides with the same readings (this last step is not in Lean)."

**10. C-046 and C-047 cite a review whose pinned version is not the committed one.**

`records/runs/20261111-lattice-and-law/review.md` pins sha256 values for `DriftDiffusion`, `DriftDiffusionConvergence`, `PlaceLattice`, `LatticeDynamics` and `FieldReadings`. The committed files hash differently: `d8a4f1ca…`, `49d4e99c…`, `1e1e5a5d…`, `445703b7…` and `947c2d15…` against `c1f4b798…`, `37a25620…`, `3c6f8a94…`, `e769f469…` and `035a3074…`. `convergence-RESULTS.md` says that after the review, `energy` was renamed `weightedSq` and one sentence in a header was softened. I rebuilt all five and ran their axiom reports and the dependency audit, and all pass. I did not diff them line by line against the reviewed version. C-040's citation is in order: the re-review in `records/runs/20261111-surface-rule-change/review.md` pins `SurfaceBook.lean` at `900d4101…`, which is the committed hash.

*Correction:* in C-046 and C-047, say "independent review of an earlier version; renames since, rebuilt clean 2026-11-11".

**11. Stale bookkeeping that a panel could read as current.**

- The `Obelisk/SurfaceBook.lean` entry in `theory/proofs/claim-map.json` says the sentence "is not in the approved text". Since TC-039 it is in the approved text.
- The same is said in the 2026-11-11 note at `theory/proofs/CLAIM-MAP.md` line 15. That note also says "31 in all", "54 axiom reports" and "(uncommitted)". `check_proofs.py` now lists 36 out-of-root modules, and `reproduce.sh` runs 59 axiom reports.

*Correction:* update both to "in the approved text as an open conjecture (TC-039, W-095), not a law", and fix the counts.

**12. TC-039 quotes Will without a ledger row, and states an agent reading as fact.**

- "The axiom determines what space is being modeled." is his, typed: a queued message at 23:31:38.370Z, line 3879 of the `e13cf057` transcript. No row in `research/history/decisions.jsonl` or `theory/APPROVALS.jsonl` holds it. The only repository copies are TC-039 and `records/runs/20261111-defense-prior-art/brief.md`.
- "It is the cone's own form of the Stigmergy conjecture" is the session's reading. The session gave it to him as its reading at 23:41Z, and he did not rule on it.

*Correction:*
- Record the quote as an owner statement with its transcript line, and cite that row in TC-039.
- Write "In the session's reading (agent-written), it is the cone's own form of …".
- Minor: W-095's binding names the subsection "The surface, open conjecture" with a comma, but the heading has an em dash.

### Notes

**13.** C-045 attributes the quote "absorbed energy is work that then changes the interior structure" to W-095. The words come from `dec-20261111-d4e1903d-l1133`; W-095's verbatim field is "yes add it". Cite the ledger row.

**14.** `theory/conjectures/README.md` uses `proved` for the first time in the index, for all eight records. That use is within the README's own vocabulary ("Only Will moves `proved` to `adopted`"), and each record defines `proved` narrowly. The index row carries no caveat, though, and a reader of the table alone sees "proved".
- The README also says "A conjecture is a claim, so it has a row in CLAIMS.jsonl". These eight have none, which accounts for the 8 extra `added` differences.
- Consider "proved (Lean, out of root; conjecture about the world open)" in the index, or point to each record's definition.

**15.** The reports for `MediumWalk` and `WaveOnLattice` each omit three compiler-generated private declarations (`_private…walk.match_1.eq_1`, `eq_2`, `splitter`, and the `lineWalk` equivalents). Their headers' "every declaration the module adds" is therefore not quite true. This is harmless, since these are equation lemmas of a pattern match, but say "every public declaration".

**16.** Three wording points in C-042:
- Item 6 reads "so the sum cannot rise only when it is non-negative". It should read "so the sum cannot rise when it is non-negative (it can when negative)".
- `sq_step` needs the support condition `u(T+1) = (0, 0)`, which is not stated.
- "Work done against a threshold" names the hinge `max(x − b, 0)`, which uses the conjecture's own word "work"; "excess over a threshold" avoids that.

**17.** C-046 item 1 needs the shrink to be by a fraction strictly between nothing and everything. Lean has the multiplier `0 < a < 1`, and the earlier RESULTS records the failure at the endpoint. Also, `records/runs/20261111-formal-edition/` has no `brief.md` citing the tracker number (tracker protocol, rule 3).

**18.** C-043 item 3 says "This needs no second derivative and no continuity". It does need the mixed derivative to exist and be zero everywhere (`hh` plus the left side of the iff). Say "needs no second derivative along either arm alone, and no continuity".

### Clean on the specific questions asked

- **Activation, held items and ruled-out bases.**
  - No record defines or measures activation.
  - None gives a meaning to the third reading, its product with activation, the room left over around the cone, the density line, or "approached but never reached".
  - None rests on the angle test from A, a cylinder, drawn regions or moving cells. C-046 item 1 uses moving cells only to show they do not carry over, and C-041's import was checked above.
- **Laws of change.** C-045 and C-046 say explicitly that no law of change is chosen. Findings 6 and 7 cover the places where the plain words lean toward one.
- **Quotations.**
  - Every quotation of Will in C-041, C-043, C-046 and C-047 matches its ledger row (script check, after normalising curly quotes).
  - The elision in C-046 is marked; the dropped word is an expletive.
  - C-043 marks its quote as part of a longer sentence.
  - Statements and rulings are labelled apart throughout.
- **The test design C-040 cites.** It comes from the measurement snapshot (`SURF.md`), which is labelled unreviewed and not adopted, and C-040 says nothing has been run. The snapshot's activation files (`ACT-*.md`) are not drawn on.

## What I did not check

- `SurfaceBook.lean` statement by statement. I relied on the earlier re-review, whose pinned hash matches, plus my rebuild.
- The bodies of the four lattice modules and `FieldReadings` line by line (finding 10). I checked only that they build, their axiom reports, the audit, and the theorem statements C-046 and C-047 cite.
- The `parts/` subfolder of the run folder, and the five `*-RESULTS.md` files beyond a scan for their tracker citation and for "adopted", "approved" and "verified".
- Other sessions' transcripts. I read only lines 3879, 4140 to 4173 of the `e13cf057` transcript.
- Whether the "scratch statements" the records say were corrected are faithful to the other session's scratch work.
- The script-test count "20/20" the lead quotes; my runs are listed under item 4.
- Any empirical claim. Nothing in these records has been run on data.

## sha256 of files reviewed (at `49b1d6c8`)

```
93fe96cf92e517f12ea15e37d2fa683df12aafd74a71bdac5cbba7c4af12e058  theory/CURRENT-POSITION.md
a0ea6ad7881adc1003cfe27425a4eebb52cffce3a00e110cc029af1c969e2a3e  theory/APPROVALS.jsonl
f1a2753169e34eb40a5209234268c74bdd6b9d7fa25268c91fa9c475cd7844ea  research/history/decisions.jsonl
1ff6ea2c717fdd4ea9b396a4b5ed76a9c50f1d1d5804a4305c63eecfb8da0c74  theory/claims-bindings.json
d56afbba43b78aab176f624d97b0f06a91818d0f130f741dd8865e986e1e8dfc  theory/changes/README.md
cfe99800a83461a05bb22bdf1e7294467c86de023a71e26843c60b98bf8948cb  theory/changes/TC-039-the-surface-open-conjecture.md
5ed9f6a07beff43cb07d9a3c623af42cbec64f100c88731c1880479143a901d6  theory/conjectures/README.md
a6c8b2ab97d6788b35219035ea4400757c3117959a56bf6a43616bae426832bd  theory/conjectures/C-040-the-surface-ledger.md
10886e6d7de9a7be8779c027d097f07a952eb42cd43af9c9c3e6566f076cbd3d  theory/conjectures/C-041-the-cast.md
c4fb7b4435a940023f2894fd1b49c6b06e2364e102231787b5f94301ed03f850  theory/conjectures/C-042-the-medium.md
3e8d21b5ea4c5e2e9dbe0a909dcd8625f8576c091bd1b71d5977f171b7ca1fc2  theory/conjectures/C-043-waves-on-the-lattice.md
e309ac3c5a6d88f1529125f7974968df6349c474e71d9c66608ee6089bb2f69e  theory/conjectures/C-044-the-loop.md
c5c5a70e11113245c4238fca1813fe14dbcab466bf64d4606abcf1a8b472f303  theory/conjectures/C-045-the-interiors-store.md
8de45240bde1b03467d5192f2eb1110626bc844866ea57df55559dcb0330a94a  theory/conjectures/C-046-expression-on-fixed-places.md
7ae5a58cf8036c71f5e67c5df0ba688a5d37ed88df42f2b391378d0e04688383  theory/conjectures/C-047-what-the-outside-can-learn-of-the-inside.md
de0c355b2277d1ac101717cfa24e8d5ec97c5f25186fa33d606bf72db7dc7b04  theory/proofs/lean/Obelisk/CastGeometry.lean
c2de648baed17f1dae5939cfe67a3cf9599fd3ffc90f7dab868359cbeb6d466a  theory/proofs/lean/Obelisk/MediumWalk.lean
6b26f0702488a39f122c0262b5360d1cf63bf02ff7bfbc4d7b322b1f37c62853  theory/proofs/lean/Obelisk/SurfaceLoop.lean
68978d827f6d0ce05424bb86433ee9cc40a6ac16b76d4ae70080bc0670d6fb31  theory/proofs/lean/Obelisk/InteriorStore.lean
26d9e9df9a99d2c7fe99ccb35973855b04bf4bd7f3db707bdd1bcde4d4240ea0  theory/proofs/lean/Obelisk/WaveOnLattice.lean
45b7b5af64f4396300f611749abccf79fe43a7734fd7965788674fa7be4bf93e  theory/proofs/lean/check/CastGeometryAxioms.lean
f2f7df8afedb3bfb22e0dec59ef913ab00c97f830f9d249dac662d4ec5173262  theory/proofs/lean/check/MediumWalkAxioms.lean
d840e8b822e7c78d54eb3bd02bdb234d3fbb4f8cee33267f66d203d39c02a033  theory/proofs/lean/check/SurfaceLoopAxioms.lean
762c0bb1b94a5f8aed4faf2386f6208ee8a7a8279f3eccfa5985fe03ca6380bb  theory/proofs/lean/check/InteriorStoreAxioms.lean
54979a5237bc6063bfe29bd4f9dc34649c1e3979c41ccb58d5bd4c5b7a3f9520  theory/proofs/lean/check/WaveOnLatticeAxioms.lean
94278889bab32d23dc24ed45f9953809b8cf326aa98a4a4bb47538cbcc39c4f5  theory/proofs/claim-map.json
db374a1e854744315d20c8993fd25feac84af330e29581cea97df12c42682e21  theory/proofs/reproduce.sh
4557b70c37f3ab212ce394d913e53d661970e19191aea492792f3b36cf9489c0  .github/scripts/check_proofs.py
23f96a2235e794f931d303fb4815875648e463f8e255ef78fa8bbffd6d2f7520  .github/scripts/research_contract.current-edition.json
5cda4b075c66197f59de448912bfd76ec9b9eaaf60a82b4cad6385b4a13a4da6  records/runs/20261111-formal-edition/CastGeometry-RESULTS.md
d413ba02c33261f9775d72a6611edd25b41667b12847bb4d78481de3eea8cc73  records/runs/20261111-formal-edition/InteriorStore-RESULTS.md
a32e7fa8573c52f96a472b645b624d0d3edd9d29a00ee466f9ee97328d9aa249  records/runs/20261111-formal-edition/MediumWalk-RESULTS.md
5c0695e9d66820babb5d1944cdf97e5805a324758fc9b5f877c91eba1c0cfb18  records/runs/20261111-formal-edition/SurfaceLoop-RESULTS.md
e27ea4b776c3c1e3042825806dddb5b2826a778ece27295d645206ea939805a6  records/runs/20261111-formal-edition/WaveOnLattice-RESULTS.md
```

Also built, with axiom reports run but bodies not reviewed (finding 10):
- `SurfaceBook.lean` `900d4101d767cb013e258345100b89c71a6f79d13bc20122a197f11dfe39c4fc`
- `DriftDiffusion.lean` `d8a4f1ca39e12bc877acce9487d605a521a73a9488029ce5c1a1da4f5f49d729`
- `DriftDiffusionConvergence.lean` `49d4e99cd0a9dc49c60507a7f01dcaec3cde8155a62086274186fa2f2b58c40b`
- `PlaceLattice.lean` `1e1e5a5d2051e652c34a43c36a9e1a925fd38b41624282728bb029d4a34181c6`
- `LatticeDynamics.lean` `445703b7a363e59583f2b1b8c14226e2176d0dbd186846882c3607683ad439e9`
- `FieldReadings.lean` `947c2d1518c6c5efaaca56cf846bf789eb98723e463ab1d4872eaf744c63a331`

REVIEW: pass with changes (18 findings)

## Recheck, 2026-11-11 (commit `fffaf67c337084deff6cc9e9adc3044462f415e9`)

Scope: only what changed, `git diff 49b1d6c8 fffaf67c`. That diff touches no Lean file, `CURRENT-POSITION.md` or `APPROVALS.jsonl` (`git diff --quiet` on those paths). The committed copy of this review is byte-identical to the one I wrote.

### Verdict: pass with changes (1 new must-fix finding; everything else closed or accepted)

Seventeen findings are closed or accepted. One correction made by this commit introduced a new error (finding 19), and three wording points remain partly open. None of them blocks, and none touches the Lean or the approved text.

### Status of the 18 findings

| # | Status | Evidence |
|---|---|---|
| 1 | closed | C-046: "under every balanced law every run converges … A run may still overshoot and alternate while it dies away; only persistence is excluded." C-043 no longer says the laws "cannot oscillate", and drops "forbids" for fronts. |
| 2 | closed | C-043 plain words: "The walk carries no field. Nothing proved here connects it to the field-biased law of C-046 … joining the two is an open problem. Whether expression in the theory travels this way at all is also open." |
| 3 | closed | Title changed. Item 5 now says the split is "in x − t and x + t … Identifying the two needs a change of variables that no theorem here contains." The range "for a between 0 and 1/2" is stated. One remaining note: the new test bullet's "fronts that travel a long way before fading" at small a is the cast-point share `(1 − a)^t` (`cast_point_share`, MediumWalk). The bullet could cite it; no WaveOnLattice theorem says it. |
| 4 | partly; see finding 19 | The response hypotheses are now in the assumptions line, which is correct. λ is now defined as an upper bound on T, which matches `no_switch` and `no_switch_quad` (`IsRayleighBound`, no symmetry needed) for item 4. The per-theorem conditions of item 5 (irreducible for `fixed_pos`, the row condition for `fixed_unique`, continuity of g for `attracting`) are unchanged. |
| 5 | closed | "How large the pattern is just above the threshold is not proved." |
| 6 | closed (two small points accepted) | Item 4 is marked "close to true by construction". The plain words now say "(what it must be instead is not proved)". The tests drop "a barrier or a supply must be present", and item 5 says "repeats with a period". I accept the remaining "barrier"/"release" names and "the simplest reading", now that the by-construction caveat is in. |
| 7 | closed | C-040 now asks whether the chance "depend[s]" on accepted work. It states both directions (hardening rises, softening falls) and says "his sentence … does not say which way". The link "so that the surface answers differently" remains as the reading that makes the conjecture testable. I accept that, since the record now ties the direction to C-045's readings. |
| 8 | partly | The plain words are fixed ("That the cast itself follows from the cone is not proved"). The height hypothesis is added to item 5. Items 4 (area), 6 and 7 are marked as identities from definitions. Open: the tests sentence still reads as a claim about "influence" without saying it rests on C-042's medium. Also, `mem_strip_iff` (not only the area) unfolds the definition. |
| 9 | closed | "The change is signed: this does not by itself give two insides with non-negative weights and the same readings." |
| 10 | closed | C-046 and C-047 now say the review "pinned the files before some declarations were renamed; the modules were rebuilt clean since, not re-read line by line". |
| 11 | closed | The `claim-map.json` SurfaceBook note now reads "in the approved text as an open conjecture (W-095, TC-039), not as a law". New notes in `CLAIM-MAP.md` line 17 and `LEAN.md` line 45 give 36 modules and 59 reports, matching `OUT_OF_ROOT_MODULES` (36) and `reproduce.sh` (59 `axiom-report:` lines). |
| 12 | closed (one trivial point open) | New ledger row `dec-20261111-axiom-determines-the-space`. I checked transcript line 3881: type `user`, uuid `4faf145b-…`, 23:31:38.415Z, origin `human`, and it opens with the quoted words. Line 3879, which I cited before, is the queue record of the same message; 3881 is the right locator. The ledger has 279 rows, as `research/history/README.md` now says. TC-039 marks the Stigmergy reading "this session's reading (agent-written, not his words)". Still open and trivial: W-095's binding writes "The surface, open conjecture" with a comma. |
| 13 | closed | C-045 now cites `dec-20261111-d4e1903d-l1133`, "in the approved text by W-095". |
| 14 | closed | The index note says what `proved` means for C-040 to C-047 and that none has a claims-list row yet. |
| 15 | accepted as is | The records now say the reports leave out a few compiler-generated private helpers. The prover-written headers in the five `check/*Axioms.lean` files still say "every declaration", which is slightly overstated. They are the provers' files and the omitted helpers are equation lemmas of a pattern match, so I accept leaving them. Correct them if those files are next touched. |
| 16 | closed | "Finitely many places" is added to `sq_step`. "Total excess over a threshold" replaces "work". Item 6 now reads "guaranteed not to rise only when it starts non-negative", which is correct. |
| 17 | closed | C-046 item 1 now says "a fixed fraction strictly between 0 and 1". The run folder has `brief.md`, which cites tracker #160. |
| 18 | closed | C-043 item 3: "needs only that the rate along one arm exists and that its rate along the other exists and is zero". |

### New finding

**19. Must fix. C-044 item 5 is now false as worded, because the new definition of λ is an upper bound and item 5 needs a lower one.**

The correction for finding 4 defines λ once for the whole record as "a bound on T: either a number with w·T ≤ λ·w for some strictly positive weighting w, or a bound on T's quadratic form". Item 5 still says "If γλ > 1 a non-zero state exists". With λ an upper bound that does not follow: choose λ as large as you like and γλ > 1, while T may be 0.

`switch_on` needs the opposite direction, `λ·v ≤ T v` for some non-negative `v`. It also needs `v ≠ 0` for the conclusion to give a non-zero state.

*Correction:* in item 5, write "If γλ > 1, where λ·v ≤ T·v for some non-negative non-zero v (for example the largest value of T, with its non-negative pattern), a non-zero state exists". Keep the upper-bound definition for items 4 and 7 only.

### Checks rerun at `fffaf67c`

- `check_proofs.py`: PASS.
- `claims_register.py check --statements`: `FAIL: 71 differences (… 21 gone, … 21 added, … 29 refused)`, unchanged from `49b1d6c8` as expected.
- `--citations`: PASS.
- `check_docs.py`: PASS on 935 documents. The two extra documents are `brief.md` and this review, both run-folder files and not pinned.
- `check_research.mjs`: exit 0.
- `test_research.mjs`: 18 of 18 pass.
- Tree clean apart from the out-of-scope untracked `viewer-dist/`.
- No Lean changed, so I did not rebuild.

### Not rechecked

The Lean, the approved text and the approvals, none of which changed. Every finding not marked open above I take as closed on the quoted text only.

### sha256 at `fffaf67c` (changed files)

```
17087d90c4e9c9b54a0d9685e9192adb08a8d55da689939c3fdc03faf6e17e71  theory/conjectures/C-040-the-surface-ledger.md
0e800333ee1aa583bad1941c23a52d54f3c8828b18c7dfc5b434ba198ea4bfc5  theory/conjectures/C-041-the-cast.md
a956ec765b6e1ba9f491237afcb8990bfd97365c0fabce6b497623496cbdeec7  theory/conjectures/C-042-the-medium.md
939ccfaadbf3154a617acdf9e23c3f58d3afc0fa6a8d9a845af1c205244042c7  theory/conjectures/C-043-waves-on-the-lattice.md
a1023e74f3dc506043383537ed2946413906811e2cb44d92ae24e9348e4af599  theory/conjectures/C-044-the-loop.md
581fe37c188c69fafead62fde864bfdffcb98c8f43704f8bc451101e7859456f  theory/conjectures/C-045-the-interiors-store.md
c4772fc3ba232803b71c1288abedc09c4082b85fd7505dae0244a10e8776265c  theory/conjectures/C-046-expression-on-fixed-places.md
a305fa6e8f33a9b46ba90ab401057b9e531855ab6b542101abf9013f6cf8378b  theory/conjectures/C-047-what-the-outside-can-learn-of-the-inside.md
ccb00b5e8a34eeaf539af469d74d9b13c3ad2668de38e818003931649575e831  theory/conjectures/README.md
47bcd965c46009888f0b8129c5c6fa0d455489c4d2a6f2ff04ffae38111f8103  theory/changes/TC-039-the-surface-open-conjecture.md
79fe1d5cd383ff38417a2fb86c0448113ef0a1019117b45d49fbe485a19b0329  research/history/decisions.jsonl
70e69fafefde66678e178c3c4d37f1c8dd8d451d0622c9a5869403a7ba9a2570  research/history/README.md
6062721c6ad31d5c318cb3ed9b2d7eed2ad390e09ac414c4c336b41762613b43  theory/proofs/CLAIM-MAP.md
b745ccd88fa9abd8d74d6db5e89f358ff6287ae9f9cc91a2e6529ed2cae8b9aa  theory/formalization/LEAN.md
0fdd179fe499e6691b3c7404bc856ba4d88de8a706ff2966e12f328428290304  theory/proofs/claim-map.json
6b7820c91e3745e4d4764f6947720b2cde8f1281defa78d1aa9bd34489ad91c3  records/runs/20261111-formal-edition/brief.md
```

RECHECK: pass with changes (1 new finding: 19; partly open: 4, 8, 12)

## Review of 55092362 (2026-11-11/12; tracker #160, tracker #159)

Commit `550923628…` on `claude/session-e13cf057-20261111`. Diff against `c366e558`, ignoring the merge `7afb6608`. I also read the limit lines added between my recheck and `c366e558` (`212e7b66`, `55398b41`, `11f84a63`, in `git diff fffaf67c c366e558 -- theory/conjectures`). This diff changes no line of `CURRENT-POSITION.md`, `APPROVALS.jsonl` or the ledger.

### Verdict: pass with changes for the Lean and the records; hold on PANEL-BRIEF.md until findings 20 to 23 are fixed

- **The Lean.** FieldWave is sound. Finding 19 of my recheck is closed: C-044 item 5 now uses `T v ≥ μ v` with v non-zero.
- **The records.** C-048 and the "Known law" sections need small corrections.
- **The panel brief.** It should not go in front of a panel as written:
  - it truncates the approved conjecture sentence without marking the cut;
  - it presents an agent's reading as the approved text's answer;
  - it misstates Willems's interconnection theorem in a way a control theorist would correct on the spot;
  - it claims as new a result that is the textbook case of the rule it cites one row earlier.

### Lean: FieldWave (rebuilt by me)

- `lake build Obelisk.FieldWave`: success.
- `lake env lean check/FieldWaveAxioms.lean`: exit 0. The report prints 57 × {propext, Classical.choice, Quot.sound}, 73 × {propext, Quot.sound}, 16 × {propext} and 1 declaration with no axioms. There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`, and the module imports Mathlib only.
- An environment scan finds 150 declarations and the report covers 147. The three left out are compiler-generated private helpers for `walk`, as in finding 15. C-048 says 147 declarations.
- All 17 names C-048 cites exist.

### Checks at 55092362

- `check_proofs.py` fails in the shared checkout ("Unlisted Lean files: Obelisk/CoupledMemory.lean", 4 errors). The cause is an untracked `CoupledMemory.lean` that someone else is writing there, not the commit: on a clean `git archive 55092362` it passes. Whoever owns `CoupledMemory.lean` should know it breaks the check for everyone sharing the checkout.
- `claims_register.py check --statements`: 72 differences (22 added). The extra one is `added C-048`, as expected.
- `--citations`: PASS.
- `check_docs.py`: PASS on 941 documents.
- `check_research.mjs`: exit 0.
- `test_research.mjs`: 18 of 18 pass.

### Earlier limit lines (212e7b66, 55398b41, 11f84a63)

All accepted:
- C-044: the threshold is the loop's, not a single place's.
- C-044: arrivals are assumed to add.
- C-042: the fingerprint covers forward media only.
- C-045 item 3: one patch under a fixed light.
- C-040: a cast that misses is booked as a loss by default, "not a choice Will has made".
- C-041: the two narrowings.

One note on C-045. It cites `records/runs/20261111-surface-questions/FINDINGS.md` on another branch, with the caveat "independently reviewed, corrections not rechecked". That file is not on this branch, so readers here cannot follow the pointer until it is merged.

### Findings (numbering continues from the recheck)

**20. Must fix (PANEL-BRIEF §3). The approved conjecture is quoted with its opening cut and no mark.**

The brief says: In the approved text, after Stigmergy: "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure". The approved line (`CURRENT-POSITION.md`, "The surface — open conjecture") opens with "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy:". The cut removes his own hedge, and the hedge is part of the approved text.

*Correction:* quote the whole sentence, or open the quotation with "… ".

**21. Must fix (PANEL-BRIEF §5 Q3). An agent's criterion is presented as the approved text's answer.**

"When does a changing inside become a changed axiom? By the same sentence: when keeping the description would need the domain's edges to move." Line 15 says two other things:
- a changed axiom changes the space, definitionally;
- holding the axiom constant while the edges vary invalidates the application or reveals the axiom was not operative.

It gives no test for when a change inside is a change of axiom. The brief's own next sentence concedes the edges are unspecified.

*Correction:* "The approved text does not say. It says only that a changed axiom changes the space by definition (line 15). When a change inside amounts to a change of axiom is an open question, and his."

**22. Must fix (PANEL-BRIEF §5 Q4 and §6; C-040 "Known law"; PRIOR-ART.md table). Willems's Theorem 5 is stated backwards.**

All three say joined parts stay dissipative *only if* the joint is neutral. PRIOR-ART.md's own entry reads Theorem 5 (p. 335) as "dissipative parts joined by a neutral interconnection form a dissipative whole". That makes neutrality *sufficient*, not necessary. A joint that only dissipates also keeps the whole dissipative. The table row and the entry in PRIOR-ART.md disagree, and the brief and C-040 follow the wrong one.

C-040's "his condition" also reads, in a record where "his" means Will everywhere else, as Will's condition.

*Correction:*
- C-040 and the brief: "Willems's theorem: dissipative parts joined by a neutral joint form a dissipative whole. The counterexample's medium is not neutral; it supplies, so the theorem does not apply."
- C-040: write "Willems's", not "his".
- Tell skyfire to correct the PRIOR-ART.md table row; I did not re-verify the source.

**23. Must fix (PANEL-BRIEF §5 Q10). A claimed novelty is the textbook case of a law the brief cites.**

Q10 lists "the coupling of a hardening surface to places that answer it" as specific to Obelisk. It is not proved: the brief's own §4 says the Lean proof is "in progress", and the worked example's corrections are not rechecked. PRIOR-ART.md says "I did not search specifically".

More importantly, a patch whose return feeds places whose answer raises its light is a positive feedback loop. Several rest states from a positive loop is exactly Thomas's first rule, which the brief cites in §6 and in Q8. A panel member who knows the rule will say so at once.

*Correction:* drop it from "new". If it stays anywhere, write: "an instance of the positive-loop rule, not yet proved here".

**24. Should fix (PANEL-BRIEF §4 rows). Four rows say more than their records.**

- **C-041.** "Each land at one point": only when they land at all. The down arm lands if and only if r ≤ 1, and the across arm if and only if 0 ≤ h ≤ 1.
- **C-044.** "A surface that takes in more raises that threshold": proved is "does not lower" (`top_mono`). The strict version fails across directions (`strict_fails_across`).
- **C-047.** "Finitely many readings do not pin down the inside": proved only with fewer readings than inside points. The corrected record says this.
- **C-048.** "A field can set the gradient of something that travels as a wave": what is proved is about the settled pattern. Convergence to it is not proved, and the record says it fails without turning.

*Correction:* copy each record's corrected wording.

**25. Should fix (PANEL-BRIEF §5 Q1, Q2).**

- **Q1.** "The representation itself … is a framework and is not refuted by data." This is the session's characterisation, not the approved text. It also invites the Popperian reply, and line 15 itself says an application can be invalidated. Better: "An application can fail: line 15 says holding the axiom while the edges vary would invalidate it or show the axiom was not operative."
- **Q2.** It answers the Lakatos question with "No". A Lakatosian will say that turning the axiom off when a mapping fails, rather than counting the failure against it, is a protective strategy. The concession given (no operativity detector) does not meet that point.
  - Concede the resemblance directly, and keep "the axiom defines the space, it is not a hypothesis" as the claimed difference.
  - On Searle, add the difference PRIOR-ART.md records: Searle's rules exist by collective acceptance, while the approved text keeps identity, identification and operation apart (line 17).
  - Say both comparisons rest on encyclopedia entries only.

**26. Should fix (PANEL-BRIEF §2). The W-082 quotation is cut at both ends without marks.**

His row reads "in other words it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement, …". The brief drops "in other words" and stops at "towards the A". The words dropped at the end are part of his account of low activation.

*Correction:* add "…" at both ends, or quote through "within-system engagement". I checked every other quotation in §§1–3 and §5 against `CURRENT-POSITION.md` lines 13, 15, 17, 57, 65 and 102, the S40, W-055, W-090, W-091, W-092, W-093 and W-095 rows, and ledger rows `dec-20261111-axiom-determines-the-space` and the cylinder-talk backfill. They are verbatim.

**27. Should fix (C-048). The plain words, item 5 and item 8 claim slightly more than is proved.**

- **Plain words.** "yes, a field can set the gradient of something that travels as a wave" reads as an answer to Will's question. What is proved is about the settled pattern; whether runs reach it is not proved. Turning, which the field needs in order to act, damps the wave.
  - *Correction:* "If a run reaches its settled pattern (not proved), a field acting on turning sets the gradient of each heading exactly."
- **Item 5.** `field_turning_total_iff` is stated with β times each step, so the "if and only if the field's step is the same" reading needs β ≠ 0.
- **Item 8.** "Only where the turning chances balance on the two neighbouring places" claims necessity. `second_order_closed` proves sufficiency. `no_closed_law` is one counterexample, not a proof that the law fails wherever the balance fails.
  - *Correction:* "where … balance, the total obeys a closed second-order law (`second_order_closed`); in general it does not (`no_closed_law`)".
- **Item 6.** `settled_occ_le_neighbours` follows in one line from the no-net-flow half of `settled_iff`: the total at x+1 is right(x+1) + left(x+1) = left(x) + right(x+2). It is near to built in, so "not built in" should say "a one-line consequence of settling".
- **Item 3.** "This is C-046 item 5 again, now for a wave": analogous, not the same theorem. Write "the analogue of".

**28. Should fix ("Known law" lines).**

- **C-044.** "Perron–Frobenius … also supports the 'exactly when' without symmetry." That supports only the linear core. The record's "exactly when" is proved in Lean only for symmetric T. Without symmetry it would need the nonlinear theory (Krasnoselskii; Krause and Ranft), which was not opened.
  - *Correction:* "would support extending the linear part beyond symmetric T; the nonlinear statement without symmetry is not proved here".
- **C-046.** "Items 4 to 6 are in Kolmogorov (1936)." PRIOR-ART.md places items 4 and 5 in Kolmogorov §4, eqs (9) and (11). For item 6 it gives Kolmogorov §2's uniqueness criterion together with Frobenius §7, as "same in substance". Convergence of every run is not in Kolmogorov 1936.
  - *Correction:* "items 4 and 5 are in Kolmogorov; item 6 combines Kolmogorov §2 with Frobenius §7".
- **C-042.** It says the majorization originals were "not opened". PRIOR-ART.md lists them as "not attempted". Write "not sought".
- The other lines (C-040's Planck sentence, C-043, C-045) carry over "read" against "not opened" faithfully.

**29. Note (PANEL-BRIEF §6).**

- "Perunov, Marsland and England 2014 (read)" is accurate. The Kauffman draft in the same cell was read only at pp. 4–6, and the published 2008 version was not checked.
- The Prigogine sentence in PRIOR-ART.md says C-046 is the near-equilibrium side. The brief does not use it, which is right.
- "Langmuir … Same" holds for the rest state. For the rate form, Langmuir says only that it "may be readily shown", which PRIOR-ART.md notes.

### Clean on the questions asked

- No new text defines or measures activation. §5 Q9 says to offer no method.
- Nothing gives a held item a meaning: §2 lists them as his.
- No law is presented as chosen. §7 lists the medium, hardening against softening, additivity and the missed cast as open and his.
- Every "proved" line in §4 names a record that exists, and its assumption column matches the record, apart from finding 24.

### Not checked

- The sources themselves, beyond the internal consistency of PRIOR-ART.md (finding 22).
- `FieldWave-explore.py` and its log.
- `records/runs/20261111-defense-prior-art/RESULTS.md`.
- The untracked `CoupledMemory.lean`.
- The proof bodies of FieldWave beyond the statements C-048 cites and the definitions of `step`, `walk`, `Settled`, `occ`, `total` and `odds`.

### sha256 at 55092362

```
4ae74399484ef279256806159f141d45494efd3724ddb01626cd23e35b634318  theory/proofs/lean/Obelisk/FieldWave.lean
5f8ebcef5ac12a7d6af75a13be6e97e18e15c44c7ef75ce732794095692bf1da  theory/proofs/lean/check/FieldWaveAxioms.lean
f24b4a0b7b2867b688bac688a11c2fc77d92144730fb21339edec4265633f6f9  theory/conjectures/C-048-a-wave-that-carries-a-field.md
a8a2af764c3ab0077f6fa150f15cf53e0bbec72d6896301e91e01d219063ef7f  theory/conjectures/C-040-the-surface-ledger.md
11f1a2d831eba4ec1a157db9540ddf9c2353bd17b9be7ebc7dbc17daa3a0d116  theory/conjectures/C-041-the-cast.md
3d16090b6f0318fa443e3e163565c1b30d7f802790628b012f7136e6ba34eb9f  theory/conjectures/C-042-the-medium.md
68cfdf78441ba69a96cd93a4552160656cba8f6d0f68dacd5302b4e835deecb1  theory/conjectures/C-043-waves-on-the-lattice.md
174b9ffe0e14ffeeadefb8f8ddbcf175ea4734eb21a7c87d6c93cdd0afe497a3  theory/conjectures/C-044-the-loop.md
1c8be06ae563041be2e892c2bc12024d09e70c8d6ad1ae970d51ca9d22981270  theory/conjectures/C-045-the-interiors-store.md
e9d4c6392cd75fbe67a3cc4bb8cbb413353a6e8e0f29ac492c6ceef14add3daa  theory/conjectures/C-046-expression-on-fixed-places.md
f39b69f2a450f3f1d0f48fcff1495bea2cbadf37656a269c709e14d985014584  records/runs/20261111-defense-prior-art/PRIOR-ART.md
3df57f296b27842a7677b393fce8cee88de4ad2b99f07545cc65b532b5adf63d  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
7e41993e6ccab0c5a4d84bb7667a34ae57227ca0ed73b449ceb362c592d91369  records/runs/20261111-formal-edition/FieldWave-RESULTS.md
```

REVIEW of 55092362: pass with changes for the Lean and the records (findings 27, 28); hold on PANEL-BRIEF.md (must fix 20 to 23)

## Review of 8ee78de7 and recheck of 13bbce4b (tracker #160, #159)

Agent-written 2026-11-12 by starscream.

- **Part A** covers the new work at `8ee78de7` and its re-pin at `d1307b69`.
- **Part B** covers the corrections at `13bbce4b`, against `55092362`.

HEAD is now `d83eac13`. It changes only `STATUS.md`, the tracker export, `research/history/README.md` and four ledger rows, none of which is in scope. None of these commits changes `CURRENT-POSITION.md` or `APPROVALS.jsonl`, and no earlier Lean file changed.

### Verdicts

- **Part A: pass with changes.** The Lean is sound. C-049 and the brief's new lines say more than is proved in three places: "persists however slowly one pushes", memory "needs" hardening, and "starts on either side".
- **Part B: pass.** The four hold points on the panel brief (findings 20 to 23) are closed, as are findings 24 to 28. 13bbce4b introduced no new error. Finding 29 needed nothing.

### Part A: Lean, rebuilt by me

- `lake build Obelisk.CoupledMemory`: success. It imports `Obelisk.InteriorStore` only.
- `lake env lean check/CoupledMemoryAxioms.lean`: exit 0. It prints 84 × {propext, Classical.choice, Quot.sound} and 28 × {propext}.
- No `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 112 declarations, and the report lists all 112.

### Part A: checks at d1307b69 (HEAD d83eac13)

- `check_proofs.py`: PASS. `CoupledMemory.lean` is now tracked, so the failure in the shared checkout is gone.
- `claims_register.py check --statements`: 73 differences (23 added). The one extra is `added C-049`, as expected.
- `--citations`: PASS.
- `check_docs.py`: PASS on 943 documents.
- `check_research.mjs`: exit 0.
- **Count notes.** They say 38 modules outside the root and 61 axiom reports. `OUT_OF_ROOT_MODULES` holds 38 and `reproduce.sh` has 61 `axiom-report:` lines, so both notes are correct.

### Part A: C-049 item by item against the Lean

Every name C-049 cites exists. The questions you asked:

1. **Item 1** (`example_rest_iff`, quantified over all real ρ and e). "Over the whole plane" and "no others" are exact. `answer` is extended by 0 for negative arguments, so the statement covers negative values too.
2. **Item 2.** The neighbourhoods are `silentV τ (ρ 0) (e 0) < min (1/400) (1/(400τ))` and the `litV` analogue with 1/10000. The exponential bound is on the weighted squared distance `V`, which is positive definite, so "converges at an exponential rate" holds for every run given in those neighbourhoods. The radius depends on τ, which "explicit radius" covers. The saddle is real: `divide_saddle` factors the characteristic polynomial of the Jacobian with μ > 0 > ν, and the Jacobian entries `j11` to `j22` are tied to the model by four `HasDerivAt` lemmas (lines 236 to 253).
3. **Item 3.** Yes on both counts. `divide_separates` holds for every `0 < s < 1/2`, so the starts reach arbitrarily close to the divide. The conclusions are `Tendsto` statements, so "go to silent / go to lit" is convergence. Two small omissions: `LowerLens` also requires `e > 0`, and "falling" means both rates are ≤ 0 (`AntitoneOn`), which the prose's "keep falling" fairly covers.
4. **Item 4.** `contrast_fixed_vs_coupled` quantifies over `I ≥ 0`, not over every light (finding 33).
5. **Items 5 to 7.**
   - **Item 5** is necessity, as proved (`second_rest_needs_rising_intake`), for a one-variable reduction in which the light is a function L of the store. It assumes r and L are differentiable everywhere on ℝ.
   - **The hardening clause of item 5** (`hardening_needs_rising_light`) also assumes r′ ≥ 0, L ≥ 0, k ≥ 0, r ≤ 1 and λ ≥ 0. Only the first, hardening, is in the prose.
   - **Item 6** (`two_slope_condition`) takes the implicit-slope identity `E′(1 − qr) = q r′ E` as a hypothesis; it is not derived. `saddle_iff_two_slope` is algebra on Jacobian entries written out for the general model. Those entries are derived in Lean only for the worked example (finding 34).
   - **Item 7.** Of its two requirements, "slope above one" (`1 < q`) is a consequence. "Harden strictly" (`0 < r′`) is a consequence only given the assumed `0 ≤ r′`. Softening is excluded by assumption, not by the theorem (finding 31).
6. **Item 8** (`coupled_three_rests`) also needs, beyond the prose's "non-negative at zero and negative far out":
   - continuity of r and of the place's resting answer E;
   - E lying on the place's resting branch everywhere (`E x = G (r x · E x)`);
   - differentiability at the rest s₀, and that s₀ > 0 is itself a resting state;
   - q·r(s₀) < 1, and the condition of item 6 at s₀.

   It gives s₁ in [0, s₀), so s₁ may be the silent state itself (finding 35).

**Vacuity.** None found.
- `IsRun` can be satisfied in principle, but existence of runs is not proved, and the record says so.
- The lens regions are non-empty: `divide_separates` exhibits points in both.
- `Response`-style hypotheses play no part here.

### Findings (numbering continues from 29)

**30. Must fix. A claim about slow pushing that is not proved anywhere.**

- C-049 line 40: "Slow response is not memory: a heavy store lags under any push and catches up if pushed slowly. Memory in the sense of item 3 persists however slowly one pushes."
- PANEL-BRIEF.md line 64 (Q8) repeats it to the panel: "a heavy store lags and catches up; this persists however slowly it is pushed."

No theorem in `CoupledMemory.lean`, `InteriorStore.lean` or `CoupledMemory-RESULTS.md` treats a slowly changing supply or push: `grep` for "slowly", "hysteresis" and "quasi" finds nothing. Item 3 is about runs under one fixed supply, with different starts. "Persists however slowly" is a hysteresis claim about a slowly swept parameter. It may well be true of a bistable pair, but it follows only informally.

*Correction:* in C-049, replace the bullet with: "Item 3 is memory of the start under fixed conditions. Whether it survives a slowly changing push (hysteresis) is not proved here." In the brief, delete "Slow response is not memory … however slowly it is pushed", or replace it with the same sentence.

**31. Must fix. "Memory needs … hardening" is stated as necessity for all patches, but softening was assumed away.**

- C-049 line 31 (item 7): "Memory needs gain and hardening together … a patch that does not harden gives no such memory."
- C-049 line 34 (plain words): "Hardening is an ingredient of that memory …"
- PANEL-BRIEF.md line 50 (C-049 row): "In general this needs the place's answer to rise faster than what comes back and the patch to harden."
- PANEL-BRIEF.md line 53: "the same hardening that makes a lone patch forget is a needed ingredient of memory once a place answers it".
- PANEL-BRIEF.md line 64 (Q8): "the patch must harden".

`memory_needs_gain_and_hardening` assumes `0 ≤ r′` and `q·r < 1`. A softening patch can remember even under a fixed light (C-045 item 3), so hardening is not needed for memory in general.

*Correction:* in item 7 and the brief's three places, add "Among patches that do not soften, and on a branch where q·r < 1, …". Replace "a needed ingredient of memory" in line 53 with "for a patch that does not soften, a needed ingredient of this kind of memory".

**32. Should fix. "Starts on either side … end in different states" reads as "all starts".**

PANEL-BRIEF.md line 50 (C-049 row): "Starts on either side of the divide, however close to it, end in different states." What is proved (`divide_separates`, and the lens theorems) is that some starts on each side, as close as one likes, end in different states. Where every other start goes is not proved, and C-049's limits say so.

*Correction:* "There are starts on each side of the divide, as close to it as one likes, that end in different states."

**33. Should fix. "Any fixed light" should be "any non-negative fixed light".**

C-049 line 25 (item 4) says "The same patch under any fixed light has exactly one resting state". `contrast_fixed_vs_coupled` quantifies `∀ I, 0 ≤ I`.

*Correction:* "under any non-negative fixed light".

**34. Should fix. Item 6's hypotheses are not stated.**

C-049 line 30 (item 6) does not say that the slope identity `E′(1 − qr) = q r′ E` is assumed (`hslope`). Nor does it say that "exactly when the pair is a saddle" is algebra on Jacobian entries written out for the general model, which are not derived from a general model in Lean. The derivation exists only for the worked example.

*Correction:* add "(with E′ given by the implicit-slope identity, assumed; the saddle equivalence is det J < 0 for the Jacobian entries written out, derived in Lean for the example only)".

**35. Should fix. Item 8 omits hypotheses.**

C-049 line 32 (item 8) should also state:
- a resting state s₀ > 0 at which the condition holds;
- continuity of r and of the place's resting answer, which must lie on its resting branch;
- q·r(s₀) < 1.

It should also note that the lower state may be the silent one (s₁ ≥ 0).

*Correction:* "Given a resting state s₀ > 0 on a continuous branch of the place's resting answer, at which q·r < 1 and the condition of item 6 holds, and given the rate is non-negative at zero and negative at some S > s₀, there is a resting state in [0, s₀) and another in (s₀, S)."

**36. Should fix. The plain words say more than one patch and one place.**

C-049 line 34:
- "A patch together with places that answer it can remember": the proof is for one patch and one place, as the limits say. Write "a place".
- "The same hardening that makes a lone patch forget makes a patch in a loop remember": proved in the example and under item 8's conditions, not in general. Write "can make".

**37. Should fix. PRIOR-ART.md now contradicts the brief and C-049.**

PRIOR-ART.md line 156 still lists "The coupling of a hardening patch to places that answer it, giving more than one rest state" under "Where the theory says something the prior work I read does not". The brief's corrected Q10 dropped this claim, and C-049's Known law calls it an instance of Thomas's rule.

*Correction (skyfire's file):* move the bullet to the Thomas or Soulé entry as "a two-variable instance of the positive-circuit rule". C-049's Known law paragraph is otherwise fair to PRIOR-ART.md: Thomas is "through a later proof", Soulé was read in full text on arXiv, and Thomas 1981 was not opened.

**38. Note. "Specific to this construction" overstates.**

C-049's Known law says "its identity with the saddle condition [is] specific to this construction". The step "det J < 0 if and only if saddle", and the reading of rests through nullcline slopes, are standard for planar systems. Only the particular form of the two-slope inequality is specific.

*Correction:* "the form of the condition in item 6 is specific to this construction; its link to the saddle is the standard planar one."

**Clean in Part A.** C-045 item 3's new closing sentence is accurate. The index row is in order. Nothing is worded as adopted, as a ruling of Will's, or as a claim about the world: C-049's header says "Every law here is an agent construction", and the brief's row names the answer law as a research session's choice. Nothing touches activation or a held item.

### Part B: recheck of 13bbce4b

| # | Status | Evidence |
|---|---|---|
| 20 | closed | §3 now quotes his sentence in full, starting "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: …", and adds "He hedged it himself". It matches `CURRENT-POSITION.md` byte for byte inside the quotes. |
| 21 | closed | Q3: "The approved text does not say … do not offer a criterion as if the text had one." |
| 22 | closed | Brief Q4, brief §6, C-040's Known law and the PRIOR-ART.md table row all now state sufficiency ("if the joint is neutral"), adding "consistent with that theorem and not a consequence of it". The table row records the correction as the lead's. C-040 now says "Willems's theorem", not "his". |
| 23 | closed in 13bbce4b | Q10 no longer lists the coupling as new. Q8 calls it "the known rule again in two variables". PRIOR-ART.md line 156 still disagrees (finding 37). |
| 24 | closed | C-041 row: "Each arm that lands on the cone …". C-044: "never lowers". C-047: "with fewer readings than inside points". C-048: "That runs reach the settled pattern is not proved." |
| 25 | closed | Q1 now concedes that the framework by itself makes no prediction. Q2 concedes the protective-strategy reading, adds Searle's collective acceptance, and says both comparisons rest on encyclopedia entries. |
| 26 | closed | The W-082 quote now has "…" at both ends and "(part of a longer passage)". |
| 27 | closed (one remnant, accepted) | Item 3 now says "analogue … a separate theorem". Item 5 now has "For β ≠ 0". Item 6 now says it "follows in one line from the settling condition". Item 8 now says "shown sufficient, not shown necessary". The plain words now have "if the run reaches it". The C-048 limits line 40 still says "Items 6 and 8 are not built in". Item 6 itself now says it follows in one line, so I accept it, but "Item 8 is not built in; item 6 is a one-line consequence of settling" would be cleaner. |
| 28 | closed | C-044: "for the linear core only". C-046: "items 4 and 5 are in Kolmogorov … Item 6 … is not in that paper alone". C-042: "no attempt was made to open those originals". |
| 29 | nothing needed | — |

13bbce4b introduced no new error: every changed line was read against its record or source above. The new errors are in 8ee78de7 (findings 30 to 38).

### Not checked

- Proof bodies of `CoupledMemory.lean`, beyond the statements C-049 cites, the definitions, and the Jacobian lemmas.
- `CoupledMemory-RESULTS.md`, beyond a search for slow-forcing claims.
- The research session's hand-worked example on the other branch.
- Commit `d83eac13`, which is out of scope.

### sha256 at d1307b69 (unchanged at d83eac13)

```
3f832550299ff2bb1032e661f8d595fb3194fc162dc643dbd7a10f6004678800  theory/proofs/lean/Obelisk/CoupledMemory.lean
e4d1d3d9829274e2027ec232f16adf1d8d97c69b64b76a801f50af1a2ffe4e9f  theory/proofs/lean/check/CoupledMemoryAxioms.lean
895e10562406f046a43e8834f34db99871a74ada807629a65dde4d308eca8557  theory/conjectures/C-049-memory-from-the-loop.md
4d4f7221ec9d23e93a9741709ee2c5bb8f6c2029b03015d5d3c81c492d327ff7  theory/conjectures/C-045-the-interiors-store.md
a8e1aa9166e59debc481ebbe3e8fa1c565e8a64167e16ff943be091442192002  theory/conjectures/C-048-a-wave-that-carries-a-field.md
bf92ffd83a5842bc42a957278bb079a3b8ee74b1eb6865b3cb60060d8218219b  theory/conjectures/C-040-the-surface-ledger.md
9e38f15eb39fb9a4d7511c7f9ef6385d39065ce1caaa2a57f413f961a3d7aa0e  theory/conjectures/README.md
f1c1cd33a09634ba186da5b6301601a8b34bcf731190e8b80f249693becc2424  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
e603b9071c27e2b732e9dcdfb5c26b44791738dc2865c711f78bce22f9651c16  records/runs/20261111-defense-prior-art/PRIOR-ART.md
5bcdc91d4df841c37f01c99f832d227513105cc20c7045a5cf45aa23b762d111  records/runs/20261111-formal-edition/CoupledMemory-RESULTS.md
4f3e3bb0fc5da71877dc42c1c17a387b9f62020bd0653e015dd6a330181969ad  theory/proofs/CLAIM-MAP.md
c148a43c1de49533b1c9413aeb63e65a32b0fe7e55f909b1f06c9b2798481dd6  theory/formalization/LEAN.md
```

REVIEW: Part A pass with changes (findings 30 to 38; must fix 30, 31); Part B pass (findings 20 to 28 closed)

### Part C: FORMAL-STATEMENT.md at 72c5209d

Commit `72c5209d`. It adds only this file, sha256 `ddca0d01981ffaeb3b844084de8fbde4bd0941ce3292404015496959bf1a7b30`. No Lean, approved text, approvals or ledger changed.

**Verdict: pass with changes (findings 39 to 46; none blocking).**

- **Quotations.** Every quotation is verbatim.
- **Standings.** No item of his is marked as a ruling when it is only a statement, and nothing outside `CURRENT-POSITION.md` is marked approved text. Three "proved" lines carry over overstatements I had already flagged in C-049 and C-044.
- **Activation.** Section D proposes no meaning.
- **Dependencies.** The "Proved from …" and diagram claims mix the conceptual order with Lean dependencies that do not exist (finding 42).
- **The seven choices.** The list is incomplete (finding 43), and one sentence says every choice has a test when E2 has none (finding 44).

**(1) Quotations, checked.**
- Against `CURRENT-POSITION.md`:
  - A1: line 13.
  - A3: lines 65 and 102.
  - A5: line 102.
  - D5: line 195. The quote stops at its second sentence, before "Mathematical constructions …"; that is acceptable as a two-sentence quote.
  - E1: the whole "surface" line, with the closing sentence quoted separately.
- Against `APPROVALS.jsonl`:
  - A4 is S40's added sentence; it is also approved text at line 57.
  - B2 (W-092) and B3 (W-091) are verbatim.
  - B1's "a fixed place" is in W-090.
- Against the ledger:
  - A2: `dec-20261111-axiom-determines-the-space`.
  - B5: `…-coordinates-represent-gradients-of-energy`.
  - B6: the cylinder-talk backfill row.
  - C1: `dec-20261110-no-cylinder-only-right-angle-law`. The quote begins mid-message at "there is only the law …", which is acceptable.
  - H1: `…-cone-creates-fields-both-readings` and `…-field-determined-by-innards`.
  - H2: `…-field-determines-diffusion-gradient-question`.
  - J1: `…-door-open-interior-exterior-feedback`.
  - C6's statement exists as `dec-20261110-cast-landing-on-nothing-not-ruled`, but is not cited (finding 45).

**(2) to (6): findings.**

**39. Should fix. A rulings row is wider than the rulings, here and in the panel brief.**

FORMAL-STATEMENT.md line 34 (B4) says "The drawn regions and the tent are archived." PANEL-BRIEF.md §2 has the same row ("Drawn regions and the tent are archived"); I missed it in my review of 55092362.

W-085 to W-087 archive "the tent and the envelope measurement basis that had been landed on". W-087 narrows the scope explicitly ("what goes is the tent and the envelope measurement basis"). "Drawn regions" is a wider class than his words.

*Correction:* "The tent and the envelope measurement basis are archived" in both files.

**40. Should fix. Three "proved" lines repeat overstatements already flagged in C-044 and C-049 (findings 31 and 32).**

- **Line 118 (J5):** "raises it only where the pattern lives". What is proved is sufficiency (`top_strict`: strict where the leading pattern reaches a patch whose share fell) plus one counterexample (`strict_fails_across`). Necessity is not proved. Write "raises it strictly where the leading pattern reaches a patch whose share fell".
- **Line 128 (K4):** "starts on either side of the divide, however close, end differently" reads as all starts. Write "there are starts on each side, as close as one likes, that end differently".
- **Line 129 (K5):** "That needs q > 1 … and r′ > 0". r′ ≥ 0 is assumed (`memory_needs_gain_and_hardening`), and the saddle equivalence is algebra on Jacobian entries written out by hand (finding 34). Write "Among patches that do not soften, that needs …".

**41. Note. D2 paraphrases W-082 in a word that is not his.**

FORMAL-STATEMENT.md line 54 (D2) says "existential and consequential". W-082 says "existential, nontrivial to the system, recognized as being a guiding reference for co-actors". "Consequential" comes from the CLAUDE.md summary, not from his row. The paraphrase proposes no new meaning, and "its opposite is apathy, not opposition" is fair to W-082's "low activation = something like apathy" and the terrorist example. D1 and D3 stay inside W-055.

*Correction:* use his words, "existential, nontrivial to the system, a guiding reference for co-actors", or quote W-082.

**42. Should fix. "Proved from …" and the diagram claim Lean dependencies that do not exist.**

I checked the imports. CastGeometry imports RightAngleLaw and WedgeLorentz. MediumWalk, WaveOnLattice, FieldWave and InteriorStore import Mathlib only. SurfaceLoop imports SurfaceBook. CoupledMemory imports InteriorStore.

- **F2, "Proved from C2 and F1" (line 75).** MediumWalk restates departure and does not use CastGeometry.
- **G2, "Proved from F1's walk on a line" (line 85).** WaveOnLattice defines its own `lineWalk`; it does not import MediumWalk.
- **J5, "Proved from C4 and J2" (line 118).** SurfaceLoop does not use CastGeometry. `strict_fails_across` is a two-by-two block example, and "directions independent" is a reading.
- **K4 and K5 "← J" (line 145) and "Join K1 to J2" (line 128).** CoupledMemory does not import SurfaceLoop. Its place law, γb/(1+b) with γ = 3, is its own, not J2's `Response`.
- **Missing from the diagram.** C rests in Lean on the older `RightAngleLaw` module, whose cylinder results are unused but which is imported.

Line 15's "An item depends only on items above it" is true of the page's conceptual order, not of the proofs.

*Correction:* say once, under line 15, that "depends on" means conceptual order, and that the Lean dependencies are the imports, which are listed. Change "Proved from X" to "Proved (record), under X" where X is not imported.

**43. Should fix. The list of seven choices is incomplete.**

Choices the records themselves flag as not his and not derived:
- C-040: a cast that lands on nothing is booked as a loss ("the encoding's default, not a choice Will has made"). Also from C-040: one store per patch, no exchange between stores, and the inside's output leaving only through the surface.
- C-048: reflecting ends.
- C-049: the particular answer law, its constants (γ = 3, λ = 3/4), and the place's relaxation rule ("a research session's choices").
- C-044: the symmetric round trip with a positive leading pattern, assumed for "exactly when".

Each choice on the list is fairly described as not his and not derived.

*Correction:* either add these as items 8 to 11, or say "the seven main choices; each record's limits list further encoding choices".

**44. Should fix. "Each has a test attached in its record" is false for E2.**

Line 151 says it of all seven choices. C-040 says the ledger "is bookkeeping and cannot be refuted by data". Its test is on the second half of the conjecture, not on E2.

*Correction:* "each has a test attached in its record, except E2, which is bookkeeping".

**45. Note. C6 and B5 cite their sources only partly.**

- **C6 (line 47).** It says a statement of his "relayed from another session". That statement has a ledger row, `dec-20261110-cast-landing-on-nothing-not-ruled`; cite it.
- **B5 (line 35).** The paraphrase "Calling cells fixed is a coordinate transformation" is from `dec-20261110-fixed-is-coordinate-transformation`, not the row cited. That row records his caution: "i want to err on the side of caution calling cells "fixed"". Cite both rows.

**46. Should fix. The reading of the "not a pick" correction is wider than his words, and it sits oddly beside "Open, his".**

Line 161 cites `dec-20261111-law-of-dynamics-is-not-a-pick`. His words reject having "a law of motion or energy dynamics" ruled on as a "pick". The sentence is labelled as the session's reading, which is right, but it extends his words in two ways:
- **To all seven choices.** Some of them are encodings, not laws of dynamics: E2's split, and I1's kernel.
- **To "derived from what the theory fixes".** That is the session's addition.

The same page marks F5, J6 and K6 "Open, his". A reader may ask how a question can be his yet never put to him.

*Correction:* "In this session's reading, which extends his correction about laws of motion and energy dynamics to these choices: none is offered to him as a menu to pick from; each is carried as a hypothesis with its test, or derived where the theory allows. What the open questions mean remains his."

**Clean in Part C.**
- Nothing reads as adoption: line 3 says "adopts nothing and changes no standing", and line 11 says "Never a claim about the world".
- Section D proposes no meaning for the held items (D4), and D5 quotes approved text without interpreting it.
- K1 gives "structure" a candidate form, a store that sets the share sent back, and it is labelled a choice.
- H7 states as "agree" a fact that comes from comparing two closed forms. It is marked "Open" and "no theorem joins them", which is fair.

REVIEW Part C: pass with changes (findings 39 to 46)

## Review of 739f6355 (tracker #164) and recheck of bf5a0593 and a598562a (tracker #160, #159)

Agent-written 2026-11-12 by starscream. HEAD is `1036feea`, the re-pin of `739f6355`. None of these commits changes `CURRENT-POSITION.md` or `APPROVALS.jsonl`, and no earlier Lean file changed.

### Verdicts

- **Part D (C-050 and BalancedOrDriven): pass with changes (findings 47 to 55; none blocking).** The Lean is sound, and every cited name says what C-050's numbered items say, with three exceptions:
  - item 7's "slowest" holds only on a range of step sizes the record omits;
  - item 4's driven example "shrinks" only for small steps;
  - "connected" is directed, and the record should say so.

  The test bullets, the panel brief's Q1 and the Known law sentence each claim a little more than is proved.
- **Part E (recheck of bf5a0593 and a598562a): pass.** Findings 30 to 46 are closed, and the corrections introduced no new error.

### Part D: Lean, rebuilt by me

- `lake build Obelisk.BalancedOrDriven`: success. It imports `Obelisk.DriftDiffusionConvergence` only. The new module raises "unused section variable" linter warnings (cosmetic).
- `lake env lean check/BalancedOrDrivenAxioms.lean`: exit 0. It prints 110 × {propext, Classical.choice, Quot.sound}, 11 × {propext, Quot.sound} and 18 × {propext}.
- No `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 166 declarations, and the report lists all 166.
- Every theorem name C-050 cites exists.
- `python3 -I checks.py` and `python3 -I poly.py` run offline and reproduce the exact arithmetic RESULTS.md reports.

### Part D: checks at 1036feea

- `check_proofs.py`: PASS.
- `claims_register.py check --statements`: 74 differences (24 added). The extra one is `added C-050`, as expected.
- `--citations`: PASS.
- `check_docs.py`: PASS on 949 documents.
- `check_research.mjs`: exit 0.
- `OUT_OF_ROOT_MODULES` holds 39 modules and `reproduce.sh` runs 62 axiom reports, so both count notes are right.

### Part D: answers to the questions, item by item

1. **Item 1** (`driveLoop_not_balanced_any`). The hypotheses are non-negative rates, a positive π balanced, `Connected`, ε > 0, three distinct places and `Nonempty ι`, and the conclusion holds for every positive σ. So "balanced against no positive pattern at all" is exact. `driveLoop_settled` needs only that π is settled and non-zero at a, b and c. Both match the prose.
2. **Item 2.** `balanced_iff_current_zero` and `settled_not_balanced_loop` carry no sign or connectivity hypothesis, so "no sign condition, no connectivity" is exact. `PositiveLoop` is `0 < L ∧ p L = p 0 ∧ ∀ t < L, 0 < current …` with `p : ℕ → ι`. That is a closed walk on which places may repeat, and the record says the walk is not shortened to a loop with no repeated place. Correct.
3. **Item 3.** The direction is right: balance against a positive pattern implies equal loop products, with no sign condition on the rates. The triangle equivalence needs all six off-diagonal rates positive, as stated.
4. **Item 4.** `rotation_not_balanced_step` assumes balance against a positive π and τ ≠ 0. A real pair turned by the step with b ≠ 0 must then be zero. Since π is arbitrary, "rules out balance against any positive pattern" is exact. On `real_run` see finding 49.
5. **Item 5** (`flowRun_tendsto_any`).
   - The step condition is `τ * ∑ j, k i j < 1`, where `k i j` is the rate from i to j (`netFlow` subtracts `k i j * u i`). So "τ times the rates out of each place below one" and "every place keeps some of what it holds" are accurate.
   - `Connected k` is `∀ i j, ReflTransGen (Linked k) i j` with `Linked k i j := 0 < k i j`. That is reachability along links in the direction of flow (strong connectivity), which is what convergence to a positive pattern needs for a driven law. A one-way chain is "connected" in the loose sense and fails the conclusion (finding 50).
6. **Item 6** (`balanced_periodic_two`).
   - It assumes τ ≥ 0, non-negative rates, a positive balancing π, and `τ * ∑ j, k i j ≤ 1`, so the boundary step is allowed.
   - "Returns" is exact equality `flowRun τ k x n = x` for some n ≥ 1, for any real x. The conclusion is a return after two steps.
   - `oneway_period_three` and `swap3_unbounded` match the prose. Under the theorem's hypotheses, "at the boundary step" is a special case, not a restriction.
7. **Item 7.**
   - `line11_slow_run` and `line12_slow_run` exhibit one exact fading pattern each, for every τ.
   - "No disturbance shrinks more slowly" is the limits line's claim. It is proved by `line11_step_bound` only for 0 ≤ τ ≤ 1/2, and by `line12_step_bound` only for 0 ≤ τ ≤ 1/3. Neither bound is cited in C-050.
   - `line_slowest_differ` compares the two numbers 1 − (3 − √3)τ and 1 − τ for every τ > 0. Beyond those ranges another pattern of each line fades more slowly in size (the factors 1 − 3τ and 1 − (3 + √3)τ grow in magnitude), so "slowest" is not established there (finding 47).
8. **Item 8** (`ring_run`). The exact decomposition at τ = 49/100 holds, and τΣk = 0.98 < 1 lies inside the step condition. Shrinking by 1/50 for one part and by −24/25 for the alternating part makes the alternating part the slowest, as stated.

**Vacuity.** None found. Every hypothesis set I examined is met by one of the module's own examples:
- the triangle for items 1, 3 and 4;
- the swap and the one-way loop for item 6;
- the line and the ring for items 7 and 8.

### Findings (numbering continues from 46)

**47. Should fix. Item 7's "slowest" has an unstated step-size range.**

C-050 line 30 (item 7) and line 53 (limits: "no disturbance shrinks more slowly") need ranges: "no disturbance shrinks more slowly" is proved only for 0 ≤ τ ≤ 1/2 with eases (1, 1) (`line11_step_bound`), and only for 0 ≤ τ ≤ 1/3 with eases (1, 2) (`line12_step_bound`). Neither theorem is cited.

*Correction:* add "for steps up to 1/2 and 1/3 respectively (`line11_step_bound`, `line12_step_bound`)" to item 7 and the limits line. Say that `line_slowest_differ` compares the two named factors at every step, and that it shows them to be the slowest only within those ranges.

**48. Should fix. Two test bullets leave out the hypotheses of the results they invoke.**

- **C-050 line 37** lists "a run that repeats with a period other than one or two (item 6)" among the ways to reject a balanced law. That rests on `balanced_periodic_two`, which needs non-negative rates and τΣk ≤ 1.
  *Correction:* "(item 6; for a law with non-negative rates whose step keeps every place's out-flow at most what it holds)".
- **C-050 line 38**, "a settled state with an empty place", rejects the kind only on connected places with a non-zero total (item 5).
  *Correction:* add "of positive total, on connected places".

**49. Should fix. The driven example "shrinks" only for small steps.**

C-050 line 27 (item 4) says "a driven law on three places whose every disturbance shrinks by real factors". `real_run` holds for every τ, but the factors are 1 − 2τ and 1 − 3τ. They shrink only for 0 < τ < 2/3, and for τ > 1/2 one of them is negative, so that pattern alternates in sign without turning.

*Correction:* "shrinks by real factors (for steps below 2/3), with no turning".

**50. Should fix. "Connected" here means reachable in the direction of flow.**

C-050 line 28 (item 5) and the assumptions block say "the places connected". For a driven law the meaning matters: `Connected` is reachability along positive rates in their own direction. A one-way chain 0 → 1 is linked in the loose sense, yet all of it ends at place 1 and the settled pattern is not positive.

*Correction:* "every place reachable from every other along links in the direction of flow".

**51. Should fix. "Also given by driven laws" needs at least three places.**

- C-050 line 33 (plain words) says "Every settled pattern a balanced law can give … is also given by driven laws".
- C-046 line 34 says "every settled pattern a balanced law gives, item 4's included, is also given by laws that are not balanced".

Both rest on `driveLoop_not_balanced_any`, which needs three distinct places together with non-negative rates and connectivity. On two places every settled state has zero current, so it is balanced.

*Correction:* add "on three or more connected places" in both.

**52. Should fix. The panel brief's Q1 states the cycle test without its step condition.**

PANEL-BRIEF.md line 58 says "cycles that persist reject every first-order law with a fixed field, balanced or not". That holds only under the strict step condition on connected places with non-negative rates. At the boundary step, persistent alternation (balanced) and rotation (driven) are inside the kind, which is C-050's own caution at line 38.

Also, "the first of those tests needs a record of what passes between places" is too strong. C-050 lists two other marks of a driven law: unequal loop products, and a disturbance that turns as it fades.

*Correction:*
- "cycles that persist reject every first-order law with a fixed field, balanced or not, whose step leaves every place some of what it holds (C-046, C-050)".
- "the first of those tests needs a record of what passes between places, or of how a disturbance dies away".

**53. Should fix. The Known law sentence credits convergence to pages that do not contain it.**

C-050 line 59 says: "Item 5 is the Perron–Frobenius convergence of a connected chain that keeps weight at every place (Frobenius 1912, read for C-044)". PRIOR-ART.md cites Frobenius 1912 §7 for the unique positive vector of an irreducible matrix, from pages 456–457, 461 and 464–465. It does not locate convergence there, and the table row for C-046 item 6 credits convergence to "Kolmogorov §2 … ; Frobenius §7" only "in substance".

*Correction:* "The positive settled pattern is Frobenius §7 (read for C-044). Convergence for a law that keeps weight at every place is the standard consequence; it was not located in the pages read."

The rest of the paragraph is fair: Kolmogorov is credited for one direction only, and Schnakenberg is marked "not opened", as PRIOR-ART.md lists him.

**54. Note. One correction is labelled "not in Lean" only in RESULTS.md.**

C-050 line 46 (correction 4): RESULTS.md says this is "elementary and not in Lean", and the record does not. Correction 3 (doubling every ease) is labelled "checked by arithmetic, not in Lean" in the test bullet, but not in the list of corrections. Both are trivially true: doubling every rate at step τ is the same law at step 2τ.

*Correction:* add "(elementary; not in Lean)" to corrections 3 and 4.

**55. Note. "Turns as it fades" is a reading of an exact theorem.**

C-050 line 37 and item 4. `rotation_not_balanced_step` is about an exact real pair that the step turns into each other, which is a non-real eigenvalue. A "disturbance that turns as it fades" in a record is evidence of such a pair only if the record is long and clean enough to fit one. That is a reading, not a theorem. Consider adding "(an exact rotating pair of patterns)" once.

**Clean in Part D.**
- **The two C-046 corrections** are accurate:
  - the test sentence now separates a lasting current, which rejects balance, from a persistent cycle, which rejects the kind under the step condition;
  - the wave line is limited to the step condition.

  They leave C-046 consistent with its item 6, which still claims uniqueness and convergence for balanced laws only.
- **FORMAL-STATEMENT.md.** H6a states connectivity and the step condition. H7 is reworded correctly.
- **The C-050 row of the panel brief** is accurate except for the missing connectivity in its assumption column (part of finding 50).
- **Standing of the words.** Nothing is worded as adopted, as his ruling, or as a claim about the world. C-050 says "No law is chosen here". Nothing touches activation or a held item.

### Part E: recheck of bf5a0593 and a598562a

| # | Status | Evidence |
|---|---|---|
| 30 | closed | C-049 test bullet: "Whether it survives a slowly changing push is not proved here; no theorem in this record is about a supply that changes." Brief Q8 matches. |
| 31 | closed | C-049 item 7: "Among patches that do not soften … A patch that softens is outside this item". The brief's row, its line under the table and Q8 are all limited the same way. STATUS matches. |
| 32 | closed | The brief's row, Q8 and STATUS now say "there are starts on each side … as close to it as one likes". |
| 33 | closed | "any non-negative fixed light". |
| 34 | closed | Item 6 now states the assumed slope identity and that the matrix entries are derived "for the worked example only". |
| 35 | closed | Item 8 now lists s₀ > 0, the continuous branch, q·r < 1, and that the lower state may be silent. |
| 36 | closed | The plain words now say "a place", "can make", and "One patch and one place are proved". |
| 37 | closed | PRIOR-ART.md line 156 has a dated correction: "not to be listed as new … the same rule … in two variables". |
| 38 | closed | Known law: "that a negative determinant marks a saddle is the standard fact about two variables". |
| 39 | closed | FORMAL-STATEMENT B4 and the brief's §2 now say "The tent and the envelope measurement basis …". B4 adds "The third reading is untouched by this", which W-087 supports. |
| 40 | closed | J5 now says "raises it strictly where the leading pattern reaches a patch whose share fell", K4 says "there are starts on each side", and K5 says "For a patch assumed not to soften (r′ ≥ 0)". |
| 41 | closed | D2 now quotes W-082 and W-083 verbatim, marked as parts of longer passages. I checked both against the rows. |
| 42 | closed | The order is declared conceptual, and the import list is added. I checked every import it names against the module headers. Each "Proved from X" that was not an import is reworded. |
| 43 | closed | The smaller choices are added, with "may still be incomplete". |
| 44 | closed | "Most have a test named in their record; E2 does not". |
| 45 | closed | C6 cites `dec-20261110-cast-landing-on-nothing-not-ruled`, and B5 cites both rows. |
| 46 | closed | The extension is now "This session extends that, as its own working rule and not as his words, to every choice above that is a law of change (F1, G3, H4, J2, K1) … What the items marked "Open, his" mean remains his to say". |

**New errors from these corrections: none.** One wording point for the owner: STATUS says the reviewer passed FORMAL-STATEMENT.md "with changes (every quotation verbatim, no standing overstated; eight notes, applied)". My Part C found three "proved" lines that did overstate (finding 40). Write "eight findings, three of them on proved lines that overstated, applied".

### Not checked

- Proof bodies of `BalancedOrDriven.lean` beyond the cited statements, the definitions used, and the two step bounds.
- The pinned `input/` files of the run folder, against the nested session's working copy.
- Tracker export files.

### sha256 at 1036feea

```
d10cac54adec97be97fabdbc5912e08f077bed6e31b55d7e02f89c97c695dc9a  theory/proofs/lean/Obelisk/BalancedOrDriven.lean
6b79ad92ba80d51be08eb39ef14b7df95bd8d74bcb69e0910b98bc0bb220b5d8  theory/proofs/lean/check/BalancedOrDrivenAxioms.lean
1efcccf63ea6a05b0e69daf40fcf21d9c6cdcf8bc4b99e61d78c8d5a993d3d96  theory/conjectures/C-050-balanced-or-driven.md
49fea6df621507a50bb83c1b3c5d88c58a050936dc2fc105b56b3a37cede32f9  theory/conjectures/C-046-expression-on-fixed-places.md
e561d092cb37dc32c0ee26fdfbbff8b9b112c91f65da9ab3f851c79d5395e833  theory/conjectures/C-049-memory-from-the-loop.md
d229701f2853ff945e61cb9ce915029d03bf6b5b540c541e86153c86a0b9b6da  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
0f9a320fbde2f75e8c9079962c5863ffe90a856f3b1077916f4b8135db0576bc  records/runs/20261111-defense-prior-art/PRIOR-ART.md
869870eac87fefa70a899c2e62d65bce6dde8ddd7e0ee506fdd4440de6be1227  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
125f1f97b466eec2dba96daaf432a998a0e5ef3089a213966c52353c1d928653  records/runs/20261112-balanced-or-driven/RESULTS.md
aa598f5f00736cab4e8ba3fb0d7246939d3239401fa15fc5e3968ab4d74b27a5  STATUS.md
6712f752d1f72d1516d27302394cb2a7f0b0787fd8109041fbb5230156ad15f0  theory/conjectures/README.md
```

REVIEW: Part D pass with changes (findings 47 to 55); Part E pass (findings 30 to 46 closed)

## Recheck of db43bb2c (tracker #164, #160, #159)

Agent-written 2026-11-12 by starscream. I rechecked commit `db43bb2c` only against findings 47 to 55; HEAD `a18e29a9` adds only tracker export files. No Lean, approved text or approvals changed. `check_docs.py`: PASS on 949 documents.

### Verdict: pass (findings 47 to 55 closed; two small notes, 56 and 57)

| # | Status | Evidence |
|---|---|---|
| 47 | closed | Item 7 now reads "proved for steps up to 1/2 (eases 1, 1) and up to 1/3 (eases 1, 2); the comparison of the two factors holds at every positive step", and cites both step bounds. The limits line was not changed (note 56). |
| 48 | closed | The period test now names "non-negative rates and the step at or inside the boundary". The empty-place test now says "of positive total", and the bullet lists item 5's conditions. |
| 49 | closed | Item 4 now reads "changes by the real factors 1 − 2τ and 1 − 3τ per step, with no turning at any step size, and so shrinks without turning for steps below 2/3". |
| 50 | closed | Item 5 and the second test bullet now say "every place reachable from every other along links in the direction of flow (a one-way chain does not qualify)". The assumptions block still says "the places connected", which item 5 now defines. |
| 51 | closed | "On three or more connected places" is added to C-050's plain words (with the two-place remark), to C-046 line 34, to the brief's C-050 row, to H6a and to STATUS. |
| 52 | closed | Q1 now reads "provided the step is strictly inside its limit (at the limit itself a balanced law can alternate for ever and an unbalanced one can rotate)". It also says the current test "needs either a record of what passes between places, or a record of how a disturbance dies away". Both match C-050. |
| 53 | closed | The convergence is now "classical … not located in the pages read and is attributed to no source here". Only the positive settled pattern is credited to Frobenius. |
| 54 | closed | Corrections 3 and 4 now say "Elementary; not in Lean". |
| 55 | closed | The first test bullet now reads "in a record this is a reading of two patterns that rotate into each other exactly, which is what the theorem is about". |

**New errors or overstatements: none.** I read every changed line against the theorem it cites. The new claim in Q1 about what happens at the limit is proved by `swap_period_two` and `oneway_period_three` at τ = 1, where τΣk = 1.

**Review-status lines.** They are accurate, apart from one count (note 57):
- C-050: "reviewed at `739f6355` … corrections … not rechecked".
- C-049: "rechecked and found closed at `bf5a0593`".
- FORMAL-STATEMENT: findings 39 to 46 were closed at `a598562a`, and H6a's correction "is not rechecked".
- The STATUS C-050 bullet: "nine notes applied, not rechecked".
- The corrected STATUS sentence says three "proved" lines overstated and that they were since rechecked and found closed.

All of these were true when written. This recheck now closes the C-050, H6a and Q1 corrections, so the lines that say "not rechecked" for them may be updated.

**56. Note. The C-050 limits line still lacks the step ranges.**

C-050 line 53 still says "no disturbance shrinks more slowly" with no range of steps. Item 7 now states the range, so the record is not wrong; but the limits line should say "(for the step ranges in item 7)".

**57. Note. The panel brief's review count is out of date.**

PANEL-BRIEF.md line 3 says "Independently reviewed twice" and then lists three reviews (`55092362`, `8ee78de7`, `739f6355`) with their rechecks.

*Correction:* "Independently reviewed three times", or drop the count.

### sha256 at db43bb2c (unchanged at a18e29a9)

```
5edd835e58a74d5a98ebff2a2a37f2a59d387d1a191bf63ae66532cb6e5ea77e  theory/conjectures/C-050-balanced-or-driven.md
ba995fa8cbf26efb8958a841bbd9aff783eb4f47bfef49c3baf03815f14df262  theory/conjectures/C-046-expression-on-fixed-places.md
42fa91fb5cd4ce6175189e01986a484ee7e846cab03ddd106129909610939994  theory/conjectures/C-049-memory-from-the-loop.md
1e0c296868a0586659b9b23bbc7b89acb865bf6646a1f9065df62085434255d1  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
1f33f3b42964c006ba04e1ec64bf5d5a5eda09f3426728878cac1983f706a9e1  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
2825e9af6d79049d9f574d6947e9e0055a6466f41451033ef0f4b73d98195ea9  STATUS.md
```

RECHECK: pass (findings 47 to 55 closed; notes 56, 57)

## Review of 7799c39f (tracker #165)

Agent-written 2026-11-12 by starscream. Commit `7799c39f`, re-pinned at `ff7d6d06` (HEAD). No approved text, approvals or earlier Lean changed. Notes 56 and 57 were applied in `41de7929`, and I checked both.

### Verdict: pass with changes (findings 58 to 65; none blocking)

The Lean is sound. Each of the ten items matches its theorems, except for five places where the prose drops a hypothesis or presents a reading as a result:
- the general power law in item 1;
- the γ ≥ 1 range of item 7;
- the store test, which needs the loss rate known;
- the "state-dependent share" reading in item 5 and in C-049;
- one quotation of the input that is not verbatim.

### Lean, rebuilt by me

- `lake build Obelisk.RecordSharpenings`: success. It imports `SurfaceLoop`, `CoupledMemory` and `BalancedOrDriven`.
- `lake env lean check/RecordSharpeningsAxioms.lean`: exit 0. It prints 94 × {propext, Classical.choice, Quot.sound} and 29 × {propext}.
- No `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 123 declarations, and the report lists all 123.
- Every cited name exists. The two not defined here, `fixed_unique` and `state_unique`, are in `SurfaceLoop.lean`.

### Checks at ff7d6d06

- `check_proofs.py`: PASS.
- `claims_register.py check --statements`: 75 differences (25 added). The extra one is `added C-051`, as expected.
- `--citations`: PASS.
- `check_docs.py`: PASS on 955 documents.
- `check_research.mjs`: exit 0.
- The count notes (40 modules outside the root, 63 axiom reports) match `OUT_OF_ROOT_MODULES` and `reproduce.sh`.

### Item by item

1. **The three responses.**
   - `answer_response`, `sqResp_response` and `rootResp_response` prove each response is in C-044's `Response` class for γ > 0, but the record does not cite them (finding 58).
   - The closed forms are exact: `answer_lit_iff` gives ε/λ, and `sqResp_lit_iff` gives √(γ²λ² − 1)/λ = √(ε(2 + ε))/λ.
   - The bounds for the third response (`rootResp_lit_bounds`) are ε²/((1 + ε)²λ) ≤ e ≤ ε²/λ, using (γλ)² = (1 + ε)².
   - The general sentence overstates (finding 59).
2. **The ceiling below the switch.** The hypotheses of `below_switch_weighted` are:
   - T ≥ 0 and f ≥ 0;
   - a `Response`;
   - a positive left weighting with wT ≤ λw;
   - γλ < 1;
   - a non-negative fixed point e.

   "Any non-negative driven state" covers f = 0, where the ceiling forces e = 0. The strict form needs some f(x₀) > 0. The one-place form needs λ ≥ 0. In the example, γ = 1 and λ = 999/1000 ("a tenth of a percent below"), f = 1099/9 900 000, the state is 1/100 and is the only positive one, and the ceiling is 1099/9900. The ratio 99/1099 is exact.
3. **The encoding.** `loopM` is the overlap operator of `SurfaceLoop.lean`, the one used by `loopM_quad_mono`, `top_mono` and `top_strict`. So "C-044 item 7's encoding" is right. `loopM_quad_nonneg` needs w·ρ ≥ 0 at every patch, which the prose omits (finding 60).
4. **The diagonal example is inside the class.** `diag_three_states` uses T = the identity (non-negative), the response `answer 2` (in the class by `answer_response`), and no drive. It shows (1, 0), (0, 1) and (1, 1) all at rest.
   - This is consistent with C-044 item 5. `fixed_unique` claims uniqueness only among states positive at every place, and (1, 1) is the only one. `fixed_pos` needs `Irreducible`, which the diagonal fails.
   - "Under the same drive" means no drive at all; "with no drive" would be plainer.
5. **The memory example.** "In the class for no slope" follows: `memEff_not_response` is `∀ γ, ¬ Response memEff γ`.
   - "The class's falling ratio is exactly what forbids a second lit state at one place" is true in one direction. A strictly falling g(y)/y allows at most one positive solution of g(λe)/(λe) = 1/λ. "Exactly what" also implies the class could not exclude it otherwise, and no theorem is cited for this sentence.
   - "The state-dependent share is what lies outside" is a reading (finding 61).
6. **The rate of return** (`store_return_rate`). It is −log((ρ(t) − ρ*)/(ρ(0) − ρ*))/t, which equals κI + λ for every t > 0. The hypotheses are κI + λ > 0, a run of C-045's law under constant light I for t ≥ 0, and a start that is not at rest. "Whatever the uptake constant and whatever the light" needs κI + λ > 0, and the identity is a test only once the loss rate is known (finding 62).
7. **The fold.** The three cases of `fold_below`, `fold_at` and `fold_above` are exhaustive by trichotomy of (γ − 1)² against 4λ/κ, for κ > 0, λ > 0 and γ ≥ 1. Gains below 1 are not covered, though item 7 says "below γ*" (finding 63). "Lit state" and "divide" name stability, which is not proved for the family; the record's limits say so.
8. **The field and balance.**
   - Both example laws are balanced against no pattern but zero (`endsRate_balanced_eq_zero`, `diffRate1_balanced_eq_zero`). That is stronger than "no positive pattern", so it is accurate.
   - `diffRate_balanced` has the rate i → j equal to c·G(Φⱼ − Φᵢ) with c symmetric. Balance against e^{βΦ} needs G(d) = G(−d)e^{βd}, and the direction is right.
   - The theorem's docstring says `driftRate` is the case G(d) = e^{βd/2}, which satisfies the condition. So "C-046 item 4 rests on that ratio" is a fair reading: item 4 is proved for a law that has the ratio. The limits say necessity is not proved, and no line implies it.
9. **Balance as a symmetric table** (`balanced_iff_table_symm`). It holds for every τ ≠ 0 and every k and p, with no sign, connectivity or step condition. `table_zero_symm` shows that τ ≠ 0 is needed.
10. **Readings over time** (`stack_determines_iff`). It says that the stacked readings (C, CA, …, CAⁿ⁻¹), for linear C and A, are injective exactly when only z = 0 has C Aᵏ z = 0 for every k < n. The prose matches. `stack_static` covers the case A = 1 with n ≥ 1.

**Cautions.** The second caution is `lit_looks_driven`: the state 1, the local slope 1/2, and an inferred outside rate of 1/2, all exact. The first and third are marked "Elementary; not in Lean" and are not claimed as proved. Their uses in C-044 and C-047 also cite "C-051, cautions" without claiming a theorem.

**Known law.** The paragraph says plainly that "none of these attributions rests on a source opened for this record", which is honest.

**Vacuity.** None found. Every response is shown to be in the class, every example satisfies its hypotheses, and each general theorem has an instance among the examples.

**Standing of the words.** Nothing is worded as adopted, as his ruling or as a claim about the world. "The responses, rates and constants are examples. None is proposed as the theory's." No response or law is chosen.

### Findings (numbering continues from 57)

**58. Note. Item 1 does not cite the theorems that place the responses in the class.**

C-051 line 22 (item 1) says "All three responses are in C-044's class" but cites none of the theorems that prove it.

*Correction:* add `answer_response`, `sqResp_response` and `rootResp_response` (each for γ > 0) to the item's citation list.

**59. Should fix. The general sentence of item 1 overstates two one-sided bounds.**

C-051 line 22 says: "if the response's ratio g(y)/y falls below γ like the p-th power of y, then the p-th power of λe is proportional to ε". What is proved is two one-sided bounds:
- `lit_pow_ge`: (λe)ᵖ ≥ (ε/λ)/C, if γ − g(y)/y ≤ C·yᵖ for all y > 0;
- `lit_pow_le`: (λe)ᵖ ≤ (ε/λ)/c, if c·yᵖ ≤ γ − g(y)/y on (0, y₀), and only while λe < y₀.

The constants differ, the quantity bounded is ε/λ rather than ε, and the upper bound holds only on a range.

*Correction:* "… then (λe)ᵖ lies between (ε/λ)/C and (ε/λ)/c, where C and c bound the fall from above and below; the upper bound needs λe within the range where the lower fall-off bound holds (`lit_pow_ge`, `lit_pow_le`)."

**60. Should fix. Item 3 omits the sign hypothesis on weights and shares.**

C-051 line 24 (item 3): "the quadratic form is never negative" needs w·ρ ≥ 0 at every patch (`loopM_quad_nonneg`). The "exactly when" form needs w·ρ > 0 (`loopM_quad_eq_zero_iff`).

*Correction:* add "with non-negative weights and shares".

**61. Should fix. "The state-dependent share is what lies outside the class" is stated as a result.**

- C-051 line 26 (item 5): "the state-dependent share is what lies outside it".
- C-049 line 47 (the added limit line): "the ingredient that lies outside the loop record's class (C-044) is the share sent back depending on the state".

What is proved is narrower. The example's effective answer, which composes an in-class answer with the patch's state-dependent rest share, is in the class for no slope. That the share is what puts it outside is a reading, though a natural one.

Also, C-049's line says "the lit state and the divide appear together, at finite size, when the place's gain passes 1 + 2√(λ/κ)". That holds only for κ, λ > 0 and γ ≥ 1, and the names "lit" and "divide" are not proved for the family (C-051's limits say so, C-049's line does not).

*Correction:*
- C-051 item 5: "in this example the effective answer, which folds in the state-dependent share, is outside the class (`memEff_not_response`); that the share is what puts it outside is the reading."
- C-049 line 47: the same wording, plus "(for κ, λ > 0 and gains γ ≥ 1; which state holds what is near it is proved only for C-049's example)".

**62. Should fix. The store test needs the loss rate known independently.**

- C-051 line 30 (item 6): "A test of the store's law that needs neither the uptake constant nor the light".
- C-045 line 32: "A record with steady light that departs from it rejects item 1's law".

The identity (1 − ρ*)·rate = λ is a test only if λ is known independently. Otherwise it merely estimates λ. It also needs κI + λ > 0.

*Correction:*
- C-045 line 32: "With the loss rate known independently, a record with steady light that departs from it rejects item 1's law."
- C-051 item 6: add "the loss rate must be known; κI + λ > 0".

**63. Should fix. Item 7 does not state its gain range.**

C-051 line 31 (item 7): "Below γ* = 1 + 2√(λ/κ) the only resting state is silence." `fold_below` assumes γ ≥ 1, as well as κ > 0 and λ > 0, so gains below 1 are not covered.

*Correction:* add "(for κ, λ > 0 and γ ≥ 1)".

**64. Should fix. A correction quotes the input with words it does not contain.**

C-051 line 51 (correction 2) puts in quotation marks: "the loop's class has no second lit state". No pinned input file contains those words. The nearest is `input/structure-FINDINGS.md` line 35: "The loop records' class cannot by itself produce a sudden jump, frustration or hysteresis, nor a lasting rhythm in continuous time."

Correction 1 also abridges its quotation without marking the cut. The input reads "The collecting law uses the difference of the field between the two ends, so its loops cancel".

*Correction:*
- Correction 2: quote line 35 verbatim and say which part item 4 limits, or drop the quotation marks and call the words a paraphrase.
- Correction 1: mark the cut with "…".

**65. Note. One added C-044 bullet lacks its date mark.**

C-044's added bullet "Below the threshold a driven state has a ceiling …" has no "*added 2026-11-12*" mark, though the other additions carry one. It should also name its hypothesis, as C-051 item 2 does: a positive weighting w with wT ≤ λw.

**Added passages in C-044 to C-049.** Apart from findings 61, 62 and 65, they say only what C-051 proves and leave each record consistent with its own statements:
- C-044's three bullets and one sentence: item 1 is for one place only, and the record still says it is "not proved" for many places.
- C-045's bullet, subject to finding 62.
- C-046's added sentences under the "close to true by construction" limit.
- C-047's two limits additions.
- C-049's added limit line, subject to finding 61.

C-050's two status and range edits (notes 56 and 57) are correct.

### Not checked

- Proof bodies beyond the statements and definitions above.
- The input's remaining candidates, which C-051 lists as not checked.
- Tracker export files.

### sha256 at ff7d6d06

```
ef7f769172721a342a185ef27d036ab50c17ac54c8fdfbe108e3fbb2dbe009e5  theory/proofs/lean/Obelisk/RecordSharpenings.lean
3094cf11ca70e79e582a3dd19376cd023ed8b0c6f88a455fbad29fdf3d4601d3  theory/proofs/lean/check/RecordSharpeningsAxioms.lean
b21f09b39fef244719665fa6c85ea2f65b1080ab991481b5940dc7e3481223b4  theory/conjectures/C-051-sharpenings-of-the-records.md
9d1f4a13a8d6be864c0a42ddb28bed662f042ffd9162ca8fbf3e2717f29f77c7  theory/conjectures/C-044-the-loop.md
48031613ee2f0d25be2c04bd52ac336a17dfd820302eb5efff7e106dde6de9a7  theory/conjectures/C-045-the-interiors-store.md
e02eb8eb7bef4f33a0ae650ee75fe3ab6e04905540a701be24ba98069795101d  theory/conjectures/C-046-expression-on-fixed-places.md
ab82085d6872ce27d4b3d783540ef727136580bd169c99c4d0a05e551e8d2766  theory/conjectures/C-047-what-the-outside-can-learn-of-the-inside.md
a4fcfc5f3f5f1e88c9d79640b9225ddb9e7e591a0e3bb8402dc307450a1d9201  theory/conjectures/C-049-memory-from-the-loop.md
a140b68d5686290cb54cc6eee74693be699a4a744a08f6184db1ec16367c13ac  theory/conjectures/C-050-balanced-or-driven.md
55e65341f6273a347731fc5340cb8736cb58a76baba498280c828e4e69db7490  records/runs/20261112-record-sharpenings/RESULTS.md
```

REVIEW: pass with changes (findings 58 to 65)

## Recheck of 7416e5b9 (tracker #165, #160, #159)

Agent-written 2026-11-12 by starscream. I checked commit `7416e5b9` against findings 58 to 65 and read the new C-051 lines in three other pages. No proof file changed (`git diff --quiet ff7d6d06 7416e5b9 -- theory/proofs`), so I did not rebuild. `check_docs.py`: PASS on 955 documents.

### Verdict: pass (findings 58 to 65 closed; two new should-fix items, 66 and 67, plus note 68)

**Part 1: findings 58 to 65**

| # | Status | Evidence |
|---|---|---|
| 58 | closed | Item 1 now cites `answer_response`, `sqResp_response` and `rootResp_response`, "for γ > 0". |
| 59 | closed | The new wording matches the Lean exactly. In `lit_pow_ge`, (γ − 1/λ)/C ≤ (λe)ᵖ, where γ − 1/λ = ε/λ; the record gives ε/(λC). In `lit_pow_le`, (λe)ᵖ ≤ (γ − 1/λ)/c = ε/(λc), given λe < y₀ and a fall of at least c·yᵖ on (0, y₀). "Fallen below γ by exactly ε/λ at y = λe" is the identity g(λe)/(λe) = 1/λ at a positive state. "Grows as the (1/p)-th power" is offered as the joint reading "where both hold", which is fair for p > 0. |
| 60 | closed | Item 3 now says "with non-negative weights and shares at every patch". |
| 61 | closed | C-051 item 5 and C-049's added line now say "this session's reading … not a theorem". C-049's line adds "κ and λ positive and the place's gain at least 1" and "proved only for the worked example". |
| 62 | closed | C-051 item 6 and C-045's bullet: "only where the loss rate is known independently; otherwise it is a way of measuring the loss rate", with κI + λ > 0 stated. |
| 63 | closed | Item 7 now states κ, λ > 0 and starts at γ = 1. The new parenthesis "for gains between 0 and 1 only silence rests" is proved by `rest_low_gain` (0 ≤ γ ≤ 1, κ > 0, λ > 0), which was already in the module and the axiom report. Naming the two further states is now limited to the worked example. |
| 64 | closed | Both quotations are verbatim from `input/structure-FINDINGS.md`: correction 1 from line 91, and correction 2 from line 35, as a marked part of that sentence. Correction 2's "Read as saying …" labels the reading. |
| 65 | closed | C-044's bullet now carries "*added 2026-11-12*" and "with this record's positive weighting of the places", and says "weighted total". |

No correction introduced a new error.

**Part 2: the new lines in other pages**

- **FORMAL-STATEMENT K5a (line 123):** accurate. It says "positive constants and gain at least 1", states number and place only, and limits stability to the worked example.
- **STATUS C-051 bullet:** accurate. It says "for one place", "where the loss rate is known" and "Its other candidates were not checked". Its review line, "pass with changes, eight notes applied, not rechecked", was true when written; this recheck now closes them.
- **Review-status lines:** accurate. They are in the panel brief ("The C-051 row … has not been reviewed"), FORMAL-STATEMENT ("Rows H6b, J5a and K5a … have not been reviewed") and C-051 ("corrections … not rechecked"). All three can now say "reviewed and rechecked at `7416e5b9`", subject to findings 66 to 68.

**66. Should fix. FORMAL-STATEMENT row J5a calls a bound an exact law.**

FORMAL-STATEMENT.md line 121 (J5a) says: "exact straight-line, square-root and square laws for three responses". Only the first two are exact (`answer_lit_iff`, `sqResp_lit_iff`). For the third response, `rootResp_lit_bounds` gives only bounds, between ε²/((1 + ε)²λ) and ε²/λ.

*Correction:* "exact straight-line and square-root laws, and a square law within bounds, for three responses in J2's class".

**67. Should fix. The panel brief's C-051 row omits that the ratio is only shown sufficient.**

PANEL-BRIEF.md line 52 says: "What balances the field law is a ratio between the two directions along a link, not the field's difference alone." Item 8 proves the ratio sufficient (`diffRate_balanced`, `ratio_balanced`), and proves that the difference form alone is not enough. It does not prove the ratio necessary, and C-051's limits say so. In front of a panel, "what balances" will be heard as the condition. The STATUS bullet has the same wording.

*Correction:* add "(shown sufficient; not shown necessary)" in both.

**68. Note. FORMAL-STATEMENT row H6b states a reading and an overstrong phrase as proved.**

FORMAL-STATEMENT.md line 102 (H6b) says "H5's first case rests on a ratio" under the standing "Proved". "Rests on" is the reading C-051 states. The proved part is that the collecting law has the ratio and that the ratio suffices. Also, "balanced against nothing" should read "balanced against no pattern but zero".

*Correction:* "H5's first case is a law with that ratio (C-051 item 8); …".

### sha256 at 7416e5b9

```
2fc2434771bfb2ad587b376a949394277f9b3edf5a3624d3a2a0e06c70c28179  theory/conjectures/C-051-sharpenings-of-the-records.md
145cffbf7d0651960f56cf7a797780aad2d101de2581daa536db1ad21cb583e9  theory/conjectures/C-044-the-loop.md
f4cb5b2e0cc9dee520f78ff357662c1f4a8f43b1b5599217cd1eef0e49d58ccf  theory/conjectures/C-045-the-interiors-store.md
e65c4fdc07d8c21652138c0f68de18b15651456e5106aa3a2463a35326a6f6b4  theory/conjectures/C-049-memory-from-the-loop.md
ec33e762603386d810560e38a401a26a47103ceaa2831451e42ad53fe9bc778b  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
63f89485926ecd135e6f809859a6b80f3a098eedd261f223d3697e47bc680048  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
2e0c643c13a459fd77442d6d2a1e82ea6ed4bbd85d310af6fd4719813bc423c0  STATUS.md
```

RECHECK: pass (findings 58 to 65 closed; new findings 66, 67 should fix, note 68)

## Review of 09fb770a (tracker #166) and recheck of 0b8715ed

Agent-written 2026-11-12 by starscream. Part A reviews commit `09fb770a`, re-pinned at `5b543b94`. Part B rechecks `0b8715ed` against notes 66 to 68.

- None of these commits changes `CURRENT-POSITION.md` or `APPROVALS.jsonl`, and no earlier Lean changed.
- I built only `Obelisk.WholeSystem`, as asked.
- I ignored the untracked `WaveToFlow`, `ArrivalProfile` and their run folders, which belong to other agents.

### Verdicts

- **Part A (C-052 and WholeSystem): pass with changes (findings 69 to 75).** Finding 69 must be fixed: it is the only item that breaks a check on the committed tree. The Lean itself is sound, and every numbered item is what its theorem proves, with the qualifications below.
- **Part B (recheck of 0b8715ed): pass.** Notes 66 to 68 are closed.

### Part A: Lean and checks

- **Build:** `lake build Obelisk.WholeSystem` succeeds. The module imports Mathlib, `SurfaceBook`, `SurfaceLoop`, `InteriorStore` and `CoupledMemory`.
- **Axioms:** `lake env lean check/WholeSystemAxioms.lean` exits 0. It prints 163 × {propext, Classical.choice, Quot.sound}, 1 × {propext, Quot.sound}, 8 × {propext}, and 11 declarations with no axioms.
- **Gaps:** there is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- **Coverage:** an environment scan finds 183 declarations, and the report lists all 183.
- **Names:** every cited name exists.
- **Small cases:** `small_cases.py` reproduces `small_cases.out` exactly.
- **check_proofs:** on a clean `git archive 5b543b94` it fails with "Broken import in Obelisk/WholeSystem.lean: it" (finding 69).
- **Other checks:**
  - `claims_register.py check --statements` gives 76 differences; the extra one is `added C-052`, as expected.
  - `--citations` passes.
  - `check_docs.py` passes on 961 documents (working tree).
  - `check_research.mjs` exits 0.
  - The count notes are right: 41 modules outside the root, and 64 axiom reports in `reproduce.sh`.

### Part A: item by item

1. **`rest_iff`.**
   - `AtRest` means every store rate `storeRate k (arrivals) λ r σ` is zero and every place rate `τ·(g(return at σ + f) − e)` is zero.
   - The theorem assumes K ≥ 0, hardening, g ≥ 0 and τ x ≠ 0.
   - `restStore` is `Classical.choose` of C-045's existence theorem. Under hardening the resting store is unique (`storeRest_unique`), so "the resting level" is well defined, and the choice is canonical exactly when hardening holds. The equivalence uses this.
   - The record puts hardening in its assumptions block, but item 1 does not say where it is needed. Item 1 also omits τ ≠ 0 and g ≥ 0 (finding 70).
2. **`restStore_lip`.** It gives |restStore I − restStore I'| ≤ (k/λ)|I − I'| under hardening. λ > 0 is part of `Patch`, and k ≥ 0 is assumed. Continuity of the map is proved by `sendMap_continuous`, with responses continuous and hardening; it is not cited.
3. **Least and greatest.**
   - `least_greatest` and its companions are about fixed points of `sendMap`, which are sendings, not states of the whole. Under item 1 a state at rest is a resting sending paired with its stores, and the stores are determined by the sending and are monotone in it. So "resting states" and their ordering carry over to states, but only by combining items 1 and 2. That step is not stated (finding 71).
   - Least and greatest need only `Hyp` (Knaster–Tarski on the box [0, G]), not continuity. The record has this right: continuity is needed only for the iteration.
   - `Hyp` has no sign condition on the drive f. Responses map into [0, G], so the map preserves the box whatever f is.
   - `least_eq_zero` needs `Hyp`, f = 0 and g x 0 = 0, as stated.
4. **`memory_iff` and `greatest_ne_zero_iff`.**
   - `memory_iff`: two distinct fixed sendings exist if and only if least ≠ greatest. By item 1 the same holds for states, since equal sendings give equal stores under hardening. Again this uses item 1 without saying so (finding 71).
   - `greatest_ne_zero_iff`: greatest ≠ 0 if and only if there is some v ≥ 0, v ≠ 0, with v ≤ sendMap v. This tests for memory only when the least is silence (finding 72).
5. **Directions.**
   - `RespectsDirections` requires K x s = 0 and R s x = 0 whenever the directions differ. So it is about the return table as well as the cast. C-041 speaks only to where the cast lands; that the return goes only to places of the patch's own direction is an added assumption (finding 73).
   - `restsEquiv` is an `Equiv` between the whole's fixed sendings and the choices of a fixed sending in every direction, so "one to one" is exact.
   - `card_rests_pow` needs every direction to have exactly n, which matches the wording.
6. **The ledger.**
   - `book` takes the places' supply and loss as free inputs. `own` is 0, and the store loss is booked as λσ/k.
   - `book_balances` is `SurfaceBook.book_balance` applied to a book whose surface line holds by `ring`. For the places, "the total held changes by exactly supply minus losses" is the book's definition, not a fact about the joined system's dynamics.
   - The record's limits say the places enter as given quantities, but item 6's headline does not (finding 74).
   - Booking a store "in the units of what was taken in" divides by k, and `rest_supply_eq_losses` assumes k > 0. Item 6 does not say k > 0.
7. **C-049's case.** `mem_rest_iff` recovers exactly C-049's three states (0, 0), (2/5, 1/2) and (2/3, 3/2), for any τ ≠ 0. `mem_least` is 0 and `mem_greatest` is 3/2, both under `memHyp` with G = 3. Exact.

- **Runs.** The limit is accurate and complete. The statement, the plain words and the tests speak only of resting states, and item 3's iteration is said to be of the map. One phrase in the tests is at the edge: "any record of a resting system must lie between" (finding 75).
- **Known law.** The paragraph is honest: "None of these attributions rests on a source opened for this record". Knaster–Tarski, Kleene and Kamke–Müller are correctly named, and the theorem not proved is said to be not proved.
- **Vacuity.** None found.
  - `Hyp` is met by `memHyp`.
  - The clamps at zero (`max I 0` in `restStore` and `sentBack`, and `answer` at zero for negative arguments) are inactive at every fixed point. Fixed points have e ≥ 0 because g ≥ 0, and K ≥ 0, so arrivals are non-negative. No statement becomes trivial through a clamp.
- **Wording.** Nothing is worded as adopted, as his ruling, as a claim about the world, or as choosing a law.

### Findings (numbering continues from 68)

**69. Must fix. A docstring line breaks `check_proofs.py` on the committed tree.**

`theory/proofs/lean/Obelisk/WholeSystem.lean` line 14 begins `import it): build it with …`, a continuation line of the module docstring. `check_proofs.py` reads it as an import statement. On a clean export of `5b543b94` it fails with "Broken import in Obelisk/WholeSystem.lean: it" (1 proof-structure error). The lead's note blamed every failure on the untracked files, but this one is in the commit.

The untracked `ArrivalProfile.lean` has the same line at its line 12, so it will fail the same way when committed.

*Correction:* re-wrap the sentence so that no docstring line begins with `import`, for example "(`Obelisk.lean` does not import it)" kept on one line. Tell the `ArrivalProfile` owner too. This changes a comment only, so no proof changes.

**70. Should fix. Item 1 omits where hardening is needed, and two hypotheses.**

C-052 line 22 (item 1) should say that hardening is what makes each store's resting level unique, so that "its resting level" is well defined; the Lean picks it by choice from C-045's existence theorem. It should also state that every place's relaxation rate is non-zero, and that responses are non-negative.

*Correction:* "Under hardening (each store then has one resting level for its arrivals), with non-negative responses and every place relaxing at a non-zero rate, a state of the whole … is at rest exactly when …".

**71. Should fix. Items 3 and 4 are proved for sendings; stating them for whole states uses item 1.**

C-052 lines 24 and 25 (items 3 and 4) speak of "resting states" of the whole. The theorems are about fixed sendings. The step to states is item 1 together with uniqueness of the store under hardening: each resting sending has exactly one set of stores, and those stores rise with it.

*Correction:* add one sentence after item 3: "By item 1, under hardening each resting sending pattern determines its stores, so these statements about sendings hold for whole states."

**72. Should fix. The memory test is stated for the greatest state, without the condition that makes it a memory test.**

- C-052 line 30 (plain words): "whether they do can be tested by one question: is there any pattern of sending that the whole round trip returns undiminished".
- C-052 line 34 (tests): "Item 4 turns 'does the system have memory' into a condition that can be checked on the round trip".

`greatest_ne_zero_iff` characterises the loudest state not being silence. That equals "the two differ" (memory) only when the quietest is silence, that is, with no drive and responses that are zero at zero (`least_eq_zero`). With a drive, the least may be non-zero, and the question then does not decide memory. The question also concerns the whole map (round trip, responses and drive), not the round trip alone.

*Correction:* "With no drive and responses silent at zero (so the quietest state is silence), whether there is memory can be tested by one question: is there a non-zero pattern of sending that the whole loop, round trip and responses together, returns at least as large as itself at every place." Make the same change in the tests bullet.

**73. Should fix. Direction independence is credited to C-041, which covers only half the hypothesis.**

- C-052 line 30 (plain words): "because directions round the cone share no surface (C-041), each direction can rest in its own state independently".
- C-052 line 35 (tests): "under the cast's geometry, the resting state in one direction says nothing about the state in another".

`RespectsDirections` also requires that what a patch sends back returns only to places of its own direction. C-041 says nothing about the return table. "Says nothing about" also overreads a count of combinations: which combinations last is not proved, and the limits say so.

*Correction:* "if, as C-041 gives for the cast, sendings reach only patches of their own direction, and if what is sent back also returns only within its direction (an assumption), the resting states combine freely across directions." In the tests: "every combination of directions' resting states is a resting state of the whole; which of them last is not proved."

**74. Should fix. Item 6's headline does not say the places' terms are inputs.**

C-052 line 27 (item 6), "The ledger balances for the joined system", should say in the item itself that the places' supply and loss are free inputs. For the places the balance is the book's definition; the stores' part follows from the encoding. It should also state k > 0 where stores are "booked in the units of what was taken in".

*Correction:* "With each store booked in the units of what was taken in (uptake rate positive), and the places' supply and loss entered as given quantities, …".

**75. Note. The last test bullet treats an observed resting state as one of the encoding's.**

C-052 line 36: "any record of a resting system must lie between" the two reference states. A record that departs from the two states contradicts the whole encoding (its tables, bounded responses and store law), not only "the hardening assumption or the monotone answer". Also, "a record of a resting system" assumes the record is at one of the encoding's resting states, which nothing about runs supports.

*Correction:* "… contradicts some assumption of the encoding (tables, store law, hardening, monotone bounded answers)".

### Part B: recheck of 0b8715ed

| Note | Status | Evidence |
|---|---|---|
| 66 | closed | J5a now reads "an exact straight-line law and an exact square-root law for two responses … and a square law, between two bounds, for a third". |
| 67 | closed | The panel brief's C-051 row and the STATUS bullet both now say "(shown sufficient; not shown necessary)", and "the field acting through its difference alone is not". |
| 68 | closed | H6b now reads "is enough … and H5's first case has that ratio", "balanced against no pattern but zero", and "That H5's first case 'rests on' the ratio is this session's reading". |

The review-status lines in the panel brief and FORMAL-STATEMENT ("corrected; that correction is not rechecked") were accurate when written. No new error.

### sha256 at 5b543b94

```
783c05a95ad2557d5ff828896086af5361fe5bd88fd5c1c96d42906748840496  theory/proofs/lean/Obelisk/WholeSystem.lean
d1730bdf0288f5ac0a2249ce7e52f30397ed9f89982e848acba1a71ec6ece702  theory/proofs/lean/check/WholeSystemAxioms.lean
bcefc4aa5ec33b0dd7e01054ef1431d93e8c6719ec50ab2a90ee443482324fd3  theory/conjectures/C-052-the-whole-system-at-rest.md
3cea88d184eb1a428822461391e39ccafaf5ba0fddc1dfdd1f05ff63df974f8d  records/runs/20261112-whole-system/RESULTS.md
81c8fb9b4e0487b1229a2efd220f6cd3ce2b88de204614ac38bd2000ee06fe89  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
e1e1597d7b4a6aa7d7277816a6f7070e798d52681d92f832c8a8eabccd4374fa  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
7653a2886cc5cfdd59d20aa9ae854276096f457d37934b53615154c47383d864  STATUS.md
```

REVIEW: Part A pass with changes (findings 69 to 75; must fix 69); Part B pass (notes 66 to 68 closed)

## Review of 75b520d8 (tracker #168) and recheck of C-052 (tracker #166)

Agent-written 2026-11-12 by starscream. Commit `75b520d8`, re-pinned at `f0717439`. I built only `Obelisk.WaveToFlow` and `Obelisk.WholeSystem`, and ignored the untracked `ArrivalProfile`. Nothing in these commits changes `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **Part F (C-053 and WaveToFlow): pass with changes (findings 76 to 81; none blocking).** The Lean is sound. Every numbered item is what its theorem proves, apart from the wording of item 4's condition.
- **Part F's surrounding prose overreaches in places:**
  - the picture and the plain words say "the same settled pattern" without the condition that makes it true;
  - the picture says "settles evenly", which is not proved;
  - the memory test reads more into agreement in a record than is proved;
  - one listed correction misstates the brief.
- **Part G (recheck of C-052): pass.** Findings 69 to 75 are closed.

### Checks

- **WaveToFlow:**
  - `lake build Obelisk.WaveToFlow` succeeds. The module imports `FieldWave` and `BalancedOrDriven`.
  - `lake env lean check/WaveToFlowAxioms.lean` exits 0. It prints 75 × {propext, Classical.choice, Quot.sound}, 54 × {propext, Quot.sound}, 22 × {propext}, and 1 declaration with no axioms.
  - There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
  - An environment scan finds 151 declarations; the report lists those 151 plus `lazyWalk.eq_def`, which the report itself generates on demand. That explains the record's 152, and it is harmless.
- **WholeSystem:** `lake build Obelisk.WholeSystem` still succeeds.
- **On a clean `git archive f0717439`:**
  - `check_proofs.py` passes, so finding 69 is fixed.
  - `--statements` gives 77 differences; the extra one is `added C-053`, as expected.
  - `--citations` passes.
  - The archive lists 42 modules outside the root and 65 axiom reports, matching the count notes.
- **Working tree:**
  - `check_docs.py` passes on 962 documents.
  - `check_research.mjs` exits 0.
  - `WaveToFlow-explore.py` runs offline. It shows the lazy and non-lazy limits agreeing with the profile share in its five-place case, which is evidence, not proof.

### Part F: item by item

1. **Closed law.** `ClosedLaw` is "any two states with the same totals at every place have the same totals one step later", so "any closed one-step law at all" is exactly the definition. The converse needs N ≥ 1, which is "two or more places". The single-place counterexample shows the totals there are always kept: with no turning, the total stays put and the closed law holds, yet aR + aL = 0 ≠ 1.
2. **The flow step.** It is `DriftDiffusion.flowStep 1 (nmRate N aR aL)` on `Fin (N + 1)`: step size 1, rate aL(x) to the right neighbour and aR(x) to the left.
   - `nm_out_inner` shows that 1 · Σ rates = 1 at inner places, which is the boundary step.
   - `nm_out_zero` and `nm_out_last` (N > 0) show the ends send out aL(0) and aR(N), keeping aR(0) and aL(N).
   - The record states all of this correctly.
3. **Balance and the settled total.**
   - `nm_balanced` needs no memory and aR > 0. `nmProfile_pos` and `flow_settled_iff` also need aL > 0, so "no chance 0 or 1" (equivalent under no memory) covers all three.
   - `settled_occ_eq_profile` gives occ u x = u.1(0) · nmProfile(x) for every settled walk state, assuming only aR > 0. So the settled total equals the pattern up to the multiple u.1(0). Correct.
4. **With a field.**
   - `FieldTurning` is odds(x) = exp(β(Φ(x+1) − Φ(x))) for x ≤ N, which is C-048 item 4's form, using the boundary value Φ(N+1).
   - "The sum of the field's pattern at a place and at the next place" is `fieldTotal` = exp(βΦ(x)) + exp(βΦ(x+1)).
   - `field_nm_balanced` needs no positivity hypothesis.
   - `straight_field_drift` gives `driftRate` with neighbour links of strength 1/(e^{s/2} + e^{−s/2}) = 1/(2 cosh(s/2)), under β(Φ(x+1) − Φ(x)) = s for every x ≤ N, boundary value included. Correct.
   - The condition in `field_nm_balanced_exp_iff` is worded loosely (finding 76).
5. **Ends and laziness.**
   - `parity_alternates` assumes no memory, aR(0) = 0 and aL(N) = 0, and a start supported on one parity.
   - `parity_not_tendsto` assumes the same and a single unit at one place. It proves that the totals do not converge at every place. "Never settles" is proved in that sense, and only from a single unit, although the prose says "an amount" (finding 80).
   - The hypotheses cannot all hold when N = 0: no memory together with aR(0) = aL(0) = 0 is a contradiction. They can hold for N ≥ 1.
   - `end_keeps` (N > 0, everything at place 0) and `two_places_settle` are exact.
   - `lazy_tendsto` assumes no memory, every chance strictly between 0 and 1, and 0 < s < 1. Every run converges at every place to (its total / the profile's total) × profile. Correct. "Strictly inside the step condition" follows from `occ_lazyWalk_eq_flowRun` (step 1 − s).
6. **The mixture.**
   - `memory_mix` is per step and holds for any chances and any k ≠ 1. `occ_memory_mix` adds the hypothesis that the memory share is the same at every place.
   - "The same bias" means the rescaled chances aR/(1 − k) and aL/(1 − k), which keep the ratio aL/aR.
   - `uniform_closed_iff` says that, for N ≥ 1 and equal chances a everywhere, the closed law holds exactly when a = 1/2.
   - "The only point on that line" is covered for non-equal chances too, by item 1's converse (`noMemory_of_closedLaw`, N ≥ 1). So it does not overreach, but it needs "on two or more places".

**Vacuity.** None found. The alternation hypotheses are unsatisfiable only at N = 0, where the result says nothing. Every other hypothesis set has an instance among the small cases.

**Known law.** Honest: "No source was opened for this record". Goldstein and Kac are marked not opened.

**Wording.** Nothing is worded as adopted, as his ruling, as a claim about the world, or as choosing a law. "It chooses neither and adopts nothing."

### Findings (numbering continues from 75)

**76. Should fix. Item 4 and a test bullet give a global condition as a local one, and miss the case β = 0.**

- C-053 line 27 (item 4): "balanced against the field's own pattern exp(βΦ) … exactly where the field is straight".
- C-053 line 37 (tests): "the field's own pattern only where the field is straight".

`field_nm_balanced_exp_iff` gives a single global condition: β(Φ(x+2) − Φ(x+1)) = β(Φ(x+1) − Φ(x)) for every x < N, including the boundary value Φ(N+1). Balance against a pattern is a property of the whole law, not of a place, so "where" misreads it. At β = 0 the condition holds for every field.

*Correction:* "… exactly when β times the field's step is the same on every pair of consecutive links, the boundary value included; for β ≠ 0, exactly when the field is straight along the whole line."

**77. Should fix. "The same settled pattern" holds only when the turning odds are kept, and "settles evenly" is not proved.**

- C-053 line 18 (picture): "It does not change the pattern."
- C-053 line 31 (plain words): "the wave with the memory of direction taken out, exactly, and with the same settled pattern".

The settled heading amounts of C-048's walk depend only on the turning odds (1 − aR)/(1 − aL). Taking the memory out keeps the settled pattern only if those odds are kept. That is so in the picture, where the odds are 1 throughout, and with a field acting through the odds (item 4). It is not so for item 6's rescaling, which keeps the ratio aL/aR instead and so changes the odds; the record's own limits say they "differ".

Also, the picture's "and settles evenly" for three places is convergence of the non-lazy walk with an end keeping a share. The limits say that is not proved ("it does in the small cases computed").

*Correction:*
- Picture: "… and in the computed case settles evenly (convergence without laziness is not proved). With the turning odds kept, taking the memory out does not change the settled pattern."
- Plain words: "… and, with the turning odds kept, the same settled pattern".

**78. Should fix. The memory test claims more than records can show.**

C-053 line 35 (tests): "if the totals at one step determine the totals at the next, there is none". Item 1's "no memory" follows from `ClosedLaw`, which quantifies over every state. A record shows a few states. Agreement among them does not establish the closed law. Only a counterexample decides: two states with equal totals that go on differently show memory.

*Correction:* "… if two records with the same totals go on differently, there is memory of direction; agreement in the records seen is consistent with no memory but does not prove it."

**79. Should fix. "Settle to the same thing" speaks of settling, which is proved only for the lazy walk.**

C-053 line 36 (tests): "with a field, both settle to the same thing". What is proved is that the two laws have the same settled states (items 3 and 4). Convergence is proved only for the lazy walk (`lazy_tendsto`).

*Correction:* "both have the same settled states".

**80. Note. Item 5's "never settles" is proved only from a single unit.**

C-053 item 5 says "an amount that starts on places of one parity … never settles". `parity_alternates` holds for any such start. `parity_not_tendsto`, the "never settles" part, is proved only from a single unit at one place.

*Correction:* "(proved from a single unit at one place)".

**81. Should fix. Correction 1 misstates the brief.**

C-053 line 41 (correction 1): "The brief said a first-order law for the totals forces no memory." The brief's statement 1 asked it as a question: "Conversely, if the totals obey a first-order law for every state (a closed one-step law), is aR + aL = 1 forced? Prove or give the counterexample". Correction 2 is fair: the brief's statement 5 does say "Because every place sends out everything, a run … alternates … for ever".

*Correction:* "The brief asked whether a closed law for the totals forces no memory: it does on two or more places, and not on one."

### Part G: recheck of C-052 (findings 69 to 75)

| # | Status | Evidence |
|---|---|---|
| 69 | closed | `WholeSystem.lean` now reads "(not imported by `Obelisk.lean`)", and no line begins with `import`. `check_proofs.py` passes on a clean archive of `f0717439`, and the module still builds. |
| 70 | closed | Item 1 now says "'At rest' means every store's rate and every place's rate is zero, with places relaxing … at a non-zero rate; the resting level … which hardening makes unique; and the responses are taken non-negative". |
| 71 | closed | Item 3 now says "These statements, and item 4's, are proved for the sendings; by item 1 each fixed sending is a resting state of the whole …". |
| 72 | closed | The plain words and the first test bullet now say "When the quietest is silence (no drive, and places that answer nothing to nothing)". |
| 73 | closed | Both now say "if neither what is cast nor what is sent back crosses between directions … that what a patch sends back returns only within its own direction is an added assumption. Which of those combinations last is not proved", and the bullet reads "every combination … is a resting state". |
| 74 | closed | Item 6 now says "(which needs each store's uptake constant to be positive)" and "For the places this balance is by construction". |
| 75 | closed | "contradicts the encoding's assumptions taken together …". |

The C-052 review line ("the corrections … have not been rechecked") was accurate when written. It can now say "rechecked and found closed at `75b520d8`". No new error.

### sha256 at f0717439

```
5efc8503a14df49eebeb51a0cd80394291265aab44762545f206dc362b0406c0  theory/proofs/lean/Obelisk/WaveToFlow.lean
2339254d73e5ae2a5fb137ed4826f30fc7ecc7801b38075c1e3b4190914cd9e7  theory/proofs/lean/check/WaveToFlowAxioms.lean
28bfdb50ee9e1dc3b1d765e05f1aced7f5b4ab36e11d54b02c28dec7f88b45bf  theory/conjectures/C-053-the-wave-and-the-first-order-law-joined.md
75687ed8681a7ca617737cdb7e6fe5dcda4d372140983d2b64b68a14961c95dc  records/runs/20261112-wave-to-flow/RESULTS.md
6d9ad04927f3a17e1c2795c9919469dfc5dfa8243d5ec985020a93b0b0545288  theory/conjectures/C-052-the-whole-system-at-rest.md
2dc53368f7e4ea866ac9d1299ab7e31569f22a33f25f6f15c6af87d976ff9d66  theory/proofs/lean/Obelisk/WholeSystem.lean
```

REVIEW: Part F pass with changes (findings 76 to 81); Part G pass (findings 69 to 75 closed)

## Review of 35b84ba5 (tracker #167) and recheck of C-053 (tracker #168)

Agent-written 2026-11-12 by starscream. Commit `35b84ba5`, re-pinned at `d5b01b11`. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **Part H (C-054 and ArrivalProfile): pass with changes (findings 82 to 88; none blocking).** The Lean is sound, and the numbered items match their theorems. The prose overreaches in three places:
  - the plain words say what is proved for sharp casting as if it held for every medium;
  - "artefact" is stronger than what is shown;
  - correction 2 states a numerical finding as fact.
- **Part I (recheck of C-053): pass.** Findings 76 to 81 are closed. C-052's review line now reads "rechecked and found closed at `75b520d8`".

### Checks

- **ArrivalProfile:**
  - `lake build Obelisk.ArrivalProfile` succeeds. The module imports `CastGeometry`, `InteriorStore` and `MediumWalk`.
  - `lake env lean check/ArrivalProfileAxioms.lean` exits 0. It prints 96 × {propext, Classical.choice, Quot.sound}, 11 × {propext, Quot.sound}, 34 × {propext}, and 1 declaration with no axioms.
  - There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
  - An environment scan finds 142 declarations, and the report lists all 142.
- **`check_proofs.py`** passes on a clean `git archive d5b01b11` and in the working tree.
- **`claims_register.py`:**
  - `--statements` gives 78 differences. The extra one is `added C-054`, as expected.
  - `--citations` passes.
- **Count notes:** 43 modules outside the root, and 66 axiom reports in `reproduce.sh`. Both match.
- **Docs and research:** `check_docs.py` passes on 964 documents, and `check_research.mjs` exits 0.
- **Numerics:** `numerics/num.py` and `numerics/walk.py` run offline. Their output matches the stored files except in the last two digits of floating-point values.

### Part H: item by item

1. **Sharp casting.**
   - `sharpArrival p S` is p·vol(downSet S) + (1 − p)·vol(acrossSet S), where volume is Lebesgue area on `region` (the triangle r ≤ 1, h ≤ 1, r + h ≥ 1). It is the area measure on the places, pushed forward by the two cast-point maps (down point at radius r, across point at radius 1 − h).
   - `sharp_arrival` shows that this measure has density p·ρ + (1 − p)(1 − ρ) on [0, 1], for 0 ≤ p ≤ 1 and every measurable S. So "arrival per unit of ρ" is exactly that density.
   - `law_iff_region` shows that `RightAngleLaw.Law` (both arms land) holds exactly on `region`.
2. **Even smearing.**
   - `smearArrival ρ` is ∫_{r∈[ρ,1]} ∫_{h∈[1−ρ,1]} 1/(r + h − 1). The strip of a place runs in ρ from its across point 1 − h to its down point r, so it has length d = r + h − 1. Spreading the place's sending evenly gives density 1/d on it. The places that light ρ are r ≥ ρ, h ≥ 1 − ρ (C-041 item 4). The encoding is therefore faithful.
   - The closed form holds for 0 ≤ ρ ≤ 1. `smear_max` gives "greatest exactly at mid-height" strictly: the value is ≤ ln 2, with equality if and only if ρ = 1/2.
   - The ends, positivity, symmetry and strict concavity each have their theorem.
3. **Totals.** Both totals are the total sent, the area of the triangle, 1/2. Sharp casting gets it from the measure; smearing gets it as ∫ of the density, with each place's spread mass 1 (`smear_kernel_mass`). So they are totals of the same thing, and "computed on both sides" is said.
4. **The contrast and the lattice.**
   - `contrast` is exactly as stated.
   - On the lattice, site 0 is A and site n is the rim. Each place sends pD + pX. `latticeArrival_A` gives pX·Σ_{i<n}(1 − a)^i, and `latticeArrival_rim` gives pD·Σ_{j<n}(1 − a)^j.
   - The `_bounded` theorems give ≤ pX/a and ≤ pD/a for 0 < a ≤ 1 and non-negative shares, for every n. So "below a fixed bound however fine the lattice" is what they say.
   - "With no switching it grows" follows from the exact sums at a = 0, giving pX·n. These are raw amounts in a lattice whose places number about n²/2 (finding 85).
5. **Resting hardness.** `plainRest_strictMonoOn` and `plainRest_concaveOn` hold on I ≥ 0 for κ > 0 and λ > 0. The record does not state that sign condition (finding 86).
   - `restSmear_ends` holds for any κ and λ. The other dome properties need κ > 0 and λ > 0.
   - `restSharp_strictMono` needs 1/2 < p ≤ 1.
6. **Round the axis.**
   - "Uniform in volume" is the weight r on `region`. "Per unit area" divides by `ringArea ρ = √2·ρ`, per unit angle.
   - `across_perArea_unbounded` (p < 1) and `smear3_perArea_at_A`, with limit 1/√2, are both limits from the right at 0 (`𝓝[>] 0`), as stated.
   - `total3_down` gives 1/3. `total3_across` equates the across total with ∫(1 − ρ²)/2, which is 1/3. Correct.

**Vacuity.** None found. Every set of hypotheses has an instance.

**Standing of the words.**
- Nothing gives a meaning to the 45° angle. The record says it gives none.
- Nothing is read as activation.
- Nothing claims that expression is uniform: "an example that isolates the geometry, not a claim about expression".
- Nothing is adopted, and no law is chosen.

**Known law.** Honest. The toric-geometry remark is flagged "unverified and … not relied on".

### Findings (numbering continues from 81)

**82. Should fix. The plain words state for every medium what is proved only under sharp casting.**

C-054 line 34 says: "Round the axis there is little surface near A and a great many places that cast across toward it, so per unit of surface the region near A receives the most, not the least."

- **Sharp casting with any share across:** proved. Arrival per area grows without bound toward A (`across_perArea_unbounded`).
- **Even smearing:** what is proved is only that arrival per area tends to 1/√2 at A, not to zero. The record's own limits say it peaks numerically near ρ ≈ 0.17, so A does not receive the most under smearing.

*Correction:* "… so per unit of surface A is no longer starved: under sharp casting with any share across, arrival per area grows without bound toward A; under even smearing it tends to a positive value at A (and peaks, numerically, near ρ ≈ 0.17)."

**83. Should fix. "That picture is an artefact of the slice" is too strong.**

C-054 line 34. The half-plane profile is a correct consequence of one way of counting: places uniform in the slice, and arrival per unit of ρ. The record's next sentence says which way of counting applies "the theory has not said". Calling one count an artefact contradicts that sentence.

*Correction:* "That picture depends on counting in the slice."

**84. Should fix. Item 6's title and the third test bullet claim more than the theorems show.**

- C-054 line 32 (item 6), "The dome does not survive". What is proved is that per-area arrival does not vanish at A (smearing), or is unbounded there (sharp casting). Where its peak lies is numerical. That the per-area resting hardness keeps no dome is argued, not proved, as the limits say.
- C-054 line 40 (tests), "a dome on one count and a peak toward A on the other". The peak toward A under smearing is numerical.

*Correction:* item 6's title becomes "The dome does not survive at A". The tests bullet becomes "… and, on the other, an arrival that does not vanish at A (with its peak, numerically, near A)".

**85. Should fix. Item 4 needs one sentence saying what the lattice amounts are.**

C-054 line 27 (item 4). The lattice amounts are raw: each place sends pD + pX, and the number of places grows with n². So "stays below a fixed bound however fine the lattice" means that A's share of the total vanishes as the lattice refines when a > 0. With a = 0 it stays a fixed share, matching sharp casting.

*Correction:* add "(raw amounts, each place sending pD + pX; relative to the total sent, what reaches A vanishes as the lattice refines when a > 0)".

**86. Note. Item 5 omits the sign condition its theorems need.**

C-054 item 5 should state κ > 0 and λ > 0, which every monotonicity and dome theorem in it assumes.

**87. Should fix. Correction 2 states a numerical finding as fact.**

C-054 line 45 (correction 2): "at a departure of four steps no single switching chance spreads a place's sending evenly". The only support is the numerical search in `RESULTS.md` line 50 ("best attempt 0.200, 0.194, 0.212, …"). There is no theorem. The sentence after it labels the tent as numerical; this one is not labelled.

*Correction:* "(computed numerically, not proved)". Correction 1 is fair as a caution: the brief's statement 3 says smearing "vanishes at both" within the half-plane, and the record shows that this changes round the axis. Correction 3 is fair.

**88. Note. The first test bullet ignores the walk's own behaviour at the ends.**

C-054 line 38: "arrivals at the very top and the very rim are the mark of sharp casting; their absence is the mark of smearing". By item 4, C-042's own walk with any switching also sends a vanishing share to the ends. And sharp casting with p = 1 or p = 0 leaves one end empty. So absence at both ends marks smearing or switching, and presence at both marks sharp casting with 0 < p < 1.

*Correction:* say so.

### Part I: recheck of C-053

| # | Status | Evidence |
|---|---|---|
| 76 | closed | Item 4: "exactly when β times the field's step is the same along the whole line: a straight field, or no coupling to the field at all (β = 0). That is one condition on the whole line". The third test bullet says "only when the field is straight along the whole line", without the β = 0 case. That is acceptable, since β = 0 makes the pattern constant. |
| 77 | closed | The picture now says "in this small case computed onward it approaches an even spread (that such a walk converges is not proved in general)" and "For given turning chances that carry no memory … the two have the same settled states". The plain words now say "for the same turning chances". A limits sentence was added on item 6's mixture. |
| 78 | closed | "a one-sided test … only a counterexample decides". |
| 79 | closed | "both have the same settled states". |
| 80 | closed | "started from a single unit at one place, the totals then do not converge". |
| 81 | closed | "The brief asked whether …". |

- **Item 3's hypotheses.** These are now stated. One small conservatism: the record says the settled-state statement needs aL > 0 too. `settled_occ_eq_profile` needs only aR > 0, while `flow_settled_iff` and positivity need both. That is harmless.
- **C-053's review line** ("not rechecked") was accurate when written. It can now say "rechecked and found closed at `35b84ba5`".
- **C-052's review line** reads "rechecked and found closed at `75b520d8`". Confirmed.
- **No new error.**

### sha256 at d5b01b11

```
590ff2729c7d713723aa9722cd23e256ff88cc08f5fd8d33e191729e3ea59f57  theory/proofs/lean/Obelisk/ArrivalProfile.lean
ce45ac66f458b440ebc1f6fbe7ba2a17b0b93c4fcb597bc1cda629317e269a51  theory/proofs/lean/check/ArrivalProfileAxioms.lean
83d7cc65d1622d8026d03ad9567e57cc7ccd61f34d608238bb3d482f132c2f99  theory/conjectures/C-054-where-the-cast-lands.md
40714b24711278b13a06ab06845ad3049f90ed19331caed5f692db603a792dff  records/runs/20261112-arrival-profile/RESULTS.md
1c6f59f481548de85f98c4f04ffc98932e38516fa0816dfbf82797c4be1fabc4  theory/conjectures/C-053-the-wave-and-the-first-order-law-joined.md
566d8916d631c126540510a023eb6007fbc15eb3dddf6c37838ca0b363f2a237  theory/conjectures/C-052-the-whole-system-at-rest.md
```

REVIEW: Part H pass with changes (findings 82 to 88); Part I pass (findings 76 to 81 closed)

## Recheck of ac70eed9 (tracker #167, #166, #168, #160, #159)

Agent-written 2026-11-12 by starscream. No Lean changed in this commit, so I did not rebuild. `check_proofs.py` passes in the working tree and `check_docs.py` passes on 964 documents.

### Verdict: pass (findings 82 to 88 closed or accepted; new findings 89 and 90 should fix, note 91)

**Part 1: findings 82 to 88 in C-054**

| # | Status | Evidence |
|---|---|---|
| 82 | closed | The plain words now say: "Under sharp casting with any share going across, arrival per unit of surface grows without bound toward A. Under even smearing it no longer vanishes at A … where it is then greatest is computed numerically (near ρ ≈ 0.17), not proved." |
| 83 | closed | "That is a correct result of one way of counting." |
| 84 | closed | Item 6 is now titled "Arrivals no longer vanish at A". The third test bullet now reads "arrivals that do not vanish at A". |
| 85 | closed, small remnant | Item 4 now says "in raw amounts per site … however many sites the lattice has". "With each place sending one unit" holds only if pD + pX = 1, which the theorems do not assume; "each place sending pD + pX" would be exact. Accepted. |
| 86 | closed | "with the uptake constant κ and the loss rate λ both positive … arrivals I ≥ 0". |
| 87 | closed | Correction 2 now reads "appears not to be … computed numerically, and not proved". Correction 1 now says "flat-slice count". |
| 88 | closed in part; see finding 89 | The first bullet now says absence at the ends "does not single out even smearing". |

C-053's review line now reads "rechecked and found closed at `35b84ba5`". Confirmed.

**89. Should fix. The first test bullet of C-054 measures sharp casting and the walk in different units.**

C-054 line 38: "arrivals at the very top and the very rim are the mark of sharp casting. Their absence does not single out even smearing: C-042's own walk with any switching also leaves a bounded amount at the two ends however fine the lattice."

The first sentence is about the continuum density, which is non-zero at both ends for 0 < p < 1. The second is about raw lattice amounts. In raw amounts the walk's "bounded amount" is not zero. So read literally, the walk also has "arrivals at the very top and the very rim", and that would be "the mark of sharp casting". The comparison has to be made relative to the total sent.

*Correction:* "… a share of the total sent that stays at the very top and the very rim as the count is refined is the mark of sharp casting (with 0 < p < 1). A share that vanishes there does not single out even smearing: C-042's own walk with any switching also sends a vanishing share to the two ends (item 4)."

**Part 2: the new lines in other pages**

- **Panel brief §4, rows C-052 to C-054:** accurate. Each keeps its limits:
  - C-052: resting states only, "nothing is proved about runs in time, or about which resting states last", softening not covered.
  - C-053: "on two or more places conversely", and the same settled states for the same turning chances.
  - C-054: flat-slice against round-the-axis counts; uniform sending and the media are examples.
- **Question 6's added sentence:** accurate. "It gives the angle no meaning."
- **Question 7's added sentences:** accurate, and within C-053.
- **Question 8's additions:** accurate. "Do not say the cone 'settles into' either" is the right advice, since C-052 proves nothing about runs. One omission is finding 90.
- **FORMAL-STATEMENT F4a:** accurate.
- **FORMAL-STATEMENT H7, rewritten:** accurate. It states the whole-line field condition "(or uncoupled)", and that convergence of the no-memory walk without holding is not proved.
- **STATUS block:** accurate.
  - "Reviewed and rechecked" for C-052 and C-053 is true.
  - "Reviewed, seven notes applied, not rechecked" was true for C-054 when written. Findings 82 to 88 are seven.
  - The checker-defect account is accurate. I saw the failure directly on a clean archive of `5b543b94`. `09fb770a` carries the same `WholeSystem.lean` (its re-pin changed only counts), so it fails too. It passes on clean archives of `f0717439` and `d5b01b11`, and `f0717439` is the re-pin directly after `75b520d8`.
- **Review-status lines** in the panel brief and FORMAL-STATEMENT ("added on 2026-11-12 and have not been reviewed") were accurate when written. With this recheck they can say "reviewed and found accurate at `ac70eed9`", apart from findings 90 and 91.

**90. Should fix. FORMAL-STATEMENT K5b's parenthesis understates what C-052 drops from J2.**

FORMAL-STATEMENT.md line 135 (K5b): "(E1's second half, J2 without the fixed share, K1)". C-052 drops more than the fixed share from J2. It does not assume J2's falling ratio g(y)/y ("C-044's falling ratio is not assumed", in the `System` docstring). It needs a response that is zero at zero only for "the least is silence". It also assumes each response is bounded and non-negative at every argument, and that patches harden, which J2 does not.

Question 8 of the panel brief says "if patches only harden" but leaves out the other half of the condition, places whose answer never decreases.

*Correction:*
- K5b: "(E1's second half; J2's loop with the fixed share replaced by K1's store-dependent share and with J2's falling-ratio condition dropped; responses non-decreasing and bounded; patches that harden)".
- Panel brief Q8: "if patches only harden and places' answers never decrease".

**91. Note. "Rebuilt here" in STATUS is accurate.**

STATUS's sub-bullet header says each record was "rebuilt here". I rebuilt all three modules (WholeSystem, WaveToFlow, ArrivalProfile) at their commits, so the claim stands.

No correction introduced a new error.

### sha256 at ac70eed9

```
ace32de1b95886c5eefa277a0db973ed4e359fb27d35ef42720d456e488b0cbf  theory/conjectures/C-054-where-the-cast-lands.md
82be087cc478cadb5dab49bf317f1981a2a6d67d879843ac8d429a1f375cbdc4  theory/conjectures/C-053-the-wave-and-the-first-order-law-joined.md
dbe339fccb6bc700fbd658e940f27b8585c3ea28289c839f3c82c774a91ccc38  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
875e65dadb918e25adc740a978e09ba7189697adc556c9ea1e3d9b1a8f801e63  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
63c4911f9abd627e4c856e65ab169e1ced1c7aa50072b414aa437e9cb6c09db2  STATUS.md
```

RECHECK: pass (findings 82 to 88 closed or accepted; new findings 89, 90 should fix, note 91)

## Review of bd037ca3 (tracker #171)

Agent-written 2026-11-12 by starscream. Commit `bd037ca3`, re-pinned at `c87edd6d`. I built only the five named targets and ignored the untracked ConeSwitch and WholeSystemRuns files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdict: pass with changes (findings 92 to 100; none blocking)

- The copies are faithful.
- The axiom reports are clean and cover everything except the stated exclusions.
- C-055's items match their theorems, with these exceptions:
  - a few hypotheses are omitted (balance in item 20, the plane of the reading places in item 26);
  - item 15's stepped law is not flagged as an added law;
  - the "Proof status and limits" list is shorter than the hand-over's section 4, though it claims to be taken from it.
- The seven record corrections are accurate. One leaves an inconsistency in C-050's Known law.

### (a) Faithfulness

- **Pinned inputs.** `input/SHA256SUMS` verifies all eight files it lists: the five Lean files, `RESULTS.md` and the two reviews. It does not list the other eleven pinned files: the five T-reports, the brief and the five check scripts (finding 92).
- **Copies.** I diffed each module against its pinned source. The only differences are:
  - the added provenance paragraph;
  - the removed `#print axioms` lines: 34, 52, 70, 68 and 37, matching each module's note.

  No definition, statement or proof line differs.
- **Builds and axiom reports.** All five build (`lake build Obelisk.<M>`), and every report exits 0.

| Module | Axiom sets reported | Declarations covered |
|---|---|---|
| CheckLoopSwitch | 51 × {propext, Classical.choice, Quot.sound}, 42 × {propext} | 93 of 93 |
| CheckRoundTrip | 79 × all three, 1 × {propext, Quot.sound}, 16 × {propext} | 96 of 98 |
| CheckStoreMemoryMedium | 75 × all three, 3 × {propext, Quot.sound}, 1 × {propext}, 1 with none | 80 of 85 |
| CheckBalancedLoops | 96 × all three, 6 × {propext, Quot.sound}, 25 × {propext} | 127 of 127 |
| CheckWavesInsideCone | 48 × all three, 20 × {propext, Quot.sound}, 4 with none | 74 of 74 |

- **The left-out declarations** are exactly the stated exclusions:
  - CheckRoundTrip: two private notation auxiliaries.
  - CheckStoreMemoryMedium: three private match auxiliaries, plus two `_unsafe_rec` code-generation auxiliaries of the structurally recursive `plainIter` and `leakIter`. Neither function is `partial` or `unsafe` in the source, and the auxiliaries are not statements.
- **No gaps.** There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern` in any module.
- **Checks on a clean `git archive c87edd6d`:**
  - `check_proofs.py` passes.
  - `claims_register.py check --statements` gives 79 differences; the extra one is `added C-055`, as expected.
  - `--citations` passes.
  - The count notes are right: 48 modules outside the root, 71 axiom reports.
- **Working-tree checks:** `check_docs.py` passes on 977 documents, and `check_research.mjs` exits 0.

### (b) C-055 item by item

All cited names exist. The questions you asked:

1. **Item 1.** `lit_order_one` and `lit_order_two` take a positive vector v with Tv = λv and λ > 0 (the "positive leading pattern"). They also take two-sided bounds on g(y)/y on (0, δ): γ − c₂y ≤ g(y)/y ≤ γ − c₁y for order one, with y² for order two. Given s and S satisfying explicit inequalities, every positive state lies between s·v and S·v, and one exists. "In proportion to ε" and "as √ε" come from choosing s and S that way. That choice also needs λSvmax < δ, i.e. close enough to the switch, which the prose does not say (finding 93). "No symmetry, connectedness or single largest value" is exact.
2. **Item 2.** It is pointwise: e ≤ u for every solution u of the straight-line loop, under a positive left weighting and γλ < 1. Existence needs γ ≥ 0. That is stronger than C-051's weighted total. "The ratio … is exact" holds for the saturating response only (`rat_ratio`) (finding 93).
3. **Item 3.** One place only, as stated (`onset_continuous`).
4. **Item 4.** `at_most_one_lit` needs an irreducible T and at least two places. It then gives at most one non-zero non-negative state, under any drive f ≥ 0.
5. **Item 6.** Every part is under the added relaxing law, and item 6 says so. "A multiple of the distance above" is to first order: 1 − 1/K = ε/(1 + ε), and the tanh bounds are 2ε(1 + O(ε)) (finding 93).
6. **Item 7.** `eigenvalues_mono` needs both maps symmetric and ⟪Tx, x⟫ ≤ ⟪Sx, x⟫. `Mρ_eigenvalues_mono` needs w ≥ 0 and ρ ≤ ρ'. Correct.
7. **Item 9.** `cast_cross_zero` also assumes places strictly below A, and that a place lands on a patch only where its strip meets it. The prose names only the patch condition. That is adequate for the headline; C-044's correction uses the same condition.
8. **Item 10.** `lit_local_gain_le` is for one place with no drive, where g is differentiable. "For the whole class" should read "for the whole class, at one place" (finding 93). The `g8_counterexample` is exact.
9. **Item 12.** `nonsilent_exists_iff` (κ, λ > 0, γ ≥ 0), `fold_unique`, `two_rests_exactly` and `negative_gain_rest` are as stated. Most of this repeats C-051 item 7 (`fold_below`, `fold_at`, `fold_above`, `rest_low_gain`). The new parts are the single "exactly when" and the negative-gain counterexample. The record says it repeats nothing C-051 has (finding 94).
10. **Item 13.** It covers signs only, and stability is cited, as stated. The rate-matrix entries in `upper_stable_lower_saddle` are written out (the slope of `answer` as γ/(ρe + 1)²), not derived by `HasDerivAt` in this module (note in finding 94).
11. **Item 14.** `noLoss_only_total` is the continuous law with time-varying light. Both `steppedNoLoss_*` results and the loss example `steppedLoss_order_matters` are under an added stepped law. The prose can be read as putting the loss example outside it (finding 95).
12. **Item 15.** `stepped_identity` and `plainIter_tendsto` are under the same added stepped law, but item 15 is not listed among the added-law items in the limits (finding 95). `plainIter_tendsto` proves sufficiency (0 < τ(κI + λ) < 2), not "the range … for which".
13. **Item 17.** `kolmogorov_iff` assumes `Nonempty`, non-negative rates and `Connected`, which is reachability in the direction of flow. It holds for every closed walk. "And then every link carries a rate both ways" (`balanced_two_way`) and uniqueness (`balanced_pattern_unique`) are as stated.
14. **Item 18.** `relEnt_flowStep_le` assumes τ ≥ 0, k ≥ 0, τΣk ≤ 1, a positive settled pattern and positive amounts. It says "never rises" only, which matches. "It can stay constant away from the settled pattern" comes from the hand-over, but no theorem is cited for it. It follows by combining items 18 and 19: a run that returns keeps its value (finding 96).
15. **Item 19.** `onewayRing_period`, `_not_before` (0 < m < n) and `_not_balanced` (n ≥ 3) are exact.
16. **Item 20.** `weight_psd` assumes the law is balanced against a positive pattern, and the table is weighted by that pattern. The prose leaves out balance (finding 97). `ring_psd_iff` and `lag_symm_not_balanced` (one-way loop of three at step 1/2, τΣk = 1/2) are exact.
17. **Item 23.** The grid is `InSlice N`: i ≤ N, j < N, N ≤ i + j. That is exactly the index set of `PlaceLattice.SliceIx N`, so "the records' worked example" is right.
18. **Item 25.** `first_dim_moments_iff` and `static_not_determined` match.
19. **Item 26.** `mirror_pair_fails` needs the reading places to lie in the mirror plane (`hP`). The prose says "a mirror-symmetric pair fails for every profile" without it (finding 97).

- **Item-by-item conclusion.** Every other item matches its theorems, with the hypotheses that matter.
- **Faithfulness to the hand-over.** C-055 stays within the verdicts of input/RESULTS.md section 1, as corrected there in section 5.
- **Proof status and limits** (finding 98). The list is said to be "from the hand-over's own list" but leaves out several of section 4's lines:
  - the half multiple for slowing (numerics only), and the "only when" half of the looseness criterion (paper);
  - equality of traffic with the transport distance (proved nowhere);
  - shared supply for unequal responses with self-returns, and a driven law with period two;
  - "almost every choice of places works", and uniqueness of a continuous inside;
  - the last topological step for the loop round the axis;
  - that the joining of C-046, C-042 and C-047 by one response function was not checked.
- **Known law.** Honest: "No source was opened for this record". Weyl and Kolmogorov are correctly named.
- **Wording.** Nothing is worded as adopted, as his ruling, as a claim about the world, or as choosing a law. Item 21 says the upkeep quantity "gives no meaning to any held item".

### (c) The record corrections

- **C-044 item 8.** The rewording "does nothing to a pattern that lives in another direction, where no patch contains surface points of two directions" is accurate against C-055 item 9. The parenthesis keeps `strict_fails_across` unaffected; it is an abstract block example. Also accurate:
  - the caution bullet's "never as above it" (one place; finding 93 applies here too);
  - the limits sentence on every value in order.
- **C-052's plain words.** Now accurate: "C-041 proves that casts in different directions land on no common point of the surface. That they land on no common patch needs, in addition, that no patch contains surface points of two directions".
- **C-050's limits.** These are now right. The converse of item 3 and every period of three or more are moved to "since proved in C-055". "A driven law with period two in Lean" is left as not proved, which matches the hand-over's section 4.

  But C-050's Known law still says "the criterion's general converse is classical and not proved here", and item 3 still says "On three places … this is an equivalence" only (finding 99).
- **C-043, C-046, C-049 and C-051.** Their additions are accurate and marked. C-046's new limits bullet is correct to place the one-way laws under C-050's assumptions.

### Findings (numbering continues from 91)

**92. Note. SHA256SUMS covers only part of the pinned input.**

`records/runs/20261112-theorist-check-intake/input/SHA256SUMS` lists eight of the nineteen pinned files. `RESULTS.md` line 7 reads as if it covers them all. The hashes also show only that the files are unchanged since they were pinned here, not that they match the nested session's originals.

*Correction:* add the remaining eleven files, or say which are hashed.

**93. Should fix. Four hypotheses in the loop items are left out.**

- C-055 line 22 (item 1): add "close enough to the switch (the upper multiple must stay within the range where the bend bounds hold)".
- C-055 line 23 (item 2): "the ratio … is exact" should read "is exact for the saturating response".
- C-055 line 27 (item 6): "a multiple of the distance above" should read "to first order, a multiple".
- C-055 line 31 (item 10), and the same words in C-044's caution and C-051's caution: "for the whole class" should read "for the whole class, at one place".

**94. Note. Item 12 repeats C-051 item 7, and item 13's matrix entries are typed in.**

C-055 item 12 repeats C-051 item 7, despite "Where C-051 already has a result, it is not repeated". Say "extends C-051 item 7 to gains from zero, as one 'exactly when', and shows non-negative gain is needed".

Item 13's matrix entries are written out, as in C-049. Say so.

**95. Should fix. The added stepped law is not flagged everywhere it is used.**

- C-055 line 39 (item 15) uses the added stepped law, but line 70 lists only "Items 6, 13 and part of 14" as needing an added law.
- In item 14, the loss example is also under the stepped law.
- Item 15's "the range of step for which" is sufficiency only.

*Correction:*
- Line 70: "Items 6, 13, 15 and part of 14".
- Item 14: "if a stepped law is added, …; under it, with loss, an exact two-step example shows order matters".
- Item 15: "a range of step within which the factor is a speed of return".

**96. Note. Item 18's "stay constant" has no theorem cited.**

C-055 line 45 (item 18), "It can stay constant away from the settled pattern", cites no theorem. It follows from items 18 and 19 together, since a one-way ring returns after n steps.

*Correction:* add "(as along item 19's periodic run)".

**97. Should fix. Two items leave out hypotheses.**

- C-055 line 47 (item 20): `weight_psd` assumes the law is balanced against a positive pattern, and the table is weighted by that pattern. Add "for a balanced law".
- C-055 line 56 (item 26): add "read at places in the mirror plane".

**98. Should fix. The limits list says it is the hand-over's list but is shorter.**

C-055 line 71 says "Not proved (from the hand-over's own list)" but leaves out the eight items listed above under "Proof status and limits".

*Correction:* list them, or say "a selection from" the hand-over's section 4, and point to it.

**99. Should fix. C-050's Known law and item 3 now contradict its own limits.**

C-050 line 60 (Known law) still says "the criterion's general converse is classical and not proved here". C-050 item 3 still gives the equivalence for three places only. The limits now say the converse is proved in C-055.

*Correction:* Known law: "… its general converse is proved in C-055 item 17". Optionally add a pointer at the end of item 3.

**100. Note. Item 4 is for non-negative states.**

C-055 item 4: "At most one lit state" is for non-zero non-negative states with at least two places. The heading reads fine, and the at-least-two-places condition is in the theorem. No change needed beyond noting that the conclusion is about non-negative states.

### sha256 at c87edd6d

```
9dbd8f02508f91442a55389000dbaf0fbde07c1d3103a9c5457177266ab81a75  theory/conjectures/C-055-the-theorists-check-of-the-research-findings.md
720bd53338f7f2aa0247a69e4685605f70d85cd61a093df73ea98bf08ef2050d  theory/proofs/lean/Obelisk/CheckBalancedLoops.lean
2ae30367ae6c3043728de6f6e3a294d80d98bff29f5ac5d4cd567a5d0ab09088  theory/proofs/lean/Obelisk/CheckLoopSwitch.lean
8a808430516ff1a4317f0aa94bcd9ba360cdfa563f10c08da434b7faad5c627f  theory/proofs/lean/Obelisk/CheckRoundTrip.lean
e450933f3c2c5d683db75519596a8c112bc697b89115093bdd97a116fb23affa  theory/proofs/lean/Obelisk/CheckStoreMemoryMedium.lean
1b3af5c6d88234b4acc1387de572fb969a18a9ac9e7d7b3ec8ee82b002e79870  theory/proofs/lean/Obelisk/CheckWavesInsideCone.lean
fb9dcf4598ca6d153ec9a498efbadfcea54b9a0e09d9b52f7231a614c754adbf  theory/proofs/lean/check/CheckBalancedLoopsAxioms.lean
640c5dc0e202e27eb49b98f640768d4f77ce5ed83f5002737781c5937c48c6c2  theory/proofs/lean/check/CheckLoopSwitchAxioms.lean
9e0c3f886611006f5c310aec4078453c73fb3293ba53366d4e24d83b95c2ac78  theory/proofs/lean/check/CheckRoundTripAxioms.lean
f692667952e7d53100ef401aa4ed8cc6fec99144a2605bf175251ed815214d3b  theory/proofs/lean/check/CheckStoreMemoryMediumAxioms.lean
30483b1a5b3550abb2270ffab681c94228f18403ce9b3c370d84d8b104fbddea  theory/proofs/lean/check/CheckWavesInsideConeAxioms.lean
963e64aaf5ef6ae4afa8cfdfdd6b939a10ec82f2eb914b23428560f2bcf05e72  records/runs/20261112-theorist-check-intake/RESULTS.md
8081f8021036f635e97fca89d4abb16069d1d1aa2e92b11f923d9fb810ccdda9  theory/conjectures/C-043-waves-on-the-lattice.md
66e2669f0d27074bc96c8ce2347697aeca61fb28d56ef6cb035282f90e9dc10f  theory/conjectures/C-044-the-loop.md
d8a40edef8188a6e201cce7adbf715a07856b85b9bdbea13b78a98cb1116aed9  theory/conjectures/C-046-expression-on-fixed-places.md
3f31f847c8a228acf8a077ae0efab64d9c7a06d60bb3dbaff6440a76f4a21eed  theory/conjectures/C-049-memory-from-the-loop.md
561689db8297b1298d06f0f412225ff5078b433627dbf5539309ec2aa34a220f  theory/conjectures/C-050-balanced-or-driven.md
ee896001837ccac09f513c41bd93e297c3a29e23e67ce295008ff95b6b8931e1  theory/conjectures/C-051-sharpenings-of-the-records.md
d9fc6e4c6e79ab8f9740fe14d2100c25c0781ca8b470771ec836266fc3785ee7  theory/conjectures/C-052-the-whole-system-at-rest.md
```

REVIEW: pass with changes (findings 92 to 100)

## Review of 3e69132f (tracker #170) and recheck of a3b04de8 (tracker #171)

Agent-written 2026-11-12 by starscream. Commit `3e69132f`, re-pinned at `7e0f00b8`. I built only `Obelisk.WholeSystemRuns` and ignored the untracked ConeSwitch files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **Part J (C-056 and WholeSystemRuns): pass with changes (findings 101 to 106; none blocking).** The Lean is sound, and each numbered item is what its theorem proves. The plain words and two of the tests read more into the results than they show: "stops there", "not where anything that is moving ends up", and "a test of hardening".
- **Part K (recheck of a3b04de8): pass.** Findings 92 to 100 are closed.

### Part J: Lean and checks

- **Build and axioms.** `lake build Obelisk.WholeSystemRuns` succeeds. The module imports Mathlib, `WholeSystem` and `RecordSharpenings`. `lake env lean check/WholeSystemRunsAxioms.lean` exits 0 and prints 161 × {propext, Classical.choice, Quot.sound} and 27 × {propext}. There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- **Coverage.** An environment scan finds 188 declarations, and the report lists all 188.
- **On a clean `git archive 7e0f00b8`:**
  - `check_proofs.py` passes.
  - `--statements` gives 80 differences; the extra one is `added C-056`, as expected.
  - `--citations` passes.
  - The count notes are right: 49 modules outside the root and 72 axiom reports.
- **Working tree.** `check_docs.py` passes on 980 documents, and `check_research.mjs` exits 0.

### Part J: item by item

1. **The step's fixed points.** `step_fixed_iff` holds for any non-zero h and any rates c: the fixed points are exactly C-052's `AtRest` for those rates. Equating them with C-052's resting states as characterised by `rest_iff` (`step_fixed_iff_rest`) also needs non-zero place rates and `Hyp`. The record's "for any non-zero step" is right for the first theorem. It should add "and non-zero place rates" when it says "C-052's resting states" (finding 101).
2. **The step bound.** `StepBound` requires:
   - h ≥ 0, c ≥ 0 and L ≥ 0;
   - h·c(x) ≤ 1 at every place;
   - h·(λ + k·L·A) ≤ 1 at every patch, where A is the arrivals at the top of the box (`arrivals G`);
   - the one-sided bound r(b) − r(a) ≤ L·(b − a) for 0 ≤ a ≤ b ≤ the store's top.

   Item 2 states the two inequalities faithfully. The assumptions block names the one-sided bound. Item 2 does not say that order is kept only between states in the box, which `step_mono` requires (0 ≤ z, z' ≤ top) (finding 101).
   - The two failure examples are exact. `c049_order_fails_place` has h·c = 2. `c049_order_fails_store` has h·c ≤ 1 and h·λ = 3/4, but h(λ + κLA) = 15/4, and order is lost between two box states.
   - "Not shown to be the least" is said.
   - **Satisfiability.** No Lean term exhibits a `StepBound` instance. One plainly exists: for the family, r = `clamp01` is 1-Lipschitz, so L = 1 works with any h ≤ min(1/c, 1/(λ + κ·arrivals)). The family theorems are not vacuous (finding 105).
3. **The box.** Sendings lie in [0, G] and stores in [0, kA/λ] (`top`). `step_inRestBox` gives the smaller box with stores up to the resting level at the most arrival. Correct.
4. **Runs from the bottom and the top.** `run_bottom` and `run_top` need `Hyp`, `StepBound`, h ≠ 0, c ≠ 0 and continuous answers. They conclude that the run is monotone (respectively antitone) and converges to `restState (least G)` (respectively `greatest`), i.e. the sendings at C-052's least or greatest fixed point with the stores at rest. The prose matches, except that it omits the non-zero step and rates.
5. **Held between.** `run_between` holds for any box start, under `StepBound` alone. `run_limit_between` is about the limit of any convergent subsequence, so "every state a run keeps returning near" is fair. `run_tendsto_of_unique` needs least = greatest. Correct.
6. **Floor and ceiling.** `run_le_rest` and `rest_le_run` hold for box starts. `run_down` concludes: antitone, convergent to a fixed point Lim ≤ z0, with every fixed point y ≤ z0 satisfying y ≤ Lim. That is "the greatest resting state at or below the start", which matches. `run_up` is the mirror image.
7. **The memory family.** The section assumes κ, λ > 0, γ ≥ 1 and above the fold (4λ/κ < (γ − 1)²). Each theorem also assumes `StepBound` for `famSystem` with G = γ, a box start, and h ≠ 0 and c ≠ 0.
   - "Strictly above M in both" is `fam_upper_quarter`: sending > e_M and store > plainRest(e_M), the store at M. Correct.
   - "A start that a step moves up or down converges to M only if it is M" is `fam_no_run_to_mid`, which needs h > 0 and c > 0. Correct, though the prose does not give the sign.
   - The undecided set ("the two mixed quarters, and the two lines through M away from M") is stated correctly. The lines are covered only where a step moves the start monotonically (`fam_up_above_mid`, `fam_down_below_mid`).
8. **Directions.** `run_sub` and `step_sub` assume `RespectsDirections`. The parenthesis on C-055 item 9 is fair.

**Vacuity.** None found (see the satisfiability note under item 2).

**Limits.** These are complete for what is proved, apart from finding 105.

**Known law.** Honest: Kamke and Müller in continuous time, "no source was opened".

**Wording.** Nothing is worded as adopted, as his ruling, as a claim about the world, or as choosing a law. The discrete step is called "an encoding choice".

### Part J: findings (numbering continues from 100)

**101. Should fix. Items 1, 2 and 4 omit hypotheses.**

- C-056 line 25 (item 2): "If one state is at or below another" should read "If one state of the box is at or below another".
- Item 1: "the states a step leaves unchanged are exactly C-052's resting states" should add "(for non-zero place rates)".
- Item 4 should name the non-zero step and rates.

**102. Should fix. "Stops there" claims arrival in finitely many steps.**

C-056 line 33 (plain words): "Started from nothing, the whole rises to its quietest resting state and stops there". `run_bottom` proves a non-decreasing run that converges. It does not prove the run arrives in finitely many steps.

*Correction:* "rises toward its quietest resting state and settles there in the limit". The panel brief's Q8, "under small steps it rises to the quietest state from nothing", is acceptable as convergence. It would be safer as "rises toward".

**103. Should fix. "Not where anything that is moving ends up" goes beyond `fam_no_run_to_mid`.**

C-056 line 33 (plain words) says "the middle state is not where anything that is moving ends up". Line 39 (tests) says "a system found sitting at the middle state did not drift there".

`fam_no_run_to_mid` covers only starts that a step moves monotonically, up or down. Starts in the mixed quarters are undecided by the record's own statement, and some of them may converge to M. That is where the dividing line runs, and in the continuous picture of C-049 the divide's stable direction ends there.

*Correction:* "no start that a step moves straight up or straight down ends at the middle state, except the middle state itself; starts in the mixed quarters are not decided". In the tests: "… did not drift there from a start that a step moved straight up or down".

**104. Should fix. The second test bullet is called a test of hardening.**

C-056 line 38 says: "Item 6 is a test of hardening that needs no knowledge of the resting states: once a step moves the whole system down everywhere, it must keep moving down. A run that turns round after that contradicts the assumptions."

`run_down` holds for a run in the box, in discrete steps satisfying `StepBound`, under all of C-052's assumptions. A run that turns round contradicts those assumptions taken together, including the step encoding and its bound, not hardening alone. A record in continuous time, or with an unknown step, is outside the theorem.

*Correction:* "Item 6 is a test of the encoding's assumptions taken together (hardening among them), for runs in the box in steps within the bound: …".

**105. Note. `StepBound` has no Lean instance.**

No Lean term exhibits an instance of `StepBound`. One plainly exists, for example `famSystem` with L = 1 (since `clamp01` is 1-Lipschitz) and h small. The limits could say so, or the module could carry a one-line instance. The family theorems are not vacuous.

**106. Note. The pages that carry C-056 are accurate, apart from the wording above.**

- **C-052's limits bullet:** accurate. "Every run stays between them" means runs in the box, which is implicit.
- **The panel brief's C-056 row:** accurate.
- **The rewritten close of question 8:** accurate. "Do not say it for continuous time, for large steps, or for a surface that softens" is right, and within C-056.
- **FORMAL-STATEMENT K5c:** accurate. It says "a start the step moves down (or up) keeps moving that way to a resting state", "Discrete time and a small step only", and "Not yet reviewed".
- **K5b's shortened standing:** "Resting states only" is still accurate for C-052 by itself.
- **Review-status lines:** the brief's header ("The C-056 row and the rewritten close of question 8 … have not been reviewed") and K5c's are accurate.

### Part K: recheck of a3b04de8 (findings 92 to 100)

| # | Status | Evidence |
|---|---|---|
| 92 | closed | `input/SHA256SUMS` now lists all 19 pinned files, and every line verifies. The intake RESULTS line is corrected and dated. |
| 93 | closed | Item 1 now says "close enough to the switch", with the leading pattern defined. Item 2: "for the saturating response γy/(1 + y)". Item 6: "to first order in the distance above". Item 10, C-044's caution and C-051's caution now say "at one place". |
| 94 | closed | Item 12: "(Largely C-051 item 7 again; new here are the single 'exactly when' and the counterexample at negative gain.)" Item 13 now says the entries are written out, "with the slopes of the two rates proved separately". That is accurate: `patch_hasDerivAt_ρ`, `_e`, `place_hasDerivAt_ρ` and `_e` are in the module. |
| 95 | closed | Line 70: "Items 6, 13, 15 and parts of 14". Item 14: "under that same added stepped law". Item 15: "sufficient … (not shown necessary)". |
| 96 | closed | Item 18: "that follows from this item together with item 19's ring … and is not a separate theorem". |
| 97 | closed | Item 20: "For a balanced law". Item 26: "when the reading places lie in the mirror plane". |
| 98 | closed | The not-proved list now carries every line of the hand-over's section 4, in order, apart from the final standing line on held items. That line is about wording, not a result. |
| 99 | closed | C-050 item 3 now says the general equivalence is "proved in C-055 item 17". The Known law says "it is not proved in this record's module and is proved in C-055 item 17". |
| 100 | closed | Item 4: "among non-negative states". |

- C-055's review line ("the corrections … have not been rechecked") was accurate when written. It can now say "rechecked and found closed at `3e69132f`".
- No correction introduced a new error.

### sha256 at 7e0f00b8

```
33ca0de143deee6f2866916572fffa5725be1c67fb58043eec72e1c63e2cc660  theory/proofs/lean/Obelisk/WholeSystemRuns.lean
6bf358d33b9c22d5ab74c754dad3ab023c3a1ffa1667e60a2d72372d988fd7da  theory/proofs/lean/check/WholeSystemRunsAxioms.lean
c2a284a0c859a1fd88a3e6b9b5d967d5c0a31c9622bd8fa2d40f2f7ae06ec779  theory/conjectures/C-056-runs-of-the-whole-system.md
e1799b13c05eba439b1d2c99c943b02d001eb045eee5249c151b8a63df59a2dd  records/runs/20261112-whole-system-runs/RESULTS.md
4c4d13bd9d2787b1fad6a1af069c7011e3729687d726feb8772202b9ce2a8045  theory/conjectures/C-052-the-whole-system-at-rest.md
77f6b57316ebdb4a2f0b64101679ec867ab72dba5f7e349f123a64f8da1a1963  theory/conjectures/C-055-the-theorists-check-of-the-research-findings.md
f09eb1a82cb36a6def2d612bd5b535025578fd527dc99433425bef1be62bce78  theory/conjectures/C-050-balanced-or-driven.md
b61f3dba1f152ace73d7948def0e02828c882cc9cd8428d56a1afeb80eaee5cc  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
630359759d446354dbfbb149f1bddb8b3f996e502de601240469742ec5f4e50a  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
45b7536d225a21e126bd41f322e4af4505a92887ad1e532ef8d7ca8daa13be70  records/runs/20261112-theorist-check-intake/input/SHA256SUMS
```

REVIEW: Part J pass with changes (findings 101 to 106); Part K pass (findings 92 to 100 closed)

## Review of 0d8fac0c (tracker #169) and recheck of C-056 (tracker #170)

Agent-written 2026-11-12 by starscream. Commit `0d8fac0c`, re-pinned at `91fe3de4`. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **Part L (C-057 and ConeSwitch): pass with changes (findings 107 to 111; none blocking).** The Lean is sound. The picture's numbers are right. Each numbered item matches its theorem, with these exceptions:
  - the rim-to-A ratio's exponential form holds for the continuum value only;
  - the gap test overstates which patterns are halved;
  - "the pattern that lights" means the leading pattern, not the lit state.
- **Part M (recheck of C-056): pass.** Findings 101 to 106 are closed, with two small remnants noted (findings 112 and 113).

### Part L: Lean and checks

- **Build:** `lake build Obelisk.ConeSwitch` succeeds. The module imports Mathlib, `SurfaceLoop` and `ArrivalProfile`.
- **Axioms:** `lake env lean check/ConeSwitchAxioms.lean` exits 0. It prints 102 × {propext, Classical.choice, Quot.sound}, 2 × {propext, Quot.sound}, 13 × {propext}, and 1 declaration with no axioms.
- **Gaps and coverage:** there is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`. An environment scan finds 118 declarations, and the report lists all 118.
- **On a clean `git archive 91fe3de4`:**
  - `check_proofs.py` passes.
  - `--statements` gives 81 differences; the extra one is `added C-057`, as expected.
  - `--citations` passes.
  - The count notes are right: 50 modules outside the root and 73 axiom reports.
- **Working tree:** `check_docs.py` passes on 981 documents, and `check_research.mjs` exits 0.
- **Numerics:** `numerics/check.py`, `axis.py` and `brief_lattice.py` reproduce their logs exactly.
- **The picture at p = 0.7.** I computed E = exp(0.4/0.21) = 6.718 and μ = (0.49·E − 0.09)/(E − 1) = 0.5600. So "nearly seven times stronger there than at A, and comes back 0.56 as strong" is right.

### Part L: item by item

1. **The round trip on the lattice and in the continuum.**
   - `latA n p` is (1/n)·Σ_z tri(z)·castK(z, k)·castK(z, l). That is the surface-side table of the overlap round trip: place weights `tri` (the exact share of each lattice square inside the triangle) and sharp-casting landings `castK`.
   - `latA_apply` gives m(midpoint of cell k)·φ_k + p(1 − p)·(1/n)Σφ, so on the lattice "the average" is the sum over the n cells divided by n.
   - `contM_form` holds for φ continuous on [0, 1] at ρ ∈ [0, 1], with the average ∫₀¹ φ.
   - The place-side round trip that C-044's switch theorem uses is `placeT` (loopM × area weight), and `weighted_switch_iff` connects the two. The record says this in its limits.
2. **Even split.**
   - `half_spectrum`: every characteristic value is 1/2 or 1/4, so "no other values" is exact.
   - `half_bound`: the quadratic form is at most ½·the sum of squares.
   - `half_bound_eq_iff`: equality holds exactly for level patterns.
   - In the continuum item 2 claims only the level pattern, zero-average patterns and the bound (`contM_half_rayleigh`). It does not claim the equality case, which the limits correctly call paper only.
3. **Uneven split.**
   - `contM_eigen` and `contM_rayleigh` take the secular equation as a hypothesis. `muC_secular` discharges it for 0 < p < 1 with p ≠ 1/2, and `muC_gt` gives μ above both p² and (1 − p)².
   - `muC_tendsto` is the limit along p → 1/2, p ≠ 1/2.
   - `lattice_top`, for n > 0 and 0 < p < 1, gives a root μ of the lattice secular equation. It also gives a positive characteristic pattern, the quadratic-form bound, and that every characteristic value is at most μ.
   - `lattice_le_cont`, for p ≠ 1/2, bounds every lattice value by the continuum μ.
   - All of this is as stated.
4. **The switch.**
   - `cone_switch_iff` is about `placeT (coneK p) coneA (1/n) σ`, C-044's overlap round trip with patch weight 1/n and the same share σ at every patch, weighted by the sending place's area. So "every patch sending back a share σ" is right.
   - The hypotheses are n > 0, 0 < p < 1, σ ≥ 0 and `Response g γ`. The conclusion is "a non-zero non-negative undriven state exists if and only if γ·σ·μ > 1", which matches.
   - `cone_switch_half` holds for every n > 0, so "for every lattice" is exact.
5. **The leaning pattern.**
   - On the lattice the pattern is 1/(μₙ − m(midpoint)), and in the continuum 1/(μ − m(ρ)).
   - `pattern_lt` and `pattern_gt` need μ above m there; `muC_gt` and `lattice_top` supply this.
   - `pattern_ratio` holds for any μ above both p² and (1 − p)².
   - `muC_ratio`, which gives the equality with exp((2p − 1)/(p(1 − p))), holds for the continuum μ only (finding 107).
6. **The arrival line.** `contM_one`, `sharpDensity_eq` and `lattice_arrival` (at the midpoint) are exact.
7. **Round the axis.** `contM3_form` is the form of the round trip round the axis: places weighted by radius, read per unit area. `contM3_diag_unbounded` shows that the multiplying coefficient, the part returned to the same patch, tends to +∞ as ρ → 0⁺ whenever p < 1. That is as stated.

- **Vacuity.** None found.
- **Limits.**
  - They state that, counted round the axis, there may be no threshold ("argued and computed … not proved"), and that nothing joins this record to C-052.
  - They state that the threshold is for lattices only, and that the continuum equality case is on paper only.
  - The limits are honest and complete.
- **Known law.** Honest. No source was opened. The secular equation and Perron–Frobenius are named correctly.
- **The 45° angle.** "Nothing here gives a meaning to the 45° angle." Nothing reads as activation or as a claim about the world.

### Part L: findings (numbering continues from 106)

**107. Should fix. The ratio's exponential form holds for the continuum only.**

C-057 line 28 (item 5) says "The ratio of its strength at the rim to its strength at A is (μ − (1 − p)²)/(μ − p²), which equals exp((2p − 1)/(p(1 − p)))". The first form holds for any value above both p² and (1 − p)² (`pattern_ratio`). The exponential holds only for the continuum value μ (`muC_ratio`). On a lattice the pattern is taken at cell midpoints with μₙ ≠ μ, so its end-to-end ratio is not that exponential. The second test bullet's "gives the split back through one formula" has the same scope.

*Correction:* "for the continuum pattern, the ratio … equals exp(…); on a lattice it approaches it" (the last part, if kept, labelled numerical). Make the same scoping in the test bullet.

**108. Should fix. The gap test says "every pattern other than the level one".**

C-057 line 38 (tests): "at an even split, every pattern other than the level one is returned exactly half as strongly as the level one". `half_zero_sum` is about patterns of zero average. A pattern that is neither level nor of zero average is a sum of the two, so it is not returned as a multiple of itself at all.

*Correction:* "every pattern whose ups and downs cancel (zero average) is returned exactly half as strongly as the level one", as the picture already says.

**109. Note. "The pattern that lights" is the leading pattern, not the lit state.**

- C-057 line 32 (plain words): "the pattern that lights is the same at every height".
- The panel brief's C-057 row: "the pattern that lights is level along the surface".
- The STATUS block: the same wording as the brief.
- Item 5's heading, "The first pattern to light", is accurate.

What is proved is that the leading characteristic pattern is level. The lit state's own shape above the switch is not proved level. C-055 item 1 only holds it between two multiples of the leading pattern close to the switch.

*Correction:* "the first pattern to light (the leading pattern) is level".

**110. Note. Correction 1 states an inference as a finding.**

C-057 line 42 (correction 1) says the session's check "used a lattice that left out the places on the diagonal". `numerics/brief_lattice.py` shows that such a lattice reproduces the three numbers exactly (0.4917, 0.5516 and 0.7979 at n = 60). That is strong evidence, but the script's own comment says it "appears to omit".

*Correction:* "… is reproduced exactly by a lattice that leaves out the places on the diagonal".

**111. Note. The new rows in other pages are accurate, apart from finding 109's wording.**

- **The panel brief's C-057 row:** accurate.
- **The sentence added to question 6:** accurate, with "Neither gives the angle a meaning, and both depend on how places and surface are counted".
- **J5b:** accurate, with "Not yet reviewed". Its "from C2 to C5, F4a and J4" is conceptual; ConeSwitch imports SurfaceLoop and ArrivalProfile, and through it CastGeometry.
- **The STATUS block's review statuses:** all accurate. C-055 is "Reviewed and rechecked" (true, at `3e69132f`). C-056 is "Reviewed, six notes applied, not rechecked" (true until this recheck). C-057 is "Not yet reviewed".
- **The STATUS C-055 bullet:** "that the switch is sharp but not sudden" is at one place (C-055 item 3). That is acceptable in a summary.

### Part M: recheck of C-056 (findings 101 to 106)

| # | Status | Evidence |
|---|---|---|
| 101 | closed | Item 1 now says "non-zero place rates". Item 2 now says "For states in the box of item 3". Item 4 now says "a non-zero step and non-zero place rates". |
| 102 | closed | The plain words now say "rises toward its quietest resting state and converges to it". The panel brief's Q8 says "rises toward … and converges to it", and its C-056 row says "converges up". |
| 103 | closed | The picture now says "Among starts that a step moves straight up or straight down, none ends at M except M itself; for other starts that is not decided". The third test bullet now says "did not get there by a run that a step was moving straight up or straight down (other approaches are not ruled out here)". |
| 104 | closed | "contradicts the assumptions taken together (states in the box, steps within the bound, discrete time, hardening, rising answers), not hardening alone". |
| 105, 106 | accepted | Notes. |

- C-056's review line ("not rechecked") was accurate when written. It can now say "rechecked and found closed at `0d8fac0c`".
- C-055's review line now reads "rechecked and found closed at `a3b04de8`". Confirmed.

**112. Note. The plain words drop "except M itself".**

C-056 line 33 (plain words): "Of the starts a step moves straight up or straight down, none ends at the middle state". M itself is such a start, since the step leaves it fixed and so trivially moves it both ways. The picture keeps "except M itself"; the plain words drop it.

*Correction:* add "other than the middle state itself".

**113. Note. FORMAL-STATEMENT K5c still says "rises to".**

FORMAL-STATEMENT.md line 137 (K5c) still says "the run from nothing rises to the least resting state and the run from the top falls to the greatest". Every other page now says "converges".

*Correction:* "rises toward … and converges to it".

No other correction introduced a new error.

### sha256 at 91fe3de4

```
c52ea0c54f9de0a181648be1bc5229957f552bc57d5e7ef4dd230b1e00d2ad14  theory/proofs/lean/Obelisk/ConeSwitch.lean
adc0f7eae17d1270f03cdce432542e701f7da9481aa4d9262c4d15a93568116c  theory/proofs/lean/check/ConeSwitchAxioms.lean
cc2c465ba7be847459e6f9445fe9ee2b55ea152695b9ec3eb41e2c4b0ddc8633  theory/conjectures/C-057-the-cones-own-switch.md
e09c2ac31e82cace9d9dede096daf9717b9bb5f983249320626f13a046838853  records/runs/20261112-cone-switch/RESULTS.md
9c02810250201b7597049d47375b9bf9a9bb747f3ed540a48d8972947a2e81ee  theory/conjectures/C-056-runs-of-the-whole-system.md
c9ae7eb64a5d6ed8b640f035788b32d1ba2bb9aeb0683ad5828126ee0f1b311f  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
be4a7338457792d22bdee4fe3fd16d9d07798c1e61f739b9861645dafdf44cfe  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
4f713e5d1170a96020d36414f470c88190f8fbab6990d7f37aa8eee99b523da3  STATUS.md
```

REVIEW: Part L pass with changes (findings 107 to 111); Part M pass (findings 101 to 106 closed; notes 112, 113)

## Recheck of 1ba909dc (tracker #169, #170)

Agent-written 2026-11-12 by starscream. No Lean changed and no build was needed. The files in scope are unchanged from `1ba909dc` to HEAD (`34184a0c`). `check_docs.py`: PASS on 983 documents.

### Verdict: pass (findings 107 to 113 closed; new findings 114 and 115 are wording notes)

| # | Status | Evidence |
|---|---|---|
| 107 | closed | Item 5 now says "In the continuum, the ratio … equals exp(…); on a lattice … the exponential form is not proved for it". The second test bullet now says "in the continuum the lean … gives the split back". See note 115 for one small remnant. |
| 108 | closed | "every pattern of zero average is returned exactly half as strongly as the level one. (A pattern that is neither level nor of zero average is not returned as a multiple of itself.)" |
| 109 | closed, with note 114 | The picture now defines "the first pattern to light" as the leading pattern and says "That the lit state itself has exactly that shape is not proved". The plain words, the panel brief's C-057 row, J5b and STATUS now all say the leading pattern, with the same caveat. |
| 110 | closed | "appears to have used … That is an inference from the match, not a reading of the original script." |
| 111 | closed | STATUS and the panel brief now carry the leading-pattern wording. |
| 112 | closed | C-056's plain words: "none ends at the middle state except the middle state itself". |
| 113 | closed | K5c: "converges up … converges down". |

**Review-status lines.** All accurate:
- C-057: "reviewed at `0d8fac0c` … not rechecked".
- C-056: "rechecked and found closed at `0d8fac0c`".
- STATUS: C-056 "Reviewed and rechecked", and C-057 "Reviewed, five notes applied, not rechecked". Findings 107 to 111 are the five.
- The panel brief's header: "reviewed at `0d8fac0c` and found accurate apart from one wording point, since corrected and not rechecked".

With this recheck, the C-057 lines and C-057's own review line can now say "rechecked and found closed at `1ba909dc`".

**114. Note (should soften). "Along which a lit state first appears as the switch is passed" is not proved for this round trip.**

C-057 line 18 (picture): "the pattern returned most strongly, along which a lit state first appears as the switch is passed". Nothing in `ConeSwitch.lean` proves it for the cone's round trip. The nearest result is C-055 item 1 (`lit_order_one`, `lit_order_two`). For a round trip with a positive characteristic pattern, and a response with two-sided bend bounds, close enough to the switch, a state positive at every place is held between two multiples of that pattern. That would apply to the place-side round trip `placeT` here, given its positive pattern and those bounds, but the step is not stated.

The very next sentence, "That the lit state itself has exactly that shape is not proved", is correct. The clause before it should not read as a result.

*Correction:* "the pattern returned most strongly (by C-055 item 1's general result, under its conditions, a lit state just past the switch is held between two multiples of it; not checked for this round trip)", or drop the clause.

**115. Note. The lattice ratio is between cell midpoints, not between A and the rim.**

C-057 line 28 (item 5) says "on a lattice the ratio has the first form with the lattice's own largest value". The lattice pattern is defined at cell midpoints, 1/(μₙ − m(midpoint)). Its end-to-end ratio is therefore (μₙ − m(first midpoint))/(μₙ − m(last midpoint)). `pattern_ratio`'s form uses m(0) and m(1), which are p² and (1 − p)².

*Correction:* "on a lattice the ratio between the end cells has that form with the lattice's own largest value and m taken at the end cells' midpoints".

No other new error or overstatement.

### sha256 at 1ba909dc (unchanged at 34184a0c)

```
e56160fa83c4640e4d523607769bd34dfc4851902087b79ed5d96d90efecea46  theory/conjectures/C-057-the-cones-own-switch.md
3a835deb9c0ae00d05a82d279071ab2f1433920c2d6fd32c2620face32487cd3  theory/conjectures/C-056-runs-of-the-whole-system.md
752110116f4a5181e6ac0822486654212e35d804c0b1804cb2465786da28d195  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
eccafc6c64b3c56798c060e8209e799b8e3cac8c23d9b06b392ab015e18f2adf  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
fc736498b2aa1dc6d10335cca028ec5f035baa760dc554c83eb761bcbddb0b13  STATUS.md
```

RECHECK: pass (findings 107 to 113 closed; notes 114, 115)

## Review of f48619c7 (tracker #172) and recheck of 2ba73454

Agent-written 2026-11-12 by starscream. Commit `f48619c7`, re-pinned at `2688563f`. I built only `Obelisk.ConeWithStores` and ignored the untracked RoundTheAxis files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **C-058 and ConeWithStores: pass with changes (findings 116 to 120; none blocking).** The Lean is sound. Every item matches its theorems with the hypotheses stated. Only a few phrases in the plain words, the tests and one correction need adjusting.
- **Recheck of 2ba73454: pass.** Notes 114 and 115 are closed.

### Lean and checks

- **Build:** `lake build Obelisk.ConeWithStores` succeeds. The module imports Mathlib, `ConeSwitch` and `WholeSystemRuns`.
- **Axioms:** `lake env lean check/ConeWithStoresAxioms.lean` exits 0. It prints 59 × {propext, Classical.choice, Quot.sound}, 3 × {propext, Quot.sound} and 26 × {propext}.
- **Gaps:** no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- **Coverage:** an environment scan finds 88 declarations, and the report lists all 88.
- **On a clean `git archive 2688563f`:**
  - `check_proofs.py` passes.
  - `--statements` gives 82 differences. The extra one is `added C-058`, as expected.
  - `--citations` passes.
  - The count notes are right: 51 modules outside the root, 74 axiom reports.
- **Working tree:** `check_docs.py` passes on 985 documents, and `check_research.mjs` exits 0.

### Item by item

1. **The cone as a system.**
   - `coneSys` has cast table K(z, k) = sc·coneA(z)·coneK(z, k) and return table R(k, z) = coneK(z, k)/(sc·n). Every patch is P, every place answers g, and there is no drive.
   - With the uniform-share patch `shareP σ` (0 ≤ σ ≤ 1), `returnAt_uniform` and `sendMap_uniform` show that for every sc > 0 and every non-negative sending the return and the map are C-057's `placeT (coneK p) coneA (1/n) σ` and its loop map. So "agree … at every scale" is exact.
   - "Enters only through one effective constant" is a fair reading: every later conclusion mentions sc only inside `kEff n sc κ = sc·n·κ`.
2. **Level in, level out.** `half_level` holds for any patch and answer, for n > 0. Exact.
3. **The level resting states.**
   - `level_fixed_iff` (n > 0, sc > 0, κ > 0, λ > 0, γ ≥ 0): the level sending u is a resting state exactly when u/2 is one for `famSystem` with κ' = sc·n·κ, the same λ, and gain γ/2.
   - The four cases are:
     - `_low`: 0 ≤ γ ≤ 2, silence only.
     - `_below`: γ ≥ 2 with (γ/2 − 1)² < 4λ/κ', silence only.
     - `_at`: equality, adding u = γ/2 − 1.
     - `_above`: two more, at 2·e_mid and 2·e_up.
   - The fold (γ/2 − 1)² = 4λ/κ' is γ = 2 + 4√(λ/κ'), as stated.
4. **The loudest resting state.**
   - `greatest_level` is general mathematics: under `Hyp` with a level bound, if the map sends level sendings to level sendings, the greatest fixed point is level.
   - `cone_greatest_above` gives greatest = 2·e_up. `cone_greatest_below` (γ > 0) gives greatest = 0. Both use the box bounded by γ, the answer's bound. That box is C-052's greatest, since every fixed point lies in it.
   - `cone_only_silence_below`: below the fold every fixed sending is 0.
   - `cone_least` (any split, γ > 0): the least is silence.
   - `cone_memory_above`: every fixed sending lies between 0 and 2·e_up, and least ≠ greatest. "Every resting state … lies between" is stated for fixed sendings, with stores determined (C-052 item 1). Correct.
5. **Away from an even split.**
   - `uneven_not_level` assumes n ≥ 2, 0 < p < 1 with p ≠ 1/2, sc > 0, hardening, a positive resting share under positive arrivals, an answer strictly increasing on [0, ∞), and u > 0. These match the record.
   - The memory family meets these hypotheses for γ > 0 (`answer` strictly increases on non-negative returns, and `clamp01` gives a positive share). So `uneven_level_fixed_iff` follows. Exact.
6. **Runs.**
   - `step_lift` and `run_lift` (equal place rate c0) and `level_run_level` are exact.
   - `stepBound_fam`: the cone's `StepBound` gives the family's, at cell 0.
   - `cone_upper_quarter` and `cone_lower_quarter` assume the cone's `StepBound`, h ≠ 0, c0 ≠ 0, a level start in the box, and strict inequalities against the family's middle state. They conclude convergence to `lift(zUp)` (sending 2·e_up, stores at the upper rest), or to 0, respectively.
   - As in C-056, no Lean term exhibits a `StepBound` instance for the cone. One plainly exists (note 105's reasoning carries over).

**Vacuity.** None found. `example_level_one` and `example_level_three` (n = 2, sc = 1/2, κ = 1, λ = 3/4, γ = 6, so κ' = 1 and the family is C-049's, above the fold) meet the hypotheses of items 3 and 4.

**Known law.** Honest.

**Standing of the words.** Nothing is worded as adopted, as his ruling, as a claim about the world, as giving the 45° angle a meaning, or as choosing a law.

### Findings (numbering continues from 115)

**116. Note. The "2" in the threshold is C-057's switch with the share set to one.**

C-058 line 29 (plain words): "The threshold gain is 2, the cone's own switch for a fully returning surface (C-057)". C-057's even-split threshold is gain × share > 2, so with share 1 it is gain > 2. The reading is consistent. But here the threshold is the fold of a nonlinear family, 2 + 4√(λ/κ'), not C-057's linear switch. The 2 is the value the fold tends to as the stores' uptake grows. That reading is fair. Leave it, or add "(the fold tends to it as uptake grows)".

**117. Should fix. "No state at all that is the same at every height" should say resting state.**

C-058 line 29: "With an uneven split there is no state at all that is the same at every height, except silence." What is proved (`uneven_level_fixed_iff`) is that no level state rests, for the memory family on two or more cells. Level states exist; they are just not resting states.

*Correction:* "no resting state that is the same at every height, except silence (on two or more cells)".

**118. Should fix. The third test bullet omits that the scale is unfixed.**

C-058 line 35: "Item 3's threshold has two parts that can be varied separately: the 2 comes from the geometry; the rest from the stores' loss and uptake." The second part depends on κ' = sc·n·κ, which contains the scale of arrivals. The limits say that scale is "not fixed".

*Correction:* add "(and on the scale of arrivals, which the encoding does not fix)".

**119. Note. Correction 2 is not a correction of the brief.**

C-058 line 40 (correction 2): "Item 5 needs at least two cells". The brief's statement 5 already says "prove it for the lattice (n ≥ 2)". This is a clarification, not a correction.

*Correction:* drop it from the corrections list, or call it a remark. Corrections 1 and 3 are fair. The brief does say the greatest fixed point "need not be level unless every place is equivalent, which it is not here", and it does pass over the scale.

**120. Note. Accurate as written.**

- **Limits:** they state that non-level resting states are bounded but not excluded, that runs from non-level starts are not covered, and that the scale is unfixed. They are complete.
- **The panel brief's C-058 row:** accurate, and its assumption column names the unfixed scale.
- **K5d:** accurate, with "Not yet reviewed".
- **The STATUS bullet:** accurate.
- **STATUS's C-057 status:** "Reviewed and rechecked" is true.

### Recheck of 2ba73454 (notes 114 and 115)

| Note | Status | Evidence |
|---|---|---|
| 114 | closed | C-057's picture now says: "C-055 item 1 shows, for a general round trip with a positive leading pattern and two-sided bounds on the response near zero, that a state lit at every place and close to the switch is held between two multiples of that pattern; that result has not been checked for this round trip." |
| 115 | closed | Item 5 now gives the lattice ratio as "between the first and last cells, (μₙ − m at the first cell's midpoint)/(μₙ − m at the last cell's midpoint)", with "the exponential form is not proved for it". That is the rim-to-A ratio of 1/(μₙ − m(midpoint)). |

- C-057's limits sentence ("The join is now made in C-058 … on level patterns") is accurate.
- C-057's review line, "rechecked and found closed at `1ba909dc`, with two further wording notes applied after it", is accurate, and those notes are now closed.

### sha256 at 2688563f

```
8ade5a84e1be29cd9fcafc4bf58a1aabba720d207af7258f416348b1f883e99b  theory/proofs/lean/Obelisk/ConeWithStores.lean
fef3ab18c2fb9141365ed1c76b6451696f08525e5632362fc8cac3cc9ec3361c  theory/proofs/lean/check/ConeWithStoresAxioms.lean
9f38a79d97b374c48ead04cbe39640a6a9a2165803b72bc5441436ae803a12c1  theory/conjectures/C-058-the-cone-with-its-stores.md
7e73d97f89732524297f375f7610f415a938304d8ba886216f4dfad726d9293a  records/runs/20261112-cone-with-stores/RESULTS.md
c6e1ed57bcc487ba3b737866de9145ce291ef114298e3aae591a0539bee0e9a5  theory/conjectures/C-057-the-cones-own-switch.md
07b16dcce4fd994064d94b1d70439f8b23b9c497c21a145a8a0d2702b14bb228  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
6d60c5f7c58c095b6d30ecc7453d12d79a8a6b5db3b70cc98db84cd35bdc9a3d  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
e71283473eb6f0d700fba3623726ffa161d475f641ebf426e13cbf43743313d8  STATUS.md
```

REVIEW: C-058 pass with changes (findings 116 to 120); recheck of 2ba73454 pass (notes 114, 115 closed)

## Review of 64e63cf1 (tracker #173) and recheck of e7fe2dca (tracker #172)

Agent-written 2026-11-12 by starscream. Commit `64e63cf1`, re-pinned at `6074e3cf`. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdicts

- **Part N (C-059 and RoundTheAxis): pass with changes (findings 121 to 125; none blocking).** The Lean is sound, and every item matches its theorems. Three statements in the prose go a little past what is proved:
  - that the lattice "agrees with" the continuum form;
  - that "the band at A lights";
  - that the threshold "grows as one over that distance".
- **Part O (recheck of e7fe2dca): pass.** Findings 116 to 120 are closed, with one count in STATUS off (note 126).

### Part N: Lean and checks

- **Build:** `lake build Obelisk.RoundTheAxis` succeeds. It imports Mathlib, `SurfaceLoop`, `ArrivalProfile` and `ConeSwitch`.
- **Axioms:** `lake env lean check/RoundTheAxisAxioms.lean` exits 0 and prints 127 × {propext, Classical.choice, Quot.sound}, 13 × {propext, Quot.sound} and 113 × {propext}.
- **No gaps:** there is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- **Coverage:** an environment scan finds 253 declarations, and the report lists all 253.
- **On a clean `git archive 6074e3cf`:**
  - `check_proofs.py` passes.
  - `--statements` gives 83 differences; the extra one is `added C-059`, as expected.
  - `--citations` passes.
  - The count notes are right: 52 modules outside the root, 75 axiom reports.
- **Working tree:** `check_docs.py` passes on 987 documents, and `check_research.mjs` exits 0.
- **Numerics:** `numerics/check.py` reproduces its log.

### Part N: item by item

1. **The closed form.**
   - Places are weighted by volume (`vol`). A surface cell's area is `area n k = mid(k)/n`, with √2 and 2π dropped, as the limits say.
   - `gram3` is Σ vol·castK·castK, and `latA3 = gram3/area`.
   - `latA3_mid` gives the diagonal as p²·mid + (1 − p)²·(1 − mid² − 1/(4n²))/(2·mid), plus the shared part p(1 − p)·mid(max k l)/(n·mid(k)). That matches the prose, whose "small lattice term" is 1/(4n²).
   - "It agrees with C-057 item 7's continuum form" is not a Lean theorem. It is a comparison by inspection, up to the dropped √2 (finding 121).
2. **The largest value.**
   - `lattice_top3` (n > 0, 0 ≤ p ≤ 1) gives a largest characteristic value μ with a pattern, every value at most μ, the area-weighted bound `IsAreaBound`, and the two stated bounds. `hsum_le` gives the sum ≤ 2(1 + ln n).
   - `bounds_over_n` shows both bounds divided by n tend to (1 − p)², which is 1/4 at an even split, so "about n/4" is right (2.557 at 10 bands).
   - `no_uniform_bound` (0 ≤ p < 1): every area bound eventually exceeds any given Λ. Exact.
3. **The switch.**
   - `axis_switch_eventually` needs 0 ≤ p < 1, σ > 0, `Response g γ`, γ > 0 and n > 2/(γσ(1 − p)²). That is as stated.
   - `axisT` is `loopM (coneK p) (wA n) σ`, i.e. patch weight 1/area, times the sending place's volume. It is the place-side loop for `latA3`, just as `placeT` is for `latA` in C-057.
   - `axis_no_switch_upper` says that if γσ·(upper bound) ≤ 1, the only non-negative fixed point is zero. Exact.
4. **Concentration on the band at A.**
   - `top_concentrates` and `concentrate` give gapN·(the area-weighted Σψ² off the cell nearest A) ≤ p(1 − p)·hsum·(the total). So the "share" is the area-weighted square.
   - `share_bound_tendsto` shows p(1 − p)·hsum/gapN → 0 for p < 1. Item 4 does not say "for p < 1", and it does not say the bound is meaningful only once gapN > 0 (finding 123).
5. **With nothing cast across.** `one_top` and `one_switch_iff` (p = 1) are exact.
6. **Other ways of counting.**
   - `diagAB` is the same-patch part with places weighted by r^a and surface measured by ρ^b.
   - **Some share across, a > −1:** `diagAB_unbounded` (b > 0, p < 1) gives unbounded toward A, and `diagAB_bounded` (b ≤ 0, any p) gives bounded by p² + (1 − p)²/(a + 1) on (0, 1]. So "exactly when b is positive, whatever a is" is proved in both directions.
   - **Nothing across:** `diagAB_down_bounded` (b ≤ a + 1) and `diagAB_down_unbounded` (b > a + 1) give "bounded exactly when b ≤ a + 1".
   - **At the rim:** `diagAB_rim` gives p² for every (a, b).
   - The limits correctly say item 6 is for the same-patch part only.
7. **Cutting out a neighbourhood of A.** `gramCut` leaves out every pair involving a cell within δ of A, so those cells neither receive nor send back. `cut_bound` gives the bound p² + (1 − p)²/(2δ) + p(1 − p)/δ for every n. `cut_no_switch` says that if γσ times that bound is at most 1, the only non-negative fixed point of `axisTcut` is zero. Exact.

- **The plain words' "there is none in the limit".** This is a fair summary of items 2 and 3: no uniform bound, and a state at any gain once n is large. It is about lattices, and nothing in it speaks of a continuum system.
- **"The band at A lights at any gain".** This goes a little further (finding 122).
- **Line 27.** The limits quote `theory/CURRENT-POSITION.md` line 27 verbatim: "except at the apex, which is A itself and reserved for A". "That cells lie below the height of A" matches the same line's "The cell domain is height < 1".
- **No proposals.** The record proposes no meaning for A, for the 45° angle or for any held item, and no way of counting. It says so.
- **Wording.** Nothing reads as a claim about the world ("It does not say the surface near A lights in any application") or as activation.
- **Limits.** These are complete: same-patch only for item 6, the dropped constants, sharp casting, the uniform share, and the numerical late takeover.
- **Vacuity.** None found. The p = 1 case and the bounds are exact.

### Part N: findings (numbering continues from 120)

**121. Note. "Agrees with" the continuum form is a comparison, not a theorem.**

C-059 line 22 (item 1): "it agrees with C-057 item 7's continuum form" is not a Lean theorem. Write "matches, by comparison of the formulas up to the dropped √2 and the lattice term, C-057 item 7's continuum form".

**122. Should fix. "The band at A lights" says more than the proved lit state.**

C-059 line 30 (plain words) says "the band at A lights at any gain once the bands are fine enough". What is proved is two separate things:

- a non-zero self-sustained state exists at any positive gain and share for fine enough lattices (item 3);
- the leading pattern concentrates on the band nearest A (item 4).

That the lit state itself sits on the band at A is not proved. This is the same distinction as C-057's leading pattern against its lit state.

*Correction:* "a self-sustained state exists at any gain once the bands are fine enough, and the pattern the round trip returns most strongly sits on the band at A".

**123. Should fix. Item 4 omits that the bound vanishes only when some share is cast across.**

C-059 line 25 (item 4): `share_bound_tendsto` needs p < 1, and the bound is useful once gapN > 0. With p = 1 the leading pattern is at the last cell, the rim (`one_top`), not at A.

*Correction:* add "whenever some share is cast across".

**124. Should fix. Item 7's test bullet reads an upper bound as the threshold.**

C-059 line 36: "the bound grows as one over that distance". What is proved is an upper bound on the round trip that grows as 1/δ, and so a sufficient condition for no switch. The actual threshold's dependence on δ is not proved.

*Correction:* "the proved bound grows as one over that distance (a sufficient condition for no switch; the exact threshold is not computed)".

**125. Note. The pages that carry C-059 are accurate.**

- **C-054's and C-057's limits:** their added bullets are accurate.
- **The panel brief:** the C-059 row, the C-057 row's changed assumption cell, and the close of question 6 ("a precise open question with two worked-out consequences") are fair and accurate.
- **FORMAL-STATEMENT.md:** J5c and the new "not established" bullet ("The theory has not said which applies") are accurate.
- **STATUS:** the C-059 bullet says "the pattern returned most strongly sits on the band touching A". That is the leading pattern, which is accurate.

### Part O: recheck of e7fe2dca (findings 116 to 120)

| # | Status | Evidence |
|---|---|---|
| 116 | closed | "The threshold gain is the fold, 2 + 4·√(…): above 2 … so that 2 is its limit as uptake grows without bound." |
| 117 | closed | "With an uneven split, on two or more cells, there is no resting state that is the same at every height, except silence." |
| 118 | closed | "The second part also depends on the scale of arrivals, which this record leaves unfixed". |
| 119 | closed | Correction 2 is now marked "(Not a correction to the brief … kept as a note.)". |
| 120 | accepted | A note only. |

- C-058's review line ("corrections … not rechecked") was accurate when written. It can now say "rechecked and found closed at `64e63cf1`".
- K5d's standing no longer says "Not yet reviewed". That is accurate after the review.
- The panel brief's header review line is accurate.

**126. Note. STATUS miscounts the notes applied to C-058.**

STATUS's C-058 bullet says "Reviewed, two notes applied, not rechecked". Four of the five findings (116 to 119) led to changes, and 120 needed none. Write "four notes applied", or "the notes applied". It can now say "rechecked".

No new error.

### sha256 at 6074e3cf

```
85c2d58d611c72d8bd652a6a9f4a0f0f4126b00d90a5fa3c4977a5def5360e12  theory/proofs/lean/Obelisk/RoundTheAxis.lean
007ae0bc915ca1f845f73fa69eee343fe5e714e528102f30e3a94572e3fec2b2  theory/proofs/lean/check/RoundTheAxisAxioms.lean
b5b79564f6649277255dff5f7e4f11d0b0030b456552256953dc8ff1e7bee563  theory/conjectures/C-059-round-the-axis.md
fd7f1e58b4041fec3728af62d1ce4b578760195a5fe698ba28d09d8d2908f434  records/runs/20261112-round-the-axis/RESULTS.md
c7638d9dc020d26777fbc38db453a3f3e3f426bc4f03c5278e6d9031c9120402  theory/conjectures/C-057-the-cones-own-switch.md
bd000b04eeb262b8d009a6f4603f29007f46fd4f0299032747c5f6a6302f5a32  theory/conjectures/C-054-where-the-cast-lands.md
d36527c648604b08ac94e7da3804f7e2feb7525e1339af2fe5d3d49a790c6e5b  theory/conjectures/C-058-the-cone-with-its-stores.md
2d2e3d469e82cd91d6b6f008d22f7665765c122ea8b850c470603b2fdeac18fc  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
46fe9f797d7b4c2826289834ce3142e0e7f309849f36501114d033f765f5e9e8  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
b5d8483608bfcf19bf768a99ff3f0bf06051b82e6edb2ecfc10d3f8bbddf5a14  STATUS.md
```

REVIEW: Part N pass with changes (findings 121 to 125); Part O pass (findings 116 to 120 closed; note 126)

## Recheck of aa132a21 (tracker #173)

Agent-written 2026-11-12 by starscream. Scope: the changes in `aa132a21` to C-059, STATUS.md, the panel brief, FORMAL-STATEMENT.md and C-058. None of these files changed between `aa132a21` and HEAD (`c29a1d9b`). No Lean changed, so I did not rebuild.

All 24 theorem names cited in C-059 exist in `theory/proofs/lean/Obelisk/RoundTheAxis.lean`; I checked each against its `theorem`/`def` line.

### Verdict: pass (findings 121 to 125 closed; one new should-fix, 127, and one note, 128)

| # | Status | The line that shows it |
|---|---|---|
| 121 | closed | C-059 item 1: "its formula matches C-057 item 7's continuum form (a comparison of the two formulas, not a theorem relating them)". |
| 122 | closed | C-059 plain words: "at any gain a self-sustained state exists once the bands are fine enough, while the pattern the round trip returns most strongly gathers on the band at A. Where the lit state itself sits is not proved." The picture now ends with "a pattern concentrated on the band at A is returned more than it was sent", which is about returns, not the lit state. |
| 123 | closed | C-059 item 4: "whenever some share is cast across … for any split with some share going across. (With nothing cast across the leading pattern sits at the rim.)" |
| 124 | closed | C-059 test bullet 3: "a proved upper bound on the round trip grows as one over that distance. It is a sufficient condition for no self-sustained state, not the threshold itself." |
| 125 | closed | A note only. The other pages are rechecked below. |

**Does anything still say or imply that the lit state sits at A?**

- **STATUS.md line 16:** no. It reads "the pattern returned most strongly sits on the band touching A (where the lit state itself sits is not proved)".
- **Panel brief:** no. The section 4 C-059 row (line 57) has the same parenthesis. Question 6 (line 71) says only that there is no threshold as the surface is divided, and says nothing about where a state sits.
- **FORMAL-STATEMENT J5c:** no. It reads "the leading pattern concentrates on the band touching A", and its standing adds "Where the lit state itself sits is not proved".
- **C-058's review line:** "rechecked and found closed at `e7fe2dca`". Accurate.
- **STATUS:** "Reviewed and rechecked" for C-058 is accurate. "Reviewed, four notes applied, not rechecked" for C-059 is accurate: 121 to 124 were applied and 125 needed nothing.
- **C-059 itself:** one line still does (finding 127).

**127. Should fix. The second test bullet still points the reader at A as if a state sits there.**

C-059 line 35 (tests, unchanged): "Item 4 says where to look first under the count round the axis: at the top." Item 4 is about the leading pattern. Read as a test instruction, the line implies that a lit state will be found at the top, which is not proved.

*Correction:* "Item 4 says where the round trip's leading pattern sits under the count round the axis: at the top (where a lit state sits is not proved)".

**128. Note. A limits line should name the leading pattern.**

C-059 line 44 (limits): "the band at A takes over late" refers to the leading pattern, numerically. Write "the leading pattern moves to the band at A late".

### sha256 at aa132a21 (unchanged at c29a1d9b)

```
837d6ed2c88f47bc3c0e4f8ea184334b8f624e9bd755b4f5bbe1b48ca1076ce8  theory/conjectures/C-059-round-the-axis.md
b9c9051f7df3d2d8b0b18b25ca5db9cb8e89b51bebeee005671388924f8eda3e  STATUS.md
5ca66c867b30d09537acae96770a44596e4a124752e8a134c83b7157516d3112  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
9e7c4ab040a4b89b7da659cdb27b97ffd3781a8c026c876f3c97dd1ac1b46cef  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
3a5cb0acf38921f96ea9d3d636674eb2be4ac9c386e8ca0d313fdce74ab45f89  theory/conjectures/C-058-the-cone-with-its-stores.md
```

RECHECK: pass (findings 121 to 125 closed; new finding 127 should fix, note 128)

## Review of 5753f986 (tracker #176)

Agent-written 2026-11-12 by starscream. Commit `5753f986`, re-pinned at `4cffeb04`. I built only `Obelisk.WholeSystemFlow`. I did not touch the untracked ConeLitState and StoresRoundTheAxis files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdict: pass with changes (findings 129 to 134; none blocking)

The Lean is sound. Every numbered item states its theorems with the hypotheses that matter, and the counterexample is exact. The plain words, the "neither time implies the other" limit and one test bullet each say a little more than is proved.

### (1) Build and axioms

- `lake build Obelisk.WholeSystemFlow` succeeds. The module imports Mathlib and `WholeSystemRuns`.
- `lake env lean check/WholeSystemFlowAxioms.lean` exits 0. It prints 101 × {propext, Classical.choice, Quot.sound}, 1 × {propext, Quot.sound}, 19 × {propext}, and 1 declaration with no axioms.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On a clean `git archive 4cffeb04`:
  - `check_proofs.py` passes.
  - `--statements` gives 84 differences; the extra one is `added C-060`, as expected.
  - `--citations` passes.
  - The archive shows 53 modules outside the root and 76 axiom reports.

### (5) Declaration count

An environment scan finds 127 declarations, and the report lists 122. The five left out are `_private…lipM.match_1.eq_1` to `eq_4` and `…lipM.match_1.splitter`. These are the pattern-match auxiliaries of the one definition `lipM`, as the record says.

### (2) Item by item

1. **The box.** `flow_inBox` assumes `Hyp`, c ≥ 0, a flow and a start in the box. No slope bound. Exact.
2. **The slope bound.** `FlowLip` requires:
   - c ≥ 0, Lg ≥ 0 and Lr ≥ 0;
   - `g_lip`: g(b) − g(a) ≤ Lg·(b − a), for f ≤ a ≤ b ≤ f + (the return at the top of the box) — "the range the box allows";
   - `r_lip`: r(b) − r(a) ≤ Lr·(b − a), for 0 ≤ a ≤ b ≤ topStore — C-056's bound.

   `flow_compare` uses `Hyp`, `FlowLip`, two flows and both starts in the box. "Rate constants need only be non-negative" is exact. "The stores need no slope bound of their own" is fair. In `lipM` the store-on-store entry is 0, because a store's own rate never rises with its own level (hardening and loss), so no extra bound on the store law is needed beyond the share's `r_lip`.
3. **The counterexample.** `sqSystem` has one place, one patch, K = R = 1, a share of 1 (`sqPatch`, which is monotone, so it hardens), the answer min(√b, 1), and no drive.
   - It meets C-052's `Hyp` with G = 1 (`sqHyp`), and the answer is continuous.
   - `silentFlow` and `litFlow`, whose sending is (1 − e^{−t/2})² with the store at 0, are both flows with rate 1. Both are 0 at time 0, and that start is in the box. At time 1 the lit flow is strictly above the silent one.
   - The store stays at 0 because the share is 1, so nothing is taken in.
   - The only standing assumption that fails is `FlowLip`'s answer bound at zero. The record says this "in words", and that is correct.
4. **Floor and ceiling.** `rest_le_flow` and `flow_le_rest` need c ≠ 0, which together with `FlowLip`'s c ≥ 0 means c > 0. `le_flow_of_up` and `flow_le_of_down` need no non-zero condition. Exact.
5. **From silence and from the top.** `flow_from_bottom`, `flow_from_top`, `flow_up_limit` and `flow_down_limit` need c > 0, continuous answers and `FlowLip`. Each is about a flow it is given. The record's limits say that items 5 and 6 take these solutions as given. Item 5's own text does not say so (finding 131).
6. **Held between.** `flow_between` needs only `FlowLip`, three given flows and the two starts. The limit and uniqueness parts add c > 0 and continuity. Exact.
7. **The memory family.** The family section assumes κ > 0, λ > 0, 1 ≤ γ (the hypothesis is `hγ : 1 ≤ γ`, so "gain at least one" is the Lean's), and above the fold. `fam_flow_upper_quarter` and `fam_flow_lower_quarter` also need c > 0, a flow in the box, and `hex` (a flow exists from every box start). `fam_flowLip` takes γ > 0 and holds with answer slope γ and share slope 1. Exact.
8. **The join with C-049.** `c049_upper_quarter` assumes τ > 0, `hex` for `c049W`, and a C-049 run with share ρ(0) ∈ (2/5, 1] and sending e(0) ∈ (1/2, 3]. It concludes ρ → 2/3 and e → 3/2. `c049_lower_quarter` assumes ρ(0) ∈ [0, 2/5) and e(0) ∈ [0, 1/2), and concludes convergence to 0. The record's ranges match. The lower one also needs ρ(0) ≥ 0 and e(0) ≥ 0, which "below" alone does not say (finding 133). `ofRun_isFlow` (τ ≥ 0, share in [0, 1], sending ≥ 0) and `c049_field` are as stated.

**Rate constants, item by item.** These are right where they matter:
- items 1 and 2: c ≥ 0;
- item 4: c ≠ 0;
- items 5 and 6 (limits): c > 0;
- items 7 and 8: c > 0 and τ > 0.

### (3) Vacuity

- **`IsFlow` is not empty for the systems used.** Silence is a flow of `famSystem` and of `c049W` (no drive, answer zero at zero). `sqSystem` has two flows.
- **The existence hypothesis `hex` can hold.** For `c049W` and the family, the field is Lipschitz on the box (`answer` and `clamp01` are Lipschitz), so solutions exist by standard theory. They extend to t < 0, as the two-sided derivative at 0 requires. This is not proved in Lean; the record says so. The theorems are not vacuous, but are conditional on `hex`.
- **No hypothesis is contradictory.**

### (4) Findings (numbering continues from 128)

**129. Should fix. The plain words claim more than items 3, 7 and 8 show.**

C-060 line 33 (plain words):
- "Where an answer can, a single start can have more than one future, and then no such statement can hold." Item 3 shows that order can fail, for one system. Item 1's box result holds with no slope bound. A system with a steep answer is not shown to break every movement result.

  *Correction:* "and then order between solutions can fail (item 3)".
- "the movement results no longer depend on a step size … rises from nothing to its quietest resting state" omits that the solutions are taken as given.

  *Correction:* add "for solutions that exist (existence is not proved)".
- "which side of the divide a start is on, in both the place and the patch, decides where it ends, at every rate" omits two things: the mixed quarters are undecided, and the existence assumption applies.

  *Correction:* "a start above the divide in both … ends lit and one below in both ends silent, at every rate, assuming solutions exist; the mixed starts are undecided".

**130. Should fix. "Neither time implies the other" is stronger than the argument given.**

- C-060 line 51 (limits), "Neither time implies the other … that would need a convergence theorem for the stepping scheme, which no module has". The argument shows that neither is derived from the other here. It does not show that neither implies the other mathematically. Under item 2's bounds the Euler steps converge to the solution, by standard theory, and order kept by every small step would pass to the limit. So the discrete results with a convergence theorem would give much of the continuous ones.
- The same wording is carried, unmarked, into C-056's limit ("Neither record implies the other") and FORMAL-STATEMENT K5e ("Neither K5c nor K5e implies the other").

*Correction:* "Neither is derived from the other here: going from one to the other would need a convergence theorem for the stepping scheme, which no module has". Make the same change in C-056 and K5e.

**131. Should fix. Item 5 does not say its solutions are given.**

C-060 item 5 ("a solution started from no sending and empty stores never decreases, and converges") does not say in the item that such a solution is given, not shown to exist. The limits do say it.

*Correction:* add "(given such a solution)" in item 5, as item 6 already does ("Given a solution from silence and one from the top").

**132. Note. The second test bullet generalises from one example.**

C-060 line 38: "a law that rises from zero more steeply than any straight line allows a place to light from silence with nothing driving it". This is shown for one system (min(√b, 1) with the whole arrival sent back). Write "can allow (item 3's example)".

**133. Note. Item 8's lower ranges omit their lower ends.**

C-060 item 8: "share below 2/5 and sending below 1/2" should read "share in [0, 2/5) and sending in [0, 1/2)", as the Lean has it.

**134. Note. The carried lines are accurate, apart from 130's wording.**

- C-056's changed limit.
- K5e, and K5c's standing "for continuous time see K5e".
- The panel brief's C-060 row, which says "Solutions are taken as given; their existence is not proved".
- The C-056 row's "continuous time is C-060".
- Q8's two changed sentences, including "existence of solutions is assumed, and with an answer that rises from zero like a square root it is false".
- The STATUS bullet ("Existence of solutions is assumed, not proved. Not yet reviewed").
- The index row.
- The STATUS bullet's "rises to the quietest resting state" means convergence, and Q8 says so. Acceptable.

**Corrections.** The record's corrections 1 to 3 are fair to the brief. The box needs no slope bound (item 1), and the comparison is false without the bound on answers (item 3).

**Known law.** Honest: Kamke and Müller, Hirsch, and the square-root non-uniqueness example are standard, and the record says no source was opened.

**Wording.** Nothing is worded as adopted, as his ruling, as a claim about the world, or as choosing a law. "The relaxation law is an encoding choice".

### sha256 at 4cffeb04

```
707038d71f65fac559852c8ae74ec9b6502cdcce4d165232d8d855bdd3b6d8b7  theory/conjectures/C-060-the-whole-system-in-continuous-time.md
643adc6c010e853e1a12ad1baa628cc6543474cad0ecfc874e6a49ac4b6641a2  theory/proofs/lean/Obelisk/WholeSystemFlow.lean
236087f391b04f72f7646ab89f3fb8983fead38d3329a55ced59624a345aedc5  theory/proofs/lean/check/WholeSystemFlowAxioms.lean
113514bf1172c077060ca845a2dcb1db67c8d6cbb1fc3bf24e71b9116a9a50ad  records/runs/20261112-continuous-time/RESULTS.md
056c64887faf60995a16e3700b34c7dd0753196f9cc4a85f3905ba2be8784463  theory/conjectures/C-056-runs-of-the-whole-system.md
b5c98819fefbac27cd05150959d9990e09596f6fb4edd5760bd4668d32413938  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
f58b816ad7612ee4c8c09c627dc798f51860c7704afb9654cc4744488cf9d846  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
1fd068be1c54af2e2a60bcb0c1ee2cd95f79eab711ac98bf80a3ec7086ca68d7  STATUS.md
```

REVIEW of 5753f986: pass with changes (findings 129 to 134)

## Review of 83583e16 (tracker #175)

Agent-written 2026-11-12 by starscream. Commit `83583e16`, re-pinned at `942a2885`. I built only `Obelisk.StoresRoundTheAxis`. I did not touch the untracked ConeLitState files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdict: pass with changes (findings 135 to 139; none blocking)

The Lean is sound, and every item matches its theorems with the hypotheses stated. Items 3 and 4 are jointly consistent on every lattice. The record's numbers reproduce. Two pieces of wording go beyond what is proved:
- one carried sentence in the panel brief's Q6;
- one reading, in item 1, presented as if it were a result.

### (1) Build and axioms

- `lake build Obelisk.StoresRoundTheAxis` succeeds. The module imports Mathlib, `ConeWithStores` and `RoundTheAxis`.
- `lake env lean check/StoresRoundTheAxisAxioms.lean` exits 0. It prints 85 × {propext, Classical.choice, Quot.sound}, 2 × {propext, Quot.sound} and 71 × {propext}.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 158 declarations, and the report lists all 158.
- On a clean `git archive 942a2885`:
  - `check_proofs.py` passes.
  - `--statements` gives 85 differences; the extra one is `added C-061`, as expected.
  - `--citations` passes.
  - The archive shows 54 modules outside the root and 77 axiom reports.

### (2) Definitions and items

**`axisSys n p sc ω χ P g`.**
- What a place z sends counts at band k's store as sc·volP(z)·coneK(z, k)·ω(k).
- What band k sends back reaches z with weight χ(k)·coneK(z, k)·wA(k)/(sc·ω(k)).
- The patch P is the same at every band, every place answers g, and there is no drive.
- The two counts:
  - `dens`: ω = wA = 1/area, so a store counts arrivals per unit of its band's area. "Density" is a fair name.
  - `total`: ω = 1, so a store counts all that arrives. "Total" is a fair name.
- `keep` keeps every band (χ = 1). `cutχ` sets χ = 0 for bands with midpoint below δ, so those bands send nothing back. They still receive.

1. **The two encodings agree with C-059.**
   - `returnAt_uniform` holds for any counts ω > 0, any χ and any sc > 0. With a uniform share σ, the return is `loopM (coneK p) (χ·wA) σ` weighted by volume, for every count and scale.
   - `sendMap_uniform` and `sendMap_uniform_cut` identify the maps with C-059's `axisT` and `axisTcut`. So "agrees … under both counts and at every scale, with and without the cut-off" is exact.
   - "Under the density count the scale enters every result only through κ'" is an observation, and an accurate one: every later density statement has κ and sc only as κ·sc.
   - "Under the total count the effective uptake at a band is κ' times the band's area, which at the band nearest A falls as one over the square of the number of bands" is a reading of the definitions (ω = 1 against wA = 1/area, with area ≈ mid/n). It is not a theorem (finding 136).
2. **Silence and small states.**
   - `silence_rest` (any patch, any ω and χ, g(0) = 0): `sendMap 0 = 0`.
   - `small_rest_zero_axis` (density count, or any count with ω·area ≤ 1, which includes the total count) applies to fixed sendings of the memory family with every sending below λ/(γ·κ·sc·n²), and concludes they are 0. The record matches.
   - "Silence is the only resting state" is `sendMap e = e ↔ e = 0` with e unrestricted. By C-052's `rest_iff` that is the statement about resting states of the whole, with no restriction to non-negative sendings or to the box. It is correct.
3. **The density count: a lit state at every gain on fine lattices.**
   - `lit_dens` assumes p < 1 and 1 + 2√((1 − p)λ/(κ·sc)) ≤ γ·(1 − p)²·(n − 1/(2n)). The factor (1 − p) under the root and n − 1/(2n) are both as stated.
   - It concludes greatest ≥ `colPat x` with x = (γA − 1)/(2A) > 0. `colPat` is x on the places whose cast falls across onto band 0, and 0 elsewhere. So "sends at least an explicit positive amount from every place that casts across onto the band nearest A" is exact, and greatest ≠ 0.
   - `memory_dens` gives least = 0 together with two distinct fixed sendings, so "more than one resting state" is exact.
   - `lit_dens_eventually` gives n ≥ C/(γ(1 − p)²) + 1. Exact.
4. **The density count: a lower bound.**
   - `no_lit_dens` (density count, or any count with ω·area ≤ 1) has the hypothesis γ·Mbar < 1 + 2√(λ/(κ·sc)), with `Mbar = p + (1 − p)(n − 1/(2n))`. There is no (1 − p) under the root, as stated. The conclusion is that silence is the only fixed sending.
   - "Both bounds fall as 1/n" holds for p < 1.
5. **The total count.**
   - `no_lit_total`: γ²(1 + p)κ·sc < 8λ gives silence only, for every n > 0. The 8λ and the (1 + p) are as stated.
   - `lit_total` (p < 1) has 2n²(1 − p) under the root. Exact.
   - "The upper bound tends to a constant" is read off the formula, as the record says.
6. **The cut-off.** `no_lit_cut` (δ > 0, density count or ω·area ≤ 1, so "under either count") assumes γ(p + (1 − p)/(2δ)) < 1 + 2√(λ/(κ·sc)) and gives silence only, for every lattice. Exact.
7. **The two-cell slice.**
   - `flat2_sym_level`: equal corner sendings mean the state is level.
   - `flat2_ordered` and `flat2_not_level` (γ > 0, sc > 0): a state that is not level is strictly ordered along the slice.
   - `flat2_fixed` gives the three fixed-point equations.
   - Item 7 says no more than these, and keeps "whether one exists is not proved".

**Which results need p < 1:** items 3 and 5's `lit_total`. The record says "with some share cast across" in both places.

### (3) Vacuity and joint consistency

- **Each hypothesis can be met.**
  - Item 3 holds for n large.
  - Items 4, 5 and 6 hold for γ small.
- **Items 3 and 4 are consistent on every lattice.** Write m = n − 1/(2n). The lower bound is (1 + 2√(λ/κ'))/(p + (1 − p)m), and the upper bound is (1 + 2√((1 − p)λ/κ'))/((1 − p)²m). The ratio of denominators is at least 1/(1 − p), and the ratio of numerators is at most 1/√(1 − p), so the lower bound is never above the upper.
- **The numbers agree.** At p = 1/2, κ' = 1, λ = 1/4 and n = 10, the bounds are 0.365 and 0.686, the same as the log's 0.3653 and 0.6863.

### (4) Numerics

`python3 -I numerics/owner_check.py` ran in 67 s, and its output matches `owner_check.log` exactly. The record's quoted numbers all match the log:
- density lower bound "about 4/n": log 3.39/n at 5 bands, rising to 3.90/n at 40;
- density upper bound "about 6.83/n": log 6.97/n to 6.83/n;
- density computed least gain: 1.325, 0.678, 0.341, 0.171;
- total computed least gain: 4.66, 4.38, 4.20, 4.10.

The flat-slice search found only level states at its ten gains. At gain 1000 it reports one resting state where C-058 gives two: the search misses the small lower state, so it is incomplete. This bears on finding 138.

### (5) Findings (numbering continues from 134)

**135. Should fix. The panel brief's Q6 says a threshold returns only under the total count, leaving out the cut-off.**

PANEL-BRIEF.md Q6: "with hardening stores beneath the surface one returns only if a store responds to the total arriving at its band and not to arrivals per unit of surface". Item 6 proves that leaving out a neighbourhood of A also gives a lattice-independent bound under either count. And "only if" claims necessity, which is not proved. Under the density count what is proved is that a lit state exists at every gain on fine lattices, which does rule out a uniform threshold there. Stated plainly, the density count loses the threshold; the total count or a cut-off keeps one.

*Correction:* "and with hardening stores beneath the surface one returns if a store responds to the total arriving at its band, or if a neighbourhood of A is left out; if it responds to arrivals per unit of surface it does not (C-061)".

**136. Note. Item 1's comparison of the two counts is a reading, not a theorem.**

C-061 line 24 (item 1): "Under the total count the effective uptake at a band is κ' times the band's area, which at the band nearest A falls as one over the square of the number of bands: the two counts differ in kind". This is a reading of the definitions, not a theorem.

*Correction:* add "(read off the definitions)".

**137. Note. Item 2's silence result needs the answer silent at zero.**

C-061 item 2: "For every patch, both counts and every gain, silence is a resting state" needs an answer silent at zero (`silence_rest`'s g(0) = 0). The memory family's answer meets it.

*Correction:* say "for every patch and any answer that is silent at zero".

**138. Note. The flat-slice search is incomplete.**

C-061's limits: "A numerical search on two cells at ten gains found only level states". The same search returns one resting state at gain 1000 where two exist. It is labelled a search, which is correct, but its incompleteness should be said.

*Correction:* add "(the search is not exhaustive: at gain 1000 it misses the small level state)".

**139. Note. The other carried lines are accurate.**

- C-059's and C-058's changed limits.
- K5f, and the new "What is not established" bullet.
- The panel brief's C-061 row.
- The STATUS bullet. Its first-person "My check before the work" is the lead's voice, which is acceptable.
- The index row.

**The plain words and the tests** say only what is proved:
- "the loudest resting state is lit at least on the places that cast across to the band nearest A" is the lower bound only;
- "falls away in proportion as the bands are refined" matches both bounds;
- "the threshold stays" matches the lattice-free lower bound.

**Corrections.** All three are fair. Correction 1 is accurate about the session's own pre-brief check. Correction 2 matches `silence_rest` (no condition on the patch). Correction 3 matches the brief's estimate (n against n − 1/(2n)).

**What a store responds to.** Nothing reads as the theory choosing what a store responds to. Line 27 is quoted verbatim. Nothing places the lit state beyond the lower bound on the column.

### sha256 at 942a2885

```
c4fb3d6a2d792c0e2582c5a079b4f29d145e712484382df5c73abe97d7a6bc5f  theory/conjectures/C-061-stores-round-the-axis.md
22e1f27239e41a1ee1e959a8c545c978b22c274dd6d5ca4bd2f87ca262831332  theory/proofs/lean/Obelisk/StoresRoundTheAxis.lean
b44070cdb5a1ccc601a20596138f440ee3dfa1a8cf65b2e4444062c24096582d  theory/proofs/lean/check/StoresRoundTheAxisAxioms.lean
3dc43cac702c0c7c99da2ac70a729d54aa1b4cad6e5a16acaa3cb8fa1c014f48  records/runs/20261112-stores-round-the-axis/RESULTS.md
e3ad5dc006ff3987b0d955b95eebd1987d9f9220757742b2878f961b5ef561ca  records/runs/20261112-stores-round-the-axis/numerics/owner_check.log
2729896d248daf9b6efdad7b8a042881a338276c928ce05204a72353616faeca  theory/conjectures/C-059-round-the-axis.md
a25f1ea5994d096758507317807fe719959913484a1c8e7be18923d62571d149  theory/conjectures/C-058-the-cone-with-its-stores.md
c188a4ae1b9969278ece6a60fa4af4024fb6f7f22384432141ff7dd8b64bd264  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
54bffc1b7e058f0c2ddc511ed71f4c752837ee49bbdbfa25b002b2e6366b69e6  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
9acef0cd02f4dd51c042b698a86610ff5c1cb6c73e8e30545f8c60565c80880a  STATUS.md
```

REVIEW of 83583e16: pass with changes (findings 135 to 139)

## Review of 1084c0e3 (tracker #174)

Agent-written 2026-11-12 by starscream. Commit `1084c0e3`, re-pinned at `e13f0aef`. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdict: pass with changes (findings 140 to 144; one must fix, 140)

The Lean is sound, and items 1 to 7 match their theorems. One claim, repeated in the fourth test bullet and the panel brief's C-062 row, contradicts C-052's definition of memory (finding 140). Item 6 and the plain words make the bound near A sound stronger than it is.

### (1) Build and axioms

- `lake build Obelisk.ConeLitState` succeeds. The module imports Mathlib, `SurfaceLoop`, `ConeSwitch`, `RoundTheAxis` and `CheckLoopSwitch`.
- `lake env lean check/ConeLitStateAxioms.lean` exits 0. It prints 107 × {propext, Classical.choice, Quot.sound}, 16 × {propext, Quot.sound}, 41 × {propext}, and 4 declarations with no axioms.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 168 declarations, and the report lists all 168.
- On a clean `git archive e13f0aef`:
  - `check_proofs.py` passes.
  - `--statements` gives 86 differences; the extra one is `added C-062`, as expected.
  - `--citations` passes.
- `numerics/after_proof.py` reruns (4 s) and matches its log exactly.

### (2) Item by item

1. **Connectedness.** `cone_irreducible` and `axis_irreducible` hold for 0 < p < 1 and σ > 0. `not_irreducible_one` and `not_irreducible_zero` hold for n ≥ 2, at p = 1 or p = 0, for every patch weight, place weight and σ: the places whose down (or across) cell is the one nearest A read only each other. Exact.
2. **One lit state.**
   - `cone_lit_unique` and `axis_lit_unique` (0 < p < 1, σ > 0, `Response g γ`) give "∃! non-zero non-negative fixed state ↔ γσμ > 1", and every such state is positive at every place.
   - "None otherwise" follows from the existence equivalences: C-057's `cone_switch_iff` for the flat slice, and `weighted_switch_iff_w` round the axis. The ∃! form alone would not say it.
   - In `axis_lit_unique`, μ is the largest characteristic value of `latA3`, the same quantity C-059's `lattice_top3` bounds. `axis_top_pos` gives it a positive pattern.
   - "An exact switch" is fair.
3. **Even split.**
   - `half_lit_level` (γσ > 2) gives a unique c > 0 with g(σc/2) = c, and every lit state equal to c at every place, "on and off the diagonal", so the half-weight places are included.
   - `half_lit_arrivals` gives arrivals c/2 at every cell.
   - `half_lit_rat` (σ = 1, γ > 2) gives c = γ − 2. I checked this: γ(c/2)/(1 + c/2) = c gives c = γ − 2.
4. **The lean.**
   - `arr n p e k` is (1/n)·Σ_x coneA(x)·coneK(x, k)·e(x), what the state sends to cell k per unit length.
   - `lit_arrivals_mono` (1/2 < p < 1) and `lit_arrivals_anti` (0 < p < 1/2) give strict monotonicity for every non-zero non-negative fixed state. That covers every lit state, at every gain where one exists.
   - The Knaster–Tarski step (greatest fixed point) is not used here. The proof works directly on any fixed point. Exact.
5. **Near the switch.**
   - `cone_lit_order_one` and `_order_two`, and the axis versions, restate C-055's sandwich for every positive fixed state, under the bend bounds and the "close" inequalities. Existence is not claimed in item 5, which is correct.
   - The names "bends at second order" (g/y = γ − O(y)) and "at third" (γ − O(y²)) are consistent with C-055 item 1.
   - `cone_lit_rat` gives explicit constants for γb/(1 + b) in the flat slice.
6. **Off the band nearest A.** `axis_offShare_le` (0 ≤ p ≤ 1, σ > 0, γ > 0, any area bound μ) says, for every non-negative state:

   gapN · (area-weighted square of arrivals off the cell nearest A) ≤ (p(1 − p)·hsum n + μ(1 − 1/(γσμ))) · (the total).

   So the share is at most the bracket divided by gapN, and only where gapN > 0. The first part over gapN is C-059's bound, which tends to zero only for p < 1. The second, μ·ε/((1 + ε)·gapN), behaves like ε only for small ε. "At most a bound made of two parts" leaves out the division and those conditions (finding 141).
7. **Far above the switch.**
   - "Scale a fixed response up" means the family γ·h with h fixed in C-044's class and γ ≥ Γ (`far_above`, `cone_far_above`, `axis_far_above`). Every lit state then lies between γ(H − η) and γH, where H = sup h. "Within any chosen fraction of the ceiling" is right (fraction η/H).
   - `axis_offShare_ge_far` gives (H − η)²·R(level)·N(e) ≤ H²·R(e)·N(level), i.e. off-A share(e) ≥ ((H − η)/H)²·off-A share(level). `level_offA_pos` (n ≥ 2) makes the level share positive. Exact.

### (3) Vacuity

None found.
- `axis_top_pos` builds the Perron–Frobenius pattern by hand: μ > 0 and ψ > 0. It is used by the uniqueness and sandwich theorems, so they are not empty.
- `lit_unique_of` needs every row lit; that follows from connectedness on two or more places, and holds trivially otherwise.
- The far-above theorems apply to any h in C-044's class, for example `CoupledMemory.answer`.

### (4) Findings (numbering continues from 139)

**140. Must fix. "No memory in the loop alone" contradicts C-052's definition of memory.**

- C-062 line 39 (fourth test bullet): "with a uniform share there is no memory in the loop alone: one lit state, whatever the start. More than one resting state needs stores (C-052, C-058, C-061)."
- The panel brief's C-062 row (line 60): "Without stores there is one lit state, so no memory in the loop alone."

Above the switch the loop alone has two resting states: silence (with no drive the loop map fixes 0) and the lit state. In C-052's sense (least ≠ greatest) that is more than one resting state. So "more than one resting state needs stores" is false. What C-062 proves is narrower: there is at most one lit state, so there are never two lit states. The defence brief is where a panel would catch this.

*Correction:* "there is exactly one lit state, whatever the start: silence and that state are the only resting states of the loop alone. Two different lit resting states need stores (C-058, C-061)." Make the same change in the panel brief's row.

**141. Should fix. Item 6, the plain words and the brief call the bound near A "gathered".**

- C-062 line 29 (item 6) leaves out that the bound is the bracket divided by `gapN`, valid where gapN > 0. It also leaves out that its first part vanishes only for p < 1, and that the second part is in proportion to the distance past the switch only for small distances.
- C-062 line 32 (plain words) says "Round the axis it is gathered at A only near the switch, in the sense of a bound that weakens as gain grows".
- The panel brief's row says "gathered toward the band nearest A only close to the threshold (a bound, and a weak one)".

The record's own numbers (bound 0.79 at 10 bands and 1.02 times the switch; above 1 from 1.5 times the switch at 10 bands) show the bound proves no gathering on coarse lattices. "Gathered" is supported only when the bands are fine and the gain is close to the switch, both together.

*Correction:*
- Item 6: "(the bracket divided by gapN, once gapN > 0; the first part tends to zero for p < 1)".
- Plain words and the brief: "near the switch and on fine lattices, a bound limits how much of it lies off the band nearest A; the bound is weak and says nothing far from the switch".

**142. Note. "About three times the switch" holds only on finer lattices.**

C-062 line 51 (limits): "says nothing once the gain is about three times the switch". The log has the bound above 1 at 3 times the switch on 10 to 80 bands (1.96 down to 1.14). On 10 and 20 bands it is already above 1 at 1.5 times (1.355 and 0.946; the second is just below 1). So "about three times" is right for 40 to 80 bands, and less on coarse lattices.

*Correction:* "from about 1.5 to 3 times the switch, depending on the number of bands".

**143. Note. The 1.08 figure is not from this commit's numerics.**

The limits figure "a factor 1.08 at 1.02 times the switch (flat slice, split 0.7, 12 cells)" comes from the brief's pre-check (brief line 18), not from `numerics/after_proof.log`. Its source should be named. The other quoted numbers match the log exactly:
- 0.788, 0.434, 0.251, 0.151 (the bound);
- 0.017, 0.003, 0.001, 0.000 (the computed share);
- 0.636, 0.678, 0.710, 0.737 (the level sending's share).

**144. Note. The carried lines are accurate, and the corrections are fair.**

**The changed sentences in C-057 and C-059** say nothing C-062 does not prove:
- C-057's picture says "that result is now checked for this round trip", and "That the lit state has exactly the leading pattern's shape at an uneven split is not proved".
- C-057's limit is accurate.
- C-059's plain words and its test bullet say "bounded toward the band nearest A close to the switch, spread far above it". Finding 141's caution applies to "bounded toward" only mildly, since it is stated as a bound.

**FORMAL-STATEMENT.md** is accurate: J5d, and the changed standings of J5a, J5b and J5c.

**The panel brief's C-057 and C-059 rows** are accurate.

**STATUS:** the C-062 bullet says "held toward the band nearest A only close to the threshold, by a weak bound". Accurate. The other two changed bullets are accurate.

**The index row** is accurate.

**Corrections 1 to 3** are fair. The brief does say the two "should agree in shape".

**Known law** is honest.

**Wording.** Nothing gives a meaning to A, the 45° angle or a held item. Nothing is worded as adopted, as his ruling, or as a claim about the world.

### sha256 at e13f0aef

```
5ab71912132238a11df5a86a46f719f244cbfc7bea4be19d5732917d68e5a336  theory/conjectures/C-062-the-cones-lit-state.md
f169205c01a080a26b58b35b24eef2163e74042af567bb04049b9b53b67ebd8e  theory/proofs/lean/Obelisk/ConeLitState.lean
7e60528379a404809927cbb9d04825002f6fcf6d779d7668ec6dbbcd2cbaf021  theory/proofs/lean/check/ConeLitStateAxioms.lean
ee126d0faeee9b7b28341b95fcf432b8ac38ca3b802871eee22a9cb8ac2a7084  records/runs/20261112-cone-lit-state/RESULTS.md
895211c2b6b65e43e153b0a363886363bb3b80b1f6a4bd217b709921e2e23003  records/runs/20261112-cone-lit-state/numerics/after_proof.log
2f5352e637a66554e5c7a84cd57267c4b650e8bde9acf246f0294bb41873f94c  theory/conjectures/C-057-the-cones-own-switch.md
3a37e0c7f5cb4198daa9c0f38662ec4433378f5051769db6badd94bd90d4c790  theory/conjectures/C-059-round-the-axis.md
293d588f0a09d46f18c49747a3654a787e577fc10e01ebb34f7a986741e00bd2  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
be8928e687a70354ab4cbf48ded7e420ee72e9eb8a1908f49c28e0e5f60409b2  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
8774573cf1957f057608974031cc1b7d4eed4bc0c6ba472d3bda4850265ca916  STATUS.md
```

REVIEW of 1084c0e3: pass with changes (findings 140 to 144; must fix 140)

## Recheck of bb897aef (tracker #176, #175)

Agent-written 2026-11-12 by starscream. Scope: `git show bb897aef -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 129 to 139 closed; nothing unproved introduced)

| # | Status | The line that shows it |
|---|---|---|
| 129 | closed | C-060 plain words: "then order between solutions can fail (the box is still kept). All of this is about solutions that are given … starts above in one and below in the other are undecided." |
| 130 | closed | C-060 limits: "Neither time is derived from the other here … A convergence theorem for the stepping scheme would carry the discrete results over to continuous time; no module has one." C-056 now says "Neither record is derived from the other", and K5e "Neither of K5c and K5e is derived from the other here". |
| 131 | closed | C-060 item 5: "and for solutions that are given (their existence is not proved)". |
| 132 | closed | C-060 test bullet: "(One example; no general statement about steep answer laws is proved.)" |
| 133 | closed | C-060 item 8: "share at least zero and below 2/5 and sending at least zero and below 1/2". |
| 134 | closed | A note. The carried lines are now consistent: STATUS, the panel brief's C-060 row, Q8 and K5e. |
| 135 | closed | Panel brief Q6: "a threshold is proved to stay if a store responds to the total arriving at its band, or if a neighbourhood of A is left out, and to fall away as the surface is divided if it responds to arrivals per unit of surface (C-061)". |
| 136 | closed | C-061 item 1: "(an observation about the statements, not a theorem of its own)" and "read from the definitions and shown by items 3 to 5, not a theorem of its own". |
| 137 | closed | C-061 item 2: "and an answer that is zero when nothing returns". |
| 138 | closed | C-061 limits: "not an exhaustive one: at the largest gain tried it found one of the two lit level states that exist". |
| 139 | closed | A note. The carried lines are in K5f, the brief's C-061 row and STATUS. |

- **Nothing unproved introduced.** Each new sentence matches what was established in the reviews.
- **C-060's new remark** ("A convergence theorem for the stepping scheme would carry the discrete results over") is stated as what such a theorem would do, not as proved. That is acceptable.
- **The review-status lines** were accurate when written: STATUS's "six notes applied, not rechecked" and "five notes applied, not rechecked", and the records' "not rechecked". They can now say "rechecked and found closed at `bb897aef`".

### sha256 at bb897aef

```
065fcdb88305eceb30b8443a7c1861ccc2f4bf90f9503878b0ba5794f923d8a6  theory/conjectures/C-060-the-whole-system-in-continuous-time.md
f80130cb9abca2221d26d59880e3f6960b723573b10edb41ab4a8437c560bbce  theory/conjectures/C-061-stores-round-the-axis.md
d924a6a34dd05778dc56986db9bee3ce60dd7538ab0d4b5ddd47daa4b321c5fb  theory/conjectures/C-056-runs-of-the-whole-system.md
2078f6174d02e5f7287da0c8382986cd741e3dbb4b6af887343cbd89e21046f7  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
c2c0f7f0b60db4678e14b874b4f28dc098e2efacd1474d10445a65c583e24cdb  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
c2f93c590988b500b551345646e561fb4b7edd2dc30be3ee70be56c31bcd46f0  STATUS.md
```

RECHECK of bb897aef: pass (findings 129 to 139 closed)

## Recheck of 5d2b6c52 (tracker #174)

Agent-written 2026-11-12 by starscream. Scope: `git show 5d2b6c52 -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed and I did not rebuild. I did not touch the ShapeNearSwitch or WholeSystemExistence files.

### Verdict: pass (findings 140 to 144 closed; one new should-fix, 145, and one note, 146)

| # | Status | The line that shows it |
|---|---|---|
| 140 | closed, with finding 145 | C-062 line 39, the fourth test bullet: "with a uniform share the loop never has more than one lit state: above the switch its resting states are exactly silence and that one state, and at or below it silence alone. A record showing two different lit states under one fixed gain contradicts the encoding with a uniform share. (With stores beneath the surface there can be more …)". The panel brief's C-062 row, last cell: "never more than one lit state (above the threshold the resting states are silence and it)". The claim of no memory is gone from C-062, STATUS, the panel brief's row and its header, and J5d. The only remaining mention is STATUS's own account of the error ("I had written that the loop alone has no memory, which is wrong …"), which is accurate. "A record showing two different lit states … contradicts the encoding" is fair: `cone_lit_unique` and `axis_lit_unique` give at most one non-negative non-zero fixed state. |
| 141 | closed | C-062 line 29, item 6, checked term by term against `axis_offShare_le`. "a gap number of the lattice … times the part … off the band nearest A (area times density squared) is at most the whole times a sum of two terms: C-059's term for the leading pattern [p(1 − p)·hsum n], and the largest value times (1 − 1/(gain × share × largest value))". It adds "Where the gap number is positive this bounds the off-A share by the sum divided by it". "The first term's contribution tends to zero … when something is cast across" matches `share_bound_tendsto` (p < 1). "The second is in proportion to the distance past the switch while that distance is small" matches με/((1 + ε)·gapN). The plain words now say "on fine lattices and close to the switch … the bound says nothing on coarse lattices or well above the switch", and the panel row, STATUS and J5d all now say "fine lattices" or "weak bound". |
| 142 | closed | C-062 limits: "It exceeds one, and so says nothing, from about 1.5 times the switch on 10 bands, and on any lattice from about three times the switch." This matches the log, which has 1.355 at 1.5 times on 10 bands, and 1.96, 1.49, 1.26, 1.14 at 3 times on 10 to 80 bands. See note 146. |
| 143 | closed | The 1.08 figure is now attributed to `numerics/before_brief.log`. That file is tracked (commit `ed22ed68`) and reads "gam*lam=1.02: e/v max/min=1.0755". |
| 144 | closed | A note. |

**Review-status lines.** All accurate:
- C-060 and C-061: "rechecked and found closed at `bb897aef`".
- C-062: "the corrections are in this version and have not been rechecked".
- STATUS: C-060 "six notes applied and confirmed closed on recheck", C-061 "five notes applied and confirmed closed on recheck", and C-062's account of the must-fix.
- The panel brief header: "the C-062 row said 'no memory in the loop alone', which was wrong … corrected, not rechecked".

With this recheck, C-062's lines can now say "rechecked and found closed at `5d2b6c52`", subject to finding 145.

**145. Should fix. "The resting states are exactly silence and that one state" holds only among states that are nowhere negative.**

C-062 line 39 and the panel brief's C-062 row both state it for all resting states. The uniqueness theorems (`cone_lit_unique`, `axis_lit_unique`, `lit_unique_of`) count non-negative non-zero fixed states. C-044's `Response` class allows answers that are negative for negative arguments. `tanh` is in the class (C-055 item 5, `response_tanh`). For an odd answer, the negative of the lit state is also a fixed state of the loop. So, as worded, "exactly silence and that one state" is not proved for the whole class. C-062 itself defines "lit state" as "nowhere negative", so the fix is only a qualifier.

*Correction:* "above the switch its resting states that are nowhere negative are exactly silence and that one state, and at or below it silence alone". The panel row should read "(among states nowhere negative, above the threshold the resting states are silence and it)". This matters little for answers that are zero for negative arguments, such as C-049's `answer`.

**146. Note. "On any lattice from about three times the switch" goes beyond the computed lattices.**

The log covers 10 to 80 bands. That the bound stays above one at three times the switch on finer lattices is an extrapolation. It is plausible, since μ/gapN appears to settle near 1.5, but it is not computed.

*Correction:* "on every lattice computed (10 to 80 bands)".

No other correction introduced anything unproved.

### sha256 at 5d2b6c52

```
575c149eb555671630c34ffb117bd1a083144855ea2ab7c2f3a3224edbe3660a  theory/conjectures/C-062-the-cones-lit-state.md
5d8a63f7e147de118176031098ca81247a744b5ba2be6078485cd51c97288874  theory/conjectures/C-060-the-whole-system-in-continuous-time.md
1a0cbfe98aa4f77b3f6afa1428b5efeed05db51a147894a03a854b3ae0e9ae9f  theory/conjectures/C-061-stores-round-the-axis.md
2c38bcfd235037a1aaaf8980496bfcaf0514b47d46c38b3c90d181d81983ca8d  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
79328259ca2983d35f9ad5984fe679135e1a9e1ff8a1da1d08839e830cdef58d  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
d83237ec6c55c04e2c55940b31f4439ca50ae9eec3a22ad9f74602d60d4fef27  STATUS.md
```

RECHECK of 5d2b6c52: pass (findings 140 to 144 closed; new finding 145 should fix, note 146)

## Review of 93c8cb58 (tracker #178)

Agent-written 2026-11-12 by starscream. Commit `93c8cb58`, re-pinned at `ae1d6945`. I built only `Obelisk.WholeSystemExistence`. I did not touch the untracked ShapeNearSwitch files. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

**Finding 145 and note 146 from the last recheck are closed (`9a6cfedf`):**
- **145:** C-062's fourth test bullet now reads "among states that are nowhere negative, above the switch its resting states are exactly silence and that one state … (States with negative sendings are outside what is proved …)".
- **146:** C-062's limit now reads "on every lattice computed (10 to 80 bands)".

### Verdict: pass with changes (findings 147 to 151; none blocking)

The Lean is sound, and the existence proof is real. Every item matches its theorems.

Where the wording goes past what is proved:
- C-063's plain words, and the panel brief's C-063 row, repeat a claim C-060 already corrected: that "the side of the divide it starts on decides where it ends". The mixed quarters are undecided.
- One sentence of Q8 and one C-049 limit now contradict C-063.

### (1) Build and axioms

- `lake build Obelisk.WholeSystemExistence` succeeds. The module imports Mathlib and `WholeSystemFlow`.
- `lake env lean check/WholeSystemExistenceAxioms.lean` exits 0. It prints 44 × {propext, Classical.choice, Quot.sound} and 6 × {propext}.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 51 declarations, and the report lists all 51.
- On a clean `git archive ae1d6945`:
  - `check_proofs.py` passes.
  - `--statements` gives 87 differences; the extra one is `added C-063`, as expected.
  - `--citations` passes.

### (2) Item by item

1. **The bound on how fast the rates change.**
   - `field_lipschitzOnWith` and `field_dist_le` work on the box only, for any two states of the box (not only ordered ones). The constant is `lipK`, explicit, for the largest-coordinate distance.
   - `field_abs_le` is the two-sided coordinate form.
   - Exact.
2. **Existence.**
   - `flow_exists` assumes exactly `Hyp`, `FlowLip` (which includes c ≥ 0) and a start in the box. It gives an `IsFlow`, with a two-sided rate at every t ≥ 0, time 0 included.
   - "Defined at every later time" is right. The tamed solution (`tame_global`) is defined on all of ℝ.
   - "Stays in the box" is proved: `tame_sol_inBox` for the tamed solution, and C-060's `flow_inBox` for any flow. The carried lines (STATUS, K5g) that say so are supported.
3. **Uniqueness.** `flow_unique` (u starts in the box, u(0) = v(0)) is exact.
4. **Silence, the top, and between.**
   - `exists_flow_from_bottom` and `_top` need c > 0 and continuous answers.
   - `flow_between_exists` needs only `Hyp` and `FlowLip`. Item 4 puts it under "positive rate constants and continuous answers", which asks more than needed; that is harmless.
   - `flow_limit_between'` and `flow_tendsto_of_unique'` need c > 0 and continuity.
5. **The memory family.** `fam_flow_upper_quarter'` and `_lower_quarter'` assume κ > 0, λ > 0, 1 ≤ γ, above the fold, c > 0, and a start in the box. Exact.
6. **C-049's runs.**
   - `c049_run_existsUnique` covers τ ≥ 0, ρ(0) ∈ [0, 1] and e(0) ∈ [0, 3]. A run exists, stays within those ranges, and is equal to every run from the same start. Exact.
   - The quarters (`c049_upper_quarter'`, `_lower_quarter'`, τ > 0) have share ∈ (2/5, 1] with sending ∈ (1/2, 3], and share ∈ [0, 2/5) with sending ∈ [0, 1/2).
   - Item 6's second sentence ("a run that starts with share above 2/5 and sending above 1/2 tends to the lit state") leaves the upper bounds 1 and 3, and the lower bounds 0, implicit. They come only from the previous sentence's ranges. That matters a little: a C-049 run started with sending above 3 is not covered (finding 148).
7. **Separation and restarting.**
   - `flow_dist_le` uses the largest-coordinate distance with the constant `lipK`: dist(u(t), v(t)) ≤ dist(u(0), v(0))·e^{lipK·t}.
   - `flow_semigroup` holds for z starting in the box and s ≥ 0. Exact.

### (3) Vacuity

None found. The existence proof is real:
- `tame` is the field read at the state clamped into the box. It agrees with the field on the box, and it is Lipschitz and bounded on the whole space.
- `tame_global` applies the library's `IsPicardLindelof` on [−(n+1), n+1] for every n and glues the pieces by uniqueness.
- `tame_sol_inBox` shows that a box start never leaves the box, which is Nagumo's condition proved directly. So the tamed solution is a flow of the original field.
- `fam_hex` (γ > 0, c ≥ 0) and `c049_hex` (τ ≥ 0) give exactly C-060's `hex`: "∀ z0 in the box, ∃ z, IsFlow ∧ z 0 = z0". Their hypotheses are weaker than C-060's uses (γ ≥ 1, c > 0, τ > 0), so they discharge it.
- No hypothesis is contradictory.

### (4) and (5) Findings (numbering continues from 146)

**147. Should fix. "The side of the divide decides where it ends" overstates; the mixed quarters are undecided.**

- C-063 line 32 (plain words): "For the worked memory example, every start has exactly one run, and which side of the divide it starts on, in both the place and the patch, decides where it ends."
- The panel brief's C-063 row (line 61): "every start has exactly one run, and the side of the divide it starts on, in both place and patch, decides where it ends."

Starts above in one coordinate and below in the other are undecided. C-060's plain words were corrected for exactly this (finding 129). Also, "every start" means every start with share in [0, 1] and sending in [0, 3].

*Correction:* "every start with share between zero and one and sending between zero and three has exactly one run; one starting above the divide in both the place and the patch ends lit, one below in both ends silent, and the mixed starts are undecided". Make the same change in the brief's row.

**148. Note. Item 6's quarters leave their ranges implicit.**

C-063 line 29 (item 6): write "a run that starts with share above 2/5 (and at most one) and sending above 1/2 (and at most three)", and "share at least zero and below 2/5 and sending at least zero and below 1/2", as C-060 item 8 now does.

**149. Should fix. Q8 still says it is not proved that runs exist.**

PANEL-BRIEF.md Q8 (line 77) still says "(proved for one patch and one place in a worked example, C-049; that runs exist and the full reach of each state are not proved)". The same Q8 now cites C-063, and C-063 item 6 proves that C-049's runs exist, for starts with share in [0, 1] and sending in [0, 3].

*Correction:* "(… C-049; that runs exist from every start with share in [0, 1] and sending in [0, 3] is proved in C-063; the full reach of each state is not proved)".

**150. Note. C-049's original limit still says runs are not proved to exist.**

C-049 line 45 still reads "Not proved: that runs exist (every theorem is about a given run)", while the new line below it says they exist from the stated starts. A reader of the limits list sees both.

*Correction:* qualify line 45: "Not proved in this record's module: that runs exist (see the added line: C-063 proves it for starts with share in [0, 1] and sending in [0, 3])".

**151. Note. Accurate as written.**

- **Test bullets:**
  - The first is accurate: two records from one start in the box that differ contradict the encoding, under its slope bounds and in continuous time.
  - The second ("how slowly at first") is fair as an upper bound on separation, and the limits call the constant crude.
  - The third is accurate within the ranges.
- **Corrections:** both are fair. Correction 2's quotation of C-049's limit is verbatim.
- **Limits:**
  - "whether existence survives without the bounds was not attempted" is honest. With continuous answers, existence without the slope bound would follow from Peano's theorem, which could be noted.
  - Reading C-060 item 3 as a failure of uniqueness is correct: two flows from silence.
- **Known law:** honest.
- **Carried lines:** these are accurate:
  - C-060's changed limit bullet and plain-words sentence;
  - K5e's changed standing and K5g;
  - the changed C-060 row;
  - the STATUS C-063 bullet and C-060 sentence;
  - the index row.

### sha256 at ae1d6945

```
4527aea62451e118a6fa812aeb7b56fc111b454322b551cb57e10df491e255ca  theory/conjectures/C-063-solutions-exist-and-are-determined-by-their-starts.md
1ae12485ac5909f09a2e19a3f3a5fdd116ce988d68da40496520a29ca224c26a  theory/proofs/lean/Obelisk/WholeSystemExistence.lean
5eeaa124a23715017a469c28a2201b486e0b1ff41d8d9d6905f5235dd53dca60  theory/proofs/lean/check/WholeSystemExistenceAxioms.lean
0f3b502cdbb09556ede4736b34679b73884069003b8a416b0e90a105b092782d  records/runs/20261112-flow-existence/RESULTS.md
95f0e61f246f5f803d8bf71e54ed95570933d03251975033dcd83469e072e09c  theory/conjectures/C-060-the-whole-system-in-continuous-time.md
02d620a0205d751ab74d0460cafd3e3dc16a4ee79ac59fb9104dc1ce305a82e2  theory/conjectures/C-049-memory-from-the-loop.md
dd2c8daee1151244cc859efbbe2c0c974628888ea295a23f7a7b6e1d397f6a82  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
9a7e352093561ef3e9ff0cf2a09efdd5d9835fe3ee7808ae89b5c2be1a70d20f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
c1f1df74ac4f93fc1c970acffe0087bc96a73b9d6b5577dd8b08c87f9c387d46  STATUS.md
```

REVIEW of 93c8cb58: pass with changes (findings 147 to 151)

## Review of 1bf66567 (tracker #177)

Agent-written 2026-11-12 by starscream. Commit `1bf66567`, re-pinned at `cf55727f`. No change to `CURRENT-POSITION.md` or `APPROVALS.jsonl`.

### Verdict: pass with changes (findings 152 to 156; none blocking)

The Lean is sound. Each item matches its theorems, and every number in the limits matches the log. What needs changing is narrower:
- item 2 omits one hypothesis that its theorem states;
- the carried STATUS line states the shape result without its conditions;
- "as much as" is stated as equality where only closeness is proved.

### (1) Build and axioms

- `lake build Obelisk.ShapeNearSwitch` succeeds. The module imports Mathlib, `SurfaceLoop`, `ConeSwitch`, `RoundTheAxis`, `CheckLoopSwitch` and `ConeLitState`.
- `lake env lean check/ShapeNearSwitchAxioms.lean` exits 0. It prints 63 × {propext, Classical.choice, Quot.sound}, 3 × {propext, Quot.sound} and 50 × {propext}.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 116 declarations, and the report lists all 116.
- On a clean `git archive cf55727f`:
  - `check_proofs.py` passes.
  - `--statements` gives 88 differences; the extra one is `added C-064`, as expected.
  - `--citations` passes.
- `numerics/gap_and_rate.py` reruns (7 s) and matches its log exactly.

### (2) Item by item

1. **The gap.** `gap_exists` assumes T ≥ 0, connected, and the symmetry T(x, y)·a(x) = T(y, x)·a(y) with a > 0. It also assumes a positive v with Tv = λv and λ > 0. It concludes that some λ₂ < λ has ⟨u, Tu⟩_a ≤ λ₂·⟨u, u⟩_a for every u with ⟨u, v⟩_a = 0. That inequality is "returned at most λ₂-fold in the weighted form".
   - `cone_symm` holds against place area and `axis_symm` against place volume, for any p and σ.
   - `cone_gap` and `axis_gap` hold for 0 < p < 1 and σ > 0.
   - Exact.
2. **The shape, with a rate.**
   - `shape_order_one` assumes:
     - T ≥ 0, a > 0, `Response g γ`, v > 0 with Tv = λv, λ > 0;
     - the gap λ₂ (`hgap`), and **0 < 1 − γλ₂**;
     - 0 < c₁ ≤ c₂ and the first-order bend γ − c₂y ≤ g(y)/y ≤ γ − c₁y on (0, δ);
     - 0 < vmin ≤ v ≤ vmax;
     - ε = γλ − 1 > 0, with εvmax/(c₁λvmin) < δ and c₂εvmax < c₁vmin·γλ;
     - a positive fixed point e.
   - It concludes that the remainder is orthogonal, that the norm splits (Pythagoras), and that (1 − γλ₂)²‖perp‖² ≤ (c₂εvmax/(c₁vmin·γλ − c₂εvmax))²‖e‖². The norms are weighted square norms.
   - Taking square roots, ‖perp‖ ≤ [c₂εvmax/(c₁vmin·γλ − c₂εvmax)] / (1 − γλ₂) · ‖e‖. As ε → 0, γλ → 1 and γλ₂ → λ₂/λ, so the factor of ε tends to (c₂/c₁)(vmax/vmin)·λ/(λ − λ₂). The record's limit and "a constant times ε times the weighted size" are fair.
   - "Place by place, with a constant that depends on the lattice" is `perp_pointwise`. Exact.
   - The hypothesis 0 < 1 − γλ₂ holds near the switch (it is ε < λ/λ₂ − 1), but it is not stated in item 2 (finding 152).
3. **Second-order bend.** `shape_order_two` has the same structure with second-order bend bounds and squared vmax/vmin. The rate ε is proved. The √ε growth of size is correctly attributed to C-055 item 1 and not claimed here.
4. **The cone.** `cone_shape` and `axis_shape` hold for 0 < p < 1, σ > 0, the closeness conditions and **0 < 1 − γλ₂** (stated explicitly in the theorems), for positive fixed points. Exact.
5. **Round the axis: the off-A share.**
   - `axis_share_near` takes as hypotheses the shape bound κ²‖perp‖² ≤ ρ²‖e‖² (supplied by `axis_shape`, with κ = 1 − γλ₂) and any η ∈ (0, 1) with ρ²(1 + η²) ≤ κ²η².
   - It concludes two-sided pinches and |share(e) − share(ψ)| ≤ (4η + η²)/(1 − η)².
   - η can be taken of order ρ/κ, and ρ ∝ ε with lattice-dependent constants. So "η in proportion to ε on that lattice" is fair.
   - "First approach the switch on a fixed lattice, then refine the bands, and the off-A share tends to zero" is a valid chain of proved inequalities. On each lattice, as ε → 0, share(e) → share(ψ), using C-062 for the lit state's positivity. Then `axis_lead_share` gives share(ψ) ≤ p(1 − p)·hsum/gapN, where gapN > 0, and C-059's `share_bound_tendsto` (p < 1) sends that bound to 0 as n grows.
   - No step needs anything unproved. The limits are taken by hand from the inequalities, which the record's limits say. Correct.
6. **The flat-slice gap.**
   - `half_place_gap`: λ₂ ≤ σ/4 at p = 1/2, for every n > 0.
   - `half_gap_attained`: attained, for n ≥ 2.
   - So "exactly a quarter of the share, against a half", on two or more cells, is exact.
   - `cone_place_gap`, with β ≥ max m(midpoint), gives the uneven bound σ·β, so "at most the share times the largest value of m(ρ) at a cell midpoint" is exact. `flat_surface_second` and `lift_gap` are as stated.

### (3) Vacuity

- **The closeness hypotheses can be met.** As ε → 0 with the lattice fixed, εvmax/(c₁λvmin) < δ, c₂εvmax < c₁vmin·γλ and 1 − γλ₂ > 0 all hold eventually. For the cone round the axis on ten bands, with vmax/vmin = 82, c₁ = γ/2 and c₂ = γ, the validity window is ε < 1/163 ≈ 0.006. The bound is below one only for ε below about 0.0025. The record's "only below about 0.003 past the switch" reads as the second, which is fine.
- **`0 < 1 − γλ₂` is implied near the switch, not an independent extra assumption.** The record should still state it (finding 152).
- **The gap theorem's hypotheses are met by the cone** (`cone_gap`, `axis_gap`).

### (4) Plain words, tests, corrections, limits, Known law

**The limits' numbers all match `numerics/gap_and_rate.log`:**
- vmax/vmin: 82.002, 361.138, 1520.348;
- the bound at 0.001 on ten bands: 3.07e−01, against a computed 1.60e−04;
- the flat slice at 0.01 and 0.001: 6.77e−01 and 5.93e−02, against computed 1.35e−02 and 1.40e−03;
- the axis relative gaps 0.6396, 0.6606, 0.6653, 0.6663, so second values over the largest of 0.360, 0.339, 0.335, 0.334;
- the flat relative gaps at p = 0.7: 0.2446, 0.1803, 0.1506, 0.1369.

**The tests:**
- The third test bullet's λ/(λ − λ₂) = (σ/2)/(σ/4) = 2 at an even split, with vmax/vmin = 1, is right.
- The first test bullet holds under the bend and closeness hypotheses (finding 153).

**The corrections** are fair to the brief:
- The brief offered "rate √ε or ε, whichever is true".
- The brief proposed the second-largest diagonal entry as a test. The counterexample of two copies of a two-by-two swap, with zero diagonal, is valid.
- The brief did not state that the largest value must be positive.

**Known law** is honest. Perron–Frobenius, and Crandall and Rabinowitz named as the standard picture, are correct, and no source was opened.

### (5) Findings (numbering continues from 151)

**152. Should fix. Item 2 does not state the hypothesis 0 < 1 − γλ₂.**

C-064 line 25 (item 2): "ε small enough in an explicit sense" should name 0 < 1 − γλ₂, that is ε < λ/λ₂ − 1. `shape_order_one`, `shape_order_two`, `cone_shape` and `axis_shape` all take it as a hypothesis. It holds near the switch.

*Correction:* add "(including γλ₂ < 1, which holds once ε < λ/λ₂ − 1)".

**153. Note. The first test bullet should name its hypotheses.**

C-064's first test bullet: "A lit state near the switch whose shape differs from the leading pattern by more than the bound contradicts the encoding." This holds for a response with the stated bend bounds, inside the closeness window.

*Correction:* add "(for a response with the stated bend bounds, inside the window where the bound holds)".

**154. Should fix. STATUS states the shape result without its conditions.**

STATUS's C-064 bullet: "just past the threshold the lit state has the shape … It does, and the mismatch shrinks in proportion to the distance past the threshold". It leaves out "for a response whose bend near zero is bounded on both sides". The panel brief's row has "whether the response bends at first or at second order", and J5e has "for a response that bends at first or at second order".

*Correction:* add "for an answer whose bend near zero is bounded on both sides".

**155. Should fix. "As much as" is stated as equality where only closeness is proved.**

Three places say that what the lit state sends to the surface "sits on the band nearest A as much as that pattern does": the plain words (C-064 line 31), the panel brief's C-064 row, and the STATUS bullet. What is proved is closeness: within (4η + η²)/(1 − η)², with η → 0 as ε → 0 on that lattice. J5e's "tends to the leading pattern's share" is right.

*Correction:* "sits on the band nearest A nearly as much as that pattern does, the difference shrinking as the threshold is approached".

**156. Note. The other carried lines are accurate.**

- **C-062's changed limit:** accurate, with "(this session's check before the brief, `numerics/before_brief.log`)" kept.
- **J5d's standing** ("For the lit state's shape … see J5e"): accurate.
- **J5e:** accurate.
- **The changed C-062 row in the panel brief:** accurate.
- **STATUS's changed C-062 sentence**, "now proved (C-064 below)": accurate, subject to 154.
- **The index row:** accurate.

### sha256 at cf55727f

```
a9dd4e1840955343db08a2ee87dad195cf8fc8036a6a0e5036f0f8770376e429  theory/conjectures/C-064-the-lit-states-shape-near-the-switch.md
b922167ed5bff1163cd7d6e96b85be74c61857ba045f741991e5051afc986fc7  theory/proofs/lean/Obelisk/ShapeNearSwitch.lean
77a0bc42800a75f4563873af264206f25adb4511f5a77e08239f9393b2e7b734  theory/proofs/lean/check/ShapeNearSwitchAxioms.lean
5b7887d7446474e6ef6af1c03698a9e5eee3a46b0518791fee23b378b34121df  records/runs/20261112-shape-near-switch/RESULTS.md
9d4d566d90d2022ccbd3790c9a9faf4e57b4f6155861600c4e7d64060c802186  records/runs/20261112-shape-near-switch/numerics/gap_and_rate.log
f8ac4f2a7c7ca435410ccfe0d78af74d57b5cf23a5c4ebc6a7e652c8809414b8  theory/conjectures/C-062-the-cones-lit-state.md
826967dd0e195d4d2bdaf5d8d542cfc2228a49320811fe0aaedd2349c9223fe0  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
cd16cf95ce497d0976342c160b527caf387b5eaabbd94d82c4aacb64940466c3  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
1ee3be665f961e19575488dd2c6ba4b20dcfdfaf2e4d69ce0a11d097db199ae9  STATUS.md
```

REVIEW of 1bf66567: pass with changes (findings 152 to 156)

## Recheck of 5c1fc6ce (tracker #178)

Agent-written 2026-11-12 by starscream. Scope: `git show 5c1fc6ce -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 147 to 151 closed; one note, 157)

| # | Status | The line that shows it |
|---|---|---|
| 147 | closed | C-063 plain words: "every start with share between zero and one and sending between zero and three has exactly one run; a start above the divide in both … ends lit and one below in both ends silent, and starts above in one and below in the other are undecided". The panel brief's C-063 row: "every start in the stated ranges has exactly one run; … and the mixed starts are undecided". |
| 148 | closed | C-063 item 6: "share above 2/5 (and at most one) and sending above 1/2 (and at most three) … share at least zero and below 2/5 and sending at least zero and below 1/2 … A run started with sending above three is not covered." |
| 149 | closed | Panel brief Q8: "(proved for one patch and one place in a worked example, C-049; that runs exist and are unique is now proved, C-063; the full reach of each state is not)". |
| 150 | closed | C-049: "Not proved in this record: that runs exist (every theorem is about a given run; existence and uniqueness are now in C-063, see the line added below)". |
| 151 | closed | A note. The Peano remark was added to C-063's limits. |

**157. Note. Two small points.**

- Q8's "that runs exist and are unique is now proved, C-063" omits the ranges (share in [0, 1], sending in [0, 3]). Q8 is a defence text, so adding "from every start with share in [0, 1] and sending in [0, 3]" would be safer.
- C-063's new parenthesis says Peano's theorem "is not in the library used". I did not check that claim. "Not used here" would say only what is known.

No correction introduced anything unproved. The review-status lines ("four notes applied, not rechecked"; C-063's "not rechecked") were accurate when written.

### sha256 at 5c1fc6ce

```
9118a5eac547668c7b0973d6112a4c89b72cfd30c6add8c74516862234f1f96a  theory/conjectures/C-063-solutions-exist-and-are-determined-by-their-starts.md
adebff406a08e3a209cd521b9d59611131c850c036e700ebd2f79b1305a03bf4  theory/conjectures/C-049-memory-from-the-loop.md
338b08db011d3855f083a76df0010a247338d56f3789f5b4e5c408d127cb98ef  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
82fbd582d946a81302ac9bfd1ca31b17e36fef43ab78b2e1dc584d005a3285f0  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
731ab2ee155f9948264eecfda32b3da9166fb0bb9692aff01d738466eabe35ee  STATUS.md
```

RECHECK of 5c1fc6ce: pass (findings 147 to 151 closed; note 157)

## Review of 69bc1c2c (tracker #179)

Agent-written 2026-11-12 by starscream. Scope: C-065 (`theory/conjectures/C-065-the-memory-examples-divide.md`), `Obelisk/MemoryDivide.lean`, `check/MemoryDivideAxioms.lean`, `records/runs/20261112-memory-divide/` (brief, RESULTS, numerics), and the carried lines in C-049, C-056, C-060, C-063, FORMAL-STATEMENT (K5e, K5h), PANEL-BRIEF (C-063 row, C-065 row, Q8), STATUS and the index. Checks ran on 69bc1c2c and on a clean `git archive bd4eec6a`. Between those two commits only `research_contract.current-edition.json` changed.

### Verdict: pass with changes (findings 158 to 161)

The Lean is sound, and items 1 to 6 match their theorems. The one real gap is in the prose. The picture's last sentence ("the divide is a line … one point thick") is carried into the panel brief row and STATUS without "for the worked example". It also calls the divide "a line", which nothing proves for any constants.

### (1) Build and axioms

- `lake build Obelisk.MemoryDivide` succeeds.
- `lake env lean check/MemoryDivideAxioms.lean` exits 0. All 40 declarations report exactly {propext, Classical.choice, Quot.sound}.
- An environment scan of the module finds 40 declarations, and the report lists all 40.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- The `check_proofs.py` and `reproduce.sh` changes only add the module; nothing existing was weakened.
- On the clean archive:
  - `check_proofs.py` passes.
  - `--statements` gives 89 differences, one more than at cf55727f; the extra one is `added C-065`.
  - `--citations` passes.
- `numerics/before_brief.log` and `numerics/rate_dependence.log` rerun with `python3 -I` and match.
  - At τ = 0.01 the fate is "lit iff sending > 1/2", with no mismatches.
  - At τ = 100 there is one mismatch, at (0.37, 2.5). It turns silent at τ ≥ 300.
  - As τ rises on the grid, the starts in one mixed quarter turn from silent to lit and those in the other turn from lit to silent, monotonically.

### (2) Item by item

- **EndsAt** is `∃ z, IsFlow W c z ∧ z 0 = z0 ∧ Tendsto z atTop (𝓝 p)`. This reads "some solution from z0 tends to p". For starts in the box, C-063's uniqueness makes "some" and "the" the same, and the record says so in its definition line. Fair.
- **Item 1.**
  - `flow_converges` assumes `System Unit Unit`, `Hyp G`, `FlowLip`, a positive rate, a continuous answer, a flow and a start in the box. It concludes that the flow has a limit, and that the limit is at rest.
  - `fam_fate` lists the three alternatives for the family: κ, λ > 0, γ ≥ 1, above the fold.
  - The prose ("C-052's standing assumptions and C-060's slope bounds, with a positive rate and a continuous answer") is exact.
- **Items 2 and 3.**
  - `lit_upper` and `silent_lower` concern ordered starts in the box. Exact.
  - `lit_open` and `silent_open` give an ε > 0 in the sup distance, relative to the box. "A neighbourhood in the box" is right.
- **Item 4.**
  - `path_meets_mid` needs only `ContinuousOn p (Icc 0 1)`, the path in the box, and ends that end silent and lit. It returns s in the open interval (0, 1). "Strictly between" is right.
  - `path_pieces` needs `MonotoneOn` and the box, and no continuity. "Never decreases" is right.
- **Item 5.**
  - `c049_mid_not_twice` assumes τ > 0, two flows from starts in the box with u0 ≤ v0 and u0 ≠ v0, both tending to the middle state. It concludes False.
  - `flow_ne_of_ne` keeps the two runs apart.
  - `c049_weighted_gap_rate` gives the local inequality near the middle state: sendings in [0.49, 0.51], stores in [0.39, 0.41]. It is what rules out two ordered runs both arriving.
  - `c049_path_exactly_once` adds `MonotoneOn` and `InjOn` (the record's "never repeats a start") to continuity. It returns a unique s, with every start before it silent and every start after it lit. The prose is exact.
  - Correction 3's "because two solutions from different starts never meet" names only one of the two ingredients; the local rate is the other. This is minor and not a finding.
- **Item 6.** The `c049_run_*` versions take τ > 0, share in [0, 1] and sending in [0, 3], and go through `c049_run_tendsto_iff`. They match the item. The limits' "the path statements … follow through `c049_run_tendsto_iff` but are not written separately" is accurate: no `c049_run_path_*` declaration exists.

### (3) Vacuity

Take the straight segment from silence (0, 0) to the top corner of the box (store γ, sending G) for C-049's constants.

- It starts at rest at silence, so it ends silent.
- It ends in the upper-right quarter, so it ends lit (C-060/C-063).
- It lies in the box. It is continuous, monotone in both coordinates and injective.

So the hypotheses of `path_meets_mid` and `c049_path_exactly_once` are jointly satisfiable, and item 5 is not vacuous. The middle state itself, a run at rest, shows that "ends at the middle state" is non-empty.

### (4) Picture, plain words, tests, corrections, limits, known law

- **The picture.**
  - Proved for the family: the upper and lower sets, and that every unbroken path meets a start that ends at the middle state. The middle state lies on the divide trivially.
  - "Falls from left to right" means no two ordered starts both end at the middle state. It is proved only for C-049's constants (`c049_mid_not_twice`).
  - "One point thick" holds in the same sense and only for those constants.
  - "A line", meaning a connected curve, or the graph of a decreasing function, is not proved for any constants. An antichain separating an upper set from a lower set need not be a curve without more argument: say, that every vertical or horizontal line through the box meets the divide.
  - See 158.
- **Plain words.**
  - "Nothing wanders" is accurate for the family under item 1's assumptions.
  - "Form the divide between the two lasting outcomes; every unbroken way … crosses it" is accurate.
  - "Moving up and to the right crosses it exactly once" is accurate for the worked example.
- **Tests.**
  - The first bullet is accurate.
  - The second bullet cites "Items 2 and 4", but the test it describes is item 2 alone. See 160.
  - The third bullet's "started on that line" depends on "the line" of the picture. See 158.
- **Corrections 1 to 3** match the brief. The brief's item 4 asked for a non-decreasing path, and its item 5 asked for strictly increasing paths. What is proved is stronger in both cases.
- **The limits** match the logs, including the rate dependence ("a slow place makes the sending decide, a fast place makes the store decide").
- **Known law (Hirsch, separatrix).** It is named as the standard picture for planar cooperative systems, and no source was opened. Fair.

### (5) Findings (numbering continues from 157)

**158. Should fix. "The divide is a line … one point thick" is proved neither as a line nor beyond the worked example.**

C-065 line 18 (the picture): "So the divide is a line through the middle state that falls from left to right, and it is one point thick."

- The thinness and the falling (no two ordered starts end at the middle state) are proved only for C-049's constants.
- That the divide is a connected line is not proved for any constants.
- The sentence follows "For the worked example more is proved", so a reader may take its scope from there. Its "So" still asserts the line.
- The same applies to line 37, "a run that ends at the middle state started on that line".

*Correction:*
- Line 18: "So, for the worked example, no two starts one above and to the right of the other both end at the middle state: the divide falls from left to right and is one point thick along any increasing path. That it is a single unbroken line is not proved."
- Line 37: drop "started on that line", or replace it with "lies on no increasing path that also meets another such start".

**159. Should fix. The panel brief's C-065 row and STATUS carry the overstatement, without the scope.**

- PANEL-BRIEF line 63: "and for the worked example an increasing path passes exactly one: the divide is a line one point thick." The colon makes "a line one point thick" read as a general consequence.
- STATUS line 22 has the same words: "so the divide is a line one point thick". "A line" is unproved in both places (158).
- K5h in FORMAL-STATEMENT is right as written: "The one-point thickness is for the worked example's constants only".

*Correction (both places):* "for the worked example an increasing path passes exactly one, so there the divide is one point thick (that it is a single unbroken line is not proved)."

"Nothing cycles" in the panel row is fine. The row opens with "For one place and one hardening patch …, in continuous time", and item 1 holds for every start in the box at a positive rate. The row's limits column already says "One place and one patch only".

**160. Note. The second test bullet cites item 4 for a test that is item 2's.**

C-065 line 36: "Items 2 and 4 give a test that needs no knowledge of the divide: if one start ends lit, every start with more of both must too." That is `lit_upper`, item 2.

*Correction:* "Item 2 gives …"

**161. Note. The other carried lines are accurate.**

- **C-049's added sentence:** the mixed quarters end at one of three states, and an increasing path crosses the divide exactly once (worked example). Accurate. "Which side … is not proved" is kept.
- **The C-056, C-060 and C-063 parentheses:** "separate the two fates on every path" and "for the worked example … exactly once". Accurate.
- **K5e's changed standing** ("For the mixed starts see K5h") and **K5h**: accurate. K5h is the model wording.
- **The PANEL-BRIEF C-063 row** ("for the mixed starts see C-065"): accurate.
- **The Q8 sentence:** "every start ends at silence, the middle state or the lit state, with the starts that end at the middle state forming the divide … (C-065, not yet reviewed)". Accurate. It does not repeat "line".
- **The index row:** accurate.

### sha256 at 69bc1c2c (unchanged at bd4eec6a)

```
f1eb99af2bf03e829f1fe8c4cae167531ff720ead02cb3125dffc1bacefa0ad6  .github/scripts/check_proofs.py
7325b9b675f946e07a7f619bdcc3d08d6f7ff00b4ce0661d064522cb314c3dd1  STATUS.md
866f101007e745799bde26c27b50d6b63f2d05c8a1325b9e2c7d2e0960c017bb  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
157bf4296e1dd41f9d3c8f818ea0657bd5e8cbaef1573be1da46106b3be32447  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
d2c6c8134df152c0d64beaefbb727c7dfc1d6603d0c8fc90381e02f0bc992b18  records/runs/20261112-memory-divide/RESULTS.md
289c6fe5ae7bd3191934a4ea74edb926b85036948d30790b61de749ecbab3a72  records/runs/20261112-memory-divide/axioms.log
1f8d14d25e376880a98c45e226c07f5110e3a7c12613c9c3b2356d432cc4541a  records/runs/20261112-memory-divide/build.log
77916bacab959c458e2f1ad6fcdc02c22ae93b3af15a54a39792992f5dc31bcf  records/runs/20261112-memory-divide/numerics/rate_dependence.log
d28f48496b17c7d4c247baabd2b9e7de466265a9e28a121858e5aec6ef0fa20b  records/runs/20261112-memory-divide/numerics/rate_dependence.py
8e56d58500cc4fa3b51bcb07de0892edffaf584b639f0fcce318d292ba0f1f2b  theory/conjectures/C-049-memory-from-the-loop.md
b89b425945f45cff55e2c8dcc65671ddd6791a002ba94cb4f59312cf2180da92  theory/conjectures/C-056-runs-of-the-whole-system.md
980a75808376d18e53557cd3083a3d57b27cd5ba047b6ef996c5d14493e83018  theory/conjectures/C-060-the-whole-system-in-continuous-time.md
5d5c9edb5abb5b90cb5dd46bee90cfba43a3b512e8893a1322572db9742a66c6  theory/conjectures/C-063-solutions-exist-and-are-determined-by-their-starts.md
617dce8465f9ec4f542dbd20b8c8e9f12aa18f5c40cd0c5a10c3422021454da3  theory/conjectures/C-065-the-memory-examples-divide.md
83f706b80dc044b296a8832f8140cb3f0e77a087c2dd9c7e18efde255d7b4cf7  theory/conjectures/README.md
1cbd9255d659367fad5130a3d983f6742d3f2157ea9b8fae3b5f992179cd6254  theory/formalization/LEAN.md
512200b8e6126234e9b56a527bcb841a99e29f363de54aef513bf96984d32465  theory/proofs/CLAIM-MAP.md
1abf080d10e465a33e94f5119a684b3333be78d2ad8688ef2563c9c3e79f6e31  theory/proofs/claim-map.json
132b69c0d05a6baa440bbff0020d416b59629bf1ce8d44766065a7cbef741a4b  theory/proofs/lean/Obelisk/MemoryDivide.lean
18c0fd9eb950d95ebffe85a50230cfd84749c8d365652fe55db8d8a5abcffae3  theory/proofs/lean/check/MemoryDivideAxioms.lean
0f52db25f0401e27e3733e9e0339e90c2eef63951d987dd03f3ad9cf27525435  theory/proofs/reproduce.sh
```

REVIEW of 69bc1c2c: pass with changes (findings 158 to 161)

## Recheck of 7d62e095 (tracker #177, #178)

Agent-written 2026-11-12 by starscream. Scope: `git show 7d62e095 -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 152 to 156 and note 157 closed)

| # | Status | The line that shows it |
|---|---|---|
| 152 | closed | C-064 item 2: "ε small enough in an explicit sense (which includes that gain times λ₂ is below one, that is, ε below λ/λ₂ − 1)". |
| 153 | closed | C-064's first test bullet: "… contradicts the encoding, for a response whose bend near zero is bounded on both sides and a gain within item 2's closeness conditions." |
| 154 | closed | STATUS's C-064 bullet: "It does, for an answer whose bend near zero is bounded on both sides, and the mismatch shrinks …". |
| 155 | closed | "nearly as much as that pattern does, the difference shrinking as the threshold is approached" now appears in C-064's plain words, the panel brief's C-064 row and STATUS. |
| 156 | closed | A note; nothing to apply. |
| 157 | closed | Q8: "that runs exist and are unique, from every start with share between zero and one and sending between zero and three, is now proved, C-063". C-063's limits: "(… Peano's theorem would be the route; it is not used here)". |

No correction introduced anything unproved. The status changes are accurate:
- J5e drops "not yet reviewed".
- The C-064 panel row drops "Not yet independently reviewed".
- STATUS's C-063 line now says "confirmed closed on recheck", which matches the recheck of 5c1fc6ce.
- C-064's header says "the corrections are in this version and have not been rechecked", which was accurate at 7d62e095. It is now rechecked here.

### sha256 at 7d62e095

```
671435ae7cf567d17fb95496597e076ad3b7e8ce24c395173de4575bec16a2fe  STATUS.md
0af6f8cd8edbc95b47ed584d1309d3339ab447d003270d440b95fdd5270780df  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
d0d78dcd246e8bc8a406bdde00aa787b8e292c67388e0ae410b0faf844d833b0  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
ee926c0ed9a7e51adcd3298e3f0dd15e473766f3b95ac6602bd4ed283f84bfd1  theory/conjectures/C-063-solutions-exist-and-are-determined-by-their-starts.md
d8e1aba302d6eaba2fb02852b1b452aa817c686ae65b9b0fd731892225e590cd  theory/conjectures/C-064-the-lit-states-shape-near-the-switch.md
```

RECHECK of 7d62e095: pass (findings 152 to 156 and note 157 closed)

## Review of ab4467fa (tracker #180)

Agent-written 2026-11-12 by starscream. Scope:
- `theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md`, against `Obelisk/ConeFlow.lean` and `check/ConeFlowAxioms.lean`;
- `records/runs/20261112-cone-flow/` (brief, RESULTS, numerics);
- the carried lines in C-058, C-061, FORMAL-STATEMENT (K5d, K5i), PANEL-BRIEF (C-066 row), STATUS and the index.

Checks ran on ab4467fa and on a clean `git archive 4ac1851c`. Between those two commits only `research_contract.current-edition.json` changed.

### Verdict: pass with changes (findings 162 to 165)

The Lean is sound, and items 1 and 3 to 7 match their theorems. Two gaps are in the prose:
- Item 2's fate sentence leaves out the conditions it needs (162).
- The STATUS bullet, the panel row and C-058's limit state item 3 without its equal-rate condition (163).

### (1) Build and axioms

- `lake build Obelisk.ConeFlow` succeeds; only deprecation warnings appear, in `Cells.lean`.
- `lake env lean check/ConeFlowAxioms.lean` exits 0. It reports 64 entries:
  - 48 with {propext, Classical.choice, Quot.sound};
  - 2 with {propext, Quot.sound};
  - 14 with {propext}.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 46 named declarations, and the report covers every one of them.
  - The other 18 report entries are lemmas Lean generates itself: `lit_dens_conds._simp_1_*`, `retState_level._simp_1_*`, `uneven_level_flow_silent._proof_1_*` and `unlift._proof_*`.
  - So "64 declarations by environment scan" (C-066 line 46) counts those generated lemmas. See 165.
- The `check_proofs.py` and `reproduce.sh` changes only add the module.
- On the clean archive:
  - `check_proofs.py` passes.
  - `--statements` gives 90 differences, one more than at bd4eec6a; the extra one is `added C-066`.
  - `--citations` passes.
- `numerics/before_brief.py` reruns with `python3 -I` in 20 s and matches its log byte for byte. The limit's sentence is exact: 3 and 6 cells, three rates, eight mixed starts each, and every one ends at the upper level state.

### (2) Item by item

1. **Item 1.**
   - `coneFlowLip` and `axisFlowLip` hold for κ, λ > 0, γ ≥ 0, any split, rates ≥ 0, and (round the axis) any count ω and any band weight χ.
   - `cone_flow_existsUnique` assumes sc > 0, 0 ≤ p ≤ 1, κ, λ, γ > 0 and rates ≥ 0.
   - `axis_flow_existsUnique` assumes the same, plus ω > 0 and χ ≥ 0. That covers the density and total counts and `keep` and `cutχ δ`; `cutχ_nonneg` gives the last.
   - "At any split" and "either way of counting … with or without the cut-off" are exact.
   - The positive gain and positive scale are needed but are not in the item. The assumptions line ("the memory family's … answer law") implies them only implicitly. See 165.
2. **Item 2.**
   - `isFlow_lift` and `field_lift`: even split, one rate c0 at every place, family `famSystem (kEff …) λ (γ/2)` with kEff = sc·n·κ. `lift` doubles the sending and copies the store. "Twice the sending", "the family's store", "the effective uptake constant", "half the gain" and "the same rate" are exact.
   - `level_flow_eq` needs c0 ≥ 0, a family start in the family's box (sending ≤ γ/2), n ≥ 1 and γ > 0.
   - `endsAt_lift_iff` is exact.
   - `cone_level_fate`, the two openness theorems and `cone_level_path_meets_mid` all need **γ ≥ 2, above the fold 4λ/κ' < (γ/2 − 1)², and c0 > 0**. Item 2's header gives only "Flat slice, even split, the same rate at every place", and its "So every level start ends at silence, the middle level state or the upper level state" follows from that header. See 162.
   - "Open among level starts": an ε-ball in the family's coordinates (half the sending, and the store), intersected with the family's box. This is openness in the set of level starts in the box. Exact.
3. **Item 3.**
   - `cone_above_lit`: γ ≥ 2, above the fold, one rate c0 > 0, Z0 in the cone's box, w0 in the family's box, lift w0 ≤ Z0 in every coordinate, and the family start ending at its upper state. By `endsAt_lift_iff` that is "a level start that ends lit". Exact.
   - `cone_below_silent` needs only γ > 0, not the fold, so it is more general than the item's header. Harmless.
   - `cone_upper_quarter_flow` and `cone_lower_quarter_flow` take the strict inequality in every coordinate (`∀ i`), places and stores alike. "Strictly above the middle level state at every place and patch" is exact.
4. **Item 4.** `cone_below_fold_endsAt` assumes γ ≤ 2, or (γ ≥ 2 and (γ/2 − 1)² < 4λ/κ'), with any positive rates (`∀ x, 0 < c x`) and an even split. "Gain at most two, or above two and below the fold … at any positive rates, equal or not" is exact. The docstring says this is C-058's condition, and the plain words and carried lines use "below the fold" in the same sense.
5. **Item 5.** `cone_top_endsAt` and `cone_limit_between` (limit points along any sequence of times tending to infinity): even split, above the fold, any positive rates. Exact.
6. **Item 6.**
   - `axis_no_lit_dens_endsAt`, `axis_no_lit_total_endsAt` and `axis_no_lit_cut_endsAt` carry exactly the hypotheses of C-061's `no_lit_dens`, `no_lit_total` and `no_lit_cut`. That includes ω·area ≤ 1 for the first and third, and `cutχ δ` with δ > 0 for the third. They add positive rates and a start in the box. They go through `axis_endsAt_silent_of_only`, which holds for any count and band weight once silence is the only resting sending.
   - `axis_lit_dens_top`: the density count, every band kept, 0 ≤ p < 1, C-061 item 3's condition and positive rates. It concludes that the run from the top is non-increasing, tends to the loudest resting state, that this state is not silence, and that it lies at or above `restState (colPat x)`. "Falls to a resting state that is not silence" is exact.
   - `axis_lit_dens_floor`: the same condition, rates ≥ 0, a start in the box with `restState (colPat x) ≤ u 0`. It concludes `restState (colPat x) ≤ u t` for every t ≥ 0, and that the run does not tend to silence. `restState` puts every store at rest for what that sending brings, so "with its stores at their resting level for that pattern stays at or above it for ever" is exact.
   - "Item 4 for the density count" is narrower than the Lean, which holds for any count with ω·area ≤ 1. Harmless.
7. **Item 7.**
   - `cone_flow_from_top`: any p in [0, 1], positive rates, antitone, tends to the loudest resting state. Exact.
   - `cone_flow_from_silence`: positive rates. Exact.
   - `uneven_level_flow_silent`: n ≥ 2, **0 < p < 1** with p ≠ 1/2, one rate c0 > 0, a start in the box, level at every t ≥ 0. Its conclusion is that every place sends 0. The item's "Uneven split" would also cover p = 0 and p = 1, which the theorem excludes. See 165.

### (3) Vacuity, exclusivity

- **Item 3 is not empty.**
  - Take C-058's numerical constants: scale 1/n, κ = 1, λ = 1/4, γ = 6. Then κ' = 1, 4λ/κ' = 1 < (3 − 1)² = 4, and γ ≥ 2.
  - The top of the cone's box sends γ = 6 from every place. The middle level state sends 2·e_mid ≈ 0.268.
  - The top's stores sit at rest for full arrivals. The middle state's stores sit at rest for smaller, positive arrivals, and the resting store κ'I/(κ'I + λ) increases strictly in I.
  - So the top is strictly above the middle level state in every coordinate, and it is in the box. `cone_top_endsAt` agrees with `cone_upper_quarter_flow` on it.
  - Silence is strictly below the middle level state everywhere, so the lower case is not empty either.
  - I argued this from the definitions and did not prove it in Lean.
- **Items 3 and 4 are mutually exclusive.**
  - Item 3 needs γ ≥ 2 and (γ/2 − 1)² > 4λ/κ' > 0, which forces γ > 2.
  - Item 4's first case, γ ≤ 2, therefore never meets item 3. Its second case has the reverse strict inequality.
- **Together they cover everything except the fold itself**, that is, γ ≥ 2 with (γ/2 − 1)² = 4λ/κ'. The record's "Nothing at the fold itself" names exactly that gap.

### (4) Picture, plain words, tests, corrections, limits, known law

- **The picture** is the proof's squeeze, stated for "above the fold". It does not name the equal rates that the squeeze through the level run needs. The plain words (line 30) do not either. See 163.
- **The tests.**
  - The first bullet: "the same at every height" is correct, since the upper level state is level.
  - The second bullet: correct.
  - The third bullet: "exactly a run of the two-number memory example, with the constants of C-058" is correct, as long as it is read with item 2's twice-the-sending correspondence.
- **Correction 2** rests on `axis_colPat_empty_falls`, which I read in full.
  - The start is `pack (colPat x) 0`: x at every place whose second coordinate is band 0 (the corner included), and every store empty.
  - With empty stores nothing is sent back, so the corner's rate at time 0 is −c·x < 0, and by the derivative its sending is below x shortly after.
  - It needs x > 0 and a positive rate at the corner. It holds for any count, band weight and split, and it does not need the box.
  - It refutes the brief's floor "in its sendings" for every start of that form. The x of C-061 item 3 is positive under that item's condition, and the start lies in the box. The correction is right.
- **Corrections 1 and 3** are right. Correction 3 matches `cone_below_fold_endsAt`'s `∀ x, 0 < c x`.
- **The limits** are accurate, and I checked them against the log. "Not even that they converge" for mixed starts is right: `cone_limit_between` bounds only limit points.
- **Known law** (comparison for cooperative systems, no source opened) is fair.

### (5) Findings (numbering continues from 161)

**162. Should fix. Item 2's fate sentence leaves out its conditions.**

C-066 line 23: "Flat slice, even split, the same rate at every place: … So every level start ends at silence, the middle level state or the upper level state; each of the two lasting fates is open among level starts; and every continuous path …".
- `cone_level_fate`, `cone_level_lit_open`, `cone_level_silent_open` and `cone_level_path_meets_mid` all need gain at least two, above the fold, and a positive rate.
- Below the fold there is no middle level state.
- The correspondence part (`level_flow_eq`) needs only a rate ≥ 0.

*Correction:* "So, above the fold (gain at least two) and at a positive rate, every level start ends at …".

**163. Should fix. Item 3 is carried without its equal-rate condition.**

Item 3 needs the same positive rate at every place. C-066's own limits say so ("Item 3 needs the same rate at every place; with unequal rates it is not proved"), and so does K5i ("(equal place rates)"). These lines state it without the condition:
- STATUS line 23: "In a flat slice with an even split, a cone started everywhere above the middle level ends lit and level, one started everywhere below ends silent".
- PANEL-BRIEF line 64: "a cone started everywhere above the middle level ends lit and level; one started everywhere below ends silent".
- C-058 line 47 (the added sentence): "a start everywhere above the middle level state ends at the upper level state, one everywhere below ends silent".
- C-066's plain words (line 30) and the picture (line 18).

The neighbouring "below the fold nothing stays lit from any start" holds at any positive rates, so a reader will take the missing condition as "any rates" for the first part too.

*Correction (each place):* "with the same rate at every place, a cone started everywhere above the middle level (in every place and every store) ends lit and level, and one started everywhere below ends silent".

**164. Note. The panel row's "runs exactly as the two-number memory example does".**

PANEL-BRIEF line 64: "a level start runs exactly as the two-number memory example does". It does so with twice the sending, half the gain and the effective uptake constant (item 2), and under an even split and one rate everywhere.

*Correction:* "a level start, at one rate everywhere, runs as the two-number memory example does, with C-058's constants".

**165. Note. Small points in C-066.**

- **Line 46, "64 declarations by environment scan":** the scan finds 46 named declarations. The report also lists 18 lemmas Lean generates itself. Say "46 declarations (64 report entries, including 18 generated lemmas)".
- **Line 22, item 1:** it needs a positive gain (and a positive scale). Add "(positive gain)".
- **Line 28, item 7's "uneven split":** the last sentence needs 0 < p < 1 with p ≠ 1/2. All of item 7 holds for 0 ≤ p ≤ 1 except that sentence.

**The other carried lines are accurate:**
- C-058 line 51: "The continuous-time form of item 6 is C-066 item 2".
- C-061's changed limit: items 4, 5 and 6 give silence, and item 3 gives a run from the top that falls to a resting state that is not silence.
- K5d's added pointer, and K5i: K5i has the equal rates.
- The index row.
- "Round the axis, below C-061's thresholds, every start ends silent" (STATUS, panel row). It is true for starts in the box at positive rates under each of C-061's no-lit conditions, and in general whenever silence is the only resting state (`axis_endsAt_silent_of_only`).
- "Below the fold nothing stays lit from any start" (STATUS, panel row). It sits inside "In a flat slice with an even split", which is item 4's scope, and holds at any positive rates.

### sha256 at ab4467fa (unchanged at 4ac1851c)

```
13efc95c1f85a67a1bacf0caa286e22e6e1936185ae04227896a94c0068468a4  .github/scripts/check_proofs.py
dc79dd50544f134a3b216978308d4444f108df001cd2029c82f5fd7ad45a885b  STATUS.md
b0f2b1d5fd80ec3659142271cd3a1a1a3f6b36236ad2b2977c4ee67619b65ad7  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
99d152249b460a64897efa6ca3b31d3984be8ddedc3810330cac5fd2b061d66a  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
8c4e82dacd2c459aa494f36b599baff842cbe362b49ca2201258677c1209e8d6  records/runs/20261112-cone-flow/RESULTS.md
edd06e226d7b5b19a010203be6463a72d3d4a910ceec192babead2c18e9c7555  records/runs/20261112-cone-flow/axioms.log
0b9712df05c9386862cb17061bf882e2920a04714e9de2c5a8420cb32c407fc7  records/runs/20261112-cone-flow/build.log
b73f4c9d2e1e9e30562703be0702439b8ed7570b909da1d20d579bd1866a3e41  theory/conjectures/C-058-the-cone-with-its-stores.md
6482ece5291f8483970744ba5066abe4f65c4a91ce6c83ce9d3a3c0f867f936f  theory/conjectures/C-061-stores-round-the-axis.md
19cf310adf14a238ff6d60b3160246d42192530479bd3d20825e4ff58af94a73  theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md
eb52e619bb661a182894c6bd539dd0f49b6a095e2db92e1128fbfb590e1fbd37  theory/conjectures/README.md
ed0f9dea1bf0ed4fb2008206a92656c478881218a9238fc63206fedb8f34f115  theory/formalization/LEAN.md
dbb7924cd14200f52a6595969d29b9edfe2cd8231ebdebb77fb7c7249d0201c9  theory/proofs/CLAIM-MAP.md
fa9be61fb9e6a90615789882cf184eef4bb2b31877fd653a6cc50351640eb489  theory/proofs/claim-map.json
ed49607ee0fe7d87b2229f059cf0711dafa8cc3e0479476f309673d64351b351  theory/proofs/lean/Obelisk/ConeFlow.lean
8d186508f7b2004db762fe006ee34ef1aeb05b4a39cbb0ac2140f37a66831902  theory/proofs/lean/check/ConeFlowAxioms.lean
0cd77d20adfc752b15a02bfe681b2830db3c20d04749a602649cd1ba054c3fc2  theory/proofs/reproduce.sh
4e331c8832e9bd28c6f283b3f70c60a837bc09168c775224a9836f1b4baeaaf6  records/runs/20261112-cone-flow/brief.md
20a10277c864fbcfc608dd5d534d129cbc1f3491031ed1b3a22751d920da1cc1  records/runs/20261112-cone-flow/numerics/before_brief.py
09b3dd1e0539bd3aa6873262aa31c80cae3248a3d860d75b2352d021171010cc  records/runs/20261112-cone-flow/numerics/before_brief.log
```

REVIEW of ab4467fa: pass with changes (findings 162 to 165)

## Recheck of f1259bdc (tracker #179)

Agent-written 2026-11-12 by starscream. Scope: `git show f1259bdc -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 158 to 161 closed)

| # | Status | The line that shows it |
|---|---|---|
| 158 | closed | C-065 line 18: "So, for the worked example, the starts that end at the middle state form a divide that is one point thick along every such path, and no one of them lies above and to the right of another. That they form a single unbroken line is not proved for any constants." Line 37: "a run that ends at the middle state started at one of those starts". |
| 159 | closed | PANEL-BRIEF line 63: "there the divide is one point thick along every increasing path", with the limits column "nor that it is a single unbroken line; … the one-point thickness is for the worked example's constants". STATUS line 22: "so there the divide is one point thick along every increasing path. Not proved: where the divide runs, or that it is a single unbroken line." |
| 160 | closed | C-065 line 36: "Item 2 gives a test that needs no knowledge of the divide". |
| 161 | closed | A note; nothing to apply. |

**The new sentence "no one of them lies above and to the right of another" is proved.** It is `c049_mid_not_twice`: no two different starts in the box with u0 ≤ v0 in both coordinates both end at the middle state, at every positive rate. It is scoped to the worked example by "for the worked example" in the same sentence.

Line 37 is now true but says little: every run that ends at the middle state started at a start that ends there. This is harmless.

No correction introduced anything unproved. The status changes are accurate:
- K5h and the panel row drop "not yet reviewed".
- STATUS's C-064 line says "confirmed closed on recheck".
- C-064's header names the recheck at `7d62e095`.
- C-065's header and STATUS say the corrections are "not rechecked". That was accurate at f1259bdc, and they are rechecked here.
- STATUS's "three notes applied" counts 158 to 160, two of which were should-fix findings rather than notes. That is a wording point only.

### sha256 at f1259bdc

```
66caa30913830101e1298b9fce1ba9efa9dd8658683ee7cab8b76a22dc5ae099  STATUS.md
cc0d025600f10b7e9208f77d5ccd2f74cc32e54bac4a6aac35d804df88deb240  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
83b59f1464e764e003180f8a9df93ef69787243f480ef93409a306778614f87b  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
c35274e5abdfeffba526e63c1c7b53fe857f7c78c15d9b1b9e41935402b8acd4  theory/conjectures/C-064-the-lit-states-shape-near-the-switch.md
3615d5ac082d4b286a966e35dcd5dc4f5dc626b15699aafddeff8937cf5ac83f  theory/conjectures/C-065-the-memory-examples-divide.md
```

RECHECK of f1259bdc: pass (findings 158 to 161 closed)

## Recheck of dbad4780 (tracker #180)

Agent-written 2026-11-12 by starscream. Scope: `git show dbad4780 -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed, so there was no rebuild.

### Verdict: pass (findings 162 to 165 closed; one note, 166)

| # | Status | The line that shows it |
|---|---|---|
| 162 | closed | C-066 line 23 (item 2): "So, for a gain of at least two and above the fold, and a positive rate, every level start ends at silence, the middle level state or the upper level state; …". These are exactly the hypotheses of `cone_level_fate`, `cone_level_lit_open`, `cone_level_silent_open` and `cone_level_path_meets_mid`. |
| 163 | closed | **C-066 line 18 (picture):** "above the fold, every place moving at the same rate". **C-066 line 30 (plain words):** "where every place moves at the same rate, a cone started everywhere above … ends lit and level and one started everywhere below ends silent; and below the fold nothing stays lit from any start, whatever the rates". **C-058 line 47:** "with the same positive rate at every place, a start everywhere above … and below the fold every start ends silent, at any positive rates". **PANEL-BRIEF line 64:** "where every place moves at the same rate, … ; below the fold nothing stays lit from any start, whatever the rates". **STATUS line 23:** the same words as the panel row. |
| 164 | closed | PANEL-BRIEF line 64: "a level start runs as the two-number memory example does, with twice the sending, half the gain and C-058's effective uptake". "Exactly" is gone. |
| 165 | closed | **The declaration count, C-066 line 46:** "64 declarations by environment scan (46 named, 18 generated by Lean)". **Positive gain, line 22 (item 1):** "for a positive gain". **The split, line 28 (item 7):** "with a split strictly between none and all and not even", which is `uneven_level_flow_silent`'s 0 < p < 1 and p ≠ 1/2. |

**"Below the fold … whatever the rates" is still right, read as any positive rates.** `cone_below_fold_endsAt` takes `∀ x, 0 < c x`, and C-058's line says "at any positive rates" exactly. "Whatever the rates" (C-066 line 30, panel row, STATUS) also covers a zero rate. At a zero rate a place never moves, so a lit start stays lit there. See 166.

"Where every place moves at the same rate" reads as a positive common rate, which `cone_above_lit` needs (c0 > 0). Fine.

No correction introduced anything unproved apart from the edge case in 166.

**The review-status lines are accurate:**
- **C-065 header:** "the corrections were rechecked and found closed at `f1259bdc`". Matches my recheck.
- **STATUS, C-065:** "three notes applied and confirmed closed on recheck". Matches.
- **C-066 header:** "Independently reviewed at `ab4467fa` (pass with changes, findings 162 to 165 …); the corrections are in this version and have not been rechecked". Accurate at dbad4780.
- **STATUS, C-066:** "four notes applied, not rechecked". Accurate at dbad4780.
- **K5i and the panel row:** both drop "not yet reviewed". Accurate.
- **Panel brief header:** "The C-066 row was added last, reviewed at `ab4467fa`; the condition 'where every place moves at the same rate' was missing from one result and is added, not rechecked". Accurate as far as it goes. It does not mention the 164 rewording of the same row, which is a wording point only.

**166. Note. "Whatever the rates" should say "whatever the positive rates".**

This appears in C-066 line 30, PANEL-BRIEF line 64 and STATUS line 23. The theorem needs every rate positive. With a zero rate at a lit place, that place never moves.

*Correction:* "whatever the rates, so long as every place moves". C-058's "at any positive rates" is already exact.

### sha256 at dbad4780

```
08796033bb5f6289bb766216eb74b986f89f7906f2a026f57eef53f4ee22b05f  STATUS.md
52c963d89e4dda776787b20ced72339257acfe8364a19e3051c7ffe51ec6cf33  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
09f79c798df18d8773c140b12181bd94df7d6c95138707e24b48fe49c8a8758f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
7c9150fcc82b4e5dcb64f4a302fca220d05d417643b81ebcfda9b6b464306a33  theory/conjectures/C-058-the-cone-with-its-stores.md
87e9fd94e75d60e9a5401a267f63e95d068056c0dafd0333c9e7f3c68f92d137  theory/conjectures/C-065-the-memory-examples-divide.md
cc336f03f355c32b2f95418549609e8b6d68594d9b31e05f08bb491c4474161e  theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md
```

RECHECK of dbad4780: pass (findings 162 to 165 closed; note 166)

## Review of 9e7f26f0 (tracker #181)

Agent-written 2026-11-12 by starscream.

**Scope.**
- `theory/conjectures/C-067-the-switch-for-any-medium.md`, against `Obelisk/AnyMedium.lean` and `check/AnyMediumAxioms.lean`.
- `records/runs/20261112-any-medium/`: brief, RESULTS and numerics.
- The carried lines in C-057, C-062, FORMAL-STATEMENT (J5f), PANEL-BRIEF (the C-067 row and Q6), STATUS and the index.
- Checks ran on 9e7f26f0 and on a clean `git archive 64b66e8c`. Between the two commits only `research_contract.current-edition.json` changed.

**Note 166 is closed, in cb6363c0.** "whatever the rates, so long as every place moves" now appears in C-066's plain words, the panel brief's C-066 row and STATUS's C-066 bullet.

### Verdict: pass with changes (findings 167 to 173)

The Lean is sound, and items 1 to 9 match their theorems. Three carried claims are wrong or unproved:
- Round the axis, "three halves less a lattice term" has the wrong sign (167).
- "With loss on the way the threshold rises" is shown only for one example, and is false against two in general (168).
- "By no more than the pile's height" is not what is proved (169).

### (1) Build and axioms

- `lake build Obelisk.AnyMedium` succeeds.
- `lake env lean check/AnyMediumAxioms.lean` exits 0. It reports 168 entries:
  - 121 report {propext, Classical.choice, Quot.sound};
  - 9 report {propext, Quot.sound};
  - 37 report {propext};
  - 1 (`prod_desc.match_1_1`) depends on no axioms.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- An environment scan finds 168 constants; 107 of them are named, and the report covers every one. The 168 includes lemmas Lean generates itself. See 173.
- The changes to `check_proofs.py` and `reproduce.sh` only add the module.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 91 differences, one more than at 4ac1851c, and the new one is `added C-067`;
  - `--citations` passes.
- All three numerics scripts rerun with `python3 -I` and match their logs byte for byte: `before_brief`, `owner_checks` and `axis_level_feasible`.

### (2) Item by item

- **Definitions.**
  - `Lossless K`: each place's shares add to one.
  - `arrival K k`: (1/n)·Σ_x a(x)·K(x, k).
  - `surf K k l`: (1/n)·Σ_x a(x)·K(x, k)·K(x, l).
  - `IsTop M μ`: some characteristic pattern exists for μ, and every characteristic value is at most μ. This is exactly C-057's sense: `lattice_top` and `cone_switch_iff` use "∀ μ' u, HasEigen … → μ' ≤ μ" together with an eigenpair.
  - `flat_top` gives every medium with non-negative shares a largest value, with a non-negative pattern. Losslessness is not needed for that.
  - `IsAxisTop` is defined separately, as an eigenpair against the ring areas together with the bound on the form. That is the same notion in the weighted setting.
- **Item 1.** `mean_arrival` and `sum_arrival` assume n ≥ 1 and a lossless medium. Exact.
- **Item 2.**
  - `flat_between` gives mean ≤ μ and ∃ k, μ ≤ arrival k. "At most the greatest arrival at any cell" is right.
  - `flat_cs` gives (2/n)·Σ arrival² ≤ μ.
  - Since the mean is one half, (2/n)·Σ a² = 2·(mean of a²) = 2·(variance + 1/4) = 1/2 + 2·variance, where the variance is the population variance over the cells. So the prose is exact.
  - `flat_half_le` and `flat_le_arrival` need non-negative shares and losslessness. Both are given.
- **Item 3.** `flat_half_iff`, `flat_level_iff` and `flat_level_eigen` are exact.
- **Item 4.**
  - `flat_switch` assumes non-negative shares, lossless, `IsTop`, σ ≥ 0 and any `Response g γ`. It gives existence if and only if γσμ > 1.
  - `flat_switch_of_two` covers γσ > 2.
  - `flat_no_switch_of` holds for any bound B on the arrivals with γσB ≤ 1. "While gain times share times the greatest arrival is at most one" is that statement with B taken as the greatest arrival.
  - "No further condition on the medium is needed" is right, beyond the non-negative, lossless medium the item already assumes.
- **Item 5.**
  - `flat_irreducible_of_cast` needs a positive share to both cast cells. `irreducible_of_hub` needs one cell with a positive share from every place. Both need σ > 0. These are the record's two conditions exactly.
  - `flat_lit_unique` adds connectedness and gives: unique existence if and only if γσμ > 1, and every lit state positive at every place.
  - This is a flat-slice result. See 170.
- **Item 6.**
  - `sharp_arrival_le` and `sharp_arrival_attained` hold for every real p and n ≥ 1. The greatest arrival is exactly 1/2 + |2p − 1|·(n − 1)/(2n).
  - `sharp_level_iff` holds for any p: level exactly when p = 1/2 or n = 1.
  - `sharp_top`, the bracket, needs 0 ≤ p ≤ 1, which the item does not say. RESULTS does. A note only.
- **Item 7.**
  - `smear_half_lt` and `smear_top` need n ≥ 3.
  - `smear_arrival_le` holds for every n ≥ 1, at every cell. It is a bound on the arrival, and through `flat_le_arrival` (in `smear_top`) a bound on the largest value.
  - The bound is ln 2 + (1/2 + ln n)/n. "Below one only from nine cells on" is right: about 1.016 at 8 cells and 0.993 at 9.
  - `smear_small` (n ≤ 2) gives level arrivals and μ = 1/2. "Coincides with the even sharp split" is true of the medium itself, but what is proved is only that arrivals and largest value agree. See 173.
- **Item 8.**
  - `flat_lossy` needs no losslessness. It gives:
    - the mean of `ret` (what a level pattern brings back) is at most μ;
    - μ is at most every bound on `ret`;
    - `ret ≤ arrival` when no place's shares exceed one;
    - μ equals that mean if and only if `ret` is level.
  - So "the greatest arrival still bounds from above" needs shares adding to at most one, which is a medium with loss. Fine.
  - `loss_counterexample` (0 < t < 1): every arrival is t/2, and `IsTop` gives t²/2. Exact.
- **Item 9.**
  - `axis_mean_le`: the lower bound 2/3 − 1/(6n²), which `sum_volP` / `sum_area` shows is (1/3 − 1/(12n²))/(1/2).
  - `axis_le`: an upper bound from any bound on reach/area.
  - `axis_level_iff`: μ = mean if and only if reach(k) = μ·area(k) at every band. Given the sum, that is the same as "the same at every band". Exact.
  - `axis_switch`, for any `Response` and σ ≥ 0, is exact.
  - `areaK_top`: lossless, level per unit area, with largest value exactly the mean. Exact.

### (3) Vacuity and scope

- Every theorem in items 1 to 4 assumes n ≥ 1. That is the lattice having at least one cell, and nothing more is silently needed.
- **"Every lossless medium" means every table of non-negative shares adding to one per place.** That includes media that send a place's sending to cells nowhere near its cast. `areaK` is one, spreading over the whole surface.
  - The assumptions line says "a table of non-negative shares saying how much of each place's sending reaches each cell". That is correct.
  - The picture's "A medium can only move arrivals about", and its three local examples, could be read as restricting to media near the cast. See 173.
- None of the results is empty. Sharp casting, smearing, `areaK` and `lossK` each satisfy their hypotheses.

### (4) Picture, plain words, tests, corrections, limits, known law

- **The picture.**
  - "No pattern is returned more strongly than the greatest arrival": proved (`flat_le_arrival`).
  - "Any piling-up of arrivals lowers it": proved. Arrivals that are not level give μ > 1/2.
  - "By no more than the piling-up": not what is proved. What is proved:
    - the threshold 1/μ is at least 1/(greatest arrival);
    - the threshold 1/μ is at most 1/(1/2 + 2·variance).
  - Measured as heights, the drop in threshold, 2 − 1/M, can exceed the pile's height above one half, M − 1/2. At M = 0.6, the drop is 0.33 against a height of 0.1. See 169.
- **The plain words.**
  - "Three halves, to within a lattice term" is right. The ceiling is 1/(2/3 − 1/(6n²)), which is above 3/2: 1.6 at n = 2, about 1.506 at n = 8.
  - "Reached by a medium that ignores where places cast" is right (`areaK_top`).
- **The tests.**
  - Bullets 1 and 2 are right. Bullet 2's "must be lower" is the upper bound from `flat_cs`.
  - Bullet 3: "a medium that loses a share raises the threshold, and by the square of the share kept in the example". In the example the threshold is 2/t², raised by a factor of 1/t². In general a medium with loss can have its threshold below two. See 168.
- **Corrections.** All five are right.
  - Correction 3: `flat_switch` needs nothing beyond non-negative, lossless shares.
  - Correction 5: `smear_small` and `smear_half_lt`.
- **The limits.**
  - Smeared largest value: 0.5606, 0.5790 and 0.5897 at 8, 16 and 32 cells (threshold 1.784, 1.727, 1.696). The variance bound at 32 cells is 0.5615. Both match `owner_checks.log`.
  - Feasibility check: "level feasible: True" at 2, 4, 8 and 12 bands, for the cast cells only and for the whole strip. This matches `axis_level_feasible.log`.
  - `owner_checks.py` prints and tests the bound "ln2+(1+ln n)/n". That is weaker than the proved ln 2 + (1/2 + ln n)/n. See 173.
- **Known law.** It is elementary, as stated, and no source was opened. Fair.

### (5) Findings (numbering continues from 166)

**167. Should fix. "Three halves less a lattice term" has the wrong sign.**

Where it appears:
- STATUS line 24: "Round the axis the ceiling is three halves less a lattice term."
- PANEL-BRIEF line 65: the same words.

What is proved: the ceiling on the threshold round the axis is 1/μ ≤ 1/(2/3 − 1/(6n²)). That is 3/2 plus a positive lattice term (1.6 at two bands, about 1.506 at eight), reached by `areaK`. C-067's "three halves, to within a lattice term" and J5f's "mean two thirds less a lattice term" are right.

*Correction:* "three halves plus a lattice term that vanishes as the surface is divided".

**168. Should fix. "With loss on the way the threshold rises" is shown only for one example.**

Where it appears:
- STATUS line 24: "With loss on the way the threshold rises."
- PANEL-BRIEF line 65, limits column: "with loss on the way the threshold rises".
- C-067 line 40, the third test bullet: "a medium that loses a share raises the threshold".

What is proved: `loss_counterexample`, for a uniform loss at an even split, where the threshold is 2/t² against 2. For a general medium with loss, `flat_lossy` bounds μ only by the mean and the greatest of what comes back. There is no general rise.

Against two, a general rise is false. Sharp casting at split 0.7 on 8 cells with a uniform loss leaving t = 0.99 has μ = t²·0.5583 ≈ 0.547 (the form scales by t²). Its threshold is about 1.83, below two.

*Correction:* "with loss on the way the bounds need what comes back in place of the mean arrival; a uniform loss leaving a share t raises the threshold by the factor 1/t²" (test bullet: "… raises the threshold, by the factor one over the square of the share kept, in the example").

**169. Should fix. "By no more than the piling-up" is not what is proved.**

Where it appears:
- C-067 line 18 (the picture): "any piling-up of arrivals lowers it, by no more than the piling-up".
- C-067 line 34 (plain words): "how far is bounded by how high the pile is".
- PANEL-BRIEF line 65: "by no more than the pile's height".

What is proved is that the threshold stays at or above one over the greatest arrival. Read literally, as a drop measured against the pile's height above one half, the claim is false: at a greatest arrival of 0.6 the bound allows a drop of 0.33 against a height of 0.1.

*Correction:* "and it stays at or above one over the greatest arrival" (plain words: "how far is bounded by the greatest arrival: the threshold is at least one over it").

**170. Should fix. C-062's added line extends item 5 to round the axis.**

C-062 line 55: "For any medium that loses nothing, item 2's one lit state holds wherever the round trip is connected (C-067 item 5)". C-062 item 2 covers the flat slice and round the axis, but `flat_lit_unique` and both connectedness conditions are for the flat slice only.

J5f's "Round the axis the same holds with mean two thirds less a lattice term" can also be read to include the one lit state.

*Correction:*
- C-062: "In a flat slice, for any medium that loses nothing, …".
- J5f: "Round the axis the bracket and the switch hold with mean …".

**171. Note. C-057's added last sentence names only three of its sharp-casting items.**

C-057 line 50: "Items 2, 3 and 5 here (the exact values and the leading pattern's lean) remain results about sharp casting." Items 1 (the round trip as a multiplication plus an average), 6 (the arrival line) and 7 (round the axis) are also about sharp casting. Only item 4's existence and its ceiling are generalised.

*Correction:* "Items 1 to 3 and 5 to 7 here remain results about sharp casting; item 4's switch holds for every lossless medium, with its own largest value."

**172. Note. "Computed about 1.7".**

PANEL-BRIEF line 65 and STATUS give "computed about 1.7". The computed smeared threshold is 1.78, 1.73 and 1.70 at 8, 16 and 32 cells, and it depends on the lattice.

*Correction:* "computed 1.78 to 1.70 from 8 to 32 cells".

**173. Note. Small points in C-067 and its run folder.**

- **Line 52, "168 declarations by environment scan":** the scan finds 107 named declarations. The rest are lemmas Lean generates. Say "107 named, 168 with generated lemmas", as C-066 now does.
- **Line 29 (item 6):** the bracket in `sharp_top` needs 0 ≤ p ≤ 1. Add it.
- **Line 30 (item 7):** "coincides with the even sharp split" is true of the table but proved only for arrivals and the largest value. Say "has level arrivals and largest value one half, as the even sharp split".
- **Line 18 (picture):** add after "move arrivals about": "(anywhere: the table need not respect where a place casts)".
- **`numerics/owner_checks.py` and its log:** they print and test "ln2+(1+ln n)/n", not the proved ln 2 + (1/2 + ln n)/n. The checked values are therefore of a weaker bound. Relabel, or test the proved one.

**The other carried lines are accurate:**
- Q6's parenthesis: "(at most two for any medium that loses nothing, C-067, not yet reviewed)".
- C-057's added sentence, apart from 171. Its "a bound tending to ln 2" is right, since (1/2 + ln n)/n → 0.
- The rest of C-062's line, "items 3 to 7 remain results about sharp casting".
- J5f, apart from 170.
- The index row.
- STATUS: "arrivals … average exactly one half; … at most two; … two exactly when the medium delivers the same to every patch; … lower when arrivals pile up anywhere".

### sha256 at 9e7f26f0 (unchanged at 64b66e8c)

```
62fec6c5209fbb7466ec77041e476d020f807cb46863c68c837520c3be5776d0  .github/scripts/check_proofs.py
eeb131a0faefa9e65e503030f5a029433964ae512674acc2e978b7365978f0d1  STATUS.md
c57cbc2fe8ef56e6d97da5b2486ae87b5b00160b4c76ff2c9c4fdf69d23ad1af  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
c2391eb648febd9992689a6d270fd481db6e03aa0f3f3d6e1a9ca05493296b67  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
b74213bd7e42ad5edc466434347fa4977b740033035e7dd469467c6039d19386  records/runs/20261112-any-medium/RESULTS.md
90f465a30c53a93ee337dc4f6d8af9765c91b111c4fcec37a9af84debc94262d  records/runs/20261112-any-medium/axioms.log
c295fb4d59920d0d7e8f34070e62698ebe335a740ca90d726a8d45bb6b470118  records/runs/20261112-any-medium/build.log
e0bdd175fcf613156bbcdd42eaa2260161660096ec09545b84dde2e854e2e8dd  records/runs/20261112-any-medium/numerics/axis_level_feasible.log
76176c3c5508d8a72b7432af28342f0cf37d17a8de4607214b3d4811815a9ca1  records/runs/20261112-any-medium/numerics/axis_level_feasible.py
44077560efabef2945198b50fba0238464328ed3dbd98f455d3b1a7d1d6861b4  records/runs/20261112-any-medium/numerics/owner_checks.log
08888240de8be407c722137d09c378b4518fa762b2932e9dd1c7bbb1629d3eb7  records/runs/20261112-any-medium/numerics/owner_checks.py
fd7b27cb90ab221399fb5225ea2c35f74442dce72f5693eb26060d73d792f633  theory/conjectures/C-057-the-cones-own-switch.md
a77ea811c1de5dd39530ab1f1861218b1c4df53d957f873f1ddc783908712ff1  theory/conjectures/C-062-the-cones-lit-state.md
44d95f0cae1c2d284ad45e242f8c7ea4d99800214958e0ae2b10de026c65995e  theory/conjectures/C-067-the-switch-for-any-medium.md
6670b3d41fcdbcde37c9a8cce90b0627407f2578649d40d78f64eeb8fb2ed2f6  theory/conjectures/README.md
7d9dca00a9b11bc0a6de438c13219bb81281c991bd6b461abd6f657abc64e525  theory/formalization/LEAN.md
9ac70753e144df82363bf42d3ab7adf51d675526b58a5f33a965965c614d1766  theory/proofs/CLAIM-MAP.md
790c7fe1b9c7a968dea6f790a5bb0c239e864c1fa3f24cd718d2977ad0274dae  theory/proofs/claim-map.json
97dfbd74016ef306f5801fe883358d2ffd83538cc58979fd70227d4bc4b571b6  theory/proofs/lean/Obelisk/AnyMedium.lean
f66209a1e79b45d87b723a98050e17203899f00424e09afe8e30898b9a9b63bb  theory/proofs/lean/check/AnyMediumAxioms.lean
1fbc20e0d94c7db94af2a147b4ad37e55887f44e7199f288ca4cc40c51138abe  theory/proofs/reproduce.sh
bfcae0d4fcf22cd8bda069a302c48c836ac8a9c7f85139c2598197b98d0fed97  records/runs/20261112-any-medium/brief.md
2f05fea554b276802086501b83c23a80e154dd582b1fc1792c1d4e1d05c2fe75  records/runs/20261112-any-medium/numerics/before_brief.py
494cf0f35f9fea4535d1f1efe6695daeaafd36fa5790de7ec0c4c7ba8404184a  records/runs/20261112-any-medium/numerics/before_brief.log
```

REVIEW of 9e7f26f0: pass with changes (findings 167 to 173)

## Recheck of 378b2b77 and d2cb5a9d (tracker #181)

Agent-written 2026-11-12 by starscream. Scope: `git diff 64b66e8c d2cb5a9d -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed, so there was no rebuild.

### Verdict: pass with changes (findings 167 and 169 to 173 closed; 168 closed in C-067 but not in STATUS or the panel brief, restated as 174)

| # | Status | The line that shows it |
|---|---|---|
| 167 | closed | C-067 line 34 (plain words): "Round the axis the ceiling is one over (2/3 − 1/(6n²)), which is just above three halves on every lattice (1.6 on two bands, about 1.506 on eight) and tends to three halves as the bands are refined". Checked: 1/(2/3 − 1/24) = 1/0.625 = 1.6, and 1/(2/3 − 1/384) = 1.50588. STATUS line 24: "Round the axis the ceiling is just above three halves and tends to it as the surface is divided". PANEL-BRIEF line 65 uses the same words. |
| 168 | closed in C-067; not closed in STATUS and the panel brief (174) | C-067 line 40: "In the example where every place keeps the same share t, the threshold is two over the square of t. In general loss changes the bracket and need not put the threshold above two." This is exact, because "the example" is `lossK`, sharp casting at an even split. STATUS line 24 and the PANEL-BRIEF line 65 limits cell are not exact. See 174. |
| 169 | closed | C-067 line 18 (picture): "any unevenness of arrivals lowers it; and it can never fall below one over the greatest arrival". Line 34: "A medium whose arrivals are uneven lowers the threshold, and the threshold stays at or above one over the greatest arrival". PANEL-BRIEF line 65 and STATUS line 24: "lower when arrivals are uneven, though never below one over the greatest arrival at any patch". "Any unevenness lowers it" is exactly item 2 (μ ≥ 1/2, `flat_half_le`) together with item 3 (μ = 1/2 if and only if level, `flat_half_iff`): uneven arrivals give μ > 1/2, so the threshold is below two. "Never below one over the greatest arrival" is `flat_le_arrival`. |
| 170 | closed | C-062 line 55: "For any medium that loses nothing, in a flat slice, item 2's one lit state holds wherever the round trip is connected (C-067 item 5 …; round the axis that is proved for sharp casting only)". This matches C-062 item 2's round-the-axis part, which is sharp casting. J5f (line 127): "Round the axis the bracket and the switch hold … the one-lit-state statement is proved in a flat slice only". |
| 171 | closed | C-057 line 50: "Item 4's switch is what C-067 generalises; items 1 to 3 and 5 to 7 here (the form of the round trip, the exact values, the leading pattern's lean, the arrival line, the count round the axis) remain results about sharp casting". This matches C-057's own items: 1 the multiplication plus an average, 2 the even split, 3 the closed form, 4 the switch, 5 the first pattern to light, 6 the arrival line, 7 round the axis. Item 4's "exactly when γσ > 2" at an even split stays a sharp-casting value. What generalises is item 4's form, the switch at γσμ = 1. Accurate. |
| 172 | closed | STATUS line 24 and PANEL-BRIEF line 65: "computed 1.78 to 1.70 on 8 to 32 cells". This matches `owner_checks.log` (1.7837, 1.7271, 1.6959) and C-067's limits. |
| 173 | closed | See the five lines below. |

The five small points of 173:
- **The count, C-067 line 52:** "168 declarations by environment scan (107 named, the rest generated by Lean)".
- **The split, line 29 (item 6):** "For a split between none and all". It is placed on the greatest arrival, which holds for every p. The bracket that needs the condition follows in the same sentence. Harmless.
- **The smallest lattices, line 30 (item 7):** "has the same arrivals and the same largest value as the even sharp split".
- **The picture, line 18:** "A medium here is any table of shares: it need not respect where a place casts."
- **The owner's script, line 53:** "The owner's numerical script prints and tests the weaker bound ln 2 + (1 + ln n)/n, not the proved one". It is disclosed rather than relabelled. Acceptable.

**174. Should fix (the rest of 168). STATUS and the panel brief state the loss result for every medium.**

Where it appears:
- STATUS line 24: "With loss on the way the bracket changes: where every place keeps the same share, the threshold rises to two over the square of that share."
- PANEL-BRIEF line 65 (limits cell): "where every place keeps the same share the threshold rises to two over the square of that share".

What is proved: `loss_counterexample` holds only for `lossK`, which is sharp casting at an even split with share t kept. For any other lossless medium K, keeping the share t at every place scales the form by t². The threshold becomes K's own threshold divided by t², not 2/t². Even that general scaling is not stated in Lean. In the context of both lines ("for every medium that loses nothing …"), the sentence reads as holding for every medium.

*Correction (both places):* "for sharp casting at an even split with every place keeping the same share t, the threshold rises to two over t²".

**Review-status lines.**
- **C-067 header:** "Independently reviewed at `9e7f26f0` (pass with changes, findings 167 to 173 …); the corrections are in this version and have not been rechecked". Accurate.
- **STATUS:** "Reviewed (pass with changes: three of my sentences were wrong or unproved and are corrected); not rechecked". Accurate. The first person "my" is the agent's voice.
- **Panel brief header:** "three statements in the row were wrong or unproved (…) and are corrected, not rechecked". Accurate, subject to 174.
- **J5f and Q6:** they drop "not yet reviewed". Accurate.

Apart from 174, no correction introduced anything unproved.

### sha256 at d2cb5a9d

```
e243334d5d8f26bbe597fe80a17cd96a3535f4b6cf2f59b676fd4658d5724e1c  STATUS.md
c0cfe02a29ad316b85a1c96e28cc2a878b7adeac2445d0030a36a013a1ce472c  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
8b2bb13902785c078082c25cd8472ba967e585f25aefe87f4029fa10dc846a54  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
f6cf4db15579f55167d07417d317bf1ca339cc80f233a1326fa7b6463d98e427  theory/conjectures/C-057-the-cones-own-switch.md
754d6ba5fd25eed1c13b1b98e83e59e3824f5f4dec73946b16f400f0b4fded13  theory/conjectures/C-062-the-cones-lit-state.md
75ce13126a76145ac85516bb7229f42803462e3fb7a353b655cd3aac340ef624  theory/conjectures/C-067-the-switch-for-any-medium.md
```

RECHECK of 378b2b77 and d2cb5a9d: pass with changes (167, 169 to 173 closed; 168 not closed in STATUS and the panel brief, restated as 174)

## Review of 169a629e and d7e6de57 (tracker #182)

Agent-written 2026-11-12 by starscream. The page reviewed is `records/runs/20261112-twoam-promotion/MAPPING.md` as it stands at d7e6de57. Sources:
- the other session's commit `05d82a34` (`NOTES.md` entries 1 to 4, `HANDOFF.md`, four scripts and four outputs), read with `git show` and from its worktree, which I did not change;
- the pinned `input/`;
- this session's `numerics/`.

No Lean changed. I did not touch the ConeFolds files.

### Verdict: pass with changes (findings 175 to 181)

The page is a careful map, and its central new result checks out independently in exact arithmetic:
- the four-cell resting state that is not level is a fixed point of `coneSys`'s send map;
- it lies above the fold;
- its patches straddle the middle level.

The changes needed are:
- one misnamed scope: "in either count" (176);
- an exact check presented as a settled answer (177);
- two corrected rows that cite less than they need (178);
- small provenance and flagging points (175, 179 to 181).

### (1) Provenance

- **The branch.** `claude/thought-experiments-5ad750` is at `05d82a34` (committed 11:06), whose parent is `c2a9ea2e`. 169a629e (committed 11:12) said "That branch has no commit of its own: its tip is `c2a9ea2e` … untracked files". That was already false when 169a629e was committed, though presumably true when the page was drafted. d7e6de57 restates it as true "when this page was first written" and names `05d82a34`. Corrected. So the premise "no commit beyond c2a9ea2e" in the request does not hold; there is exactly one, `05d82a34`.
- **Hashes.** The seven pinned files match `SHA256SUMS`, the worktree and `05d82a34`. `NOTES.md` in the worktree and in `05d82a34` has `ae3f7058…077d1e`, the hash the page gives. `HANDOFF.md` is `ac4a1172…`.
- **Reruns.** In a scratch copy, with plain `python3`, `log_check.py`, `wall_check.py` and `mix_check.py` reproduce their saved outputs byte for byte. `mix_check.py` took a few minutes.
- **`invert_check.py`.** Its output matches `numerics/invert_check_rerun.log`. It also matches the `invert_check_output.txt` that now exists in `05d82a34`. See 175.

### (2) The two differences of encoding

- **(a) Whole cells against half cells.** Stated correctly.
  - The notes' lattice (entry 1 point 3) is `PlaceLattice`'s region with every place counted as one.
  - C-057's `tri` gives a surface place the weight 1/2.
  - The notes' K3 says the fold is exact only with half cells.
- **(b) (N + 1)/2 is C-057 item 2's one half in other units.** I worked it out.
  - With whole cells and a unit per place, a surface place (k, k) sends all of its unit to patch k, and every other place sends 1/2 to each of its two patches.
  - Then C·Cᵀ(k, k) = (N − 1)/4 + 1 = (N + 3)/4, and C·Cᵀ(k, l) = 1/4 for k ≠ l, from the single place with those two ends. So C·Cᵀ = ¼J + ((N + 2)/4)·I, as the notes say. Its values are (N + 1)/2 on the level pattern and (N + 2)/4 on patterns of zero average.
  - With the surface place at weight 1/2 its own term is 1/2, giving ¼J + (N/4)·I. Divided by N that is ¼·avg + ¼, which is C-057's 1/2 and 1/4.
  - So the notes' table is N times C-057's plus ½·I from the whole surface row. The page's "the same table without the factor 1/n and with whole cells" is exact.
  - The "one over depth squared" remark is fair. The notes themselves call it a count of pairs, one factor of N per reading.

### (3) The claims table

Rows on file:
- **1 point 1** (one to one; C-041 item 1): fair.
- **1 point 4** ("one profile used twice"): `cone_arg` gives σ·(p·arr(down) + (1 − p)·arr(across)), which is one profile used twice for a uniform share. Fair.
- **2.4** (C-057 item 2, C-064 item 6, C-067 items 1 to 4): fair; see (2b). B2's bracket is C-067 item 2 in the unit count.

The corrected rows:
- **1 point 3 (A1, A2).** `slice_rule_iff_split` is the unit-square rule if and only if the field splits, on `{i ≤ N, j < N, N ≤ i + j}`, which is the notes' region. Right. The kernel and the rank are new.
- **2.1 (A5).** `first_dim_moments_iff` is the general rank form. The instance is new. Right.
- **2.1 (A6).** Exact by HANDOFF's one-line argument. Right, but the encoding is unstated. See 180.
- **2.2, settled pattern.** See 178.

The rows marked new:
- I found none of them already a theorem.
- C-043 item 3 (`mixed_zero_iff_split`) is a step in D3, which the page says.
- A3's loop count is Euler's.

Exact claims in the notes missing from the table (181):
- "the cast is containment" (entry 1, one line of algebra);
- the 1/d weight as the mixed second derivative of d·ln d (entry 1, "Exact");
- B5, the seen part times the seen share;
- the ladder count, N rungs from silence (2.4).

These sit in sections the notes label riff, or are trivial. Listing them as "not promoted" would close the table.

### (4) Resting states that are not level

- **Reruns.** `numerics/nonlevel.py` (25 s), `nonlevel_scan.py` and `conserving.py` reproduce their logs byte for byte.
- **Independent check.** I wrote my own check from the Lean definitions, not from the page's script:
  - `coneSys` with sc = 1/n: K = sc·`tri`·`coneK`, R = `coneK`/(sc·n);
  - `famPatch`: the store at rest is κI/(κI + λ) from `storeRate` with r = clamp, and sends back store × arrivals (`sentBack`);
  - `answer` γb/(1 + b).
- **Results, in exact fractions,** at four cells, κ = 1, γ = 3649968/89765, λ = 22712751468/1611551045, patch sent-back numbers (1/50, 1/50, 1/50, 2/25):
  - the send map's patch numbers return exactly. It is a fixed point, every store lies in [0, 1], and the same holds with the odd patch at each of the four positions;
  - it is above the fold: 4λ/κ' ≈ 56.4 < (γ/2 − 1)² ≈ 373.7, with κ' = kEff = sc·n·κ = 1. The fold gain is ≈ 17.02;
  - the middle level patch number, from the level equation B = κ(e/2)²/(κe/2 + λ) with e = g(B), is ≈ 0.03877, strictly between 1/50 and 2/25.
- **The reduction.** It is right: Iₖ = (1/n)·Σₗ ½·g((Bₖ + Bₗ)/2), with the half-weight diagonal giving ½·g(Bₖ). The equation is symmetric under permuting patches.
- **(a) Gain at most four forces level.** The argument holds.
  - |Iₖ − Iₘ| ≤ (1/(2n))·n·γ·|Bₖ − Bₘ|/2 = (γ/4)·|Bₖ − Bₘ|, since the answer's slope is at most γ for b ≥ 0.
  - B = κI²/(κI + λ) has slope κI(κI + 2λ)/(κI + λ)² < 1.
  - So the spread strictly contracts unless it is zero.
- **(b) A state that is not level straddles the middle level.** It holds, by the route the page gives.
  - If every patch were strictly above the middle level, then arrivals, stores and sendings would all be strictly above it, since each is strictly increasing in the patch numbers.
  - A resting state is its own run, so C-066 item 3 makes it the upper level state, which is level.
  - What is shown is "not all strictly above", which is exactly the page's "a patch at or below".
- **The linear part.** Linearising Bₖ = φ(Iₖ) at a level state gives dIₖ = (g′/(4n))·(n·dBₖ + Σ dBₗ). That is a factor g′/2 on level patterns and g′/4 on patterns of zero average, so s = φ′g′/2 and s/2. Right.
- **"The log-product projection and the wall's sheet do not themselves say anything about these resting states."** Fair. Entries 3.3 and 4.1 concern a conserving flow under a field, and the notes never treat the loop with stores. The page's remaining sentence is also accurate: the return at an even split is one profile used twice.

### (5) What a store counts

- **The argument.** Take a lossless medium K, place weights a, and the reply shared in proportion to structural feed, M(x, y) = σ·Σₖ K(x, k)·a_y·K(y, k)/feedₖ with feedₖ = Σ_y a_y K(y, k). Then Σₓ aₓ M(x, y) = σ·a_y·Σₖ K(y, k) = σ·a_y.
  - So a is a positive left pattern returned σ-fold, and the largest value is σ (Perron).
  - It needs feedₖ > 0 for every cell, or empty cells left out.
  - It holds for any non-negative a, so for the flat slice and round the axis alike.
- **`conserving.log`** reruns: 1.000000 everywhere.
- **Not "either count".** The weights `conserving.py` changes are the place weights (area or volume), with the patch weight replaced by 1/feed. The reply is a share of the amount arriving, so C-061's density and total counts for a store do not enter. See 176.

### (6) The proposed sequence

- **C-068:** supported by (4).
- **C-069:** A1 to A4. Right.
- **C-070:** see 176.
- **C-071:** B6. Right.
- **C-072:** A7 and A8 (A7 is hand algebra in the brief), D1 to D3, D5 and D7. Right.
- **C-073:** C1 and C2. It is flagged as consequences of an encoding, which is fair. The lit-state bound is marked as this session's addition, not yet checked.
- **C-074:** B7. Right; see 178 for the minors part.
- **C-075:** A5 and A6. Right.
- **Riffs.** Nothing proposed for proof is a riff in the notes' own labelling. HANDOFF section F's list is all "not promoted" or absent. C-072's "dependence is made only at the surface row" is D5's exact first-order statement, not F's riff "the surface is the only source of what it cannot read".
- **Section E.** It is not contradicted:
  - the destroyed count is (N − 1)(N − 2)/2;
  - the false row-and-column conservation statement is not carried;
  - K2, the sheet, is not promoted;
  - the valve is stated as A8's exact form.
- **J6.** C-069's "with arrivals added the rank is N" and C-072's "law of the added arrivals" give consequences of the open item "whether arrivals add". Only C-073 carries a flag in the sequence. See 179.

### (7) Adopting, approving, choosing

Nothing on the page adopts or chooses. "So C-058's open question has an answer: yes" is the one sentence that reads as settled. See 177.

### Findings (numbering continues from 174)

**175. Note. The provenance lines are behind the other session's commit in two details.**
- Line 13: "`invert_check.py` has no saved output". `05d82a34` has `invert_check_output.txt`, and it is identical to `numerics/invert_check_rerun.log`.
- Line 10's "the eight files read earlier" are NOTES plus seven, so the ninth, that output, is not counted.

*Correction:* "invert_check.py's saved output, now in `05d82a34`, is identical to the rerun log".

**176. Should fix. "In either count" is the wrong scope for the conserving reply.**

Where: line 38 (row 2.4, 3.4 B), "it holds for any lossless medium and in either count", and line 77 (C-070), "largest value equal to the share in either count".
- The argument and `conserving.py` vary the place weights (flat slice or round the axis). The reply is a share of the amount arriving, divided by feed.
- In C-061 "count" means what a store responds to (density or total). Under a conserving reply neither enters.
- Read in C-061's sense, the claim says something about the density count that was not checked.

*Correction:* "for any lossless medium, in a flat slice and round the axis alike (the store's count does not enter: the reply is a share of the amount)". Also add "every cell receiving something" (feedₖ > 0).

**177. Note. "C-058's open question has an answer: yes" (line 58).**

The exact rational verification is real; I reproduced it independently from the Lean definitions. It is not a Lean theorem, though, and the page is a proposal.

*Correction:* "has an answer in exact arithmetic (not yet in Lean): yes". In the same line, "the fold is at about 17.0" follows a loss value but is a gain. Say "the fold, in gain, is at about 17.0".

**178. Note. Row 2.2 "on file (C-055 item 24)" needs C-046 item 4 as well, and row 3.3 omits C-055 item 24.**
- `slice_minors_iff_log_split` is a purely algebraic equivalence: zero unit-square minors if and only if a split logarithm.
- That the settled pattern under a two-profile field has a split logarithm comes from C-046 item 4 (settled log-gradient = β·field gradient).
- Row 3.3 (B7) should cite C-055 item 24 for "Π(e) has every unit-square minor zero", as HANDOFF does.

*Correction:* row 2.2 "on file (C-046 item 4 with C-055 item 24)"; row 3.3 add "zero minors on file, C-055 item 24".

**179. Note. C-069 and C-072 touch J6 without the flag C-073 carries.**

C-069 states the rank with arrivals added (N) and told apart (2N − 1). C-072 states the law the added arrivals follow. Both are consequences of one reading of "whether arrivals add", which is Will's open item. Line 41's general sentence covers them, but the sequence cells do not say so.

*Correction:* add to C-069 and C-072: "consequences of each reading of whether arrivals add (J6, his); chooses none".

**180. Note. Row 2.1 (A6) gives the value without its encoding.**

2·sin(θ/2), and √6·sin(θ/2) for a square touching the surface, are in the notes' encoding: unit per place, whole-cell surface places, sharp, even split, no turning. The √6 depends on the whole-cell surface row.

*Correction:* add "(sharp casting at an even split, unit per place, whole-cell surface places)".

**181. Note. Four exact claims of the notes are absent from the table.**
- containment ("the cast is containment", entry 1);
- the d·ln d identity (entry 1);
- B5;
- the ladder count (2.4).

They are riff-section or trivial. Add a "not promoted" row so the table is complete.

### What I did not check

- HANDOFF's A7 and D4 algebra.
- The upper level state of the four-cell example (only the middle level patch number was computed).
- Whether the scan in `nonlevel.py` misses resting states that are not level.
- Any literature.

### sha256

```
fb24efd6245272823d3b30f08ec927a9c33602aa5f618eea062e77f073b36b14  records/runs/20261112-twoam-promotion/MAPPING.md
67e4a97c8e5cbc6036ae8f6c9a631e6074cb853fbc99ae63294f52f253aa158b  records/runs/20261112-twoam-promotion/input/SHA256SUMS
be77ece85d2f378c51944c0365c6eea4123e2add9d1bdf4331620e1b8848ef88  records/runs/20261112-twoam-promotion/numerics/nonlevel.py
98e892682af04551d77af3d63f0b3c7433f48a65642f414dc9b4f248911924c2  records/runs/20261112-twoam-promotion/numerics/nonlevel_exact.py
26f2da37081b71971ffd459a0a5b99dc45137d7be02759ce4ff33cd40de6a7d3  records/runs/20261112-twoam-promotion/numerics/nonlevel_scan.py
ef1f881ad99d0da8f4b0337f18a66afd03a9a109c6731ff858ecc2246e99ad93  records/runs/20261112-twoam-promotion/numerics/conserving.py
7bcb6f9f83419dc84085c9fc71134e4a5a3a85dc3153ffc41d3e2bd0d7a7bcc3  records/runs/20261112-twoam-promotion/numerics/lit.py
cd5b370829d142e11e944e19cd67a72f7e45bd2da6f333923833e2a2a2b6cf3b  records/runs/20261112-twoam-promotion/numerics/nonlevel.log
98f1c214d763102b6e0b61acf858c7022d5ed7492ee15938c30cb50c01512588  records/runs/20261112-twoam-promotion/numerics/nonlevel_scan.log
1f0c955fba27a24b3235072931b7238317ef0f84dd6c76c5e7a13dabe086626f  records/runs/20261112-twoam-promotion/numerics/conserving.log
28954767d2308b025eebbd42bd623d5088a59acc0a664fa4c966a0561512b530  records/runs/20261112-twoam-promotion/numerics/invert_check_rerun.log
ac4a117213a051093100809a93f8e159a1d71e2b2b392fbce0512768428f4903  05d82a34:records/runs/20261112-thought-experiments/HANDOFF.md
ae3f7058ec25372a44a56f99a697c94f93238d697452ed05235dfee7df077d1e  05d82a34:records/runs/20261112-thought-experiments/NOTES.md
```

REVIEW of 169a629e and d7e6de57: pass with changes (findings 175 to 181)

## Review of 7848ef9c (tracker #183)

Agent-written 2026-11-12 by starscream.

**Scope.**
- `theory/conjectures/C-068-the-cone-folds.md`, against `Obelisk/ConeFolds.lean` and `check/ConeFoldsAxioms.lean`.
- `records/runs/20261112-cone-folds/`: brief, RESULTS, and `example_check.py` with its log.
- The lines carried into C-058, C-061, C-066, FORMAL-STATEMENT (K5d, K5i, K5j), PANEL-BRIEF (the C-058 and C-068 rows), STATUS, MAPPING and the index.
- Checks ran on 7848ef9c and on a clean `git archive 9290f547`. Between those two commits only `research_contract.current-edition.json` changed.

### Verdict: pass with changes (findings 182 to 186)

The Lean is sound, and the example is a resting state of the cone as the record names it. I checked that myself in exact fractions from the definitions. Two lines go beyond what is proved:
- "resting states that are not level, at gains above four", in the panel brief and C-066 (182);
- item 5's free constant c, which must be non-negative (183).

### (1) Build and axioms

- `lake build Obelisk.ConeFolds` succeeds.
- `lake env lean check/ConeFoldsAxioms.lean` exits 0. It reports 147 constants:
  - 95 with {propext, Classical.choice, Quot.sound};
  - 1 with {propext, Quot.sound};
  - 51 with {propext}.
- The environment scan finds 147 constants, 80 of them named, and the report covers all of them.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- The `check_proofs.py` and `reproduce.sh` changes only add the module.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 92 differences, one more than at 64b66e8c, and the new one is `added C-068`;
  - `--citations` passes.
- `example_check.py` reruns and matches its log byte for byte.

### (2) Item by item

1. **`arrivals_half` and `returnAt_half`.** Both hold for any n, sc, patch and answer. The arrival at k is (sc/2)·Σₗ e(pl k l). The places pl k l run over every l, and each place having k as one of its two cells appears once, the surface place pl k k included (`sum_pl`, `weight_half`). "The same fixed multiple … at each of the n places … the surface place among them" is exactly the theorem. The return is (Sᵢ + Sⱼ)/(2·sc·n), which is half the sum of patch numbers S/(sc·n).
2. **The surface equation.**
   - `fixed_iff_surface` holds for any sc, P and g: e rests if and only if e = liftB g B with surf B = B. `fixed_of_surface` and `surface_of_fixed` are the two directions.
   - `surface_unique`: B = patchNum e.
   - `level_iff_patch_level` assumes only that e rests. It has no hypothesis n > 0 or sc ≠ 0. At sc = 0 Lean's division gives patch numbers 0, and the statement still holds. "For any answer law" is exact.
3. **The example.**
   - `ex_fixed` is about `coneSys 4 (1/2) (1/4) (famPatch exK_pos exLam_pos) (answer (480/11))`, with κ = 1 (`exK_pos : 0 < 1`) and λ = 120/7. These are the record's system and constants.
   - `ex_sendings`: pl 0 0 sends 40/33, pl 3 0 sends 160/77, pl 3 3 sends 32/11. These match "both cells low", "one cell high" and "the surface place on the high cell".
   - `ex_above_fold`: γ ≥ 2 and 4λ/kEff < (γ/2 − 1)², with kEff 4 (1/4) 1 = 1.
   - `ex_positions`: 1/35 < midB, midB < 1/14, and 1/14 < upB. Here `midB` and `upB` are `famBack` of the family's eMid and eUp at (κ' = 1, λ, γ/2 = 240/11): the middle and upper level states' patch numbers, per sc·n.
   - **My own check,** in exact fractions, independent of the owner's script and built straight from `coneSys` (K = sc·`tri`·`coneK`, R = `coneK`/(sc·n)), `famPatch` (store at rest κI/(κI + λ), sending back store × arrivals) and `answer`:
     - sendMap e = e with the high patch at each of the four cells;
     - the three sendings are exactly 40/33, 160/77 and 32/11;
     - every store lies in [0, 1];
     - the middle level patch number, a root of the level map, is about 0.04098, strictly between 1/35 and 1/14.
4. **`ex_four`.** Four fixed points, one for each cell carrying the high patch; the map c ↦ state is injective; none is level. Exact.
5. **`fam_nonlevel_gain`.** It assumes n ≥ 1, sc > 0, κ, λ > 0, γ ≥ 0, e resting and not level, **c ≥ 0**, and c at or below every patch number. It concludes 4(1 + c)² < γ. The record leaves out c ≥ 0 (183).
   - `fam_level_of_le_four` is exact for γ ≤ 4.
   - `fam_le_four_family` says that for γ ≤ 4 every resting state is level, u, with u/2 resting in the one-place family (sc·n·κ, λ, γ/2). That is a fixed point of the family's map. Which fixed points the family has comes from C-049 and C-058, not from this theorem.
   - The middle and upper states exist only above the fold: γ > 2 and 4λ/κ' < (γ/2 − 1)². With γ ≤ 4 the fold needs 4λ/κ' < 1. So "silence, the middle level state or the upper level state" lists the states that can occur, and for most constants with γ ≤ 4 only silence does (185).
6. **`fam_nonlevel_straddles`.** It assumes γ ≥ 2 and above the fold with kEff. It gives a patch at or below midB, a patch at or above midB, and every patch at or below upB. Exact. `fam_above_mid_upper`: if every patch number is above midB, then e = 2·eUp at every place. Exact.
7. **The linear part.**
   - `surfF_hasDerivAt` and `surfF_deriv_level` give s = famBackD(κ', λ, γ·hyp1(b)/2)·γ/(b + 1)²/2, at b ≥ 0. `surf_hasDerivAt` is the same for the cone's own map at b > 0.
   - At a level profile, surfF is the level map b ↦ famBack(answer(γ/2) b). So `surfF_deriv_level` is itself the statement that s is that map's slope. "The slope of the level map there" is proved, not a reading.
   - `surfF_deriv_zeroSum` gives s/2 on zero-sum changes. Exact.
8. **`two_cells_level`.** It assumes sc, κ, λ, γ > 0. "Every positive gain, and every loss, uptake and scale" should read every positive loss, uptake and scale (186).

### (3) Vacuity

- **Items 5 and 6.** The example satisfies their hypotheses: it is resting, not level, and above the fold. Its gain, 480/11 ≈ 43.6, is above 4·(1 + 1/35)² ≈ 4.23.
- **Item 8.** Silence is a resting state on two cells, so it is not empty.
- **Item 6's corollary.** The upper level state satisfies its hypothesis.

### (4) Origin, picture, plain words, tests, corrections, limits

- **The credit is fair, and no more than fair.** The two observations are attributed to the other session's entries 1 and 4 at `05d82a34`, "not merged". "Neither observation is about resting states" is accurate. The working is placed in this session's MAPPING, and nothing in the notes is adopted.
- **The picture** is accurate as a description of the example. Its "fed mostly by one another" is narrative, not a theorem, which is fine for a picture.
- **The plain words.** "They exist only at gains above four" is exactly item 5's necessity, and "never on two cells" is item 8. Accurate.
- **The tests.**
  - The first bullet is right: C-058 item 5 says that a lit level state needs an even split.
  - The second and third bullets are right.
  - The fourth reads too much into item 7 (184). The item is about the linear part of the surface map, B ↦ surf B. "Grow there when s is above one" describes iterating that map, not runs of the cone in either time. C-066 has no linear-stability theorem.
- **Corrections 1 to 5** are right. Correction 4 is `weight_half`: area 1/2 × both arms gives 1/2, the same as an interior place.
- **The limits.**
  - "Outside both of the basins proved so far" is true. A non-level state has a patch at or below the middle level, so it is not strictly above everywhere, and a patch at or above, so it is not strictly below. In fact any resting state other than the attractor lies outside each of C-066's basins.
  - The numerical sentence is marked as an observation, and it matches `nonlevel.log`.
  - "Three cells: exact examples … not in Lean" matches `nonlevel_scan.log`.
- **Known law** is fair.

### (5) Carried lines

- **Accurate:**
  - C-058's added limit: "an explicit one on four cells, at a gain of 480/11 …";
  - C-061's added sentence;
  - K5d and K5i, pointing to K5j;
  - K5j, which says "which gains above four have them … not proved";
  - STATUS's C-058 sentence ("it has (C-068 below)") and its C-068 bullet;
  - the panel brief's C-068 row;
  - MAPPING's added parenthesis;
  - the index row.
- **Two lines read as existence at every gain above four,** where an example at one gain and the necessity γ > 4 are what is proved (182).

### Findings (numbering continues from 181)

**182. Should fix. "At gains above four" is stated as existence.**

Where it appears:
- PANEL-BRIEF line 56 (C-058 row): "The cone also has resting states that are not level, at gains above four (C-068)."
- C-066 line 52: "C-068 … shows that it has, at gains above four, each with a patch at or below …".

What is proved:
- such states exist at one gain, 480/11, with one set of constants;
- they cannot exist at gain four or below.

Which gains above four have them is, by K5j's and C-068's own limits, not proved.

*Correction:* "The cone also has resting states that are not level (an exact example at gain 480/11; none at gain four or below) (C-068)", and in C-066 the same form.

**183. Should fix. Item 5 leaves out c ≥ 0.**

C-068 line 28: "a gain above 4·(1 + c)², where c is any number at or below all of its patch numbers". `fam_nonlevel_gain` requires `0 ≤ c`. Without it the sentence is false: patch numbers are non-negative, so c = −3 is "at or below all of them", and it would give a gain above 16 for every such state.

*Correction:* "where c is any non-negative number at or below all of its patch numbers".

**184. Note. The fourth test bullet reads the linear part as growth of runs.**

C-068 line 40: "level changes grow there when s is above one, and changes that sum to zero when s is above two". Item 7 is about the derivative of the surface map B ↦ surf B. Expansion under that map is not proved to mean instability of the cone's runs, in discrete or continuous time.

*Correction:* "the surface map's linear part there expands level changes when s is above one and changes of zero sum when s is above two; what that means for runs of the cone is not proved".

**185. Note. "And so is silence, the middle level state or the upper level state" (line 28).**

`fam_le_four_family` gives a level state whose half rests in the one-place family. That the family's resting states are silence, middle and upper is C-049 and C-058's classification. The middle and upper states exist only above the fold, which for gain at most four needs 4λ/κ' < 1.

*Correction:* "and so is a level resting state of the family: silence, or, above the fold, its middle or upper state".

**186. Note. Item 8 (line 31): "every loss, uptake and scale".**

`two_cells_level` requires each to be positive.

*Correction:* "every positive loss, uptake and scale".

### What I did not check

- The proofs of `two_ineq` and `sign_up`/`sign_down` beyond the build.
- Whether other resting states that are not level exist at the example's constants.
- Three cells in Lean (none claimed).

### sha256 at 7848ef9c (unchanged at 9290f547)

```
7efd296a0d28e2ebb6c228a5c43976a2ca6c20ce6580a43ad378a979bfe6a400  .github/scripts/check_proofs.py
b9117f521bc1f7c65f6f00ce2e9f071fd484f459cf8979b294df125457f5411c  STATUS.md
d73e48601a25a1347d1a4000f963e9b62b394e657b90b3bc7eeb1d4b5e7af7d0  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
e64be18a1db2785522b04f33b84b996278987910bb40081b425ece29201d5b2e  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
e1eb783506fb596f0237b020295cd5c680012559f96c4f743890e60835c06345  records/runs/20261112-cone-folds/RESULTS.md
16cb597ef4993bede86fc0881f4af7c7711d440c70c4d14632636b2ec3c57ca1  records/runs/20261112-cone-folds/axioms.log
73b7f9983e591d6a40859210a60f03622c949652d61d7975ae4e94a9efd5221e  records/runs/20261112-cone-folds/build.log
1c1633ed438cc1505c361adcfc45c5ab1b0fac8c78e06bce2c674a27e54ce32e  records/runs/20261112-cone-folds/example_check.log
0e99d3fcaac20328fe428183edd91e9eadb7e148562060cf62c169ab4e685a4b  records/runs/20261112-cone-folds/example_check.py
5aca45d3b83f40abe8855afc4860e35cdd778deb434ef962205901662f2920e3  records/runs/20261112-twoam-promotion/MAPPING.md
b51cf00145f0aaeb3eb3fe58e9084f63120fbf134def17db8d2453928586183c  theory/conjectures/C-058-the-cone-with-its-stores.md
7f3f0b795baee7519c55ac6f3f8da9fa17f96a11289b23a5f7143c05b4692f2d  theory/conjectures/C-061-stores-round-the-axis.md
2944ed626022ce4c072f75301e03f64bd46437aaa4163b4bc0403ed2d7b85a2e  theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md
6155f3e4d95a49776c8cc1cd0ebfea669318b6055f9e1ac961796b79be01499f  theory/conjectures/C-068-the-cone-folds.md
885769e20717bed2c32f020f969d4e03c844bfe42a155c09f07dcd45a109f972  theory/conjectures/README.md
fa5cb6469bcad1970b74f429faa7a69617a272655eff1eb5c7932dfcdeffe2c0  theory/formalization/LEAN.md
bed878619842026892418375e36ee520aefa671531afbab1a5dbdb06c7a0b7e0  theory/proofs/CLAIM-MAP.md
a6b8c70b8de2a2485cfd62d6a8dd7571d1f6d9d660527c67a7236b5e300d2bde  theory/proofs/claim-map.json
f06011d2a9cfd8d90b0bb1c61236dfd88a3e00a95917844d7e9a78253feb085f  theory/proofs/lean/Obelisk/ConeFolds.lean
7f1c035b163a2a3e85e3becbb12d29e80e8c517146fa41940b07f789ca85087b  theory/proofs/lean/check/ConeFoldsAxioms.lean
dbaaa4434e9a69a05ee8cd9d26b9f7f7ad14cb5eeeb7084c3ef67a840d20adf0  theory/proofs/reproduce.sh
f790251dde9f6ddc1d7ed48bf2b1ae1586c6d4be2ac45ebedae9ebcf435090f4  records/runs/20261112-cone-folds/brief.md
```

REVIEW of 7848ef9c: pass with changes (findings 182 to 186)

## Recheck of 5eb398c8 (tracker #182)

Agent-written 2026-11-12 by starscream.

**Scope:** `git show 5eb398c8`, which covers MAPPING.md and `research/history/decisions.jsonl`. 5bcae99f carried only the review file, and 5eb398c8's message says so.

### Verdict: pass (findings 175 to 181 closed)

| # | Status | The line that shows it |
|---|---|---|
| 175 | closed | MAPPING line 12: "the commit adds a ninth, `invert_check_output.txt`, and the brief". Line 15: "its rerun (`numerics/invert_check_rerun.log`) is identical to the `invert_check_output.txt` now in `05d82a34`". |
| 176 | closed | Line 40: "for any lossless medium in which every cell receives something, in a flat slice and round the axis alike". Line 71: "'Alike' means for either way of weighting places; what a store responds to, C-061's two counts, does not enter a conserving reply at all". Line 81 (C-070): "in a flat slice and round the axis alike". |
| 177 | closed | Line 62: "for these constants the fold is at a gain of about 17.0, so the example is above it … has an answer, in exact arithmetic and not yet in Lean: yes". |
| 178 | closed | Line 37: "on file, by C-046 item 4 … together with C-055 item 24 …". Line 43: "New, except that 'zero unit-square minors exactly when the logarithm is two-profile' is C-055 item 24". |
| 179 | closed | Line 88: "C-069 and C-072 state what follows if arrivals add and what follows if a surface tells headings apart; 'whether arrivals add' is an open item of Will's (J6), and both records would state consequences of each case and choose neither". |
| 180 | closed | Line 33: "For sharp casting at an even split, … away from the surface … exactly 2·sin(θ/2); one touching the surface at √6·sin(θ/2), a value that depends on counting surface places as whole cells". It omits "unit per place", but the whole-cell remark carries the dependence. |
| 181 | closed | Line 51: a "not promoted" row for containment, the d·ln d identity, B5 and the rung count. |

No correction introduced anything unproved.

**The page's review line.** "Independently reviewed at `169a629e` and `d7e6de57` … the corrections are in this version and have not been rechecked" was accurate at 5eb398c8.

**Ledger row 285** (`dec-20261112-promote-2am-results-to-formal-records`, last line of `decisions.jsonl`, line 285).
- Only the `statement` field changed. `quotes`, `evidence`, `event_date`, `kind`, `disposition`, `open_work`, `current_paths` and `supersedes` are byte for byte as first written in 169a629e. So Will's quoted text is unchanged.
- The corrected statement's timing is accurate:
  - `05d82a34` is timed 2026-11-12 11:06:30 −0600;
  - the row was first committed in 169a629e at 11:12:10 −0600;
  - so "commit 05d82a34 on that branch is timed 11:06:30 -0600, before this row" is right.
- "True when the session looked, early in its turn" is the session's own account, which I cannot verify from git. It is consistent with the worktree's file times: the scripts date from 00:59 to 03:32, and NOTES and HANDOFF from 11:06.
- "Identical in the commit" agrees with my hash check in the previous section.

### sha256 at 5eb398c8

```
2d6c260bcf25573421ac97ec5630022a50434e17c93d33fe3380be433a5f28a3  records/runs/20261112-twoam-promotion/MAPPING.md
affbe43285326ca4b70d1924428410d15e5603c0340b477aaa4c7725c76fdbd3  research/history/decisions.jsonl
```

RECHECK of 5eb398c8: pass (findings 175 to 181 closed)

## Review of 2a251be1 (tracker #185)

Agent-written 2026-11-12 by starscream.

**Scope.**
- `theory/conjectures/C-070-the-replys-count.md`, against `Obelisk/ReplyCount.lean` and `check/ReplyCountAxioms.lean`.
- `records/runs/20261112-reply-count/` (brief, RESULTS).
- The lines carried into C-058, C-059, C-061, FORMAL-STATEMENT (J5g and the "not established" bullet), PANEL-BRIEF (the C-070 row and Q6), STATUS, MAPPING and the index.
- Checks ran on 2a251be1 and on a clean `git archive b66ae642`. Between those two commits only `research_contract.current-edition.json` changed.
- I did not touch the LandingKernel files.

### Verdict: pass with changes (findings 187 to 191)

The Lean is sound and the items match their theorems. The changes needed are:
- the plain-word name "shared out in proportion to what each sent in" is not what `sharedT` does (187);
- the credit to the other session understates its hand-off brief (188);
- three smaller points of scope (189 to 191).

### (1) Build and axioms

- `lake build Obelisk.ReplyCount` succeeds.
- `lake env lean check/ReplyCountAxioms.lean` exits 0. It reports 79 constants:
  - 66 with {propext, Classical.choice, Quot.sound};
  - 1 with {propext, Quot.sound};
  - 12 with {propext}.
- The environment scan finds 79 constants (59 named), and the report covers all of them.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- The `check_proofs.py` and `reproduce.sh` changes only add the module.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 93 differences, one more than at 9290f547, and the new one is `added C-070`;
  - `--citations` passes.

### (2) Item by item

- **Definitions.**
  - `sharedT K a ρ x y = loopM K (1/feed) ρ x y · a y`, which is Σₖ K(x, k)·ρₖ·a_y·K(y, k)/feedₖ, with feedₖ = Σ_y a_y K(y, k).
    - A place x receives the reply ρₖ·(Σ_y a_y K(y, k) e_y) in proportion to a_x·K(x, k)/feedₖ. That is its share of the cell's feed, in other words what it would send in at a level sending.
    - It is not in proportion to what it actually sent in, a_x·K(x, k)·e_x. That would make the map non-linear. See 187.
  - `fullT K σ = loopM K 1 σ`: every place that fed the patch hears the reply, weighted by its own cast share K(x, k), with unit places. "Heard in full" is fair.
  - `sharedSys`: K = a·M/feed, so the store counts the arrival divided by the cell's feed; R = M. That is a fair name.
- **Item 1.**
  - `sharedT_isTop` needs `Nonempty X`, a lossless medium, a > 0 and σ ≥ 0. It gives `IsTop σ` (σ with the level pattern, and every value at most σ) and |μ| ≤ σ for every value.
  - `sharedT_no_more`: if c·e ≤ T e for some non-negative, non-zero e, then c ≤ B.
  - With a share that varies by cell (0 ≤ ρ ≤ B), `sharedT_eig_abs_le` gives |μ| ≤ B. For a non-negative pattern, `sharedT_eig_mem` gives b ≤ μ ≤ B.
  - `sharedT_left_unif`: Σₓ aₓ T(x, y) = σ·a_y, which is "read from the other side, the place weights are returned σ-fold".
  - All exact.
- **Item 2.**
  - `shared_switch` holds for any lossless medium, a > 0, σ ≥ 0 and any `Response`.
  - `shared_flat_switch` and `shared_axis_switch` hold for 0 ≤ p ≤ 1. "At any split", none and all included, is right: `feed_cancel` handles cells that receive nothing, so correction 3 stands.
  - `shared_switch_surface` additionally needs every cell fed.
- **Item 3.**
  - `unitForm_eq`: unitForm = n·latA + ½·I, at every split (any p). Exact.
  - `unitForm_half`, `unit_level`, `unit_zero_sum`, `unit_spectrum` and `unit_bound` hold at an even split: (n + 1)/2 and (n + 2)/4, and nothing else.
  - `card_place` and `unit_top_eq`: places ÷ cells. Exact.
- **Item 4.**
  - `unit_lower`: for any lossless K, any bound μ of the unit-weighted form has #places ≤ μ·#cells. So the largest value, being such a bound, is at least places ÷ cells.
  - `unit_level_iff`: equality exactly when reach k = μ at every cell, that is, every cell receives the same. Exact.
- **Item 5.**
  - `three_flat` (even split, σ ≥ 0, any `Response`): 2 < γσ(n + 1), 2 < γσ and 1 < γσ. The first is γσ > 2/(n + 1). Exact.
  - `axis_contrast` needs 0 ≤ p < 1, σ > 0, γ > 0, γσ ≤ 1 and n > 2/(γσ(1 − p)²). "Any gain times share at most one … once the bands are fine enough" is right, given the positive gain and share, which the record does not state. See 190.
- **Item 6.**
  - `sharedSys_level` needs a non-negative, lossless M and a > 0, with no condition on the split. Exact.
  - `shared_level_fixed_iff`: the family with the same κ, λ and the full γ.
  - The fold theorems:
    - `shared_fold_low`: 0 ≤ γ ≤ 1, silence only;
    - `shared_fold_below`: γ ≥ 1 and (γ − 1)² < 4λ/κ, silence only;
    - `shared_fold_at`: equality, adding (γ − 1)/2;
    - `shared_fold_above`: two more.
  - `fold_gain_iff`: γ = 1 + 2√(λ/κ).
  - The record's "silence alone for gain at most one and below the fold; one more at the fold; two more above it" is exact.
  - The lattice corollaries hold for n ≥ 1 and 0 ≤ p ≤ 1.

### (3) Vacuity

- **Item 2** has silence below the switch and a lit state above it. The hypotheses are satisfied by sharp casting, which is lossless.
- **Item 5's** `axis_contrast` needs n > 2/(γσ(1 − p)²), which is satisfiable for every positive γσ.
- **Item 6's** fold cases are each realised, by choosing γ.

### (4) Origin, picture, plain words, tests, corrections, limits

- **The credit** (line 16): "the reply shared out among the places that fed the patch, for which, in its flat-slice example, the fineness drops out. This record proves all three, and proves the third in general, where it has a consequence the notes did not draw". This understates the source. See 188.
- **The picture** (line 18):
  - "Heard in full, every one of the twenty hears six": fair, up to each place's cast share.
  - "Per unit of surface, … six divided by the patch's size": fair.
  - "Shared out, the six units are divided … in proportion to what each sent in": not what the definition does (187).
  - "What comes back in total is exactly what the patch sent back" is right as a property of the place-weighted total (`sharedT_left_unif`).
- **The plain words.** "Decides whether the cone has a threshold at all" is the limiting sense: on each lattice every count has a threshold, 1/μ. The following sentences say which falls away and which stays, so this is acceptable.
- **The tests.**
  - The first is right.
  - The second, "disagree about a fine lattice at any gain times share below one", needs `axis_contrast`'s p < 1 (something cast across) and positive gain and share. See 190.
  - The third is right.
- **Corrections.**
  - 1: C-057's latA at p = 1/2 is ¼·δ + ¼·(1/n)·J. Right.
  - 2: right.
  - 3: right.
  - 4: the C-059 and C-061 limits are updated. Right.
- **The limits** are right. They do not state which statements of item 6 cover runs (none), but they do say "level resting states only".
- **Known law** is fair.

### (5) Carried lines

- **Accurate:**
  - C-059's added limit;
  - C-061's added limit;
  - C-058's added sentence;
  - J5g;
  - the "not established" bullet;
  - Q6's close, "shared out …, there is a threshold of one in both (C-070, not yet reviewed)";
  - MAPPING's parenthesis;
  - the index row, which goes C-068 then C-070.
- **The panel brief's C-070 row**, "with stores the whole cone is then the memory example on level patterns at every split", is fair within the row: its limits column says "With stores, only level resting states are covered". STATUS's bullet (line 26) has the same words without that limit, and without the store's count. See 191.

### Findings (numbering continues from 186)

**187. Should fix. "Shared out in proportion to what each sent in" is not the definition.**

Where it appears:
- C-070 line 18: "the six units are divided among the twenty places in proportion to what each sent in".
- Line 22: "in proportion to what that place fed the patch".

`sharedT` divides a patch's reply in proportion to each place's share of the cell's feed, a_x·K(x, k)/feedₖ. That is a fixed table, independent of what the places actually sent. A split in proportion to actual amounts sent would be a different, non-linear reply, and nothing here is proved about it.

*Correction:* "in proportion to each place's share of what feeds the cell (what it would send in if every place sent one unit)", in both places. Carry the same into the MAPPING and STATUS wording ("shared out among the places that fed it").

**188. Should fix. The credit understates the other session's hand-off brief.**

C-070 line 16 says the notes found the fineness dropping out "in its flat-slice example". It also says the general statement is this record's, "where it has a consequence the notes did not draw". But HANDOFF B4 (`05d82a34`) states the general result in the unit count: for any non-negative reply table whose columns each sum to one, the largest value is exactly ρ on every lattice, by the one-line left-pattern argument. It adds the bounds for an uneven surface.

What is this record's own:
- the Lean proofs;
- the extension to any positive place weights, so round the axis;
- the consequence round the axis (`axis_contrast`);
- items 3 to 6.

MAPPING's "a consequence the notes did not draw" was right about the round-the-axis consequence, but MAPPING also calls the general statement "this session's". I did not flag that in my review of the mapping.

*Correction:* "the hand-off brief (B4) states it in general in the unit count; this record proves it for any positive place weights, which gives round the axis a consequence the notes did not draw: a threshold that stays".

**189. Note. Item 6's level states are resting states only.**

"With stores the whole cone is then the memory example on level patterns at every split" (C-070 line 31, the plain words) is proved for level resting states: `sharedSys_level` and the fold theorems. It is not proved for level runs, which C-058 had in discrete steps. The limits say "level resting states only"; the plain words could say "at rest".

*Correction:* "… the memory example's resting states on level patterns, at every split".

**190. Note. Item 5's round-the-axis contrast and test bullet 2 need positive gain and share and something cast across.**

`axis_contrast` assumes σ > 0, γ > 0 and p < 1. Item 5 says "any split with something cast across" but not positivity. Test bullet 2 (line 36) says neither.

*Correction (bullet 2):* "with something cast across, at any positive gain and share with product below one".

**191. Note. STATUS's C-070 bullet (line 26) drops two conditions the record carries.**

"and with stores the whole cone is then your memory example on level patterns at every split". The bullet does not say that this holds for level resting states only. Nor does it say that the store counts arrivals per unit of what feeds its cell. The panel row carries the first in its limits column.

*Correction:* "and with stores that count arrivals per unit of what feeds their cell, the cone's level resting states are then your memory example's at every split".

### What I did not check

- `sharedT_eig_abs_le`'s proof beyond the build.
- Whether a pattern that is nowhere negative exists for the largest value under a varying share. It is not claimed.

### sha256 at 2a251be1 (unchanged at b66ae642)

```
5dedd050b34d141ce51fea9540bc4862a308c6999c6bf8cdcb279f4ffee0a34a  .github/scripts/check_proofs.py
8bfe51e24c7606e538d6e45056dce40466415bf4c73871ef7c44eea5cfa483ff  STATUS.md
2fc36aedf389aa4b6ec3f1206c9eb5810e3dff375138a50ecf4565ae8a58c38a  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
2e97dbbc49414d4bd03c19174f73aa3b2d1e4a4506940d267df52fe1ac6fa2c3  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
8861a321ede525bc229793409e6471c52202c76e5708f8057b3c8d1dbec48604  records/runs/20261112-reply-count/RESULTS.md
04db7255c0b82652dd11a2d5d8c170585b83daef90396674e3a03dbd5c8fef98  records/runs/20261112-reply-count/axioms.log
1cc93f97ea9b379420813f7fffcc113f5cf2925cf1f67bb8e71d0e99e3bec69f  records/runs/20261112-reply-count/build.log
980a94316566d29fbee27d599d021796f7b3f74e6931d931293bd552f31aa063  records/runs/20261112-twoam-promotion/MAPPING.md
e1a78120670ffadad716cc243e4ee21e21c0803acec1cab5e8dfe993351e8295  theory/conjectures/C-058-the-cone-with-its-stores.md
e8de0a3a261ee3d10c3b88700dff680ee9e2ac3aa2aeedae6196d6b36cbb6185  theory/conjectures/C-059-round-the-axis.md
bfc8f195e1fbdc466ec56dc9f597b3411a1196b27216b48909a2b2ab560dc856  theory/conjectures/C-061-stores-round-the-axis.md
e01bbac5da88cb91dca8a5e02f67e72223346f2b656552e767af073a56834617  theory/conjectures/C-070-the-replys-count.md
5b960b46a221dae9002b9f79c8d381a4d6d9e45501b8eeccb00f50f2115771ec  theory/conjectures/README.md
4c63c297265add2c6e0ac3f1ef3680ae40ce26888c64c384ce773095700e0e06  theory/formalization/LEAN.md
7f750257ace2fe1251b6518016a1d38db20ac10d040f628d79493e6f23eece42  theory/proofs/CLAIM-MAP.md
ab4f1f2c2af40a9641d3e705c3d2ecd295f969b9607a8f1a00a7f2c471a57b6c  theory/proofs/claim-map.json
cde489f9ee490dacd595d5d5cdb241582cbe31eaab400c5013eedfcd4b2dd8fa  theory/proofs/lean/Obelisk/ReplyCount.lean
eb1819a214a61c4d6271945cee8ed9a3561776e5e31394e0d9d3543f6a0f83d0  theory/proofs/lean/check/ReplyCountAxioms.lean
b01895ac29447eea17d9ce88578421d8b7f9aa5be08aa74e8cec046c74d853cf  theory/proofs/reproduce.sh
7104bc4cde206a043fc921260acd361c39bb292c5a369063a0719693ec6a4460  records/runs/20261112-reply-count/brief.md
```

REVIEW of 2a251be1: pass with changes (findings 187 to 191)

## Recheck of c8c67c6f (tracker #183)

Agent-written 2026-11-12 by starscream. Scope: `git show c8c67c6f -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 182 to 186 closed; one note, 192)

| # | Status | The line that shows it |
|---|---|---|
| 182 | closed | PANEL-BRIEF line 56: "The cone also has resting states that are not level: one is proved at a gain of 480/11, and none exists at gain four or below (C-068)". C-066 line 52: "(an explicit one at a gain of 480/11; none at gain four or below; which gains above four have them is not proved)". |
| 183 | closed | C-068 line 28: "where c is any number that is at least zero and at or below all of its patch numbers". |
| 184 | closed | C-068 line 40: "That is a statement about the equation for resting states, not about how the cone moves in time; what it says for runs is not proved." |
| 185 | closed | C-068 line 28: "and so is one of the level resting states of C-058 item 3 (silence alone below the fold; silence, the middle level state or the upper level state above it, which at gain at most four needs four times the loss to be less than the effective uptake)". |
| 186 | closed | C-068 line 31: "at every positive gain, loss, uptake and scale". |

**The rewritten close of item 5 is accurate.**
- Above the fold means 4λ/κ' < (γ/2 − 1)². At γ ≤ 4 the right side is at most 1, so being above the fold needs 4λ < κ'. That is "needs four times the loss to be less than the effective uptake", stated as a necessary condition, which is right.
- It rests on C-058 item 3's classification, which the sentence now names.

**192. Note. Item 5's close leaves out the fold itself.**

C-068 line 28 covers below the fold and above it. Exactly at the fold, C-058 item 3 has silence and one further level state (the middle and upper coincide). With γ ≤ 4 that needs 4λ/κ' = (γ/2 − 1)².

*Correction:* add "; at the fold, silence and one more".

No correction introduced anything else unproved.

**The status lines are accurate:**
- C-068's header ("corrections … not rechecked") was accurate at c8c67c6f and is rechecked here.
- STATUS: "Reviewed (pass with changes; the reviewer verified the example independently in exact fractions); five notes applied, not rechecked".
- K5j and the panel row drop "not yet reviewed".
- MAPPING's header: "rechecked and found closed at `5eb398c8`". This matches my recheck.

### sha256 at c8c67c6f

```
323c816b7ddc76f8e156989433c1e7563f51fc2772d7e9ec865634b83381aae9  STATUS.md
210b1c23769bd30b68cb3e0cde7ae7f87f108e31c80c52fe817c8e82de4eb936  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
5c18ff770cdf6bd8f78a14cf0706753d4c22dd689ad97e56606a77dfa9016762  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
a21b81268133f82f1d0bc4a60e7490fdc1dda205092d3ff9c5185c0b8adc14d1  records/runs/20261112-twoam-promotion/MAPPING.md
fdb18acf5335a734018362da6a117c4227b2f5b452907ea985c16ee8f12cb047  theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md
f74628e8db19a7729cee716f176f60cc00284bec274d5b8eac114a7d7fa64835  theory/conjectures/C-068-the-cone-folds.md
```

RECHECK of c8c67c6f: pass (findings 182 to 186 closed; note 192)

## Review of 2b5b00ed and f91c8dd5 (tracker #184)

Agent-written 2026-11-12 by starscream.

Scope:
- `theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md` as it stands at f91c8dd5, checked against `Obelisk/LandingKernel.lean` and `check/LandingKernelAxioms.lean`;
- `records/runs/20261112-landing-kernel/` (brief, RESULTS, logs);
- the lines carried in 2b5b00ed: C-055, J6 and J6a, the panel brief's C-069 row, STATUS, MAPPING and the index.

### Verdict: pass with changes (findings 193 to 197)

The Lean is sound. The unit square is the Lean's, and items 1 to 7 match their theorems. The changes needed:
- one limit sentence contradicts the record's own limits about weights (193);
- one test bullet generalises past the lemma (194);
- three edge or wording points (195 to 197).

No sentence chooses a case of Will's open item.

### (1) Build, axioms, the fix

- **Build.** `lake build Obelisk.LandingKernel` succeeds.
- **Axiom report.** `lake env lean check/LandingKernelAxioms.lean` exits 0 with 234 entries:
  - 122 report {propext, Classical.choice, Quot.sound}; one of these is printed across three lines;
  - 85 report {propext, Quot.sound};
  - 17 report {propext};
  - 10 depend on no axioms.
- **Environment scan.** It finds 234 constants, and the report covers exactly those.
- **No gaps.** There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- **The fix.** `git show f91c8dd5` changes only two things: the two instances, now named `instDecidableDownLink` and `instDecidableAcLink` with the same bodies, and the `claim-map.json` count (`"instance": 2`).
- **Clean archives.**
  - On `git archive dc623ba6`, `check_proofs.py` fails: the report prints `instDecidableAcLink` and `instDecidableDownLink`, which were not declared in the source.
  - On `git archive aa298e5d` (later than f91c8dd5) it passes. `--statements` gives 94 differences, the new one being `added C-069`, and `--citations` passes.
- **The owner's logs.** `axioms.log` and `build.log` in the run folder predate the fix. My report output is identical to `axioms.log` apart from its header and exit lines. The automatic names Lean gave the unnamed instances are the names the fix wrote in, so the constants and their axioms are the same.
  - This does not matter for verification.
  - It does matter as a receipt: RESULTS' build receipt is for a commit whose structure check fails. RESULTS could say so. See 197.

### (2) Item by item

- **Definitions.**
  - `dnL k`: the sum over places with down cell k.
  - `acL k`: the sum over places with across cell k.
  - `readings`: the 2n numbers.
  - `sq w` for w a place of the (n − 2)-lattice: the pattern +1, −1, +1, −1 on (a+1, b+1), (a+2, b+1), (a+2, b), (a+1, b).
    - Its down cells are a+1 and a+2 and its across cells are b and b+1, so they are neighbours.
    - All four corners are places, because b + 1 ≤ a + 1.
    - Every square with down cells i, i+1 and across cells j, j+1 inside the lattice (j + 1 ≤ i, i + 1 ≤ n − 1) arises exactly once.
    - So the record's "unit square" is the Lean's.
  - `landing a K`: the weighted added arrivals.
  - `circ`: each corner passes c times its amount to the next corner in loop order. This is the rate of change. "Moving amount round the four corners at rate c" describes it fairly.
  - `links`: down links and across links.
- **Item 1.** `sq_dn`, `sq_ac`, `sq_mem_ker`. Exact.
- **Item 2.**
  - `sq_linearIndependent` holds.
  - `card_squares` gives 2·#squares = (n − 2)(n − 1) in truncated subtraction. That is 0 at n = 0, 1 and 2, which is right.
  - The record's (n − 1)(n − 2)/2 read as ordinary arithmetic gives 1 at n = 0. See 195.
  - `card_place`: 2·#places = n(n + 1).
- **Item 3.**
  - `ker_readings`: the kernel equals the span of the squares, with no condition.
  - `finrank_range_readings` gives 2n − 1 in ℕ, which is 0 at n = 0 (the docstring says so). The record's "2n − 1" is −1 there. See 195.
  - `two_mul_finrank_ker_readings`: (n − 1)(n − 2) in ℕ.
  - `reading_relation`: a combination of the 2n readings vanishes on every pattern if and only if the down weights are one constant c and the across weights are −c. That is "the only relation … same total". Exact.
  - `range_readings` with n ≥ 1: the range is the pairs with equal totals. Exact.
- **Item 4.** `perp_ker_iff`: a weighting is zero on the kernel if and only if it is F(down) + G(across). The forward direction goes through `slice_rule_iff_split` by the change of coordinates `toSlice`. "C-055 item 23 carried to these coordinates" is a fair account.
- **Item 5.**
  - `addArr_finrank` and `addArr_independent` hold for every real p, with unit weights.
  - `addArr_area_*` give the same with `coneA`, where `tri` gives a surface place 1/2. That matches "a surface place counting as half".
  - Range n; 2·dim(kernel) = n(n − 1), so n(n − 1)/2 is lost. Exact.
  - The general `landing_finrank` needs every surface place to have non-zero weight and to land whole on its own cell. Correction 3 states the first condition and leaves out the second. See 196.
- **Item 6.** `smear_finrank` and `smear_independent`: `AnyMedium.smearK` with unit and with `coneA` weights. Exact.
- **Item 7.**
  - `card_links`: n(n − 1).
  - `loop_count` with n ≥ 1: #links + 1 = #places + #squares.
  - `circ_level`: the rate on a level pattern is 0.
  - `circ_total`: the total rate is 0.
  - `circ_sq`: circ applied to the square's own pattern is −2c times it. "Multiplies that square's own pattern by −2c" is about the rate operator, and that is fair.

### (3) Vacuity and weighting

- **Vacuity.** The squares exist from n = 3; at n = 3 there is one. Item 3's kernel and range are non-trivial from n ≥ 2 and n ≥ 1 respectively. Item 7's circulation exists from n = 3.
- **Weighting.** Items 1 to 4 use unweighted readings throughout (`dnL` and `acL` are plain sums). The limits say so: "Items 1 to 4 count every place once in the readings … expected and not proved" with half weights. Nothing silently uses the unit weighting beyond what the record states.
- **The round-the-axis sentence contradicts that limit.** See 193.
  - With weighted readings Σ a_z e_z, the kernel is {e : a·e ∈ span of squares}. Its dimension is unchanged, but it is no longer the span of the square patterns.
  - Item 1 then fails for a square with a corner on the surface when that corner is weighted half. Such a square is c0 when a = b.

### (4) The open item

- **The record.** Line 12 says "Whether arrivals add is an open item of Will's", and line 49 repeats it. Items 3 and 4 are labelled as the told-apart case and item 5 as the case where arrivals add.
- **J6.** Its own cell still says "Open, his", and adds "What follows in each case of the first … is J6a; neither case is chosen".
- **J6a.** It ends "Neither case of J6 is chosen".
- **Panel row and STATUS.** "If it could tell arrivals … apart", "your open item; both cases are stated and neither is chosen".
- **Conclusion.** No sentence gives the item a meaning or chooses a case. The plain words' "would register" is conditional. Fair.

### (5) Origin, picture, plain words, tests, corrections, limits

- **The credit** (line 16) is fair. It gives the statements and their checks to the other session (entry 1, A1 to A4) and the equivalence to C-055 item 23. What is new is stated narrowly.
- **The picture** is accurate. A unit-square pattern leaves every column sum and every row sum unchanged (item 1), and "the only thing it cannot see" is item 3.
- **The plain words.** "2n − 1 against n, out of n(n + 1)/2" is right for n ≥ 1; see 195. "The part that is a down profile plus an across profile gets through whole, and nothing else does" is item 4 read as the orthogonal complement. Fair.
- **The tests.**
  - The first: "roughly twice as many" is 2n − 1 against n. Right.
  - The second: C-047 is fairly cited.
  - The third: "the medium does not change the count when arrivals add: sharp casting and even smearing both give n" generalises from two media. What `landing_finrank` gives is any medium in which each surface place lands whole on its own cell, with non-zero weight there. A medium sending everything to one cell has rank one. See 194.
- **Corrections.** 1 and 2 are right. 3 is right but leaves out the landing condition (196).
- **The limits.** They are right except the round-the-axis sentence (193). The loop-count caveat (the identity of numbers only, not a basis of circulations) is honest.
- **Known law.** Fair. "Convex in both directions" is a reading; the proof is by partial sums and inversion.
- **Carried lines.** All accurate: C-055's parenthesis, J6 and J6a, the panel row, STATUS, MAPPING's added paragraph ("three of the proposed records are now in Lean …"), and the index row.

### Findings (numbering continues from 192)

**193. Should fix. "Round the axis … items 1 to 5 do not depend on place weights" contradicts the record's own limit and is not proved.**

C-069 line 53: "Round the axis the lattice of places is the same and items 1 to 5 do not depend on place weights beyond their being non-zero on the surface places".
- Items 1 to 4 are about unweighted readings. Line 51 says the half-weighted versions are "expected and are not proved".
- With weights in the readings, item 1's square patterns are no longer unseen when a corner is weighted differently from the others, and item 3's kernel is a reweighted span.
- Only item 5 (and item 6) is proved with both weightings, through `landing_finrank`.

*Correction:* "Round the axis the lattice of places is the same. Item 5 holds for any weights that are not zero on the surface places; items 1 to 4 are proved for unweighted readings only (see above)."

**194. Note. The third test bullet generalises past the lemma.**

C-069 line 38: "the medium does not change the count when arrivals add: sharp casting and even smearing both give n". Proved: n for every medium in which each surface place lands whole on its own cell and has non-zero weight (`landing_finrank`), which includes these two. Not every medium qualifies.

*Correction:* "for any medium in which each surface place lands whole on its own cell, sharp casting and even smearing among them, the count is n".

**195. Note. The counts are stated without the n = 0 edge.**

Lines 25 and 26 give "(n − 1)(n − 2)/2" and "2n − 1". Read in ordinary arithmetic these are 1 and −1 at n = 0, while the Lean's truncated forms give 0, which is right.

*Correction:* "(for n at least one)" once in item 2 or the statement's opening line.

**196. Note. Correction 3 states one of the two conditions of the general lemma.**

Line 44: "for any weights that are not zero on the surface places". `landing_finrank` also needs each surface place to land whole on its own cell (`K (dg k) l = if k = l then 1 else 0`).

*Correction:* add "and any medium in which each surface place lands whole on its own cell".

**197. Note. RESULTS' build receipt predates the fix.**

`build.log` and `axioms.log` are from 2b5b00ed, whose proof-structure check fails on a clean copy. The axiom output is unchanged by f91c8dd5, so the receipt is valid for the content.

*Correction:* one line in RESULTS: "receipt from 2b5b00ed; f91c8dd5 names the two instances, report output unchanged".

### What I did not check

- The proofs of `inversion`, `eq_zero_of_parts` and `card_downLinks` beyond the build.
- The half-weighted statements, which are not claimed.

### sha256 at f91c8dd5

```
0015d8b6f3b69e3a67f245e44fea0bae07f656c076adfae5e62bfeb3df7c2e9d  .github/scripts/check_proofs.py
71bc966580a65828de2a2c2bfbd068b3763665324cdaeb2e2c31a7b7a5138df8  STATUS.md
d7e8d68abc7aaffe54a2259e9c17eec7400e3d40b69932409341a3f039466535  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
1b333c732560961e7505c74f2cbb34f56703e8dd2931135ec82d54b070f17f0b  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
6d37f9901411f2f5055b585851dc167a3c0f10374952ccc62eca5dcbb8cedeae  records/runs/20261112-landing-kernel/RESULTS.md
40982ccf4904490a85d6b0e50c2851f70fc18caed884a9b16908ab87770fb6b7  records/runs/20261112-landing-kernel/axioms.log
255058a8ece3157034ed1b3d8ff581e1df0e4cf3dcf58356c7e7e24da75b0bda  records/runs/20261112-landing-kernel/build.log
ae7d72ce8ef9db6f3764993ee7ecbf7dd4197fbd0a332c650ed9aa7988036191  records/runs/20261112-twoam-promotion/MAPPING.md
31cd05f7f6238de6cbecf3e9a7a520fab755c8e946bec5de15c3d320f28ad421  theory/conjectures/C-055-the-theorists-check-of-the-research-findings.md
a34653e7255ec514ee5cf8b671d2bd3a001deb2b3c5f3740aa67aef4b422c3a6  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
9d5c97ba07be3aa4f62ebcd58d7c459232104b84f548aa1bb456370344edfff0  theory/conjectures/README.md
3bcf1bd4a6ed44f3c7303a11268472dc9835365b4085d3acab01e53825fe057a  theory/formalization/LEAN.md
a3d535cd23b4ec7686c1ffb75d761d5361a060d86a5a3d9ed4c9502335f1cad8  theory/proofs/CLAIM-MAP.md
12534551eacf120dcc06621c7f3c7949fef3075274b532595a4e498e5b3b3613  theory/proofs/claim-map.json
e5e290675271d51142507a30a6aed9199a6f9b3153b916300d2afce7775d9d8b  theory/proofs/lean/Obelisk/LandingKernel.lean
e5fef88bb63f9c1cf95cc42b8c201f39ee096c1782fedf5799399dc4d7c8723a  theory/proofs/lean/check/LandingKernelAxioms.lean
693f210f139311f06dca87102d0fe035409670b152aa0a48658d33719efe2169  theory/proofs/reproduce.sh
36afcdd574004d750f5483633c570b59acf894320a72d34cc8a39ac7d4d3894c  records/runs/20261112-landing-kernel/brief.md
```

REVIEW of 2b5b00ed and f91c8dd5: pass with changes (findings 193 to 197)

## Recheck of aa298e5d (tracker #185, #183)

Agent-written 2026-11-12 by starscream. Scope: `git show aa298e5d -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 187 to 192 closed; one note, 198)

| # | Status | The line that shows it |
|---|---|---|
| 187 | closed where the rule was stated wrongly | C-070 line 18: "divided among the twenty places by fixed shares: each place's share is its part of what feeds the patch when every place sends alike (its weight times the part of its cast that lands there), not its part of what was actually sent this time". Line 22: "in proportion to that place's fixed share of the cell's feed. A reply divided in proportion to what each place actually sent would be a different rule, not linear in the sending". PANEL-BRIEF line 68, limits column: "'Shared out' is by each place's fixed share of what feeds the patch, not by what it actually sent". See 198 for the shorthand elsewhere. |
| 188 | closed | C-070 line 16: "Its hand-off brief (item B4) already states the general fact in its own count, one unit per place: any reply whose shares from each patch add to one has largest value exactly the share. What is this record's own: the Lean proofs; the same fact for any positive place weights …; the consequence there …; and items 3 to 6." This is fair to B4, which is stated for any non-negative reply table with every column summing to one. MAPPING is corrected the same way. |
| 189 | closed | C-070 line 31: "with stores the level resting states of the whole cone are then the memory example's, at every split". |
| 190 | closed | Line 28 (item 5): "for a positive gain and share with gain times share at most one, and any split with something cast across". Line 36: "For a positive gain and share with gain times share at most one, and something cast across, the two encodings disagree about every fine enough lattice." |
| 191 | closed | STATUS line 27: "with stores that count arrivals per unit of what feeds their cell, the level resting states of the whole cone are then your memory example's, at every split (level resting states only; runs and states that are not level are not covered)". |
| 192 | closed | C-068 line 28: "silence and one more level state at the fold". |

**The new description of "shared out" is what `sharedT` does.** The patch weight is 1/feedₖ and the place's part is a_x·K(x, k). So x's fixed share is a_x·K(x, k)/feedₖ, which is "its weight times the part of its cast that lands there, over the cell's feed".

**198. Note. The shorthand "shared out among the places that fed the patch" remains unqualified in five current-view lines.** None of them states the wrong rule ("in proportion to what each sent in"). The shorthand is not false: every place that feeds the cell does get a share. A reader of STATUS or J5g alone could still take the natural reading of amounts actually sent.

Where it appears:
- STATUS line 27;
- J5g (line 128);
- the panel row's text (its limits column carries the qualification);
- C-058's, C-059's and C-061's added limits;
- MAPPING's bold sentence.

*Correction:* add "(by fixed shares of the cell's feed)" at the first use in STATUS and in J5g. The record limits can point to C-070's definition line.

No correction introduced anything unproved.

**The review-status lines are accurate:**
- C-070's header: "corrections … not rechecked".
- STATUS, C-070: "Reviewed (pass with changes …); not rechecked".
- STATUS, C-068: "five notes applied and confirmed closed on recheck".
- C-068's header: "rechecked and found closed at `c8c67c6f`, with one wording note (192) applied after it".
- J5g and Q6 drop "not yet reviewed".

### sha256 at aa298e5d

```
56cc2fb5de77623f7a975a559870b0b7b91ec78b9dd92181c4e1645d27639ba3  STATUS.md
22bacb54cddf5aeed580ddaa9d14345ea50d1178af91559eb9a121ac46dd2741  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
0f42d90514e1781bdc7bcf289aa495b38dd85d7bdc69baed77316fb99aa6ce14  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
e45c64f60e6051057eb93d0bfba13a5530f425d6d1e16cf553459eee02783348  records/runs/20261112-twoam-promotion/MAPPING.md
bca17c3db301c072de76434a6438880dff0a5d1498f6a61885da7d45fe60ab35  theory/conjectures/C-068-the-cone-folds.md
ea7ec67a63b89b33d67e7b15c999fe14daff9486dd72ffe9fbb25e8fcb215666  theory/conjectures/C-070-the-replys-count.md
```

RECHECK of aa298e5d: pass (findings 187 to 192 closed; note 198)

## Review of 1820039f (tracker #187)

Agent-written 2026-11-12 by starscream.

Scope:
- `theory/conjectures/C-073-the-product-reply.md`, checked against `Obelisk/ProductReply.lean` and `check/ProductReplyAxioms.lean`;
- `records/runs/20261112-product-reply/` (brief, RESULTS);
- the lines carried into J5h, the panel brief's C-073 row, STATUS, MAPPING and the index.

Checks ran on 1820039f and on a clean `git archive 9fc47d2d`; the only file that differs between them is `research_contract.current-edition.json`. I did not touch the RectangleSplit files.

### Verdict: pass with changes (findings 199 to 203)

The Lean is sound and the items match their theorems. On framing:
- The record itself is careful: conditional throughout, "not a law put forward for choice", "does not compare".
- One test bullet attributes to C-044 and C-057 something they do not prove (199).
- The picture says more about runs than is proved (200).
- STATUS and the panel row state the consequences in the indicative after a conditional first sentence (201).

### (1) Build and axioms

- `lake build Obelisk.ProductReply` succeeds.
- `lake env lean check/ProductReplyAxioms.lean` exits 0 with 154 entries:
  - 113 report {propext, Classical.choice, Quot.sound};
  - 26 report {propext, Quot.sound};
  - 15 report {propext}.
- The environment scan finds 154 constants, and the report covers exactly those. The one apparent mismatch was the primed name `sum_place'`, which my text filter cut at the quote mark.
- "85 named" is consistent with 84 declarations in the source plus the structure `Ans`'s own constants.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 95 differences, the new one being `added C-073`;
  - `--citations` passes.
- The `check_proofs.py` and `reproduce.sh` changes only add the module.

### (2) Item by item

**Definitions.**
- `Ans`: monotone g, g 0 = 0, g x ≤ x for x ≥ 0, and g ≤ top. This matches the assumptions line.
- `reply a c e z = g(c · Dn(pos e)(down) · Ac(pos e)(across))`. It reads the positive part. On patterns that are nowhere negative `reply_of_nonneg` gives the record's "round" exactly.
- `cOf` is gain·share²/4.
- G is c·n² throughout.
- `replyU` divides both readings by n.
- `block m x`: x on the places with down cell among the top m cells and across cell among the bottom m, zero elsewhere. With n = 2m that is "upper half … lower half".

**Item 1.**
- `reply_mono` and `reply_maps_box` need c ≥ 0, and hold on all patterns because of `pos`.
- `least_greatest`: a least and a greatest fixed point in the box, with every fixed point in the box between them. Every fixed point that is nowhere negative is in the box (`reply_le_ceil`).
- `least_eq_zero`.
- `ceil_tendsto_greatest` needs a continuous answer and c ≥ 0.
- Exact.

**Item 2.**
- `reply_le_G` and `iterate_le`: c ≥ 0 and 0 ≤ e ≤ ε.
- `tendsto_silence` adds ε ≥ 0 and G·ε < 1.
- `silence_stable`: for every c ≥ 0 there is a δ.
- `fixed_eq_zero`: a fixed point that is nowhere negative, below ε with G·ε < 1, is silence.
- The record's "a resting state other than silence has some place sending at least 1/G" is the contrapositive, taken over all ε < 1/G, for resting states that are nowhere negative and c > 0. The record says neither condition there. See 203.

**Item 3.** `reply_cOf`, `quad_smul` and `quad_scale` are exact. So is `quad_iterate_scale`: c·Q_c^k(e) = Q_1^k(c·e).

**Item 4.** `quad_level`: c·s²·(i + 1)·(n − j), with cells numbered from zero. `dnL_level` gives i + 1 places sharing down cell i, and `acL_level` gives n − j sharing across cell j. `quad_level_surface` gives (k + 1)(n − k). Exact.

**Item 5.**
- `quad_level_not_level` needs n ≥ 2, c ≠ 0 and s ≠ 0, which is weaker than the record's "positive".
- `reply_level_not_level` needs a strictly increasing answer, n ≥ 2, c > 0 and s > 0.
- `clip_level`: if M ≤ c·s²·n, the level s is returned as the level M.
- Exact.

**Item 6.**
- `block_le_reply` needs c ≥ 0, 2m ≤ n, x ≥ 0 and x ≤ g(c·m²·x²). The condition is on c·m² and x. The record's "once G and the level meet an explicit condition" is fair when n = 2m, where c·m² = G/4.
- `stays_above`, `not_tendsto_zero` and `greatest_ne_zero` add m ≥ 1 and x > 0.
- `answerOne_threshold`: m ≥ 1, n = 2m and G ≥ 16. Every level start 0 ≤ s < 1/G tends to silence, and every s ≥ 8/G does not. This matches the record exactly.
- `level_silent_of_le`: among level starts that are nowhere negative, ending silent is closed downward.

**Item 7.**
- `replyU_eq`: replyU = reply with c/n².
- `replyU_silence` needs n ≥ 1 and c·ε < 1.
- `replyU_threshold` needs n = 2m, m ≥ 1 and c ≥ 16.
- Exact.

### (3) Vacuity

- Item 6's condition is met at G = 16, n = 2 (m = 1), c = 4: `answerOne_cond` holds since c·m² = 4. So the theorem is not empty, and the 8/G bound applies.
- Item 2 holds for every c and ε small enough.
- Item 5's `clip_level` is met by taking s large.

### (4) Framing

**The record.**
- Line 12: "an encoding, stated for its consequences … not a law put forward for choice, and no record uses it".
- Line 49: "No record says a place hears a product … does not compare the product reply with the summed reply as better or worse".
- The plain words are conditional throughout: "if a place heard only … there would be … Silence would hold … the cone would light only …". The last sentence, about the count, describes the encoding.
- Nothing reads the result as, or measures with it, anything the theory holds open.

**J5h** opens "A reply that is in no other record, stated for its consequences only", and its limits say "An encoding, not a proposal". Fair.

**STATUS (line 28) and the panel row (line 69)** open conditionally: "What would follow if a place heard the product …". The next sentence is indicative: "No gain lets a faint start light the cone: silence holds against everything small". A reader quoting that sentence alone would take it as a fact about the cone. See 201.

### (5) Origin, picture, tests, corrections, limits

**The credit** (line 16) is fair:
- items 1 to 4 and their checks come from the other session's C1 to C4;
- item 6's lower bound, 1/G, is its C2 item 2, which the record does not claim as its own;
- item 6's upper bound and item 7 are this session's;
- the "level starts do not stay level" half of item 5 is also the hand-off's (C4), which correction 1 implies.

**The picture** (line 18):
- "A sending half as strong comes back a quarter as strong" is right before the answer bends (`quad_smul`).
- "So nothing small can tip silence, at any gain" is item 2.
- "The loop runs away until the places' answers reach their ceiling" is not proved. What is proved is that the run stays at or above the block pattern and does not tend to silence, and that the greatest resting state is not silence. See 200.

**The tests.**
- The first bullet: "under a summed reply there is a gain above which any start, however small, grows (C-044, C-057)". C-044 items 4 and 5 and C-057 item 4 prove that a non-zero resting state exists exactly above the switch. They prove nothing about runs from small starts growing. See 199.
- The second bullet ties the 1/n² to the count and matches C-070's fork. Fair.
- The third bullet is fair for a strictly increasing answer, with the ceiling exception given by `clip_level`.

**Corrections.**
- 1 is right.
- 2 is right. The pinned `wall_check_output.txt` K4 gives 0.04180 at 24 cells (gain 1, share 0.6, and gain 4, share 0.3) and 0.04267 at 48 cells (gain 0.25, share 0.6, and gain 1, share 0.3), all with G = 51.84. The notes' "whatever the three are" includes depth.
- 3 is right.

**The limits** are right and complete: no middle state, no convergence, tanh not shown to be in the class, bounds only for even n and G ≥ 16. "Known law" is fair.

**Carried lines.**
- J5h is accurate.
- MAPPING's changed sentence is accurate: C-073 followed, C-071 is opened, C-072, C-074 and C-075 are not.
- The index row is accurate, and C-071 and C-072 are left reserved.
- STATUS and the panel row are accurate apart from 201.

### Findings (numbering continues from 198)

**199. Should fix. The first test bullet attributes dynamics to C-044 and C-057.**

C-073 line 36: "under a summed reply there is a gain above which any start, however small, grows (C-044, C-057); under the product reply there is none". C-044 items 4 and 5 and C-057 item 4 are about resting states: a non-zero state exists exactly when gain × share × largest value exceeds one. They do not prove that small starts grow, in rounds or in time.

The contrast that is proved: under a summed reply there is a gain above which a lit resting state exists, and silence holds at no gain below it. Under the product reply a lit resting state exists at large G, and every start below 1/G still ends silent.

*Correction:* "under a summed reply, above the switch a lit resting state exists (C-044, C-057); whether every small start then grows is not proved there. Under the product reply every start below 1/G ends silent at every gain (item 2)."

**200. Note. The picture's "the loop runs away until the places' answers reach their ceiling" is not proved.**

Line 18. Item 6 proves that a strong enough level start stays at or above the block pattern and does not end silent. It does not prove that the run reaches the ceiling, or even converges.

*Correction:* "… is returned stronger, and the loop does not die away: it stays above a lit pattern".

**201. Note. STATUS (line 28) and the panel row (line 69) state the consequences in the indicative.**

Both open "What would follow if a place heard the product …". Then: "No gain lets a faint start light the cone: silence holds against everything small …". Each later sentence should carry the condition, because a sentence quoted alone would read as a fact about the cone.

*Correction:* "Under it, no gain would let a faint start light the cone …", and similarly "a strong enough start would light it".

**202. Note. The credit could name C4 for item 5.**

Item 5's "level patterns do not stay level" comes from the hand-off's C4, as does the observation behind it (C2 item 4). Correction 1's correction of that claim is this session's.

*Correction:* "items 1 to 4, and the first half of item 5, are the thought-experiment session's".

**203. Note. Item 2's last sentence leaves out its conditions.**

Line 25: "A resting state other than silence has some place sending at least 1/G." `fixed_eq_zero` is about fixed points that are nowhere negative. The 1/G form needs c > 0, so that G > 0.

*Correction:* "A resting state that is nowhere negative and not silence has, for c > 0, some place sending at least 1/G."

### What I did not check

- The proof of `answerOne_cond` beyond the build.
- The continuum constant 2.2552, which is numerical and not claimed.

### sha256 at 1820039f (unchanged at 9fc47d2d)

```
2c2fd0b222c6a256644e564a23546025e8cdc7d41b6dd048d4bcdd54dbb0d795  .github/scripts/check_proofs.py
37e15fd16214c26ae6ca0b7e2d1438ffb450c0cfe7b14cac5f71d92d9dd70d6b  STATUS.md
f1474aa95ccce41c921ee973a1128fbb7ba06a56980ee2f4e0027aa3955be7e2  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
4b6348feb799915991ce518b73aa9d6ac167e14f58067cc208ec14c26d12065f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
db5e001a6a9fa05ee7beca60b9e1289ce73e8835554e49b85d5049502de95ad6  records/runs/20261112-product-reply/RESULTS.md
a27f6b29a10aff109237a6c0c02a9664d882c99a9fbb43d3bf0aacad14c1509c  records/runs/20261112-product-reply/axioms.log
625ba0acf66d5e3f82856171907e0ec5903c6c3f298b9558e0b8cd8c4fba1a8f  records/runs/20261112-product-reply/build.log
2176d73dac648b8a0d96faa3c4a5c0b6aef822cd0d2ddd68a293644be9b05bef  records/runs/20261112-twoam-promotion/MAPPING.md
5f85aad319fcb0a7099d7fb692b9d08789eb32de18a95722f972581c9795b290  theory/conjectures/C-073-the-product-reply.md
b07064766c3302aab24b820b3157af5e6b29e9c5641e1966b0051ca292f2ed5f  theory/conjectures/README.md
dd5d724fd7090bec9bb27a56e8484879bfc8847a0b03f50da4ab28cdac237273  theory/formalization/LEAN.md
09a5635791dca81d25e7a101c90d6a1d54a67d6ec4acb40d6d06146f31ee0055  theory/proofs/CLAIM-MAP.md
52996f32151f53fafb439035ed4ff6eced3e187744e0b3afc4ea92d110b8a148  theory/proofs/claim-map.json
051c9a040864576008f2c8e66430a65afef2768c190c49bd911fc8b55a779bb6  theory/proofs/lean/Obelisk/ProductReply.lean
01cf29ae5638b020d9537d94e0f946fd4eaa1b7d9de9fe3665dbd14a64d0806b  theory/proofs/lean/check/ProductReplyAxioms.lean
e648a1c9d8a6cb4398007f4a2ed15efad7360b9ddd20513a47d95d260b4c6d04  theory/proofs/reproduce.sh
4e5afb685e21753c2f1f0da036e45e39db26a08c087db2daae9a1f9c76550efd  records/runs/20261112-product-reply/brief.md
```

REVIEW of 1820039f: pass with changes (findings 199 to 203)

## Recheck of c0adee7a (tracker #184)

Agent-written 2026-11-12 by starscream. Scope: `git show c0adee7a -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 193 to 197 and note 198 closed)

| # | Status | The line that shows it |
|---|---|---|
| 193 | closed | C-069 line 53: "Round the axis the lattice of places is the same, but places are weighted differently, and only items 5 and 6 are proved with more than one weighting. Items 1 to 4 are for readings in which every place counts once; with weighted readings a unit square that has a corner on the surface is in general no longer unseen. Nothing is claimed round the axis." |
| 194 | closed | Line 38: "the count when arrivals add is the same for the two media worked out … That is proved for media in which each surface place's sending lands whole on its own cell; a medium that sent everything to one cell would register one thing." |
| 195 | closed | Line 25: "for n at least one there are (n − 1)(n − 2)/2 of them". Line 26: "So, for n at least one, what the two readings register has dimension 2n − 1". |
| 196 | closed | Line 44: "more generally for any medium in which each surface place lands whole on its own cell, with any weights that are not zero on the surface places". |
| 197 | closed | RESULTS line 117: "the build receipt above is from before commit `f91c8dd5` … the axiom report's output is identical before and after". |
| 198 | closed | STATUS line 27: "Shared out among the places that feed the patch (by fixed shares of what feeds it, not by what each actually sent)". J5g (line 128): "(by fixed shares of the cell's feed, not by what each actually sent)". |

**The two new sentences are not Lean theorems, but both are true by elementary computation and are not marked proved.**
- **The round-the-axis limit.** For the square on (a+1, b+1), (a+2, b+1), (a+2, b), (a+1, b) with a = b, the corner (a+1, a+1) is a surface place. The weighted down reading at cell a+1 is w(c0) − w(c3), which is ½ − 1 ≠ 0 with C-057's weights. So "in general no longer unseen" is right.
- **The one-cell medium.** If every place sends everything to one cell, every arrival functional except one is zero, so the range has dimension at most one, and exactly one when some weight there is non-zero. "Would register one thing" is right.

No correction introduced anything unproved.

**The status lines are accurate:**
- STATUS's C-069 line: "five notes applied, not rechecked".
- STATUS's C-070 line: "confirmed closed on recheck".
- C-069's header: "corrections … not rechecked". It was accurate at c0adee7a, and they are rechecked here.
- C-070's header: "rechecked and found closed at `aa298e5d`".
- J6a and the panel row: "not yet reviewed" is dropped.

### sha256 at c0adee7a

```
44bd65a341885dbe095856a4bced9e5c20345da8bcffb27c0bdccaf749553c55  STATUS.md
f55c2e6b0e237d18d16ed022ae3f5217692d48c6cda6f93f63b3f6536b9ca4b0  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
e60a88346e8670a2e9daafe44c42ed8cabd57cc0867355bb9aff26fa0725d5e3  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
d31353afd183dfa6fe9d557799cd77cf2ab39eb76ea6b4372d6c61658b98af4f  records/runs/20261112-landing-kernel/RESULTS.md
4f20aef09c98cbbdcb8d4d5094af7429f271eb8691f49d86fbff9e2266fc9d02  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
f684e74f1d783fedd6cee6fba67a2d01376ff0fe3880d6dee4555b375ecec214  theory/conjectures/C-070-the-replys-count.md
```

RECHECK of c0adee7a: pass (findings 193 to 197 and note 198 closed)

## Review of 40f0ed04 (tracker #186)

Agent-written 2026-11-12 by starscream. Scope:
- `theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md`, checked against `Obelisk/RectangleSplit.lean` and `check/RectangleSplitAxioms.lean`;
- `records/runs/20261112-rectangle-split/` (brief, RESULTS);
- the lines carried into J6b, the panel brief's C-071 row, STATUS (the C-071 bullet and the C-073 parenthesis), MAPPING and the index.

Checks ran on 40f0ed04 and on a clean `git archive 8473a8d0`; only `research_contract.current-edition.json` differs between the two.

### Verdict: pass with changes (findings 204 to 209)

The Lean is sound and items 1 to 8 match their theorems. One claim is not supported, and it is carried into STATUS and the panel brief: that the other session's "one-way valve" was the second-order error of stepping both directions at once (204). The remaining findings are about scope.

### (1) Build and axioms

- `lake build Obelisk.RectangleSplit` succeeds.
- `lake env lean check/RectangleSplitAxioms.lean` exits 0 with 169 entries:
  - 129 report {propext, Classical.choice, Quot.sound};
  - 6 report {propext, Quot.sound};
  - 33 report {propext};
  - 1 depends on no axioms.
- The environment scan finds 172 constants. The three missing from the report are `_private…tickRun.match_1.eq_1`, `…eq_2` and `…splitter`: Lean's private equation lemmas for `tickRun`'s pattern match. Confirmed.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 96 differences, the new one being `added C-071`;
  - `--citations` passes.
- The changes to `check_proofs.py` and `reproduce.sh` only add the module.

### (2) Item by item

**Definitions.**
- `Conserving A`: every column of A sums to one.
- `tick A B u (i, j) = Σ A i i' · B j j' · u(i', j')`; `tickRun` iterates it.
- `prod a b = a ⊗ b`.
- `rowTot` and `colTot` are the readings; `grand` is the total.
- `productPart = T⁻¹ · m ⊗ n`. By Lean's convention it is 0 at T = 0, which the docstring says.
- `remainder = u − productPart`.
- `ZeroTotals`: all readings zero.
- `sqDiff u i i' j j'` is the difference round any four corners (i, j), (i′, j), (i, j′), (i′, j′), not only neighbours.
- `rectRate kI kJ`: kI between two places with the same column index and kJ between two with the same row index. So rates along the I direction depend only on the I indices, and likewise for J.
- `flowStep` is DriftDiffusion's u + τ·netFlow, which is C-046's step.
- `stepMat` is that step as a table; `stepMat_conserving` holds for any rates and step.
- `triStep` is `flowStep τ (coneRate nb3 0)`: moves along the down direction only, between neighbouring down cells, at rate one, on the three-cell triangle.

**Item 1.** `rowTot_tick` needs only B to be conserving; `colTot_tick` needs only A. So correction 3 is right. The run versions are the same.

**Item 2.** `tick_prod` and `tickRun_prod` hold with no hypothesis.

**Item 3.** `tick_zeroTotals` needs both tables to be conserving. Exact.

**Item 4.**
- `split_eq` holds with no hypothesis.
- `remainder_zeroTotals` needs T ≠ 0.
- `tickRun_split` holds with no hypothesis. At T = 0 it reads u_t = 0 + Mᵗu.
- `split_unique` needs T ≠ 0.
- `split_not_unique_total_zero`: (1, −1) ⊗ (1, −1) is non-zero with zero totals.
- The record keeps these apart: "for a total that is not zero the remainder has zero readings; after any number of ticks …" and "For a zero total it is not unique".

**Item 5.**
- `sqDiff_prod` gives (a i′ − a i)(b j′ − b j).
- `sqDiff_prod_eq_zero_iff` says that all four-corner differences vanish exactly when one factor is level. The quantifier runs over any corner pairs. Over neighbouring pairs on an ordered index the same iff holds, so "at every square" is fair.
- `sqDiff_log_prod` holds for positive factors.

**Item 6.**
- `rowTot_flowStep_rect` and `colTot_flowStep_rect` hold with no hypothesis: each reading takes C-046's step with its own rates. This is (a).
- `flowStep_rect_zeroTotals` is (b).
- `flowStep_rect_prod`: step(a ⊗ b) = step a ⊗ step b − τ²·(netFlow a ⊗ netFlow b). This is (c), and the sign and the τ² factor match.
- `flowStep_rect_eq_sweeps`: the simultaneous step = sweep J ∘ sweep I − τ²·mixed. `sweeps_eq_tick` and `sweeps_comm`: the sweeps form a tick and commute.
- `remainder_flowStep_rect`: r′ = step r − (T⁻¹τ²)·(netFlow m ⊗ netFlow n). At T = 0 the Lean's T⁻¹ is 0, so it reads r′ = step r, which is trivially true because r = u there. The record's "For any pattern, … (step size squared over the total)" needs "for a non-zero total". See 207.

**Item 7.**
- `tickRun_tendsto` and `tickRun_remainder_tendsto` assume τ > 0, non-negative rates, `Connected` in each direction, τ·Σₗ k < 1 at each place, and both index sets non-empty.
- They conclude that every run tends to T·cI ⊗ cJ, with cI and cJ settled, positive and of total one, and that the remainder tends to zero.
- The record's "non-negative rates, connected in each direction, a small enough step" matches. So does "converges to the total times a fixed product pattern".

**Item 8.**
- `tri_sq_readings`: the triangle's one square has zero readings.
- `tri_step_dn0`: after one `triStep` its down reading at cell 0 is −τ.
- `tri_no_dn_law`: for τ ≠ 0 no function takes the down readings before to those after.
- The record's "one conserving step of the same kind" is C-046's step restricted to down-direction links at rate one. See 208.

### (3) Vacuity

- Item 7's hypotheses are met by, for example, rate one between neighbours and τ below one over the number of neighbours.
- Item 4's uniqueness is met by any pattern with a non-zero total.
- Item 8 holds for every τ ≠ 0.

### (4) Origin, picture, plain words, tests, corrections, limits

- **The credit for item 1 to 4 and the 7 by 6 check** (line 16) is fair. These are B6 and part G of `log_check.py`, which ticks across-links then down-links (line 33 of the script: "across-links, then down-links").
- **"finds exactly where the valve was: in stepping both directions at once"** (line 16), with line 33's "The 'one-way valve' was the square of the step size … exactly" and correction 2's "Its first reading, the one-way valve, is exact for the simultaneous step and absent for the sequential one", is not supported. See 204.
  - The notes' valve (entry 2.2, table "wave part feeds squares part") was measured by `mix_check.py` part C. That part applies the continuous-time generator L, a rate matrix, to each square pattern and to each wave pattern, and projects. There is no step, so no τ² term exists there; C-071's own limits say "in continuous time the term in item 6 has no counterpart".
  - The valve was also about the orthogonal split into the wave part (two-profile) and the squares part. That is not item 6's split into product part and remainder.
  - The notes' own replacement (entry 3.1; the hand-off's section E item 4 and B6) explains the 0.97 "wave feeds squares" as item 5's effect: a product's amounts have little-square differences. That effect is present under any stepping and in continuous time.
  - What item 6 proves is different and true: under C-046's simultaneous step the product part feeds the remainder by exactly τ²·(netFlow m ⊗ netFlow n)/T, and under the sequential tick it does not.
  - So "exactly" is justified for that τ² term, but not for its identification with the valve.
- **The picture** is accurate for the tick.
- **The plain words** (line 33):
  - "What the surface could read never hears what it could not" holds on a rectangle under the tick with a conserving cross table, and under C-046's step with no hypothesis.
  - "What it could not read never becomes readable" is item 3 (both tables conserving) and item 6(b).
  - "The unreadable part dies away" is item 7. That needs sequential stepping, non-negative connected rates and a small step, and it is not proved for the simultaneous step (limits, line 52). The paragraph states it without condition. See 206.
- **The tests.**
  - Bullet 1 omits a third possibility: the law is not of this product form. For example, links that change both indices at once. See 209.
  - Bullet 2 is fair. Bullet 3 is a fair caution about the τ² term. Bullet 4 is fair.
- **Corrections.** 1 and 3 are right. Correction 2's first two sentences are right; its last sentence is the 204 problem.
- **The limits.**
  - They are right. "For both at once the readings still converge by their own laws" follows from 6(a) together with the records' convergence theorem for C-046's step, but is not restated in Lean here. See 209.
  - The three private auxiliaries are correctly explained.
- **Known law** is fair.

### (5) Carried lines

- **STATUS line 28:** "The 2am session's 'one-way valve' turns out to be exactly the square of the step size when both directions are stepped at once; stepped in turn there is none." This is 204.
- **PANEL-BRIEF line 69:** "An apparent leak from the readable part into the unreadable part, seen numerically, is exactly the square of the step size when both directions are stepped at once." The "seen numerically" makes the same attribution (204). "So what a surface could read never hears what it could not" is right on a rectangle (items 1 and 6(a)). "The remainder dies away" is stated without its conditions (206).
- **J6b (line 132):** accurate, including "a product is kept up to an exact term in the square of the step size". "The remainder dies away" is without conditions (206).
- **The STATUS C-073 parenthesis, MAPPING's changed sentence and the index row:** accurate.

### Findings (numbering continues from 203)

**204. Should fix. The "one-way valve" is identified with the τ² stepping term, which it was not.**

Where it appears:
- C-071 line 16: "finds exactly where the valve was: in stepping both directions at once".
- Line 33: "The 'one-way valve' was the square of the step size: it is there when both directions are stepped at once, exactly, and absent when they are stepped in turn".
- Line 45 (correction 2): "Its first reading, the one-way valve, is exact for the simultaneous step and absent for the sequential one".
- STATUS line 28.
- PANEL-BRIEF line 69: "seen numerically, is exactly the square of the step size".

Why it is not supported:
- The notes' valve was computed with the continuous-time generator (`mix_check.py` part C: `flow` builds the rate matrix L, and the share of L·v in the wave part is measured). There is no step and no τ² there.
- It concerned the wave/squares split, and the notes' own replacement explains it by item 5.
- Item 6 proves a different, true thing: the product part feeds the remainder by exactly τ²·(netFlow m ⊗ netFlow n)/T under the simultaneous step, and not under the tick.

*Correction (record):* "The notes' 'one-way valve' (measured with the rate of change itself, no step) is, as their own later reading says, item 5: a product written as amounts has little squares. Separately, C-046's step with both directions at once does feed the remainder from the product part, by exactly the square of the step size times the product of the readings' rates of change over the total; stepped in turn it does not (item 6)."

*Correction (STATUS, panel):* the same in short form, without "the valve turns out to be" and without "seen numerically".

**205. Note. Item 8's step should be named.**

Line 31 says "one conserving step of the same kind". `triStep` is C-046's step with links along the down direction only, between neighbouring down cells, at rate one, and nothing along the across direction.

*Correction:* "for C-046's step moving along the down direction only, rate one between neighbouring cells".

**206. Note. "The remainder dies away" without its conditions.**

Where it appears: the plain words (line 33), J6b, the panel row and STATUS line 28. Item 7 needs sequential stepping, non-negative rates connected in each direction, and a small enough step. For the simultaneous step it is not proved.

*Correction:* add "(stepping in turn, with connected non-negative rates and a small step)" at the first use in each.

**207. Note. Item 6's last sentence needs a non-zero total.**

Line 29: "For any pattern, the remainder after a step is the step of the remainder minus (step size squared over the total) times …". At zero total "over the total" is undefined. The Lean's form holds there only through its convention that the inverse of zero is zero.

*Correction:* "For any pattern with a non-zero total, …".

**208. Note. Item 6(a) and (b) should say "on a rectangle".**

Line 29 has "the records' own step" in item 6, under "C-046's step on the rectangle". It is right, but item 8 shows that the readings have no law of their own on the triangle even for a step along one direction. A reader of 6(a) alone might carry it to the cone. Item 6's header names the rectangle, so this is wording only.

*Correction:* none needed beyond keeping "on the rectangle" in any carried line.

**209. Note. Two smaller points.**

- **Test bullet 1 (line 37).** Its "either … or" leaves out a law not of this product form, such as diagonal links or rates depending on both indices.
- **Limits line 52.** "For both at once the readings still converge by their own laws" follows from 6(a) and the records' convergence theorem for C-046's step. It is not restated here.

*Correction:* add "or the law is not a step along each direction" to the bullet, and "(by 6(a) with C-050's convergence theorem, not restated)" to the limit.

### What I did not check

- The proofs of `tickRun_tendsto` and `flowStep_rect_eq_sweeps` beyond the build.
- Whether, numerically, the wave-to-squares share in `mix_check.py` part C matches item 5's formula. I relied on the notes' own replacement for that.

### sha256 at 40f0ed04 (unchanged at 8473a8d0)

```
c1b4fc1cc70a24947dd8bdb67bc7fe19252a967ab5a36719e4d18fa5bc26de18  .github/scripts/check_proofs.py
84a88a1a34a4284db9ba3ccd6471a64efe8ff91a9d917d79e337226c58281d95  STATUS.md
5998bdc5d5ab3e30ad5f9f60255f4e9e0ad139bcadfb116d3bad3b6e235780db  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
1734a8fd47291bb429e56451c327daaa099f81c5d41263aebcd41d12a2b2d602  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
54d20192208e89a88ba5b3ee3f8d3039fd6f1412e061e75215de87efd3f060f1  records/runs/20261112-rectangle-split/RESULTS.md
efe8107b92708a3d9debf95f00fa6087ebcd015c9b444bb0e28fa6ce25b7a0aa  records/runs/20261112-rectangle-split/axioms.log
426dc2b9bc15715e57d8d6fe46df08d6abfb1ce3bf9adc7cf38d4323ae5f8d43  records/runs/20261112-rectangle-split/build.log
6efe8c12c1f773f88343154c2657a55cf74da56f45b99479438c6a352ce6579e  records/runs/20261112-twoam-promotion/MAPPING.md
83f945f2235fbba64aca0cf7820fc151ac051e14bfe92ef7d55ad24d93911126  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
2bcfcb0b3b2f318b39991304a2e171f13a4975b23ccd26642a174082bd65ce5f  theory/conjectures/README.md
2c8ac4aaf7651b43a0c0ecc11362087e8ad29357f8e8f956ad9d2996f4c707fc  theory/formalization/LEAN.md
51f73b908eead30d68cc87febc92a7d3ec31caf4ee122f12e90466f31262bea2  theory/proofs/CLAIM-MAP.md
3374202b957b6a524b73f12262f04b02eaba6d30a6234abf889e2a4472d944f5  theory/proofs/claim-map.json
b88b0756f37047fc256470aba9515aadb76ca10777c3d19820b67531c8e60575  theory/proofs/lean/Obelisk/RectangleSplit.lean
6bef6e9610e2eafefd13f5853e474e4f2a38b04451e96f7b04e592925e15ff26  theory/proofs/lean/check/RectangleSplitAxioms.lean
237b684b0d422f9950474166a2166cd21e2ecfdd829859dd8b1c120a194371c7  theory/proofs/reproduce.sh
fdb53a5a6e0eaa45379a34a8c2e8d90ee4564e06964a5d603706c8c206d1d914  records/runs/20261112-rectangle-split/brief.md
```

REVIEW of 40f0ed04: pass with changes (findings 204 to 209)

## Review of 586a9dc5 (tracker #189)

Agent-written 2026-11-12 by starscream.

Scope:
- `theory/conjectures/C-075-a-surface-that-keeps-time.md`, checked against `Obelisk/KeepsTime.lean` and `check/KeepsTimeAxioms.lean`;
- `records/runs/20261112-keeps-time/` (brief and RESULTS);
- the lines carried into C-069, J6c, the panel brief's C-075 row, STATUS, MAPPING and the index.

Checks ran on 586a9dc5 and on a clean `git archive 08d8cd34`. The only file that differs between them is `research_contract.current-edition.json`. I did not touch the TheWall files.

### Verdict: pass with changes (findings 210 to 212)

The Lean is sound and the framing is careful throughout. There is one exactness slip in item 2, the exponent of the ends (210). The other two findings are notes on scope (211, 212).

### (1) Build and axioms

- `lake build Obelisk.KeepsTime` succeeds.
- `lake env lean check/KeepsTimeAxioms.lean` exits 0 and prints 161 entries:
  - 80 with {propext, Classical.choice, Quot.sound};
  - 62 with {propext, Quot.sound};
  - 14 with {propext};
  - 5 with no axioms.
- The environment scan finds 164 constants. The three that the report does not print are `_private…kappa.match_1.eq_1`, `…eq_2` and `…splitter`, Lean's private equation lemmas for `kappa`'s pattern match. Confirmed.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 97 differences, and the new one is `added C-075`;
  - `--citations` passes.
- The `check_proofs.py` and `reproduce.sh` changes only add the module.

### (2) Item by item

- **Definitions.**
  - `kappa a pD pX 0 m` is pD + pX at m = 0 and 0 elsewhere. This is the convention for a surface place.
  - `kappa a pD pX (t+1) m = tot (walk a pD pX t) m`. So a place of departure d ≥ 1 lands as C-042's walk after d − 1 iterations of `step`, which is the walk's state with support up to index d. Strip index 0 is the across cell (`coef` slides from `z.1.2`), and index d is the down cell.
  - `dep z = i − j`.
  - `arrT … e k s` sums over the places with `dep z = s`, so a place of departure d is recorded at step s = d, and a surface place at step 0.
  - `slide` convolves a profile with weights on ℕ.
  - `turnArr` is the generating function at u of the square's arrivals, with each corner weighted by u^dep.
- **The convention.** The convention for a surface place is stated in the assumptions line and in the limits ("A convention carries part of it"). It also matters more widely than the limits say; see 211.
- **Item 1.** `slide_injective_iff`: `slide κ` is injective exactly when κ is not identically zero. It holds on all of ℕ → ℝ, which is more than the record's "finitely many offsets" needs. Exact.
- **Item 2.**
  - `kappa_support`, `coef_outside` and `kappa_sum` hold for every real a; the sum is pD + pX.
  - `kappa_nonneg` needs 0 ≤ a ≤ 1 and pD, pX ≥ 0.
  - `kappa_ne_zero` needs pD + pX ≠ 0.
  - `kappa_sharp` holds at a = 0.
  - `kappa_ends`: at departure d = t + 1 the ends are pX(1 − a)^t and pD(1 − a)^t, so the exponent is d − 1. That is C-042 item 2's (1 − a)^(d−1). The record's "to the power of the number of steps" reads as d, since a place of departure d arrives after d steps (C-042 item 1). See 210.
- **Item 3.**
  - `step_block`, `arrT_injective` and `eq_of_arrT` need pD + pX ≠ 0 and hold for any real a.
  - `arrT_finrank`: 2·finrank = n(n + 1).
  - `arrT_not_injective` needs pD + pX = 0 and n > 0. The record's "the surface places are lost" assumes at least one cell. That is trivial and is not counted as a finding.
- **Item 4.**
  - `sum_arrT` (steps 0 to n − 1, which covers every departure) is C-069's `landing` with unit weights and shares `coef`.
  - `summed_sharp` is `addArr p` at a = 0.
  - `summed_finrank` needs pD + pX ≠ 0.
  - `summed_area_finrank` needs pD + pX = 1.
  - Exact.
- **Item 5.**
  - `arrT_sq` is for sharp casting at an even split: +½ at step D and −½ at step D + 1 on the A-cells, and −½ at D + 1 and +½ at D + 2 on the B-cells.
  - In `turning_length` the pattern is the square's, with each corner weighted by (e^{iθ})^{−dep}. That is "turning by θ for each step of departure".
  - There are two cases. When b < a (no corner on the surface) the length is 2·|sin(θ/2)|. When b = a it is √6·|sin(θ/2)|. The absolute value is present.
  - In the surface case the surface place lands whole (pD + pX = 1) on its own cell under the unit weighting, so "surface places counted whole" is right.

### (3) Vacuity

- Item 3 is not empty: it holds for every pattern once pD + pX ≠ 0, for example the even split.
- Item 5 needs a unit square, which exists from n = 3.
- Both cases of item 5 occur from n = 3: the square with a = b = 0 has a corner on the surface. The b < a case needs n ≥ 4.

### (4) Framing

- **The record.** Line 12 reads: "Whether a patch of surface keeps time in any sense the theory has not said. This record states what it would buy." Line 46 reads: "Nothing in the approved text or any other record gives a patch a clock. This record does not say the surface keeps time."
- **The plain words.**
  - "Under the medium's walk, when something arrives tells how far it came" is conditional on the walk and is C-042 item 1.
  - "A surface that kept the arrivals … would recover" is conditional.
  - "a pattern invisible to the summed landing becomes visible in proportion to how fast it changes … for a slow change at the rate of change itself" is item 5 for small θ, and it is about what one landing registers, as item 5 is. It generalises from a unit square, under sharp casting at an even split, to "a pattern invisible to the summed landing". See 212.
- **J6c, the panel row and STATUS** are all conditional ("What it would be worth if …", "would determine", "would be registered") and say "nothing says a patch keeps time".
- No sentence states as a fact that the surface keeps time.

### (5) Origin, picture, tests, corrections, limits

- **The credit** (line 16) is fair: entry 2.1 and A5 and A6 are the other session's, and C-055 item 25 is cited.
- **The picture** is accurate. For a unit square the corners' departures are D, D + 1, D + 2 and D + 1 (`dep_c0` to `dep_c3`), so there are three steps.
- **The tests.**
  - Bullet 1 is fair. Bullet 2's "For small θ that is θ" means |θ|. Fair.
  - Bullet 3 reads item 2's ends against C-042 item 2. They agree once the exponent is d − 1 (210).
- **Corrections.**
  - 1: at θ = 3π, sin(3π/2) = −1, so the formula without the absolute value gives −2. Right.
  - 2: when a = b, the cell a + 1 hears c0 (the surface place, whole), c1 (across) and c3 (down), three corners. `sum_Acell_sq` gives 2 + 2. Right.
  - 3 and 4: right.
- **The limits** are right, apart from 211.
- **Known law** is fair.
- **Carried lines.** C-069's changed parenthesis, MAPPING's changed sentence and the index row are accurate. For J6c, the panel row and STATUS, see 212.

### Findings (numbering continues from 209)

**210. Should fix. Item 2's ends: the exponent is the departure minus one.**

C-075 line 23 says "its two ends hold the across share and the down share, each times (1 − switching chance) to the power of the number of steps". `kappa_ends` gives pX(1 − a)^t and pD(1 − a)^t at departure t + 1, which is C-042 item 2's (1 − a)^(d−1). A place of departure d arrives after d steps (C-042 item 1), so "the number of steps" reads as d and is one too many.

*Correction:* "each times (1 − switching chance) to the power of one less than the departure (C-042 item 2)".

**211. Note. The surface-place convention carries more than the limits say.**

Line 47 says "The failure half of item 3 and the count in item 4 depend on that". The success half of item 3 depends on it too:
- surface places are recovered only because they land, by the convention, at step 0 with weight pD + pX (`coef_dg`);
- the count n(n + 1)/2 includes them.

*Correction:* "Item 3 (both halves) and the count in item 4 depend on that".

**212. Note. The turning result is carried beyond a unit square under sharp casting at an even split.**

Where it appears:
- The plain words (line 28): "a pattern invisible to the summed landing becomes visible in proportion to how fast it changes".
- STATUS line 30: "A pattern the summed landing cannot see would be registered in proportion to how fast it changes".
- The panel row (line 71), with the same words.
- J6c (line 133), which gives only the 2·|sin| case and drops the surface case and the casting.

Item 5 is proved for a unit-square pattern, under sharp casting at an even split. Its size is 2·|sin(θ/2)| (or √6·|sin(θ/2)| with a surface corner), which is proportional to |θ| only for small θ.

*Correction:* "a unit-square pattern, invisible to the summed landing, would be registered (sharp casting, even split) at 2·|sin(θ/2)| when it turns by θ per step: for slow turning, in proportion to how fast it changes". In J6c, add "(√6·|sin(θ/2)| for a square with a corner on the surface; sharp casting at an even split)".

### What I did not check

- The proofs of `slide_eq_zero` and `turnArr_eq` beyond the build.
- The pinned exact-fraction outputs (rerun under tracker #182).

### sha256 at 586a9dc5 (unchanged at 08d8cd34)

```
809d27d4524d43a9d0310b03cbeb597abb47f79fd87824f59f1233bcbbe2b0f5  .github/scripts/check_proofs.py
3bb89be4aedc670a8ec582a69353781966c0e1efa9c001dfa39b7ce4cd278258  STATUS.md
adda789e6b49298cb71f49ee9a6820df42b9ed2625d5415b2c242826302229f7  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
ab586e51e45fd6d576929a09a44c27bc642df3b9520013a28fee6f3c04f78adc  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
c69ab0ff87be323305f71ed140f7bd7f98e2ff1371eb36fcce801d20354e435d  records/runs/20261112-keeps-time/RESULTS.md
407d7c2146a04bceb3e9c67827d8b3905a3941a5e8bf9a6ac154a243a03ebffe  records/runs/20261112-keeps-time/axioms.log
5622ce43bb501e8f2b1cda53c0fb2e9cc38c483086e0959b4029f886222d905d  records/runs/20261112-keeps-time/build.log
b4b77717a085f2157e0bc4acf2f1d0c06f4127a25ca84fc962b3e92306f60f15  records/runs/20261112-twoam-promotion/MAPPING.md
e1695aeb424ec6f2731da3d52319928564cabb380dceb85ce4ec97c5a2789a34  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
8f7bae9daa60c743b788623c7d939f456c815618f7b39a2a5c141c5bef3aec40  theory/conjectures/C-075-a-surface-that-keeps-time.md
c5b12a7ecbb4cc9d4f8a4725bb3dc8bfb4a2a589c750c3e0f511b42082394969  theory/conjectures/README.md
767650161082cfd24861792a4bbf74ae7aa69d76cb69b65cc443c8c1e7deb62e  theory/formalization/LEAN.md
9eb0d0cf176c73c37b897fd62a75dbf9fc88a2e01f406f0eb2d410d4a18ee785  theory/proofs/CLAIM-MAP.md
ced805c0f152245be309f67e573a801ddc21c700f9d7e1ab79f1adf3ccfbe9c2  theory/proofs/claim-map.json
ebb5b1a51e27c64793c0227d315ee22b1a44bdf8a8c2fcd6c116ca51a8e5849b  theory/proofs/lean/Obelisk/KeepsTime.lean
81e3afae3bebea68386adc8f020947f71d934922f5e0be81b99b42bb1eb4d053  theory/proofs/lean/check/KeepsTimeAxioms.lean
717927975e0690d82908c5ab1f9209754e480d43eadf4749cd6b7e4ce4073881  theory/proofs/reproduce.sh
adecb7c3f30f8c81f0019acd9344e36d4a6f89f4bd1f025097bf244ec367e2fb  records/runs/20261112-keeps-time/brief.md
```

REVIEW of 586a9dc5: pass with changes (findings 210 to 212)

## Recheck of 2fbff998 and 11768be5 (tracker #186, #187)

Agent-written 2026-11-12 by starscream.

Scope: `git show 2fbff998 -- . ':!records/runs/20261111-formal-edition/review.md'` and `git show 11768be5` (one clause of C-073's first test bullet). No Lean changed.

### Verdict: pass with changes (199 to 208 closed; 209 half closed, its other half restated as 213)

**C-073**

| # | Status | The line that shows it |
|---|---|---|
| 199 | closed | C-073 line 36, at 11768be5: "Under a summed reply, above the switch, a lit resting state exists, so silence is no longer the only resting state (C-044, C-057); what small starts do in time is not proved in those records. Under the product reply, at every gain, every start below a fixed level ends silent." This matches C-044 items 4 and 5 and C-057 item 4, which are about resting states. |
| 200 | closed | Line 18: "A sending that is strong enough is returned at least as strong on a block of places, and the loop then never falls back to silence". That is `block_le_reply` together with `not_tendsto_zero`. |
| 201 | closed | STATUS line 29 and PANEL-BRIEF line 70: "Under that reply no gain would let a faint start light the cone: silence would hold … A strong enough start would not end silent". Conditional throughout. |
| 202 | closed | Line 16: "and the first half of item 5 (that a level start is not returned level), are the thought-experiment session's". |
| 203 | closed | Line 25: "For a positive c, a resting state that is nowhere negative and is not silence has some place sending at least 1/G". |

**C-071**

| # | Status | The line that shows it |
|---|---|---|
| 204 | closed | C-071 line 16: "That term is not the valve of the notes, which was measured with a rate table in continuous time, where there is no step." Line 33: "Separately, stepping both directions at once, as C-046's step does, feeds the remainder from the product part by a term in the square of the step size, exactly; stepping them in turn does not." Line 45 (correction 2): "Item 6's second-order term is a different thing … the first version of this record identified the two, wrongly". STATUS line 28 says "Separately, C-046's own step … feeds the remainder from the product part by an exact term …" and withdraws the identification. PANEL-BRIEF line 69: "Separately, stepping both directions at once feeds the remainder from the product part by an exact term in the square of the step size". "Seen numerically" is gone. |
| 205 | closed | Line 31: "for one conserving step that moves amount along the down direction only". |
| 206 | closed | Line 33: "when the directions are stepped in turn, with rates that are non-negative and connected in each direction and a small enough step". J6b (line 132), PANEL-BRIEF line 69 and STATUS line 28 carry the same condition. |
| 207 | closed | Line 29: "For any pattern whose total is not zero, the remainder after a step …". |
| 208 | closed | No correction was asked for. Every carried line keeps "on the rectangle" or "a full rectangle". |
| 209 | half closed | Line 37 now has "or the law is not a step along each direction". The limit on line 52, "For both at once the readings still converge by their own laws", is unchanged and still lacks its source (213). |

**What item 6 proves is still stated exactly.** Line 29's (c) gives the step of a product as the product of the stepped factors minus τ² times the product of the rates. The remainder sentence now carries the non-zero total.

**The new account of the notes' valve is fair to the other session.**
- "Measured with a rate table in continuous time" is `mix_check.py` part C, which builds the rate matrix L and projects L·v; there is no step.
- "Its own explanation is the product seen in a ledger of sums" is its entry 3.1 and its hand-off's section E item 4 and B6.

**213. Note (the rest of 209). The limit on line 52 still states a convergence without its source.**

C-071 line 52 says "For both at once the readings still converge by their own laws". This follows from 6(a) together with the records' convergence theorem for C-046's step, under that theorem's hypotheses. It is not restated in Lean and the line names neither.

*Correction:* "(by 6(a) with the convergence theorem of C-050 item 5 for C-046's step, under its hypotheses; not restated here)".

No correction introduced anything unproved.

**The status lines are accurate:**
- STATUS: C-069 "confirmed closed on recheck"; C-071 and C-073 "not rechecked".
- C-071's and C-073's headers: "corrections … not rechecked". They are rechecked here.
- J5h and J6b: "not yet reviewed" dropped.

### sha256 at 11768be5 (files changed by 2fbff998)

```
9807c5f4bbc4b29ca70cd93a4fdb50d416e2e9ee13e257fa25fbfc280985c513  STATUS.md
6eb358cd85a362369877754247bcd1d6be93066797d529973810750e9579b21a  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
023d89d149becda4a22b72dbc1afe07e0f3aea1f83a8edab1530c3db89071e74  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
d07f175a3a8d65b539e2c530a537c9f33c37e0d72511ba53c81d0791b1148be5  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
8b88c43ea95494a2c2e536af42b885df75066d9b89bb93959072e95ad6aac143  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
09f48aff340cc4e372c15ed8484ac7db26be87ec067a25013de2a95cbca0a31e  theory/conjectures/C-073-the-product-reply.md
```

RECHECK of 2fbff998 and 11768be5: pass with changes (findings 199 to 208 closed; 209 half closed, rest as 213)

## Review of d448c88b (tracker #190)

Agent-written 2026-11-12 by starscream. Scope:
- `theory/conjectures/C-074-out-and-back-as-a-product.md`, checked against `Obelisk/OutAndBack.lean` and `check/OutAndBackAxioms.lean`;
- `records/runs/20261112-out-and-back/` (brief, RESULTS, numerics);
- the lines carried into C-069, C-070, C-071, J6d, the panel brief's C-074 row, STATUS, MAPPING and the index.

Checks ran on d448c88b and on a clean `git archive 2baf8ae4`; the re-pin touches only `research_contract.current-edition.json`.

### Verdict: pass with changes (findings 214 and 215, both notes)

The Lean is sound. The condition on the readings, P, Q and the closed form all match the Lean exactly, and the framing is careful.

### (1) Build and axioms

- `lake build Obelisk.OutAndBack` succeeds.
- `lake env lean check/OutAndBackAxioms.lean` exits 0 with 234 entries:
  - 123 report {propext, Classical.choice, Quot.sound};
  - 44 report {propext, Quot.sound};
  - 66 report {propext};
  - 1 reports no axioms.
- The environment scan finds 234 constants, all in the report.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 98 differences, the new one being `added C-074`;
  - `--citations` passes.
- `numerics/explicit_check.py` reruns and matches its log ("… on 150 random positive patterns: True").

### (2) Item by item

- **P and Q (preamble).**
  - `cutP u v i = Dt u i − Dt v (i+1)`: the down total over the cells from i on, less the across total over the cells after i.
  - `cutQ u v i = Dt u i − Dt v i`: the down total from i on, less the across total from i on.
  - `cutP_eq`: the amount on places with down cell ≥ i and across cell ≤ i.
  - `cutQ_eq`: the amount on places with down cell ≥ i and across cell < i.
  - The record's words match all four exactly.
- **Item 1.** `prod_unique` holds for positive factors. `prod_factors_scale` gives α′ = (Σβ/Σβ′)·α and β′ = β/(Σβ/Σβ′). Exact.
- **Item 2.**
  - `Good u v`: every u_k > 0, every v_k > 0, Σu = Σv, and `cutQ u v i > 0` for 1 ≤ i < n.
  - The cut between cells i − 1 and i has "beyond" = the cells ≥ i, so "the down total over the cells beyond the cut strictly exceeds the across total over the same cells" is `cutQ i > 0`. Exact.
  - The test bullet's "the amount on the places whose stretch straddles the cut" is `cutQ_eq`: down cell ≥ i and across cell ≤ i − 1, so the stretch contains both i − 1 and i. Exact.
  - `exists_pos_iff_good`, `exists_prod_iff_good`, the recursions and `not_good_ones` (three cells, all ones; `cutQ 1 = 0`) are exact.
- **Item 3.**
  - `dnR_outBack`, `acR_outBack`, `outBack_pos`, `outBack_outBack` and `outBack_prodPat` hold for positive patterns.
  - `sub_outBack_mem_span`: what out-and-back removes is a combination of unit squares.
  - `outBack_congr` holds with no hypothesis.
- **Item 4.** `prodPat_minor`, `outBack_minor`, `log_outBack`, `prod_of_minors` (positive) and `outBack_eq_self_iff`. Exact.
- **Item 5.** `outBack_share_dn` and `outBack_share_ac` give the share forms; `shares_dn_sum` and `shares_ac_sum` give shares adding to one. Exact.
- **Item 6.** `outBack_explicit` gives dnR(i)·acR(j)/P(j) · Π_{m ∈ [j+1, i]} Q(m)/P(m). The record's "for each cut m from j + 1 to i" is the Lean's Ico (j+1) (i+1). On the surface the product is empty, leaving dn·ac/P(i). Exact.
- **Item 7.**
  - `round σ e = fitP (σ·dnR e) (σ·acR e)`.
  - `round_eq`: σ·outBack, for σ ≠ 0.
  - `readings_round`.
  - `round_iterate`: round^[k+1] e = σ^{k+1}·outBack e, for positive e.
  - `total_round_iterate`.
  - "After the first round the shape no longer changes, only the size" is `round_iterate`. Exact.

### (3) Vacuity

- Every positive pattern satisfies `Good` (`good_of_pos`).
- `not_good_ones` shows the cut condition is not implied by positivity and equal totals.
- Item 7 holds for every σ ≠ 0.

### (4) The questions asked

- **"By division alone" and "everything else is little squares".**
  - The closed form uses products of ratios of totals of the readings, with no fitting and no limit, which is what "by division alone" means in context. That is fair.
  - "Everything else about the pattern is little squares" is `sub_outBack_mem_span`. Fair.
- **"Not linear"** (line 54). The body, "It is not claimed to add", is the right strength. The bold heading "Not linear." asserts non-additivity, which is not proved. See 214.
- **The test bullet on item 7 and C-073.**
  - `round_iterate` shows that the run's size is σ^k times a fixed pattern, so whether it grows or dies is set by σ alone, whatever the start's size.
  - "No threshold of its own" is fair in the sense of C-073, which has a threshold on the size of the start. But σ = 1 is a switch between growth and decay. See 215.
- **Known law.** "Recalled, not opened: no source was opened for this record" is plain enough. The closed-form claim for triangular patterns of allowed cells is marked as recalled.
- **Framing.**
  - Line 12: "not put forward as how the cone replies"; arms told apart "chooses neither".
  - The limits: "A map on patterns, not a reply"; "Neither case is chosen".
  - Nothing is read as activation, and no held item is given a meaning.
  - J6d, the panel row and STATUS carry "nothing says the cone replies this way" and "arms told apart, which is not chosen".
- **The carried lines** are accurate:
  - C-069's added bullet;
  - C-070's limit ("shares set by the pattern's own readings … do not carry over");
  - C-071's limit ("nothing there is about time");
  - MAPPING's sentence;
  - the index row.

### Findings (numbering continues from 213)

**214. Note. The "Not linear" heading asserts what is not proved.**

C-074 line 54: "**Not linear.** The map scales with the pattern … It is not claimed to add". The body is right; the heading states non-additivity as fact.

*Correction:* "**Not claimed linear.**", or add a two-cell counterexample to the module.

**215. Note. "No threshold of its own" (line 39) should say which threshold.**

`round_iterate` gives size σ^k: there is no threshold in the size of the start, unlike C-073, but there is a switch at σ = 1.

*Correction:* "has no threshold in the size of the start: whether it grows or dies is set by the share alone, whatever the pattern".

### sha256 at d448c88b (unchanged at 2baf8ae4)

```
4cd131c5aebc393c6004975a0f47707f39145284d543238917fb939ae8195a19  .github/scripts/check_proofs.py
6f2fd685f670dbd8c051265f5b0d3d3a2e3a5077c29019ea54f4b969fc42be1a  STATUS.md
3a58997ca28a3f3723af2b8ff096efe8d74eea19403df82ef38a957f2ea1fcfa  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
184f0050dc8138580dad9f2e051d9f76ff871e6308093a527c440400b21fea9f  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
cfa23f1a05506788401ac556aafe1e0f4e730c4c7449894bdd346d45f97cbf00  records/runs/20261112-out-and-back/RESULTS.md
6868647873b926d002e305418056afc12faa5c0a933cde9d304b91b0ef4293fd  records/runs/20261112-out-and-back/axioms.log
bad0d1008c786db5394abad236c0c6aeaba863d128064e0d5a3c2e9750b6058a  records/runs/20261112-out-and-back/build.log
a16c89c5d7b16d531fae4139ec4a84889af5b62b65129268deabb1f3d768dde2  records/runs/20261112-out-and-back/numerics/explicit_check.log
a485da0aa013f87021e4ea1d84c20efb09c327bcb4c85bf436c995b5f0429bff  records/runs/20261112-out-and-back/numerics/explicit_check.py
492eccdf3fd24dfb9edfc8bdee04bc911c1cc0ff5bcb7d9065f360fd5c3c9d60  records/runs/20261112-twoam-promotion/MAPPING.md
afa1e640d18d61a868c81125b165a62e2ea25e6caa7404d2492d2584577177fe  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
7568ff3c393937eaaad154da36366fae14a80b4a41112b6e21784dc78cf3585d  theory/conjectures/C-070-the-replys-count.md
0a89402b07a20c19b3f66839463d39879ffe59799202409952c96af529db75db  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
105ae37ec3671c115d225c3a2bd1422114f072086497fd7aac316344ad8188a6  theory/conjectures/C-074-out-and-back-as-a-product.md
d58ffbc7320fd836ed0e73936bee2c88da5d1c6d71864955c03b2aa0a78417f1  theory/conjectures/README.md
6b7b932ad0d80f269f1dac5c72821bf893f884c7d0bc654b971507db9fc9ed7b  theory/formalization/LEAN.md
afd40015c5263f92a649e061e723dd773554b336729b06e1d3ce050b3925eaff  theory/proofs/CLAIM-MAP.md
c0d497c70f2f0a00908d439cb2f260d6c2fdcb8e52cbba2c946538183a3cab55  theory/proofs/claim-map.json
89acd55dae3edd6bc107450e24997e02e176d13331972b29f6dcd17ab271b9d3  theory/proofs/lean/Obelisk/OutAndBack.lean
b8bc962b342bf3024c9ceef6360a441431b1e642ac42ef7e5ad17b0affea63f2  theory/proofs/lean/check/OutAndBackAxioms.lean
7f0394f8a5a15fc000f61c387c7fbe9b0588f626d5e88772b3caf7d9e00726fe  theory/proofs/reproduce.sh
73cab4b1c3fc9127667bea81653a3da8b3e229f5d6059643761bded2daf8f309  records/runs/20261112-out-and-back/brief.md
```

REVIEW of d448c88b: pass with changes (findings 214 and 215)

## Review of 04c80c9b (tracker #188)

Agent-written 2026-11-12 by starscream. Scope:
- `theory/conjectures/C-072-the-45-wall.md`, checked against `Obelisk/TheWall.lean` and `check/TheWallAxioms.lean`;
- `records/runs/20261112-the-wall/` (brief, RESULTS);
- the lines carried into C-043, C-068, C-069, C-071, J6b2, the panel brief's C-072 row, STATUS, the "Added the same day" paragraph of MAPPING, and the index.

Checks ran on 04c80c9b and on a clean `git archive 16d9335a`; the re-pin touches only `research_contract.current-edition.json`.

### Verdict: pass with changes (finding 216, a note)

The Lean is sound, and every item matches its theorem. Two points checked out:
- the sign and content of Q match the pinned K1;
- the half-cell rate matches the pinned K3.

Item 6 is carried no further than proved, and no sentence says that arrivals add.

### (1) Build and axioms

- `lake build Obelisk.TheWall` succeeds.
- `lake env lean check/TheWallAxioms.lean` exits 0 with 298 entries:
  - 169 report {propext, Classical.choice, Quot.sound};
  - 93 report {propext, Quot.sound};
  - 33 report {propext};
  - 3 report none.
- The environment scan finds 298 constants, all in the report.
- There is no `sorry`, `admit`, `axiom`, `native_decide` or `extern`.
- On the clean archive:
  - `check_proofs.py` passes;
  - `--statements` gives 99 differences, the new one being `added C-072`;
  - `--citations` passes.

### (2) Item by item

**Item 1.**
- `dn_rate`: the rate of Dn(k) is

  [k > 0]·(p_D(k−1)·Dn(k−1) − q_D(k−1)·(Dn(k) − e(k,k))) + q_D(k)·(Dn(k+1) − e(k+1,k+1)) − [k+1 < n]·p_D(k)·Dn(k).

- In words:
  - the whole of Dn(k−1) can move forward;
  - the back flow out of cell k, and the back flow into k from k + 1, each exclude the surface amount of the moving cell.
- So "except that what sits on a surface place cannot move back to the cell before" is exact. The surface amounts that enter are those of cell k and of cell k + 1, which is "that cell and the next". The across rates do not enter.
- `ac_rate` is the mirror: a surface place cannot move *forward* along an across link, and the surface amounts that enter are those of cells k − 1 and k. "The mirror statement" is right but leaves the reader to work out which neighbour. See 216.

**Item 2.** `valve`, `netFlow_sq_mem` and `flowStep_sq_mem` hold for any rates. Exact.

**Item 3.**
- `ell_off`: ℓ = α(d) + β(a) below the surface row, for factors that are not zero.
- `ell_surf`: at a surface place, ℓ = α(k) + β(k) − Q/u.
- `Qw k`:
  - [k > 0]·(p_D(k−1)·f(k−1)·g(k) − q_D(k−1)·f(k)·g(k)) is the down link from (k−1, k), which the cut removes, net into (k, k);
  - plus [k+1 < n]·(q_A(k)·f(k)·g(k+1) − p_A(k)·f(k)·g(k)) is the across link from (k, k+1), also removed, net into (k, k).
- So Q is "the net amount the two links removed by the cut would have carried into it". The surface place is short by it, so the sign is right.
- The pinned `wall_check_output.txt` K1 reads "squares in the logarithm at the wall = −(what the removed links would have carried in) / (amount there)", with the relative gap falling with the tick size. Consistent.
- `sqDiff_ell_deep`, `sqDiff_ell_wall` and `hasDerivAt_logSq` (corners not zero). Exact.

**Item 4.**
- `Qw_rec`: −(n + 1) for 0 < k and k + 1 < n. These are exactly the cells with a wall square: cells 1 to n − 2, the second to the last but one.
- `recip_wall`, `recip_deep` and `recip_product` (n + 1).
- The pattern (d + 1)(n − a) is C-073 item 4's count up to c·s².
- Exact.

**Item 5.**
- `halfRate x y = wallRate p q p q x y / coneA x`. With coneA = 1/2 at a surface place, a surface place's rate out is doubled along each of its links. That is "sends along each of its two links at twice the rate", and it matches the hand-off's D1 and the pinned K3 ("With surface places counted as half cells").
- One profile p, q is used along both kinds of link.
- `fold`, `fold_netFlow`, `fold_flowStep`, `fold_flowRun`, `fold_run_iff`, `fold_injective` and `fold_surj_symm`. No balance condition is needed.
- Exact.

**Item 6.**
- `addArr_fold`, `addArr_flowStep` and `addArr_flowRun` hold under item 5's conditions.
- `wholeCells_not_law`: on two cells with rates one and whole cells, the pattern one unit on the first surface place breaks the one-line step with rate one.
- `twoProfiles_not_law`: on two cells with half cells, down links 1/1 and across links 2/½, it is neither the one-line step with the down profile nor with the across profile.
- The record's "fails with whole cells and every rate one, and fails in one case … whichever of the two profiles the one-line law is given" is exact.
- Correction 2's hand claim checks out. With whole cells and rates one on two cells, the kernel of the added arrivals is spanned by (1, −2, 1) on the places (0,0), (1,0), (1,1), and the generator sends it to −3 times itself. So that kernel is invariant and a linear law of another form exists. It is not in Lean, and the record says so.

**Item 7.**
- (a) `mixed_eq_quarter_s_sub_d` holds where the function is twice continuously differentiable at the point.
- (b) `wall_split` holds on the whole plane. It assumes φ has a derivative ψ in its second variable everywhere. It states: ψ has derivative zero in the first variable everywhere, and on the diagonal φ's derivative in the first variable exists and equals ψ(t, t), if and only if φ(r, h) = P(r) + P(h) + c with P differentiable.
- The record's wording matches.

### (3) Vacuity

- Wall squares exist from n = 3.
- Item 4 applies at every n ≥ 3.
- The fold applies to any rates.
- The counterexamples are explicit.

### (4) The questions asked

- **Item 6 and Will's open item.**
  - The record says item 6 is "a consequence under stated conditions only; it does not say that arrivals add" (line 12), and "Whether a patch's arrivals add is Will's open item, and this record does not touch it" (line 57).
  - The plain words are conditional ("If surface places are half cells … the added arrivals then run by a one-line law").
  - The STATUS bullet ("would then run … nothing says arrivals add"), the panel row (limits: "does not say arrivals add") and J6b2 (limits: the same, and the failing cases) carry it no further than proved.
  - "It is C-057's area weight, exactly" states that the convention equals the records' existing weight; it does not recommend it. No sentence reads as saying arrivals add or as recommending half cells.
- **Correction 5 on C-043 item 5.** "Supplies the algebra of that change of variables for functions on the plane … No theorem relates C-043's walk to it, and nothing says the difference of the two variables is time" is not too strong. Item 7(a) is exactly the algebraic identity, and the sentence disclaims the rest. C-043's added line repeats the same limits.
- **"First order only."** Items 1 to 4 are rates at one instant. The time statements made are items 5 and 6 (`fold_flowRun`, `addArr_flowRun`), which hold exactly for every run, and the limits are consistent with this. Nothing about what happens over time is asserted beyond those.
- **The 45° in the title.** The header defines the wall as the surface row, calls the name the other session's, and says nothing gives the angle a meaning. The panel row's limits repeat "Gives no meaning to the 45° angle". Consistent.
- **Known law.** It names lumpability, the method of images and d'Alembert. Harrison and Williams is marked "not opened", and the record says "No source was opened". Fair.
- **The carried lines** are accurate:
  - C-043: "does not relate this walk … not … time";
  - C-068: the same fold, for a flow;
  - C-069: the pointer;
  - C-071: "at first order both happen at the surface row and only there". Item 1's failure is exact at one instant, and item 3's is first order, so this is fair.
  - MAPPING's paragraph, which states both narrowings;
  - the index row.

### Findings

**216. Note. Item 1's "mirror statement" leaves the reader to work out which neighbour.**

C-072 line 26. For the across readings (`ac_rate`) a surface place cannot move *forward* to the next cell, and the surface amounts of the cell and *the one before* enter.

*Correction:* "The mirror statement holds for the across readings: there what sits on a surface place cannot move on to the next cell, and the surface amounts of that cell and the one before enter."

### sha256 at 04c80c9b (unchanged at 16d9335a)

```
b893a01b856ad31ec18a165dd135bca2f2a7d9bdb8dc83ba8a6c4b1073fe79dd  .github/scripts/check_proofs.py
df15d8359d93808efcdf85bff745a4b699b33f04ee21cf500076ada40cf66d1e  STATUS.md
1ea8ebb786a4049ffd5ff3dbb9fe468347eba9741af0d89d9219f029b9528cd5  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
2644438ddd3023df0ecc043a1078a682909001e426bb3fac84a1e929d2179446  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
5bdfeae22bdbc8e9b4dd50c586acc7e5b69f828d63eced4e881ccd3ac592f799  records/runs/20261112-the-wall/RESULTS.md
de65534cc8cafd2da54d9cad76b817e2363f16a66a8e95d7556b94ed5f1f6adb  records/runs/20261112-the-wall/axioms.log
dd15c6a26fe9f3f849135f2823298edc712e1dd6d07c999e8e1f50ffd4e254df  records/runs/20261112-the-wall/build.log
23033afa55c431afc7d4a0a8166c9ea30605519215fbb44bd67c6ef41e7e0e8c  records/runs/20261112-twoam-promotion/MAPPING.md
58d66c8faad0378cdb120c73001b42aa68fff714ead5e75dab5bec6d765fabaa  theory/conjectures/C-043-waves-on-the-lattice.md
b7bc23744cce3afa6b10643c37395a758ae586d0af426dad5c0f0dfbdfd10160  theory/conjectures/C-068-the-cone-folds.md
851bf2ce03c4daaf24c80c435616736ed3f557c2d91f40d43664389385f5fbeb  theory/conjectures/C-069-what-the-landing-keeps-and-destroys.md
b8dca6d50098819a3c89ce1d869d327065505adbc755802df9b1f21944ea61cf  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
258e82b18b7e6a21f66e5585561fc307a6df06ab56e9330c5ae7f6e99a32eac8  theory/conjectures/C-072-the-45-wall.md
3196b938ee105ef7d7eaa949c9724e98b46c914071e72d24f38cffaff90094f1  theory/conjectures/README.md
354540d4e89ef3168bd92d81e9e68e7ec24adffc0e2685c4d0f6f67fe96e29cb  theory/formalization/LEAN.md
62af9b2229530717d3ec03195debc7541479476c3d0bcffda8f6bfd0fedabfbc  theory/proofs/CLAIM-MAP.md
5f2adadb0e603d51e89054d830abab1c94401c90d05fd72ab695f6e615676f77  theory/proofs/claim-map.json
32628033034823fff6fc4ebb33b23ed157c9d01fb02dc13b4436e3fbaf1a5ef8  theory/proofs/lean/Obelisk/TheWall.lean
daaf1ac7dbfdc70d4d9df4e066049b719d4694bb86478373cda580567e0becf1  theory/proofs/lean/check/TheWallAxioms.lean
81de29a5c26ebea4724e8da01c73dbc14698864728957fe60572afb362156870  theory/proofs/reproduce.sh
a7ded3e2f48ce11ddd533f4a463dec5ab9d6a63e4d35a7dadef4195ef051446d  records/runs/20261112-the-wall/brief.md
```

REVIEW of 04c80c9b: pass with changes (finding 216)

## Recheck of 2256d9d3 (tracker #189, #186)

Agent-written 2026-11-12 by starscream. Scope: `git show 2256d9d3 -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 210 to 212 and note 213 closed)

| # | Status | The line that shows it |
|---|---|---|
| 210 | closed | C-075 line 23: "each times (1 − switching chance) to the power of the departure less one (C-042 item 2's factor)". The fading test bullet (line 34): "falls as (1 − switching chance) to the power of the departure less one (C-042 item 2)". |
| 211 | closed | Line 47: "Item 3, in both its halves, and the count in item 4 depend on that." |
| 212 | closed | The plain words (line 28): "for sharp casting at an even split, a unit-square pattern, which the summed landing cannot see while it holds still, is registered when it turns, with a size set by how fast: for a slow turn, the rate of turning itself". STATUS and the panel row: "For sharp casting at an even split, a little-square pattern … would be registered when it turns, with a size set by how fast". J6c: "For sharp casting at an even split, … twice the absolute sine of half the angle when none of its corners is a surface place, and the square root of six times it when one is". |
| 213 | closed | C-071 line 52: "For both at once each reading still converges, since by item 6(a) it follows C-046's step on its own index set, for which the records' convergence theorem applies under the same conditions (a consequence, not restated in Lean); but the remainder's convergence is not proved." |

No correction introduced anything unproved.

**The status lines are accurate:**
- C-075's header: "not rechecked", which this recheck now covers.
- C-071's header: "rechecked and found closed at `2fbff998`, with one note (213) applied after it".
- C-073's header.
- STATUS: C-071 and C-073 "confirmed closed on recheck", C-075 "three notes applied, not rechecked".

### Tracker #182's done-when

"Each proposed record opened or struck": MAPPING's proposed sequence lists C-068, C-069, C-070, C-071, C-072, C-073, C-074 and C-075. Each exists in `theory/conjectures/` with a Lean module, and MAPPING's "Added the same day" paragraph says "with it every record proposed below is opened and in Lean". None was struck. So the done-when is met by what the page says.

Whether the issue closes is a separate step: under the tracker protocol it closes only with its merge.

### sha256 at 2256d9d3

```
6ee2150c5afddc0154633d7fa90986654d18e315e1193eade4bb4f1447ca584d  STATUS.md
5888bbd4e2fed8f852c1808aa5473da153d33ab53b99191f53c7bb7f2f78d00b  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
e47edb290bf33e83432c2c46f84b82a11aafab3290982c22179209e66faf38a7  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
9d3e2a7cd1bf1adb78af7b38d815a1e761294fce39ee059bf60132e753c5ea7b  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
c8b68a01332d74b00a359444466ee58e6c0cba5df3b039b95632d35c986aadb8  theory/conjectures/C-073-the-product-reply.md
7bd5d91eb5b7b44ff216e0af562dba20d9dbe05bec560a7364ca4b16c6fa3cbf  theory/conjectures/C-075-a-surface-that-keeps-time.md
```

RECHECK of 2256d9d3: pass (findings 210 to 212 and note 213 closed)

## Recheck of c8e6a122 (tracker #190, #188)

Agent-written 2026-11-12 by starscream. Scope: `git show c8e6a122 -- . ':!records/runs/20261111-formal-edition/review.md'`. No Lean changed.

### Verdict: pass (findings 214, 215 and 216 closed)

| # | Status | The line that shows it |
|---|---|---|
| 214 | closed | C-074 line 54: "**Not claimed to be linear.** The map scales with the pattern (`outBack_smul`). It is not claimed to add …". |
| 215 | closed | C-074 line 39: "has no threshold in the size of the start: the total changes by the share each round, whatever the pattern, so whether it grows or falls is set by the share alone, turning at a share of one". See the check below. |
| 216 | closed | C-072 line 26: "For the across readings the mirror statement holds: there what sits on a surface place cannot move on to the next cell, the amounts at the surface places of that cell and the one before enter, and the down rates do not." See the check below. |

**215 against the Lean.**
- `total_round_iterate` gives total(round^[k] e) = σ^k·total(e).
- `round_iterate` gives round^[k+1] e = σ^{k+1}·outBack e.
- Both hold for a positive pattern and any σ ≠ 0, so "a share that is not zero" is all they need, as item 7 states.
- "The total changes by the share each round, whatever the pattern" is exact.
- "Grows or falls … turning at a share of one" is right for a positive share. For a negative σ, which the theorems allow, the total also alternates in sign. Item 7 speaks of a share, so this is not a finding.

**216 against the Lean.** `ac_rate`:

[k > 0]·(p_A(k−1)·(Ac(k−1) − e(k−1,k−1)) − q_A(k−1)·Ac(k)) − p_A(k)·(Ac(k) − e(k,k)) + q_A(k)·Ac(k+1)

- The forward flow out of cell k and the forward flow into k from k − 1 each exclude that cell's surface amount. So a surface place cannot move on to the next cell, and the surface amounts of cell k and cell k − 1 enter.
- No p_D or q_D appears.
- Exact.

**Review-status lines.** None says more than the reviews found:
- **C-074's and C-072's headers:** "corrections … not rechecked". This recheck now covers them.
- **C-075's header:** "rechecked and found closed at `2256d9d3`".
- **C-071's header:** "… with one note (213) applied after it and found closed at `2256d9d3`".
- **STATUS:**
  - C-075: "three notes applied and confirmed closed on recheck".
  - C-074: "two notes applied, not rechecked".
  - C-072: "one note applied, not rechecked".
- **Panel brief:**
  - The header says "The C-074 and C-072 rows were added after that, reviewed at `d448c88b` and `04c80c9b` and found accurate". That is right: my findings there concerned the records, not the rows.
  - It says the C-075 row was "found closed on recheck".
  - The two rows drop "Not yet independently reviewed".
- **J6d and J6b2:** they drop "not yet reviewed".

No correction introduced anything unproved, and there is nothing new.

### sha256 at c8e6a122

```
32ac6d5363dbcf858d371749019dceae4bea3033bbc86e108d927774a9c4825b  STATUS.md
c9aaffd112566fbd3d63564410a3e18d2fc0277cf9b9f7878acbddf2714b5c20  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
a200eb9ffb50d4d791f7ff36d8921f98520790ea096019a6351e8096ced0748b  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
2ee136f229fc7fda7ba254985645c68c6b3fbcbf34fcb401466dd358a4467608  theory/conjectures/C-071-sums-on-the-surface-products-in-the-bulk.md
4f46ed395e4d3e23949749777bcbc085fdc2de837b29be794e5a9702ca7c4397  theory/conjectures/C-072-the-45-wall.md
86aa11957034cc6aae32b0370d73e1905efbc36957c5d451269f070a26a2f98f  theory/conjectures/C-074-out-and-back-as-a-product.md
ed65e381d4bf85894960e1879e2adeb57df4a14e05b90c713eabc6d91f21a872  theory/conjectures/C-075-a-surface-that-keeps-time.md
```

RECHECK of c8e6a122: pass (findings 214, 215 and 216 closed)

## Review of 3c02e76c and d8524175 (tracker #200)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; not the owner. Reviewed at tip `d8524175` on `claude/session-e13cf057-20261111` (C-076 and the module committed in `3c02e76c`, re-pin `a8fb333d`, one sentence added to "Rests only" in `d8524175`). Scope:
- `theory/conjectures/C-076-a-store-that-closes-late.md`, against `Obelisk/StoreRestRise.lean` (and the `Obelisk/InteriorStore.lean` lemmas it uses) and `check/StoreRestRiseAxioms.lean`;
- `records/runs/20261113-store-rest-rise/` (brief, RESULTS, build.log, axioms.log, numerics);
- the carried lines: the C-076 row of the panel brief, row K2b of the formal statement, C-045's dated bullet, and the C-076 bullet of the STATUS notice.

### Verdict: pass with changes (findings 217 to 229; 217 to 223 are changes, 224 to 229 notes)

The Lean passes: it builds, every declaration is in the axiom report, only the three standard axioms appear, and `InteriorStore` is untouched. Each of the seven items matches its theorems hypothesis by hypothesis, with the gaps named in 221, 222 and 226. The changes concern what the prose around the items says: one test bullet reads an upper bound backwards (217); "a fixed capacity is the limit of such stores" asserts a limit nobody proved, and the limit of the laws is a share that has no rest (218); the reading of the direction as being about rests only sits in the limits, but the STATUS line answers "yes" with no qualification, and a reading taken just after a step behaves very differently (219); one test bullet cites the wrong item, and one of its three ways to count against the family cannot be decided by any reading (220); the general band leaves out a cap on the arrival rate (221); one test bullet contradicts item 5 (222); and "Where it comes from" carries a phrase the intake's own review corrected (223). Nothing says anything about rain, soil or a real record beyond why the question was asked, no law is chosen, and activation is not used.

### (1) Build, axioms, checks

- `lake build Obelisk.StoreRestRise`: `Build completed successfully (8925 jobs)`, served from the existing trace (3.7 s). To be sure it compiles afresh I also ran `lake env lean Obelisk/StoreRestRise.lean` (5.7 s): exit 0, no output, no warnings.
- The committed module and report have sha256 `98cb8d38…` and `470ade44…`, the hashes RESULTS gives for the files it built. So the committed text is the text that was built.
- `lake env lean check/StoreRestRiseAxioms.lean`: exit 0, 70 lines, byte-identical to `axioms.log`. Every line is `[propext, Classical.choice, Quot.sound]` or `[propext]`.
- I wrote my own environment scan (module index on `env.constants`; scratch only). It finds 70 constants, the same 70 names as the report, and 0 instances.
- The source has no `sorry`, `admit`, `native_decide`, `axiom` or `instance`, and no comment line begins with `import`.
- `3c02e76c~1..d8524175` adds the two Lean files and changes no existing Lean file, so no theorem statement or hypothesis was weakened.
- Fresh `git clone` of the branch at `d8524175`, in scratch:
  - `python3 .github/scripts/check_proofs.py`: PASS.
  - **`check_proofs.py --statements` is not an option of that script.** It has no argument parsing, ignores the flag and prints the same PASS. The statement check lives in `claims_register.py check --statements`. That exits 1 with 100 differences; the one new difference is `added C-076` (fingerprint `e5ec3a1f…`). At `3c02e76c~1` the same command gives 99. The pinned snapshot in `check_all.py` says 56, so the register lane was failing before this work and C-076 adds exactly the one row expected of a new record.
  - `claims_register.py check --citations`: PASS.
  - `make check`: the first suite ran 101 tests, OK. The package suite could not start because the clone has no `package/.venv`; that is the environment, not a failure.
- `python3 -I numerics/after_proof.py` was not rerun, because my own exact computation below covers the same ramp formula.

### (2) Item by item

- **Item 1** (`takenIn_eq_leak`): needs only k > 0 and a rest. Exact.
- **Item 2** (`takenIn_mono`, `takenIn_strictMono`, `takenIn_rise_le`): the hypotheses are hardening, k > 0, λ > 0 and 0 ≤ I < I′. "The share taken in at the lower rest times the extra arrivals" is (1 − r s)(I′ − I), exactly. 0 ≤ I is not spelled out, but "an arrival rate" carries it. Exact.
- **Item 3, the 0/1 band** (`rest_mem_band01`, `takenIn_band_diff`):
  - "Large enough to fill the store to the first level" is λ·s0 ≤ k·I: with nothing sent back, the open store's rest k·I/λ reaches s0. That is a fair gloss.
  - "The second being at or above zero" is `hs1 : 0 ≤ s1`.
  - "Higher" is not a hypothesis, but if s0 > s1 the hypotheses contradict each other, so nothing is lost.
  - `band_needs_nonneg` does refute the form without 0 ≤ s1. Its own conclusion does not include λ·s0 ≤ k·I, but that holds at s0 = −2 for every k·I ≥ 0 and λ > 0.
  - Exact.
- **Item 3, the general form** (`rest_mem_band`): see 221.
- **Item 4:**
  - `rampRest` is k·I·(w + s0)/(λ·w + k·I), as written in the record.
  - `ramp_rest` gives existence, uniqueness and s0 < rest < s0 + w, under λ > 0, w > 0, 0 ≤ s0 and λ·s0 < k·I. With k > 0 the last condition is "above λ·s0/k". Exact.
  - `rise_arbitrarily_small` quantifies as ∀ k, λ, ε, s0, I, I′, then ∃ r. That is the order of the record's sentence ("for every positive ε and every two arrival rates … there is a member"), so the sentence is not stronger than the theorem.
  - The member built is the ramp from the given s0 with width ε·k/(2λ). It depends on ε, k, λ and s0, not on the two rates. See 226.
- **Item 5:**
  - `takenIn_strict_of_pos` and `no_fixed_capacity` are exact, with no continuity needed.
  - `const_one_takes_nothing` holds for all k, I and λ. Exact.
  - "Whichever of the two values it takes at the jump" is `step_no_rest`, with `hval : r s0 = 0 ∨ r s0 = 1`. `jump_no_rest` is only the value-1 case.
  - "If its value at the jump is strictly between, it rests there, at one arrival rate only": see 222.
- **Item 6:**
  - `plain_takenIn` is exact.
  - `plain_fit_reproduces` fits with λ = `plainFit`·k, for any k > 0.
  - `plain_rise_pos` is exact.
  - `ramp_beats_plain` gives |intake at I0 − T0| < ε, and 0 < rise < ε·P for every pair of rests. "To within ε" is exact (the intake in fact lies in [T0, T0 + δ/2]).
  - "With the same uptake and leak": see 225.
- **Item 7** (`same_rate_same_rest`): needs Monotone r, k·I ≥ 0 and λ > 0. Exact. On "continuity is needed only for a rest to exist", see 229.

### (3) An adversarial case: a reading taken during a run, not at rest

I computed this exactly (Python fractions, plus a short Euler run; scratch only, not in Lean). Take the brief's own case: k = λ = 1, s0 = 35, w = 1/100, with the arrival rate stepped from 65 to 180.
- At rest the intake is 35.0046 at 65 and 35.0081 at 180, a rise of 0.0034, as the record says.
- Right after the step, with the store still at its old level, the intake is (1 − r(s))·180 = 96.94. It rises by 61.93, exactly the bound of item 2's third clause, and that bound is attained.
- It then relaxes to 35.008 within about 0.002 time units.

So the record's "yes" holds only for rests. A reader who takes "within a run" to mean the reading during the run gets the opposite picture: a large jump, then a fast return. The record says "A reading taken before rest is not covered by any item here", which is true, but the qualifier is not where the answer is given (219).

### Findings

**217. Change. The item 3 test bullet reads an upper bound backwards.** The sentence is "A small rise means a late, steep closing or a small leak; the two are not told apart by rests alone."
- Item 3 proves rise ≤ λ·(s1 − s0)/k. A small rise does not imply a thin band or a small leak. Under item 2's bound (1 − r s)(I′ − I), the rise is small whenever the step in arrival rate is small, or the lower rest sends nearly everything back, whatever the band's width. The plain member (a band of width 1 from 0) gives as small a rise as one likes between close rates.
- What item 3 licenses is the contrapositive: a measured rise R between two rates above λ·s0/k forces λ·(s1 − s0)/k ≥ R.
- The preceding sentence ("Item 3 turns a measured rise into a statement about the store … the rise between two rates is at most the leak across the stretch") is right as far as it goes. But it applies only to members whose share is nothing up to one level and everything from another.
- **Accept:** "Item 3 turns a measured rise into a statement about the store, for a member whose share sent back is nothing up to one level and everything from a second: the leak across the stretch between them, over the uptake, is at least the rise measured between any two arrival rates large enough to fill the store to the first level. A small rise is compatible with a late, steep closing, but does not show one: a small step in the arrival rate, or a rest that sends nearly everything back, also gives a small rise."

**218. Change. "A fixed capacity is the limit of such stores and is not one of them" asserts a limit nobody proved, and the obvious limit is the wrong object.**
- The sentence appears in the record's plain-words paragraph. The same sentence, or one close to it, is in the panel brief's C-076 row ("A fixed capacity is the limit of such stores, not one of them"), in the STATUS bullet ("so a fixed capacity is the limit of such stores and not one of them") and in RESULTS ("only a limit of the family").
- As w → 0 the ramp laws tend to the share that jumps at s0. By item 5 that share has no rest at any rate above λ·s0/k, so the limit of the stores is not a store with a fixed capacity.
- What does tend to a fixed capacity is the rest curve. By the `rampRest` formula, the intake λ·I·(w + s0)/(λ·w + k·I) tends to λ·s0/k for each I > λ·s0/k. That limit is not stated in Lean.
- What is proved is weaker: the infimum of the rise over members is 0 and is not attained.
- Correction 4 ("Proved here in this sense: the rise can be made smaller than any positive amount and is never nothing. No statement about convergence of the laws themselves is made.") is the right caveat. But it calls a statement about infimum and attainment a sense of "limit", and the plain words never point to it.
- **Accept**, in the record, the panel brief and STATUS: "No member has a fixed capacity, but members come as close to one as one likes." Correction 4: "… said of such stores that 'a fixed capacity is its limit'. What is proved is narrower: the rise can be made smaller than any positive amount and is never nothing while anything is taken in (items 4 and 5). Nothing is proved about a limit of the laws, whose limit, a share that jumps, has no rest (item 5), or of their rest curves."

**219. Change. The reading of the direction should sit where the answer is given, not only in the limits.**
- The direction (ledger `dec-20261113-measurement-proposals-go-ahead-pasted`, quoted there) asks about "an arbitrarily small within-run rise as rain steps up".
- `d8524175` added a good sentence under "Rests only": "this record reads that as the rest reached at each step". But the header paragraph states the question as "an arbitrarily small rise as the arrival rate steps up" with no qualifier.
- The STATUS bullet answers Will directly: "Your question whether C-045's wider family can give an arbitrarily small rise: yes."
- Section (3) shows that the answer depends on the reading. For readings taken during the run before rest, the record's "yes" does not apply, and under the same ramp the intake right after a step rises by up to item 2's bound.
- The record claims nothing about runs between rests, apart from the pointer to C-045 item 2. That pointer is fair: `store_globally_attracting` needs only hardening, k·I ≥ 0, λ > 0 and an existing rest.
- **Accept**, in the header paragraph, after "as the arrival rate steps up": "(read here as the rest reached at each step; see 'Rests only')". In STATUS: "Your question whether C-045's wider family can give an arbitrarily small rise, read as the rise between the rests reached at each step: yes. A reading taken before rest is not covered."

**220. Change. The first test bullet cites the wrong item for the plain member, and one of its three ways to count against the family cannot be decided by any reading.**
- (a) "counts against the plain member (item 6)". The theorem that does that work, `ramp_beats_plain`, is about a ramp. What counts against the plain member is `plain_fit_reproduces` with `plain_rise_pos`: fitted at the base, the plain member predicts one definite rise. Any measured rise other than that one counts against it, not only a small one.
- (b) "What would count against the whole family on such a record is a rise of exactly nothing with something still taken in (item 5)". By item 4, a rise smaller than any given positive amount is inside the family, so no reading of finite precision can tell "exactly nothing" from "small". The other two ways (a rest curve that falls, and two different rests at the same rate) can be decided beyond a stated precision. This one cannot.
- **Accept:** "A rise of the rate taken in at rest, measured across arrival rates, that is smaller than the plain member fitted at the base predicts counts against that member (item 6: fitted at one rate, it predicts one definite rise); however small, it does not by itself count against the family (item 4). What would count against the whole family on such a record is a rest curve that falls (item 2), or two different rests at the same arrival rate (item 7). A rise of exactly nothing with something still taken in is excluded too (item 5), but by item 4 no reading of finite precision can tell it from a small rise."

**221. Change. "A form with the share at most a below and at least b above is proved as well" leaves out two conditions, one of which caps the arrival rate.**
- `rest_mem_band` assumes λ·s0 ≤ k(1 − a)·I and k(1 − b)·I ≤ λ·s1. When b < 1 the second condition is an upper bound on the arrival rate, I ≤ λ·s1/(k(1 − b)). So the general band holds only on a window of arrival rates, not at every rate large enough.
- In the 0/1 case the second condition becomes 0 ≤ λ·s1, which is where "at or above zero" comes from. Saying so would explain correction 1.
- "Proved as well" is fair only with the conditions given.
- **Accept:** "A form with the share at most a up to the first level and at least b from the second is proved as well, at every arrival rate I with λ·s0 ≤ k(1 − a)·I and k(1 − b)·I ≤ λ·s1. The second condition is a cap on the arrival rate when b is below one, and it is the condition 0 ≤ s1 when b is one. This form uses neither that the share never falls nor that it is continuous."

**222. Change. The jump: one test bullet contradicts item 5, and the picture says more than item 5.**
- (a) "Item 5's last sentence is a caution for numerical work: a share with a jump has no rest to converge to." Item 5's last sentence says the opposite: with an intermediate value at the jump, the share does rest there, at one rate. Item 5 also covers only a jump from nothing to everything, at rates above λ·s0/k. At lower rates such a share rests at k·I/λ, in its open part.
- (b) The picture says "a lid that snaps shut at one level has no resting level at all". The module's own picture adds "(unless its value at the snap point is chosen to balance one single arrival rate)", and the record's picture drops that.
- (c) "It rests there, at one arrival rate only". The "only" is `step_rest`. The "rests there" half (at I = λ·s0/(k(1 − c)), s0 is a rest, and that rate is above λ·s0/k) is the one-line converse, which is not stated in Lean. It is true, but the record cites `step_rest` as if it covered both halves.
- (d) "Above that level's capacity" means I > λ·s0/k. "Capacity" is not defined in the record.
- **Accept:** for (a), "Item 5's jump sentences are a caution for numerical work: a share that jumps from nothing to everything has, at arrival rates above λ·s0/k, no rest to converge to, except at the single rate that balances an intermediate value at the jump." For (b), "… has no resting level at all under arrivals above its capacity, unless its value at the snap balances one single arrival rate." For (c), add "(that it does rest there at that rate is immediate from the store law; `step_rest` gives the 'only')". For (d), "at any arrival rate above λ·s0/k".

**223. Change. "Where it comes from" carries a phrase the intake's own review corrected.**
- The sentence is "A worker session tested that curve on a public record of rain applied to plots and found a rise far below it". The intake's corrections, under its section 2, point 2, say: "'far below the formula's' holds for the medians only: the range of the second reading reaches 0.62", and "about a fifth" becomes "between about a tenth and a fifth".
- This is why the question was asked, so it is in scope. But it should carry the corrected wording, not the uncorrected one.
- **Accept:** "… and, on the medians, found a rise well below it (between about a tenth and a fifth of it with the second run's lower intake removed; tracker #197; …; held, not adopted)". A shorter alternative: "found a rise below it on the medians".

**224. Note. "No member holds" and "one rest" each say slightly more than item 7.**
- (a) "If the same arrival rate, applied twice, is answered differently and both readings are at rest, no member of the family holds, whatever its shape." Item 7 is about one member with fixed k and λ. The intake's reviewed wording for the real gap is "a sign against 'these plateaus are rests of one unchanged store'", and "a change in the plot between runs is another reading". **Accept:** "… no single member of the family, with the same uptake, leak and share at both times, holds, whatever its shape."
- (b) K2b, C-045's dated bullet and STATUS say "the same arrival rate has one rest". Item 7 proves at most one; without continuity there may be none (item 5). **Accept:** "the same arrival rate has at most one rest", or "never two rests".

**225. Note. "With the same uptake and leak" is true but empty, and the panel brief's "a great deal more" is not proved.**
- `ramp_beats_plain` holds for any positive k and λ, and P depends only on the fitted level. So the ramp can share the fitted plain member's uptake and leak, but nothing depends on that. **Accept:** "a member of item 4's kind, with any positive uptake and leak (those of the fitted plain member among them), that …".
- The panel brief's C-076 row says "The plain law says a great deal more." P is positive but can itself be small. **Accept:** "The plain law, fitted at one arrival rate, predicts one definite rise."

**226. Note. Item 4's last sentence is exact, but the plain words use a stronger reading that is true and not stated.**
- "Settles at nearly the same intake at every arrival rate above its capacity" uses one member for all pairs of rates. That follows from `takenIn_band_diff`, `ramp_rest` and `takenIn_strict_of_pos` for a fixed ramp, with every pairwise rise in (0, λ·w/k), but no single theorem states it.
- **Accept:** add to item 4: "The member is the ramp from s0 of width ε·k/(2λ); it does not depend on the two rates, and by item 3 one such ramp gives a rise below ε between every two rates above λ·s0/k."

**227. Note. The plain-words opening drops item 2's upper bound and the exception at zero intake.**
- "does not predict how much more a place takes in when arrivals come faster, only that it is more." Item 2 also gives an upper bound, and "more" fails where nothing is taken in.
- "A store that sends little back until it is nearly full" is wider than what is proved: the ramp sends nothing back.
- **Accept:** "… only that it is more while anything is taken in, and by no more than the extra arrivals times the share taken in. A store that sends nothing back until it is nearly full …"

**228. Note. The "Known law" paragraph is flagged, but its claims read as facts.**
- "A store that fills freely and then shuts is the shape of a threshold or bucket model in hydrology and of precursor-mediated uptake in surface science; neither was opened for this record. No source was opened for this record."
- The flag is there twice, but "is the shape of" states the resemblance as a fact. In the same commit range the Langmuir note was held for want of a checked source.
- **Accept:** "From memory, not checked against any source: a store that fills freely and then shuts resembles threshold or bucket models in hydrology and precursor-mediated uptake in surface science. No source was opened for this record, and neither resemblance is verified."

**229. Note. Small points.**
- (a) "The proofs, the corrections to the brief and the comparison in item 6 are the theorist's" could be read as Will's. **Accept:** "are the theory subagent's (alpha-trion's)".
- (b) Item 7, "continuity is needed only for a rest to exist": continuity is sufficient for a rest, not necessary (item 5's intermediate jump rests at one rate). **Accept:** "continuity is used only to show that a rest exists."
- (c) The record's picture speaks of "rain rate" and "harder rain". **Accept:** "arrival rate", "harder arrivals", as the module's picture does, so that the picture is not read as being about the plots.
- (d) RESULTS.md "Not done" says no step was added to `reproduce.sh` and C-045 is not updated. `3c02e76c` did both, in the lead's hand. **Accept:** a dated line under "Not done" saying so.

### What I did not check

- I did not run `theory/proofs/reproduce.sh` in full, or build the core root.
- I did not rerun `numerics/before_brief.py` or `after_proof.py`. My own exact computation covers the ramp formula and the step case.
- I opened no hydrology or surface-science source.
- I did not check the CLAIM-MAP and LEAN.md counts ("69 in all", "92 axiom reports") beyond `check_proofs.py` passing.
- The docs lanes of `check_all.py` were UNAVAILABLE in the clone (no node modules). The register lane fails, but it failed before this work (see (1)).

### sha256 at d8524175

```
a9be911e843d22f3874a513c7ca18629ab1a89593cd81c19ea7f478856a5286d  theory/conjectures/C-076-a-store-that-closes-late.md
98cb8d380da074a210575f605aff672a3ae949324c7fb60fea31c082371ac0b6  theory/proofs/lean/Obelisk/StoreRestRise.lean
470ade446c8c6b02476d11b376080ecdd15ac52ad88b58721af952ac28241f70  theory/proofs/lean/check/StoreRestRiseAxioms.lean
4567843bd36e0ca92769b74982b8e385cd7325011edcc5c795243d53212c906d  records/runs/20261113-store-rest-rise/RESULTS.md
8228b551cadc40cf01467003d27e7b46cd81abeb1ed2ec3d7f59e0d8773b4af0  theory/conjectures/C-045-the-interiors-store.md
3e1bd15ff654bd61ed36bab22f70e4fc7860e8a0226b14ab65a4f510d38cad46  STATUS.md
dc6605e55f04b1c0f5a2d5a02f42251eb4bf1839fee4e436fbdb8a9a3c3ed6de  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
7bec87bf8136d4478ce4102d6d6ac30d0afd5717981bc849e78588c7a8e71eb8  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
```

REVIEW of 3c02e76c and d8524175: pass with changes (13 findings, 217 to 229)

## Review of 8f9b9596 (tracker #202) and recheck of 531dd28a (tracker #200)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; not the owner. Reviewed at tip `a0ca6bad` on `claude/session-e13cf057-20261111` (C-077, the module, the run folder and the carried lines in `8f9b9596`; the re-pin in `a0ca6bad`). The working-tree files equal the commit (no tracked changes). Scope:
- `theory/conjectures/C-077-a-share-that-hears-the-arrival.md`, against `Obelisk/ArrivalShare.lean` and the `StoreRestRise` / `InteriorStore` lemmas it uses, and `check/ArrivalShareAxioms.lean`;
- `records/runs/20261113-arrival-share/` (brief, RESULTS, build.log, axioms.log, numerics), against the draft (proposal B in `records/runs/20261113-surface-store-hooks/PROPOSALS.md`) and its review (P6, P7, P8, P12 to P15);
- the carried lines: the C-077 row of the panel brief, row K2c of the formal statement, C-045's dated bullet, the clause added to C-076's limits, the two STATUS bullets, the index row, the thirtieth count notes in CLAIM-MAP.md and LEAN.md, and the claim-map entry;
- part B: findings 217 to 229 against `531dd28a`, and that nothing since has undone them.

### Verdict

- **A (C-077 at `8f9b9596`): pass with changes (findings 230 to 239; 230 to 233 are changes, 234 to 239 notes).** The Lean passes on every count asked. Items 1 to 6 match their theorems, and item 5's and item 6's numbers are right digit for digit. The changes are about prose. Correction 4 presents a stronger hypothesis as a weaker one, and that hypothesis fails at the very moment item 1 is about (230). The plain words, STATUS and the panel brief drop both qualifiers that make "no share hearing only the store can" true (231). "C-045 item 2 and C-076 apply to it" needs the mix held fixed (232). "Where it comes from" drops the qualifier the draft's review (P8) put on the encyclopedia observation, and the draft carried (233). Nothing says any real system's share hears the arrival. Nothing is offered as an account of the rain test or the encyclopedia pilot. No law is chosen, activation is not used, and no meaning is given to anything the owner holds.
- **B (`531dd28a`): all thirteen findings, 217 to 229, closed.** Every accepted wording is in place, nothing in `8f9b9596` undid any of them, and 218's and 219's replacements are in all three places asked. Only bookkeeping follows from this: the C-076 header and the STATUS bullet still say "not rechecked", and the owner may now update them.

### (1) What I ran

- `cd theory/proofs/lean && lake build Obelisk.ArrivalShare`: `Build completed successfully (8926 jobs)`, served from the trace (6 s). I also compiled afresh with `lake env lean Obelisk/ArrivalShare.lean` (58 s wall): exit 0, no output, no warnings.
- The committed module, report, `after_proof.py`, `after_proof.log`, `build.log` and `axioms.log` have exactly the sha256 values RESULTS gives. So the committed text is the text that was built.
- `lake env lean check/ArrivalShareAxioms.lean`: exit 0, 106 lines. 72 lines are `[propext, Classical.choice, Quot.sound]` and 34 are `[propext]`, line for line the same as `axioms.log`. No `sorryAx` and no other axiom appears.
- My own environment scan (module index on `env.constants`, scratch file only) finds 106 constants. The list is identical to the 106 `#print axioms` names, including `Obelisk.StoreRestRise.takenIn.eq_1`, and there are 0 instances. The source has 17 `def` and 36 `theorem`, which makes the 53 the record states.
- `git diff 8f9b9596~1 a0ca6bad -- theory/proofs/lean` adds the two new files and changes no existing Lean file, so no statement or hypothesis was weakened. The added lines contain no `sorry`, `admit`, `native_decide`, `axiom` or `instance` (the only matches are two docstring words).
- Fresh `git clone` of the branch at `a0ca6bad`, in scratch:
  - `python3 .github/scripts/check_proofs.py`: PASS.
  - `python3 .github/scripts/claims_register.py check --statements`: exit 1, `FAIL: 101 differences (… 51 added …)`. The new difference is `added C-077 - e69837f7…`. At `b5e5641c` (the parent) the same command gives 100 differences with 50 added. So the lane was failing before, and C-077 adds exactly the one row expected of a new record. 0 statement, status or approval differences.
  - `node .github/scripts/check_research.mjs`, with the main checkout's existing `node_modules` symlinked into the scratch clone (nothing downloaded): `status: PASS`, `count: 349`. So the re-pin in `a0ca6bad` matches.
  - Adversarial inputs, in the clone only. (a) I deleted the `#print axioms` line for `capacity_flat`: `check_proofs.py` fails with "omits #print axioms for theorem …capacity_flat". (b) I appended `theorem bad_one : (1:ℝ) = 2 := by sorry`: it fails with "Incomplete proof placeholder" and the omission. Both were reverted.
- `python3 -I numerics/after_proof.py` and `before_brief.py`: output byte-identical to the committed logs.
- Counts: `theory/proofs/reproduce.sh` has 95 lines beginning `lake env lean check/` (94 at the parent), and `OUT_OF_ROOT_MODULES` in `check_proofs.py` has 71 entries. So "71 in all" and "95 lines" are right.
- By hand I checked item 5 (k = 1, λ = 49/10):
  - Under (20, 80) at s = 10 the intake is 0.85·20 + 0.4·80 = 49 = λ·10, and the pooled share is (3 + 48)/100 = 51/100.
  - Under (5880/47, 1960/141) at s = 20 the intake is 13230/141 + 588/141 = 98 = λ·20, and the pooled share is 5782/19600 = 59/200.
  - The kinds go 3/20 → 1/4 and 3/5 → 7/10.
- By hand I checked item 6 (k = λ = 1, total 2, soft fraction f). The rate is 2f − s above 1 and 2(1 − f) − s below 0. On [0, 1] it is 2f·s² − (3 − 2f)·s + 2 − 2f, with discriminant 20f² − 28f + 9 = 0 at f = 1/2 and f = 9/10. At f = 9/10 it is (3s − 1)²/5, and the other rest is 9/5. So the rest count is 1 for f < 9/10, 2 at 9/10 and 3 above, as RESULTS says.
- The adversarial case for item 1 (by hand) is the store law with r ≡ 0, k = λ = 1 and the rate stepped from 0 to 1 at t = 0. Then s = 0 before and s = 1 − e^(−t) after, so the left rate of change is 0 and the right one is 1. This is used in 230.

### (2) Item by item

- **Item 1, first sentence** (`storeOnly_share_continuousAt`): r continuous at s(t0) and s continuous at t0 are exactly the hypotheses. "Whatever the arrival rate does" is fair, because no rate enters. The parenthetical and correction 4 are the subject of 230.
- **Item 1, second sentence** (`stepShare_left`, `stepShare_right`, `stepShare_continuousAt_iff`): continuity in the store at I and at I′, plus `hs : ContinuousAt s t0`. The sentence does not restate the path's continuity; see 230. "From one value to another" is not needed (I = I′ is allowed). "Jumps between them" is carried by the two one-sided limits. Exact otherwise.
- **Item 2, first part:**
  - `storeOnly_two_rates_rest` needs k ≠ 0 and I ≠ I′. "Two different arrival rates" carries I ≠ I′, and the header's "uptake k … positive" carries k ≠ 0.
  - `storeOnly_equal_intake_zero` needs k > 0 and λ ≠ 0, both carried by the header.
  - "With nothing else assumed" is therefore right of the share, which is what it qualifies. No finding.
- **Item 2, the capacity member:**
  - `capLevel_existsUnique` (k, λ > 0; c continuous, antitone, c(0) > 0; s_c > 0; unique among all levels) is exact.
  - `capacity_rest` needs k, λ > 0, c antitone, the s_c equation, s_c > 0 and **I ≥ 0**. "At every arrival rate" leaves out I ≥ 0; see 237.
  - `capacity_flat` gives equal and positive intake at I, I′ ≥ C. Exact.
  - Correction 1's "the rest statement does not use continuity of c" is right: `capacity_rest` has no continuity hypothesis, nor c(0) > 0.
- **Item 3** (`rate_share_rest_le_one`, `rate_share_rest_unique`): k > 0, **I ≥ 0** and λ > 0. Exactly one also needs continuity and values in [0, 1], as stated. I ≥ 0 matters here: with I < 0 a never-falling share can give more than one rest. See 237.
- **Item 4:**
  - `kindRate_eq_storeRate` and `pooled_mul_total` need T > 0, as stated.
  - `pooled_continuous` has no condition on the rates, as stated.
  - `pooled_monotone` and `pooled_mem` need every Iᵢ ≥ 0 and T > 0, as stated.
  - `kindRate_rest_le_one` needs k ≥ 0, λ > 0, Iᵢ ≥ 0, T > 0 and monotone kinds.
  - `kindRate_rest_unique` adds continuity and [0, 1]. "Exactly one under continuity" leaves out [0, 1], and "C-076 apply" needs a fixed mix; see 232.
  - `kindRateUptake_eq_storeRate` is the identity only; see 232.
- **Item 5** (`pooled_reverses`): every clause is in the conjunction. "Exactly one rest under each" is existence (`r1`, `r2`) plus `kindRate_rest_le_one`, so it is exact. The two mixes have different totals (100 and 19600/141); the item does not claim otherwise.
- **Item 6** (`memory_depends_on_kind`, `memory_mixed_ninetenths`): the rest sets are exact iff statements, {2/3}, {0, 1/2, 2} and {1/3, 9/5}. "One tenth of the first" is 1/5 of 2. "Exactly one rest", "exactly 0, 1/2 and 2" and "exactly 1/3 and 9/5" are right. That the rest at 1/3 is a touching one is a docstring fact, not a Lean statement; see 236.

### (3) Findings

**230. Change. Correction 4 presents a stronger hypothesis as a weaker one, and that hypothesis fails at the step.**
- The sentence: "The draft's first statement needed the store's path to be continuous. A rate of change at the moment, under any arrival rate, is enough." The same reading appears in item 1's parenthetical ("as it is wherever the store law gives it a rate of change, under any arrival rate"), in RESULTS correction 1 ("The 'continuous path' can be supplied by the store law itself: a derivative at t0 under any rate path is enough") and in the `storeOnly_share_continuousAt_run` docstring ("stepped or not").
- A derivative at t0 (`HasDerivAt`) implies continuity at t0, so it is a stronger hypothesis than the draft's, not a relaxation of it.
- At the step moment, which is the moment item 1 is about, a path that follows the store law has two one-sided rates, k(1 − r)I − λs and k(1 − r)I′ − λs. They differ whenever k(1 − r(s(t0)))(I − I′) ≠ 0. In my case of (1) they are 0 and 1. So whenever a store-only share takes in anything, `storeOnly_share_continuousAt_run` cannot be applied at the step at all.
- At the step, continuity of the path stays an assumption. It is true of the solutions one would construct, but existence of solutions is not proved here, as the limits say.
- Item 1's second sentence also drops "along a store path continuous at that moment", which is `hs` in `stepShare_continuousAt_iff`.
- **Accept:**
  - Correction 4: "The draft's first statement assumed the store's path continuous at the moment, and that assumption stays. Where the path has a rate of change it is continuous (`storeOnly_share_continuousAt_run`). But at the step itself a path following the store law has two one-sided rates and no rate of change whenever the step changes what is taken in, so there continuity is assumed, not derived."
  - Item 1's parenthetical: "(as it is wherever it has a rate of change; at the step itself a path following the store law has none when the step changes what is taken in, and its continuity there is assumed)".
  - Item 1's second sentence: "… stepped at a moment from one value to another, along a store path continuous at that moment, with the share continuous in the store at both values, …".
  - RESULTS correction 1 and the docstring: the same correction, at the owner's choice (a docstring edit changes the module's hash).

**231. Change. The plain words and two carried lines drop both qualifiers that make "no share that hears only the store can" true.**
- The sentences:
  - The C-077 plain words: "two things that no share hearing only the store can do become possible. The share can jump the moment the arrival rate does, and a patch can take in exactly the same at rest whatever the arrival rate above a capacity."
  - STATUS: "it can jump the moment the rate is stepped, and a patch with a capacity takes in exactly the same at rest at every rate above it: neither is possible for a share that hears only the store."
  - The panel brief's C-077 row: the same two clauses, with "neither is possible for a share that hears only the store."
  - K2c: "takes in exactly the same at rest at every arrival rate above it, which no share hearing only the store does."
- Two things are wrong.
  - The jump: item 1 excludes it only for a store-only share that is continuous (K2c says so; the other three do not). A store-only share with a jump at level a does jump at the step if the store passes a at that moment.
  - The flat rest curve: what no store-only share does is take in the same *positive* amount at two rates (`storeOnly_equal_intake_zero`; C-076 item 5). The share that sends everything back takes in exactly the same, nothing, at every rate (C-076's `const_one_takes_nothing`). So the second clause, as written, is false of a store-only share.
- "Above it" (the capacity) is also ambiguous between c(0) and C = λ·s_c/k. The draft's review (P12) asked for the latter ("40 in the log, not … 60").
- **Accept**, adapted to each place: "… the share can jump the moment the arrival rate does, and a patch with a capacity can take in exactly the same positive amount at rest at every arrival rate above the level it keeps at rest; no share that hears only the store and is continuous in it can jump at the step, and none takes in the same positive amount at rest at two rates." K2c needs only "the same positive amount" and "above the level it keeps at rest".

**232. Change. Item 4's "So C-045 item 2 and C-076 apply to it" needs the mix held fixed; two smaller gaps sit in the same item.**
- The sentence: "So C-045 item 2 and C-076 apply to it: at most one rest, exactly one under continuity."
- C-045 item 2 ("larger under brighter light") and C-076 items 2 to 7 compare rests of one unchanged share at different rates. The pooled share is one unchanged share only while the kinds' rates keep their proportions, because it depends on the rates only through I_i/ΣI_j. Across mixes it is a different share.
- Items 5 and 6 are exactly that case. Read across mixes, C-076 item 7's test ("the same arrival rate, applied twice, is answered differently … no single member … holds") would count against B2 on any record whose mix changed, which is the misreading item 6's bullet warns against.
- "Exactly one under continuity" also needs every kind's share between none and all (`kindRate_rest_unique`, `h01`).
- "With kinds that add different amounts to the store when kept, the same holds with weights uptake times rate": only the identity `kindRateUptake_eq_storeRate` is proved, at uptake 1 and rate Σ kᵢIᵢ. No monotonicity, bound or rest count is stated for `pooledUptake`.
- **Accept:** "So, at one mix held fixed (every kind's rate in the same proportion to the total), C-045 item 2 and C-076 apply to it, with the total rate as the arrival rate: at most one rest, and exactly one when also every kind's share is continuous with values between none and all. Across mixes they do not: two mixes at one total rate give two pooled shares (items 5 and 6). With kinds that add different amounts to the store when kept, the law is C-045 item 2's with uptake one, at the rate Σ kᵢIᵢ, with the share weighted by uptake times rate (only this identity is proved)."

**233. Change. "Where it comes from" drops the qualifier the draft's review put on the encyclopedia observation.**
- The sentence: "in one encyclopedia's records how often an arrival was sent back varied about tenfold with who brought it".
- The hand-over (`SURFACE-TEST-PROTOCOL.md`, "An observation, mine, not a finding about the theory") says "before anything about the place is asked", on 40 articles, one random draw, one day.
- The draft's review (P8) required the consequence to be said, and PROPOSALS.md carries it: "so whether it is a property of the arrival or of where each kind arrives is not known". Without it, the sentence reads as an arrival property, that is, as support for B2.
- The surface-science half ("read at abstract depth … how much energy each arriving atom brings") is at its read depth.
- **Accept:** "in a pilot of 40 articles from one encyclopedia, how often an arrival was sent back varied about tenfold with who brought it, before anything about the place was asked, so whether that is a property of the arrival or of where each kind arrives is not known (the hand-over's own observation, not a finding)".

**234. Note. The first test bullet overstates in two words.**
- (a) "Item 1 gives the one separation that needs no rests". Nothing shows that it is the only one. **Accept:** "a separation that needs no rests".
- (b) "a pooled reading jumps under store-only laws too whenever the step changes the mix (item 4)". The pooled share is a weighted mean, so changing the weights moves it only if the kinds' shares differ at the store's level. **Accept:** "… whenever the step changes the mix and the kinds' shares differ at the store's level (from the pooled share of item 4)".
- The rest of the bullet carries P6's two cautions and point 3, marked "not formalized here", which is right.

**235. Note. Item 5's bullet: "the count has to be made kind by kind".** A "kind" is any partition (the header). A count made kind by kind protects against reversal across those kinds only, not against a finer division of any of them. "Has to" also turns a caution into a rule. **Accept:** "where kinds of arrival differ in how often they are sent back, a count pooled over them can show the opposite sign of what each kind does (item 5); counting kind by kind removes this for those kinds, not for any finer division of them."

**236. Note. Item 6's bullet, and correction 2's touching rest.**
- (a) "A difference in how a patch remembers is not by itself evidence that the patch changed." What item 6 shows is that a different count of rests can arise from the mix alone, with the patch unchanged. That shows a difference can arise without change; it does not show such a difference carries no evidence. "How a patch remembers" also reaches past rest counts: nothing is proved about stability (the limits say so), and at nine tenths one of the two rests is a touching one. **Accept:** "A different number of resting states can arise from the mix alone, with the patch unchanged, so by itself it does not show that the patch changed."
- (b) Correction 2: "It is proved here with the exact rest sets: … one of them a rest at which the store's rate of change touches zero without changing sign." The rest sets are proved; the touching is a hand fact in a docstring ((3s − 1)²/5 on [0, 1]). **Accept:** add "(the touching is by hand: on [0, 1] the rate is (3s − 1)²/5)".

**237. Note. Arrival rates at or above zero.** `capacity_rest` and `rate_share_rest_le_one` / `rate_share_rest_unique` assume I ≥ 0, and item 3 is false without it. The header says only "arrival rates fixed numbers the patch does not change". Item 4 says "with every rate at or above zero" explicitly, so the omission in items 2 and 3 reads as if it were not needed. **Accept:** in the header, "arrival rates fixed numbers at or above zero that the patch does not change".

**238. Note. "Known law" repeats the pattern of 228.** "That averaging shares by rates can reverse a comparison that holds within every kind is Simpson's paradox" carries no flag. "A patch that keeps at most a fixed amount per unit time is the shape of an infiltration capacity in soil physics …" states the resemblance as a fact before "neither resemblance is verified". The soil likeness is also the one P9 asked the draft to drop from its body. It is acceptable here only as a flagged resemblance. **Accept:** "From memory, not checked against any source: averaging shares by rates so that a comparison holding within every kind reverses is the pattern known as Simpson's paradox; a patch that keeps at most a fixed amount per unit time resembles an infiltration capacity in soil physics and a saturating service rate in queues. No source was opened for this record, and none of these is verified."

**239. Note. The claim-map entry points to the wrong run folder and date.** `theory/proofs/claim-map.json`, `Obelisk/ArrivalShare.lean`: "Registered 2026-11-11 under tracker #202" and "Results are in records/runs/20261111-formal-edition/". The module was registered 2026-11-13 (UTC), and its results are in `records/runs/20261113-arrival-share/`. The `Obelisk/StoreRestRise.lean` entry, from `3c02e76c`, has the same two copy errors (it should name `records/runs/20261113-store-rest-rise/`). That is outside 217 to 229 but in the same lane. **Accept:** correct both entries.

No other findings for A. The index row, C-045's dated bullet ("a fixed capacity becomes possible" is right), the clause in C-076's limits ("where a fixed capacity is a member"), the second STATUS bullet, and the thirtieth notes in CLAIM-MAP.md and LEAN.md (71 and 95, checked) are accurate.

### (4) Recheck of 531dd28a (findings 217 to 229)

Each line is checked in C-076 at `a0ca6bad`; `8f9b9596` changed only line 55 of C-076, the clause for C-077.
- **217 closed.** Line 37 is the accepted wording verbatim ("… is at least the rise measured between any two arrival rates … A small rise is compatible with a late, steep closing, but does not show one …").
- **218 closed, in all three places.**
  - Record, plain words, line 32: "No member has a fixed capacity, but members come as close to one as one likes."
  - Correction 4, line 46: the accepted text verbatim.
  - Panel brief C-076 row: "No member has a fixed capacity, but members come as close to one as one likes."
  - STATUS: "no member has a fixed capacity, though members come as close to one as one likes."
  - RESULTS (store-rest-rise) keeps its two "only a limit" phrases, with a dated note beneath saying what is proved instead. That is acceptable for a run record.
- **219 closed.**
  - Header, line 12: "(read here as the rest reached at each step; see "Rests only")".
  - STATUS: "read as the rise between the rests reached at each step: yes. A reading taken before rest is not covered, and is very different: … jumps by about 62 …". The added figure matches my section (3) of that review (61.93).
- **220 closed.** Line 36 is the accepted wording verbatim.
- **221 closed.** Line 26 carries both conditions, the cap, the case b = 1, and "uses neither that the share never falls nor that it is continuous".
- **222 closed.**
  - (a) Line 39 verbatim.
  - (b) The picture, line 18: "… has no resting level at all under arrivals above its capacity, unless its value at the snap balances one single arrival rate."
  - (c) Item 5 carries "(that it does rest there at that rate is immediate from the store law; `step_rest` gives the "only")".
  - (d) Item 5 says "at any arrival rate above λ·s0/k".
- **223 closed.** Line 16: "on the medians, found a rise well below it (between about a tenth and a fifth of it with the second run's lower intake removed; …; held, not adopted)".
- **224 closed.**
  - (a) Line 38: "no single member of the family, with the same uptake, leak and share at both times, holds".
  - (b) "At most one rest" is in K2b, in C-045's bullet (line 33) and in STATUS.
- **225 closed.** Item 6: "with any positive uptake and leak (those of the fitted plain member among them)". Panel brief: "The plain law, fitted at one arrival rate, predicts one definite rise."
- **226 closed.** Item 4 ends with the accepted sentence.
- **227 closed.** Line 32: "only that it is more while anything is taken in, and by no more than the extra arrivals times the share taken in. A store that sends nothing back …"
- **228 closed.** Line 60 is the accepted wording verbatim.
- **229 closed.**
  - (a) "the theory subagent's (alpha-trion's)".
  - (b) Item 7: "continuity is used only to show that a rest exists".
  - (c) The picture speaks of arrival rate and harder arrivals; no "rain rate" remains.
  - (d) RESULTS carries the dated line under "Not done".

What remains is bookkeeping only. The C-076 header ("the corrections are in this version and have not been rechecked"), the STATUS bullet ("not rechecked") and the panel brief ("not rechecked") can now say rechecked and closed.

### What I did not check

- I did not run `theory/proofs/reproduce.sh` in full, build the core root or any other out-of-root module, or run `make check`.
- I did not rebuild `StoreRestRise` for part B. Its Lean is unchanged since my last review (`git diff 3c02e76c a0ca6bad -- theory/proofs/lean/Obelisk/StoreRestRise.lean` is empty).
- I opened no source for Simpson's paradox, soil physics, queues or surface science, and no hand-over file beyond the passage cited in 233.
- I did not check the 572 and 882 counts in the re-pin's note. `check_research.mjs` passes at 349, and those counts are not pinned.
- I did not test convergence or stability of any rest in C-077. The record claims none.

### sha256 at a0ca6bad

```
45a6a4214d4fa13c1aba08aea6dda26dc85f4f503fc5b7432495f9ca21e3ea30  theory/conjectures/C-077-a-share-that-hears-the-arrival.md
d087d6b25478de6d5865ef708e1b2c247be09396e73a2fa0cbb12659ca720d08  theory/proofs/lean/Obelisk/ArrivalShare.lean
c05d0c6fe97280d463ed36a15c467157f747c3b75c186d508a1f59bda9895b86  theory/proofs/lean/check/ArrivalShareAxioms.lean
0b4adcef4f0380ea183378cb6ab5cdac3f8bb1e9e9101ca76917a13203aad605  records/runs/20261113-arrival-share/RESULTS.md
0248288fde3d42eadd2b2b59a5d4a486ded805d8e9ee2058d0e3f01a43625de1  theory/conjectures/C-076-a-store-that-closes-late.md
9aa5cc975c6ed915ff86168478fa5cb95cfae8d70f6bad15fd0aec897e3d9c4b  theory/conjectures/C-045-the-interiors-store.md
32a6aef96cb4249f98542546bcaad9dd87364cc7622756fe55b8dca1f8848904  STATUS.md
0cd150d3319f8992977f1dda7fb8717130a4b88c1215cfe9feebf4572fc78252  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
b8e1014f7423c4f108912b8e0e87d73050776b79e9aa3f0d44fd7b2edffc8522  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
0b8ff95cb6557d264290a4b25606a343791d530ccb8cdfd38b026df95fe774a8  theory/proofs/claim-map.json
```

REVIEW of 8f9b9596 (tracker #202): pass with changes (10 findings, 230 to 239); recheck of 531dd28a (tracker #200): 217 to 229 closed

## Recheck of 04cf1716 (findings 230 to 239, tracker #202, tracker #205)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer. I am not the owner and did not write the fixes. tracker #205 (the recheck of tracker #202).

Scope: `git diff 8f9b9596 04cf1716 -- . ':!records/runs/20261111-formal-edition/review.md'`. That covers C-077, C-076, the panel brief, the formal statement, the arrival-share RESULTS, STATUS and the claim map. The research-contract re-pin in that range belongs to `a0ca6bad` and was checked in the review. I read the files in the head's working copy at `main` = `d6b238ae`, and every file named is clean against `main`. Among these paths, `git log 04cf1716..main` touches only STATUS (`d1bb5b58`, `7987bede`, `d6b238ae`), and only in its dated notices. The C-076 and C-077 bullets are byte-identical at `04cf1716` and at `main`. `Obelisk/ArrivalShare.lean` is unchanged since `8f9b9596` (sha256 `d087d6b2…`, the hash reviewed), so I did not rebuild it. Each sentence about what is proved was checked against the module's text.

### Verdict: pass with changes (230 to 239 closed; two new notes, 240 and 241, both in wording I supplied in 231 and 232)

| # | Status | The line that shows it |
|---|---|---|
| 230 | closed | C-077 correction 4 is the accepted text verbatim. It adds one sentence: the module's "stepped or not" is corrected by it, and the module is left unchanged. Item 1's parenthetical is verbatim. Item 1's second sentence now has "along a store path continuous at that moment". RESULTS has a dated note under "Not done" covering correction 1 and the docstring. Its per-statement line 36 still says "stepped or not", and the note covers that in substance (the owner's choice, as accepted). Against the Lean: `storeOnly_share_continuousAt_run` assumes `HasDerivAt s … t0` and uses only `hs.continuousAt`, and `stepShare_continuousAt_iff` takes `hs : ContinuousAt s t0`. |
| 231 | closed; see 241 | C-077's plain words (line 34), STATUS line 9, the panel brief's C-077 row (line 75) and K2c (FORMAL-STATEMENT line 144) all carry "the same positive amount" and the continuity qualifier. K2c already had "a continuous share". Against the Lean: `storeOnly_equal_intake_zero` and `capacity_flat`. |
| 232 | closed; see 240 | Item 4 (line 30) is the accepted text verbatim. Against the Lean: `kindRate_rest_le_one`, `kindRate_rest_unique` (`h01` is now stated), and `kindRateUptake_eq_storeRate` (uptake 1, rate Σ kᵢIᵢ). "Only this identity is proved" is right. |
| 233 | closed | "Where it comes from" is the accepted text verbatim. |
| 234 | closed | (a) "a separation". (b) "and the kinds' shares differ at the store's level (from the pooled share of item 4)". |
| 235 | closed | Item 5's test bullet is the accepted text verbatim. |
| 236 | closed | (a) Verbatim. (b) Correction 2 ends "(the touching is by hand: on [0, 1] the rate is (3s − 1)²/5)". |
| 237 | closed | Header: "arrival rates fixed numbers at or above zero that the patch does not change". |
| 238 | closed | "Known law" is the accepted text verbatim. |
| 239 | closed | Both claim-map entries say "Registered 2026-11-13" and name `records/runs/20261113-store-rest-rise/` and `records/runs/20261113-arrival-share/`. Both folders exist, and the file parses as JSON. |

### New, from the fixes

**240. Note. Item 4 cites item 5 for two mixes "at one total rate".**
- C-077 line 30: "Across mixes they do not: two mixes at one total rate give two pooled shares (items 5 and 6)."
- Item 5's mixes do not share a total. `mix1` totals 100, and `mix2` totals 5880/47 + 1960/141 = 19600/141, as section (2) of the review says. Only item 6 is at one total rate (2).
- **Accept:** "Across mixes they do not: two mixes give two pooled shares (items 5 and 6), even at one total rate (item 6)."

**241. Note. "Above the level it keeps at rest" can be read as the store's level.**
- C-077 uses "level" for a store level throughout: item 2 has "exactly one level s_c", and correction 1 has "once the level s_c is given".
- Above the capacity, the patch's store at rest is at s_c. Read that way, "every arrival rate above the level it keeps at rest" says I > s_c.
- What is proved (`capacity_flat`) is I, I′ ≥ C = λ·s_c/k. That differs from s_c unless k = λ.
- The phrase is in four places: C-077 line 34, STATUS line 9, the panel brief's C-077 row and K2c.
- **Accept:** in C-077, "above C, the most it takes in at rest (item 2)". In STATUS, the panel brief and K2c, "above the most it takes in at rest".

**Bookkeeping, not findings.** Now that the recheck has run, three status lines can say rechecked, with 240 and 241 open: the C-077 header ("have not been rechecked"), STATUS ("ten notes applied, not rechecked") and the panel brief header ("corrected on one sentence; not rechecked").

### What I did not check

- I ran no Lean build, because no Lean file changed. I did not run `reproduce.sh`, `make check`, `check_proofs.py`, `claims_register.py` or `check_research.mjs` at `04cf1716`.
- I did not check whether the review text committed in `04cf1716` is my draft.
- I opened no source.

### sha256 at main d6b238ae

```
196cc5d3a85c4e3681ed443eae783b64d6094c2d2d861d3548eb6c770394383a  theory/conjectures/C-077-a-share-that-hears-the-arrival.md
d087d6b25478de6d5865ef708e1b2c247be09396e73a2fa0cbb12659ca720d08  theory/proofs/lean/Obelisk/ArrivalShare.lean
83b4b7d6471b438b0c1f90e5a936fba8f2917e705f080efeb3cc5a0ae1afaa6f  records/runs/20261113-arrival-share/RESULTS.md
b2c2ce930417a994fbfeb312f269ff187804a88dfc985c7de056cd67046e94f3  theory/conjectures/C-076-a-store-that-closes-late.md
a9fe03b08a2081218a5cd2ccbf0fdf574e85e4000734c6aeb3e7d15d7db1c04e  STATUS.md
e37b4d38d6754d48ef8afc3da34934e4cfae300a26082d3ca735159df4435ea1  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
03a5fabf963b6b2957d8a17be8c504c1cdf292019b59c5f1e5558bb20f414a39  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
9e81540a64ad8a8f62076b6b71b8767fd6b1fbabb7897b39f0615615939d12bb  theory/proofs/claim-map.json
```

RECHECK: 2 open

## Recheck of the head's application of 240 and 241 (tracker #205)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer. I did not write the fixes; the head session `b7231f99` applied them. tracker #205.

**What I rechecked.** I used `git diff` and `git diff --word-diff=porcelain` against `d6b238ae` (= `main`) on four files: C-077, STATUS, the panel brief and FORMAL-STATEMENT. All four are uncommitted in the head's working copy `.claude/worktrees/head-b7231f99`, so this recheck is tied to the hashes below. I read every changed run of words. The diff holds only the two notes and the three rewritten status lines; nothing else in those files changed. `Obelisk/ArrivalShare.lean` is unchanged against `main`, so I did not rebuild it.

**Verdict: both notes closed; nothing open.**

- **240: closed.** C-077 line 30 now reads "Across mixes they do not: two mixes give two pooled shares (items 5 and 6), even at one total rate (item 6)." That is my wording verbatim.
- **241: closed, in all four places.**
  - C-077 line 34 now reads "at every arrival rate above C, the most it takes in at rest (item 2)". That is my wording verbatim.
  - `C` is defined in item 2 (line 25: "with C = λ·s_c/k … the rate kept there is the smaller of the arrival rate and C"). So "the most it takes in at rest" names `C` correctly, and "above C" claims no more than `capacity_flat` (I, I′ ≥ C).
  - STATUS line 9, the panel brief's C-077 row (line 75) and K2c (FORMAL-STATEMENT line 144) each now read "above the most it takes in at rest", verbatim.
  - The old phrase "the level it keeps at rest" no longer appears anywhere in the tree except this review.
  - The other phrase, "two mixes at one total rate", survives in one place: `records/runs/20261113-surface-store-hooks/PROPOSALS.md` line 97. That sentence is a different one, about the proposal's B2, and outside this recheck.
- **The three rewritten status lines say no more than my recheck found.** They are:
  - the C-077 header (line 12);
  - the C-077 bullet in STATUS (line 9);
  - the C-077 sentence in the panel brief's header (line 3).
  Each now says the corrections were rechecked at `04cf1716`, that all ten closed, and that the two new wording notes (240, 241) were applied 2026-11-13 by the head and are not yet rechecked. That is what my recheck of `04cf1716` found.
  - One remark, not a finding: the panel brief's header names 240 as well, although 240 touches only C-077. The header still describes the recheck accurately.

**Bookkeeping, not findings.** This recheck makes "not yet rechecked" stale in those three lines. They can now say the two notes were found closed on recheck.

**What I did not check.**
- No Lean build, since no Lean file changed.
- I did not run `check_proofs.py` for this part. I ran it for tracker #208 on the same working copy, and it passed.
- No source.
- Nothing committed: the files are uncommitted. If the committed files' hashes differ from these, recheck the lines that changed.

```
03d08f4946b41a31001d386d82675d83fc91a21fb6e2013873246d4fabe0490e  theory/conjectures/C-077-a-share-that-hears-the-arrival.md
0b63163a3a4e235cd3fa9ec87ac1c93a05957e4c8570cb07610bdf8037330b7e  STATUS.md
14c9275b61173411b7eba6d36261264941642e704c0af582bd6f3f4c17471bf0  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
f30220f6024111e4015d6fb62c799c4734a6df646e005f42b3a8640164ab4dc5  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
```

RECHECK: 0 open

## Review of C-078 (tracker #209)

Agent-written 2026-11-13 (UTC, finished 05:20Z) by starscream, independent reviewer. I did not write the record, the module or any carried line; the head session `b7231f99` opened the record and alpha-trion wrote the Lean (tracker #208). tracker #209.

**What was reviewed.** The head's working copy `.claude/worktrees/head-b7231f99`, branch `claude/head-b7231f99-20261113`, HEAD `769b09a6`, with C-078 staged and the carried lines uncommitted on top. There is no commit holding C-078, so this verdict is tied to the hashes at the end. `theory/proofs/lean/` is unchanged against `769b09a6`. Against my #208 scratch copy (`ce0de2e6…`), the module differs only in lines 6 and 12, both inside the opening `/-!` block, so the statements and proofs are the ones I reviewed and compiled under #208.

### Verdict: pass with changes

Every item and theorem name in C-078 matches the Lean, with its hypotheses. Items 1 to 4 and the plain words say no more than `surf_mono`, `low_corner_up`, `high_corner_down`, `box_into_box`, `lit_patch_rests_of_kEff` and `lit_patch_rests` state. The exact fractions are right. The limits are honest about two levels, uniqueness, lasting, constants and the missing `lake build`. Nothing is read as activation. No held item is given a meaning, and nothing is presented as adopted. The checks pass, apart from the stale claims register, which was already stale at `769b09a6`.

There are six changes:
- One of the four corrections misstates the hand-off (242).
- One exact value is attached to a bound the Lean does not use (243).
- The title and the index row drop the scale condition, and the index row's module list is not the header's (244).
- Two "records C-040 to C-077" lines were not carried (245).
- The first test bullet covers more than item 4 (246).
- One sentence misdescribes C-068 (247).

Eight notes follow. This pass is for the record's text. The Lean has still not been through `lake build`, so the gate in 252 stands.

### Findings

**242. Change. Correction 2 says the hand-off omits a condition it states.**
- C-078 line 48: "The hand-off says 'on any number of cells n ≥ 88'. That holds only with the scale tied to the number of cells. … The hand-off does not say this."
- The hand-off's N2 (line 56 at `da7178eb`) opens "For κ′ = 1". Its setting line (line 22) defines the N group by C-068's `surfF n κ' λ γ`, and C-068's `surf_eq_surfF` makes that κ′ equal to `kEff n sc κ` = sc·n·κ. So the tie is in the hand-off's hypotheses, in its own symbols.
- What the hand-off leaves unsaid is the consequence: holding κ′ at 1 on every n moves the scale off C-068's 1/4. READINESS.md (b) has the same sentence ("the hand-off does not say so"). My #208 finding 3 repeated it without checking κ′, and I correct that here. READINESS.md is outside this review.
- *Suggested, correction 2:* "2. **The scale.** The hand-off's N2 is stated for κ′ = 1, and κ′ is C-068's effective uptake sc·n·κ (`kEff`, `surf_eq_surfF`), so in its own terms 'on any number of cells n ≥ 88' is right. What it does not say is that holding κ′ at 1 on every lattice ties the scale to the number of cells and so leaves C-068's own scale: at one quarter, sc·n·κ is 22 on 88 cells, and nothing here applies."

**243. Change. Item 2's exact value belongs to a weaker bound than the one it describes.**
- C-078 line 27 says a lit cell's arrival "is at least what it would be if every other cell were dark, and that alone makes it send back 272160/29887".
- With every other cell dark, a lit cell's own surface place still answers at 9, not 9/2. The cell would then send back more than 272160/29887, by an amount that depends on n: about 9.1217 at n = 88 and 9.1077 at n = 1000 (my exact computation).
- 272160/29887 is `famBack 1 (120/7) (answer (480/11) (9/2) / 2)`. That is the value when every one of the cell's n places, its own included, answers at 9/2, and it is the bound `low_corner_up` uses: each term is at least `answer (480/11) (9/2)`, as RESULTS.md "Against the hand-off" says.
- The picture (line 20) has a related slip. "Each lit cell's places answer half its own number" reads as if a place answers 4.5. A place on a lit and a dark cell answers *to* 4.5, which gives about 35.7.
- *Suggested, item 2's second sentence:* "Each of a lit cell's places answers to at least half the cell's number, 9/2, whatever its other cell holds, so its arrival is at least that of n such places; that alone makes it send back at least 272160/29887, about 9.106, which is at least 9."
- *Suggested, picture:* "The lit patch holds itself up, because each of a lit cell's places answers to at least half the cell's own number even when its other cell is dark."

**244. Change. The title and the index row drop the scale condition, and the index row lists fewer modules than the header.**
- The title, "a resting state that is not level on every lattice of 88 cells or more", is the module title line that #208 finding 3 corrected. The module now reads "or more, the scale tied to the cell count", and the record's title should match.
- The C-078 row in `theory/conjectures/README.md` lists four modules. The header lists six. For C-068, C-076 and C-077 the index row copies the header's list exactly.
- *Suggested, title:* "# C-078 A lit patch rests: a resting state that is not level on every lattice of 88 cells or more, the scale tied to the cell count". The file name can stay.
- *Suggested, index row:* "| C-078 | A lit patch rests: a resting state that is not level on every lattice of 88 cells or more, the scale tied to the cell count | proved | — | Obelisk/LitPatchRests.lean, Obelisk/ConeFolds.lean, Obelisk/ConeWithStores.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean |"

**245. Change. Two lines that name the range of records were not carried.**
- `FORMAL-STATEMENT.md` line 207 still reads "Records: `theory/conjectures/C-040` to `C-077`", and `PANEL-BRIEF.md` line 125 still reads "Formal records: `theory/conjectures/C-040` to `C-077`".
- The C-077 commit `8f9b9596` moved both from `C-076` (`git log -S`).
- *Suggested, both lines:* "`theory/conjectures/C-040` to `C-078`".

**246. Change. The first test bullet covers more than item 4.**
- C-078 line 42: "A record showing a small bright patch at rest on a long, nearly dark surface is not, by that alone, evidence against this encoding at this gain."
- Adversarial check: a bright patch of one cell in 50, or one cell in 88 at C-068's own scale of 1/4, passes this sentence. Item 4 covers neither. At sc = 1/4 on 88 cells (κ′ = 22) the box fails: the dark cell at the high corner goes to about 0.146 (floats, mine).
- The bullet also says "C-068 item 3 said". The sentence it quotes is from C-068's test note on its item 3, not from item 3.
- *Suggested:* "- C-068's test note on its item 3 said that a resting state that varies along the surface does not, by itself, contradict an even split. Item 4 here says the same of a resting state in which at most one cell in 88 is bright and the rest are nearly dark, on lattices of every size from 88 cells, at C-068's loss and gain with the scale tied to the number of cells. Under those conditions a record showing such a patch at rest is not, by that alone, evidence against this encoding. For a larger lit fraction, or at C-068's own scale on a long surface, nothing here says either way. C-068 item 5 still holds: at gain four or less every resting state is level."

**247. Change. "It said nothing about longer surfaces" misdescribes C-068.**
- C-068 items 2, 5, 6 and 7 hold on any lattice. What it does not have is a resting state that is not level on more than four cells. Its limits mention three-cell examples from a scan that are not in Lean.
- *Suggested, line 16:* "It left open which gains above four have such states, and it showed one only on four cells (three-cell examples are in its session's scan, not in Lean)."

**248. Note. A few verbs in the plain words say more than the Lean, or suggest lasting.**
- Picture: "one round of the surface's answer raises every cell" and "lowers every cell". The Lean proves "at or above" and "at or below". In this encoding "answer" is the place law of C-049, not the surface map. The strict versions are true by the computed values, but they are not stated.
  - *Suggested:* "one round of the surface map sends no cell lower (the lit cells go up to at least 9.106)", "one round sends no cell higher", and "The surface map keeps order: a profile at least as large everywhere is sent to one at least as large everywhere."
- "Stay" can read as lasting, as "survives" did in #208 finding 4. It appears in the picture ("In it the lit cells stay between 9 and 9.3") and in the panel brief row ("the lit cells stay between 9 and 9.3 and the dark ones between 0 and 1/100").
  - *Suggested:* "lie between" in the picture. In the panel brief row: "the lit cells' patch numbers lie between 9 and 9.3 and the dark ones' between 0 and 1/100".
- Line 56, "Not shown to have two levels, and not unique", reads as asserting that the state is not unique. K5k has it right.
  - *Suggested:* "Not shown to have two levels, or to be the only resting state in the box."

**249. Note. Two precisions.**
- Items 2 and 3 give exact fractions. The Lean states only the bounds 9, 93/10 and 1/100.
  - *Suggested:* add "(exact values: RESULTS.md, recomputed in its review; the Lean states the bounds)".
- Line 60 says the record "says nothing about whether arrivals add". That is right about the theory. But the result rests on C-058's summed arrival (`arrivals_half`).
  - *Suggested:* "It uses C-058's summed arrivals as they stand, gives no meaning to any item Will is holding, says nothing about whether arrivals add (his open item), and reads nothing as activation." This is the wording C-068 uses for the same point.

**250. Note. K5k names a constant K5j does not state.**
- K5k says "At K5j's loss and gain", but the K5j row names only the gain.
- *Suggested:* "At K5j's constants (loss 120/7, gain 480/11)".

**251. Note. STATUS's "applied and rechecked" is right only with this review.**
- My #208 recheck ended "RECHECK: 3 open" (R1 to R3), and the head applied all three after it. I checked them here:
  - R1: RESULTS.md lines 153 to 155 carry my wording verbatim.
  - R2: the build record has the added bullet. It names `6eefe26c…` and the intermediate `c03362e5…`. I did not see the head's 05:00Z recompile and take it on its word. The edit that followed touched docstring lines only.
  - R3: module line 12 now has "at `da7178eb`, not on `main`".
- All three are closed.
- *Suggested, STATUS line 5:* "… reviewed: pass with changes, applied and rechecked; the recheck's last three wording points were applied after it and confirmed under tracker #209."

**252. Note. `proved` rests on a compile, not a build.**
- C-078's `status: proved` and the index row rest on `lake env lean`, which runs the kernel: mine of `c03362e5…` under #208, and the head's of `6eefe26c…`. They do not rest on `lake build`. The record says so in bold, and STATUS says so too.
- The gate before any merge: `lake build Obelisk.LitPatchRests` and `lake env lean check/LitPatchRestsAxioms.lean` must run, and the axiom lines must match `axioms.log`. If either fails, the status cannot stay `proved`.
- #208 note 7 still applies: `check_proofs.py` does not notice a dropped generated name.

**253. Note. The research-contract note describes a step not yet taken.**
- The re-pin's note ends "atCommit is set to the commit that adds it", but `atCommit` still names `8f9b9596`. A commit cannot name itself.
- The C-077 precedent set `atCommit` in a follow-up commit (`a0ca6bad`). No checker script reads `atCommit`, so nothing fails in the meantime.
- *Suggested:* in the commit that adds C-078, end the note "(349 -> 350, tracker #209); atCommit to be set in the next commit". Then set it in a follow-up, written as "Re-pinned 2026-11-13 at <hash> by the head session b7231f99 after adding theory/conjectures/C-078 (349 -> 350, tracker #209)".

**254. Note. Bookkeeping in the carried files.**
- RESULTS.md line 5 still says "nothing is committed", which has been stale since `769b09a6`. The added note has two blank lines above it and none before "## Findings".
  - *Suggested:* end the note with "This run's files were committed at `769b09a6`", and put one blank line on each side.
- The two thirty-first count notes were rewritten in place ("It has no candidate record" became "Its statements are in … C-078"). The rewrite is the same day and git keeps the earlier text, so this is acceptable.
- After this review, three lines need the review status, as was done for C-077:
  - the C-078 header ("Not yet reviewed as a record");
  - the panel brief's header;
  - the formal statement's header.

**255. Note. Tied to hashes, not a commit.**
- When the record and its carried lines are committed, compare their hashes with the list below and name the commit in the REVIEWED comment.
- Recheck only the files whose hashes differ. That will include every file a change above touches.

### The substance, checked

- **Items against the Lean.**
  - Item 1 is `surf_mono` (`0 < n`, `0 < sc`, `0 < κ`, `0 < lam`, `0 ≤ γ`).
  - Item 2 is `low_corner_up` (any `S`, `0 < n`, `kEff n sc κ = 1`).
  - Item 3 is `high_corner_down` and `box_into_box` (`88 * S.card ≤ n`).
  - Item 4's five bullets are the eight conjuncts of `lit_patch_rests_of_kEff` and `lit_patch_rests`, with `S.card = m`, `1 ≤ m` and `88 * m ≤ n`.
  - Positivity of sc and κ is not lost in items 2 and 3: the family patch needs κ > 0, and then sc·n·κ = 1 forces sc > 0.
- **The count.** 18 named declarations (one `def`, 17 theorems) and 12 generated ones (four `_proof_`, seven `_simp_`, one `eq_1`) make the 30 lines of the check file. That agrees with `axioms.log`.
- **Against C-068.**
  - At κ′ = 1 the level states are about 0.04098 and 10.7372 (floats, mine). C-078's box puts the dark cells at or below 0.01, under the middle level state, and the lit cells between 9 and 9.3, under the upper. That is consistent with C-068 item 6.
  - At gain 480/11, item 5's bound 4(1 + c)² < γ holds at c = 0.
  - The C-068 pointer says no more than item 4. It keeps "not shown to have two levels" and leaves the question of gains open.
- **Against the hand-off.** Corrections 1, 3 and 4 match lines 56 to 58 at `da7178eb` (sha256 `fbf6ac20…`, the same blob as under #208). Correction 2 does not (242). The float f* ≈ 1 in 87.2 is line 76, and the record does not repeat the hand-off's dynamic claim there ("stays lit alone").
- **Known law.** Both names, Knaster–Tarski and the sub- and super-solutions of monotone iteration, are flagged as unread at the source. The one sentence stated as fact, that an order-preserving map sending a box into itself has a fixed point in it, is what `gfpBox_spec` proves here. `gfpBox` is in C-052's module, `WholeSystem.lean`, added with C-052 (`09fb770a`), though C-052's text does not name it.
- **Activation and held items.** "Lit", "dark" and "bright" are the records' words for patch numbers, as in C-049 and C-068, and nothing is read as activation. The lit fraction is called a fraction, never a density.
  - Nothing touches the room around the cone, "approached but never reached", the 45° angle, A, or how the surface's ledger is read. The disclaimer names these items without using them.
  - Whether arrivals add: see 249.
  - Nothing is called adopted. `proved` is defined in the record. The ledger row is quoted with "typed or clicked not shown".
- **STATUS.**
  - `769b09a6` is on no branch but this one, and `main` = `neworigin/main` = `d6b238ae`. So "Nothing of it is on `main` or pushed" is right.
  - The rechecks line matches the formal-edition and margin-bridge reviews (240, 241 and B1 closed).
  - The "decided for you" list is accurate as far as it goes:
    - Ledger row 325 is byte-identical to row 325 on `claude/session-e13cf057-20261111`. `main` has 324 rows, that branch 325 and the working copy 329.
    - Row 326 records one typed line.
    - Rows 327 to 329 are the three answers recorded with "typed or clicked not shown".

### What I ran

- Read C-078 in full against `LitPatchRests.lean` and the definitions it uses:
  - `ConeFolds.lean`: `surf`, `liftB`, `patchNum`, `fam_surf`, `famBack`, `famBack_eq`, `surfF`, `surf_eq_surfF`, `fixed_of_surface`, `surface_unique`, `level_iff_patch_level`, `surf_perm`, `exK_pos`, `exLam_pos`.
  - `ConeWithStores.lean`: `coneSys`, `kEff`, `kEff_pos`.
  - `WholeSystem.lean`: `gfpBox`, `gfpBox_spec`.
  - `WholeSystemRuns.lean`: `famPatch`, `answer_mono`.
  - `CoupledMemory.lean`: `answer`, `answer_of_pos`, `answer_nonneg`.
- `diff` of the module against my #208 scratch copy, and `git diff 769b09a6 -- theory/proofs/lean` (empty).
- Exact fractions in Python `fractions`:
  - the three corner values;
  - the dark cell at f = 1/87 (0.0100427);
  - the "every other cell dark" lit value at n = 88 and n = 1000.
- Floats: the level states at κ′ = 1, and the box at κ′ = 22.
- `git show da7178eb:…/HANDOFF.md`: lines 22, 56 to 58 and 76.
- The `git diff` of every carried file. `grep` for the range lines, and `git log -S` for the C-077 precedent. The index rows of C-068, C-076 and C-077 compared with their headers.
- The ledger:
  - row counts on `main`, `claude/session-e13cf057-20261111`, `769b09a6` and the working copy;
  - a hash comparison of row 325 on both branches;
  - rows 326 to 329 read in full.
- `git branch -a --contains 769b09a6`, and `git rev-parse main neworigin/main`.
- In the working copy:
  - `python3 .github/scripts/check_proofs.py`: PASS.
  - `python3 .github/scripts/check_docs.py`: PASS (1066 documents, 25 gitignored links unavailable).
  - `node .github/scripts/check_research.mjs`: status PASS, no errors, pinnedDocuments 350 / `5a472fcb…`, as re-pinned.
  - `node --test .github/scripts/test_research.mjs`: 18 of 18 pass.
- `python3 .github/scripts/claims_register.py check` fails with "theory/CLAIMS.jsonl is stale". It fails the same way on a scratch copy of `769b09a6` (`git archive`, run with `python3 -I`), so the failure is not new. The panel brief already says the claims list has not been rebuilt.
- `grep` for `atCommit` in `.github/scripts/*.mjs` and `*.py`: no hits.

### What I did not check

- No Lean was compiled in this review: no `lake build`, and no `lake env lean` either. The module's statements and proofs are byte-identical to the version I compiled under #208, apart from two docstring lines.
- The check file as a file, `reproduce.sh` and `make check`.
- The hand-off's other items, its float f*, and whether the box's top state has two levels.
- READINESS.md (b), whose wording shares finding 242's slip.
- The tracker, which I cannot read here and did not write.
- The transcript behind the ledger rows. I read the rows as recorded.
- The history README beyond its row count.
- No source was opened for "Known law".

### sha256 of the files reviewed (working copy, 2026-11-13T05:20Z)

```
09111bd59b942db6298a725e3d74a0c0d211dcc51a3eb8da2620ca4e73593ac1  theory/conjectures/C-078-a-lit-patch-rests.md
6eefe26c15df0197d2462c506f5bf2cc2e517f8de070fed41a088cfb94c8b448  theory/proofs/lean/Obelisk/LitPatchRests.lean
2703dc790d68836dbc9bca65fcc2555d6ffc993c3638cd4f69764aada27f836c  theory/proofs/lean/check/LitPatchRestsAxioms.lean
f06011d2a9cfd8d90b0bb1c61236dfd88a3e00a95917844d7e9a78253feb085f  theory/proofs/lean/Obelisk/ConeFolds.lean
8ade5a84e1be29cd9fcafc4bf58a1aabba720d207af7258f416348b1f883e99b  theory/proofs/lean/Obelisk/ConeWithStores.lean
2dc53368f7e4ea866ac9d1299ab7e31569f22a33f25f6f15c6af87d976ff9d66  theory/proofs/lean/Obelisk/WholeSystem.lean
33ca0de143deee6f2866916572fffa5725be1c67fb58043eec72e1c63e2cc660  theory/proofs/lean/Obelisk/WholeSystemRuns.lean
3f832550299ff2bb1032e661f8d595fb3194fc162dc643dbd7a10f6004678800  theory/proofs/lean/Obelisk/CoupledMemory.lean
07a42ddc16378ccf76b435523a6a00943237c3546808ace237e1bef9494df41a  theory/conjectures/README.md
501a20802286f959d635a1c1863958daf9d4fcf2257bffd3b5436d3b76690bae  theory/conjectures/C-068-the-cone-folds.md
7416aec4dbb285943e0faa46e541afda20c1a01574169ccec220bcf49e5e243d  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
cc216d97015db3336dcd5911312166009616a1762df0604f11a4f539493e6a4e  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
c4ef585b557649be6ceeff4a820bb9c2399b033c99108da56b0a019bda9546c2  theory/proofs/claim-map.json
942319e7c1ce33cafe340283d4751943e2e4c9b465eb43e5f5837e33a50cf67f  theory/proofs/CLAIM-MAP.md
df029f544e0b2f9b3b1a3099479efc9801f57438a32fa46d57c9d56094eb77ae  theory/formalization/LEAN.md
df8cc1472b380c715725139f6f944a79d11ec6a41c7f3e43b322b36fbf4f5565  records/runs/20261113-lit-patch-rests/RESULTS.md
1a53f189d9577c873ba77a120555ab2df617aba87be6f5662f54a70187cf03e5  STATUS.md
f1331f699d8f1650bbe0b67ffcd0f3c80976f8cac997c033ee68686ea4e125a9  .github/scripts/research_contract.current-edition.json
7a1023e28297e4194a51e8aca6a9392033420b43c8020b9e674cde93a9618371  research/history/decisions.jsonl
fbf6ac200a2f02a4812be6ef1da116f2221031a309ca8dd27d51e1b865076e80  HANDOFF.md at da7178eb (git show)
```

REVIEW: pass with changes (14 findings)

## Recheck of the head's application of 242 to 255 (tracker #209)

Agent-written 2026-11-13 (UTC, finished 05:30Z) by starscream, independent reviewer. I did not write the fixes; the head session `b7231f99` applied them. tracker #209.

**What I rechecked.** The head's working copy `.claude/worktrees/head-b7231f99`, still uncommitted on top of `769b09a6`, so this recheck is tied to the hashes below. Against my list, eight files changed: C-078, the index, FORMAL-STATEMENT, PANEL-BRIEF, RESULTS.md, STATUS, the research contract, and READINESS.md (not on my list). The Lean files, C-068, both claim maps, LEAN.md and the ledger have the same hashes as before, and `git diff 769b09a6 -- theory/proofs/lean` is empty. C-078 is intent-to-add (its index blob is empty), so I read it in full against my wordings. For the other files I read `git diff 769b09a6`.

**Verdict: every change closed; the two merge-step gates stay open.**

- **242: closed.** C-078 correction 2 is my wording verbatim, with double quotes for single. READINESS.md (b) keeps its sentence and adds a dated correction that says the same: the condition is in the hand-off's hypotheses, and the unstated part is that κ′ = 1 on every lattice leaves C-068's scale. I re-read the hand-off at `da7178eb` (same sha256 `fbf6ac20…`): line 22's N-group setting is `surfF n κ' λ γ`, and line 56 opens "For κ′ = 1". The module's line 6 ("the scale tied to the cell count") is a narrowing, not the slip, and stays right.
- **243: closed.** Item 2's second sentence and the picture's "holds itself up" sentence are verbatim. I recomputed 272160/29887 ≈ 9.10630 from `famBack_eq` and `answer_of_pos` in exact fractions.
- **244: closed.** The title is verbatim. The index row's title and module list equal the header's (string comparison).
- **245: closed.** Both range lines now read "`C-040` to `C-078`".
- **246: closed.** The first test bullet is my wording verbatim.
- **247: closed.** Line 16 is verbatim.
- **248: closed.** The picture's three "map" sentences, "lie between" in the picture and in the panel row, and limits line 56 are all verbatim. "Not the same at every height" in the panel row is that brief's standing phrase for "not level" (its C-058 and C-068 rows).
- **249: closed.** Items 2 and 3 carry the exact-values parenthesis. "Recomputed in its review" is right: the #208 review's table (lines 112 to 114) has all three. I recomputed all three again here and they match. Limits line 60 is verbatim.
- **250: closed.** K5k reads "At K5j's constants (loss 120/7, gain 480/11)".
- **251: closed.** STATUS carries my sentence verbatim. "Fourteen findings" is right.
- **252: open, a merge-step gate.** Nothing here changes it: `lake build Obelisk.LitPatchRests` and the check file run as a file, with axiom lines matching `axioms.log`, before any merge. The record, STATUS and the panel row's limits still say the build has not run.
- **253: closed for the working copy.** The note ends "(349 -> 350, tracker #209); atCommit to be set in the next commit". `atCommit` still names `8f9b9596`, as it must until a commit exists. The follow-up commit that sets it is a merge step and goes with 252 and 255.
- **254: closed.** The RESULTS.md note ends "This run's files were committed at `769b09a6`", with one blank line on each side (checked with `sed -n l`). I confirmed that `769b09a6` carries RESULTS.md. All three review-status lines (C-078 header, panel brief header, formal statement header) now name the review and say "not yet rechecked".
- **255: open, a merge-step gate.** Compare the committed hashes with the list below, recheck only files that differ, and name the commit in the REVIEWED comment.

**Nothing new says more than the Lean.** Every applied line names the same hypotheses as `low_corner_up`, `high_corner_down`, `box_into_box`, `lit_patch_rests` and `lit_patch_rests_of_kEff`. Those hypotheses are 1 ≤ m, 88·m ≤ n and sc·n·κ = 1, at loss 120/7 and gain 480/11. The one value the Lean does not state is the picture's "at least 9.106", since `num_low` states only ≥ 9. It is a correct computed bound, it is my own 248 wording, and item 2 says the Lean states only the bounds. Adversarial pass: I looked for "at least one" or "at most one in 88" dropped in any carried line (C-078, the index, K5k, the panel row, STATUS) and found none. No line asserts uniqueness, two levels or lasting.

**Optional, not counted.** The picture's last sentence still has "The dark cells stay down". It is the twin of "holds itself up", a mechanism and not a claim about lasting, and the limits rule lasting out. I missed it in 248. If the head wants every "stay" gone: "The dark cells' numbers are small, because …".

**Bookkeeping, not findings.** This recheck makes "not yet rechecked" stale in four lines: the C-078 header, the panel brief header, the FORMAL-STATEMENT header, and the STATUS bullet ("the corrections are not yet rechecked"). Each can now say the corrections were found closed on recheck (tracker #209), with the build and the commit still to come.

**What I ran.**
- `shasum -a 256` on every file in my list plus READINESS.md and the history README.
- `git diff 769b09a6` on the seven changed tracked files, and `git diff 769b09a6 -- theory/proofs/lean` (empty).
- `git show da7178eb:…/HANDOFF.md`, lines 22 and 56.
- Exact fractions in `python3 -I`: the three corner values, and sc·n·κ = 22 at sc = 1/4, n = 88, κ = 1.
- `python3 .github/scripts/check_docs.py`: PASS, exit 0 (1066 documents, 25 gitignored links unavailable).
- `node .github/scripts/check_research.mjs`: status PASS, 0 errors, pinnedDocuments 350 / `5a472fcb…`.
- `node --test .github/scripts/test_research.mjs`: 18 of 18 pass.
- `python3 .github/scripts/check_proofs.py`: PASS.
- `python3 .github/scripts/claims_register.py check`: fails with "theory/CLAIMS.jsonl is stale", the same pre-existing failure as at `769b09a6`.

**What I did not check.**
- No Lean compiled: no `lake build` and no `lake env lean`, as the brief says. The module's hash is unchanged.
- The tracker.
- READINESS.md beyond section (b)'s wording point.
- The history README's change, which no finding touched.
- Nothing is committed.

```
9c3f5786ff4aa0f89352396a9290e50d9984c649d58a846638df0e3a1bde21d3  theory/conjectures/C-078-a-lit-patch-rests.md
1ec0d9a96293639c5c545434a6942040d9759fc9385bf953a4e989e12bf4737c  theory/conjectures/README.md
df063049149c3b482a1a13b2aa6ed902feba4ebdbc578ca1c9b8c95ee2be8730  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
30114954421aa475e68b017039462b95ffd856a88d3cd24e1d6dfd04e9b1ba63  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
0ec969dcf2906eec8c6fd1a5d16b5fb4e11e1e07b7bf25b311b49e205587eaaf  records/runs/20261113-lit-patch-rests/RESULTS.md
8509d18307d17f623f76b04d13fa97f8fc323eedb0923ab39d96a173e280aaaa  STATUS.md
ee3a205250dd4270b0f2ccba81bc9a2b1094c95e850dcc4dfd733649cce30749  .github/scripts/research_contract.current-edition.json
142c61646e23906a44ece39dd424ca84aebb7d95846ba23de72113a0e135a993  records/runs/20261113-head-readiness/READINESS.md
6eefe26c15df0197d2462c506f5bf2cc2e517f8de070fed41a088cfb94c8b448  theory/proofs/lean/Obelisk/LitPatchRests.lean (unchanged)
2703dc790d68836dbc9bca65fcc2555d6ffc993c3638cd4f69764aada27f836c  theory/proofs/lean/check/LitPatchRestsAxioms.lean (unchanged)
```

RECHECK: 2 open

## Merge-gate recheck before the push (tracker #209, #210)

Agent-written 2026-11-13 (UTC, finished about 06:10Z) by starscream, independent reviewer; owner of none of this. Reviewed at commit `2b8f299a` on `claude/head-b7231f99-20261113` (working copy clean; `main` is `d6b238ae`). Read-only apart from this section; no Lean compiled. tracker #209, #210.

**Verdict: pass with changes (2 findings, 256 and 257). Gate 255 is closed; 252 is still a merge gate.**

**Part 1, gate 255: the committed files against my last recheck's hashes.**
- Five files differ, as the brief says. The other five match: the index, the lit-patch RESULTS.md, READINESS.md, the Lean module and its check file. For C-078, FORMAL-STATEMENT, PANEL-BRIEF and STATUS I reversed, on the committed text, the head's two scripted edits made after my recheck (head transcript lines 2019 and 2235). That gives back exactly the sha256 I recorded for all four, so those two edits are the whole change. The contract's only change is `f7dd5954`.
- FORMAL-STATEMENT header: "and corrected; not yet rechecked" became "corrected, and found closed on recheck". Pass.
- PANEL-BRIEF header: the same change. Pass.
- STATUS bullet: the same change, with "fourteen findings" kept. Pass. Its next sentence still says the module has not been built with `lake build` and its axiom file has not been run as a file (252).
- C-078 line 12: "the corrections are applied and not yet rechecked" became "the corrections were found closed on recheck (tracker #209); the full Lean build is still to run before a merge". Pass.
- C-078 line 20: my optional wording is applied verbatim. Pass.
- Research contract: `atCommit` moves from `8f9b9596` to `568519f7`, and the note's last entry now reads "at 568519f7", in the same form as the entries before it. At HEAD, `check_research.mjs` passes with 350 pinned documents and sha256 `5a472fcb…`. No Markdown outside the run folders was added after `568519f7`, so the pin holds at HEAD. Pass.
- C-078 line 60, the dated note, checked against ledger row 345 and the worker transcript (line 2012 at 05:01:35Z, answering the next-step box at line 1988, which repeats the question and both button labels offered since line 1664). The time, question, answer, ledger id and "typed or clicked not shown" are all right. `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, `theory/CLAIMS.jsonl` and `theory/formalization/RULES.md` are unchanged since `main`, so the answer is not carried into the approved text. The same edit also deleted "(his open item)" from the sentence before the note, which the brief did not list: **finding 256**.
- 255: closed.
- 252: open and unchanged. I did not check it, because the build is running.

**Part 2.**
- (a) C-072's dated note, against `cone_step_creates` and `cone_sweep_le` (HiddenInformation) and `arrow_cone_le` (ArrowRate).
  - Bullet 1 states `cone_step_creates`'s hypotheses exactly: item 5's conditions; an unfolding that is the product of a positive profile with itself; not at rest under the one-line law; a nonzero step; a positive next unfolding. No sign condition on the rates is stated, and none is assumed. "A positive product" is equivalent here, because unfoldings are symmetric.
  - Bullet 3 states `arrow_cone_le`'s hypotheses exactly: p and q nonnegative, and a positive cone pattern.
  - The scope sentence is right: item 5's conditions, the adding surface's measure, one flat slice. The result round the axis is marked as floats, not Lean.
  - Will's typed word is cited as typed (row 344). The later block is cited as a paste in another assistant's voice (row 347). Nothing is stated as a law or an adoption, and the approved text is unchanged.
  - Bullet 2 drops one hypothesis of `cone_sweep_le`: **finding 257**.
- (b) The count notes: pass.
  - `OUT_OF_ROOT_MODULES` in `check_proofs.py` has 77 entries at HEAD (72 at `568519f7`), including the five modules named.
  - `reproduce.sh` has 101 lines matching `^lake env lean check/` (96 at `568519f7`), with one build step and one axiom report for each of the five.
  - `claim-map.json` has inventory and added-files entries for all five and for their check files. `Obelisk.lean` imports none of them.
  - "Two of them" is right for the C-072 note (HiddenInformation and ArrowRate). The thirty-second note is identical in LEAN.md and CLAIM-MAP.md.
- (c) Ledger rows 326 to 347. A script checked each row against its cited transcript line (message id, timestamp, quote). I checked each kind against the transcript's own markers: `<pasted_content>` tags, the next-step box's question and button labels, and the queued-message record.
  - 326: pass. One typed line, with its angle brackets noted. The rest equals the prompt rendered in session `e13cf057` (line 16011) apart from a final newline, as the row says.
  - 327: pass. Equal to the first button's label.
  - 328: pass. The text the Commit action sends; whether clicked or typed is not shown.
  - 329: pass. Equal to the first button's label.
  - 330: pass. Typed text before and after one tagged paste; each of the three quotes is exact.
  - 331: pass. A paste, with nothing outside the tags.
  - 332 to 342: pass. Typed; no paste tags; no buttons were offered before any of them.
  - 343: pass. Equal to the only button's label.
  - 344: pass. Typed, as a queued mid-turn message of human origin. It answers the worker's question of 04:02Z, which the row paraphrases fairly.
  - 345: pass. Equal to the first button's label, and the other button is named correctly.
  - 346: pass. A file reference plus one tagged paste, recorded as a paste in another assistant's voice; the transcript shows no click of the button offered. Every phrase the row attributes to the block is in it.
  - 347: pass. One tagged paste with nothing outside it, recorded as a paste in another assistant's voice, not as his ruling. The row's unquoted "commuting" paraphrases the block's "commutative".
  - Coverage: the worker transcript has exactly 17 messages of human origin (16 turns and one queued message). Rows 331 to 347 are those 17, one row each. Pass.

**Finding 256 (minor; fix before the push).** C-078 line 60. The edit deleted "(his open item)" and says the item "was his open item when this record was written". Two things there are not so.
- The answer came at 05:01Z, before the record was written (05:09Z, head transcript line 1676). So the item had already been answered when the record was written, though its writer did not know.
- Every other page still lists the item as open: FORMAL-STATEMENT J6 ("Open, his"), section 7 of the panel brief ("all open, and his"), C-068 line 58 and C-072 line 57. Read on its own, C-078 now treats the item as off his list, and that is his to say.

The fix, which leaves the quoted question and answer as they are:
- Restore "(his open item)" after "says nothing about whether arrivals add".
- In the note, replace "whether arrivals add was his open item when this record was written; at 05:01Z" with "at 05:01Z, before this record was written and without its writer knowing,".
- Replace "The answer is not carried into the approved text," with "The answer is not carried into the approved text or into the pages that list his open items (FORMAL-STATEMENT J6),".

**Finding 257 (minor; fix before the push).** C-072's note, second bullet. `cone_sweep_le` also assumes that the cone pattern is nonnegative at every place (`hv : ∀ x, 0 ≤ v x`), but the bullet names only the step table. Fix: "The sequential sweep never raises it for a pattern that is nonnegative at every place, when the one-line step table is nonnegative (`cone_sweep_le`)."

**Optional, not counted.**
- The note's "does not meet it written as the all-at-once step" needs some pattern that meets bullet 1's hypotheses, because `cone_step_creates` is conditional. The Lean witness is `two_cell_instance` (two cells, every rate one, step 1/10). Citing it after `cone_step_creates` would make the sentence stand on its own.
- `arrow_cone` is the theorem that names `dShared` as the derivative along the law; `arrow_cone_le` states only the inequality.

**Self-correction.** My last recheck said that "the panel row's limits still say the build has not run". They do not: the panel brief's C-078 row does not mention the build. The record does (lines 12 and 54), and so does STATUS.

**Bookkeeping, not findings.**
- Once the Lean build and the axiom file have run, C-078 lines 12 and 54 and the STATUS bullet need an update or a dated note. Otherwise the pushed text will say the build has not run.
- STATUS's top notice (05:10Z) says nothing of this session is on `main` or pushed, and it does not mention the #203 merge (`e4803873`) or `2b8f299a`. It needs a new notice with the push.
- The #203 run folder's RESULTS.md says the answer about adding "is recorded as a click". The ledger is more careful: typed or clicked not shown. That run folder is outside this recheck.

**What I ran.**
- `shasum -a 256` on the ten files, at HEAD and in the working copy.
- `git diff 769b09a6 HEAD` and `git diff 568519f7 f7dd5954` on the changed files.
- A script that reverses the head's two post-recheck edits on the committed text and compares the sha256.
- Scripts reading both transcripts: messages, queued messages and next-step boxes.
- `check_proofs.py`: PASS. `check_docs.py`: exit 0. `check_research.mjs`: PASS (350 / `5a472fcb…`). `node --test test_research.mjs`: 18 of 18 pass.
- The out-of-root list and the `reproduce.sh` count, by script.

**What I did not check.**
- No Lean was compiled (a build is running, and `.lake` was left alone). So 252, and the build and axiom reports of the five #203 modules, are not checked by me.
- The #203 run folder beyond the three theorems the C-072 note cites, and the other #203 modules.
- The tracker.
- The history README's row count.
- `make check`.

RECHECK: 3 open

## Recheck of every item applied and not rechecked (tracker #211; tracker #210, #209, #167, #173, #180, #181, #165, #160)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer, for the head session `b7231f99`. I wrote none of the fixes. tracker #211. Reviewed at commit `7c7d7fef` (branch `claude/head-b7231f99-20261113`, equal to `main`). No Lean compiled.

**Scope.** The merge-gate recheck above ends "RECHECK: 3 open" (252, 256, 257). I also searched the earlier sections for findings applied after a recheck with no later recheck on file: 89 and 90 (raised in the recheck of `ac70eed9`), 127 and 128 (`aa132a21`), 166 (`dbad4780`), 174 (`d2cb5a9d`), and 8 and 12 (partly open in the first recheck). 66 to 68 are closed on file (Part B of the `0b8715ed` recheck), and I confirmed the closing text is unchanged. 19 is closed on file (review of `55092362`), and with it the residue of 4.

**Verdict: pass with changes.** Every item is closed except 89, where the wording applied (my own, in 89) is still wrong in lattice terms: new finding 258.

- **252: closed, on the record, not by my build.** At `7c7d7fef`, `records/runs/20261113-head-integration/reproduce.log` shows `Built Obelisk.LitPatchRests` and the axiom report `check/LitPatchRestsAxioms.lean`. Its 30 lines equal `records/runs/20261113-lit-patch-rests/axioms.log` (diff empty). Across the whole log, every axiom line names only `propext`, `Classical.choice` and `Quot.sound`, and there is no `sorryAx` and no error line. No Lean file changed between `2b8f299a` (where it ran) and `7c7d7fef`. C-078 lines 12 and 54 and the new STATUS notice now say the build ran. The 05:10Z notice's "It has not yet been built" (STATUS line 13) is dated and is overtaken by the notice above it.
- **256: closed.** C-078 line 60 restores "(his open item)". It has "at 05:01Z, before this record was written and without its writer knowing," and "not carried into the approved text or into the pages that list his open items (FORMAL-STATEMENT J6)", all verbatim.
- **257: closed.** C-072 line 65 is verbatim: "for a pattern that is nonnegative at every place, when the one-line step table is nonnegative (`cone_sweep_le`)".
- **90: closed.**
  - K5b (FORMAL-STATEMENT line 149) now says C-052 keeps K1's store and E2's surface line and departs from J2 in three ways: the share is not fixed, the answer need not have a falling ratio, and instead the answers are bounded and never decreasing and the patches harden. That is my correction in sentence form.
  - "E2's surface line" in place of my "E1's second half" is right: C-052 item 6 proves C-040's surface line at every patch.
  - Question 8 of the panel brief now says "if patches only harden and places never answer less when more comes back".
- **127: closed.** C-059's second test bullet now reads "where the pattern the round trip returns most strongly sits … on the band nearest A". It points to C-062 for where the lit state sits, and that matches C-062 as STATUS line 52 states it.
- **128: closed.** C-059 line 45: "the leading pattern moves to the band at A late", verbatim.
- **166: closed.** "whatever the rates, so long as every place moves" is verbatim in C-066 line 30, PANEL-BRIEF line 64 and STATUS line 56.
- **174: closed.** STATUS line 57 and PANEL-BRIEF line 65 both read "for sharp casting at an even split with every place keeping the same share, the threshold rises to two over the square of that share". That is my wording, with "two over t²" spelled out.
- **8: closed.** C-041 line 36 ties influence to the medium ("whether landing amounts to influence, depends on the medium (C-042)"). Line 41 marks item 4, both which places light a point and the area, as following from the definitions.
- **12: closed.** W-095's binding now names "The surface — open conjecture" with the em dash, as the heading has it (`CURRENT-POSITION.md` line 261).
- **66 to 68: closed on file, text unchanged.** J5a (line 122), H6b (line 103), and the panel brief's C-051 row (line 52) still carry the Part B wording.
- **89: not closed; new finding 258 replaces it.**

**258. Should fix (C-054, first test bullet; replaces 89). A share at the end sites vanishes under sharp casting too, so the bullet still cannot tell the media apart. My wording in 89 had the same fault.**

C-054 line 38 says:
- "measured as a share of everything sent, a share that stays at the very top and the very rim however finely the surface is divided is the mark of sharp casting";
- and that under the walk "what reaches the two end sites stays bounded while the total sent grows with the lattice, so its share vanishes too".

On the lattice of item 4 there are n(n+1)/2 places, each sending pD + pX. Under sharp casting the site at A receives pX·n (`latticeArrival_A_sharp`). Its share of everything sent is 2pX/((pD + pX)(n + 1)), which also vanishes as the lattice is refined. In the continuum the share at a point is zero for every medium. What separates the media is the amount at an end site measured against the average a site receives, (pD + pX)·n/2:
- under sharp casting that ratio is 2pX/(pD + pX) at A and 2pD/(pD + pX) at the rim, fixed and positive when 0 < p < 1;
- under the walk with switching a > 0 it is at most 2pX/(a(pD + pX)n) at A (`latticeArrival_A_bounded`), and so tends to zero.

89 also asked for "(with 0 < p < 1)", which the applied text drops. By item 4, sharp casting leaves nothing at A when p = 1 and nothing at the rim when p = 0.

*Fix:* replace the bullet's text after "from where arrivals fall along one direction:" with: "measured against the average a surface site receives (everything sent divided by the number of sites), an amount at the very top and at the very rim that stays a fixed multiple of that average however finely the surface is divided is the mark of sharp casting with some share going each way (0 < p < 1). An amount there that becomes a vanishing multiple of the average does not single out even smearing: under C-042's own walk with any switching, what reaches the two end sites stays bounded while the average grows with the lattice (item 4)."

**New, a note (not counted).** STATUS line 2 and `INTEGRATION.md` finding 1 say "101 axiom reports". `reproduce.sh` has 100 `axiom-report:` steps and one `dependency-audit:` step (`check/RuledOutBasesAudit.lean`). That makes 101 lines beginning `lake env lean check/`, which is how the C-072-era count notes state it. "100 axiom reports and one dependency audit" would be exact.

**Stale phrases, for the head (the recheck is on file).**
- STATUS line 38, C-051: "three further notes on the lines carrying it into other pages, applied, not rechecked". Closed at the Part B recheck of `0b8715ed`; it can say "and three further notes, confirmed closed on recheck".
- FORMAL-STATEMENT line 3: "K5b's description of its assumptions was then corrected, not rechecked". It can say "corrected, and found closed on recheck (tracker #211)".
- C-048 line 43: "Not yet independently reviewed at the time of writing." It was reviewed at `55092362` (finding 27) and rechecked at `13bbce4b` (Part B of the review of `8ee78de7`: 24 to 28 closed).
- Phrases that say a note was "applied after it" without saying it was rechecked, where a recheck is now on file:
  - C-057 header (114 and 115, closed at `2ba73454`);
  - C-062 header and STATUS line 52 (145 and 146, closed at `9a6cfedf`);
  - C-063 header (157, closed at `7d62e095`);
  - C-068 header (192, closed at `aa298e5d`);
  - C-059 header and STATUS line 49 (127 and 128), C-066 header (166), C-067 header and STATUS line 57 (174), all closed here;
  - the panel brief header's three "added after it" clauses for C-062, C-066 and C-067.
- C-054's header ("one further note on the first test bullet applied after it") is accurate. It needs changing only once 258 is fixed and rechecked.

**What I did not check.**
- No Lean compiled; 252 rests on the committed log.
- The rest of `reproduce.log` beyond the axiom lines and LitPatchRests' build line.
- Any finding not named above. The other findings of this file I took as closed by the rechecks on file.
- The tracker.

```
90a8edd4bfaf71dafe906f91c58ef392036300a2c500bd4930c4c588f71a2b5b  theory/conjectures/C-078-a-lit-patch-rests.md
90bc11fc70adf7421bd6e779bcbbd4d322d73232824e34647533e8e217230428  theory/conjectures/C-072-the-45-wall.md
bd000b04eeb262b8d009a6f4603f29007f46fd4f0299032747c5f6a6302f5a32  theory/conjectures/C-054-where-the-cast-lands.md
e8de0a3a261ee3d10c3b88700dff680ee9e2ac3aa2aeedae6196d6b36cbb6185  theory/conjectures/C-059-round-the-axis.md
fdb18acf5335a734018362da6a117c4227b2f5b452907ea985c16ee8f12cb047  theory/conjectures/C-066-the-cone-with-its-stores-in-continuous-time.md
e8afab607971dae82b3ef78a4bdba169eb7a9e2b25bfc94885e8ccc41d5ca99b  theory/conjectures/C-067-the-switch-for-any-medium.md
11f1a2d831eba4ec1a157db9540ddf9c2353bd17b9be7ebc7dbc17daa3a0d116  theory/conjectures/C-041-the-cast.md
a8e1aa9166e59debc481ebbe3e8fa1c565e8a64167e16ff943be091442192002  theory/conjectures/C-048-a-wave-that-carries-a-field.md
67134ffe44d389154376e621675af25ad8f5c0c8bd3c013949b56304368c45b8  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
bef037c7c62dfd6e0274735a2c46cc47df2bf64bb10c9cd84ff875447b013406  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
35f32a9016946e86a7e3fb695a0a7a1ea5877d61a78347d658dc388b71149c73  STATUS.md
6f3b25f745cf1bfde48673739985fb909d2b24d46d30f112922acdedcfd1910a  theory/APPROVALS.jsonl
1da989120daa223dfd1c503eb41fe53f324ccd93c898c43c6f7d00291ad5474d  records/runs/20261113-head-integration/reproduce.log
```

RECHECK: 1 open (258)
