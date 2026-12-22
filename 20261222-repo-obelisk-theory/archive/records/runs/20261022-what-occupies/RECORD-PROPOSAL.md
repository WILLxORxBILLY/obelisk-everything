# What the record should state: proposed replacement for DECISIONS.md

```text
run: 20261022-what-occupies
status: PROPOSAL for the lead session's DECISIONS.md (branch claude/fervent-allen-e4b067, currently dfca4be).
basis: full read-back of session_01793CubZJwPoV4Gd8C5dryL (07:04–10:00, all user turns and assistant prose;
  tool results abridged), DECISIONS.md at dfca4be, review.md, tracker issue #6 and comments c1–c2.
author: Fable research session (cranky-wright-746521). Not the lead; not Will. Nothing here is adopted.
edits: this file only. No theory, Lean, tracker or other-worktree edits; no commits.
```

## A. Will's rulings on 2026-10-22, with what each one binds

Quote, then the question it answered, then the binding reading. Where a quote has two readings, both are listed and the record must not pick silently.

**R1. "no, nothing can be placed inside the cone."** (08:36) Answers the thread started at 08:31 ("what does the theory literally say about whether content is considered to be in the state space of A or not?"). Binds: occupants are on or outside the lateral surface, at every moment. This is A13 restated for cells. It adds no new restriction beyond A13 except that it now applies to the one unit that exists.

**R2. "we're ditching the fixity of the height when measuring the departure ray."** (08:36) Three readings exist; the record should list all three and mark the third as the one Will's later words support:
- (a) a cell's height may differ between moments (A10 withdrawn);
- (b) departure is no longer measured along a horizontal line at fixed height;
- (c) the departure ray is the ray from A through the cell, so height varies along it. R7 ("use distance from A as the way to measure and then triangulate") supports (c). Under (c), (a) and (b) follow.
Binds under any reading: A10 ("content fixes the ray") is withdrawn for cells, and `Placement.on_ray` in Interior.lean no longer encodes a current ruling.

**R3. "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units."** (08:36) Binds: one unit, the cell. It supersedes two earlier rulings that the current DECISIONS.md does not mention:
- S13 (Will, 2026-10-09): "Expression is the fundamental unit within the geometric space", and S14: expression preferred to content. Reversed.
- Q10b / G27 revision (Will, 2026-10-11): "The theory names no most-fundamental unit of content." Reversed: cells are the fundamental units.
- Q20c / S51 lines P1–P3 (the ray lines) fall with A10; P4 (compatibility decreases with departure) and P6 (not entailment) survive with rewording.
- S52 formal-encoding approval items 3 and 4 (REVIEW.md:9, :11) cover A10, D10, A9, A6 and D9. Withdrawing A10 reopens an approved group; by changes/README.md the route is a TC record, then the claims register follows. No TC exists yet for the cell rulings.
- TC-018 (ruled) lists "the cell / faction / graded-agent / milieu vocabulary" as separate and unruled. R3 now rules the first word of that list.
- The content/expression split of S47, C03, and Q20b (height and direction belong to content, departure to the expression). Dissolved: a cell is both what persists and what is placed.
Left open by R3: what an agent is now. The current definition (`Agents` in Core.lean: "a cluster of content whose expressions together show a goal-directed pattern", S48) has no referent. See D4.

**R4. "activation is what L2 is measuring."** (08:36) Binds: L2 is activation. THEORY §5 already says "Activation is the magnitude of L2", so this changes no definition. It does require rewording S24 ("L2 represents the expression of the state of the content filling the space. The content, if not expressed, is stateless"), which refers to abolished units, and it makes `stateless_of_unexpressed` in Core.lean inapplicable. It does **not** decide whether L2 stays received (S44) or may be computed from cells; see D5.

**R5. A cell level with A is another A.** (09:38 "In theory, sliding straight out would constitute another A altogether", clarified 09:40 "Wait I thought you meant level with A".) Binds: an off-axis point at height 1 is not an occupant of A's space. Cell domain is 45° ≤ tilt < 90°, i.e. height < 1 for every cell. The "I agree with no" that opened the 09:38 message answered a question Will had misread and is **withdrawn**; it must not be cited for anything.

**R6. "Well yes L3 will have measurably changed but that's the point"** (09:41). Answers: "if a cell slides along its ray from A, keeping its direction from A while its height and distance from the surface change, has anything measurably changed?" Binds: motion along a ray from A is measured change; L3 must register it.

**R7. "[first word elided] both can be true. We can use distance from A as the way to measure and then triangulate our way to "3"** (09:44, message cut off). The elided word carries no content; the record should mark the elision rather than reproduce it. Binds, as far as the words go: the measuring frame is A (distance from A, and by R2(c) direction from A); surface distance is derived from it. "3" is read as L3 by the lead; that reading is plausible from context (the message answers the lead's L3 explanation) but is a reading.

**R8. "We can still measure distance from the surface even if that isn't the reference point"** (09:19). **Missing from DECISIONS.md.** Binds: A is the reference point; distance from the surface remains a measured quantity, not the reference. This is the earliest statement of the frame that R6 and R7 complete, and it should be recorded ahead of them.

**R9. "When did we say the envelope has to contain every single cell?"** (09:47). Not a ruling; a challenge. The lead's answer understates the record: Will answered "yes" to the Q14 text containing "every expression point" (GAPS.md:190–195, RULED), approved A5–A9 as a group (REVIEW.md item 4), and approved THEORY §10 item 4's "expression-containment" condition as W-010 (CL-188, 2026-10-15). A6 is Will's three times over, in wording the formalization session drafted. His D2 answer "Idk yet" reopens a ruled item; record it as reopened, not as never ruled.

**R10. "I say we just focus on measuring L2 because L3 is even more unmeasurable without L2"** (09:49). Binds priority: L2 measurement first. Not a theory change.

**R11. "3 CONCRETE THINGS THAT NEED TO GO TO LEAN FROM THIS SESSION."** (09:59). Binds scope of the next Lean brief to the three items in §E.

## B. Things the record currently states that Will did not decide

These are in DECISIONS.md as "lead's readings" already, or were corrected during the session. Keep them labelled; two need a sharper statement.

1. **Azimuth fixed per cell.** Lead's default. Not ruled. The review (F2) shows the interior two-routes law T24 depends on it. Goes to Will as D1.
2. **Fan rule rejected.** Not said by Will (09:56). But the record should state the logical position, which DECISIONS.md currently leaves vague: R6 and the fan rule as defined in FINDINGS §10 are incompatible, because that rule's gap is constant along every ray from A (FINDINGS §10.4, closed form in §10.1). So the fan rule **as defined** cannot be the rule L3 is built on. What remains open is whether a different A-centred rule, one that includes distance from A, has a role. State that, rather than "the fan rule is open".
3. **"L2 never computed from the geometry."** Existing rule S44, not a new ruling. Will's R4 neither confirms nor reopens it.
4. **"Triangulate to L3."** Reading of a cut-off message. Keep labelled.
5. **The ratification protocol's Ollama Cloud design and the height rubric replacing inverse falsifiability.** Lead's proposals; Will said only "i have ollama cloud". Keep labelled; the protocol file still presents them as Will's. Fix when #5 resumes.

## C. Consequences for the carriers, stated once (CLAUDE.md principle 3)

Keep these four columns apart: Will's ruling → warranted consequence → carrier text affected → Lean status.

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| R3 | content, expression, agent-as-cluster-of-content lose their referents | THEORY §3, §5 (S24), §8 "expression"; CURRENT-POSITION §2, §2a, §3; RULES A6, A9, A10, A12, A13, D9, D10; ONTOLOGY filling layer | `Configurations`, `Agents` (Core.lean) and `Placement` (Geometry.lean:65, with `on_ray` = A10) describe the old units; nothing is false, they are inapplicable |
| R2 | A10 withdrawn; ray dominance (T22) needs the tilt replacement; T23 vacuous; T24 holds only with fixed azimuth and tilt bookkeeping; T27, T28 fail for cells under hull and shadow; T18–T21, T25, T26, T29–T32 hold as positional facts | RULES §E rows T22–T24, T27, T28; CURRENT-POSITION §2a bullets 3–5 | no theorem is falsified; `exprInterior_ray` already proves "only direction from A matters" for one point |
| R5 | domain 45° ≤ tilt < 90° | RULES A13; ONTOLOGY apex note | Boundary.lean's height-1 results (`iotaE_top_half`, `carved_top_eq`, `interior_share_top`, `interior_share_boundary`) now describe non-occupants; keep as mathematics, drop from any cell claim. `iotaE_top_pair` is not in the tree (archive only, per TC-019 and CLAIM-MAP) |
| R6 + R8 | L3 reads a surface-distance quantity measured in A's frame; the drawing rule is still unselected; the fan rule as defined is excluded (B.2) | THEORY §4 "State space"; CURRENT-POSITION §12 | `hull_domResp`, `shadow_domResp` unchanged; `two_routes`, `residuals_oppose_needs_mixed` inapplicable to cells |
| R4 | reword L2's gloss; `stateless_of_unexpressed` inapplicable | THEORY §5; CURRENT-POSITION §3 | — |

## D. Decisions still Will's, each as one question

1. **Azimuth.** Does a cell keep its azimuth (its local/global–input/output character) across moments? Yes keeps T24 with tilt bookkeeping; no leaves only the direction-containment certificate T25.
2. **Containment (A6).** Must the drawn state space contain every cell? Yes keeps hull/shadow and T29–T31 as they are; no needs a declared inclusion rule, and the zero-gap equivalences become conditional on it.
3. **Reading of R2.** Confirm reading (c): a cell's departure is measured along the ray from A through it, with surface distance derived. If instead only (a), the frame question stays open.
4. **Agents.** The live definition is W-008 (Will, 2026-10-15), not S48: "An agent is what works on content such that, to some varying degree, that content is expressed. The reference state is an attractor." With content and expression gone it has no referent. Is an agent what works on cells such that they are activated (the minimal rewrite of W-008), a cluster of cells (Will's own note, `.arkenos/obelisk-notes/Ontology.md`, 2026-10-21: "an ontology of the agent or cluster of cells"), a graded predicate with "faction" as the collective noun (the 2026-10-19 term sheet Will said "I'm aligned here" to), or retired?
5. **L2 from cells.** Does L2 stay received (S44), with per-cell activation only an application's declared breakdown, or may it be computed from cells by a declared aggregation? The unitization check (2026-10-21) supports a capacity-weighted fraction as the only subdivision-invariant form if it is computed at all.
6. **A-centred rule with distance.** Is any drawing rule that reads direction and distance from A (not the direction-only fan rule) to be examined, or is the surface-distance family (hull/shadow) the only one in play? For the record, the candidates already named are hull, shadow, reach (SIGNATURE Σ-F34, "not selected"), Will's cylinder (GAPS.md:106, 2026-10-11), Will's Gaussian bell (Discord 2026-10-18) and "penrosing it" (2026-10-19), and now the sector rule (FINDINGS §11). S54 says the shadow rule is not to be promoted to universal theory; the viewer's hard-max shadow is a viewer choice (TC-018).


### Will's answers, 2026-10-22 (this session, plain questions)

| # | question | Will's answer (verbatim) | binds |
|---|---|---|---|
| D1 | azimuth fixed per cell? | "Can change" | azimuth is free. T24 (interior two routes) does not survive for cells; only the direction-containment certificate T25 orders the interior residual. "Moved in / moved out" bookkeeping is not a complete route list; the review's F2 counterexample (a turn) is a live case, not a hypothetical. |
| D2 | envelope must contain every cell? | "Idk yet" | reopened. A6 stays in the text carriers (G08/Q14, REVIEW item 4, W-010 are Will's); Lean's `StateSpace` never encoded it. No citation of A6 may present it as settled while this stands. |
| D3 | reading of "ditching height fixity" | "Different heights at different moments" | reading (a). A10 withdrawn across moments; departure stays measured from the surface at the cell's current height, d = r − (1 − h). Reading (c) is not ruled. |
| D4 | agent = cluster of cells, or retired? | "Unsure" | open. `Agents` in Core.lean has no current referent; leave it, do not rewrite. |
| D5 | L2 supplied or computed from cells? | "Unsure" | open, but note it would reverse three Will rulings, not one: G14/S44 ("Yeah, receive"), Q10b ("L2 is received, never computed from the units. Applications may break L2 down by unit") and S48. The per-unit breakdown was ruled for agents; with agents unreferenced it has no theory home, which is the real question. No aggregation formula is to be drafted as adopted. |
| D6 | examine a distance-aware A-centred drawing rule? | "Not done" | examine it. Scope: a rule reading direction and distance from A, admissible under A5–A8, registering motion along an A-ray (R6). Research item, not a selection. |
| D7 | same cell after a turn? | "same cell" | identity is by label, not by direction, at the level of the theory. Note the standing carriers push identity across records to the application (THEORY.md:61, :359; RULES E4/CL-178), and on 2026-10-19 Will said "Let's leave cell identity entering the state as open for delib." D7 is the first answer to that; the record should say it rules the theory level and leaves the application's identification method where it was. |
| D8 | two cells at one point? | "unclear" | open. Configurations are sets of labelled cells; the geometry treats coincident cells as one point until ruled. |
| D9 | examine the A-centred distance-aware rule now? | "Go ahead" | FINDINGS §11 (this run). |
| D10 | L2 a degree or an amount? | "L2 is a degree" | reflexivity holds: a system of identical cells at activation x has L2 = x whatever their number. Not new: G14 already has Will's "L2 is essentially the degree of possible expression, so it scales from zero to one" (2026-10-11); D10 confirms it in cell vocabulary. The aggregation characterization (section I) applies in full if L2 is ever computed from cells. "the spatial mapping of the cells is idk, separate but related, to L3?" — recorded as Will's question. What the theory says: positions enter L3 through the gap and the drawing rule; the theory does not *calculate* L2 from coordinates (THEORY.md:148), and the activation–shape relation is unspecified, "infer neither an effect nor independence" (activation-reading brief, operating-context). The open question from the 2026-10-21 concept map, "can a cell become more excited at the same departure, or is greater excitement what greater departure represents?", is still unanswered. |
| D12 | activation = directedness toward A (what the MEG instrument in `package/src/obelisk/meg.py` measures) or intensity of activity (what the viewer's `a_i` gate encodes)? | not asked | open; listed in the lead's DECISIONS.md. "Degree" (D10) does not close it: both readings are degrees. |
| D11 | carry coverage alongside L2, or Unsigned only? | "i'm not sure on 2" | open. Until ruled, a partially observed L2 is Unsigned under S42; the "(value on observed cells, coverage)" pair is not a category the State Law has, and a coverage over cells names a measured population that S28 item 3 forbids the definition to name. The pair is a proposal for Will, not an interim rule. |
| D16 | should two cells on opposite sides count the space between them as gap (the hull's "bridge")? | "no i don't believe so" | position, not a selection. The convex hull is removed from the candidate list for the L3 rule on this ground (it stays as mathematics and as the T29–T31 witness). Every remaining candidate is a union rule (shadow, sector, Minkowski, fin), so the gap, like the interior residual, is a union of what each cell adds. Shadow and sector remain the two in front; their difference is the weighting of distance from A. |

## E. What goes to Lean (R11), with status

The lead's three items (10:00) are sound. Status against the current tree:

1. **`exprInterior_tiltDom`.** New. Statement: for `TiltDom p q` (same azimuth, `1 − q.2 ≤ c(1 − p.2)` with `q.1 = c • p.1`, `c > 0`), `exprInterior {q} ⊆ exprInterior {p}`, with `p.2 ≤ 1` and cone points `r.2 ≤ 1`. The review's F7 proof (two linear cases, as in `pair_rayDom`) is correct and needs no tilt bounds. `exprInterior_ray` (Interior.lean line 767) already covers scale invariance; do not re-prove it.
2. **A `Cell` placement without `on_ray`, height < 1, and restatements of the Placement-stated theorems only.** T18, T19, T21, T25, T30 are already on `Set Point` and apply to cells unchanged; what needs restating is the Placement-stated zero/positivity wrappers (T20, T29, T31, the DiminishingReturns wrappers) and a cell model for non-vacuity (the current models MA/MB fix `on_ray`). T26 has no declaration. After Will's answer that azimuth can change, `azimuth_const` can only be a hypothesis of a conditional theorem, never a field of `Cell`. Nothing deleted; built alongside `Placement`.
3. **The T28 failure under hull.** One cell, P = (3,0,0) → P′ = (0.05,0,0.99): the share `iotaE` rises 0.2918 → 0.3735 (so `irv` = share·π/3 rises 0.3056 → 0.3911; circle-segment formula, R = 3 → 5); hull gap falls from ≥ 1 − π/6 = 0.476 (tetrahedron in x ≥ 0) to ≤ π(a + a²) = 0.243 with a = √2·|P′ − A| = 0.0721. Both bounds are elementary. The same move also refutes T27 under tilt bookkeeping and, cheaper still, refutes T24 (`interior_growth_routes`) under departure bookkeeping: departure falls 2 → 0.04 (an `Inward` move by Interior.lean:540) while the interior share rises, with no appearance; that needs only CircleSegment/RelDeparture, no hull bound.
4. **The azimuth-turn failure of T24** (live since Will's answer that azimuth can change). Two cells at one tilt, same azimuth then opposite: `irv` 0.3056 → 0.6111 with no appearance, cessation or tilt change. The values are already proved in Arrangement.lean (`witness_joint_same` = F 1, `witness_joint_opp` = 2·F 1, `arrangement_matters`); only a cell wrapper is missing. A set version of the TiltDom lemma (`exprInterior_tiltDominated`) is also needed for multi-cell states.

Not in the three, flagged by the review (F1) and worth a fourth item once the bound is found: T27 failure under **departure** bookkeeping, (0.5,0,0.9) → (1.41,0,0), departure 0.40 → 0.41, hull gap 0.118 → 0.0705. The upper end has a closed form; the lower end (gap at an elevated cell ≥ some elementary bound > 0.0705) is still Monte Carlo.

Done means: builds, axiom reports name only `propext`, `Classical.choice`, `Quot.sound`, and no definition among them is adopted on the strength of the build.

## F. Corrections the record should carry against FINDINGS.md (this run's own file)

The review's F1–F9 stand. In particular the record should not cite from FINDINGS: §0 item 4 as proof that T27 dies (it proves T28 dies; T27 needs F1's second example); §3's claim that coupling and influence are placed in the transition law "by rulings already in force" (they are consistent with TC-016/TC-018, not ruled); §7's falsifier about tilt below 45° (wrong for nesting); §10.2's treatment of h = 1 as Unsigned (superseded by R5); §10.3's "the Lean proof is the existing `hull_domResp`" (an overclaim; no proof exists). §10's closed form and the side-by-side numbers were independently verified by the lead and stand.

## G. Actions taken in the session and their approval status

| action | Will's words | status |
|---|---|---|
| CLAUDE.md with Optimus principles, six agents, runs README (e54317e) | "yeah commit them" (07:30) | approved; the lead's later self-flag ("I took 'alright let's get to work' as a yes") understates this |
| worktree-separation rule (9f2cd84) | "yes" (07:34) | approved |
| local Lean install (elan, 4.34.0, Mathlib cache copied from `founder`) | "just put lean in the cloud then" (07:49); "fuck it we'll figure this out later" (07:54) | done before Will's preference was stated; not approved; parked under #4; reversible |
| lean-lsp-mcp registered at user scope in `~/.claude.json` | none | not approved; affects every project on the account; reversible |
| Ollama Cloud written into the protocol as design; height rubric as replacement | "i have ollama cloud" | lead's proposals, presented as Will's; fix wording when #5 resumes |
| discard of the untracked ONTOLOGY.md formatting edit in the main checkout; close #1 | "okay discard. yes." (07:56) | approved |
| ratification debate as the domain; protocol drafted and reviewed; paused | "nah jk the ratification debate" (08:17) | approved as domain; paused by the lead at 08:50 |
| FINDINGS.md copied into the lead's branch and committed with review (32b4ce3) | none needed (record keeping) | fine; note it is a copy of this worktree's file at that time, without any later change here |

## H. Tracker issue #6: what its comments should say after this

c1 and c2 are each marked CORRECTED and partly contradict each other (c1: ray motion open; c2: ray motion is measured change). Replace with one closing comment: R5, R6, R7, R8 as above; fan rule as defined excluded by R6 (not rejected by name); D1–D6 open; review filed; three Lean items briefed. Status should move to "review" until Will answers D1–D3, since the change set cannot be drafted without them.

## I. Aggregation evidence (Letta, 2026-10-22 04:01/04:07) and what it means for D5

Filed verbatim at `evidence/aggregation-characterization.md`. It is the lead's runner-up research prompt, run by Will on an agent with no Obelisk context, in two passes; the second pass follows Will's steer to treat missing evidence as partiality and to make the reference measure central.

**Checked by this session.** Every hand number in both counterexample tables is right (test configuration {(2,1),(1,0)} and its refinement). Proposition 2 / Theorem 2 (weights must be proportional to size, by Cauchy's equation with positivity) is correct. Theorem 3 reduces to the Kolmogorov–Nagumo–de Finetti theorem as stated; the grain argument is sound. Theorem 4 ((N)+(L) ⇒ plain ratio) is a two-line proof and correct. The interval [κa, κa+1−κ] is tight. The pass-2 observations that nesting plus reflexivity imply refinement, and that the three together imply intensiveness, are correct and new relative to pass 1. Not checked: the citations' page and theorem numbers; the thermodynamic example with temperature-dependent heat capacity (the report itself flags it).

**Relation to the 2026-10-21 unitization check.** That check showed by one example that the capacity-weighted fraction survives a representation-only split and the unweighted average does not. This report is the general theorem behind it, with the converse: under refinement, nesting, reflexivity and additivity of the active amount, the capacity-weighted ratio is the *only* rule.

**What it binds for Obelisk, if Will ever lets L2 be computed from cells (D5):**
- The application's declared freedom is exactly two things: an additive size measure on cells (capacity) and one recalibration φ. Nothing else is admissible. THEORY §5's "measurement, weighting, aggregation, and calibration" collapses to (ν, φ), with weighting forced to be ν itself.
- The geometry cannot supply ν. Cells are points; neither distance from A nor departure is additive under splitting a cell into parts. This is the theorem form of FINDINGS §0 item 1 (the activation share is the one datum the cone cannot supply).
- Agents that contain agents (S48) are the nesting axiom (K). A faction or agent that reports an activation to its parent must report its capacity too, and threshold rules ("fraction of cells above θ") are killed by nesting, not by refinement. C-037's locked clusters would be subject to this.
- The State Law's separation of known zero from missing evidence is reproduced from first principles: missing makes the aggregate undefined (Unsigned), known zero is a value (contradictory with L1 = 1). Partial coverage κ is the one extra number an application must carry; S28's "do not repair by inventing observations" is the report's "no imputation".

**What it does not decide.** Whether L2 is computed at all (S44 stands; D5 open). Whether Obelisk's activation satisfies reflexivity (N): that a system of identical cells all at activation x has L2 = x however many cells there are. (N) is the axiom with Obelisk content; without it L2 could be an amount rather than a degree, and the whole characterization changes. That is the plain question to put to Will.

## J. Audit 3 (Lean, package, other worktrees): what the proposal missed

From a read-only Sonnet audit on 2026-10-22, spot-checked by this session (Placement at Geometry.lean:65; `iotaE_top_pair` absent from the tree; Arrangement.lean witnesses at :249/:254/:268; viewer lines; the untracked decisions file). Corrections already applied above to sections C and E; the rest:

1. **A pending approvals list in old vocabulary, dated before the rulings.** `theory/DECISIONS-20261022.md` (untracked, worktree repo-work-741609, written 02:09 on 2026-10-22, i.e. six hours before Will's 08:36 rulings) asks Will to approve nine Lean-proved items plus CL-209 "by number". Items 3, 4, 6, 8 say "expression"; item 5 would adopt "one expression at height 1 with positive departure carves exactly half", which R5 now makes a statement about a non-occupant; item 4's equal-heights clause presupposes A10. **Hold it or reword it before Will replies**; an answer by number could adopt text the rulings supersede. Its branch also edits RULES.md E6 and TRACE.md, a merge touch when carriers move.
2. **The viewer and worlds encode A10 and the content/expression split.** `package/viewer/src/app.js` :51 (fixed height and direction per expression, only departure moves), :121–122 ("expressed iff a_i > 0.04. Unexpressed content is stateless"), :353 (L2 per group = equal-weight mean over a fixed 14, not capacity-weighted); `worlds/planted.py` and `worlds/sorting.py` build fixed rays per content and move only departure, so neither can represent height change or A-ray motion; `geometry.py` :75 admits height 1 off the axis. None of this is theory, but all of it will disagree with the carriers once they move, and the sorting world uses "cell" in the source paper's sense, which now collides with the theory's term.
3. **Drawing rule in code:** the viewer uses the shadow rule only; `drawing.py` has hull and shadow side by side; no A-centred rule exists in code. The sector rule of FINDINGS §11 would be new code.
4. **L2 in code:** `meg.py` measures directedness of one system-level policy, no per-cell quantity, no aggregation; `window.py` takes L2 as a supplied scalar. This is the directedness-vs-intensity split now listed as D12.
5. **Lean domain mismatch with R5:** `Place.Outside` (Geometry.lean:39) and `Applicable` (:123) admit height 1 off the axis; a `Cell` type needs an explicit `h < 1`. In Lean, containment of points by the drawing (A6) is built into `drawn` (Interior.lean:963) but not into `StateSpace` (Residual.lean:22); that is exactly the D2 dividing line.
6. **Stale prose that will contradict the rulings once carriers move:** Interior.lean header :25–27 ("A10 across moments … RULED by G33"); `theory/proofs/CLAIM-MAP.md` sections reference-geometry, interior-core, exterior-links, boundary, arrangement; `theory/formalization/LEAN.md` §2 (S24, G24 rows), §3 item 2, §7; the ratification protocol (fervent-allen) is written in content/expression terms and its D5 ("does the height relaxation extend to direction?") is now answered by D1.
7. **Not re-verified by the audit:** hull volumes (no numpy in its Python); no Lean build.

## K. Audit 2 (theory carriers): what section C missed

From a read-only Sonnet audit on 2026-10-22, spot-checked by this session (W-008 at APPROVALS.jsonl:42; REVIEW.md:9–11; changes/README.md:11; S13/S14 at APPROVALS.jsonl:3–4). The superseded-rulings list in section A was extended with S13, S14, Q20c P1–P3, S52 items 3–4 and TC-018's reserved vocabulary; D4 now cites W-008. The rest:

1. **The A10 family is wider than RULES A10.** THEORY.md:108 and :268; CURRENT-POSITION.md:61; CLAIMS CL-022, CL-101, CL-120 (all approved); SIGNATURE Σ-F28; SYNTAX T-Ray; ONTOLOGY.json I25, locatedIn, compatibilityOf; ONTOLOGY.md:49; TRACE.md:68; LEAN.md:53; CONNECTED-RESEARCH.md:21, :162, :268; C-037:9, :18; GAPS.md:279–280 and Q20c P1–P3. Lean: `no_migration` (Interior.lean:512), `dominated_of_outerLE` (:584), `Placement.same_content_place_eq_iff` (Geometry.lean:84), DiminishingReturns.lean:203–242. Every one of these must be touched by the cell TC, not just the A10 row.
2. **Adopted interior consequences that rest on A10** (APPROVALS INTERIOR, INTERIOR-SCOPE): THEORY.md:294 (outermost per content), :296–301 (appear/cease/move routes); CURRENT-POSITION.md:96–97 (CL-034); ONTOLOGY.json I30; TRACE.md:86–87; CLAIM-MAP interior-core. These are Will-adopted and become inapplicable to cells; their withdrawal needs the same TC.
3. **T27/T28 prose carriers** beyond RULES §E: THEORY.md:307–309; CURRENT-POSITION.md:100 (CL-035); ONTOLOGY.json I31; CLAIM-MAP exterior-links.
4. **Height 1 (R5) touches more than A13:** RECONCILIATION-20261020.md:43 and :77 assert height-1 off-axis points are admissible (now contradicted); T13 `input_at_every_height` (RULES.md:95, CLAIM-MAP:39) becomes [0,1); D10 `Applicable` and `applicable_of_height` admit height 1; E5 "at A's own level input opposes output" (RULES.md:163, W-004/CL-180) has its stated locus excluded, the consequence surviving only for cells below A's level; TC-019:83–99 and PROOFS.md:37 cite the top-height results. Phrase R5 as an exclusion from the occupant domain, not as "a cell level with A is an A": ONTOLOGY I02 and SYNTAX T-Ax forbid any relation from an occupant to an Axiom.
5. **L2 wording tied to abolished units,** beyond S24: APPROVALS.jsonl:13 (S28 item 3, cosigned, "L2's meaning is S24"); ONTOLOGY.json:281; CONNECTED-RESEARCH.md:23; GAPS.md:58 (the stated rationale for G01/S44, which needs re-grounding though the ruling stands); GAPS.md:286 ("L2 is how much content is expressed", an amount reading that D10 "degree" now overrides). Support already present for D10: THEORY.md:339–342 keeps L2 distinct from capacity, which is the separation the aggregation characterization needs.
6. **"Received, never computed"** is carried at THEORY.md:148, :164; CURRENT-POSITION.md:116, :120, :122, :154, :247; SIGNATURE Σ-F18; ONTOLOGY I24, mayDisaggregate; GAPS G14, G27; TRACE.md:33, :70; and CURRENT-POSITION.md:271 / TC-018:39–40 ("equal endpoint configurations give equal readings with the same supplied L2"). If D5 ever goes the computed way, all of these move together.
7. **Containment (D2):** carried at THEORY.md:118–123, CURRENT-POSITION.md:69, :275, RULES A6 (CL-097), SIGNATURE Σ-F10, GAPS G08, ONTOLOGY I20/boundedBy. The Lean `StateSpace` does not encode A6 (CLAIM-MAP.md:43–45); `drawn` does. C-039:23 already allows an envelope that need not contain every point. So section D2's "A6 stays as encoded" should read "A6 stays in the text carriers; Lean never encoded it."
8. **Cell identity (D7):** carriers say identity is an application declaration (RULES E4/CL-178; THEORY.md:61, :296, :359; CURRENT-POSITION.md:102/CL-208; C-037:14; C-038:41), and A9/Σ-F8/atMoment make an expression a once-per-moment object. Will's "same cell" makes the configuration a set of (label, position) pairs; the bookkeeping words of W-009/CL-156 ("moved in / moved out") do not cover a turn.
9. **The conjecture files use "cell" in another sense:** C-037 ("one cell = one content ray"), C-036, C-038. Rewording items; the "cell = one ray" application choice is superseded by R3.
10. **Departure's frame (only under R2 reading (c), which Will did not choose):** THEORY.md:82 "height, direction, and departure are true scales" (S49/G29) and D2 would need restating. Under Will's reading (a) they stand. TC-019 stands.
11. **"Nothing inside the cone" (R1):** no carrier places content inside; loose wording at THEORY.md:47, CURRENT-POSITION.md:25, ONTOLOGY.md:149 (Will's reality/representation/expression gloss) and C-013 should say the interior is an accounted region, not a place cells are.
12. **R6 and the interior:** T18 and `exprInterior_ray` make ι blind to motion along an A-ray. One sentence is needed saying ι cannot stand in for the L3 that R6 requires (consistent with "ι is never a reading").
13. **Unblocked by D1 (azimuth free):** CONNECTED-RESEARCH.md:154 ("does not license circular movement for an expression whose content fixes its ray") is now wrong as written; C-007 and C-011 (directional circulation, internal motion) are unblocked, not contradicted.
14. **Register:** CLAIMS CL-005, CL-006, CL-012, CL-022, CL-038, CL-097, CL-101, CL-119, CL-120, CL-162, CL-163, CL-178, CL-208 are approved and need supersession entries once the TC is ruled.
15. **Not reached by the audit:** theory/current-source/, theory/sources/, proofs/upstream/, APPLICATIONS-AND-SOURCE-HISTORY.md, SECTION2-DRAFT.md, WILL-REMARKS.md, and the pointer-only conjectures C-002–C-009, C-030, C-031 (C-030 "a point on the cone at fixed height" and C-007 may depend on fixed height or direction).

## L. Audit 1 (arkenOS record and prior rulings): what the proposal missed

From a read-only Sonnet audit on 2026-10-22, spot-checked by this session (GAPS.md:190–195 and :145–147; APPROVALS W-010; the Ontology note; the 2026-10-19 #obelisk-3d transcript lines 1102 and 1289). Corrections applied above to R9, D2, D4, D5, D6, D7, D10, D11. The rest:

1. **R2 supersedes two Will rulings, not one axiom:** Q20b ("yes", 2026-10-11: content fixes the ray, only departure varies) and the 2026-10-12 INTERIOR adoption, whose Lean header records Will's "okay i want to rule on this now. this was a valid pass and it belongs in the theory formally" and lists "A10 across moments" as ruled by G33. Saying T23/T24/T27/T28 "no longer apply to cells" therefore overrides a Will adoption; the TC must say so. Reading (c) of R2, which Will did not choose, would also collide with THEORY.md:108 ("not a ray from the apex").
2. **R5's base case already exists:** REVIEW.md item 3 (Will: "yeah A itself is exactly the apex, no?" / "right"; "content at height 1 approaches A without occupying it") and S10 ("in order for the axiom to change so must the space"). Cite them as the precedent R5 narrows A13 against.
3. **R1's precedent:** S13 already says in Will's words that expressions fill the space outside the cone.
4. **Section I overclaims on the unitization check.** The 2026-10-21 check was a one-example toy, qualified by its reviewer; the "only subdivision-invariant form" is the Letta theorem's, not the check's. And Will redirected that thread toward cell mass, size and density as a physical question, with "does cell size denote amount/capacity, current excited amount, or granularity?" left open. So "the geometry cannot supply ν because cells are points" goes beyond the record: the theory's points do not carry size, but Will has not ruled that cells have none. Also, S48's "no smallest unit" was what made refinement invariance a requirement; R3 names a fundamental unit, so whether refinement invariance still binds is itself unexamined.
5. **Activation as presence.** The viewer and the 2026-10-19 Hermes reply make activation a gate ("in the state iff a > 0.04"), resting on S24. R4 removes S24's "unexpressed content is stateless", so whether a cell with activation 0 is present in the configuration (placed, counted in the denominator, drawn) is now undecided. This is a plain question for Will and it bears on D5, D8 and D11.
6. **Activation weighting.** Will's standing, low-conviction leaning toward activation-weighted readings (activation-reading brief; operating-context; "pairwise activation", 2026-10-19) and the undecided "does activation change the total reading or attribute an existing total" are context D5 should carry.
7. **Charge and C-037.** Will's "charge isn't a reading by itself per se, it's a latent catalyst that interacts with 'content'" (2026-10-19) and C-037 (cells as loops on fixed rays; charge as coupling catalyst) are carriers of the withdrawn fixed-ray model, and the catalyst's stated object ("content") loses its referent. W-014 lists cell/faction/charge vocabulary as not ruled. The Python worlds (`planted.py`, `sorting.py`) are the lab's carriers of the same model.
8. **Will's own words for the unit:** "Cellular framework for the statespace" (2026-10-18) and "probably should start with the cell fundaments and mechanics and pairwise activation and factions and agents stuff first" (2026-10-19). R3 is the ruling those anticipated.
9. **Not reached by the audit:** the 20261020-* runs, the full #hermes channel file, the dialogue transcripts under theory/sources/, and several 20261021 runs (baseline-consolidation, entrance-curation, measurement-recovery protocol, agency-adviser PDFs).
10. **Process note:** the audit agent created and deleted one scratch script in the session scratchpad; no repo or worktree file was touched.

## M. Plain questions the audits add for Will

1. Is a cell with activation 0 present in the configuration (placed, drawn, counted), or absent?
2. Do cells have a size or capacity of their own, or are they points with a declared weight only?
3. Agent: what works on cells, a cluster of cells, a graded predicate with faction as the noun, or retired?

Will, 2026-10-22, to all three: "i don't know these things." All three stay open (D13–D15). Nothing may be drafted as adopted on any of them; the viewer's current gate (absent below 0.04) is a viewer choice, not a ruling.

## N. Letta drawing-rule run (in progress): what its reasoning trace already establishes

Will pasted the agent's thinking trace (not yet its report) on 2026-10-22. Treat as provisional until the report lands. Three things in it are checkable now and hold:

1. **An exact one-cell hull gap.** For one cell at depth `t = 1 − h` and tilt α (R = tan α): `g_hull = t · (√(R²−1) − arccos(1/R))/3`. Against this session's Monte Carlo: (0.5, 0.9) 0.1177 vs 0.116; (0.95, 0.81) 0.2235 vs 0.226; (0.9, 0.5) 0.0858 vs 0.088; (0.9, 0.7) 0.1598 vs 0.161; (1.41, 0) 0.0708 vs the review's 0.0705. This closes the review's F1/F5 gap: the T27-under-departure counterexample now has closed forms on both sides (0.1177 → 0.0708 while departure rises 0.40 → 0.41) and is Lean-ready. It also shows the hull's one-cell gap is itself a product of a distance-type factor (depth) and a direction factor, so "surface-distance rule" versus "A-centred rule" is a difference of weighting (depth × g_cone versus s³ × Ω), not of kind.
2. **The sector solid angle by Gauss–Bonnet**: the same Ω(α) as FINDINGS §11.2, derived independently; the trace notes the no-truncation range needs care above s = 1 (the sector's deepest direction is the axis, so the base cut starts at s = 1; the trace's "√2" refers to the ball meeting K's rim).
3. **The union-of-hulls (shadow) rule is a closure operator**; its fixed points (K-star-convex sets) form a Moore family. The trace frames admissible rules as Moore families, which is the right general setting and matches the Lean `ClosureOperator` requirement in `DomResp`.

Notation clash to watch when the report is read: Letta writes ρ for distance from A and θ for tilt; FINDINGS writes s and α, and uses ρ for relative departure d/(1−h).

## O. Letta envelope-rule report (2026-10-22): what it establishes for D6

Filed verbatim at `evidence/envelope-rules-characterization.md`, with the notation map and what this session checked in its header. Everything checked holds: the hull one-point gap, Ω in both forms, V as the circle-segment carved volume, and the Minkowski one-point gap against Monte Carlo.

**What it settles (as mathematics, under Will's R6 taken as an axiom):**
1. **Direction-only rules are excluded by theorem.** Any gap monotone in the interior's own order (inclusion of direction cones at A) is constant along rays from A and so cannot register radial motion. The fan rule of FINDINGS §10 is the "conic hull" of this report, admissible except for exactly that axiom. This is R6's consequence as a theorem, not a reading.
2. **The most the exterior can share with the interior is a factorization.** On one cell every admissible rule examined gives gap = (radial factor) × (direction factor ordered like the interior). Hull and shadow: depth × fan gap. Sector: distance³ × Ω. A "fin" rule can make the direction factor exactly the interior's carved volume, at the cost of convexity. For several cells no rule reproduces the interior's volume, and the report conjectures none can.
3. **Union rules are dominance preorders.** A rule built as "cone ∪ per-cell region" is a closure operator exactly when its per-cell regions nest hereditarily; the preorder "q is covered by p" is then the dominance order, and the gap is a coverage functional (monotone, submodular). FINDINGS §11.4's A-dominance for the sector rule is an instance. The convex hull is not a union rule and is not submodular: two cells at the base a quarter-turn apart give a hull gap of 0.633 against 0.457 for the two separately (the "bridge"). Not re-verified here.
4. **Its recommendation is the shadow rule** (union of per-cell hulls), reported together with the interior residual: closure operator, rotation-invariant, zero exactly on the surface, strictly radial, respects both single-point dominance orders, convex per cell, exact one-point gap, submodular across cells, no hull bridges. This is Obelisk's existing shadow candidate and the viewer's current rule, recommended by an agent that had no Obelisk context, for stated reasons.
5. **New candidates on the table:** the Minkowski sweep (cone swept along the segment from A to the cell; convex per cell; exact one-point gap `t·E·(3 − 3t + t²)/3`, verified here) and the fin family (bounded per cell; the only bounded candidate listed; trades convexity and one dominance order for it).

**What it does not settle:** the drawing rule remains unselected (S54; §12). Its (Rad) axiom is Will's ruling imported as an axiom; its (Zero) axiom is T29's content; its "V" is `irv`. It does not treat the T28 replacement (mixed moves) or multi-cell closed forms, and it frames the hull's non-submodularity as a cost without saying whether Obelisk wants bridges (two cells on opposite sides enclosing the space between them) counted. That last point is a plain question for Will if the hull is ever preferred.

**Net for D6:** the field is now hull, shadow, sector, Minkowski, fin, with the fan/conic rule excluded by R6 and the cylinder failing the zero condition. Two independent derivations (this run's §11 and the Letta report) agree on the sector formula; the Letta report's own pick is the shadow rule. If Will wants a single recommendation from this session: shadow, with the sector rule kept as the A-centred alternative, because shadow is the only candidate that is already in the carriers as a named candidate, already in the viewer, exact for one cell, submodular, and now independently recommended.
