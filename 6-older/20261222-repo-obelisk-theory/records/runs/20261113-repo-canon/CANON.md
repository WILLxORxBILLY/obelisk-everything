# CANON: what is, and what is not, part of Obelisk's theory and model

Tracker #215. Agent-written 2026-11-13 by the worker session "repo canon" (branch `claude/repo-canon-7d3f4b`). This page is a map, not an authority: it adopts nothing, rules nothing and changes no text. Authority stays where it is: Will's words, recorded in `theory/APPROVALS.jsonl`, carried by a change record into `theory/CURRENT-POSITION.md`, put on `main` by the Head on his word. Nothing here is read as activation, and no meaning is proposed for anything he holds.

**Pins.** `main` = `neworigin/main` = `98cc235a`. The Head branch `claude/head-b7231f99-20261113` at `78c6c978` holds W-099 to W-104, TC-042 and TC-043, C-081 to C-085 and the #214 check changes; it is **not on `main`**, though Will's words already cover pushing it once its checks pass (ledger rows 477, 480, 482). "CP n" = line n of the approved text on `main`; "CP-H n" = line n on the Head branch (used only for lines that exist only there). Ledger rows are line numbers of `research/history/decisions.jsonl` on the Head branch (rows 1 to 471 are identical on `main`).

## How to read the status column

| Status | Meaning |
|---|---|
| **In force** | His words → an approvals row → a line of the approved text on `main`. |
| **In force, Head only** | As above, but the line exists only on the Head branch until it is pushed. |
| **Ruled, not carried** | His words are in an approvals row (or plainly rule in the ledger) but no approved line says it. |
| **Stated, not ruled** | His typed words in the ledger, recorded as a statement; nothing adopts them. |
| **Candidate or proved mathematics** | A record or a Lean theorem; "adopts nothing" by design. |
| **Open** | The approved text or an approvals row says it is open. |
| **Held by him** | He has said to wait, or the record lists it as his and not to be pressed. |
| **Superseded** | A later ruling of his withdrew or replaced it; kept in `theory/history/CURRENT-POSITION-superseded.md` or in the approvals file as history. |

**How his words reached the record**, given with every quotation: *typed*; *button label* (the text equals a reply button's label, and the transcript does not show whether he clicked or typed it); *click*; *paste* (a block he pasted, with no typed words of his around it; its wording may be another assistant's, and it is acted on as his direction only because the message is nothing but the paste); *relayed* (from another machine, not seen first-hand here).

**Lean status.** *Core*: a module imported by `theory/proofs/lean/Obelisk.lean` (55 modules on `main`, 54 on the Head branch, which takes `ConeDynamics` out). *Out of root*: built and axiom-checked separately. All axiom reports on record name only `propext`, `Classical.choice`, `Quot.sound`. **Being in the core build is not a test of being theory**: the core build on `main` holds `Interior` (the angle test from A, removed by W-091), `Consequences` (E7c on Will's then-candidate cylinder, removed by W-092), `Cells` (cells whose place may change, withdrawn by W-090) and, since `98cc235a`, the trunk with 27 modules it uses (28 imports in all), moved in on the Head's reading, not as a theory choice (W-098's binding; ledger row 471, "Yes, merge and push", button label).

## The answer in one table

| # | Element | Status |
|---|---|---|
| 1 | The axiom A, its local space, the invocation | In force |
| 2 | L1: whether A is operative | In force; **contradicted by the pasted top-point line on the Head branch** (DECISIONS 1) |
| 3 | The cone: unit height, base radius 1, 45° sides, apex A, same for every A | In force |
| 4 | One unit for height and horizontal distance | In force as a line with no ruling tag; implied by 3 |
| 5 | What the 45° means | Open; held by him |
| 6 | The three axes; direction; poles a quarter-turn apart | In force |
| 7 | Height: material at the base to constitutive at A, a true scale | In force |
| 8 | Material/constitutive is modal reachability | In force, Head only (pasted words, typed approval); held (DECISIONS H11; its tensions were shown to him before his yes) |
| 9 | Departure and compatibility | In force; "at the cell's current height" pictures change (DECISIONS 2) |
| 10 | The cell domain: on or outside the cone, below A's height, not at A | In force |
| 11 | Cells: one fixed spot each, like a pixel or voxel; expression is what sits there | In force; three approved sentences still picture cells moving (DECISIONS 2) |
| 12 | "Fixed" as a coordinate transformation | In force, Head only |
| 13 | The inside of the cone | Open (W-016 withdrawn by W-089; the interior construction archived by W-091) |
| 14 | Instance, state, configuration, trace, moments | In force |
| 15 | Agents | In force (W-054); its "moves cells" wording against W-090 (DECISIONS 2) |
| 16 | L2: activation, a degree, supplied from outside, its meaning (W-082, W-083) | In force |
| 17 | L3 | In force as text; **held by him** (his later words conflict) |
| 18 | V = L2 × L3 and the State Law | In force; no reading can be produced unless an application declares its own drawing rule for the residual space (IMPLICATIONS 3.1) |
| 19 | The residual space; its drawing rule; containment of cells; H1; density | In force as text (W-094 "do nothing"); drawing rule open; containment "Idk yet" |
| 20 | The tent and the envelope measurement basis | Superseded (archived, W-085 to W-087) |
| 21 | The cylinder | Superseded (in by W-088, out by W-092) |
| 22 | The angle test from A (the pairing measured from A) | Superseded by W-091, except one condition put back by W-103 (Head only) |
| 23 | Motion and the law of change | Open; "The theory itself does not say how cells move" (CP 283); no law adopted |
| 24 | The surface conjecture (energy reflected or absorbed) | In force as an open conjecture |
| 25 | The right-angle cast | In force, Head only, inside the open-conjecture subsection; law or conjecture not decided |
| 26 | The top point: the receiving surface runs up to A; A receives nothing | In force, Head only (paste); its "L1" wording conflicts (DECISIONS 1) |
| 27 | Arrivals add (W-097) | In force |
| 28 | Counted all the way round; stores per unit of surface; even split (W-098) | In force |
| 29 | Step-by-step laws must not create hidden structure of their own (W-096) | Ruled, carried only into the records (C-072's dated note); by design no approved-text line (S46 stands) |
| 30 | The reply shared out among the places that fed a band | Candidate (the Head's reading of W-095), used by approved results |
| 31 | Six proved results under stated encodings (W-103) | In force, Head only, as proved results, not laws |
| 32 | The arrow round the axis; the step requirement on the theory's count | Proved mathematics: fails round the axis (IMPLICATIONS 4.3, 4.4) |
| 33 | The three-answer reading of the cone (is / isn't / neither) | Candidate mathematics (C-082, out of root); not adopted; held (DECISIONS H3) |
| 34 | Polarity/catuskoti proposal | Held source, unadopted (his pasted direction, W-104's binding) |
| 35 | Work, energy, density; residual forms (blister, boyle, bruise, bomb) | In force as distinctions; forms are historical hypotheses |
| 36 | Formal claims and limits; roots; empirical work | In force (S31, S32, S35, S52) |
| 37 | Stigmergy; internal motion | Open conjectures in the text |
| 38 | Conscious-receptor and Tenet condition | Open (scope question) |
| 39 | Candidate records C-001 to C-085; out-of-root Lean; run records | Candidate; adopt nothing, except what items 27 to 31 carried |
| 40 | His statements not carried | Stated, not ruled (section 40) |
| 41 | His November picture of what sits outside the cone: waves and probability, not dots; energy gradients; fields from the cone's interior | Stated, not ruled; **never carried**; every record after it went classical (section 41) |
| 42 | Activation read as the amplitude of a wave field | Gemini's identification (2026-11-09), consistent with W-082; at most an application's breakdown of L2, extending S48 (which names agents, not places); not adopted (section 42) |

---

## 1. The axiom A, its local space, the invocation

- **Plain words.** A defines a local space. A is not a knob the model turns to fit; the model does not choose A. If the A under operative observation changes, the space changes with it. One use of the model names one A (or none) over a stretch of moments.
- **His words.** S10 (typed, Hermes desktop, 2026-10-09): "the axiom is deterministic. the model should consider is totally invariant, or just turn that axiom off if it is not operative with respect to the mapped space"; S23 (his section-1 wording): "If the axiom under operative observation changes ..."; S41: the local space belongs to the theory.
- **Approved text.** CP 13, 15, 17, 19 [C01–C03; S23; S44]; CP 255 [C19; S34]; CP 102 "A remains the apex and is not computed from the expressions."
- **Carrier.** `theory/formalization/RULES.md` A-rows and D4; `SIGNATURE.md`.
- **Lean.** Core: `StateLaw.lean` (`WindowData.axiomA : Option Ax`, one A per window).
- **Status.** In force.
- **Open, his.** What A is beyond the approved text; his typed questions of 2026-11-13 ("How is A literally a question if it is totally unfalsifiable ? Is it basically a question of values canonically speaking?", row 335; "maybe standard or axiom is better", row 336) are statements, not rulings.

## 2. L1

*November (agent reasoning, NOVEMBER-READ §4.3):* if what sits outside the cone is a field, L1 = 1 can be read as "the field has a non-zero part bearing on A at that moment", which keeps L1 yes-or-no, makes S44's pairing a consequence, and lets windows be cut before any L2 is supplied. A reading, not adopted.

- **Plain words.** L1 says whether A is operative for the mapped space: 1 when it is, 0 when it is not. When it is not, the model turns it off; it does not bend it. With L2 known, L1 = 1 exactly when L2 > 0.
- **His words.** S10 (above); S44 (paste of his approved list with "My words:" lines): "If L2 is known and positive, then there must exist a corresponding A such that L1 = 1." then "yes". His only typed use of the name in the ledger: "like L1 is existential, L2 is cognitive function, L3 is valence? That's consciousness in a nutshell baby" (row 338, typed, 2026-11-13; followed by "these are just philosophical musings", row 339).
- **Approved text.** CP 15, 17, 31, 142, 144, 167, 176, 177, 179, 183.
- **Carrier.** RULES D4 (`L1 a s`), A4, T7.
- **Lean.** Core: `StateLaw.lean:72` `L1 : Ax → M → Bool`; `T7` (L1 and L2 agree).
- **Status.** In force. **Inconsistency on the Head branch:** CP-H 275 (W-099, paste) writes "L1 > 0 approaching 0" for places on the surface near A and "L1 = 0" for A itself, which the approved L1 cannot mean (in the Lean the State Law's L1 is a yes-or-no value). The use for a quantity that varies from place to place occurs only in that paste (ledger 472); the other pastes that name L1 use it otherwise (346: a yes-or-no switch for the whole system, "The activation parameter L1 ∈ {0, 1}"; 347: the approved on-off meaning). DECISIONS 1.

## 3. The cone

- **Plain words.** A right cone of unit height, base radius 1, sides at 45°, apex at A; the same shape for every A. It is reference geometry, not the observed aggregate.
- **His words.** S49 (paste of his list, his lines marked): "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew. so, yes, your rec is correct"; "yeah A itself is exactly the apex, no?", then "right".
- **Approved text.** CP 55 (the apex is A), 65 [C05], 67 [S49], 102.
- **Carrier.** RULES geometry rows; `SIGNATURE.md`.
- **Lean.** Core: `Geometry.lean` (`cone`); `ConeStateSpace.cone_eq_K_one` (out of root) identifies it with the cut round cone of slope one.
- **Status.** In force.

## 4. One unit for height and horizontal distance

- **Plain words.** Height and sideways distance are measured in the same unit.
- **His words.** None directly. It was the first sentence of the interior section adopted on 2026-10-12 ("this was a valid pass and it belongs in the theory formally", INTERIOR, typed), which W-091 archived; TC-036 kept this one sentence "(his call)" and listed it for his word.
- **Approved text.** CP 81, with no ruling tag. W-103 item 5 (CP-H 290) now uses it ("With height and horizontal distance in one unit (c = 1), all four hold exactly at 45°").
- **Lean.** `FoldCondition` (depth weight c; c = 1 is this line).
- **Status.** In force, untagged. Implied by item 3: unit height with base radius 1 is a 45° side only in one unit (IMPLICATIONS 1.1). Not a fork worth a question of its own; adding the tag is a change to the theory text, so it needs his word, bundled with the next change record he approves (INCONSISTENCIES A6).

## 5. What the 45° means

- **His words.** S49 (above); typed 2026-11-11: "The sides are 45 bc the top is 90" (ledger row 227, statement, not carried).
- **Approved text.** CP 102: "The meaning of the 45° angles remains open."
- **Lean.** Four equivalent conditions, each holding exactly at 45° in one unit (`FoldCondition.four_conditions`, `four_conditions_one`, Head subsection item 5); none gives a meaning.
- **Status.** Open; held by him. IMPLICATIONS 1.1 shows every proved 45° fact restates S49's numbers.

## 6. The three axes; direction

- **Plain words.** Three primitive pairs: material/constitutive (up), local/global and input/output (round the axis). Direction round the axis gives the mix of the two horizontal pairs; the poles sit a quarter-turn apart (global 0°, output 90°, local 180°, input 270°), a placement, not a claim of independence. The input pole does not necessarily lean toward constitutive.
- **His words.** S15 (typed, 2026-10-09): "yes. the primitive language is material/constitutive"; S40; S49 G09 "1 is correct", G29 "yes".
- **Approved text.** CP 39 to 47, 49, 51.
- **Lean.** Core: `Geometry.lean` (`globalDir`, `outputDir`, `localDir`, `inputDir`).
- **Status.** In force. The polarity/catuskoti proposal would replace the horizontal pairs; it is a held source, unadopted (item 34).

## 7. Height

- **Plain words.** Height is the continuum from material (base, 0) to constitutive (A, 1); a true scale with equal steps; where things land on it is each application's mapping.
- **His words.** S39 (with "Falsifiability is not the theory's definition of height."); S40 (his sentence): "Height runs from material at the base toward constitutive at the apex. A is the constitutive end."; S49: "the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale", then "yes". On the label in drawings: "Ok well in the 3d model it just makes literally no sense to label it height???" then "[omitted: an insult] I'm not making some new global rule. This is trivial. What next?" (rows 473, 474, typed).
- **Approved text.** CP 53, 57, 59.
- **Status.** In force. The word "height" is unchanged (row 474).

## 8. Material/constitutive is modal reachability

- **His words.** Paste (ledger row 476, 2026-11-13): "Adopt "Material/constitutive is modal reachability, not is-and-isn't at once" as my explicit ruling in CURRENT-POSITION and APPROVALS." Approved by his typed "yes with the fourth 45° equivalence added too" (row 477) to a summary that gave the sentence in his pasted words. Earlier only in another assistant's voice (row 346, a paste: "We adopt modal reachability (interactive distinguishability) ...").
- **Approved text.** CP-H 63 (W-104), labelled pasted text.
- **Status.** In force, Head only. Not said: reachable by what, from where; how a yes-or-no notion gives a true scale; whether it re-imports the falsifiability reading S39 placed among applications; how it sits with his typed "material is in theory both, constitutive is in theory neither" (row 332). W-104's binding lists these; IMPLICATIONS 5.

## 9. Departure and compatibility

- **Plain words.** Departure is a cell's distance beyond the surface at its height, d = r − (1 − h); the measuring frame is A. Zero departure is full compatibility; more is less. Compatibility is not entailment.
- **His words.** W-017 (route not recorded in the row): "we're ditching the fixity of the height when measuring the departure ray."; W-022 (message cut off): "We can use distance from A as the way to measure and then triangulate our way to "3"; W-023: "We can still measure distance from the surface even if that isn't the reference point"; S51.
- **Approved text.** CP 49, 61, 207, 209.
- **Lean.** Core: `Geometry.lean`; `ConeStateSpace.place_isLeast` (out of root: for a place outside, the smaller eigenvalue of its 2×2 is/isn't block is minus half its departure).
- **Status.** In force. CP 61's "at the cell's current height" pictures a cell whose height changes; W-017 is not withdrawn (W-090's binding lists it for reconciliation, register R-13). Whether departure is read along the ray from A ("reading (c)") is not ruled.

## 10. The cell domain

- **Plain words.** Cells sit on or outside the cone, below A's height; nothing sits at A; a point level with A off the axis is not in A's space.
- **His words.** S49 review item 3; W-020 (route not recorded in the row): "In theory, sliding straight out would constitute another A altogether", clarified "Wait I thought you meant level with A".
- **Approved text.** CP 25, 27.
- **Status.** In force. W-016 ("nothing can be placed inside the cone") is withdrawn by W-089; W-089's binding keeps "a cell is located at a point on or outside the cone".

## 11. Cells

*November, his typed statements (not rulings):* "what the coordinates fundamentally represent is gradients of energy" (ledger 187); "the waves of energy emanating from each pixel can take the relative shape of a conical emittance without the pixels having to be some sort of point on the top of an object" (session d4e1903d, 2026-11-11 UTC, transcript line 377); "every single pixel in lattice has its conical energy emission pointed relative to the A cone" (`gemini-thread-20261112/TRANSCRIPT.md:1130`).

- **Plain words.** A cell is one fixed spot of space, the same thing as a pixel or voxel; the canvas is all of them; expression is what sits at a cell.
- **His words.** W-018 (2026-10-22; route not recorded in the row): "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units."; W-090 (typed, 2026-11-10): "yes, cell is "a fixed place". "fills it" .... who ever said fills? where is that coming from?"; W-093 (typed, 2026-11-11): "1st", answering "Which do you mean: each cell is one fixed spot, the same as a pixel or voxel, or "cell" is the whole canvas?" (the session's question), after his "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." and "Pixel/voxel sounds good. We don't have to strike cell altogether… just needs to be understood that cell is essentially the fixed canvas right?". Not carried: "think about cells in an excel sheet. they never actually move it's just what fills them and how it relates to the rest of the cells that have a nonzero expression. stretch that across another dimension." (2026-11-10, row 200, typed).
- **Approved text.** CP 23, 25.
- **Carrier.** ONTOLOGY `Cell`, THEORY.md, SIGNATURE: several still describe the cell as what is placed, with height and direction that may change; dated notes were added beside 18 such lines on the Head branch (TC-042 item 6).
- **Lean.** Core: `Cells.lean` (`Cells.place : Label → M → Place`, which lets a place change), `CellRules`. Out of root: `FixedCells` (fixed places; proves the moving laws cannot hold of fixed cells).
- **Status.** In force. Three approved sentences still picture travel: CP 25 "one point per moment at which it is present", CP 281 "the withdrawal of height and azimuth fixity" (the azimuth half rests on W-024, withdrawn by W-090; TC-035 listed it for his word), and CP 283 "how cells move". CP 23 still quotes W-018's "we'll just ditch expression altogether", which W-093's scope says it supersedes. DECISIONS 2.

## 12. "Fixed" as a coordinate transformation

- **His words.** Typed 2026-11-10 (row 186): "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." Carried by W-101 (paste accepting the session's pick). His next words, a statement not carried: "my point is that it's a convenient little transformation that we do to make the coordinates perfect so that we can measure something like "position". but what the coordinates fundamentally represent is gradients of energy." (row 187).
- **Approved text.** CP-H 27.
- **Status.** In force, Head only. Which coordinates are transformed into which is not said.

## 13. The inside of the cone

*November, his typed statements (not rulings):* the outside is "the space where even a simple set of rules leads to inevitable complexity, whereas the inside is the space of order" (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md:337`); the inside and surface "the projection of the imaginary ordinal space", which "can massively influence the dynamics in a first order way" though "the edges never really meet" (408, 478); "a wave field emanated from the cone itself, based on its shape and the composition of its interior" (`gemini-thread-20261112/TRANSCRIPT.md:276`); factspace "if it is not "worked" into symmetry over time will generate unstable fields back into expressionspace" (1160).

- **His words.** W-016 (2026-10-22): "no, nothing can be placed inside the cone." Withdrawn by W-089 (typed, 2026-11-10): "that was only ever supposed to be a placeholder because i hadn't thought it through yet. the notion is that we could still map the surface even if we didn't yet have a theory of the interior. it was never supposed to be a binding constraint." Statements, not rulings: "the field it generates (as in physics) is very much determined by its innards" (row 189); the surface conjecture's "absorbed energy is work that then changes the interior structure" (W-095).
- **Approved text.** CP 65 "The cone and its interior are theoretical reference geometry." (TC-036 listed this for his word); CP 263 (W-095).
- **Lean.** The adopted interior construction of 2026-10-12 (`Interior.lean`, core) is archived as theory by W-091; `ConeMirror` (out of root) pairs part of the outside with the inside and gives the inside no meaning.
- **Status.** Open. Nothing says what is inside or whether anything can be placed there.

## 14. Instance, state, configuration, trace, moments

- **Plain words.** An instance is a point-in-time observation of state. A state is what the next moment depends on (predictive sufficiency, not minimality). Configuration and trace are named parts. Agents, L1 and L2 are not part of a configuration. The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step; moments are not a fourth axis. The trace enters the governing transition law and nothing else.
- **His words.** S25 to S28 (S28: "I drafted them with my Claude advisor, checked them, and cosign every word."); S46: "i think the general theory should be independent of 'time' itself. it should be moments, so yes, 1 is correct."; S54 (paste); W-014 "1".
- **Approved text.** CP 29, 31, 33, 279.
- **Status.** In force.

## 15. Agents

- **Plain words.** An agent is whatever moves cells toward a target pattern and back to it when disturbed; it is not a cell or a cluster of cells; agents may contain agents (meaning not yet said); whether agents persist across moments is empirical.
- **His words.** S48 ("agent it is"; "yes"); W-054 "3" (typed or label; the reading is the session's wording).
- **Approved text.** CP 35, 37, 122.
- **Lean.** Core: `Core.Agents` agrees with CP 35.
- **Status.** In force. "moves cells" sits against W-090; DECISIONS 2 and register R-6.

## 16. L2: activation

*November (see section 42):* no word of his changes this item. In this session he typed (2026-11-13 18:22Z, not yet in the ledger): "at what point was the assertion made that L2 was anything more than a bunch of probabilities and wave functions?"; NOVEMBER-READ.md is the answer worked from the record. Gemini's reading of activation as a wave amplitude is consistent with W-082 and would be an application's breakdown of L2, extending S48 (which names agents, not places), not part of the theory.

- **Plain words.** L2 is the system-level degree of activation; it is supplied from outside, one value per window, or missing; the theory never computes it. Activation is how strongly the actors across the system register A as existential and consequential, a guiding reference for co-actors; opposition can be high activation; its opposite is apathy. Nothing in the theory requires a human domain.
- **His words.** W-019 "activation is what L2 is measuring."; W-027 "L2 is a degree"; W-055 "Keep it given from outside"; W-077 (typed): "Both hold. Focusing on measuring L2 is a research priority ... Obelisk then receives that value from outside"; W-082 and W-083 (typed, 2026-10-30, preserved by arkenOS), quoted in full at CP 110.
- **Approved text.** CP 108 to 122.
- **Status.** In force; never to be reopened (CLAUDE.md). His question of 2026-11-10, "is activation indeed = L2 = the measurement of state of expressionspace?", is owed a researched answer (tracker #141), not a question back.

## 17. L3

- **Plain words (approved).** L3 is the normalized signed change in residual volume over a window, positive when the gap shrinks, in [−1, 1]; no normalization formula is selected.
- **His words.** S20, S25, S27 ("L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."), S45 ("if the space has shrunk, that would imply a positive reading of L3."). Later, typed: "no. no signed change. that is a tranformation. L3 is measured at a single moment. why are you getting this wrong?" (row 168, 2026-11-10); "i think literally what i take L3 to be is a reading. no "moment" or anything like that ... we should wait to figure out what L3 measures or what it even is. i really don't know." (row 183); "L3 is L3 nothing has changed" (W-087); "do nothing with them" (W-094); "so valence might actually be L3 as conceptualized" (row 337, 2026-11-13).
- **Approved text.** CP 126 to 132, 152, 156.
- **Lean.** Core: `StateLaw.lean` (`gapStart`, `gapStop`; L3 = n(gap at t′ − gap at t)).
- **Status.** In force as text; **held by him**. His later words conflict with the window definition, and he has said to wait. Not to be put to him (DECISIONS, held list).

## 18. V and the State Law

- **Plain words.** V = L2 × L3. A reading over a window W = (t′, t] is defined if and only if A is fixed, L1 = 1 throughout, L2 is known and positive, and L3 is readable from records at both ends; otherwise the report is Absent, Inoperative or Unsigned, with no number. Readings are never added (W-038 "No").
- **His words.** S28, S41, S42, S44 (pastes of his cosigned text with his marked lines); S52 "APPROVED, not ratified."
- **Approved text.** CP 134 to 189.
- **Lean.** Core: `StateLaw.lean` (T1 to T16 per RULES).
- **Status.** In force. Since no residual volume is computable under any rule the theory supplies (item 19), every window is Unsigned unless an application declares a drawing rule (IMPLICATIONS 3.1).

## 19. The residual space, its drawing rule, containment, H1, density

- **Plain words.** The residual space is the state space minus the cone; it surrounds the cone and the expressions, stays between base and apex, and has finite volume; its drawing rule is open. H1, his hypothesis: the surface is an asymptotic limit. Density is the energy needed to reduce a unit of residual space.
- **His words.** S50: "in the simplest terms, it is the difference in volume between the state space and the axiomatic domain space"; "my hypothesis is that the surface is an asymptotic limit"; W-029 "Idk yet" (containment of every cell), W-053 "Still don't know"; W-094 (typed): "you did nothing to convince me that they should be treated any differently than currently are, so do nothing with them."
- **Approved text.** CP 71, 73, 75, 193 to 201, 289, 291.
- **Lean.** Core: `Residual.lean` (`StateSpace`, no configuration); H1 in `Core.lean`; candidate C-001.
- **Status.** In force as text, unchanged by his word; drawing rule open; containment open; H1 a hypothesis.

## 20. The tent and the envelope measurement basis

- **His words.** W-085: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway."; W-086: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"; W-087: "... L3 is L3 nothing has changed." (all typed, 2026-11-10).
- **Status.** Superseded (TC-032). W-031 and W-040 (the tent as default; "The four" drawings) are history. Candidate records C-004 and C-036 to C-039 rest on the archived basis and carry no dated note (INCONSISTENCIES).

## 21. The cylinder

- **His words.** S45 (2026-10-12): "the cylinder itself is a chosen cutoff" (a normalization candidate, "not theory"); W-088 (typed, 2026-11-10): "the cylinder is to be considered an invariant from this point forward. this is the model."; W-092 (typed, 2026-11-11): "No cylinder. No need for it".
- **Approved text.** CP 69 (W-092).
- **Status.** Superseded. Note IMPLICATIONS 1.3: read as a rule on where places may be, the right-angle cast allows exactly the cylinder (`RightAngleLaw.law_iff_cylinder`).

## 22. The angle test from A

- **His words.** W-091 (typed, 2026-11-10): "the angle test from A has no meaning. it does not belong in the theory."; "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (row 202).
- **Approved text.** CP 79; the archived section is in the superseded history (TC-036). On the Head branch, W-103's "yes with the fourth 45° equivalence added too" puts back one condition stated under the pairing measured from A (CP-H 290), "no meaning is given here to the pairing".
- **Status.** Superseded, with one proved condition put back (Head only). Measures along lines from A stay in the repository as quantities with no meaning.

## 23. Motion and the law of change

*November:* "i'm not going to sit here and make up formulas or laws based on vibes" (`gemini-thread-20261112/TRANSCRIPT.md:1218`, typed); "i really do not know how and do not want to make leaps that are quacky" (`gemini-thread-20261112/TRANSCRIPT.md:719-721`, typed).

- **His words.** W-050 "The second" (that the theory stays silent and "cells move down the slope of the extra room" is the programme's hypothesis under test); relayed 2026-11-09 (row 141, not seen first-hand): "a law of motion can most fucking certainly be part of obelisk."; typed 2026-11-11: "your casual in passing attempt to try to just rule on a law of motion or energy dynamics? the fuck do you think this is a 5th grade science experiment?" (row 240: laws are not to be put to him as picks); "Prove it with math" (2026-11-13, ledger `dec-20261113-prove-it-with-math`).
- **Approved text.** CP 126 (governing dynamics "a separate object"), 187, 283 "The theory itself does not say how cells move." (AGENTS.md: that sentence is a head's wording; his word was "The second").
- **Lean.** Many candidate laws (drift and spread, walk, store and answer, trunk); none adopted. `ConeDynamics` (moving cells; in the core build on `main`, out on the Head branch).
- **Status.** Open; no law adopted.

## 24. The surface conjecture

- **His words.** 2026-11-11, in session d4e1903d: "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure" (his message in session d4e1903d, recorded from that transcript, ledger 266); W-095 "yes add it" (typed, session e13cf057).
- **Approved text.** CP 263 ("Its formal integration and its test remain open.").
- **Status.** In force as an open conjecture.

## 25. The right-angle cast

- **His words.** Typed 2026-11-10 (row 195): "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone."; carried by W-100 (paste accepting the session's pick). Also typed: "so no matter where the point is in expressionspace it always works out to where the arms to the setpoints are equal?" (row 211); "so it's literally just that right angle and straight down and straight across setpoints must land on cone?" (row 227); "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing"" (row 201).
- **Approved text.** CP-H 269, in the open-conjecture subsection.
- **Lean.** `RightAngleLaw` (core on `main` since the trunk move): `law_iff_cylinder`; `CastGeometry` (C-041: the two arms are equal).
- **Status.** In force, Head only. Whether it is a law of the theory or part of the conjecture is not decided; what "expressionspace" is, and what it means that its points "are cones", are not defined; no landing rule.

## 26. The top point

- **His words.** Paste (row 472, item 2): "Do NOT truncate the cone into a frustum with a gap. The receiving surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on or moves into. Record that exact distinction." Carried by W-099.
- **Approved text.** CP-H 275, labelled pasted text.
- **Status.** In force, Head only. Its substance follows from the cast and the cell domain (IMPLICATIONS 1.2). Its "L1" wording conflicts with item 2 (DECISIONS 1); "vacuum" and "state" are undefined in the text. Of the lines added since the October sections, it is the only one whose operative wording rests on a paste with no typed word of his approving that wording (S34 and S44 to S52 were also pastes, of text he cosigned with his own marked words).

## 27. Arrivals add

- **His words.** W-097: "Yes, it adds them" (button label; typed or clicked not shown).
- **Approved text.** CP 265 (TC-040).
- **Status.** In force.

## 28. The count, the store, the split

- **His words.** W-098: two typed messages, "This is what Gemini suggest I send after we discussed and I condone unless you have any objections" (condoning a block written by another assistant) and "Ok I accept your objections. What do you recommend doing?" (accepting the session's objections, which carried exactly four choices: all the way round the centre line; stores responding per unit of surface; an even split between the two arms; arrivals that add). The even split confirmed by a paste accepting the session's pick (row 472).
- **Approved text.** CP 267 (TC-041).
- **Status.** In force. The records' encodings of each choice (ring weights, the density count, p = 1/2) are agents'.

## 29. The step-by-step requirement

- **His words.** W-096 (typed): "going with your "yes". i agree", to "For laws that move step by step, should "a medium that is the same in every direction can't create hidden structure" be a requirement? ... It wouldn't change the theory text." (the session's question). Read since 2026-11-13, by a paste accepting the session's pick, as: the stepping must add no hidden structure of its own.
- **Approved text.** None; S46 (CP 33) stands.
- **Carrier.** A dated note in C-072 only.
- **Status.** Ruled, carried only into the records: W-096's binding makes it a requirement on how the records write step-by-step laws, and it changes no approved line by design. (The sibling session, tracker #216, counts this as "in force" because its approvals row is on `main`; this page keeps "in force" for lines of the approved text. A difference of definition, not of fact.) On the theory's count it has no checkable content yet (IMPLICATIONS 4.4).

## 30. The reply

*November, typed (not a ruling):* "shared casting i'm hearing almost needs an exponential transformation where the amount of work done is not linearly related to the sum of the parts" (`gemini-thread-20261112/TRANSCRIPT.md:1275`). It bears on how the work done by many casts combines, not on whether arrivals add at the surface (W-097); see INCONSISTENCIES F3.

- **What it is.** How a band's reply reaches the places that fed it. The records use the reply shared out in proportion to each place's link, the only one in its family under which places hear back exactly what the bands send back (`Trunk.trunk_shared_only`, `trunk_conserves`; C-079).
- **His words.** None choosing it. His typed "Prove it with math" (2026-11-13). The approved text says: "The reply is not his choice ... which is a session's reading of W-095" (CP-H 281).
- **Status.** Candidate (an agent's reading), used by approved results 1 to 3. Not to be put to him as a pick (item 23).

## 31. Six proved results under stated encodings

- **His words.** Paste (row 476) asking for them; typed "yes with the fourth 45° equivalence added too" (row 477, W-103); "Yes, push it" (row 482, button label) to the corrected lines.
- **Approved text.** CP-H 277 to 291: (1) the threshold is a range; (2) a resting state with sending is not level; (3) round the axis, hidden information can rise; (4) the mirror; (5) four 45° conditions in one metric; (6) in one flat slice, hidden information does not rise.
- **Lean.** `Trunk` (core: `trunk_no_lit_low`, `trunk_silent_below`, `trunk_lit`, `trunk_lit_not_level`, `trunk_top_ends_not_level`; `Trunk.Arrow`: `ring_rests_at_count`, `ring_rest_hidden`, `arrow_fails_on_trunk`); out of root: `ConeMirror` (`mirror_outside` and others), `FoldCondition` (`four_conditions`, `four_conditions_one`, `tangent_all_iff`), `ConeStateSpace` (`dual_K_eq_self_iff`), `ArrowRate` (`arrow_cone_le`, `arrow_cone_antitoneOn`).
- **Status.** In force, Head only, as proved results under encodings that are agents' except where his choices are named; none is a law, and the surface conjecture stays open. The claims register keeps C-079 to C-085 unapproved (INCONSISTENCIES).

## 32. The arrow round the axis

- **Status.** Proved mathematics: round the axis, under an agent's encoding of a medium the same in every direction, the arrow fails, the cause being the shape's ring volume (item 31's result 3); in one flat slice it holds (result 6). See IMPLICATIONS 4.3, 4.4.

## 33. The three-answer reading of the cone

*Corrected 2026-11-13:* under his direction "ground to quantum field theory" (ledger 444) the tables would be complex: complex tables land in the same 45° cone one dimension up, of which the drawn cone is both the real slice and the shadow (worked out under his direction of ledger 444, which says nothing about real against complex directly; coordinates 2·Re ρ01, 2·Im ρ01, ρ00 − ρ11; **sampled in floats (the sibling session's check Q8), not proved**; real against complex is **held on his list, pick complex** (the sibling's K8); proving it is the sibling's research target Q1, not started). The #203 pass's real-only encoding was an agent's choice made after that direction. Most of the real version was already in the October companion: `theory/CONNECTED-RESEARCH.md:280-288` has the 2×2 matrix, the cone as its positive set, A as the zero matrix, departure as −λ_min (the #203 pass writes −2λ_min, a different normalisation), the self-dual 45° cone, and "Exterior matrices are not density matrices, so this does not make expressions quantum states."; the #203 pass never cites it (PRIOR-ART.md §2).

- **What it is.** Real three-answer tables (is, isn't, neither) land exactly on the cone, by construction of the coordinates (C-082, `ConeStateSpace`, out of root). The October companion already said "Exterior matrices are not density matrices, so this does not make expressions quantum states." (`theory/CONNECTED-RESEARCH.md:286`).
- **His words.** Typed, statements: "i mean that "facts" in themselves are perhaps in a superposition" (row 333); "I think the constitutive end is just like there is no question or test. It is the test that projects itself onto the rest of the space, no?" (row 334); "really what this all ought to be is a structure that proves itself and we can append human words or whatever semantics to it after the fact" (row 336); "lest we sacrifice model robustness for prematurely ascribing "meaning"" (row 339).
- **Status.** Candidate mathematics; not adopted. Its item 4 (self-duality of the round cone) entered as part of W-103's fifth result. Held (DECISIONS H3).

## 34. Polarity/catuskoti

- **His words.** Paste (row 476): "Keep the polarity/catuskoti proposal filed as a held source (unadopted) so the core theory stays strictly minimal."
- **Status.** Held source, unadopted (`research/handoffs/gemini-polarity-20261112/`, Head branch; two untracked drafts in the main checkout).

## 35 to 38. Sections 5 to 8 and §12 of the approved text

- **Work, energy, density, residual forms** (CP 193 to 201, S30): in force as distinctions; blister, boyle, bruise and bomb are historical hypotheses.
- **Formal claims and limits** (CP 205 to 223, S31, S51, S52), **roots** (CP 227 to 235, S32), **empirical work** (CP 239 to 249, S35): in force.
- **Stigmergy** (CP 259, C21, S34) and **internal motion** (CP 271, C20, S34): open conjectures.
- **Conscious-receptor and Tenet condition** (CP 275, C-012): open scope question.

## 39. The candidate records, the out-of-root Lean, the run records

- **C-001 to C-085** (C-081 to C-085 on the Head branch only): headers say `open` for C-001 to C-039 and `proved` for C-040 to C-085; none `adopted` or `withdrawn`. "Proved" means Lean theorems under the record's stated assumptions. What entered the approved text from them is items 27 to 31 only (and, from old sources, H1, stigmergy, internal motion and the §12 scope, which predate the records). Families and their standing:
  1. Hermes-era extensions and pointers (C-001 to C-013): open; C-001 and C-008 are `approved` in the claims register (W-013, W-012) though their headers name no approval; C-008's E7c (cylinder) and E7d (pairing from A) rest on withdrawn rulings with no note.
  2. Archive and application pointers (C-014 to C-034): open; sources outside this repository.
  3. State, loops and the envelope (C-035 to C-039): C-035's premise is in the text (TC-016); C-036 to C-039 rest on the archived envelope and on cell readings later reversed, with no notes.
  4. The first formal edition (C-040 to C-053, C-055): proved under encodings; C-046, C-050 and C-056 use the all-at-once step with no W-096 note.
  5. The cone's geometry, flat slice and round the axis (C-054, C-057 to C-059, C-061, C-062, C-064, C-066 to C-070): each sorted by a W-098 note into worked examples (flat slice) and the chosen branch (round the axis).
  6. Whole-system dynamics (C-052, C-056, C-060, C-063, C-065): proved; used by the trunk.
  7. The "2am" sequence (C-068 to C-075, C-078): flat-slice worked examples; told-apart cases are "a surface not taken" since W-097; C-072 is the only carrier of W-096.
  8. Store records driven by measurement (C-076, C-077): proved; encodings only.
  9. Reply and trunk (C-079, C-080): proved; main results entered via W-103 (Head).
  10. The #203 results and the 45° (C-081 to C-085, Head only): proved; the parts named in item 31 entered; C-081 and the rest of C-082 stay out. The sibling session "cone-track" (tracker #216) maps this family in detail.
- **Out-of-root Lean**: proved mathematics; adopts nothing.
- **Run records**: evidence, not approval (`records/runs/README.md`).

## 40. His statements not carried (stated, not ruled)

Each is typed unless marked; none is adopted; none is a question to put back to him unless research shows a fork.

| His words | Ledger | Bears on |
|---|---|---|
| "The sides are 45 bc the top is 90" | row 227 (2026-11-11) | the 45° (item 5) |
| "think about cells in an excel sheet. they never actually move it's just what fills them ..." | row 200 (2026-11-10) | cells (item 11) |
| "what the coordinates fundamentally represent is gradients of energy" | row 187 | item 12 |
| "the field it generates (as in physics) is very much determined by its innards" | row 189 | item 13 |
| "a law of motion can most fucking certainly be part of obelisk." | row 141, relayed | item 23 |
| "L3 is measured at a single moment"; "what i take L3 to be is a reading ... we should wait" | rows 168, 183 | item 17 |
| "so valence might actually be L3 as conceptualized" | row 337 | item 17 |
| "like L1 is existential, L2 is cognitive function, L3 is valence?" | row 338 | items 2, 16, 17 |
| ""is" and "is not" are just different ways to say exists or does not exist right? ... material is in theory both, constitutive is in theory neither" | row 332 | items 7, 8 |
| "I think the constitutive end is just like there is no question or test. It is the test that projects itself onto the rest of the space, no?" | row 334 | items 1, 26, 33 |
| "i don't yet want to impose any rule on whether the cast ... can't land on "nothing"" | row 201 | items 21, 25 |
| "you need to just think about things this way. a line between two dots can always be measured ... the bar for inclusion is just whether there's a hypothesis and whether that's testable." | row 208 | every measure added to the model |
| "is activation indeed = L2 = the measurement of state of expressionspace?" | row 227 (2026-11-10 21:04Z, in the backfill) | item 16 (tracker #141) |

His typed messages in the session 783014d6 after its ledger rows (from 13:12Z on 2026-11-13, including the request that started this session) have no ledger rows yet (INCONSISTENCIES).

## 41. His November picture of what sits outside the cone

- **His words, typed, in date order** (full list with lines in NOVEMBER-READ.md §2): "should be wave functions like electrons if anything" and "there should be no 'dots' only the expressions of wave functions and probability" (2026-11-08, quoted second-hand by the Gemini agent, `gemini-thread-20261109/TRANSCRIPT.md:7362-7363`); "wait the wavespace is on the outside though right?" (same, 7571); "it is not simply activation but persuasiveNESS. i believe a cell can be highly excited and still not update its priors." (661); "yes. this helps." to the overall shape of a wave-field picture (1220); "are facts probability clouds? i thought the expressionspace was probability clouds?" (7535); "what the coordinates fundamentally represent is gradients of energy" (ledger 187); "a wave field emanated from the cone itself" (`gemini-thread-20261112/TRANSCRIPT.md:276`); agents "treated almost like electrons that are wave functions across excitementspace" (1130); "think in higher dimensional spaces and ground to quantum field theory. find the a priori alpha." (ledger 444); "i mean that "facts" in themselves are perhaps in a superposition" (ledger 333).
- **Approved text.** None. CP 31 names configuration as "the expressions present at the moment, each at its position"; nothing in the text says what an expression is physically.
- **Carriers, Lean.** None carries it. The records and the core build are real-valued and classical; one older out-of-root module uses complex numbers (`CandidateLawFacts.lean:524`); the approved text names quantum mechanics only among its roots (CP 227).
- **Status.** Stated, not ruled; not taken up. (His "i do not know." at 7615 answered a question about a display, not the wave question.) **Never carried; the work after it went classical:** the 11-09 package wrote "The classical activation field is the default law." and left "akin to electron waves" to a test, setting out the phase-bearing families (`research/handoffs/cone-dynamics-20261109/proofs/UNIFIED-MODEL-20261109.md:600-605`); the boundary-cone package used "incoherent powers that add linearly"; session 16215d28 read "find the a priori alpha" as the classical Hopf–Lefschetz count without asking him; the #203 pass, which came after ledger 444, encoded the cone's tables as real and put "signs or phases" to him as a fork (the sibling session's K8 now holds it with pick complex). Ledger 444 approved session 16215d28's proposed next step; reading it as a direction for the whole programme is the sibling session's reading (tracker #216, TRACK-CANON N2) and this session's. LINEAGE Turn 16a records this as a failure of the record, not a choice of his.

## 42. Activation as a wave amplitude

- **What it is.** In the wave picture of 2026-11-09 (`gemini-thread-20261109/TRANSCRIPT.md:1151-1153`), ψ = √n e^{iφ}; Gemini calls the amplitude "How excited/activated that region of expression space is" (1152) and the phase "The *orientation* or alignment of that region toward the order" (1153).
- **His word on it.** Only "yes. this helps. i guess the part that still feels left out is like the machine learning and neural network side of things" (1220), a yes to the picture's overall shape.
- **Checked against the approved meaning.** Consistent with W-082 (friction and contribution both count, apathy is zero; |ψ|² does not see phase) and with his "a cell can be highly excited and still not update its priors" (excitement as amplitude, persuadability as coupling). Consistent is all: the identification is Gemini's.
- **Where it can sit.** Only as an application's breakdown of L2, extending S48 (which names agents, not places), since the theory receives L2 and never computes it (W-055, S44). The picture's geometry (an annulus around a cone of radius D) is not the approved cone.
- **Status.** Gemini's identification; not adopted. What survives without it: NOVEMBER-READ §4.1, last paragraph.
