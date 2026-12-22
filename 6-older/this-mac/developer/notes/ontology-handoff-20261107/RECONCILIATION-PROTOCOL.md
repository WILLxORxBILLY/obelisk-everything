# Protocol for reconciling the cube/cone model with Billy's prior model repository

Agent-written 2026-11-07 for the session that will do the reconciliation. Billy's order: "a massive and taxing process of reconciling the two models to determine how everything might get merged and progress going forward." Billy pulls the other repository down himself, after the new session is oriented. Until then its name, location and contents are unknown to every agent here; nothing below assumes anything about it.

## Ground rules (from `/Users/wrm/Developer/AGENTS.md`, restated for this job)

1. Order mode. Findings first; what gets folded where is Billy's decision. Never commit, push, send or publish. Never delete anything with content. `billy/blob/` is read-only.
2. Billy's words are verification and are recorded verbatim with the date the moment they are said. Anything an agent writes is labelled agent-written.
3. One question at a time, plain English. Do not define his terms down. Do not flag things "worth his attention" on your own initiative; report findings and stop.
4. Use Opus 5.5 at medium effort for most delegated work and Sonnet 5.5 at medium where adequate (Billy, 2026-11-07). Keep the coordinating session's own work small.
5. The ml-pipeline guard hook on this machine blocks any fitting or training command or file (it scans for words like fit and train) unless `ml_pipeline/PIPELINE.md` in or above the working folder records the gates. Overrides need Billy's words and must contain none of the words not, pending, todo. The permission layer refuses agents the override environment variable and refuses agents editing override lines; Billy edits those himself. Do not route around any of this.

## Phase 0: orient before the clone

Read, in order: `START-HERE.md` here, `HANDOFF-CAPSULE-20261107.md` here, `RULINGS-20261107-this-thread.md` here and `../ontology-cube/RULINGS-cone-20261107.md`, then `../cone-model/FORMAL-MODEL.md` in full, `../cone-model/model/SPEC.md`, `../cone-model/ml_pipeline/RESULTS-20261107.md`, `../ontology-cube/FORMAL-FOUNDATIONS-PASS-2.md`, `../ontology-cube/BLM-DYNAMICS-RESEARCH.md`. Run the tests named in the capsule and confirm they pass. Open the two pages. Only then tell Billy you are oriented and ready for the repository.

## Phase 1: receive the repository

- Billy names the repository and where it goes. Clone with `git clone` into the folder he names (expect a sibling under `/Users/wrm/Developer/`, never inside `billy/`). Do not change anything in it.
- Read its entry points first: any `AGENTS.md`, `CLAUDE.md`, `README`, docs folder, and its git log (`git log --oneline | head -50`, `git shortlog -sn`, dates of first and last commits). Record what it is in Billy's own words wherever its files quote him.
- Build an inventory of it, same shape as the two inventories in this folder: file table, formal claims with status tags, measures, data and formats, code and tests, open problems the repository itself lists.

## Phase 2: crosswalk

Write `CROSSWALK.md`: one row per concept, with a column for each model and a verdict column. Concepts to cover at minimum: the axes and their definitions and scales; what a point is (fact, thing, state, agent); coordinate conventions and ranges; any distinguished shape (cone, horn, region, manifold) and what it represents; the apex or axiom or reference; geometry of the space (Euclidean, hyperbolic, other) and distances; moments and dynamics (time, operators, walks, fields); measures for each axis; data formats and example datasets; the role of probability, amplitude, density; tests and what they prove; the empirical results each side has; vocabulary differences for the same idea; ideas present in only one.

Verdict values: same; same idea, different name; overlapping, needs a decision; conflicting; present only here; present only there.

## Phase 3: conflicts and decisions

Write `CONFLICTS.md`: for each conflicting or overlapping row, state both sides in their own words, what each has behind it (ruling, proof, empirical result, argument, nothing), and the options. Rules for the recommendation, where Billy asks for one: a recorded ruling of Billy's stands until he changes it; a proof outranks an argument; an empirical result with a recorded method outranks an unrecorded one; a tested implementation outranks an untested one; where both sides are rulings of Billy's from different dates, show him both and ask. Record every decision he makes in `DECISIONS.md` with the date and his words.

## Phase 4: merge plan

Write `MERGE-PLAN.md`: the target structure (what is canonical, what is kept as history, what is retired and where it is archived unchanged); coordinate and format migrations with the exact transformation and a test for each; how the test suites combine; which pages become one; what the formal model document absorbs from the other side, section by section, with tags; which open problems close and which stay open; the order of work and what each step needs from Billy. Nothing is moved or merged until Billy approves the plan.

## Deliverables of the reconciliation session

`INVENTORY-<other-repo>.md`, `CROSSWALK.md`, `CONFLICTS.md`, `DECISIONS.md`, `MERGE-PLAN.md`, all in a folder Billy names (suggest `notes/reconciliation-<date>/`). Each agent-written, each dated, each quoting Billy verbatim where it relies on him.
