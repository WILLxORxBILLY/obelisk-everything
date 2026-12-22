# The measurement map (draft)

Agent-written 2026-11-09 (CST), on Billy's order "Draft them".

For every quantity in `MINIMAL-LAW.md`, this says how it could be read off real records. Options are ranked, and for each one the file gives:
- its source, Obelisk or ours;
- the check that keeps it honest;
- what is known of its reliability.

Obelisk paths are in the repository `/Users/wrm/Developer/obelisk-theory` and were checked in `USEFUL-FROM-OBELISK.md`, or come from the search report `obelisk-search/M-measurement.md`; it says which. Nothing here is chosen. §1 lists what only he can rule. Everything else is open for the data to compare.

## 0. What the law needs from data

| Quantity | Symbol | Role in the law | Section |
|---|---|---|---|
| The axiom of the case | A | origin of everything | §1 |
| The order's facts: depth, direction, date | deposits | the order's content; the field's source | §2.1, §2.8 |
| A cell, and its identity over time | K | the unit that moves | §2.2 |
| A cell's place: depth, direction, departure | x_K → σ, θ, s*, gap, α | position; setpoint; window | §2.3 |
| Activation | a_K | how much holding work the cell does | §2.4 |
| Stance | s_K | sign of the order's pull | §2.5 |
| Persuadability and persuasiveness | π_K | persuasion | §2.6 |
| Picture, and how stale it is | Π_K | orientation | §2.7 |
| Exits | none | cells leaving reality | §2.9 |

## 1. Rulings only he can make

These define the ruler. Data cannot choose them, because they decide what the data measure. They are to be asked one at a time, when he wants.

1. **The axiom A of each case.** One option: the observed axiom, "not necessarily agreed with or not, but what the activation of the space is oriented about" (E029, 2026-11-07). The A-swap control (§3) tests any choice against a rival axiom.
2. **The unit of a cell, and how it keeps its identity over moments.** Options, from Obelisk's runs:
   - a stand, (writer, clause), observed at dated looks (`records/runs/20261028-first-real-check/PROTOCOL.md:418-462`, per the search);
   - a paragraph (`records/runs/20261022-ratification-reader/PROTOCOL.md` §3);
   - an organization or an account.

   His words on this: "it's "cells" and those are the fundamental units" (W-018); "same cell" (W-026). Also his position on one unit, as recorded: "the "conclusion" being the most identifiable and best place to start for mapping semantic meaning geometrically is a hypothesis that itself remains unproven." (`design/PROGRAM-DESIGN.md:51`, per the search).
3. **What counts as one unit of the order's content.** Options:
   - every registered fact counts one;
   - facts weighted by depth;
   - only facts of a declared kind (laws, rulings, records).

   This fixes the field's units (R8).
4. **The clock (D-9).**
   - The draft uses each cell's proper time.
   - The rival is activity-scaled time (v8).
   - The data can compare the two once he allows both.
5. **How stance is signed.** For or against A, as coded separately from departure (§2.5).

## 2. Each quantity

### 2.1 The order's facts: depth and direction

**Depth** (how much else rests on the fact; THE-SPACE §1):
- **Option A, best fit:** Obelisk's "revision impact" rubric (`records/runs/20261022-height-measurement/REPORT.md:71-124`, per the search). Its construct is "the expected extent to which rejecting a claim ... forces revisions to downstream beliefs". That is our y. It was proposed, never run.
- **Option B:** count what rests on the fact in the record itself: the share of later facts that cite or presuppose it. This is THE-SPACE's own definition. It needs a citation graph.
- **Not our axis:** Obelisk's reader codes height as inverse falsifiability. That is a different quantity, usable only as a rival reading.
- **Check, his rule:** "If X includes Y, X cannot sit strictly above Y. Ties and incomparables are allowed. Upside-down is the only fail." (`design/PROGRAM-DESIGN.md:201`, checked).

**Direction** (which part of the exchange loop):
- **Option A:** the share of the fact's content in each of the four parts, as version 8 coded it.
- **Option B:** Obelisk's two items, LG (local to global, −3 to +3) and IO (input to output, −3 to +3), with θ = atan2(IO, LG). That puts global at 0°, output at 90°, local at 180° and input at 270°, the same compass as ours (`PROTOCOL.md` §4, per the search).

**Checks:** a blind second coder (the BLM coding was done with the cycle in mind; PROOF-DYNAMICS §11); the reader's gate (§3).

### 2.2 Cells and their identity

- Identity is by label across moments (W-026).
- **The named confound:** a change in which cells are present looks like motion.
- **Its control:** a stable-identity replay, which tracks the same labelled cells only (`research/arkenos-reviews/empirical-audit.md`, per the search).

### 2.3 A cell's place: σ, θ, setpoint, gap and window

- **Direction θ:** as in §2.1, Option B.
- **Depth D:** as in §2.1, Option A or B, applied to what the cell's statements are about.
- **Departure, then gap.**
  - Obelisk's reader codes DEPARTURE 0 to 4: "can the claim be held together with A as written? This is not whether the author approves of A." (per the search).
  - The geometry needs departure as a distance: lean ρ = D + d, gap = d/√2, σ² = d(d + 2D).
  - **The ordinal codes must be calibrated to distances first.** No interval scale exists yet for any axis (`empirical-audit.md:84-85`, per the search). That is a measurement task of its own.
- **Setpoint, window and overlap.** Once (D, ρ, θ) are known, these are computed and need no extra choices:
  - setpoint s* = ((D + ρ)/2)(1, u_θ);
  - window α = arccos(D/ρ), which is Obelisk's `halfWidth`, proved;
  - two cells' overlap, from `WedgesApart`;
  - the share of the order on the cell's side, (α − sin α cos α)/π, from `interior_share_single`.
- **Recovery check.** Three pairings with fixed landmarks reconstruct a position (`records/runs/20261022-what-occupies/FINDINGS.md:43-82`, per the search). That gives a consistency test on any coded data.
- **Reliability known so far:**
  - The reader's re-read wobble is 0.061 of cone height for height, and 0.358 steps for departure (`records/runs/20261028-direction-check-run/RESULTS.md:469-470`, checked).
  - The search reports this is about six times Obelisk's own bar (W-032). So it is not yet qualified.

### 2.4 Activation a

- **Meaning, his words (W-082):** how strongly cells recognize A as existential, "friction against or contribution towards the salience of the A". The opposite is apathy, not opposition.
- **Evidence:** A-relevant engagement and decisions over time, not mention counts. Obelisk's design lists what each contrast needs (`research/threads/measurement.md:41-48`, checked).
- **Qualification:** the six contrasts there. For example, opposed and supportive cells both high is a test of R7(b), activation separate from stance.
- **A known-false witness:** a two-player game in which no estimator built only from effects can be right (line 117, checked).
- **Given from outside (W-055).** In the law, activation is an input series per cell, not an output.

### 2.5 Stance s

- Coded separately from departure: Obelisk's reader STANCE, −2 to +2, kept apart by its stance-diagnostic probes (per the search).
- Rescaled to [−1, 1] for the law.

### 2.6 Persuadability, persuasiveness, perceived persuadability

Obelisk has none of these (USEFUL-FROM-OBELISK.md §3). New options, each tied to R7:

- **Persuadability π_K**, two options:
  - **Option A:** the rate at which the cell's stance or picture changes after exposure to others' signals, conditional on exposure;
  - **Option B:** information. Does the cell's output vary with its inputs? R7(a) says this bounds its persuasiveness. A cell whose outputs never vary has π = 0 for the law's purposes.
- **Persuasiveness:** the stance change of the cells exposed to K's signals, relative to unexposed matched cells.
- **Perceived persuadability:** receivers' uptake conditional on who the sender is (R7(d)).
- **Check:** R7(a) itself. Measured persuasiveness should never exceed measured persuadability. A violation means the measures are wrong, or R7's premises fail.

### 2.7 Picture and staleness

- **Picture Π_K:** the registered facts a cell's statements presuppose or cite, grouped by direction.
- **Staleness:** the lag between the newest registered fact the cell cites and the newest one available to it.
  - R3 gives a lower bound on the lag: the time a signal takes from the fact's source to the cell.
  - L4 says what a cell can never cite through direct signals: facts whose sources lie outside every window that faces it.
- **A causal test:** Obelisk's randomized design gives one arm truthful feedback late, which makes a picture stale on purpose (`research/threads/mechanisms.md:30`, checked). It was never run.

### 2.8 The order's total, and the field

- **The total:** the cumulative count of registered content, in the units of ruling 3, plus A's imprint (a constant).
- **The field at a cell:** computed from these, counting only deposits whose emission is upstream of the cell (MINIMAL-LAW C4). It is not measured.
- **The test is prediction 1 of the law:** behaviour follows the total promptly and the arrangement late.

### 2.9 Exits

Records of cells ending, for example an organization dissolving or being absorbed into an institution, dated and attributed. These test L2 (stopping is leaving) and prediction 4.

## 3. Controls and checks for any test

Obelisk's apparatus (`design/PROGRAM-DESIGN.md` §5, per the search; also OPEN-ITEMS OW-19):
- **The A-swap:** the same analysis run against a rival axiom must do worse.
- **Known-false controls.**
- **Frozen hashes** of every input before scoring.
- **The four-way verdict.**
- **The reader's gate:** twelve anchors, seven direction anchors, and five stance-diagnostic probes that catch a reader scoring approval instead of departure.

Ours:
- a blind second coder;
- the inclusion rule for depth;
- the recovery check (§2.3);
- R7(a) on the persuasion measures (§2.6);
- the ml-pipeline gates with his words.

## 4. Data

**On this Mac already:**
- the BLM chronology (586 sourced rows, `notes/cone-model/dynamics-test/chronology/`);
- CCC protest counts, Google Trends exports, and the FRED series ICSA, USEPUINDXD and VIXCLS, from the 11-08 runs;
- Obelisk's direction-check corpus: 70 documents and 992 units, per the search.

**Limits:**
- The BLM holdouts are used up (BG-4).
- The four-movement test is not to be rerun (BG-8).

**Needed for any confirmatory test:** cases the model has not seen. Any download needs his go-ahead (BG-2), and street-event data needs an ACLED account, which only he can create (BG-3).

## 5. Decisions for him, in order, when he wants them

1. The axiom of the first test case (§1.1).
2. The cell unit and its identity rule (§1.2).
3. What one unit of the order's content is (§1.3).
4. The clock, or allowing both clocks as rivals (§1.4).
5. Whether to run the law's simulation check next. It needs no data, no fitting and no gates (MINIMAL-LAW §7).

## 6. Added 2026-11-09 (agent-written): estimators for motion and direction

This map had no estimators for direction, phase, irreversibility, Markov order, spread or clusters. They are in `MOTION-INTEGRATION.md` §7 (E1 to E6), with code in `py/motion.py`. The same limits apply: no data, downloads only with his go-ahead (BG-2), and scoring through the ml-pipeline gates.
