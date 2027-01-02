# What each result rests on: the primitives, the invariant, and what was supplied

Agent-written, 2026-12-24, after Billy asked how any of this is rooted in .obl logic and the
theory. This is an audit, section by section, of `NEW-RESULTS.md`.

## The ground used

- **Primitives** (`20261222-repo-obelisk-obl-foundations/sources/spec/`):
  - F1 items; F2 otherness: self-silence, symmetry, witnessed positivity (read as witnessed, Billy, 24 Dec);
  - F3 query `q_a(x) = D(a,x)`; F4/F7 `other` (disagreement, fusion); F8 comparison B on profiles;
  - F9 `change`; F13 profile = meaning, derivation = trace;
  - F15 recovery (`covers`); F16 force; F18 turn; F19 crossing; F20 to F22 trace, trace as query, state.
- **The invariant.**
  - *The central invariant* (Foundations, section 17): the crossing `T_a T_x = T_{T_a x} T_a` (F19).
  - *The boundary of reducibility*: "The user's proposal is that the boundary of reducibility is
    the invariant" (`20261222-drive-obelisk/obelisk-v6-wt/Otherness-Invariant/README.md`). The precise form there is K_g, the
    differences that no response sees; the coset record by K_g is the unique optimal record.
  - *The 18 invariants* (Foundations, "The 18 invariants"). Numbers 12 to 14 matter below:
    - 12, causal integrity: "Preserve dependencies, actual occurrence and meaningful order";
    - 13, identity continuity: "Equal behavior alone cannot merge distinct participants";
    - 14, historical integrity: "A correction creates a new accountable occurrence".
- **The language.** Native `.obl`: `model { port [..] compare = [[..]] }`, `other`, `change`,
  `turn`, `compare`, `case`, `read`, `force`, `covers`.
  - The obelisk-lang engine cannot be built here: its `obelisk-core` source is not in the collection.
  - `rooted/obl_native.py` reads the profile dialect. On all 17 native programs in the collection
    that carry the engine's own JSON output, it agrees with the engine on 111 of 111 `force` and
    `covers` judgments (`rooted/validate_reader.py`, `.out`). It does not read `build`, `derive`,
    `compose` or the graph-form banks.
  - Earlier `.obl` files in this folder (`B16-decoder.obl`, `B16-parity.obl`) are table form,
    read by `obl_mini.py`. Their tables were computed in Python, so they are not native.

## The turn itself is derived (`NEW-RESULTS.md` 14a, `turn_derived.py`)

F18 follows from three things:
- F2 read as witnessed ("one observed change");
- F8 with F6: no new witness outside span(q, x), positive comparisons kept, neither kept;
- the Blueprint's invariant-set rule ("global equivariance").

Checked in dimensions 2 and 4 (N = 4 and 16 profiles), matching the source's counts. The
grammar forms below are checked up to N = 64 by enumeration, and the chain is proved for
every carrier in Lean given the two-leaf update form (14u): the grammar step and no priority (14i, `lean/PairLaw.lean`),
the update form (14h, `lean/UpdateForm.lean`), alongside the earlier `Boundary.rigidity`,
which was rerun. In the bare frame the third item
is not a premise. D3's closed grammar can write only two laws for actor q on target x: 0 and
the comparison. That makes the turn the same law as "perform every positive comparison", with
no priority (14e, `turn_from_grammar.py`; Billy adopted no priority in the bare frame on
24 December). The form "x plus a multiple of q" also comes from the grammar (14f,
`update_from_grammar.py`, N = 4, 16, 64). So everything below that uses `turn` rests on:
- F2 (as witnessed);
- F3, D3 and F8;
- erase nothing (F15, invariant 5), from which kept comparisons follow (14g);
- F6.

## Rooted natively: written in .obl from ports, compare, other and turn

All of them hold under `rooted/obl_native.py` (`rooted/native.out`).

| Result | Program | Rests on |
|---|---|---|
| B14 premise: three turns on a chain give a reading whose next value is free at each value, and is fixed by one earlier reading | `rooted/Quarter.obl` (4/4) | F2, F8, F18, F20, F15, F16 |
| A positive pair and a silent actor need two earlier readings | `rooted/Sixth.obl` (4/4) | same |
| Section 10, claim 2: the reading by x's old value is the turn's own coefficient, and reads 0 before the turn | `rooted/StepSeen.obl` (15/15) | F2 self-silence, F8, F18 |
| Section 10, claim 3: a profile silent to all is indiscernible from neither, and no turn moves it; a profile with a positive partner is moved, and the move is seen | `rooted/Silent.obl` (8/8) | F2, F8, F18; boundary of reducibility (K_g of the comparison response is the radical) |
| Section 11: the trace `turn(a,b)` has the profile of c, and no comparison tells the two apart, before or after a later turn | `rooted/Trace.obl` (6/6) | F2, F8, F13, F18 |
| The central invariant: `T_a T_x = T_{T_a x} T_a` on every probe for a positive pair; the other order fails | `rooted/Crossing.obl` (14/14) | F18, F19 |
| 8d: of the non-constant readings of period at most 4, only 0011 leaves the next reading free at each value and is covered by one added reading | `rooted/Reading_*.obl` (6 programs, 18/18) | F15, F16 |
| The order of every word of one to three turns (21 types): only the four with independent, connected actors have order 4; all others have order 1, 2, 3 or 6 | `rooted/Orders.obl` (149/149); in Lean `lean/Orders.lean` (14n) and, in every carrier, `lean/Necessity.lean` (14r; the full if-and-only-if in every nondegenerate carrier, 14t) | F8, F18, F20 |
| Each of those four types makes 0011 and meets the 8d judgments | `rooted/Witness_*.obl` (4 programs, 16/16) | F8, F15, F16, F18 |

What these show beyond the earlier Python checks:
- **Reading I was already in the register.** Invariant 13 says equal behaviour cannot merge
  distinct participants. Invariant 14 says a correction creates a new occurrence. F13 says
  derivation is kept apart from meaning. The language already lets two values with one profile
  be two cases (`Profiles.obl`, `case turned = [first, second]`, both with profile 11).
  `Trace.obl` is the same pattern. So "a performed trace is a new item" is invariants 13 and 14
  applied to F21's trace. It is still a reading Billy adopted, not a derivation from the
  comparisons alone, but its place in the register is these two invariants. I should have rooted it there in section 11.
- **The crossing makes the trace available, and no more.** The right side of the central
  invariant uses `turn(a,x)`, the trace of performing a against x, as an actor. Per the Drive
  synthesis of 23 December, the crossing "produces a future distinction, but does not select a
  new act", and "A derived profile is not self-admitting". So continuation (section 11) rests
  on one more premise: what is performed respects the comparison symmetries. In the register,
  that is the first of three options: "retain the invariant set, use an authorized priority or
  record an unresolved conflict" (Blueprint). See `NEW-RESULTS.md` 11b.
- **The B14 chain is native end to end.** F16 fibre by fibre plus one added reading leaves only
  0011 (`Reading_*`). 0011 has period 4. An orbit's period divides the word's order, and only
  independent, connected three-turn words have order 4 (`Orders`). Each of them makes 0011
  (`Witness_*`). So the least turns (three), connectedness and the quarter turn follow. Three
  steps are argued in prose, not in .obl:
  - a reading fixed by its last two values has at most four states, so its period is at most 4;
  - an orbit's period divides the order of the word;
  - the 21 representatives stand for every word of at most three turns, in every dimension. This
    rests on Witt's theorem and on the span argument of section 8; the representatives are in
    GF(2)^6.
- **"A step adds a distinction" is the boundary of reducibility.**
  - A difference in K_g changes no response, and the optimal record (the coset record) erases it.
  - A step whose displacement lies in K_g is erased with it. That is section 10, claim 1, read
    through `Otherness-Invariant`.
  - For the comparison response, K is the radical (`Silent.obl`).

## Rooted through the primitives, but checked in Python, not .obl

| Section | Rests on | Supplied, not derived |
|---|---|---|
| 8b, 8c (balance and persistence at three turns; four-turn table) | F15, F16, F18, F20 | step 5 read as "least turns" and "least window"; the 18 December algorithm is in a NOT-AUTHORITATIVE folder. 8d now has native programs (above), with the same reading of step 5. |
| 9b unique least move | F15, F18 | a cost model (F12's C) counting turns |
| 10 claim 1 | F21, F22 | none beyond F22's equivalence |
| 11 stopped-world test | F2 (as witnessed), F13, F18, F21, invariants 13 and 14 | the comparison symmetries as a premise on what is performed (from WHY-A-STEP.md): the first of the Blueprint's three options when symmetry defeats choice; the trace does not admit itself (11b) |
| Fork replays (9, FORK-LEDGER) | the Fork session's own definitions | the session's incidence and ring constructions are its own, replayed, not derived from F1 to F22 |

## Not rooted in the primitives: mathematics built on top, with supplied structure

| Section | What is supplied |
|---|---|
| 1, 2 (B16 decoder, parity law, collisions, digit law) | a moment record of stopping counts, a prime, bounds on lengths; the proofs are number theory on integer lists. Only "the record covers the list" is F15. |
| 3, 4, 5 (B05 attainment, best count, the process) | a uniform random choice of actor: a measure. The F18 process is defined from turns, but the probabilities are not in the primitives. The register's own rule ("retain the invariant set") gives the native form, section 13: J >= m - t forced, and nothing forced from t = m. |
| 7a to 7d (entropy) | amplitudes, real angles and a trace on a Hilbert space: the quantum reading that F8 itself marks "background knowledge, not yet source-checked". Native counterpart: force answers on a tuple "exactly characterize its joint attained support, provided singleton predicates are available" (`CROSSINGS-CONTINUITY-AND-ADMISSION.md`, section 2). Entropy needs weights on that support: "A fixed mark on a fixed deterministic orbit has entropy zero" (`RECURSIVE-MEMORY-AND-OBSERVATION.md`, section 3). So the native content of 7's table is the F16 column (free or forced), not the bits. |
| 7e to 7g (cylinder) | `MatchedCylinder` and the tick W = I + L/4 from `20261222-repo-obelisk-v6/engine` (`engine/arena/hosts.py`, MatchedCylinder); an operator construction, not a primitive. Different from the cone's cylinder that Billy ruled out on 11 November ("No cylinder. No need for it", TC-037), as far as I can tell; same word only. |

## What this changes

- Sections 10 and 11 now have native programs, and their premises are named in the register:
  - F22, self-silence and the identity of indiscernibles (F2, F8) for "a step adds a
    distinction" (section 10; claims 2 and 3 in Lean on the register kernel, 14q);
  - F2 read as witnessed, invariants 13 and 14 (reading I), F13, and no priority in the bare
    frame (11b) for continuation, proved in Lean for every carrier (14j) given P1 and P2
    (14m); P1 adopted by Billy on 2026-12-26 (14o), so no last step holds in the bare frame;
  - F2 read as witnessed, the closed grammar, erase nothing and F6 for the turn (14e to 14g).
- Sections 1 to 7 are mathematics on top of the frame. They use the F18 process and F15, but
  each one supplies structure: a measure, a moment record, or amplitudes. They are not
  consequences of the primitives, and the write-up should not be read as if they were.
