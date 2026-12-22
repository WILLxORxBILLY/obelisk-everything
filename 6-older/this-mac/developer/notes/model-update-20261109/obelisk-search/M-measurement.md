# Obelisk search, gap M: measurement options our cone model can use

Agent-written 2026-11-09. Read-only search of `/Users/wrm/Developer/obelisk-theory` at HEAD `ef50064`. No code from that repository was run, nothing was edited there, no network was used, nothing was committed.

**Mandate (Billy, verbatim, 2026-11-09):** "see if it fills in any of the gaps we're still missing in terms of measurement options and the minimal law. again, your mandate is not to sit there and look at obelisk and say omg this needs updating or that is a confliction. we're finding out what's useful to our model here. when, if ever, it is time to totally reconcile the two, i'll handle that"

So this file lists only what our model can use. It lists no conflicts and recommends nothing for Obelisk. This file covers measurement only; another agent covers the law.

**Our model** is `notes/model-update-20261109/THE-THREAD-PROVED.md` (R1 to R9, §4 open items) and `notes/cone-model/THE-SPACE.md` §1.

**Paths.** `OB/` means `/Users/wrm/Developer/obelisk-theory/`. Line numbers are at `ef50064`.

**Labels for whose words.**
- Text marked **Billy** is his verbatim, with its key or file and line. In Obelisk he is "Will".
- Everything else quoted from the repository is agent or reviewer text. It is labelled "agent text" or by its role (head, reviewer, Hermes), never as his.

**Status words.**
- **Approved**: a row in `OB/theory/APPROVALS.jsonl` with his words. Obelisk itself calls these "approved, not ratified".
- **Proved (Lean)**: a named Lean theorem under `OB/theory/proofs/lean/Obelisk/`. Its standing in Obelisk's claims register is given where one exists.
- **Run**: executed, with results stated.
- **Proposed**: designed or argued, never run.
- **Conjecture**: an open `C-` record.

## 0. Translation key used below

This key is agent-derived. It uses the dictionary in `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/CROSSWALK.md` §1, and I checked the algebra by hand below.

**The coordinates.**
- Obelisk's cone has unit height, apex A at height h = 1, and 45° sides (S49).
- A cell's place is height h, axis distance r, azimuth θ. Its departure is d = r − (1 − h) (S49, G09; W-025).
- In our metric coordinates (THE-SPACE §1) the same cell is D = 1 − h and ρ = r, up to one overall length unit. Our floor is D = 2; Obelisk's is D = 1.
- The poles are the same in both: global, or our outer, at 0°; output at 90°; local, or our inner, at 180°; input at 270° (S49, G29).

**Exact consequences for the quantities of R9.** These are my algebra; each follows from R9's definitions.
- **Gap:** |q s\*| = (ρ − D)/√2 = d/√2. So Obelisk's departure is our gap, up to a factor of √2.
- **Setpoint depth:** |A s\*| = (ρ + D)/√2 = (2r − d)/√2.
- **Separation:** σ² = ρ² − D² = d(d + 2D).
- **Window half-angle:** cos α = D/ρ = (1 − h)/r. This is exactly Obelisk's `segA h d = (1 − h)/((1 − h) + d)` (`OB/theory/proofs/lean/Obelisk/CircleSegment.lean:28`), and the package's wedge half-width arccos(1/R), with R = r/(1 − h).
- **Relative departure:** Obelisk's d/(1 − h) is sec α − 1.
- **Tilt:** Obelisk's tilt from the axis satisfies tan(tilt) = ρ/D, so cos α = cot(tilt).

**Where things sit.**
- Obelisk's cells sit outside the cone, below A's level. Billy: "no, nothing can be placed inside the cone." (W-016). That is the region where our model now puts reality's agentic cells (P-Q1).
- Obelisk's pairing B carves the cone on the side opposite a cell. The Lorentz pairing carves the same-size set on the cell's own side, which is ours. The reflection that relates them is proved in Lean (`lpair_eq_pair_reflectA`, `OB/theory/proofs/lean/Obelisk/WeekFacts.lean`; CROSSWALK §1).

---

## M1. What counts as a cell in real data, and how Obelisk's runs identified cells

### M1.1 Unit and identity rules in a run protocol (most useful)

**Where:** `OB/records/runs/20261022-ratification-reader/PROTOCOL.md:131-160` (§3), and `OB/records/runs/20261028-first-real-check/PROTOCOL.md:418-462` (§3 and §4).

**What it says.**
- **Cell:** "One paragraph (one `unit_id`), blinded as in §7, is one cell." (line 133). Each cell is placed once, at its own date.
- The later protocol tracks a cell across time:
  - a **stand** is (writer, clause), with the clause taken from the collection editors' links (line 427);
  - a **look** is a stand's essays on one date;
  - **three ways to count looks** are frozen before reading: every dated essay; a lone early essay set aside; bursts only, cut at gaps over 14 days (lines 451-462).
- A paragraph enters only if it is 60 to 350 words after blinding and not more than half quoted (line 440). Draws are seeded (`random.Random(1787)`).

**Status:** run.
- The stand-and-look rule governed the direction check under W-043 and W-044. Billy: "okay understood. proceed" (W-043, `OB/theory/APPROVALS.jsonl:78`).
- Result: 70 documents, 992 units, 689 eligible paragraphs, 60 essay-to-essay steps (`OB/records/runs/20261028-direction-check-run/RESULTS.md:9-12` and §2).

**What it gives us (M1).** A worked, frozen procedure for turning a dated corpus into labelled cells, with a declared identity across moments. Our cells need identity across moments for R3 (staleness) and R9 (setpoint).

**Fit:** fits as is. Their stand is one of our agentic cells; their look is one observation of its position q at a moment.

### M1.2 Billy's rulings on what a cell is and how identity works

**Where:** `OB/theory/APPROVALS.jsonl:53, 61, 129`; `OB/theory/THEORY.md:45-60` (§3).

**His words.**
- Billy: "it's "cells" and those are the fundamental units." (W-018).
- Billy: "same cell" (W-026, on a turned cell). The scope row says identity is by label, and each application declares how it tracks a cell across records.
- Billy: "nothing in the theory requires human domain" (W-083).

**Status:** approved.

**What it gives us (M1).** Position may change in height, direction and departure while identity is held by label. That is exactly what our moving agentic cells need.

**Fit:** fits as is.

### M1.3 An agent is "whatever moves cells toward a target pattern"

**Where:** `OB/theory/APPROVALS.jsonl:89` (W-054).

**What it says.** Billy answered "3" to the head's reading, in the head's wording: an agent "is whatever moves cells toward a target pattern (its reference configuration) and back to it when disturbed; it is not itself a cell". The earlier definition, Billy's own wording in S48, is "the pattern tends toward that state and returns to it when disturbed" (`APPROVALS.jsonl:28`).

**Status:** approved (W-054, with his "3"; the definition's wording is the head's).

**What it gives us (M1, M2; R9).** An operational test of agency: does the thing return toward a target after a disturbance? That target is our setpoint s\*.

**Fit:** needs one stated translation. Obelisk separates the agent from the cell. Ours puts the setpoint on the cell itself, at s\* = ((D + ρ)/2)(1, u_q). So Obelisk's "target pattern" for one cell corresponds to our s\*(q), and a perturbation test checks whether q returns toward a gap and setpoint consistent with R9(d).

### M1.4 The cell as a quadruple, and the pairing table as the whole configuration

**Where:** `OB/records/runs/20261022-what-occupies/FINDINGS.md:43-82` (§§2-3).

**What it says (agent text).** "A cell is a quadruple `(i, p_i(·), w_i(·), θ_i)`": label, position, activation weight, direction. It is read in polar coordinates at A. The table of pairings with three landmarks, the base centre and two rim poles, "determines every p_i exactly".

**Status:** proposed, and marked "PROPOSAL. Nothing here is adopted."

**What it gives us (M1, M2).** A minimal record schema for a cell (label, place, activation, direction). Also a recovery check: three pairings with fixed landmarks reconstruct a position, which is a deterministic consistency test on any coded data.

**Fit:** fits with §0's translation. Their w_i is per-cell activation, which matches R7's per-cell activation.

### M1.5 Unit choices in other domains, and the identity confound

**Where:**
- `OB/design/PROGRAM-DESIGN.md:475-489` (§10.1, table of three domains);
- `OB/research/arkenos-reviews/empirical-audit.md:63` and `:96-97`.

**What it says.**
- The domains, in Billy's words: "institutions (social systems more broadly); corpora of publishers of argumentative essays and blogs; ai agentic operating systems." (`PROGRAM-DESIGN.md:473`).
- The table (agent text) proposes what an expression or cell is in each domain: institutional texts and acts; authored conclusions; agent messages, actions and changes.
- The audit (agent text) found that the Fed run "No stable content identity was declared". It names the confound "Data composition versus state motion": a hull can change without any cell moving. The stated control is a "stable-identity replay".

**Status:** design (the table); audit finding on a run (the confound).

**What it gives us (M1).**
- A candidate unit for each domain we might test.
- A named confound with its control: track the same labelled cell across windows. Otherwise a change in which cells are present looks like motion.

**Fit:** fits as is.

### M1.6 "The conclusion" as unit is only a hypothesis

**Where:** `OB/design/PROGRAM-DESIGN.md:51`.

**His words.** Billy: "the "conclusion" being the most identifiable and best place to start for mapping semantic meaning geometrically is a hypothesis that itself remains unproven."

**Status:** his position, recorded in the design.

**What it gives us (M1).** Which text unit is a cell stays a choice to test. One way is to run two units, paragraph and conclusion, as a robustness check (§5.7 of the same file).

**Fit:** fits as is.

---

## M2. Reading a cell's position from data: depth, direction, setpoint, gap

### M2.1 A complete frozen codebook for height, the two direction items, departure and stance (most useful)

**Where:** `OB/records/runs/20261022-ratification-reader/PROTOCOL.md`:
- §4, lines 162-180: the axis readings;
- §6.1, lines 388-407: the prompt, frozen verbatim;
- §6.4, lines 424-443: a lexical control reader;
- §5.3, lines 211-286: the gate.

**What it codes.**
- **HEIGHT 0-9:** "how much possible evidence could show the claim false?" (inverse falsifiability). Stored as h = s/10 ≤ 0.9.
- **LG, −3 to +3:** local to global.
- **IO, −3 to +3:** means (input) to ends (output). The direction is θ = atan2(IO, LG), which puts global at 0°, output at 90°, local at 180° and input at 270°.
- **KIND** is recorded first: describe or recommend.
- **DEPARTURE 0-4:** "can the claim be held together with A as written? This is not whether the author approves of A."
- **STANCE, −2 to +2:** collected separately, "so that departure can be shown to differ from it".

**The gate, G0, which every reader must pass before reading anything.**
- Twelve anchors with expected departure ranges, for example the 1787 text at 0 and the Articles of Confederation at 2 or more.
- Seven direction anchors.
- Five **stance-diagnostic probes**: descriptions by opponents that are nonetheless compatible with A, with expected departure ≤ 1. A reader that reads side or stance fails. The pass is "at least 4 of the 5" (line 272).
- An ordering test with an AUC bar.

**Status:** run, as part of the direction check.
- The first reader passed the gate. Gate and reads together took 912 calls, with no money spent.
- The second reader failed one anchor of twelve. Billy: "1, fine. go" (W-047, `APPROVALS.jsonl:82`).
- Measured re-read wobble of the first reader: height sd 0.061 of cone height; departure sd 0.358 steps (`OB/records/runs/20261028-direction-check-run/RESULTS.md:469-471`).

**What it gives us (M2; R9; R7).**
- A ready instrument for direction θ, as a two-item compass.
- A ready instrument for gap, through departure and §0 (gap = d/√2).
- A built-in check that keeps gap separate from stance (approval or opposition), which our gap must never become.
- A known wobble to set error bands.

**Fit:** needs one translation, for height. Their height is inverse falsifiability. Our y is "how much else rests on the fact" (THE-SPACE §1). Two options:
- swap in the rubric of M2.2 for height;
- or treat inverse falsifiability as a rival reading of depth and report both.

Direction and departure fit as is, through §0.

### M2.2 Depth as "revision impact": a rubric that measures exactly our vertical axis (most useful for depth)

**Where:** `OB/records/runs/20261022-height-measurement/REPORT.md`:
- construct, lines 11-32;
- rubric verbatim, lines 71-124;
- secondary rubrics, lines 125-152;
- full experiment and decision rules, lines 166-297.

**What it says (agent text).**
- Construct: "the expected extent to which rejecting a claim, within a specified epistemic or practical system at a specified time, forces revisions to downstream beliefs".
- The unit is the claim plus a context card: the system, the agent, the time and the task.
- The score is 0-6, from "Observation-token" to "Framework-identity commitment".
- Five diagnostics are scored 0-4: direct defeat, **revision breadth** ("how many other conclusions, rules, explanations, or practices would require reconsideration?"), evidence governance, anomaly shielding, and practice identity.
- The rater must return `INSUFFICIENT CONTEXT` rather than guess.
- Controls: paraphrase pairs that shift abstraction; certainty wrappers ("It is certain that ...", "It may be that ..."); a lexical baseline; rival ratings of abstraction, certainty and importance.

**Status:** proposed. It is a research report, and every statistic is "Not estimated" (lines 282-296). It was used as evidence in `20261022-what-occupies/DECISIONS.md:30`.

**What it gives us (M2; THE-SPACE §1 y-axis; R9's depth).** "Revision breadth" is our y: the share of the system's facts that would become undefined if this one failed. The design already separates depth from abstraction, confidence and importance, as our y requires.

**Fit:** fits as is.
- Our y is a share of facts, so revision breadth should be scored as a count over the system's facts, then divided by their total.
- The 0-6 ordinal score is the fallback.

### M2.3 Billy's inclusion rule for height: a deterministic constraint test on any depth instrument

**Where:** `OB/design/PROGRAM-DESIGN.md:201`. He set it in the essay application.

**His words.** Billy: "If X includes Y, X cannot sit strictly above Y. Ties and incomparables are allowed. Upside-down is the only fail."

**Status:** his test rule.
- The Hanania hand checks applied it: one label moved.
- Billy: "One pair plus one label fix is not a pass." (`PROGRAM-DESIGN.md:41`).

**What it gives us (M2; depth).** A known-false check on a depth reading that needs no reference data: any inversion is an error.

**Fit:** fits, with one stated translation. If X includes Y, then X fails whenever Y fails, so X rests on Y. Our y is how much rests on a fact, so y(Y) ≥ y(X). That is the same order his rule demands.

### M2.4 The cell's window and two-cell overlap are already proved in Lean (most useful for exact formulas)

**Where:** `OB/theory/proofs/lean/Obelisk/Wedges.lean`:
- doc comment, lines 1-30;
- `mem_wedge_iff_angle` (line 211);
- `wedgesApart_comm` (line 263);
- `wedge_inter_wedge_eq_empty` (line 268).

**What it proves.**
- The wedge is `wedge p := {y | (1 − h)‖y.1‖ < ⟪y.1, p.1⟫}`, and its half-width is "`arccos(1/R)` with `R = ‖p.1‖ / (1 − h)`".
- When half-widths sum to no more than the angle between two cells, their wedges are disjoint.
- The package's grouping (`OB/package/src/obelisk/worlds/planted.py:31`, "phi = arccos(1/tan(alpha))") uses the same formula.

**Status:** proved (Lean). No row for it was found in `OB/theory/CLAIMS.jsonl`.

**What it gives us (M2; R9(b), R9(f), and R9's two-cell overlap).**
- In our coordinates the wedge condition is ρ cos(θ − θ_q) > D. That is R9(b)'s window, ⟨k_θ, q⟩ > 0.
- The half-width is our α(q) = arccos(D/ρ).
- Disjointness is R9's overlap test turned around: two windows overlap iff |θ_J − θ_K| < α_J + α_K.

So our window, and the overlap of two cells' windows (the "exact overlap" R9 links to his how-will-reasons.md line 257), have machine-checked counterparts. They can be computed directly from coded (h, d, θ).

**Fit:** fits as is, through §0. The wedge lies on the cell's own side, so no reflection is needed.

### M2.5 The share of the order on the cell's side, as a closed function of the window angle

**Where:**
- `OB/theory/proofs/lean/Obelisk/CircleSegment.lean:632`, `interior_share_single`;
- `OB/theory/proofs/lean/Obelisk/RelDepartureRecovery.lean:43`, `relDeparture_eq_of_interior_share_eq`;
- `OB/records/runs/20261023-measurement-from-a/PACKET.md:51-57` (T3).

**What it proves.**
- The share of the cone a single cell carves is ι = (arccos a − a√(1 − a²))/π, with a = segA h d.
- Equal shares imply equal relative departures, so the share recovers departure.
- T3 shows the Lorentz pairing carves "the segment beyond a chord at distance τ t_p/|x_p|" on the cell's own side, with the same share.

**Status.**
- Proved (Lean).
- In the register, `CL-205` is approved under W-015. Billy, W-015: "Record circle-segment and Lipschitz as proved under their exact hypotheses, with adoption into the general theory remaining a separate, unruled status." (`APPROVALS.jsonl:50`, a substring of the verbatim field).
- Rows `circle-segment` and `rel-departure-recovery` are "unapproved" as theory (`CLAIMS.jsonl:213, 226`).

**What it gives us (M2; R9; THE-SPACE Theorem 4.2).** With a = cos α:
- ι = (α − sin α cos α)/π, which is the share of each slice of the order on the cell's side of its dividing plane through A;
- that plane meets the surface at the edges of R9(b)'s window.

This gives the "window of the order it can reach" one number per cell, from coded h and d, with a Lean proof behind the formula.

**Fit:** needs one stated translation. The share is of Euclidean slices of the solid cone, not of our hyperbolic levels. Use it as an ordinal or descriptive measure of window size, not as a hyperbolic area.

### M2.6 "Measure from A, then triangulate": his words, which are R9's construction

**Where:** `OB/theory/APPROVALS.jsonl:57-58`; `OB/records/WILLS-WORDS.md:233, 269, 309`.

**His words.**
- Billy: "We can use distance from A as the way to measure and then triangulate our way to "3" (W-022; the message is cut off there).
- Billy: "We can still measure distance from the surface even if that isn't the reference point" (W-023).
- Billy: "Tell me why distance from A isn't just the simple measurement for cell coordinates" (`WILLS-WORDS.md:309`).

**Status:** approved (W-022, W-023). W-022's scope row reads: "the measuring frame is A ... surface distance is derived."

**What it gives us (M2; R9).** His own October rule of measurement:
1. measure the cell from A;
2. derive its distance to the surface by triangulation.

R9's triangle (q, A, s\*) is that procedure made exact. Measure (D, ρ, θ) from A; then σ, s\*, the gap and α follow (R9(f)).

**Fit:** fits.
- "Distance from A" in his words can be read as either the Euclidean √(ρ² + D²) or our σ.
- R9 says only σ, the triangle's invariant, is the same in every frame.

### M2.7 Departure is kept separate from stance; the "describe or recommend" split

**Where:** `OB/records/runs/20261022-ratification-reader/PROTOCOL.md:166-180` (§4, the D7 options). The probe file is `probes.jsonl`.

**What it says (agent text).**
- Option 2 scores both kinds of claim by compatibility with A.
- Option 1 scores a recommendation by the size of the change to A it asks for, and states that then "departure and stance are not separable by design".
- Billy's choice between them is listed as decision D7, open.

**Status:** proposed. Option 2 was the default text in force for the run (§6.1).

**What it gives us (M2; R7).** Gap and persuasion stay apart only if claims that recommend a change to A are coded separately from claims that describe A. This is an explicit coding procedure for doing that.

**Fit:** fits as is.

### M2.8 Obelisk's other position quantities, for reference

**Where:** `OB/theory/APPROVALS.jsonl:29, 25, 56`; `OB/theory/THEORY.md:88-143`.

**What it says.**
- **Height**, Billy: "the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale" (S49, G18).
- **Direction and departure** "are true scales too" (S49, G29; his word "yes").
- **L3** is read from the gap at the start and end of a window. Billy: "if the space has shrunk, that would imply a positive reading of L3." (S45).
- Billy: "Well yes L3 will have measurably changed but that's the point" (W-021): motion along a ray from A must register.

**Status:** approved.

**What it gives us (M2).** Three standing requirements for our instruments:
- equal steps are equal amounts;
- the reading of change uses only the two endpoint records;
- motion along a ray from A must show.

The third is true of our gap. Along a ray from A, ρ/D is fixed, so α is fixed but σ changes.

**Fit:** the gap fits through §0. Obelisk's exterior gap and drawing rules have no counterpart in our model, so only the endpoint discipline is taken here.

### M2.9 A position change measured on real dated text: the direction check

**Where:** `OB/records/runs/20261028-direction-check-run/RESULTS.md:9-12` and §15; `OB/records/runs/20261029-real-text-close/LESSON.md:26`.

**What was measured.** Do one writer's placements move "toward fitting the Constitution's text (departure falls) and toward the concrete (height falls)" from essay to essay?

**Status:** run, with results.
- 60 steps; 19 moved beyond the essay's own error.
- 13 of the 19 moved "the other way" and 6 "our way".
- Verdict: "AGAINST at the bar", by the thinnest margin.
- The LESSON routes this to the instrument and the mapping, not to the theory. Billy closed the line: "Ok. Go." (W-049).

**What it gives us (M2, M5).** The only real-data measurement in Obelisk of a cell's position changing over time. It gives:
- a sign test, as a procedure;
- an error rule for one essay. Billy: "Change it" (W-042), so that "an essay's error includes how much its own paragraphs differ";
- a record of what such a test costs.

**Fit:** the procedure fits as is. The prediction it tested came from Obelisk's synthetic law (W-030), not from our model.

### M2.10 How far a reader can be trusted on position: precision bars and identifiability

**Where:**
- `OB/theory/APPROVALS.jsonl:67`;
- `OB/records/runs/20261029-real-text-close/LESSON.md:38-40`;
- `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/INVENTORY-RUNS-RESEARCH.md:28-34`, a map; I checked it against `OB/records/runs/20261025-ident-test-v4` only through the LESSON.

**What it says.**
- Billy answered "Ok" (W-032) to the head's wording: "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row."
- In the synthetic test, error at telling motion laws apart was 1.9% at a blur of 0.01 and 48% at 0.1, against 66.7% for chance.
- The language reader's wobble, 0.061, is about six times W-032's bar.

**Status:** approved (the bar); run, synthetic (the table).

**What it gives us (M2).** A worked precision budget: what position error a trajectory test needs before it can tell laws apart. Our tests of R9(d), that gap times setpoint depth is constant on a level, will need the same budget.

**Fit:** fits as is, as a method. The numbers belong to Obelisk's synthetic law.

### M2.11 Cells that settle on their own target cannot be told apart by position alone

**Where:** `OB/records/runs/20261027-own-target-pilot/RESULTS.md:19-27`.

**What it found (agent text).** A writer who settles on "a target of his own short of the surface" passed every check that looks at one stand's places. "No check that looks at one stand's places alone told settling from the rule's motion."

**Status:** run (synthetic pilot), reviewed pass with changes.

**What it gives us (M2; R9 setpoint).** A caution with a remedy. Reading a cell's setpoint from its trajectory alone is weak. A test of s\* needs a second observable: a perturbation and return (W-054, M1.3), or the cell's own statements coded as in M2.1.

**Fit:** fits as a method caution.

### M2.12 The "reach" from A, direction by direction

**Where:** `OB/records/runs/20261023-measurement-from-a/PACKET.md:7-12` and `:29-41` (T1).

**What it says.**
- The packet quotes Billy, through a Hermes report: "without the axiom to orient, then there is no basis for quantifying the coordinates" (dated 2026-10-01 in the packet, line 9).
- T1 (agent text): under the tent, sector and sweep the drawn region is star-shaped about A, so "the whole region is described by one function on the sphere of directions from A". A window's change "is a sum over directions from A".

**Status:** proved in the packet, checked numerically, reviewed pass with changes; not adopted.

**What it gives us (M2, M4).** [READING] A way to keep a measurement as a profile over directions θ, rather than one number. R8(a) reads the order's total first and its lean second, which are the zeroth and first moments over directions.

**Fit:** needs translation. The reach is defined for Obelisk's drawing rules, which our model lacks. Only the "profile over directions from A" idea carries over.

### M2.13 The Klein and de Sitter reading of a cell's cut, with runnable fixtures

**Where:**
- `OB/research/threads/geometry.md:13-23`;
- the runnable command, cited at `OB/research/instrument-coverage.md:7`, is `tools/research.py run geometry-correspondence`. It was not run here.

**What it says (agent text).**
- An outside cell gives a unit spacelike normal n(p) on de Sitter space.
- Its cut of each inner level is a Klein chord.
- "The reflection J is indispensable."
- Fixture: cell p = ((2,0),1) gives ι = 1/3 − √3/(4π).

**Status:** finite diagnostics passed; not adopted.

**What it gives us (M2; R9(b)).** The same duality R9(b) cites (Czech et al.), with exact rational fixtures that a test of our window code can use.

**Fit:** fits, with the reflection stated in §0.

---

## M3. Activation (L2): how Obelisk proposed or ran its measurement

### M3.1 Billy's meaning, stated so a measurement can be checked against it (most useful)

**Where:** `OB/theory/APPROVALS.jsonl:128` (W-082) and `:129` (W-083). Earlier source: `OB/sources/primary/L2-selected-source-messages.json`, message id 14135.

**His words.**
- Billy: "how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system" (W-082).
- Billy: "it is about a cell or agent's friction against or contribution towards the salience of the A" and "low activation = something like apathy towards the A" (W-082).
- Billy, 2026-10-01 (message 14135): "it is possible there's high engagement and activation and it all amounts to basically noise and energy expenditure, no work product."

**Status:** approved (W-082, W-083). Billy also said, in W-082: "make damn sure it is never forgotten again in this project."

**What it gives us (M3; R7, R8).**
- R7(b) needs activation and persuasiveness to be independent. W-082 says activation is a magnitude that ignores stance (opposition counts high).
- The 10-01 message says high activation can be noise. That is R7(a)'s noise case.

**Fit:** fits as is.
- Activation in R7 is per cell. W-082 says "actors ... across the system".
- In Obelisk, L2 is the system-level value supplied from outside. Billy: "Keep it given from outside" (W-055, line 90).
- So a per-cell measurement is ours to aggregate (M3.4).

### M3.2 A qualification design for an activation instrument: six case contrasts and rival readings (most useful)

**Where:** `OB/research/threads/measurement.md`:
- target, line 9;
- rivals S, E, W, T, F, lines 29-33;
- the six contrasts, lines 41-48;
- nonhuman bridge, line 52;
- interventions, lines 56-58;
- scorability contract, lines 76-86;
- gates, lines 94-97.

**What it says (agent text).** Five rival readings of what an instrument measures:
- **S**, salience;
- **E**, endorsement or compliance;
- **W**, work or effect;
- **T**, textual cue;
- **F**, specific to one family of reader.

Six contrasts each instrument must get right:
1. opposed versus supportive, both high;
2. engaged but low in effect versus apathetic;
3. high output from routine compliance versus consequential engagement;
4. many mentions versus nonverbal engagement;
5. zero net movement from maintenance versus inactivity;
6. a perturbation that bears on A versus one that does not, at equal burden.

The study crosses stance, available efficacy and relevance to A. It counts N_registered, N_keyed, N_scored and N_correct, and keeps "missing" apart from "wrong".

**Status:**
- proposed ("design for review, qualification-boundary audit 2026-11-05");
- registry status `needs_independent_anchors` (`OB/research/registry.json`, entry `activation-measurement`).

**What it gives us (M3, M6; R7).**
- A test design for R7(b). Contrast 1 checks that activation does not follow stance.
- Contrasts 2 and 3 check that activation does not follow effect or effort.
- The scorability counts give our pipeline an honest denominator.

**Fit:** fits as is.

### M3.3 A known-false witness for any activation estimator built from performance

**Where:** `OB/research/threads/measurement.md:117`.

**What it says (agent text).** The game v(a) = +1, v(b) = −1, v(a,b) = 0 shows that "an engaged yet powerless player and an apathetic powerless player can have the same all-zero performance game. Any estimator using only that game gives both the same answer."

**Status:** exact diagnostic, checked in a separate record. That record, `.arkenos/runs/20261104-workspace-structure/experiments/ob4-diagnostics.json`, is not in this clone (cited at `OB/research/instrument-coverage.md:10`).

**What it gives us (M3, M6; R7(b)).** A ready control: any estimator of activation that uses only effects must fail it.

**Fit:** fits as is.

### M3.4 How per-cell activation may be combined: a size-weighted mean is forced, and missing differs from zero

**Where:** `OB/records/runs/20261022-what-occupies/evidence/aggregation-characterization.md:12-40`. It is a pasted Letta report from the day the run was asked for (2026-10-22), "run with no Obelisk context by design".

**What it proves (agent text).**
- Under refinement invariance, only a size-weighted rule survives: "you may not weight by √size, log‑size, or any nonlinear function of size".
- With additivity of the active amount, A(C) = Σ sᵢxᵢ / Σ sᵢ (Theorem 4).
- Imputing a constant for missing evidence fails (Proposition 5). Coverage κ gives bounds on the true value.

**Status:** evidence, not adopted. W-055 says the theory itself never computes L2 from cells.

**What it gives us (M3; R7, R8).** If our model needs a system-level activation from per-cell values, this says which rules are admissible. It also keeps "no evidence" separate from "known zero".

**Fit:** fits as is, as an application-level rule.

### M3.5 The desk proposal on activation, and its three reviews

**Where:** `OB/records/runs/20261030-activation-measurement-scope/`:
- `brief.md:1-29`;
- `review.md:32`;
- `review-0dbdf7a.md`, F1 and the table;
- `review-dab48e5.md:36, 42, 51`.

**What it says.**
- Billy approved the scope: "a short desk-only proposal for external activation measurement: meaning and boundaries, candidate evidence sources, and cheap rejection checks." (W-081, `APPROVALS.jsonl:127`).
- `PROPOSAL.md` itself is not in this clone. Its branch `arkenos/issue-108-activation-scope` is absent; `git branch -a` shows only `main`.

What the reviews add (reviewer text):
- **A reference-dependence pair:** "the same record with A changed, or with the system indifferent to A. If the record does not change ... reject it" (`review.md:32`).
- **A processor-load negative control:** effort passes naive checks.
- **The mention trap:** a count of how often A is mentioned passes every check the proposal stated (`review-dab48e5.md`, F1, line 36 for the fix).
- **A nonhuman worked case** (`review-dab48e5.md:42`): a bacterial colony under quorum sensing, with wild type, cheater, receptor knockout and dormant cells. The cheater is "friction against A".
- **A co-actor test** (`review-dab48e5.md:51`), offered as the reviewer's own reading of W-082: does a cell's state depend on how its co-actors stand toward A? A thermostat would fail; a cheater cell would pass.

**Status:** proposed, three reviews each "pass with fixes"; never put to Billy as a method.

**What it gives us (M3, M5; R7(c), R7(d)).**
- The co-actor test measures whether a cell responds to other cells' stance toward A. That is close to R7(c)'s two-way flow and R7(d)'s perceived persuadability. This is a reading, and it is the reviewer's.
- The colony case is a nonhuman test bed (W-083).

**Fit:** needs translation.
- "Co-actors' stance toward A" becomes, in our terms, the other cells' signals O_K as received in X_J.

### M3.6 MEG, an instrument for goal-directedness, with an A-swap test in code

**Where:**
- `OB/package/src/obelisk/meg.py:1-23`;
- `OB/package/src/obelisk/worlds/planted_agents.py`;
- `OB/package/tests/test_worlds.py:151-163` (`test_wrong_axiom_reads_zero_activation`).

**What it says.**
- Maximum-entropy goal-directedness (MacDermott et al., arXiv 2412.04758) on a finite deterministic MDP, signed, clipped to [0, 1].
- Planted agents have a known pull β toward A.
- The test checks that reading the same trajectory under a different axiom gives L2 = 0.

**Status:**
- software; "**dormant**: no run record uses it since the 2026-10-22 reset" (`OB/records/runs/20261029-organization/inventory/C-software-environment.md:28`);
- it measures directedness, not W-082's salience (`20261022-what-occupies/RECORD-PROPOSAL.md:95`).

**What it gives us (M3, M6; R9).** A worked example of the A-swap control. It may also be a candidate measure of how strongly a cell steers toward its own setpoint s\* in a synthetic world. That is a reading.

**Fit:** needs translation. Use it for steering toward s\*, not for W-082's activation.

### M3.7 The earlier activation framings, kept for traceability

**Where:**
- `OB/theory/APPROVALS.jsonl:54, 62, 123`;
- `OB/records/WILLS-WORDS.md:283`;
- `OB/theory/current.md:13-19`.

**His words.**
- Billy: "activation is what L2 is measuring." (W-019).
- Billy: "L2 is a degree" (W-027).
- Billy: "Focusing on measuring L2 is a research priority: finding a justified way to obtain activation." (W-077).
- Billy: "I say we just focus on measuring L2 because L3 is even more unmeasurable without L2" (`WILLS-WORDS.md:283`).

**Status:** approved (W-019, W-027, W-077).

**What it gives us (M3).** A degree reading. The scope row of W-027 says identical cells at activation x give L2 = x whatever their number, which is the reflexivity axiom used in M3.4.

**Fit:** fits as is.

---

## M4. The order's content: generating A's consequences, surfaces and edges deterministically

### M4.1 His requirement on surface generation, and the fields he named (L18)

**Where:** `OB/theory/sources/geometry-20260930/seal.md`, lines 69, 73, 97, 103, 107.

**His words.**
- Billy: "it is still very much an open question how we generate the cone surfaces in language terms. but there is prior work on this that we can draw on, especially in the fields of like computational semantics and formal logic and predicate logic" (line 73).
- Billy: "what we should seek to prevent is the same axiom being adjudicated different edges based on a different LLM doing it or something. this needs to be deterministic and replicable." (line 73).
- Billy: "the floor is theoretically the most atomic units of meaning. like maximally context-light and descriptive-heavy." (line 69).

**Status:** his words in the 2026-09-30 seal. Under "Founder rulings, verbatim" the seal records "None" (lines 7-9), so these are direction, not rulings. Lines 103 and 107 record that no method was chosen and no literature read.

**What it gives us (M4; P-Det, R8(e)).**
- R8(e) and P-Det need the order to be a fixed function of A. His Sept 30 requirement is the same thing put as a measurement rule: any procedure that produces the order's content must give the same edges every time.
- The seal adds, as Hermes's consequence (line 97): "the generator should be a procedure with an LLM at most filling slots inside it, never the LLM being the procedure."
- The floor maps to our D = 2, the material end.

**Fit:** fits as is.

### M4.2 A finite logical bridge from an axiom to its allowed contents

**Where:**
- `OB/origin/origin-2026-09/proof-bundle-and-session-seal/obelisk-session-seal-2026-09-23-v2/prior-seal/baseline/docs/research/obelisk-three-layer-reproof/PROOF.md:137-141` (P13);
- the same folder's `MODEL.md:65`;
- `OB/theory/sources/geometry-20260930/ANCHORS.md:29`: "P13 is not a natural-language surface procedure".

**What it says (agent text).** "For any finite nonempty downward-closed K, let A_K be the disjunction of exact Boolean valuation clauses for its worlds. A valuation satisfies A_K exactly when its true-atom set belongs to K."

**Status:** a written proof in the September bundle, called "an optional classical candidate interpretation".

**What it gives us (M4; R1, R5(a)).** A deterministic, finite, checkable way to go from an axiom written in propositional logic to a fixed set of contents. That is a working instance of "A's content fixed by A".

**Fit:** needs a stated translation.
- P13 builds the set of packages *compatible* with A.
- Our order is what *follows from* A (R1).
- In finite propositional logic, the set of formulas A entails is equally computable, by checking the satisfying valuations. So the same machinery gives our order's content once A is written as a formula.
- Turning language into atoms is still the open step.

### M4.3 His bar for repeatability, which a language reader fails by construction

**Where:** `OB/design/PROGRAM-DESIGN.md:53` and `:285`; `OB/records/runs/20261029-real-text-close/LESSON.md:40`.

**His words.**
- Billy: "this needs to be computational such that the same two passes over the same text would never not have two different results" (`PROGRAM-DESIGN.md:53`).
- Billy: "jev or similar, while LLM inference, is quasi deterministic when used properly to classify along explicit dimensions" (`:285`).

**Status:** his positions, binding on Obelisk's testing program (`PROGRAM-DESIGN.md:45`). The LESSON uses the first to route the real-text failure to the instrument: "A language reader fails it by construction".

**What it gives us (M4, M6; P-Det).** A pass condition for any instrument that places cells or generates the order: two passes give identical output.
- `PROGRAM-DESIGN.md:285` turns his jev view into a hypothesis to test at the reliability rung.
- `PROGRAM-DESIGN.md:252` gives the re-run kind of replication: "the frozen bundle reproduces its own outputs".

**Fit:** fits as is.

### M4.4 The order of operations: build the surface first, then place cells against it; a check that nothing lands inside

**Where:** `OB/theory/sources/geometry-20260930/seal.md:87` and `:125`.

**What it says (seal text).**
- "The ideal's surface is generated from the axiom, blind to the corpus; expressions are matched to it and placed relative to it". The seal records: "Will confirmed the sequence as the vision". It also says the detailed steps are "Hermes's proposal, not adopted".
- Line 125, the inside check: "an expression matched inside the ideal falsifies the surface at that point".

**Status:** direction he confirmed (the order of operations); proposal (the steps and the inside check).

**What it gives us (M4, M6; R2, R4).**
- Generating the order from A before reading any data keeps it blind to reality's data. That is P-Det, as a procedure.
- The inside check is a known-false test for our model: by R1 and R4, no cell of reality can lie in the order. A coded cell that lands inside points at the coding or at the generated order.

**Fit:** fits as is.

### M4.5 A spec for distance to the order, sensitive to meaning and not to wording

**Where:**
- `OB/theory/sources/geometry-20260930/seal.md:107`;
- `OB/design/PROGRAM-DESIGN.md:211` (item 3).

**What it says (agent text).**
- A distance between a real sentence and an ideal formulation "Must react to changed quantifiers, scope, condition direction and exceptions, and not to rewording."
- The qualification step requires "paraphrase must not move the reading beyond tolerance; polarity flips, scope changes and condition reversals must move it".

**Status:** requirement (Hermes, in the seal); proposed check (design).

**What it gives us (M4, M2; R9 gap).** Acceptance tests for any instrument that measures our gap |q s\*| against generated content.

**Fit:** fits as is.

---

## M5. Persuasion, stance change, influence between cells, and staleness

### M5.1 His words on persuasion, which line up with R7

**Where:** `OB/theory/sources/l2-closure/L2-research-full-closing-draft.md`, lines 34, 38, 76, 82, 146-148, 192.

**His words.**
- Billy: "it's about the intermediation. some people have strongly held beliefs that they strongly assert without ever having reasoned through it themselves." (line 34).
- Billy: "the same person can be highly persuasive when the system is in one state and not very persuasive in another." (line 38).
- Billy: "persuasion could also mean that the gap widens." (line 82).
- Billy, on coalitions: "all of which observe the same apex ideal, but each of which may have a different image of what specific part of the scaffolding needs to be worked." (line 76).

**Status:** his words in a draft for founder approval dated 2026-09-22, which was never written or pushed (line 4). Lines 146-148 (agent text) record: "No fixed personal persuasion score, universal updating equation, or factorization of these influences was adopted."

**What it gives us (M5; R7, R3).**
- Line 34 is R7(a): a strong assertion with no uptake carries nothing.
- Line 38 is R7's persuasiveness I(F; O_K), which depends on the cell's state.
- Line 76 is R3: each coalition holds its own picture Π_J of the same order.
- Line 82 says persuasion can move the gap either way, so no test should assume it shrinks.

**Fit:** fits as is. They are readings of the same quantities, not new measurements.

### M5.2 A randomized test of how lagged information changes behaviour: a staleness manipulation

**Where:** `OB/research/threads/mechanisms.md:13-57` (M1), especially lines 19 and 30.

**What it says (agent text).** Rival P: "Information about real progress renews continuation; long feedback delays can resemble futility even when work is effective." The design randomizes teams on the same work to "immediate truthful audit feedback versus delayed truthful feedback". The primary outcome is voluntary continuation, analyzed by team, with a ±10-point band.

**Status:** proposed; "no recruitment is authorized now" (line 42).

**What it gives us (M5; R3(c), the staleness of a picture).** The only design in Obelisk that manipulates how stale a cell's picture is while holding the facts fixed. It is a direct template for testing R3's lag.

**Fit:** needs translation. The "audit feedback" becomes a fact registered in the order. Its delay becomes the lag D_q − D_e in R3(c), measured in moments.

### M5.3 Bounded confidence: a coded rival law of influence between cells, with shuffled time as a control

**Where:**
- `OB/package/src/obelisk/worlds/rivals.py:1-26`;
- `OB/records/runs/20261029-rival-dynamics/RESULTS.md:1-9`;
- the map's summary in `INVENTORY-RUNS-RESEARCH.md:43-47`.

**What it says.** Rival D3 is "bounded confidence (Hegselmann-Krause form) under the unrolled-coordinate mapping". D5 is "shuffled time", a known-false control. The run happened on 2026-10-29 and is "INCOMPLETE by the frozen definition". Its predictions came out 16 borne out, 16 not, and 4 not scoreable (per the map).

**Status:** run (synthetic), incomplete; labelled "made up, ours, for this run only".

**What it gives us (M5, M6; R7(c)).** A standard model of cells influencing each other, already mapped into cone coordinates and coded in the standard library. It can serve as the rival our law of persuasion must beat, with shuffled time as the control that must fail.

**Fit:** needs translation. Its mapping into the cone is Obelisk's §3.3 mapping, a declared synthetic choice. It would have to be remapped to reality's levels.

### M5.4 Stigmergy: influence through the shared state, not cell to cell

**Where:**
- `OB/origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md:169-195` (E5);
- the pointer record `OB/theory/conjectures/C-006-stigmergy-stated-formally.md`.

**What it says (agent text).** "σ_{k+1} = F(σ_k, w_k) ... w_k = Π(σ_k)". Each agent's work "depends only on the shared state".

**Status:** conjecture (open). It is "blocked on Will's decision about work's form".

**What it gives us (M5; open item 2, P-S).** A precise form of the second channel that R3(d) leaves open: a cell learning from a change in shared reality rather than from another cell's signal. A test of P-S has to tell the two apart, and this is the formal alternative.

**Fit:** fits as is.

### M5.5 Distance to a reference, and how a reference drifts: formal tests of "returns when disturbed"

**Where:** the same `EXTENSIONS.md`:
- E1, lines 30-66 (`dist(x, R)`, `Invariant`, `Stable`, `Attractive`, `GoalDirected`);
- E2, lines 67-86 (Hausdorff, Wasserstein or volume distance);
- E8, lines 244-256 (a reference that drifts).

**Status:** conjectures C-002, C-003 and C-009, all open. E2 is "best kept as an *application* instrument".

**What it gives us (M2, M5; R9).**
- `dist(x, R)` with Stable and Attractive is a test of whether a cell regulates toward its setpoint s\*.
- E8 is the case where the setpoint itself moves.
- In R9, s\* moves whenever q moves. E8 asks how to tell "the setpoint moved" from "the cell failed to regulate", which is the identification problem a setpoint test must solve.

**Fit:** fits as is, with s\* in the place of R.

---

## M6. Data sources, pipelines, protocols and controls already built or specified

### M6.1 The testing apparatus: ladder, A-swap, known-false controls, freeze hashes, four-way verdict (most useful)

**Where:** `OB/design/PROGRAM-DESIGN.md`:
- the evidence ladder, rungs 0-6, lines 147-161;
- the A-swap, line 177: "run the same material under a second fixed axiom; readings that do not change are not readings relative to A";
- instrument qualification, eight checks, lines 203-216;
- the freeze, line 220: "a `FREEZE.json` lists SHA-256 hashes of the protocol, inputs, code, prompts, instrument versions and the axiom text";
- severity, lines 235-242: known-false controls such as "shuffled dates, permuted labels, a swapped axiom, a synthetic world with the opposite dynamic";
- the verdict, lines 287-298: Corroborated, Refuted, Inconclusive, or "Invalid (no verdict)";
- LLM annotation rules, lines 270-285;
- failure routing, line 330 onward.

**Status:** design, partly applied in runs. The direction check used freeze-by-hash, a gate and verdict rules (M2.9).

**What it gives us (M6; every R).**
- The A-swap is our test that a reading depends on A (R1, R8(f)).
- The known-false controls are severity checks for any test of R3, R7 or R9.
- The four-way verdict keeps a failed instrument apart from a failed result.

**Fit:** fits as is. The existing ml-pipeline gates can take these as added checks (CROSSWALK §2, row 19).

### M6.2 The blinding pipeline and a frozen lexical control reader

**Where:**
- `OB/records/runs/20261022-ratification-reader/PROTOCOL.md:424-470` (§6.4 lexical control reader R3; §7.2 blinding; §7.3 blinding check);
- `OB/records/runs/20261028-direction-check-run/RESULTS.md` §2, the blinding-check table with a side-AUC classifier;
- code `blind.py`, `blinding_check.py`, `gate.py`, `verdict.py` in that run folder.

**What it does.**
- R3 scores height, LG, IO and departure from frozen word lists, for example h = 0.9(C + 0.5)/(C + M + 1). Its stated purpose: "R3 is not an instrument for the mapping."
- The blinding check uses a naive Bayes classifier on format alone, which must fail to predict side.

**Status:** run.

**What it gives us (M6).** A reader that uses surface features only, which any real instrument must beat (`PROGRAM-DESIGN.md:212`, item 4). It also gives a working blinding step for text.

**Fit:** fits as is. The code was read, not run.

### M6.3 The `worlds` package: planted truth for recovery tests

**Where:** `OB/package/src/obelisk/worlds/`:
- `planted.py:1-40`: moves `rise`, `fall`, `turn`, `ray_out`, `ray_in`, `tilt_up`, `tilt_down` and mixed moves, with "the planted truth ... recorded per quantity";
- `flow_world.py`, `reading.py`, `rivals.py`, `rival_scoring.py`, `planted_agents.py`, `sorting.py`;
- tests in `OB/package/tests/`.

**Status:** software. The repository's own record says 241 package tests pass (`OB/CURRENT.md:52`); I did not run them.

**What it gives us (M6; R9, R3).**
- Generators of labelled cells with known moves, to test whether our coding recovers σ, α and s\* (rung 2).
- `rival_scoring.py` provides bootstrap intervals and verdict strings.

**Fit:** needs translation. Planted moves are stated in Obelisk's (h, r, θ). Convert with §0. Our s\* and gap then follow in closed form.

### M6.4 Real data already assembled, and its limits

**Where:**
- `OB/records/runs/20261027-corpus-count/RESULTS.md` (map: INVENTORY-RUNS-RESEARCH.md:50);
- `OB/records/runs/20261029-real-text-close/LESSON.md:51`;
- `OB/records/runs/20261027-sources-scout/RESULTS.md:28-45`;
- `OB/design/PROGRAM-DESIGN.md:42` and `:475-489`;
- `OB/research/arkenos-reviews/empirical-audit.md:55-85`.

**What exists.**

*The ratification essays.*
- The Founding Reader holds 70 documents and 992 paragraph units.
- Clause links give at most four runs of four dated essays on one clause, all by Hamilton or Madison. That is "the supply wall".
- A larger collection, the Documentary History of the Ratification, was scouted from catalogue pages only.
- The Founding Reader is also available as a tool in this session (`the-founding-reader` plugin).

*The Fed dual-mandate runs.* Run 1 placed "501 paragraph units, 25 duplicates and 9 known-level documents".
- Readers from three model families.
- Known-level order held with Kendall τ 0.90 (`PROGRAM-DESIGN.md:42`).
- "direction scales collapsed toward one axis": global/local against output/input correlated at about 0.77.
- Departure interval alpha was 0.483 narrow and 0.562 broad.
- Later run B gave held-out calibration slopes of 1.082 and 0.973 (`empirical-audit.md:84`).

*AI agentic operating systems* are named as a domain, with "Dated founder rulings that change the rules: natural known-change events with before and after periods" (`PROGRAM-DESIGN.md:485`, agent text).

**Status:** run (the corpus count; the Fed runs); proposed (the agentic-systems domain).
- The Fed files themselves are not in this clone. The audit cites them at `obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/`.
- `grep -i fed-dual-mandate ~/INDEX/files.tsv ~/INDEX/archive-members.tsv` found nothing on this Mac. They are likely on the Mac mini, which is not checked here.

**What it gives us (M6, M1).**
- Real material with known order, and its measured reliability.
- A warning that the two direction items collapse toward one axis. That matters for reading our θ.
- A domain where natural before-and-after events exist with exact timestamps.

**Fit:** fits as is.

### M6.5 What an application must declare

**Where:** `OB/theory/THEORY.md:352-372` (§10).

**What it says.** Eight items: scope and reference; objects ("what counts as a cell, and how cell identity is tracked across records"); coordinates; state space; records and windows; activation; normalization; evidence limits.

**Status:** approved. `THEORY.md:367` calls the list "Will's approved wording (W-010)". His word in W-010 was "1. approve" (`APPROVALS.jsonl:44`).

**What it gives us (M6, M1).** A checklist for the protocol of any test of our model.

**Fit:** fits as is. Our model adds the items setpoint, window and picture lag to "coordinates".

### M6.6 Outcomes without a number: a data-quality vocabulary

**Where:**
- `OB/theory/APPROVALS.jsonl:22-24`, S41 and S44;
- `OB/theory/THEORY.md:204-255`.

**His words.** On contradictory data (S44, G02), Billy quoted the assistant's sentence back and chose it: "i suppose that means option 1".

**What it says.** No number is reported when A is absent, not operative, or the evidence is missing. Each case gets its own report: Absent, Inoperative, Unsigned. Contradictory pairs are "flagged", never zeroed.

**Status:** approved (S41, S42, S44).

**What it gives us (M6).** Reporting rules for windows where a cell's picture or activation cannot be read.

**Fit:** fits as is.

---

## Three most useful for writing a test

1. **The ratification reader codebook and its gate (M2.1), with the inclusion rule (M2.3) and the revision-impact rubric (M2.2).**
   - It is a frozen procedure for coding a text cell's direction θ (LG and IO) and gap (departure, then d/√2), with stance kept separate by stance-diagnostic probes.
   - The rubric supplies the depth y.
   - It has already run once, with a known wobble.
2. **The apparatus of controls (M6.1), plus the activation contrasts (M3.2) and the zero-game witness (M3.3).**
   - A-swap, known-false controls, `FREEZE.json` hashes, the four-way verdict, and scorability counts.
   - The six contrasts test R7(b) directly: activation independent of stance and of effect.
3. **Exact formulas from Obelisk's coordinates to R9's quantities (§0, M2.4, M2.5).**
   - These are proved in Lean (`mem_wedge_iff_angle`, `wedge_inter_wedge_eq_empty`, `interior_share_single`).
   - Any coded (h, d, θ) gives our σ, setpoint s\*, gap, window half-angle α and two-cell overlap deterministically. That meets Billy's two-passes bar (M4.3) for everything downstream of the coding.

## Gaps Obelisk does not fill

- **No deterministic generator of the order's content from a natural-language axiom.**
  - Billy's requirement (M4.1) is recorded; no method was chosen and no literature read.
  - P13 (M4.2) works only once the axiom is written in propositional logic.
  - C-030 points to `oversight/ideate/2026-09-30-surface-generation-and-placement.md`, which is not in this clone. The machine index lists that path only inside an export listing (`~/INDEX/archive-members.tsv`), not as a readable file.
- **No qualified instrument at the reliability rung** for any coordinate or for activation. The registry marks activation `needs_independent_anchors`; MEG is dormant.
- **No measure of persuadability or persuasiveness**, and no model of uptake. Obelisk explicitly adopted none (M5.1).
- **No measure of a picture's lag (staleness).** M5.2 is the only design that manipulates it, and it was never run.
- **No measurement of R8's field E or content density ρ**, and nothing on what reality's cells feel of the order's total.
- **No validated way to infer a cell's setpoint from data.** Settling short of the surface was indistinguishable by position alone (M2.11).
- **No test of P-S** that tells cell-to-cell signals apart from witnessing events directly, beyond the stigmergy form (M5.4).
- **No bridge to nonhuman systems for activation:** the colony case is a reviewer's worked example (M3.5).
- **No interval scale for any axis**, and no evidence for one (`empirical-audit.md:84-85`).
- **Not inspected, because not here:**
  - the activation `PROPOSAL.md` on an arkenOS branch absent from this clone;
  - the Fed run files;
  - the `.arkenos/` diagnostic records cited by `research/`.
