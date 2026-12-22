# Evidence per drawing, for Will's choice of the drawing (tracker #67)

```text
tracker: #67    owner: alpha-trion (second instance)    reviewer: starscream (review.md, committed at 4956844)
date: 2026-10-27    worktree: obelisk-head-handover-a8d468, first written at HEAD 675e1b2
history: first version committed by the head at c27c2f7; starscream's review (pass with changes, 7
         findings F1-F7) committed at 4956844; this revision applies F1-F7, each change marked [F<n>];
         uncommitted (the head commits).
kind: synthesis of reviewed run records. No new theory, no new computation, nothing adopted, nothing
      ranked. The drawing stays unselected (tracker #8). No file under theory/ was changed; nothing was
      committed by the owner; the tracker was not written.
```

## 0. Where the choice stands, and how to read the pages

**Will's ruling on the drawing (W-031, 2026-10-26), word for word:** "Keep the tent as the working default; let a test on real motion decide the drawing." Its recorded reading (`theory/APPROVALS.jsonl`, W-031 scope): the drawing rule remains unselected; the tent is the default for testing only, the other two stay in play beside it; the selection is to be made by a test on real motion data, which first needs a route from real text to positions (tracker #5). His earlier words stand: "tent as well", then "Idk". S54 forbids promoting a drawing on a candidate's merits ("Do **not** promote the prototype recurrence, coefficients, shadow rule or normalization into universal theory"). Nothing below is offered as a reason to pick one.

**The motion every dynamic fact below assumes is ours, not a claim about real systems.** W-030 (2026-10-24), Will: "okay agreed". Its recorded scope, word for word:

> Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

Other rulings that shape the test, verbatim: W-032 "Ok" (to "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row"); W-033 "go" (the test may use speed, with the route-only answer reported beside it every time); W-034 "we can determine later" (activation as speed: deferred, activation stays out); W-035 "ok" (the first real-motion test watches lone cells only).

**Standing fact.** Activation's relation to shape is unspecified: assume neither effect nor independence. Will's tentative leaning toward activation-weighted readings is not an adopted formula. Every dynamic fact below has activation switched off (W-030 scope, W-034).

**Status words** used in every table:

| Status | Meaning |
|---|---|
| **proved in Lean** | stated and proved in `theory/proofs/lean/`, build and axiom report recorded in the cited run record (kernel axioms only) |
| **measured** | measured in the declared synthetic system (W-030's law, the stated speed law, the stated blur); "no blur" marks a noise-free computation from the package's equations |
| **paper argument** | a prose proof or closed-form derivation in a reviewed record, often with a numerical check; not in Lean |
| **hypothesis** | stated in a record as untested |
| **prior-art name** | a published object the record maps onto ours; the mapping is the scout's, not the source's |

**Three layers on every page.** (A) What the shape itself does: holds whatever moves cells, and needs no motion rule. (B) What a cell does under our declared test motion: holds only under W-030's law. (C) What a test would see, and its traps: measured in the declared synthetic system; it reaches real text only through the bridge premise of §6.

**Plain words [F2].** The plain-words parts are §1, the paragraphs under "In plain words" on each page, and the right-hand column of §7. They name the drawings only as "the tent", "the drawing that keeps each cell within its own distance from the top point" and "the drawing that hangs copies of the cone below each cell" (on a drawing's own page, after the first mention, "this drawing"). They use no protocol terms: "the step between two dated looks" for a window, "knowing how fast the rule's time runs" for the clock, "using the dates" and "using the path alone" for the timed and route-only answers, "added up over many writers' stands" for pooled. Record labels and short forms (tent, own distance, cone-hanging, sector, sweep, window, clock, timed, route) appear only in the fact tables, the lines marked "Record, for agents", the other columns of §7 and the other sections, as a record among agents.

**Two scope files [F7].** "ident SCOPE" is `records/runs/20261024-identifiability-scope/SCOPE.md` (tracker #22); "real-motion SCOPE" is `records/runs/20261027-real-motion-scope/SCOPE.md` (tracker #43). Triples of numbers are always in the order tent / own distance / cone-hanging unless labelled otherwise.

---

## 1. The picture all three pages start from (plain words)

Take one cell just below the level of the top point and just outside the cone. The tent joins the cell to the cone with straight lines, so it adds a thin region running from the cell to the rim of the cone. The drawing that keeps each cell within its own distance from the top point adds the part of the fan from the top point toward the cell that is no farther from the top point than the cell itself, and near the top point that is tiny. The drawing that hangs copies of the cone below each cell hangs a whole cone from every point between the top point and the cell, down to the floor, which is large.

For a cell about three tenths of the cone's height from the top point, the three regions measure about 0.029 (the tent), 0.0012 (the drawing that keeps each cell within its own distance from the top point) and 0.075 (the drawing that hangs copies of the cone below each cell), in units of the cone's height cubed [F2]. That near-top picture is the one Will saw when he ruled to keep the tent as the working default and let a test on real motion decide.

*Record, for agents:* sizes computed (no blur), #18 §4, quoted in `records/runs/20261026-pictures-for-will/EVIDENCE.md` §(e), and reproduced by the review (0.02854 / 0.00119 / 0.07535); the picture as shown with the ruling: W-031 scope.

---

## 2. Page one: the tent

*In the record: tent = the carriers' shadow = Lean `shadowOf` = conv(K ∪ {p}).*

**In plain words: if the tent is right, then ...**

The shape alone. Pulling a cell in a straight line toward the cone never makes the extra room around the cone grow, whatever the other cells are doing. Lowering a cell straight down can make it grow: if a neighbour just beyond the cell was covering it, the lowered cell can poke out below the neighbour's tent. A lone cell lowered straight down still loses room. Sliding a cell out from the top point to twice its distance exactly doubles its room. A lone cell's room, as a function of where the cell sits, is bowl-shaped everywhere (the places where a lone cell adds no more than a given amount of room form a shape geometers already study), so a reading that is off at random would, on average, make a lone cell's room look larger than it is; nobody has tested that. Near the top point the tent pokes outside the region of the drawing that keeps each cell within its own distance from the top point; from about one and four tenths cone-heights out it sits wholly inside it [F2].

Under our test motion. A lone cell moves inward and down at a middling pace: near the top point about fifty times faster than under the drawing that keeps each cell within its own distance from the top point, and about a third as fast as under the drawing that hangs copies of the cone below each cell [F2]. It reaches the cone's side at a middling height. A neighbour even a quarter-turn around the axis can shift its next place by more than a hundredth of the cone's height, and high neighbours matter most. At the handful of points picked for a side-by-side comparison, a neighbour moved the cell more under the tent than under the other two at most of them; but those points were picked by a quick screen that misjudges the drawing that hangs copies of the cone, so this is not a comparison over all places [F4].

What a test would see. When positions are blurred by a hundredth of the cone's height or more and the test knows how fast the rule's time runs, the tent is the hardest of the three to tell from the drawing that keeps each cell within its own distance from the top point [F5]. A writer who settles quickly on a target of his own on the tent's path is named the tent using his path alone, but the drawing that hangs copies of the cone below each cell using the dates; a writer who settles gently is named the tent both ways; a writer who follows the rule and then simply stops is again named the drawing that hangs copies of the cone below each cell using the dates [F3]. So if the tent is right, the answer using the dates and the answer using the path alone are expected to disagree for writers who stop abruptly, not for every writer who stops short [F3]. The method of deciding tried so far in our test worlds leans away from the tent for cells near the cone's side or the floor; and when one look from each of many writers' stands is added up, at heavy blur the last mistakes left are cases where the tent was in force, read as something else [F2]. A reader who rounds to tenths leans the answer toward the tent; a coarse step in the "how far from the text" scale leans it away.

**Facts and their status**

| # | Fact | Status | Record |
|---|---|---|---|
| T-A1 | Straight pull toward the cone never raises the drawn volume, any finite configuration; over cells (outside the cone, or on its surface, below height 1) as well as slab points | proved in Lean (`shadowOf_neverRaises_pull`, `shadowOf_neverRaises_pull_cell`, `_cellS`) | #42 `20261027-lean-drawings/RESULTS.md` §2c; #59 `20261027-lean-admissibility/RESULTS.md` §3 |
| T-A2 | Straight down can raise it: cell (2, 0, 1/2) lowered to (2, 0, 0) beside neighbour (2.1, 0, 1/2); all three places are cells | proved in Lean (`shadowOf_down_raises`, `shadowOf_not_neverRaises_down_cell`) | #42 §2b; #59 §1, §3 |
| T-A3 | Size of such a rise in two worked configurations: +0.045 (neighbour on the line of sight); 0.9481 → 0.9744 (#17's tucked cell) | measured (no blur) | #31 `20261026-lean-proofs/PACKET.md` T3 check P4; #36 EVIDENCE §(e) (#17 F2) |
| T-A4 | "Never raises, any configuration" is the same statement as "each cell's region with the cone holds the move's targets", for every kind of move whose targets stay in the slab | proved in Lean (`shadowOf_neverRaises_iff`, `_iff_cell`) | #42 §2a; #59 §3 |
| T-A5 | A lone cell lowered straight down loses room: depth derivative of t·E(R)/3 is −arccos(t/r)/3 < 0 | Lean checks the derivative of the formula (`tentForm_deriv`); that the formula is the tent's room for an elevated cell is a paper argument (#17 F2) | #42 §2d |
| T-A6 | Doubling the distance from the top point along the line of sight doubles the one-cell room exactly | paper argument (closed forms, computed checks); the elevated-cell linearity is not in Lean | #36 EVIDENCE §(e) (#17 F5) |
| T-A7 | The one-cell room's sublevel sets are Werner's illumination bodies of the solid cone; the one-cell room is convex in the cell's position | prior-art name (Werner 1994; Mordhorst and Werner 2017); convexity from the published volume formula plus the review's check (0 violations in 4,000 random pairs, against violations up to 0.061 for the cone-hanging drawing and 0.184 for the own-distance drawing) | #54 `20261027-prior-art-scan2/PRIOR-ART.md` (a) Maps |
| T-A8 | Blur on a lone cell raises its expected tent room (Jensen); broken near the surface and floor by the protocol's projection | hypothesis (untested) | #54 (a) Judgment |
| T-A9 | Tent inside the own-distance region exactly when the cell is at least √2 from the top point | proved in Lean (`shadowOf_subset_Sec_iff`) | claim `week-facts` (`theory/proofs/CLAIM-MAP.md`); #36 EVIDENCE §(e) |
| T-B1 | Pull at the start (0.15, 0.9): 0.375 / 0.0069 / 1.035 (tent / own distance / cone-hanging); landing time from (0.8, 0.8): 1.326 / 4.970 / 0.671 | measured (no blur), speed law `gradient` | ident SCOPE §2.1(b) [F7] |
| T-B2 | Landing height is between the other two at every finite start tried (e.g. start (1.5, 0.9): 0.124 / 0.353 / 0.001); starts far out land on the floor's rim under all three | measured (no blur) | ident SCOPE §2.1(d) [F7], the landing-height differences #29's landing arm uses |
| T-B3 | A lone cell under gradient speed reaches the surface in finite time (pull ∝ √departure); under the slowing speed law departure·t² → 18 on the floor | paper argument (#20 W2: proved for the tent; #31 T4) | #36 EVIDENCE §(d); #31 T4 |
| T-B4 | One neighbour, one window: at 75° one high neighbour shifts the cell 0.033 / 0.002 / 0.021; below 0.01 everywhere on the grid only from 120°; below 0.003 only beyond 120°; shift grows with both cells' heights | measured; largest shifts are lower bounds; P0's ranking is unreliable for the cone-hanging drawing | #56 `20261027-neighbour-map/RESULTS.md` §1, §3.2, §3.4 |
| T-B5 | At the 15 points run under all three drawings, the tent moved the cell most at 11 (cone-hanging 3, own distance 1). The 15 points were picked by the screen P0, which misranks the cone-hanging drawing; at close range the largest shifts seen are the cone-hanging drawing's (W-B4) [F4] | measured; not a ranking over the grid (#56 review F3) | #56 §3.4 |
| T-C1 | Two-way error against the own-distance drawing, timed, one window: 0.000% at blur 0.003, 2.12% at 0.01, 21.7% at 0.03, 40.7% at 0.1. The tent–sector pair carries most of the timed error from 0.01 up; at 0.003 the tent–sweep pair is the only one with any (0.062%) [F5]. Route only: 1.8% / 11.6% / 32.8% at 0.003 / 0.01 / 0.03 | measured | #29 `20261025-ident-test-v4/RESULTS.md` E1, §7.2; report.md |
| T-C2 | Settling writer whose target lies on the tent's route (blur 0.01, five windows, check ×1.0) [F3]: **quick settler** (`own_chord`, each step 0.6 of the last): route arm names the tent (318 of 351 cells; 8 of 8 batches), per-cell-rate timed arm the cone-hanging drawing (329 of 351; 8 of 8): the two disagree. **Gentle settler** (`own_chord_08`, 0.8): route arm tent (155 of 162; 8 of 8 batches), timed arm tent (90 / 7 / 65 cells; batches 7 / 0 / 1): the two agree on the tent. **Rule motion stopped short** (`own_route`): timed arm names the cone-hanging drawing in 8 of 8 batches; by stand, those that actually stop are named it in 210 of 281 decided cells, the 13 that never stop are named the tent in 33 of 33 | measured | #55 `20261027-own-target-pilot/RESULTS.md` §1, §4.3 (F7 there), §6 (K3) |
| T-C3 | Off-route targets (reviewer's probe): batches named the tent by route only and the own-distance drawing by timing, in each of three target sets | measured (reviewer probe, not committed before it ran) | #55 §1 (F1 there) |
| T-C4 | On landed windows (no information) the route arm never chose the tent among non-tied decisions (0 / 231 / 230 at blur 0.01) | measured | #29 §7.2 "null control" |
| T-C5 | Pooling one look from each of many stands (plug-in, known clock): the errors left at large numbers are the tent's (blur 0.1, 30 stands: 57 / 19 / 0 of 300 wrong) | measured | #49 `20261027-rule-floor/RESULTS.md` §3.5 |
| T-C6 | Rounding the reader's numbers to tenths leans decisions toward the tent (decided 247 / 155 / 198 of 600; own-distance truths read wrong 38.5%, mostly as the tent); a departure step of 0.25 leans away (tent truths read wrong 64.0%, mostly as the own-distance drawing) | measured | #52 `20261027-assumption-audit/AUDIT.md` item 3, probe A |
| T-C7 | Under the wrong speed law the timed rule reads tent truths as the cone-hanging drawing 2,046 times in 4,800 (blur 0.01) | measured | #29 report.md, `clock_dep` confusion |

---

## 3. Page two: the drawing that keeps each cell within its own distance from the top point

*In the record: the sector = Lean `Sec` = slab ∩ (A + Cdir(K ∪ {p})) ∩ ball(A, |p − A|).*

**In plain words: if this drawing is right, then ...**

The shape alone. Lowering a cell straight down can make the extra room grow, as under the tent. Unlike the other two, pulling a cell in a straight line toward the cone can also make it grow: a cell near the top point pulled toward the rim of the cone's base ends up farther from the top point than it started, so its region reaches farther. Sliding a cell out to twice its distance from the top point multiplies its room by eight, as long as it stays within about one and four tenths cone-heights of the top point; less beyond. Near the top point its region is by far the smallest of the three. Its fan from the top point resembles a shape economists use; cutting the fan off at the cell's own distance has no counterpart anyone found.

Under our test motion. A lone cell near the top point creeps: at one start it is pulled about fifty times more weakly than under the tent and a hundred and fifty times more weakly than under the drawing that hangs copies of the cone below each cell [F2], and it takes more than three times as long as under the tent to reach the cone's side. It moves downward as well as inward, and it reaches the cone's side highest of the three. Under the slower of the two ways of setting speed that we declared, it stops descending a little above the floor [F2]. At the handful of points picked for a side-by-side comparison, a neighbour moved the cell least under this drawing at nearly all of them; those points were picked by a quick screen, so this is not a comparison over all places [F4]. Neighbours at the same height matter most.

What a test would see. It is easy to tell from the drawing that hangs copies of the cone below each cell. When positions are blurred by a hundredth of the cone's height or more and the test knows how fast the rule's time runs, it is the hardest of the three to tell from the tent [F5]. A writer who settles on a target on this drawing's path is named this drawing both using the dates and using the path alone, so agreement can be right for the wrong reason [F2]. A coarse step in the "how far from the text" scale leans answers toward this drawing.

**Facts and their status**

| # | Fact | Status | Record |
|---|---|---|---|
| S-A1 | Straight down can raise the drawn volume (same witness as T-A2); over cells too | proved in Lean (`Sec_down_raises`, `Sec_not_neverRaises_down_cell`) | #42 §2b; #59 §3 |
| S-A2 | Straight pull toward the cone can raise it: cell (3/4, 0, 1/2) pulled halfway to the rim point ends at (7/8, 0, 1/4), farther from the top point; neighbour (0.825, 0, 1/2) | proved in Lean (`Sec_pull_raises`, `Sec_not_neverRaises_pull_cell`); one witness cell only | #42 §2c; #59 §3 |
| S-A3 | How often: 49 rises in 125,730 random one-cell straight pulls; size +0.0021 in one worked case | measured (no blur) | #42 §1 (citing `20261022-drawing-rule-straight-line`); #31 check P4 |
| S-A4 | "Never raises" ⟺ "contains targets" | proved in Lean (`Sec_neverRaises_iff`, `_iff_cell`) | #42 §2a; #59 §3 |
| S-A5 | Doubling the distance multiplies the one-cell room by 8 when the doubled distance is at most √2 (start within 0.71 of the top point); 7.15 in a farther example | paper argument; Lean covers the cubic factor only within distance 1 of the top point (`sector_gap_towardA`) | #36 EVIDENCE §(e) (#17 F5, FLAG E2) |
| S-A6 | Near the top point, cone together with this region is not convex for cells nearer than √2 and outside the cone; the one-cell room is not convex in position (violations up to 0.184) | proved in Lean (week-facts summary); non-convexity of the room: measured (review's check) | claim `week-facts`; #54 (a) |
| S-A7 | The fan is analogous to the conical hulls CFDH/CDEA, with its vertex at the top point; the cut at the cell's own distance has no counterpart found | prior-art name (analogy only) | #54 (a) Maps, table row "Conical hulls" |
| S-B1 | Creeps near the top: pull 0.0069 at (0.15, 0.9), 54× weaker than the tent and 150× weaker than the cone-hanging drawing; 9× and 20× at (0.35, 0.7); landing time from (0.8, 0.8) 4.970 | measured (no blur) | ident SCOPE §2.1(b) [F7] |
| S-B2 | A lone cell within √2 of the top point moves downward as well as inward | paper argument (#31 T1; middle range by a floating-point bracket, not interval arithmetic); beyond √2 measured only | #31 T1 |
| S-B3 | Lands highest of the three at every finite start tried (start (1.0, 0.9): 0.403 / 0.552 / 0.348) | measured (no blur) | ident SCOPE §2.1(d) [F7] |
| S-B4 | Under the slowing speed law it stops descending at height 0.056, with its own constant (5.38 at t = 396) | measured | #31 T4 |
| S-B5 | Neighbour shift: 0.002 at 75° where the tent's is 0.033; least of the three at 14 of the 15 points compared, which were picked by the screen [F4]; peaks when the two cells are at about the same height; below 0.01 from 60° (conversion 0.10) or 120° (0.25) | measured; same caveats as T-B4, T-B5 | #56 §1, §3.2, §3.4 |
| S-C1 | Two-way error, timed, one window: against the tent 2.12% at 0.01 (the hardest pair from 0.01 up; not at 0.003, where it is 0.000%) [F5]; against the cone-hanging drawing 0.05% at 0.01, 4.3% at 0.03. Route only: against the tent 11.6% at 0.01; against the cone-hanging drawing 5.4% | measured | #29 E1, §7.2; report.md |
| S-C2 | A departure step of 0.25 leans decisions toward this drawing (decided 113 / 282 / 205 of 600) | measured | #52 item 3 |
| S-C3 | Settling writer with targets on this drawing's route (blur 0.01, five windows, ×1.0), separated by shape [F3]: quick settler (`own_chord`): route arm 5 / 348 / 0 of 353 cells, timed arm 0 / 353 / 0 of 353; gentle settler (`own_chord_08`): route 2 / 175 / 0, timed 0 / 177 / 0; rule motion stopped short (`own_route`): route 6 / 346 / 2 of 354, timed 0 / 350 / 4 of 354. 8 of 8 batches name this drawing by both arms in each shape | measured; the route answer follows from where the targets were placed (#55 F2) | #55 §4.3 |

---

## 4. Page three: the drawing that hangs copies of the cone below each cell

*In the record: the sweep = the carriers' Minkowski = Lean `sweep` = ([A, p] + C) ∩ slab.*

**In plain words: if this drawing is right, then ...**

The shape alone. It is the only one of the three under which lowering a cell straight down never makes the extra room grow, whatever the other cells are, because the line below each cell already lies inside that cell's own region. Pulling a cell toward the cone never makes it grow either. Its region is the tent with a copy of the cone hung from every point of it, cut off at the floor, so it always contains the tent. Doubling a cell's distance from the top point multiplies its room by something between two and about one and one seventh, depending on where the cell started. Near the top point its region is the largest of the three.

Under our test motion. A lone cell rushes: near the top point it is pulled about three times harder than under the tent, and it reaches the cone's side soonest and lowest of the three. Off the floor it always moves downward as well as inward. Neighbours: from a third of a turn around the axis on, a neighbour's effect is below three thousandths of the cone's height. Close in, this drawing is the most disturbed by neighbours of the three [F4]. A neighbour fifteen degrees around the axis shifted a cell by about two tenths of the cone's height under this drawing, against about a tenth under the other two. At forty-five degrees the largest shift found under this drawing was again larger than the tent's. A neighbour that starts hidden inside the cell's own region can still move it by more than five hundredths, against at most about two hundredths under the other two. The quick screen used to pick points for comparison underrated this drawing's close-in shifts by up to six times, so the side-by-side comparison in which the tent came out most disturbed says little about this drawing [F4].

What a test would see. It is easy to tell from the drawing that keeps each cell within its own distance from the top point [F2]. Against the tent it is easy using the dates when the test knows how fast the rule's time runs, though at three thousandths ( of the cone's height) this is the only pair the test ever confused [F5]; using the path alone it is the hardest pair of all [F2]. Several things that are not this drawing produce the answer "this drawing": the method of deciding tried so far picks it for low cells near the cone's side, whichever drawing is in force; a writer who follows the tent's path and then stops abruptly is read as this drawing using the dates; and using the wrong one of our two declared ways of setting speed reads cases where the tent was in force as this drawing [F2]. So an answer naming this drawing needs the answer from the path alone, and the spread of the writers' starting heights, beside it before it means much. In its favour: when one look from each of thirty writers' stands was added up, cases where this drawing was in force were never misread, even at heavy blur [F4].

**Facts and their status**

| # | Fact | Status | Record |
|---|---|---|---|
| W-A1 | Straight down never raises the drawn volume, any finite configuration; the vertical segment below every cell lies in its region | proved in Lean (`sweep_neverRaises_down`, `sweep_containsTargets_down`, `_cell`, `_cellS`) | #42 §2b; #59 §3 |
| W-A2 | Straight pull never raises it | proved in Lean (`sweep_neverRaises_pull`, `_cell`) | #42 §2c; #59 §3 |
| W-A3 | "Never raises" ⟺ "contains targets" | proved in Lean (`sweep_neverRaises_iff`, `_iff_cell`) | #42 §2a; #59 §3 |
| W-A4 | The region is ([A, p] + C) ∩ slab and is convex | proved in Lean (`sweep_eq`, `convex_sweep`) | claim `week-facts` |
| W-A5 | Per cell, sweep = (tent + C) ∩ slab, so it contains the tent; it has the structure of a two-point VRS-DEA envelope of {A, p} with a circular disposal cone | paper argument (the review's form; the containment follows from the forms; not in Lean); prior-art name (Simar and Wilson 2026, eq. 3.4, by analogy) | #54 (a) Maps |
| W-A6 | Doubling multiplies the one-cell room by 2(3 − 6t + 4t²)/(3 − 3t + t²): from 2 near the top down to 8/7 at depth 1/2 | paper argument (closed form, computed checks); not in Lean | #36 EVIDENCE §(e) (#17 F5) |
| W-A7 | "A 'never' therefore excludes shadow and sector and keeps Minkowski; it does not by itself distinguish Minkowski from other rules with a vertical hang" | paper argument (#17 F4, quoted) | #36 EVIDENCE §(e) |
| W-A8 | The one-cell room is not convex in position (midpoint violations up to 0.061) | measured (review's check) | #54 (a) |
| W-B1 | Rushes: pull 1.035 at (0.15, 0.9); landing time from (0.8, 0.8) 0.671; lands lowest (start (1.5, 0.9): 0.001) | measured (no blur) | ident SCOPE §2.1(b), (d) [F7] |
| W-B2 | A lone cell above the floor always moves downward: depth derivative −(1/3)[arccos(1/R)(3 − 3t + t²) + t·E(R)(3 − 2t)] < 0 | Lean checks the derivative of the formula (`sweepForm_deriv`); formula = room is a paper argument (#31 T2) | #42 §2d; #31 T2 |
| W-B3 | Under the slowing speed law departure·t² → 18 on the floor, as for the tent | paper argument (#31 T4) | #31 T4 |
| W-B4 | Neighbour shift below 0.003 everywhere on the grid from 120° under both conversions, below 0.01 from 90° (0.10) or 120° (0.25). Close range, the unfavourable side [F4]: worst shift at 15° 0.109 / 0.103 / **0.194** (conversion 0.25); at 45° the reviewer's 0.0574 against the tent's 0.047 (conversion 0.10), and at one 45° comparison point 0.046 / 0.044 / 0.081 (conversion 0.25); a covered neighbour (screen value 0) moves the cell by up to 0.009 / 0.024 / 0.057; with neither cell covered the screen *under*estimates the shift up to 6.3× at 15° (tent up to 1.5×). The screen's overestimate (2 to 70×) holds only where it was tested, 60° to 120° with neither cell covered | measured (settled by stage 2 for the thresholds; worst values are lower bounds; the covered and underestimate figures are #56's reviewer's runs) | #56 §1, §3.1, §3.2, §3.3 (F1 there), §3.4 |
| W-C1 | Two-way error against the tent, timed, one window: 0.062% at 0.003 (the only pair with any timed error there) [F5], 0.75% at 0.01, 7.2% at 0.03. Route only: 4.1% / 17.9% / 36.1%, the worst pair without the clock | measured | #29 E1, §7.2, report.md |
| W-C2 | The scoring rule takes the blurred start as exact and leans toward the flow that squeezes nearby starts together most, usually this one: at the lowest start near the surface, 100 looks at blur 0.03, it chose this drawing in all 12 groups whatever the truth. Stands all at the lowest height: 63% error at 300 stands, which is the error of always answering this drawing | measured (the 300-stand figure is the reviewer's reweighting estimate) | #49 §1, §6 (F1 there) |
| W-C3 | A writer stopping abruptly on the tent's route (quick settler, or rule motion stopped short) is named this drawing by timing; a gentle settler is not (T-C2) [F3] | measured | #55 §4.3 |
| W-C4 | Wrong speed law: this drawing's truths are never missed (4,800 of 4,800) while tent truths are read as this drawing 2,046 times (T-C7) | measured | #29 report.md |
| W-C5 | In its favour: pooling one look from each of many stands (plug-in, known clock, blur 0.1, 30 stands), this drawing's truths were missed 0 of 300 (T-C5) [F4] | measured | #49 §3.5 |

---

## 5. What holds under all three (does not separate them)

| Fact | Status | Record |
|---|---|---|
| A covered cell adds nothing; a cell moved toward the top point along its line of sight never enlarges its region. For an encoding of the package's selection of cells (`droppedAt`, `keptCells`, its tie rule included), with exact membership, the kept cells draw the same region as all the cells; the package's tolerances, snapping, golden-section search and quadrature are not covered [F6] | proved in Lean (claim `heredity`), for the encoding with exact membership only [F6] | `theory/proofs/CLAIM-MAP.md` § heredity (#51) |
| Two cells never push apart: the drawn volume is non-decreasing in the angle between them, under all three drawings | paper argument (layer-cake and arc-overlap proof, reviewed), with 3,315 angle steps and 0 violations; not in Lean at HEAD 675e1b2 (#66's `Wedges.lean` is about azimuth wedges, not pairs) | #30 `20261026-attraction-map/PACKET.md` T1, S1–S3 |
| Close pairs meet before landing: at height 0.6, distance 2.0, starts of 25° or less (tent, cone-hanging; 5°, 15°, 25° tried) and 30° or less (own distance) close to under a degree; a 40° start ends 20.3° / 24.5° / 25.6° apart [F7] | measured, one height and distance only | #30 S6 (reported there in sector / tent / sweep order) |
| A lone cell moves inward and down and keeps its direction around the axis, so direction carries no information about the drawing; cells on the surface carry none either | consequence of the declared law | real-motion SCOPE §1.1 [F7] |
| Under gradient speed a lone cell lands in finite time; under the slowing law it never lands | paper argument for the tent (#20 W2), measured for all three; #31 T4 | #36 EVIDENCE §(d) |
| Every candidate holds its own cell, so the test can only choose among drawings that do | encoded in Lean and the package; not a ruling (A6 reopened, W-029 "Idk yet") | #52 item 7 |

---

## 6. The bridge premise, and what a real-text test could and could not see

W-030 adopts our motion rule for test worlds only (§0, quoted); W-031 lets a test on real motion decide the drawing. Between them sits a premise no ruling states: that real stands move by our rule, under the drawing that the rule should use (#52 item 1). The rows of the closing table say what would separate the drawings on real text **if that premise held**. If it does not, a real-motion test can at best return "rule does not fit"; at worst it names whichever drawing's routes happen to match a reader's drift (#52 item 1).

Under the proposed motion reading (real-motion SCOPE §1.1 [F7], proposed, not ruled), a cell is one writer's stand on one subject, a look is one dated piece, and the reader's two numbers are how concrete the stand is (height) and how far it is from the text as written (departure).

**What real text can show [F1]**, and so the only things §7's right-hand column asks for:
1. **Direction of travel**: whether successive looks move toward the text and toward the concrete, or away. It tests the premise, not the drawing: under all three drawings a lone stand moves only toward both (#52 item 1; the count is planned as the first step of the blur study, #58; **not run**).
2. **Route shape**: how much a stand becomes more concrete for each step it comes closer to the text. This is what the route-only answer reads, and it needs neither the clock nor the speed law (real-motion SCOPE §3.4).
3. **Change of pace**: with at least two windows (three looks) of one writer, how the pace changes from one window to the next; with one window the timed answer reduces to the route-only answer (real-motion SCOPE §3.2).
4. **The settling symptom**: the timed and route-only answers disagreeing for a writer (#55; T-C2).
5. **Counts added up over many stands**: the per-stand answers pooled over many writers, with their starting heights reported (#49).

**What real text cannot show:** absolute pace across writers (the rule's time in calendar days is unknown; a shared rate is a bet that every writer moves at one pace, which costs more than it buys if paces differ by up to a factor of two: real-motion SCOPE §3.2); landing places and landing heights (a stand is never seen to reach the surface and stop: real-motion SCOPE §3.4); direction around the axis (real-motion SCOPE §1.1).

---

## 7. Closing table: what separates each pair

Numbers are from the declared synthetic system, lone cells, the plug-in scoring rule, default starts. [F1] The fourth column leads with what real text could give: the route-only error (no clock, no speed law) and, where measured, the error with each writer's pace fitted. Known-clock figures come second and are labelled, because real text does not give the clock. "Two-way error" is #29's per-pair error at one window. Five-window, per-writer-pace and pooled-stand figures exist only as three-way errors, so they are given as such.

| Pair | What separates them: the shape | What separates them: the motion (synthetic only) | Errors: route only first, then with a known clock (labelled) | What to watch on real text, if the bridge premise held (plain words) |
|---|---|---|---|---|
| **Tent / own distance** | Straight pull: the tent never grows the room, the own-distance drawing can (Lean). Doubling: ×2 against ×8 near the top (paper). Near the top the tent pokes outside the own-distance region; from √2 out it lies inside (Lean). Straight down does **not** separate them: both can grow (Lean). | Pace near the top: own distance 54× slower at (0.15, 0.9); it lands higher (measured, no blur; neither is seen on real text [F1]). | **Route only, one window:** 1.8% at 0.003, 11.6% at 0.01, 32.8% at 0.03. **Each writer's pace fitted** (three-way, five windows, 0.01): 8.3%, against 9.9% route only on the same draws. *Known clock, not available on real text:* 0.000% / 2.1% / 21.7%, the hardest pair from 0.01 up [F5]; three-way with five windows 0.42% at 0.01, 5.6% at 0.03; pooled stands (three-way, plug-in): 0.0% from 3 stands at 0.01; 5.2% from 3 and 0.1% from 10 at 0.03; at 0.1 the last errors left are tent truths. Pooled stands by route only: not measured. | Along each writer's path, how much more concrete his stand becomes for each step it comes closer to the text: under the drawing that keeps each cell within its own distance from the top point a stand comes close to the text while staying more abstract; under the tent it becomes concrete more as it goes. With three or more dated looks of one writer, how his pace changes from one step to the next; this adds little (about eight wrong in a hundred instead of ten (a six-look figure), all three drawings together). Then the answers added up over many writers' stands. Warning signs: a reader who rounds to tenths favours the tent; a coarse step in the "how far from the text" scale favours the drawing that keeps each cell within its own distance from the top point. [F1, F2] |
| **Tent / cone-hanging** | Straight down: the tent can grow the room, the cone-hanging drawing never (Lean). Straight pull does **not** separate them (Lean). The cone-hanging region always contains the tent's (paper). Doubling ×2 against 2 down to 8/7 (paper). | Pace: cone-hanging about 3× faster near the top; lands soonest and lowest (measured, no blur; not seen on real text [F1]). | **Route only, one window:** 4.1% at 0.003, 17.9% at 0.01, 36.1% at 0.03, the hardest pair without the clock. *Known clock, not available on real text:* 0.062% at 0.003 (the only pair with any timed error there [F5]), 0.75% at 0.01, 7.2% at 0.03. *Landing only, not available on real text:* 9.0%, 17.0%, 30.9%. | Along each writer's path, how much more concrete his stand becomes for each step it comes closer to the text: under the drawing that hangs copies of the cone below each cell it becomes concrete fastest of the three; under the tent more evenly. This pair is the hardest to tell apart from the path alone. Then the answers added up over many writers' stands, with their starting heights shown. Warning signs, all toward the drawing that hangs copies of the cone: most stands start low and close to the text; the answer using the dates disagrees with the answer using the path alone (a writer who stops abruptly on the tent's path looks like that drawing); the answer changes with our own choice of how fast cells move. [F1, F2, F3] |
| **Own distance / cone-hanging** | Both straight-down and straight-pull separate them: the cone-hanging drawing never grows the room on either move, the own-distance drawing can on both (Lean). Doubling ×8 against at most ×2 (paper). Near the top: the smallest region against the largest. | The extremes: 150× in pull at (0.15, 0.9); highest against lowest landing (measured, no blur; not seen on real text [F1]). | **Route only, one window:** 0.9% at 0.003, 5.4% at 0.01, 18.7% at 0.03. *Known clock, not available on real text:* 0.000% / 0.05% / 4.3%. *Landing only, not available on real text:* 2.2%, 4.1%, 10.5%. | The same feature of the path at its most different: one stand comes close to the text while staying abstract, the other drops steeply toward the concrete. This pair is told apart even from the path alone: about five wrong in a hundred from the step between two dated looks, when positions are known to a hundredth of the cone's height. [F1, F2] |

[F1] Route shape is read here from the landing heights computed in the synthetic system (the order own distance above tent above cone-hanging at every finite start tried, T-B2, S-B3, W-B1): a stand that reaches the cone's side higher has, over its path, become less concrete for the same approach to the text. On real text the path's shape is what is seen, never the landing.

Sources for the right-hand column (kept out of it so that it stays in plain words) [F7]: route shape, ident SCOPE §2.1(d) and facts T-B2, S-B3, W-B1, with real-motion SCOPE §3.4 for the route-only answer; change of pace and the per-writer pace figures, real-motion SCOPE §3.2; rounding and the coarse step, #52 item 3 (T-C6, S-C2); low stands, #49 (W-C2); the stopping writer, #55 (T-C2, W-C3); the wrong speed choice, #29 (T-C7, W-C4); the route-only answer beside every timed answer, W-033.

Applies to every row:
- **The bar.** Will's bar is "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row" (W-032). In the reader's own coordinates (height and departure each known to 0.01, so the distance from the axis carries 0.014), the one-window timed error is 3.0%, not 2.0%, and the route-only error 31%, not 20% (#52 item 3, measured).
- **Neighbours.** A second stand on the same subject can move a cell's predicted place by more than the bar out to 90° around the axis, under every drawing (#56). The drawings react differently to neighbours (by up to 0.02 at 90°), so a neighbour can push the decision toward one drawing (#56 §1). "Lone" (W-035) needs a definition stricter than "no other stand within about 30 degrees" (#52 item 2, #56).
- **The conversion.** The drawing named depends on how reader numbers become distances on the cone, because that conversion sets the ratio of inward to downward travel the decision reads; the reader's step size alone flips the lean between tent and own distance (real-motion SCOPE §3.3; #52 items 3, 4) [F7].
- **Settling writers.** The checks proposed so far do not stop a writer settling on a target of his own; for targets on any drawing's route the route-only answer names that drawing by construction (#55, F2 there). The timed and route-only answers disagree only for abrupt stops on the tent's route among targets on a drawing's route; for targets off every route the two answers disagree in every batch (the tent by path, the own-distance drawing by dates) (T-C2) [F3].

---

## 8. Flags (carriers, scope and wording)

- **F-1 The field may be four, not three.** The carriers name four candidate drawings: shadow, sector, Minkowski and fin (`CURRENT-POSITION.md` line 271; `RULES.md` E3; TC-020 D6), and no Will ruling drops the fin (the blade). Every page here, the package and every run since 2026-10-23 use three (#38 item 3; #52 item 6). The fin's only recorded reason for exclusion, failing the straight pull, applies to the own-distance drawing too (`Sec_not_neverRaises_pull`), which is kept (#52 item 6). The register (CL-166) names the shadow and the reach (#38 item 2). Which drawings stay in play is a question for Will already in the queue (`20261026-pictures-for-will/QUESTIONS.md`, "Added to the queue"; head's pick there: the four the theory text names).
- **F-2 "Proved" for pairs is a paper proof.** "Two cells never push apart" is called "proved" in #30, QUESTIONS §3 and §7, and W-035's evidence; it is a reviewed prose proof, not Lean, at HEAD 675e1b2.
- **F-3 The closed forms under the leans and the doubling factors are not in Lean.** Lean checks the derivatives of the tent's and the cone-hanging drawing's one-cell formulas, not that the formulas are the drawn room for an elevated cell (#42 §2d; claim `heredity`).
- **F-4 W-031's scope sentence** "close pairs meet before landing under all three" omits its conditions (one height and distance; the tent and the cone-hanging drawing tried at three angles) (#36 EVIDENCE FLAG C2).
- **F-5 W-035's recorded reason** ("one cell already decides the drawing at a hundredth of blur") rests on the known-clock figure; with each writer's pace unknown, one window carries only the route (about 20% error at a hundredth) (real-motion SCOPE §3.2 [F7]). The ruling stands as worded.
- **F-6 The neighbour ranking is not a grid-wide ranking.** The brief's "tent > sweep > sector" holds at the 15 screen-chosen points (tent most at 11, own distance least at 14); #56's review F3 says which drawing moves a cell most over the whole grid is not established, and P0 misranks the cone-hanging drawing. At close range (15°, 45°, covered neighbours) the largest shifts recorded are the cone-hanging drawing's (W-B4) [F4].
- **F-7 Application leakage.** None found in the facts above. The motion reading of real text (cell = a writer's stand on a subject) is the real-motion scope's proposal for the ratification corpus, an application; it supplies no definition used on the three pages.

## 9. What this does not establish, and how to check it

- It does not select, rank or recommend a drawing (W-031; S54). It does not say the declared law describes real writers (W-030 scope). Nothing is adopted, and no carrier, approval or Lean file was changed.
- It adds no measurement, proof or source. Every number is copied from the cited record; a number that appears only in a review is attributed to the review.
- It does not reconcile the three-drawing field with the carriers' four (F-1).
- **How to check.** Each row names its record and section; the #29 per-pair figures not printed in its RESULTS.md (route and landing arms, the wrong-speed-law confusion) are in `records/runs/20261025-ident-test-v4/report.md`, "Confusion matrices ... n = 1, all trials" (blur 0.003, 0.01, 0.03 rows) and "Landed-cell null control". The #55 per-shape counts are in its RESULTS.md §4.3 table "Blur 0.01, five windows, ×1.0". The #56 close-range figures are in its RESULTS.md §1 (F3), §3.3 (F1) and the §3.4 comparison table. Lean names can be checked with `rg -n '<name>' theory/proofs/lean/Obelisk/` and the axiom reports recorded in #42 §6 and #59 §6.

## 10. Review findings applied (starscream, `review.md`, committed at 4956844)

| Finding | Change |
|---|---|
| F1 (medium) | §6 now lists what real text can show (direction of travel, route shape, change of pace from two windows, the settling symptom, counts over many stands) and what it cannot (absolute pace, landing, direction around the axis). §7's right-hand column asks only for those; "moves several times faster", "lands higher" and "creeps against drops fast" are gone. The errors column leads with the route-only and per-writer-pace figures; known-clock and landing-only figures follow, labelled "not available on real text". The motion column says pace and landing are not seen on real text. A note under the table says route shape is read from the computed landing heights. |
| F2 (medium) | The plain-words parts (§1, the "In plain words" paragraphs, §7's right-hand column) use the brief's long names, or "this drawing" on its own page; protocol terms are replaced (dates, path alone, the step between two dated looks, knowing how fast the rule's time runs, added up over many writers' stands, cases where the tent was in force, the method of deciding tried so far, the ways of setting speed we declared). §0's sentence is rewritten to say exactly which parts are plain and which terms they avoid. |
| F3 (medium) | T-C2, page one's plain paragraph, W-C3, §7 and its "Settling writers" bullet now separate the quick settler (disagree: 329 of 351 timed for the cone-hanging drawing), the gentle settler (agree: timed names the tent in 7 of 8 batches) and the stopped rule motion (8 of 8 cone-hanging). S-C3 gives each shape's counts with its own denominator (351 and 354 (the quick settler's two totals and the stopped motion's; the gentle settler's total is 177)). |
| F4 (low) | Page three's plain paragraph and W-B4 add the close-range shifts (15°: 0.109 / 0.103 / 0.194; 45°: reviewer's 0.0574 against 0.047, and 0.046 / 0.044 / 0.081 at one point; covered neighbours 0.009 / 0.024 / 0.057), the screen's underestimate of up to 6.3×, and that the 2–70× overestimate holds only where tested. W-C5 adds the favourable pooled figure (0 of 300 missed). Pages one and two say in plain words that the comparison points were picked by a quick screen; T-B5, S-B5 and flag F-6 say the same for agents. The head's message paired the sweep's 0.194 at 15° with the tent's 0.047 at 45°; the page compares like with like instead (the tent's 0.109 at 15°, its 0.047 at 45°). |
| F5 (low) | "Hardest pair with the clock" now reads "from 0.01 up" (T-C1, S-C1, page one and two plain paragraphs, §7); at 0.003 the tent / cone-hanging pair is the only one with any timed error (0.062%), stated on page three and in W-C1 and §7. |
| F6 (low) | §5's heredity row says Lean proves the result for an encoding of the package's selection with exact membership, and that tolerances, snapping, search and quadrature are not covered. |
| F7 (low) | §0 names the two scope files ("ident SCOPE", "real-motion SCOPE") and every citation uses one of the two names. §5's meeting-angle triple is now in tent / own distance / cone-hanging order (20.3° / 24.5° / 25.6°), with #30's own order noted; T-B1, T-B2, T-B4 and S-B3 give their triples in the same order. |

tracker #67
