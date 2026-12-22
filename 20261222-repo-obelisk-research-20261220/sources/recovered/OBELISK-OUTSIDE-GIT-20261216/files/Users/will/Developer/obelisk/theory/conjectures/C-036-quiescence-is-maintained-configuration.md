# C-036 Quiescence is maintained configuration (loops all the way down)

```text
id: C-036
status: open
aliases: [loops-all-the-way-down, quiet-is-not-flush]
claim-map: []
lean: []
assumptions: [S47/S54 state and configuration; S48 agents and nesting; S50 state space determined from configuration; TC-018 trace in the transition law only]
```

Filed by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-19.

Vocabulary note, 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md)): the theory's unit is now the cell; "expression" and "content" below are the record's own wording and read "cell". The S47 assumption in the header is superseded as to units; the conjecture's content (a quiet system stays non-ideal because its cells persist) is unchanged and stays open.

## Will's ruling and words

Question put (Hermes, this session): why is a quiet system not flush with the cone? Option A, persistent configuration (no theory change); Option B, a Gaussian resting structure beyond configuration (would need a TC against S50 and TC-018).

Will, 1561941287773536267: "Option A is the right answer. people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down."

Ruling recorded (application and presentation scope): a quiet system stays non-ideal because its expressions persist. The Gaussian resting structure beyond configuration is not adopted. No carrier text changes; the current carriers already say the state space is determined from the configuration (S50) and that the gap need not reach zero (S50, H1).

Correction, 2026-10-19 (Hermes): the first wording of part 2 and the prediction read "a quiet window is a closed loop in configuration: endpoints coincide, so L3 = 0" and "read L3 indistinguishable from zero". That was Hermes's extrapolation, not Will's claim. Will's clarification: "that should have been taken to mean that the change in L3 from one moment to another was near zero, not that the gapspace somehow defaults to zero that was never a premise ever" (Will, Hermes CLI session 20261019_093033_7f655f, 2026-10-19 22:57; no Discord id). Part 2 and the prediction now carry that meaning.

## Statement

1. (Definition, from the carriers.) With no new disturbance, the configuration is whatever expressions persist, and the envelope is drawn from them; nothing in the carriers makes it relax to the cone. (Corrected 2026-10-20: the first wording added "with no expressions at all, L1 = 0 and the window reads Inoperative" as a State Law consequence. The State Law has no inference from an empty configuration to L1 = 0; L1 concerns whether A is operative (CP 17, 142-144). Treating an empty configuration as Inoperative is an application choice of the viewer, not a carrier consequence. Flagged in the reconciliation map of 2026-10-20.)
2. (Conjecture.) Persistence is maintenance. An expression that holds its place across a window is reproduced at each moment by some agent's loop (routine, programme, habit). In a steady regime, the change in L3 between successive comparable windows is near zero. This does not require exact recurrence, coincident endpoints or L3 = 0, and the gap does not default to zero. Zero net change, where it occurs, is a valid reading and does not establish that no dynamics occurred (State Law).
3. (Conjecture, "loops all the way down".) Agents may contain smaller agents (S48). A persistent expression at one scale is the configuration-level image of loops at a finer scale. When the loop stops, the expression ceases (leaves the configuration); it does not move to zero departure.
4. (Consequence under §5.) Movement toward the surface requires work directed at the contents. Absence of activity is not attainment of fit.

predicts: in a fully observed system, in a steady regime with L2 > 0, L3 changes little between successive comparable windows, and the gap does not decay toward zero across them; departures fall only in windows with work directed at those contents, and contents whose maintaining loop stops leave the configuration rather than approach the surface.

## Why it matters for tests and the viewer

Any viewer scenario whose dynamics relax unforced toward the cone contradicts this record, and any drawing rule that fills unrepresented regions with the cone surface reads absence as fit. Both are application defects, not theory. The presentation demonstrator (fully observed configuration, persistent nonzero departures) is the conforming form.

## Proof status and limits

Part 1 follows from the carriers. Parts 2–4 are conjectures; no Lean. The loop mechanism, its scale structure and any maintenance cost belong to the governing dynamics, which stay open (§12); per TC-018 a loop acts through the transition law, not directly on geometry. A is fixed by Will; nothing here selects or moves it. The lab registers any hypothesis.
