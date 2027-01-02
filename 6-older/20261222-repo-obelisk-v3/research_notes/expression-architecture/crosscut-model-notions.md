# Cross-cut: what the model's own notions imply for the repository design

2026-11-25. Read-only analysis of canon (`geometry.md`, `fields_and_state.md`, `measurement.md`, all
in full), `rulings.jsonl` verbatim quotes, theory lens titles, against `BRIEF.md` and
`reports/expression-architecture.md`. Classes: **EXACT** (structure carries over as mathematics
would), **SUGGESTIVE** (analogy only), **BREAKS** (fails or misleads).

## Q5 (most important). Does a tag reading need more than two values?

Yes. The canon says a reading is not one number, and that a missing reading is never a zero.

- `measurement 5.1` [R-019]: "no numerical value may be fabricated for an unevaluable observation."
- `measurement 5.2` lists five categories: **Absent** ("the required reference A has not been
  supplied"); **Inoperative** ("A is supplied, but L1 = 0 ... There is no state to read ...
  Distinct from numerical 0"); **Underspecified / Missing-input** ("a domain condition or required
  input is missing (e.g. ... missing M_φ ...)"); **Unsigned** ("a signed candidate cannot be
  assigned a sign because a required input is unavailable. Distinct from numerical 0"); **Valid
  numerical zero**.
- `measurement 3.1`: `L1 ∈ {0,1}`, but "When L1 = 0 the system has no state, so L2 and L3 have no
  value." `3.4`: L3 "has no value when L2 = 0". Even the canon's one binary quantity gates whether
  the others have a value at all.
- `measurement 3.5`: the pair stays primary "because a single number cannot tell rest ... from
  full-power stasis". Collapsing is the named failure.

Mapping of tag states (my classification of each row):

| Tag state for an expression | Canon category | Class |
|---|---|---|
| Tag earned (check ran, criterion met) | valid reading, value 1 | EXACT |
| Check ran and failed | Valid numerical zero | EXACT |
| Folder with content, check not yet run / could not run (toolchain missing, input file missing, label has no standard yet) | Underspecified / Missing-input (missing input or missing `M_φ`) | EXACT |
| Tag stale (earned-against hash no longer matches, not re-checked) | Unsigned (a prior sign exists; current sign cannot be assigned because the re-check input is unavailable) | EXACT in structure; "sign" here is pass/fail |
| No folder: germ index line only, nothing a check could read | Inoperative ("no state to read") | SUGGESTIVE-to-EXACT: L1 is about A fixing state, here it is the expression lacking a readable state |
| Tag schema / purpose not declared for the space (no standards at all) | Absent | SUGGESTIVE: Absent is space-wide, rarely per tag |

Consequence: T1 ("Every tag is yes/no") is **contradicted as worded**. The *value* can stay yes/no;
the *reading* must also carry its validity category, and a check that could not run must never be
recorded as "no". T1's own evidence (LLM checkers detect absent items badly, F1 < 0.40) is a case
of exactly this: a "no" from a checker is often a non-reading.

Also `measurement 1.1` [R-013][R-019]: four objects "never collapsed": structural organization (the
expression), observation `M_φ` (the check, with version), temporal comparison (tag change between
commits), statistical reliability (checker agreement). T3 already records `M_φ` and awarder:
**supported, EXACT**.

## Q1. Fixed reference A

- `geometry 1.1` [R-001]: "Changing A defines a different space. Nothing inside the space selects,
  evaluates, or alters A." R-001 verbatim: "the model does not select A and A is not computed from
  expressions."
- Candidate: **the owner's purpose** ("good work dispositioned sooner; the next agent knows it
  exists"). Fits: external, fixed, not computed from expressions. **SUGGESTIVE leaning EXACT.**
- The one rule and tag standards are written and edited inside the repo; they are the declared
  observation methods and the declared coordinate set, not A. Classing them as A **BREAKS**: they
  must be revisable by cases, A is not.
- The human half of the dyad as A: **BREAKS.** The human is inside every expression (writes the
  prompt); canon's A has no inside role. `fields_and_state 4.6`: the agent's "target pattern is
  conceptually distinct from A".
- Will's rulings, read through 1.1: a change of purpose is not a move inside the space, it is a new
  space. Readings taken under different A are not comparable readings of one space.
  -> Every tag record should stamp which A-epoch (purpose and standard version) it was read under.
- R-001 "not computed from expressions" vs Fork 6 (principles admitted by reliance): for any
  principle that *defines the space* (the one rule, the purpose), admission by adoption would
  compute A from expressions. **Contradicts** Fork 6's pick for that class; neutral for ordinary
  shared code.
- S1 (owner's verbatim words never edited): **supported**; the record of A is not altered from inside.

## Q2. Cells, admissibility, d, Φ, Γ

- `fields_and_state 2.4` [R-004][R-009]: "cells do not move and do not hold 'content'". R-009:
  "Content is newtonian physics thinking. the space exists or does not. the space may have
  expression."
  - Permanent ID not the path; area computed from tags: **SUGGESTIVE** fit ("what is expressed at
    a cell may change").
  - Folders literally hold files: **BREAKS** if taken literally. Reconcile only by reading the cell
    as the declared coordinate and the file as what is expressed there.
  - **Empty cells: BREAKS for directories.** In canon a cell exists whether or not anything is
    expressed at it; a git directory without content does not exist, and the design says
    subfolders "exist only when they have content". So the cell structure cannot *be* the
    directories. It has to be a declared list (labels × areas, the fixed subfolder set) of which
    directories are the expressed part.
- `geometry 3.2` [R-005]: "No outer cylinder is postulated; admissibility alone determines which
  exterior sites are cells." Fixed admissible subfolder names, no cap on count: **SUGGESTIVE**.
  The *two-setpoint* content (two orthogonal projections onto the boundary) has no repo analogue I
  can defend; do not map it to "two checks".
- Departure `d` (`geometry 3.6`), swap `Φ` (`5.1`), `vol(E)/vol(C) = 2`: **SUGGESTIVE at most.**
  Claim↔evidence as an involution fixed on the boundary is a picture, not structure.
- Interior/exterior: R-018 "exterior space is just unfalsifiable ... the interior is falsifiable";
  R-023 "interior ... ontology and the exterior epistomology". Repo analogue: expressions
  (contending, epistemic) = exterior; `works/` (what runs, falsifiable now) = interior; the tag
  standards/checks = the shared boundary Γ. **SUGGESTIVE**, but useful.
  - `fields_and_state 2.7(4)`: "No cell with d > 0 is a limit of I" and `2.8`: adjacency "does not
    stipulate ... a specific dynamical coupling law across Γ". The existence of standards does not
    say how anything enters `works/`; W2's evaluator is a separate thing to declare. SUGGESTIVE support for W2.

## Q3. Measure-first and possibility-space

- `fields_and_state 1.1` [R-011]: μ over `X_A`, "a declared measurable space of possible
  configurations and relationships for the reference space indexed by A."
  - Possibility-space must be **declared** and is **relative to A**. "Everything not ruled out" is
    not it. **EXACT.**
  - Probability zero ≠ impossible: null sets of a measure on a declared space. **EXACT.** And
    `measurement 5.2` "Valid numerical zero" ≠ Absent/Inoperative is the reading-side twin.
- `fields_and_state 1.2` [R-011][R-036]: μ is joint; "projections generally discard higher-order
  joint structure." Per-tag lists and per-area listings are marginals; standing depends on
  relations (conflicts, dependencies). **EXACT support for N1** (standing computed from cases) and
  for Fork 3's rejection of dependents/rival/lineage as labels: relations are joint structure, not
  one-point readings.
- `1.3` [R-016] one-distinction bootstrap ↔ germ/idea as the first tag: **SUGGESTIVE** support for G4.

## Q4. State = configuration + trace

- `fields_and_state 4.4` [R-019][R-021]: complete state "is whatever subsequent transitions depend
  on ... two states may share Cfg(X) while differing in trace. Given X, earlier history contributes
  nothing further".
- `4.5`: G "takes Cfg(X) directly and does not take historical trace as a separate direct argument."
- `4.7`: in the declared two-footprint bridge, "no stochastic transition on that midpoint reading
  alone can produce the return reading ... The complete state retains the relative phase."
- What follows (EXACT, from 4.4/4.5 definitions; 4.7 is one construction and is only an
  existence witness, SUGGESTIVE as a general claim about tags):
  - Status as an *instantaneous reading* may be computed from the current configuration (tags +
    cases), like G. "Status deduced from tags" is legitimate **as a reading**.
  - What should happen next (re-check, disposition, challenge) depends on the complete state,
    which includes trace. Tags are a reading, not the state; two expressions with the same tags
    can differ in trace and so in what happens next.
  - Session transcripts = trace ("whatever earlier moments leave behind that may affect subsequent
    transitions", 4.3). G2 (sub-agent sessions are the parent's trace) and G3 (germs kept): **supported**.
  - **Fork 1 settled in part**: "accept no history" is excluded (trace is part of state). Local
    content plus committed hash chain vs versioned log: canon is neutral on where trace is stored.

## Q6. Agent

- `fields_and_state 4.6`: "An agent is whatever drives expression toward a target pattern and
  restores it when disturbed. An agent is not a cell or a set of cells, and its target pattern is
  conceptually distinct from A."
  - "Not a cell": the agent is not a location; no per-agent folders. **EXACT.**
  - "Target distinct from A": an expression's goal (collect tags) is not the repo's purpose; an
    agent may not redefine the purpose. **EXACT.**
  - "Whatever ... restores": canon's agent is functional. A sub-agent, a CI re-check that re-earns
    a mechanical tag, a script can each qualify. "Agent = human-LLM dyad, one per expression"
    **BREAKS** as a reading of canon's word: Will's repo term is narrower. G2's conclusion rests on
    Will's dyad definition, not on canon 4.6. Use a distinct word or note the narrowing.
  - T2 (awarder ≠ author): `measurement 1.1` keeps observation distinct from the organization it
    observes. **SUGGESTIVE support.**

## Q7. Unactivated cells do not write

- `fields_and_state 2.5` [R-026][R-030]: "unactivated exterior cells do not perform work on or
  write to the interior field." R-026: "why would cells that are not activated do work on the
  interior?"
  - Untagged germs do not feed default agent context or `works/`; empty slots generate no
    placeholder files. **SUGGESTIVE-strong support for G3.**
  - R-037 (activation is state-derived, replacing an external gate) sits in tension with G4's
    human-declared "idea". SUGGESTIVE tension only; Will's word governs.

## Q8. Asymmetry carries signal

- `fields_and_state 1.4` [R-012]: "Symmetry is the substrate; asymmetries relative to the fixed
  geometric reference carry signal."
  - Uniform structure (templates, the fixed label set) is substrate; signal is deviation from the
    standard: missing tags, F2's deviations table, conflicts. Indexes should report deviations,
    not restate the uniform. **SUGGESTIVE** support for S2 (no overview).

## (a) Draft items vs canon

- SUPPORT: T3 (`measurement 1.1`, `4.1` declared `M_φ`); N1 and Fork 3's relation exclusion
  (`fields_and_state 1.2`); G2, G3 (`4.3`, `4.4`, `2.5`); S1 (`geometry 1.1`); "rankings are never
  tags" (`measurement 3.5`).
- CONTRADICT: T1 as worded (`measurement 5.1`, `5.2`); Fork 6's pick for space-defining principles
  (R-001 "A is not computed from expressions").
- SETTLE: Fork 1, in part (history required, `fields_and_state 4.4`); Fork 6, for the A-level
  class only. Forks 2, 3 (beyond the relation point), 4, 5, 7: canon gives no ground.

## (b) New EXACT consequences not in the draft

1. Tag reading = value + validity category (five canon categories); no value fabricated for a
   check that did not run; stale = Unsigned (`measurement 5.1-5.2`).
2. The cell structure is a declared list (the possibility space `X_A` must be declared, relative
   to A); directories are only its expressed part, so empty cells exist in the declaration, not as
   folders (`fields_and_state 1.1`, `2.4`).
3. The one rule is a temporal comparison: `ΔQ` is defined only "for any numerical instantaneous
   quantity" (`measurement 4.2`) and two-endpoint comparisons need operativity over the closed span
   (`3.2`). A "tag change" counts only between two valid readings under the same A-epoch;
   non-reading → value is a first reading, and readings across a change of A are different spaces
   (`geometry 1.1`). Whether a first reading satisfies the one rule is Will's call.

## (c) Analogies not to lean on

- "Expressions traverse folders like wave functions": `fields_and_state 1.1` "The geometry is not
  defined as a container of moving particles"; R-009 "Content is newtonian". In canon the
  configuration changes; nothing travels. BREAKS.
- Folders = cells (empty folders cannot exist; folders hold files). BREAKS.
- Human half of the dyad = A. BREAKS.
- Φ as claim↔evidence, `d` as distance-to-done, two setpoints as two checks, `vol(E)=2vol(C)`. SUGGESTIVE only.
- 4.7 as a proof that tags are insufficient: it is one declared construction; lean on 4.4's
  definition instead.
- R-014 ("no 'rules' per se ... tooling and context") sits awkwardly with "the ONE rule"; noted,
  not leaned on.
