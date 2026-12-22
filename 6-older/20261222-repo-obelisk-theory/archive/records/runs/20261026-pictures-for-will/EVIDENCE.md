# Evidence for Will's remaining pictures, kept apart by source (tracker #36)

```text
owner: alpha-trion (subagent of the "Obelisk head" session)   reviewer: starscream   tracker: #36
branch: claude/obelisk-head-handover-a8d468 at a3c8a32 (main = 779d15c; W-031 is on this branch only)
status: evidence assembly only. No recommendation, no new claim, nothing adopted. No Lean was built
  for this file; Lean status is read from the modules and from the run records' axiom reports.
the questions themselves: written by the head in QUESTIONS.md (not here).
```

## 0. How to read this file

Each picture has four blocks, always in this order: **What Will agreed** (his recorded words, verbatim, with the APPROVALS key and date; where an entry's "scope" text is the recorder's reading rather than Will's words, that is said), **What research found** (results with run paths and section numbers, and each record's review status), **What the carriers currently say** (`theory/CURRENT-POSITION.md`, `theory/formalization/RULES.md`, `theory/CLAIMS.jsonl`, with line numbers at a3c8a32, and where a carrier is stale against a ruling), **What Lean has checked** (declaration names and module, or "nothing"). A short **Standing facts** block closes each section. Disagreements between records are marked **FLAG**.

**Names.** The package and the 2026-10-23 onward records say *tent*, *sector*, *sweep*. The carriers say *shadow*, *sector*, *Minkowski*, *fin*. The tent is the carriers' shadow ("The tent is the package's older 'shadow' (same region, conv(K ∪ {p}))", `records/runs/20261023-flow-tent-default/RESULTS.md` §1); the sweep is the Minkowski sweep (`theory/proofs/lean/Obelisk/WeekFacts.lean` header: "tent = `shadowOf`, sector = `Sec`, Minkowski sweep = `sweep`"). In Lean the tent is `shadowOf` / `shadowCl`, the sector `Sec` / `sectorCl`, the sweep `sweep`.

**Review status of the research records cited** (all on main 779d15c unless said):

| record | tracker | review |
|---|---|---|
| `records/runs/20261024-identifiability-scope/SCOPE.md` | #22 | starscream pass with changes, R1–R6 applied (`review.md`; SCOPE "Review and errata") |
| `records/runs/20261025-ident-test-v4/RESULTS.md` | #29 | starscream pass with changes, R1–R4 applied; "No outcome or headline number moved" (`review.md`) |
| `records/runs/20261026-attraction-map/PACKET.md` | #30 | starscream set review pass with changes, F1–F8, F10 applied (`records/runs/20261026-research-packet-review/review.md`, `errata-applied.md`) |
| `records/runs/20261026-lean-proofs/PACKET.md` | #31 | same set review, F1–F8 applied. **Despite the folder name it contains no Lean** ("No Lean; the statements above are suggestions", §5) |
| `records/runs/20261026-activation-speed/PACKET.md` | #32 | same set review, F1–F4 applied |
| `records/runs/20261022-schreiber-reading/PACKET.md` | #15 | starscream pass with changes 2026-10-23 (`records/runs/20261023-research-packet-review/review.md`) |
| `records/runs/20261022-shadow-vs-minkowski/PACKET.md` | #17 | same review, pass with changes; later-result note from #31 appended |
| `records/runs/20261023-members-or-rules/PACKET.md` | #18 | same review, pass with changes |
| `records/runs/20261023-measurement-from-a/PACKET.md` | #19 | same review, pass with changes |
| `records/runs/20261023-where-cells-go/PACKET.md` | #20 | same review, pass with changes; later-results note from #30/#31 appended |
| `records/runs/20261023-flow-tent-default/RESULTS.md` | #21 | starscream pass with changes |
| `records/runs/20261025-flow-test-rerun/RESULTS.md` | #28 | starscream pass with changes; overall answer "yes" |
| `records/runs/20261024-sources-flows/RESULTS.md` | #25 | starscream pass with changes |
| `records/runs/20261024-lean-week-facts/RESULTS.md` | #23 | starscream pass with changes |

**Cross-cutting flags** (each is repeated in the section it bears on):

- **FLAG X1.** Will's answer to the identifiability scope's first question, "yes i want that measured" (2026-10-24), is recorded only as relayed in run briefs (`records/runs/20261024-ident-protocol/brief.md` line 13; `records/runs/20261025-ident-test-v4/brief.md` line 13). It is not in `theory/APPROVALS.jsonl` (W-030 is followed directly by W-031). The ident-protocol review (`records/runs/20261024-ident-protocol/review.md` line 72) marks it "relayed and not yet recorded".
- **FLAG X2 (resolved by review finding 10).** W-030's recorded verbatim is "okay agreed". Everything else in its entry (speed law an unmade choice, activation off, says nothing about H1) is the recorder's scope text, built from the lead's recommendation that Will agreed to; the recommendation text is in the takeover session's transcript (review finding 5). W-031's verbatim field ("Keep the tent as the working default; let a test on real motion decide the drawing.") is the message Will sent (human-origin message, row 944, per the review). Its wording differs from the option as offered ("keep the tent as the working default with the others alongside it, and let a test on real motion decide"), so it is not option text copied by the recorder. Whether he typed it or picked a suggested reply is not recorded; either way it is his message and may be quoted as his.
- **FLAG X3.** The carriers' candidate field for the drawing is "shadow, sector, Minkowski, fin" (`CURRENT-POSITION.md` line 271; `RULES.md` line 139; TC-020 D6). W-030, W-031, the package and every 2026-10-23-onward record work with three (tent, sector, sweep). No Will ruling drops the fin; #17 F6 says fins "were not evaluated (#10 settled them as failing the straight-pull property)".
- **FLAG X4.** Neither W-030 nor W-031 is reflected in any carrier, by design (both entries: "no theory carrier changes"). The carriers therefore say nothing about the declared motion, the speed laws, the tent as a testing default, or identifiability.
- **FLAG X5.** `theory/CLAIMS.jsonl` CL-166 (approved) still reads "The hull, shadow and reach rules are **candidates**". The row `exterior-links` in `theory/proofs/claim-map.json` has status `conditional` (not approved), and its summary reads "Hull and shadow are dominance-respecting candidates, not selected drawing rules. ... The reach candidate is not dominance-respecting, and the cylinder drawing separates zero departure from zero interior share." Both are stale against W-028 (hull dropped as the L3 candidate) and against TC-020's field (no "reach" in it). `RULES.md` E3 (line 139) carries the TC-020 note; CL-166 and the claim-map row do not.
- **FLAG X6.** `WeekFacts.lean` is built only through `theory/proofs/reproduce.sh` (lines 86–88); `theory/proofs/lean/Obelisk.lean` imports none of `Obelisk.Cells`, `Obelisk.CellRules` and `Obelisk.WeekFacts`. At a3c8a32 `theory/proofs/claim-map.json` had no WeekFacts row (review F6 of #23). **Update at the branch tip (recheck R9):** commit 0e1140e (tracker #33, on this branch, not on main 779d15c) registers WeekFacts in `claim-map.json` (a `week-facts` entry; 52 mentions) and `CLAIM-MAP.md`, and adds WeekFacts §7 (see (e)); its axiom report has 62 declarations, kernel axioms only (`records/runs/20261026-lean-registration/RESULTS.md`, `week-facts-axioms-report.txt`). #33's review (`records/runs/20261026-lean-registration/review.md`, pass with changes, 6 findings) has a required F1: the new `week-facts` entry fails the repository's proof-structure checker (`check_proofs.py`: status string outside its allowed vocabulary; JSON summary not verbatim in `CLAIM-MAP.md`). That erratum is not applied at this tip, and `Obelisk.lean` is unchanged by #33.

---

## (a) May the test use how fast cells move, or only which way they go? (scope question 3; the clock arm against the route arm of #29)

### What Will agreed

- **Scope question 3 itself: nothing yet.** The question (`records/runs/20261024-identifiability-scope/SCOPE.md` §6 item 3): "May the test use how fast cells move, or only which way they go? ... Speed depends on the rule for how fast cells move, which you have left as our declared choice."
- Scope question 1, 2026-10-24: "yes i want that measured" (relayed in `records/runs/20261024-ident-protocol/brief.md` line 13; not in APPROVALS, **FLAG X1**).
- **W-030** (2026-10-24), verbatim: "okay agreed", to "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" The entry's scope (recorder's text, **FLAG X2**): "the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices".
  - The recommendation's wording, not Will's (the lead's 2026-10-24 recommendation that came with the question, as quoted in this run's `review.md`; the ellipsis is the review's): "Two choices ride inside the rule and should stay explicit rather than defaulted: how fast a cell moves … and whether activation enters at all". Will's answer: "okay agreed".
- **W-031** (2026-10-26), verbatim field: "Keep the tent as the working default; let a test on real motion decide the drawing." (**FLAG X2**). Its scope records that the evidence shown included "#29: in the declared synthetic system the three drawings are told apart from one lone cell's timed motion at blur about 0.01 of the cone's height, not evidence about real systems".
- **S46** (2026-10-12), Will's words inside the ruling: "i think the general theory should be independent of 'time' itself. it should be moments, so yes, 1 is correct."
- **S27** (2026-10-11): "1. "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change.""
- Budget, 2026-10-24: "at most two hours of computer time" is the wording of the scope's question 1 (`SCOPE.md` §6 item 1), not Will's words; Will's answer to it was "yes i want that measured" (2026-10-24T22:30:55Z, per this file's review, finding 9). `records/runs/20261024-ident-protocol/PROTOCOL.md` line 318 ("Will's words were ...") misattributes the question text to him.

### What research found

- **Scope, where the drawings differ** (`SCOPE.md` §2.1, reviewed). (a) start direction, time-free and speed-law-free: typical gaps 5–25°, smallest 0.35° (sector–sweep). (b) place one record later, clock known: median separations 0.064–0.091 of the cone's height; "Most of this is speed, not direction: the sector's pull near the apex is about 9–150× weaker than the tent's and the sweep's". (c) clock-free direction of displacement: medians 7.0–12.5°. (d) landing place, time- and speed-law-free: large near the apex, nothing at the floor's rim. Ranking "(b) > (a)/(c) > (d) > (e)".
- **#29 measurement** (`records/runs/20261025-ident-test-v4/RESULTS.md`, reviewed, COMPLETE). Default starts, three-way error (chance 66.7%):

  | blur | timed, 1 window | timed, 5 windows | route only, 1 window | route only, 5 windows |
  |---:|---:|---:|---:|---:|
  | 0.001 | 0.000% | 0.000% | 0.74% | 0.58% |
  | 0.003 | 0.04% | 0.04% | 3.9% | 2.5% |
  | 0.01 | 1.9% | 0.42% | 19.7% | 9.9% |
  | 0.03 | 19.8% | 5.6% | 46.0% | 31.1% |
  | 0.1 | 48.0% | 34.7% | 60.0% | 55.7% |

  "With the wrong speed law the timed rule fails badly: 24.8% even with no blur at all. The timed separation rests on our declared speed law." Landing place alone: 5.0% with no blur. Route-only error is "one to two orders of magnitude larger at blur 0.003 ... and about 10 times larger at 0.01". Not established: "anything about real systems, real data or which drawing is right"; "other speed laws, activation as speed, or neighbouring cells". The rule is "a plug-in approximation and so an upper estimate". Will has not said which blur he would accept (scope question 2, open).
- **#32 T1 and §3** (`records/runs/20261026-activation-speed/PACKET.md`, reviewed): a common activation factor x rescales time exactly, so "clock-known observables would be confounded with x unless x is known, and clock-free ones (direction, route, landing place) would be unaffected. Unequal activations would also change routes (T3)."
- **#31 T4** (`records/runs/20261026-lean-proofs/PACKET.md`, reviewed): the two declared speed laws differ in whether a cell ever lands (finite time under "speed equals the pull"; never, d ~ 1/t², under "pull times departure"), so landing times and "not yet landed" depend on the speed law (scope §2.1(d) says the same).
- **FLAG A1.** The 2026-10-26 set review's #32 F1 says "#29 stopped at F1 ... There are no blur-versus-windows numbers". That was true of the v3 attempt (`records/runs/20261025-ident-test/`) on main at the review's base (20830bb); the v4 run with those numbers was then on another branch and is now on main. #32's corrected §3 cites no #29 numbers, so nothing in #32 is now wrong, but the review sentence is stale.

### What the carriers currently say

- `CURRENT-POSITION.md` line 33 (and 140): "The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis. [S46]"
- line 126: "L3 is the normalized signed change in residual volume. The governing dynamics are a separate object: the law that drives that change." Line 128: "No normalization formula, units convention, calibration, or particular driving law is selected here."
- `RULES.md` line 36, deliberately not an axiom: "any driving law (S27)". `CLAIMS.jsonl` CL-109 (approved): "any driving law (S27);". CL-010 (approved): moments.
- Nothing in any carrier about the declared motion, speed laws, clocks, routes or identifiability (**FLAG X4**). Non-carrier stale string: `obelisk.flow.LAW_STATUS` still says "not ruled by Will" (`records/runs/20261025-ident-test-v4/RESULTS.md` §"What this establishes", last bullet).

### What Lean has checked

Nothing. No motion, speed law, clock or identifiability statement exists in `theory/proofs/lean/`. `WeekFacts.lean` header: "The dynamics of packet #20 is deliberately not formalized here." `StateLaw.lean` orders moments only (windows `(t′, t]`, `Window`).

### Standing facts that bind this question

Activation's relation to shape is unspecified (CLAUDE.md, "Standing facts"). The tent is a preference and testing default, not a selection (W-031; Will's "tent as well", then "Idk", `records/runs/20261022-schreiber-reading/dialogue.md` lines 23, 27). The motion is ours, a declared synthetic law for test worlds only (W-030). S54: do not promote "the prototype recurrence, coefficients, shadow rule or normalization into universal theory". S46: the general theory is moments, not time; a clock belongs to the test world.

---

## (b) Should a cell's activation set its speed? (scope question 4; #32)

### What Will agreed

- **Scope question 4 itself: nothing yet.** (`SCOPE.md` §6 item 4: "Should a cell's activation set its speed? ... Right now activation does not move cells, as you agreed.") The "as you agreed" refers to W-030, whose verbatim is only "okay agreed" (**FLAG X2**).
- **W-030** scope (recorder's text): "whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified)".
  - The recommendation's wording, not Will's (the lead's 2026-10-24 recommendation that came with the question, as quoted in this run's `review.md`; the ellipsis is the review's): "Two choices ride inside the rule and should stay explicit rather than defaulted: how fast a cell moves … and whether activation enters at all". Will's answer: "okay agreed".
- **W-019** (2026-10-22): "activation is what L2 is measuring."
- **W-027** (2026-10-22): "L2 is a degree". Scope: "a system of identical cells at activation x has L2 = x whatever their number".
- **S44 / G14** (2026-10-12): "Yeah, receive. L2 is essentially the degree of possible expression, so it scales from zero to one." (the theory receives L2 as one value per window and never computes it).
- **S19** (2026-10-09): "Yes this is correct, 1. L2 itself is the scalar at the system level"
- **W-011** (2026-10-15), "2. approve revision" of CL-187: "The following quantities remain distinct: activation, L2; available capacity; supplied work; required work; change in residual volume."
- **W-003** (2026-10-15), "3. approve" of CL-185: "No particular normalization formula is selected. The definition is not a time derivative and does not divide by elapsed time."
- Open, in Will's words (TC-020 table; tracker #9): D5, L2 supplied or computed from cells, "Unsure"; D13, is a cell with activation 0 present, "i don't know these things."; D12, activation as directedness toward A or intensity, "not put to Will".

### What research found

- **#32 T1** [proved; checked]: with one common activation x multiplying every cell's speed, "position(t; x) = position(x·t; 1)", so "gap(t; x) = gap(x·t; 1) exactly"; reproduced exactly for x = ½, ¼ and to about 1e-11 at 0.3, 0.7.
- **#32 T2** [proved at first order; computed]: the raw change over a window already grows with x (first order: x·T·|∇gap|²). "If activation also supplies L2 ... then V = L2 × L3 multiplies x by a quantity that already grew with x: at first order V grows like x²". "Nothing here says activation should or should not set speed; it says that if it did, the product form would count activation twice; unless that is intended, one of three things would have to give: the speed assumption, the reading of L3 as a change per window rather than per unit activation, or the product."
- **#32 T3** [computed]: unequal activations change routes, not only the clock (one 60° pair, tent: 5.5e-4 at t = 0.4, 2.3e-3 at t = 0.8).
- **#32 §3**: D5 is untouched ("T2 holds for whatever x multiplies the speed"). §4: no normalization or per-unit-activation reading proposed; D12 not touched.
- **Scope §4** (reviewed): if accepted, "the sector's slower pull would look like low activation"; the L2-recovery question (#12) "would become testable" but entangled with the drawing.
- **#20 §3** bullet 2 (reviewed): "if activation entered as a speed factor common to all cells, paths would be unchanged and only timing would change; with cells of different activation the paths would change too."
- Package: `activation="speed_factor"` exists, labelled "an assumption not accepted by Will (PLAN §4)"; default `activation="ignored"` (`records/runs/20261023-flow-tent-default/RESULTS.md` §1). #29 did not test activation as speed.
- Reading note, no claim: #32's "L2 = x" is conditional ("If activation also supplies L2"); under S44 as it stands L2 is a supplied per-window number, and the package's flow worlds carry L2 as "a separate supplied scalar per window, D5 open" (#21 RESULTS §1).

### What the carriers currently say

- `CURRENT-POSITION.md` §3 line 110: the bold S24 gloss is "superseded 2026-10-22 (TC-020, W-019, W-027)"; "Activation is L2's magnitude. High activation can occur without work output and with negative L3." Line 112 (CL-040): "A system can be highly activated with positive, zero, or negative L3." Line 114 (CL-041): "L2 itself is the system-level scalar." Line 120 (CL-044 + note): "the theory receives L2 as one value per window, or missing, and never computes it. [S44] Whether L2 may instead be computed from cells ... "Unsure" (D5)."
- §4 line 136 and line 171: `V = L2 × L3`; "If defined: V(W) = L2(W) · L3(W) ∈ [−1, 1]". Line 187: "The product does not specify the law that drives the change. ... Separate quantities need not be causally or statistically independent. A relation between L2 and L3 needs its stated assumptions; the product alone does not supply them."
- §5 line 193 (CL-065): "L2, available capacity, supplied work, required work, and change in residual volume are distinct quantities."
- `RULES.md` line 37, deliberately not an axiom: "any law linking L2 with L3, departure or work (§4, S29, S30)" (CL-110). D8 `V x y := x * y` (CL-118).
- `CLAIMS.jsonl` CL-038 (approved): "activation is what L2 is measuring." CL-187 (approved, W-011). CL-185 (approved, W-003).
- Nothing in any carrier on activation and motion or speed (**FLAG X4**). No carrier is stale against W-019/W-027 (both applied as dated notes).

### What Lean has checked

- `Obelisk/StateLaw.lean`: L2 values are `L2Val := Set.Icc 0 1` (supplied); `WindowData.reading_props` and `reading_props_wf` (a reading has `v = x * y`, `−1 ≤ v ≤ 1`, `0 < x`, and V's sign is L3's); in `check/Axioms.lean`.
- `Obelisk/Core.lean` `Agents` docstring: "L2 is never computed from agents (G14)".
- Nothing on activation as speed, on cells' activation, or on the double counting. #32 proposes no Lean statement.

### Standing facts that bind this question

Activation's relation to shape is unspecified: assume neither effect nor independence (CLAUDE.md). Will's tentative leaning toward activation-weighted readings is not an adopted formula (CLAUDE.md). Activation is off in the declared law unless Will says otherwise (W-030 scope). The motion is ours, for test worlds only. S54.

---

## (c) Should neighbouring cells be tested too? (scope question 5; #30)

### What Will agreed

- **Scope question 5 itself: nothing yet.** (`SCOPE.md` §6 item 5: "Two cells pulling on each other around the axis barely tell the drawings apart (under one or two degrees of difference), and the sector and the sweep pull exactly alike at the one start we tried. Testing it properly would take most of a day of computer time.")
- **W-031** scope records that #30 was among the evidence shown: "two cells never push apart under any of the three; close pairs meet before landing under all three". (See **FLAG C2** on the compression.)
- **W-024** (2026-10-22): "Can change" (a cell's azimuth may change between moments).
- **W-026** (2026-10-22): "same cell" (identity by label).
- Open: D8, two cells at one point, "unclear" (TC-020 table; tracker #9).
- **W-030** (as in (a)).

### What research found

- **#30 T1** [proved; reviewed, F1 formula fix applied, conclusion unaffected]: for any two cells under the tent, the sector and the sweep, the drawn volume "is non-decreasing in α on [0°, 180°]. Hence the azimuthal component of the law's pull on either cell is never away from the other." The proof uses only that each slice is star-shaped with a unimodal radial function; "It is a statement about two cells."
- **#30 S1–S3** [computed]: 0 push-apart steps in 1,275 (symmetric) and 2,040 (random asymmetric); package velocity toward the neighbour at 60° in all 24 cases; reviewer's adversarial floor/covering/near-apex pairs: 0 falls.
- **#30 S5, S6** [computed]: at height 0.6, distance 2.0, pairs starting 30° or less apart (sector) or 5°, 15°, 25° (tent, sweep) come within 1° before either is covered or lands; 40° and 60° land apart (24.45°, 55.34°, sector, run to landing). "The threshold ... lies between 30° and 40° under the sector and between 25° and 40° under the tent and the sweep (30° not run for those two); it has not been mapped at other heights or distances." "Expected before running" (review F2): the union volume rises linearly from zero separation, so the sideways pull stays finite and close pairs close in finite time.
- **#30 §3**: "After contact the law is not differentiable, and the joint motion is the package's convention"; "For three or more cells nothing is proved here; the three-cell runs are evidence at two starts."
- **#20 W3** (reviewed) and its later-results note: neighbours attract weakly; "In the one two-cell start tested ... the cells landed before meeting"; the note says #20's picture sentence "'Two neighbours … land apart' holds for its 60° start only".
- **#21 RESULTS §4**: at (2, 0.6) the regions separate at 2 arccos(1/5) = 156.9°, "not 'near 150°' as #20 W3 read"; observation (i): "the sweep and the sector have identical azimuthal pulls ... from about 60° outward"; separations from 60° apart: tent 53.60°, sector 55.34°, sweep 55.70° (`SCOPE.md` §2.1(e)).
- **Scope §3.3** (design C, deferred): a three-cell world took 93–201 s for five records; 100 worlds per drawing ≈ 8–17 h.
- **Flow test** (`records/runs/20261025-flow-test-rerun/RESULTS.md`, overall "yes"): C11 "neighbours never push apart" PASS 72/0; C12(a) "separation never rises", C12(b), C12(c) "lands apart" PASS 4/0. The set review's #30 F9 (advisory): C12(a) holds as a law property only for the exact flow, and C12(c) "is a pass on the protocol's four starts, not a property of the law".
- **#32 T3**: unequal activations change a neighbour's route.
- **FLAG C1.** #20 W3 ("near 150°") and #21 (156.9°) differ; #21 is the finer computation and says so.
- **FLAG C2.** W-031's scope sentence "close pairs meet before landing under all three" omits the conditions: one height and distance (0.6, 2.0), sector up to 30°, tent and sweep tested only at 5°, 15°, 25°.
- **FLAG C3.** `records/runs/20261023-carry-forward-plan/PLAN.md` §2 item 6: its sentence "in the one two-cell start tested ... the cells landed before meeting" is qualified and remains true (as #30 F7 in the 2026-10-26 set review established for #20 W3). What is stale against #30 is its "whether clusters can form under this law was not tested beyond that".

### What the carriers currently say

- Nothing about neighbours' motion (**FLAG X4**).
- `CURRENT-POSITION.md` line 263 (CL-084): "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source. Their mapping remains unresolved. [C20; S34]"
- line 271: TC-020 leaves open "two cells at one point ("unclear")". TC-020 D8: "Configurations are sets of labelled cells; the geometry treats coincident cells as one point until ruled."
- `RULES.md` A9 (line 25): one position per cell per moment; E1 note (line 122): the cell bookkeeping (ceased, appeared, drew in, tilt rose, turned) is ADDED.

### What Lean has checked

- Nothing on motion or on the pull between neighbours. #30's candidate `union_volume_mono_in_azimuth` is "not written".
- Static facts used by #30's and #31's arguments: heredity, `shadowOf_hereditary`, `Sec_hereditary` (`Obelisk/CellRules.lean`), `sweep_hereditary` (`Obelisk/WeekFacts.lean`); configurations as labelled cells with free azimuth (`Obelisk/Cells.lean`, e.g. the witness `cell_turn_raises_irv`). Axiom reports: `records/runs/20261022-lean-cell-rules/cell-rules-axioms-report.txt` (155 declarations, each `[propext, Classical.choice, Quot.sound]`, sha256 da099865…c8c718); `records/runs/20261024-lean-week-facts/week-facts-axioms-report.txt` (53, same axioms, sha256 18adad91…1deb).

### Standing facts that bind this question

Activation's relation to shape unspecified. Tent a preference and testing default, not a selection. The motion is ours, for test worlds only; post-contact motion is the package's convention, not the law. S54.

---

## (d) Is the surface reached in finite time, or only approached? (PLAN §2 item 3; H1)

### What Will agreed

- **S50 / G25** (2026-10-12), Will's words inside the ruling: "1, no rule either way. my hypothesis is that the surface is an asymptotic limit".
- **W-013** (2026-10-15), "4. approve revision" of C-001, wording: "H1 (hypothesis): the gap is never zero. This is the formal never-zero form of "the surface is an asymptotic limit". It is not asserted, and it does not encode approach to the surface."
- **W-030** (2026-10-24) verbatim "okay agreed"; scope (recorder's text, **FLAG X2**): the law "says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) ... stay explicit declared choices".
  - The recommendation's wording, not Will's (the lead's 2026-10-24 recommendation that came with the question, as quoted in this run's `review.md`; the ellipsis is the review's): "Declaring it also does not touch your standing hypothesis"; "if you later want the two reconciled, that is a separate choice about how speed dies near the surface"; and "Two choices ride inside the rule and should stay explicit rather than defaulted: how fast a cell moves … and whether activation enters at all". Will's answer: "okay agreed".
- **S46** (moments, not time; quoted in (a)).
- The PLAN §2 item 3 question itself: **nothing yet**.

### What research found

- **#20 W2** [proved for the tent; computed for all three; reviewed]: near the surface the pull grows like the square root of the departure (tent: (2/3)√(d/t)), so under "speed equals the pull" a cell reaches the surface in finite time (time 2√d₀/c for d′ = −c√d). "A law with speed proportional to the pull times the departure (or any speed vanishing at least linearly in d) would make the approach asymptotic; that is a choice, not a consequence."
- **#31 T4** [proved for the tent and the sweep on the floor; computed for the sector; reviewed, F6 and F7 applied]: under "speed equals the pull times the departure", d(t) = 4/(c(t − t₀))², "a power law in time, never zero under the law"; on the floor d·t² → 18 for the tent and the sweep (reviewer's own integration: 17.86, 17.986, 17.9986 at t = 1e3, 1e4, 1e5); the sector stops its descent at height 0.056 with its own constant (5.38 at t = 396). "The package would record a landing at its tolerance, 10⁻⁹, near t ≈ 1.3·10⁵." "H1 itself is unchanged by either; which speed, if any, is Will's choice".
- **#21 RESULTS §4**: "finite-time landing under gradient speed (√d pull) and none under gradient × departure", under all three drawings at the finer setting.
- Every test world run so far (#26/#28 flow test, #29) used the speed law `gradient`, "the default *for testing*, not a selection" (#21 RESULTS §1).
- Far cells land on the floor's rim at the material end (#20 W1); the rim is on the surface.
- **FLAG D1.** `records/runs/20261023-where-cells-go/PACKET.md` §1 and W2 still say H1 "is incompatible with this candidate law under gradient speed; this is a property of the candidate, and H1 itself is unchanged". The 2026-10-26 review (#31 F6) removed the same "incompatible with H1" phrasing from #31 because W-030's scope says the law "says nothing about H1"; #20's wording, written before W-030, was not changed and its later-results note does not address it.
- **FLAG D2.** PLAN §2 item 3 frames the picture as "keep 'asymptotic limit' as the hypothesis (then the speed law must die at the surface, a separate choice), or let the surface be reachable", tying H1 to the speed law. W-030's scope (two days later) decouples them.
- **FLAG D3.** The research results are about one cell's departure; the formal H1 (C-001; Lean `H1_SurfaceAsymptoticLimit`) is about the gap over moments. The record's link between the two is the zero-set fact for the tent (shadow): gap = 0 exactly when every departure is 0, for a finite configuration (RULES T29). Lean states it both on the old `Placement` encoding (`Obelisk/Interior.lean`) and on cells (`Cells.gap_eq_zero_iff_shadow`, `Cells.zero_sets_agree_shadow`, `Obelisk/Cells.lean` lines 220–241; Lean block below), consistent with `RULES.md` E3's "T29–T31 stand as positional facts" for cells.
- **FLAG D4.** `theory/CLAIMS.jsonl` H-001 ("Research hypothesis HY1. Empirical form of H1 (relative-shrink bound)", unapproved) points to `../experiments/register/hypotheses/H-001-approach-slows-proportion-near-surface.md`, which is not in this checkout.

### What the carriers currently say

- `CURRENT-POSITION.md` line 71: "The early account treats the reference surface as theoretical and approachable, rather than a completion that must actually occur. The record does not establish that every trajectory approaches it. Nor does it equate a lack of feasible improvement with reaching the reference surface. [C05, C13]"
- line 73 (CL-028, claim-map `h1`, approved): "no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit." [S50]"
- line 100: the H1 equivalence "do[es] not prove the approach part of the asymptotic hypothesis".
- `theory/THEORY.md` lines 383–389: "H1 remains a hypothesis. The general definitions do not require that every trajectory approaches the surface or forbid zero gap."
- `RULES.md` lines 33–34, deliberately not axioms: "whether the gap reaches zero (G25)"; "H1, stigmergy and internal motion (each is used only as a stated hypothesis)" (CL-106, CL-107). T17 (CL-144); T31 (CL-172): "Hull or shadow: H1 ⇔ "IRV is never zero". H1 stays a hypothesis".
- `CLAIMS.jsonl` C-001 (approved, W-013; `carrier_note`: "the carrier text predates the revision"). claim-map `h1` status "hypothesis_not_asserted".
- No carrier mentions the declared law, speed laws or finite-time landing (**FLAG X4**). CL-172 says "Hull or shadow" without the TC-020 note that the hull is no longer an L3 candidate (cf. **FLAG X5**).

### What Lean has checked

- `Obelisk/Core.lean`: `H1_SurfaceAsymptoticLimit` (a definition, `∀ s, 0 < gap s`; "used only as a stated hypothesis"). Never asserted.
- `Obelisk/Interior.lean`: `H1_iff_interior_hull`, `H1_iff_interior_shadow`, `H1_interior_of_H1`, `H1_not_imp_exprReading`, `model_H1_hull`; `zero_sets_agree_shadow`, `zero_sets_agree_shadow_vol` (axiom reports in `check/InteriorAxioms.lean`; build receipts `theory/proofs/BUILD-RECEIPT.md`, 2026-10-14 and 2026-10-15 runs: only `propext`, `Classical.choice`, `Quot.sound`, two declarations with none).
- `Obelisk/Cells.lean` (axiom checks in `check/CellsAxioms.lean`, lines 28 and 30 for the first two):
  - `Cells.gap_eq_zero_iff_shadow`: at a moment with finitely many cells present, the tent's (shadow's) gap is 0 exactly when every present cell has departure 0.
  - `Cells.zero_sets_agree_shadow`: at such a moment, the tent's gap is 0 exactly when the interior residual is 0, and the interior residual is 0 exactly when every present cell has departure 0.
  - `Cells.H1_iff_interior_hull` (hull only): with finitely many cells at every moment, "the hull's gap is never 0" is equivalent to "the interior residual is never 0"; and its second conjunct states that "the interior residual is never 0" is equivalent to "at every moment some present cell has positive departure". The second conjunct does not mention any drawing.
- Nothing on dynamics, speed laws, time to landing or the 1/t² rate. #31 proposes no Lean statement for T4.

### Standing facts that bind this question

H1 is Will's hypothesis and is never asserted (S50, W-013). The motion is ours, for test worlds only; its finite-time landing is a property of the law (W-030 scope). Which speed law, if any, is Will's unmade choice. S46: the general theory uses moments, not time. Activation's relation to shape unspecified. S54.

---

## (e) Straight-down and doubling (#17 Cases A–C; #31 T3; WeekFacts item 2)

### What Will agreed

- **The #17 questions themselves (straight down; twice the distance; "how strongly distance counts"): nothing yet.**
- **W-021** (2026-10-22): "Well yes L3 will have measurably changed but that's the point" (motion along a ray from A must register; excludes the fan/conic rule).
- **W-022** (2026-10-22), as recorded: "[first word elided] both can be true. We can use distance from A as the way to measure and then triangulate our way to "3" (message cut off; the elided word "carries no content").
- **W-023** (2026-10-22): "We can still measure distance from the surface even if that isn't the reference point"
- **W-028** (2026-10-22): "no i don't believe so" (the hull's bridge is not gap).
- **W-031** (2026-10-26): see **FLAG X2**; the drawing stays unselected (tracker #8).
- Tent: "tent as well", then, asked whether that selects it, "Idk" (`records/runs/20261022-schreiber-reading/dialogue.md` lines 23, 27); "Run the tests with tent as default" (#21 brief, quoted in `records/runs/20261023-flow-tent-default/RESULTS.md` header). Near-apex picture: "I don't know yet. I would need to see some renderings in 3D" (dialogue.md line 17).
- TC-020 D6 ("examine a distance-aware A-centred drawing rule?"): "Not done".

### What research found

- **#17 F1** [proved]: under the sweep, lowering a cell straight down never raises the gap, any configuration.
- **#17 F2** [one cell proved; two cells computed, review F5 says provable by containment]: the tent violates it with two cells (tucked cell (2, 0, 0.6) under (3, 0, 0.9), lowered to height 0.3: gap 0.9481 → 0.9744); never with one cell (depth derivative −arccos(1/R)/3).
- **#17 F3**: the sector violates it with two cells (gap 0.7694 → 0.7745); one cell: no rise on 570 moves (computed).
- **#17 F4** as written [⇐ proved; ⇒ conjectured], now completed by **#31 T3** [proved; reviewed, F3 floor-cell case added]: for the tent, the sector and the sweep, "this kind of move never raises the gap, in any configuration" is exactly "each cell's region contains the targets of that kind of move". Consequences: (a) straight down: "the sweep satisfies it, the tent and the sector do not"; (b) #10's straight pull toward the cone: "the tent and the sweep satisfy it, the sector does not for cells within √2 of the apex". So "the pictures put to Will about volumes are pictures about shapes".
- **#31 T1** [proved, numeric bracket on [1.12, 3], not interval arithmetic]: a lone cell under the sector within √2 of the apex moves downward while shrinking its region fastest; beyond √2 computed only. **T2** [proved]: the sweep's lone-cell lean.
- **#17 F5** [closed forms proved; computed checks]: doubling a cell's distance from A along its line of sight doubles the tent's excess exactly; the sector multiplies it by eight "when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond, 7.15 in the example"; the sweep by 2(3 − 6t + 4t²)/(3 − 3t + t²), "from 2 (t → 0) down to 8/7 ≈ 1.14 at t = 1/2". "The shadow reads it to the first power, the sector to the third, the sweep to no fixed power."
- **#15 Case 1** (reviewed): one cell slid 1.9× along its line of sight: tent ×1.9, sector ×6.9, interior share unchanged.
- **#18 §4**: the near-apex cell at distance 0.28: regions 0.029 (tent), 0.0012 (sector), 0.075 (sweep).
- **#17 F4 / §3 Case A**: "A 'never' therefore excludes shadow and sector and keeps Minkowski; it does not by itself distinguish Minkowski from other rules with a vertical hang".

### What the carriers currently say

- `CURRENT-POSITION.md` line 271: "The drawing rule stays unselected: the fan or conic rule is excluded ... the convex hull is dropped as an L3 candidate (W-028), and shadow, sector, Minkowski and fin remain; the sector rule is a third candidate beside shadow, not a selection." Line 269: no "shadow drawing rule ... is selected by the state/reference clarification". Line 271 (TC-018 text): "which drawing rule is used stays open, the current viewer using the hard-max shadow".
- `RULES.md` line 35, not an axiom: "any ... drawing rule for the state space (§12)" (CL-108); E3 line 139 with the TC-020 note.
- Nothing in any carrier on straight-down, doubling, the tent/sweep names, W-030 or W-031 (**FLAG X4**); fin kept as candidate (**FLAG X3**); CL-166 stale (**FLAG X5**).

### What Lean has checked

- `Obelisk/WeekFacts.lean` item 2: `mem_sweep_below`, `sweep_hereditary`, `sweep_cone`, `unionRule_insert_subset`, `straightDown_of_vertical` (the ⇐ half, for any union rule hereditary relative to the cone), `sweep_straightDown`, `volume_sweep_straightDown`. Also `sweep_eq`, `convex_sweep`, `Sec_isGreatest`, `ball_not_subset_Sec`, `shadowOf_not_subset_Sec`, `shadowOf_subset_Sec_iff`. Axiom report 53/53 standard (`records/runs/20261024-lean-week-facts/week-facts-axioms-report.txt`); built only via `reproduce.sh` (**FLAG X6**).
- **At the branch tip, commit 0e1140e (tracker #33; not on main):** `Obelisk/WeekFacts.lean` §7 adds `NeverRaises` (the volume form: moving a cell to any of its targets never enlarges the drawn volume, any finite set of other cells), `ContainsTargets` (the set form: each cell's region with the cone holds its targets), `NeighbourSeparates` (#31 T3's separation step, **taken as an explicit hypothesis**: an admissible neighbour that covers the cell and leaves a positive-volume piece of the target's region uncovered), `containsTargets_of_neverRaises`, `neverRaises_of_containsTargets`, `neverRaises_iff_containsTargets` (for a union rule hereditary relative to the cone whose neighbours separate, the two forms are equivalent), `downTargets`, `straightDown_iff_vertical` (the straight-down case: the converse of #17 F4 under the same hypothesis), `sweep_neverRaises_down` (the sweep satisfies the straight-down volume form). **Not proved in Lean: that the tent or the sector satisfies `NeighbourSeparates`**; for the sweep on straight-down targets it holds vacuously, and only the sweep instance is stated. Axiom report 62 declarations, kernel axioms only (`records/runs/20261026-lean-registration/week-facts-axioms-report.txt`). Review: `records/runs/20261026-lean-registration/review.md`, pass with changes (F1 required, on the claim-map entry, not applied at this tip; F2: say plainly that Lean checks only the volume comparison that follows from the separation step). This review is not of this file; any Lean status put to Will rests on it and a build.
- `Obelisk/CellRules.lean`: `sector_gap_towardA` ("Within distance 1 of A, moving a cell toward A by the factor `t` multiplies its sector gap by `t³`"), `sector_gap_towardA_lt`, `sector_gap_pos`, `hull_gap_towardA_bracket` (`t³·E(R)/3 ≤ g ≤ E(R)/3`; "The exact value `t·E(R)/3` is not proved here"), `hull_gap_basePt`, `shadow_gap_basePt`, `volume_iceCream`, `shadowOf_hereditary`, `Sec_hereditary`, `shadowOf_subset_Sec` (distance ≥ √2), `shadowOf_subset_Cdir`, `dirOnly_const_on_rays`. Axiom report 155/155 standard.
- **Not in Lean**: #31 T3's equivalence (the ⇒ half) as of a3c8a32; at the tip (0e1140e) it is stated abstractly under the `NeighbourSeparates` hypothesis, with the tent and sector instances of that hypothesis still unproved (bullet above); #31 T1 and T2 (leans), #17 F2's one-cell tent lean (WeekFacts item 6: "Recorded in a comment only"), the tent's exact linearity in distance for an elevated cell, the sweep's doubling factor.
- **FLAG E1.** At a3c8a32 the docstring of `straightDown_of_vertical` and WeekFacts item 2 said "The converse is conjectured", stale against #31 T3's prose proof (a comment only; no Lean statement wrong). At the branch tip, commit 0e1140e (tracker #33) removed those lines and states the converse as `straightDown_iff_vertical` under the explicit `NeighbourSeparates` hypothesis (bullet above). The converse for the tent and the sector therefore still rests on #31 T3's prose: the hypothesis is not proved for either in Lean.
- **FLAG E2.** Lean's cubic factor holds "within distance 1 of A" (`sector_gap_towardA`); #17 F5's eightfold claim is stated "when the doubled distance is at most √2". These are different scopes, not a contradiction: Lean covers the eightfold case only for a doubled distance of at most 1.

### Standing facts that bind this question

The drawing is unselected (tracker #8; W-031); the tent is a preference and testing default. S54 forbids promoting a drawing on a candidate's merits ("Do **not** promote the prototype recurrence, coefficients, shadow rule or normalization into universal theory"). Activation's relation to shape unspecified. These are static properties of the drawings; they do not depend on the declared motion.

---

## (f) Should the readings of two stretches in a row add up? (#15 Q2)

### What Will agreed

- **The question itself: nothing yet.**
- **S45 / G11** (2026-10-12): "every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected." Will's words: "your recommendation is correct", and "the cylinder itself is a chosen cutoff" (the cylinder "is the first candidate normalization and a chosen cutoff. It is not theory.").
- **S45 / G12**: "if the space has shrunk, that would imply a positive reading of L3."
- **S20** (2026-10-09): "1 is correct." (formal L3 bound and normalization).
- **S44 / G05**: "1" (W = (t′, t]); **G16**: "recommended" (L3 from the start and end records only).
- **W-003** (2026-10-15), "3. approve" of CL-185: "No particular normalization formula is selected. The definition is not a time derivative and does not divide by elapsed time."
- **S46** (moments; quoted in (a)).

### What research found

- **#15 F6 corollary** [proved; reviewed]: raw gap change adds over consecutive windows; "no admissible normalization makes L3 add over consecutive windows". Check C4, n(x) = x/(1 + |x|): two changes of +0.5 give readings summing to 0.667 against 0.500 for the combined window. "This is not recorded in CURRENT-POSITION or RULES (grep "additiv" finds nothing)" (rechecked at a3c8a32: still nothing).
- Review of #15, F3 (advisory, not applied): "Precisely: an additive, strictly increasing n is a positive multiple of the raw change, and every such multiple is unbounded. The proof ... needs repeated windows with equal raw change to be realisable, which they are because cells can lie arbitrarily far out." The packet still says "the only additive reading is the raw change".
- **#15 Case 2**: "No means readings are per window and never summed, which is consistent with S44".
- **#19 R2** (reviewed): a window's change is a direction-by-direction sum, "so gains and losses in different directions can cancel in the one number".
- **#32 T2**: a window's raw change already scales with a common activation (relevant if (b) is answered yes).
- **FLAG F1.** Read together with #15: Will's own first candidate, the cylinder normalization n(x) = x/(2π/3) (S45; RULES T10; Lean `cylinderNorm`), is linear and is bounded only on changes of size at most 2π/3. It is therefore not an admissible normalization in the "for every x" sense of A11 and of Lean's `Normalization.bounded`, and #15's impossibility rests on that "for every x" form. The records do not say whether "stays in [−1, 1]" is meant for every conceivable change or only for changes that can occur within a chosen cutoff.

### What the carriers currently say

- `CURRENT-POSITION.md` line 126–132: "Formal L3 is bounded to `[-1,1]`. Raw signed change supplies the measurement. An explicit normalization produces L3."; "if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t). [S45]"; "every normalization gives 0 for no change, rises strictly, and stays in [−1, 1]. No formula is selected. [S45]". Line 148 (W = (t′, t]); line 156: "L3 is read from the record at the start and the record at the end of the window only." Line 273: "No formula is selected. [S45]"
- `RULES.md` A11 (line 27): "`n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1`, for every admissible `n`"; D7; T5, T6; T10: "the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder".
- `CLAIMS.jsonl` CL-048, CL-049, CL-087, CL-102, CL-132, CL-133, CL-137, CL-185 (all approved); CL-054, CL-056.
- Nothing on adding readings across windows.

### What Lean has checked

- `Obelisk/StateLaw.lean`: `Normalization` (fields `map_zero`, `strictMono`, `bounded : ∀ x, -1 ≤ toFun x ∧ toFun x ≤ 1`), `Normalization.eq_zero_iff`, `pos_iff`, `neg_iff`; `L3`; `WindowData.L3_eq_zero_iff`, `L3_pos_iff`, `L3_of_accurate`.
- `Obelisk/Model.lean`: `stdNorm` (x/(1 + |x|), "used only to exhibit readings (not selected)").
- `Obelisk/Residual.lean`: `cylinderNorm`, `cylinderNorm_props` ("Outside that range it is not bounded, which is why the cylinder is a chosen cutoff (Will) and a candidate, not theory").
- No additivity statement; #15's corollary is not in Lean.

### Standing facts that bind this question

No normalization formula is selected (S45). S54 forbids promoting a normalization into universal theory. Activation's relation to shape unspecified. The motion is not involved in this question.

---

## (g) Clusters (#15 Q3; #20 W3; #30)

### What Will agreed

- **The cluster question itself: nothing yet.**
- **D4** (2026-10-22), asked "agent = cluster of cells, or retired?": "Unsure". **D15** (agent form): "i don't know these things." (TC-020 table; tracker #9).
- **W-008** (2026-10-15), "yes to your question." on the wording "An agent is what works on content such that, to some varying degree, that content is expressed. The reference state is an attractor." TC-020: no referent after W-018.
- **W-018** (2026-10-22): "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units."
- **W-028** (2026-10-22): "no i don't believe so" (the space bridged between two cells on opposite sides is not gap).
- **D8**: "unclear" (two cells at one point).
- W-031's scope records #30 as shown evidence (**FLAG C2**).

### What research found

- **#15 F5** [computed; "conjectured as a reading of D4"]: "pieces" (connected components of the graph with an edge when two cells' regions overlap outside the cone) as a candidate cluster notion; two cells 180° apart at (0.9, 0.7) are two pieces under tent and sector, 60° apart one piece; "Whether an agent (D4) is a piece is Will's question, not a finding." #15 Case 3 / Q3.
- **#30** (as in (c)): two cells never push apart [proved, two cells only]; close pairs at (0.6, 2.0) meet before landing [computed]; three-cell runs: the close pair met and landed together "under the package's coverage convention" while the far cell landed alone [computed, two seeds]. The review (F3) replaced the packet's "So under this law clusters do form" with "So under this law close pairs meet": **the reviewed record does not call its result a cluster.**
- **#20 W4** [follows from the law; computed]: "A tucked cell is frozen": a cell inside another's region feels no pull until the covering cell moves off.
- **#21 RESULTS §4**: the regions of two cells at (2, 0.6) separate at 156.9°.
- **FLAG G1.** PLAN §2 item 6 cites "#18 F5" for clusters. `records/runs/20261023-members-or-rules/PACKET.md` has no F5 (its findings are T1–T4), and the 2026-10-23 review's #18 F5 concerns a Lean citation (`shadowOf_subset_Cdir`), not clusters. The intended reference is probably #15 F5; not confirmed.
- **FLAG G2** (= C3). PLAN §2 item 6's "the cells landed before meeting" is qualified to the one start tested and remains true; its "whether clusters can form under this law was not tested beyond that" is stale against #30.

### What the carriers currently say

- `CURRENT-POSITION.md` line 35: W-008's definition with the note "it has no referent until Will decides what an agent is now. Asked "agent = cluster of cells, or retired?", Will: "Unsure" (D4). Not revised, not retired." Line 37: "Agents may contain smaller agents. The theory names no smallest unit of content. [S48] **Second sentence reversed 2026-10-22 (TC-020, W-018)**".
- line 271: open "what an agent is ("Unsure")", "two cells at one point ("unclear")".
- `CLAIMS.jsonl` CL-194 (approved, the agent definition, no referent per TC-020); **FLAG G3:** CL-012 (approved) still states "Agents may contain smaller agents. The theory names no smallest unit of content." without the W-018 reversal that CURRENT-POSITION line 37 records.
- `RULES.md`: nothing on agents or clusters beyond D9/D10 marked "no referent".

### What Lean has checked

- `Obelisk/Core.lean` `Agents` (`cluster : Agent → Set Content`, `cluster_nonempty`, `nestedIn`, `GoalDirected`): the pre-TC-020 content-based agent; TC-020: "`Agents` in Core.lean has no current referent; leave it, do not rewrite."
- Nothing on pieces, on clustering under motion, or on #30's monotonicity.

### Standing facts that bind this question

Activation's relation to shape unspecified. The motion is ours, for test worlds only; what happens to a pair after contact is the package's convention. Tent a preference and testing default. S54.

---

## (h) Near side or far side (#19 T3)

### What Will agreed

- **The question itself: nothing yet.** PLAN §2 item 7: "no number distinguishes them yet; park unless Will has a meaning in mind."
- **INTERIOR** (2026-10-12): "this was a valid pass and it belongs in the theory formally". **INTERIOR-SCOPE**: "this is all right. send the prompt over yourself then we do another deep research pass". The pairing ⟨⟨q,p⟩⟩ and "opposes when the pairing is negative" are part of that adopted result (`RULES.md` E1, D12, D13: "G33 (W1)", "G33 (W2)", RULED, not ratified).
- **W-004** (2026-10-15), "4. recommended revision" of CL-180: "With the ruled pairing and the pole placement of S49, at A's own level input opposes output and local opposes global: poles half a turn apart are more than a right angle apart at A. This follows from the ruling; it is not a separate choice." (Since W-020, "A's own level holds no occupant", RULES E5 locus note.)
- **S49 / G29**: "yes" (poles a quarter-turn apart; "a placement, not a claim of independence").

### What research found

- **#19 T3** [proved; check R4; reviewed]: the Lorentzian pairing η(c, p) = t_c t_p − x_c·x_p equals the adopted pairing applied to c's reflection through the axis, so "carved_η(σ) = reflect(carved(σ))": "IRV and ι are identical under the two pairings for every configuration", and the two differ "only in which side of the cone a cell carves": adopted, the far side; Lorentzian, the near side. #19 §4: "none of the three drawings uses the pairing, so T3 changes no exterior gap"; "The identification in T2 is of mathematical objects; it is not a claim that Obelisk's geometry is physical spacetime or that semantic axes are Lorentzian."
- **#25** (`records/runs/20261024-sources-flows/RESULTS.md` §3, reviewed): the adopted pairing is the trace pairing under which the positive semidefinite cone is self-dual; the Lorentzian pairing is the trace pairing after trace reversal; the double dual (the fan) does not depend on the pairing; "The choice of bilinear form is a choice of structure [theorem, 1945]".

### What the carriers currently say

- `CURRENT-POSITION.md` §2a lines 79–89: the pairing `⟨⟨q,p⟩⟩ = ⟨x_q,x_p⟩ + (1 − h_q)(1 − h_p)`; "An expression opposes a place when this pairing is negative. This means that the directions from A are more than a right angle apart." Line 102: "The interior share is never a reading. It does not enter L3, V or the State Law."
- `RULES.md` E1 D11–D15; E4 ("ι is never a reading"); E5 (input opposes output, with the W-020 locus note).
- `CLAIMS.jsonl` CL-180, CL-033, claim-map `interior-core` (approved). Nothing names the Lorentzian pairing or a near side.

### What Lean has checked

- `Obelisk/WeekFacts.lean` item 5: `lpair`, `reflectA`, `reflectPt` (ADDED encodings), `lpair_eq_pair_reflectA`, `exprInteriorL_eq_preimage`, `carvedL_eq_image`, `irvL_eq_irv`, `iotaL_eq_iotaE` (axiom report standard; **FLAG X6**).
- `Obelisk/Interior.lean`: `exprInterior` and the adopted core (T18–T26 names in `RULES.md` E2).

### Standing facts that bind this question

The interior share is never a reading (E4); neither pairing changes any exterior gap or L3. Activation's relation to shape unspecified. S54. The motion is not involved.

---

## Reproduce this file's checks

Everything above is read from the repository at a3c8a32; no computation was run for it. To recheck the citations: `python3 -c` over `theory/APPROVALS.jsonl` for the W- and S- entries quoted; `cat -n theory/CURRENT-POSITION.md theory/formalization/RULES.md` for line numbers; `grep -n` in `theory/CLAIMS.jsonl` for the CL- ids; `grep -nE '^(theorem|lemma|def)'` in the named Lean modules; `sha256sum` (or `shasum -a 256`) of the two axiom-report files in `records/runs/20261022-lean-cell-rules/` and `records/runs/20261024-lean-week-facts/`.

## Errata applied (review.md, starscream, findings 8–12; tracker #36)

| finding | change in this file |
|---|---|
| 8 | (d) FLAG D3: the tent's zero-gap link is now stated as existing on cells too (`Cells.gap_eq_zero_iff_shadow`, `Cells.zero_sets_agree_shadow`), not only on the old `Placement` encoding. (d) Lean block: those two declarations added with what they state, and the second conjunct of `Cells.H1_iff_interior_hull` spelled out. |
| 9 | (a) "What Will agreed", Budget line: "at most two hours of computer time" marked as the scope question's wording; "yes i want that measured" marked as Will's answer; PROTOCOL line 318's attribution noted as wrong. |
| 10 | §0 FLAG X2: W-031's verbatim is the message Will sent (row 944), not option text; it may be quoted as his. W-030's recommendation text located in the takeover transcript. |
| 11 | (c) FLAG C3 and (g) FLAG G2: PLAN §2 item 6's qualified "landed before meeting" stands; only "whether clusters can form ... was not tested beyond that" is stale (per #30 F7 in the 2026-10-26 set review). |
| 12 | §0 FLAG X5: the claim-map row `exterior-links` has status `conditional`, and its summary is quoted as it is; CL-166 quoted separately. §0 FLAG X6: `Obelisk.lean` also does not import `Obelisk.Cells`. |
| R9 (recheck) | §0 FLAG X6: dated to a3c8a32 and updated for the branch tip (commit 0e1140e, tracker #33: WeekFacts registered in the claim map; §7 added; 62-declaration axiom report; #33 review F1 not applied). (e) Lean block: §7 declarations listed with what they state, the `NeighbourSeparates` hypothesis and the unproved tent and sector instances named; "Not in Lean" line dated. FLAG E1 dated and updated. |
| head's follow-up (recommendation wording) | (a), (b) and (d) "What Will agreed": the 2026-10-24 recommendation sentences quoted in `review.md` copied verbatim, marked as the recommendation's wording with Will's answer "okay agreed" beside them ((a), (b): "Two choices ride inside the rule …"; (d): "Declaring it also does not touch your standing hypothesis", "if you later want the two reconciled …", and "Two choices ride inside the rule …"). |

Nothing else in this file was changed. Findings 1–7 and 13–15, and recheck findings R1–R8, concern QUESTIONS.md and are the head's.
