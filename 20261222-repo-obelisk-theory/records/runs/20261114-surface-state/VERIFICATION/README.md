# Verification

**tracker #226.** Agent-written, 2026-11-14. Exact checkers for the statements in
`../STATEMENTS.md`, each with planted errors that must make its check fail. Checked numbers show
the arithmetic is right; they do not show that any model here is Will's theory.

## Run

    cd records/runs/20261114-surface-state/VERIFICATION
    /Users/will/Developer/obelisk/package/.venv/bin/python -B run_all.py [nmax] [path to trunk_model.py]

`nmax` (default 7) is the largest number of bands in the exact classification checks; 8 takes
under a minute on this machine. The optional path is the filed rebuild of the trunk
(`records/runs/20261114-foundations-onslaught/trunk_model.py` on branch
`claude/head-b7231f99-20261113`, commit `ea386e4a`), used for one cross-check. Only numpy and
scipy are needed; exact work is in `fractions.Fraction` with the Gaussian elimination in
`exact.py`. `-B` keeps Python from writing cache files. The exit code is 0 only if every check
passes and every planted error is caught.

## What each file checks

| File | Statements | How | Result at nmax = 8 |
|---|---|---|---|
| `check_exchange.py` | S1, S1b, S2, S3, S4, S5, S6, S11 | "The reading is a state" is linear in the rates. The solution space is computed exactly and compared with the stated family (same dimension, same space); the reading's law is compared entry by entry; consequences are decided exactly (sign statements by an exact strictly positive certificate, found by a linear programme and then verified in rationals) | 194 checks, 10 planted errors caught |
| `check_answer_only.py` | S7, S8 | The lemma on diagonal maps on 400 random landings; components of four landings; a closed non-straight-line example on n = 2; curving any one place's answer on n = 3, 4, 5 breaks closure; the hidden-for-ever dimension against the class formula and both graph formulas; the records' trunk integrated as exact rational power series in time to order t⁷ | 50 checks, 3 planted errors caught |
| `check_landscape.py` | S9 | Floats. 6960 sign products at random states; 24 runs with paces a hundredfold apart and changing in time; slopes at a lit resting state; cross-check of the law against the filed `trunk_model.py` when its path is given | 3 checks (4 with the path), 3 planted errors caught |
| `check_fold_identity.py` | S10 | The identity exactly on random polynomials for d = 1, 2, 3; an explicit pair of densities with one fold and different rates, exactly; a density not the same all round the axis by finite differences | 5 checks, 3 planted errors caught |
| `check_table.py` | S12 | dE/dt = L E + E Lᵀ exactly; inertia along the flow (floats); the records' all-at-once step; the contact term | 11 checks, 1 planted error caught |
| `check_wider_moves.py` | boundary of S1 to S6 | Adds the moves in which both cast points of a surface place step together and recomputes the closing spaces | 8 checks, 1 planted error caught |
| `check_whole_board.py` | S13, S14 | The whole board (the places and their mirror images): solution spaces against the stated families for n up to 6; a law in which a row move's rate differs between the two sides is not a state | 19 checks, 2 planted errors caught |
| `check_sides_apart.py` | S15 | Six counts with a tally for each half of the board. The rates Lemma B forbids are worked out from the count alone and compared with the closing space the solver computes, n = 3..6; for n = 5, 6 the lemma alone gives every rate named in S15; n = 4, and removal allowed (n = 5); the spanning fact for n = 5..9; the corner cells; the closing laws of three of the counts | 55 checks, 2 planted errors caught |
| `check_trade_and_answer.py` | S16 | Places that trade and answer, with answers that are not linear in the reading, n = 3..6: the reading's rate is the same at any two patterns with one reading, and equals the stated closed law; one pace fails for the Shadow, a second pace fails for Two points (n = 6), a curved answer fails; round the axis no trade is left for Two points (n = 4, 5, 6), and at n = 3 one is; recorded only, the same for the flat Shadow at n = 5, 6 and not at n = 4; which cells are tied under the counts of S15 | 40 checks, 2 planted errors caught |

Total at nmax = 8: **385 checks, 27 planted errors caught** (386 checks with the optional path).

`probe_two_sides.py` is the solver for the whole board (used by `check_whole_board.py`); run by
itself it prints the closing dimensions of four readings, one of them recorded only.

`probe_reply_tables.py` is a probe for `../NEXT_DECISIVE_STEP.md`, not a result: floats, not run
by `run_all.py`, written after the closing check. The reviewers of the last look ran it and
reproduced its numbers; the argument it serves is a sketch. It replaces the table that
shares out the trunk's reply by three others and looks for complex eigenvalues at a lit resting
state.

`SurfaceStateLemmas.lean` holds eight small theorems, compiled by `sh leanc.sh` against the main
checkout's prebuilt Mathlib (it reads that checkout, writes nothing, runs no `lake` command):
Lemma A(2); the step of Lemma A(4) that gives constancy on the support of each circuit; three
sign facts behind S9 and one behind S6; the two-band example of S7; and the row-index half of
the new direction of S13. The build of 2026-11-14 printed eight lines, each `depends on axioms:
[propext, Classical.choice, Quot.sound]`, with no warning and exit code 0; sha256 of the file
`a13d2358a8c4bc6e10e6a1c6b39f9433b8cd1d5710b1d0661208a1ef53a2f7f4`. Only its header comment has
changed since the first build: the recheck compiled sha256 `c564c7de…fd72cb` and the closing
check `b20fd889…9d01f2`, each with the same eight lines. It is not part of the repository's Lean build and is not run by `run_all.py`.

`exact.py` and `lattice.py` are the shared helpers (rational row reduction; the lattice, the
readings, media, the closing-space solver).

## What is not checked here

- The proofs for general n are in `../MATHEMATICAL_DERIVATION.md`; the scripts confirm them for
  n ≤ 8 and cannot replace them.
- S9 is in floating point; its exact content is the two-line sign argument in the derivation.
- S11 is a computation (n ≤ 8), not a theorem.
- The classification theorems are not in Lean; only the eight lemmas named above are (tracker
  #221 and #222 are restructuring the Lean build, so no module was added to the tree). S15 and
  S16 have no Lean at all.
- The independent reviewers' own scripts are in `../reviews/blind/` (written blind from
  `STATEMENTS.md`), `../reviews/proof/`, `../reviews/premise/`, `../reviews/recheck_proofs/`,
  `../reviews/recheck_wording/`, `../reviews/closing_proofs/`, `../reviews/closing_wording/`,
  `../reviews/last_look_math/` and `../reviews/last_look_wording/`.
