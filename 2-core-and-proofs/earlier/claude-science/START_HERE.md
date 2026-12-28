This folder is Obelisk, a Lean 4 formalisation of a metric-free model of the boundary between two fields. The boundary is built as the boundary of a SymTFT sandwich and aimed at a fusion 2-category.

Read these in order:

1. `HANDOFF/BRIEF.md`
2. `AGENTS.md`
3. `HANDOFF/SHORTLIST.md`

Then build the five paths in SHORTLIST.md, in the order BRIEF.md gives, starting with Path 1 (`Bridges.PairingGram`: c = 2/d² − 1 from Temperley–Lieb loop counting, joined to `PairingClifford`).

Treat the picture as the premise and build. The Lean in SHORTLIST.md is a sketch: restate each theorem in the repo's own definitions.

Every module must:

- pass `bash scripts/check.sh`;
- use no `sorry` and no non-standard axioms;
- leave `core/Obelisk/Primitives.lean` untouched.

Hand back:

- a git bundle of your commits on top of `45b866c`;
- `HANDOFF/REPORT.md`, saying what was proved, what in the shortlist needed correcting, and any route closed with its witness.
