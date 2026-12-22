# Research readiness: is another research pass worth it, and what would it be

Tracker #215. Agent-written 2026-11-13 by the worker session "repo canon". A scope, not a start: nothing here runs, and no pass begins without Will's word. Every target must be one the records can check mechanically (a Lean theorem, exact arithmetic, or a frozen protocol), each opens with the cheapest test that could kill it, and each passes a prior-art gate before anything is called new. Lean is the ground truth; floats are evidence only. No law of motion or energy is chosen by any target (ledger 240); targets prove what holds under named encodings. Nothing touches the inside of the cone, L3, the 45° meaning or A, which he holds. The empirical roadmap (Head branch, `records/runs/20261113-empirical-roadmap/ROADMAP.md`) is a separate track, held on his "Not yet" (ledger 475), and is not repeated here. The sibling session's research plan for the 783014d6 track (tracker #216, `TRACK-RESEARCH-PLAN.md`) covers the #203 line in detail; the targets below are the ones that bear on the repository-wide state.

## Verdict

**Yes, a narrow pass is worth it, after decisions 1 and 2 are answered.** Three reasons. First, one of his rulings has no checkable content on the theory's own count: his step-by-step requirement (W-096) was shown in one flat slice, and round the axis the shape alone creates what the requirement forbids the stepping to create (IMPLICATIONS 4.3, 4.4); a short exact computation can show whether the requirement is satisfiable round the axis or not, and that either way is a result about his ruling. Second, decision 2, if answered as picked, turns a whole family of moving-cell results into history; restating the ones worth keeping on fixed places is mechanical Lean work with a clear checker (`FixedCells`). Third, the trunk's approved results leave three mathematical gaps the approved text itself names (where in the range the threshold sits, stability, the limit as the bands are refined); these are pure mathematics on encodings already in the root.

**Not worth it now:** anything that needs a meaning he holds (L3, the inside, the 45°, A); a new law or a new encoding offered to him as a choice; the empirical stage 1 (it needs his system, mapping and data); more prior-art reading without first using what the repository already holds (PRIOR-ART.md §2.1).

## Targets, in order

### R1. Is his step-by-step requirement satisfiable round the axis? (bears on W-096; no decision needed)

- **Question.** On the theory's count (W-098, round the centre line) and the adding surface's measure (W-097), with the one encoding of a medium the same in every direction already in the root (`Trunk.Arrow`'s ring medium), is there a way of stepping (one direction at a time, or any other) that adds no hidden information beyond what continuous time produces from the same start?
- **Kill test first (exact rational arithmetic, two bands).** From the start of `arrow_fails_on_trunk`, compare the continuous run with one-direction-at-a-time steps of size τ for several τ: if every stepping adds hidden information beyond the continuous run at order τ (or creates some where the continuous run has none), "the stepping must add none of its own" is unsatisfiable for that medium, and that is the result. If some stepping adds none, find which.
- **Checker.** Lean on two bands (the root already has the ring medium's closed form, `ringRun`); exact arithmetic for three to eight bands, labelled as such.
- **Prior-art gate.** Splitting schemes for products of channels (Lie–Trotter, Strang), named in no record; check `theory/REFERENCES.md` first, then name what a download would need.
- **What it would settle.** Whether W-096, as read since his pasted acceptance of 2026-11-13, has content on the theory's count. It would not choose a law.

### R2. The motion results on fixed places (after decision 2)

- **Question.** For each moving-cell result the records still cite (the slide, gated, aim and level laws; `ConeDynamics`'s 17 theorems on moving cells; `MoveKinds`), is there a statement about expression at fixed places that carries the same content, or does the result go to history whole?
- **Kill test first.** `FixedCells` already proves the moving laws are trivial on fixed places; for each law, the first question is whether its fixed-place counterpart is just the drift-and-spread records (C-046, C-048, C-050, C-053) already proved, in which case nothing new is needed.
- **Checker.** Lean; one module, out of root, with a dependency audit like `RuledOutBasesAudit`.
- **Prior-art gate.** Lagrangian and Eulerian descriptions (a standard pair; no record cites it; PRIOR-ART.md §1).
- **What it would settle.** Which of the moving-cell results survive decision 2, so the core build can drop the rest (INCONSISTENCIES E1).

### R3. The trunk's open mathematics

- **Questions.** For two bands or more: where the least gain with a lit resting state lies inside 1 + 2√(2λ/(κn)) to 1 + 2√(2λ/κ); its limit as n grows; stability of the lit resting state; whether the lit state gathers at the band nearest A (floats only now).
- **Kill test first.** Exact computation of the least gain for n = 2, 3, 4 at fixed κ, λ: if it sits at the upper end, the range collapses and the statement simplifies; if it tends to 1 as n grows, the threshold disappears on fine lattices.
- **Checker.** Lean (the trunk is in the root); interval arithmetic for the numerical cases.
- **Prior-art gate.** Monotone maps, fixed-point index and bifurcation from a trivial branch: Dold, Amann, Dancer and Hess are in the #195 notes (read by helpers, not reviewed); Krasnosel'skii and Krause–Ranft not opened. The gate is passed only after a review of the #195 extracts the target leans on.
- **What it would settle.** Three of the "not proved" clauses of the approved result 1 and 2 (CP-H 283, 284).

### R4. The 45° and the shared unit (no meaning proposed)

- **Question.** Does anything in the approved geometry, other than S49's numbers, force height and sideways distance into one unit? (IMPLICATIONS 1.1: every proved 45° fact restates S49 in one unit.)
- **Kill test first.** List every approved sentence and Lean definition that compares a height with a sideways distance (departure, the cast's equal arms, the mirror); if all of them use the unit only through d = r − (1 − h), the answer is "only S49", and the target closes with a one-paragraph note.
- **Checker.** Reading plus the existing Lean (`CastGeometry.arms_equal_iff_slope_one`, `FoldCondition.four_conditions`).
- **What it would settle.** Nothing about the meaning (held); it would make plain that the question is about the unit, which is what a meaning would have to explain.

### R5. A researched answer to his activation question (tracker #141)

- **Question.** His typed "is activation indeed = L2 = the measurement of state of expressionspace?" (2026-11-10) and ""given from outside" for activation? outside what? and what is being given?" (ledger 198), against W-055, W-077, W-082, W-083.
- **Form.** An answer from the record, reviewed, given to him; a question back only if the record shows a concrete fork (the tracker's own rule).
- **Checker.** The record (quotes by script against the ledger and approvals).

## Gates that apply to every target

1. **Inputs pinned.** Each brief names the commit (after the Head's push, `main`), the tracker issue and the run folder.
2. **Kill test before build.** The first commit of each target is the kill test's result, kept even if it ends the target.
3. **Prior art before "new".** A pass through `theory/REFERENCES.md` and `theory/CONNECTED-RESEARCH.md` first (the #203 pass missed both); then the download list in PRIOR-ART.md §3, on his word; "new" only with full-text evidence, otherwise "new to the records".
4. **Lean is the ground truth.** Statements are theorems or are labelled floats; axiom reports must name only `propext`, `Classical.choice`, `Quot.sound`; `reproduce.sh` should fail, not only print, on anything else (INCONSISTENCIES E6).
5. **Review.** starscream reviews each target's result; the owner is never the reviewer.
6. **Nothing adopted.** Results go to candidate records; any line of the approved text is his, one question at a time, with the pick first.

## Who and how big

R1: alpha-trion, small (two bands exact, then Lean on two bands). R2: alpha-trion with ratchet for the audit, medium, after decision 2. R3: alpha-trion, medium to large. R4: one reading pass, small. R5: skyfire with the head, small. starscream reviews each. The Head integrates; this session starts none of them.

### R6. Activation as an amplitude, and the State Law under it (added after NOVEMBER-READ.md)

- **Question.** His typed November words place a wave or probability field on expressionspace ("i thought the expressionspace was probability clouds?"; "wave functions like electrons"; "ground to quantum field theory"), and his "yes. this helps" answered the overall shape of Gemini's picture, in which Gemini reads activation as the amplitude |ψ|² and orientation toward the order as the phase (the identification is Gemini's). State, in field terms, what "the component that bears on A" is, and check that the State Law's four conditions, S44's pairing rule and W-055's "given from outside" all hold when L2 is that component's amplitude, estimated from events.
- **Kill test first.** The reading needs "the component that bears on A" to be defined from the approved geometry alone (A as apex, the cone, the cast), not chosen to make the test pass. Test: on the smallest lattice (two cells outside the cone), write down every candidate definition that uses only the approved geometry, and check for each whether every field law the surface conjecture admits with non-zero casts (each place casting along its two arms, W-100; arrivals added, W-097; what the cone does not reflect absorbed, W-095) keeps that component zero once it is zero. Expected result, written before the test: the casts couple every place to the surface, so a component defined by position alone will be driven away from zero, and only a definition through orientation toward A (not position) can stay zero; if no geometric definition survives, L1 = 0 cannot persist under the conjecture and the reading fails.
- **Checker.** Exact arithmetic on the two-cell lattice first, then Lean on a finite-dimensional complex vector space; no law is chosen; each statement is quantified over the laws the conjecture admits.
- **Prior-art gate.** Superselection sectors and invariant subspaces (standard); the Born rule and event sampling from |ψ|² (standard); none cited by any record yet.
- **What it would settle.** Whether the October State Law and his November picture are compatible as they stand, or which line of the approved text would have to change.
