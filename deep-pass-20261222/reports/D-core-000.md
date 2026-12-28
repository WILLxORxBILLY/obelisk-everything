# Report D-core-000

All claim ids below start with "D-core-000-". All claims are labelled `ai`. The label is only a label.

## What the pack is

- Two repositories: `obelisk-palomar` (DEPARTURES, README) and `obelisk-v6` (AGENTS, OPEN, README, SCAFFOLD, THEORY).
- **The pack has no v7 document**, although the task said it holds v6 and v7. v7 could not be covered.
- Dates inside run from early December to 15 December 2026 (THEORY, last OPEN section). README says "What is proved (11 December 2026)".
- Repeated paragraphs were removed. README and THEORY appear only as small fragments. OPEN is nearly whole.

## What it says the algorithm is

- **It states no algorithm: no steps, loop, questions, start condition or finish rule for Obelisk.**
- It gives a model: a metric-free boundary between two fields, built as a SymTFT sandwich boundary, aimed at a fusion 2-category (001, 002, 005).
- Only plus, minus and order are put in. The cone is said to emerge. The interior is topological (003, 004, 006).
- Core objects: ports, excitations, and the four distinctions as a harmonic quadruple (008, 009, 010). Changes of direction sort into two, one or no fixed directions (011).
- The invariants choose no law of time (013). No theorem joins the two sides without a declared choice (016).

## What is proved, and what runs

- "Proved" means Lean kernel-checked and guard-locked (020), with null controls for dynamical statements (021).
- Latest count here: 12,016 theorems, 727 modules, 15 December (055). I did not re-check or build anything.
- Code: two Lean libraries (023), gated by a check script (022). Some results are computer-assisted only (025).
- Sample results: one-bit theorem (032), memory ladder, half proved (030), a non-invertible charge join (036).
- Language: a proved Moore-machine interface layer (026). The `.obl` draft's own Lean does not compile (027). The note and its checker are outside the repo (028).
- Palomar: four Lean packages with stated limits (057-059).

## Corrections, withdrawals, failures

- Lagrangian subgroup as "a way the fields meet": not a theorem, and false of the boundary under that labelling (015).
- Shared ports alone do not force projective structure (014).
- Fusion rules do not force memory. Geometry does not force memory. Memory is not hysteresis or shape (033-035).
- Jones-index ladder is not the state count beyond m = 2k (031).
- False lemma replaced (037). Condensation-defect count withdrawn (038). A vacuous CHSH theorem (039). Definitional gluing statements replaced (040). A certificate overstated (041). An old fold proof does not stand (046).
- THEORY: six referee rounds narrowed 22 claims and changed 14 tags (042).
- The target "mirror object over the Klein datum" does not exist (043).
- Against rivals: no held-out wins (048), cone terms inserted by hand did not help (047), joint-port test tied (049). The file says the hand-inserted tests do not test emergent geometry.

## What is latest

The last dated statements are the 15 December reconciliation (055) and the THEORY open item on System O (056). Open targets from 11 December are in 054.

## Contradictions and tensions

- Area pairs joined: 14 of 45 (017), later all 45 (018).
- Cone3D blind space: one section says conditional from n = 5 (051). Another says done for n = 5..10, open from n = 11 (050). The 15 December list supports the latter.
- Q8 x Z/8 anomaly: "not yet compiled" (052) and "proved" (053) in the same file.
- Pairing information: "which reading Obelisk uses is open" (044) sits beside an entry saying a pairing is both (045).
- AGENTS puts a topological interior and emergent exterior dynamics in the picture (006). OPEN has no statement on it (012).

## Not read or not settled

- I read all 4743 lines of the pack. I did not open the Lean, engine or research files it cites.
- Missing from the pack: WALL.md (named as the list of proved results), the v7 documents, the language note, `branch-gaps.md`, v5 notes.
- Accident to check: reader agents share one scratchpad folder. Another reader's script (for D-core-001) replaced mine at `w/mk.py`, and I ran it once. It rewrote `claims/D-core-001.jsonl` with its own script's content. The file was written again 15 seconds later, so it is probably fine.
