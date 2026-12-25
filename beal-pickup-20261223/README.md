# beal-pickup-20261223

Agent-written, 2026-12-23. Not committed. Nothing in the collection was changed.

The Beal Codex session is in the recovery zips, not in a plain folder:
`Codex-Obelisk-recovery-MASTER-20261222.zip` → `01-previous/Beal-arc.md` (B00 to B16),
with supplements in `05-`, `08-`, `09-`, `10-sprint30*` of the same zip and `11-` to
`14-sprint30*` of the two later zips under `20261222-codex-recovery-additions`.

- `NEW-RESULTS.md`: what was added here. Start with this file.
- `update_no_erasure.py`: kept comparisons follow from erase-nothing and F6 (section 14g).
- `update_from_grammar.py`: the update form from the grammar (section 14f).
- `turn_from_grammar.py`: the turn as the one law the closed grammar allows (section 14e).
- `turn_derived.py`: F18 derived from no new witness, kept comparisons and symmetry (section 14a).
- `b05_invariant_set.py`: B05 without a measure (section 13).
- `ROOTS.md`: what each result rests on (primitives, the invariant) and what it supplies.
- `rooted/`: the core results as native `.obl` programs; `obl_native.py` reads them, `validate_reader.py` checks the reader against the engine's output.
- `continuation.py`: why a next step happens (stopped-world test, readings E and I of a trace).
- `step_adds_distinction.py`: why a step must add a distinction (every comparison form, n = 2 to 5).
- `fork_occurrence.py`: why the unique answer-preserving turn occurs (census over all words).
- `FORK-LEDGER.md`: the Fork session, every result, with `fork_replay.py` and `fork_bridges.py`.
- `LEDGER.md`: all 62 results of the session, each as record, query, control, status.
- `B16-decoder.obl`: the finished B16 step in table-form .obl.
- `connectedness.py`: connectedness from the minimality step applied to resolving the collision.
- `least_and_balance.py`: balance from F16 fibre by fibre; what four turns give without minimality.
- `persistence.py`: persistence derived at the least cost from balance and non-forcing.
- `quarter_turn_*.py`: B14's premise with the native cost of least F18 turns.
- `cylinder_f18*.py`: the cylinder as an average of F18 turns (n = 2 tick, n = 4 generator,
  rate bound, coset search for n = 8).
- `cylinder_two_mirror.py`: second run of the cylinder join (general two-mirror law, F18 check).
- `cylinder_join.py`: the entropy frame joined to the angular quarter turn on the cylinder.
- `entropy_geometry.py`: the entropy part of the record, replayed, with the angle form.
- `b16_p5_classification.py`: the complete answer for p = 5.
- `b16_digits.py`: the digit law (what the record forces modulo small prime powers).
- `b16_parity_decoder.py`: the decoder that reads the powers of 2, with its tests.
- `B16-parity.obl`: the parity law for lengths 4 and 3 in table-form .obl.
- `b16_local2.py`, `b16_lift.py`, `b16_m13.py`, `b16_m13_search.py`, `b16_structured2.py`:
  the last open lengths for p = 5 (16 excluded, 13 found).
- `b16_parity.py`, `b16_parity_check.py`, `b16_local.py`, `b16_structured.py`: the range of
  the forcing (parity theorem, local tests, collision search).
- `b16_decoder.py`, `b16_sharpness.py`, `f18_process.py`, `f18_mixture.py`,
  `finite_checks.py`, `obl_mini.py`, `gen_b16_obl.py`: the checks. `*.out`: their output.

Run again (plain Python 3, no packages):

    python3 b16_decoder.py
    python3 finite_checks.py
    python3 f18_process.py 130
    python3 f18_mixture.py 16 24
    python3 b16_sharpness.py
    python3 b16_parity.py && python3 b16_parity_check.py && python3 b16_parity_decoder.py
    python3 b16_local.py 5 34 2:5 3:3 5:2
    python3 b16_structured.py 5 12,3,3 14,4,3 17,3,2
    python3 gen_b16_obl.py && python3 obl_mini.py B16-decoder.obl
