# Obelisk v5

Will's `CLAUDE.md` at the repo root says how to work here. This file only says where things are,
which commands exist, and the steps of the design he approved on 2026-12-04.

## Where things are

- `Obelisk/Primitives.lean`: the four primitives. Hash-locked (`tools/primitives.sha256`); an edit
  needs Will's sign-off, then `python3 tools/obelisk.py seal-primitives`.
- `Obelisk/Geometry.lean`, `Hierarchy.lean`, `Pairs.lean`, `Obstructions.lean`: proofs in Lean core.
  No Mathlib, no `sorry`, no new axioms. `Hierarchy.lean` has three layers (a table of pairs, a
  mirror, a weight on sites). `WALL.md` shows which layers appear in the statements.
- `Obelisk/Laws/FiniteTransport.lean`, `Obelisk/Bridges/MirrorQuotient.lean` and
  `Obelisk/Counterexamples.lean`: a candidate law, its reading on mirror pairs and its four-bin limits.
- `Obelisk/Meta/Compass.lean`: reads the compiled library; reports axioms and, for a statement, the
  definitions that fix its meaning.
- `arena/`: transport on the finite hosts, candidate field laws, and readings with their matched controls.
  `arena/certs/` holds the transport results. [OPEN.md](OPEN.md) links the other replays and their evidence.
- `WALL.md`: generated list of what is proved and what the arena shows. Never edit by hand.
- `OPEN.md`: the open question and what is not built yet.
- `decisions.md`: the open choices the primitives leave, as tradeoffs. Nothing there is picked.
- `first-open-question.md`, `candidates/`: the question in prose, and shelved candidates.

## Commands

- `python3 tools/obelisk.py check`: build, kernel replay, axiom and statement audits, certificates,
  reference readings, wall and primitives lock. Add `--deep` to reproduce the larger numerical runs.
- `python3 tools/obelisk.py compass <Decl>`: read a statement with only the definitions it rests on.
- `python3 tools/obelisk.py arena [n]`: run the law on every host at n bins a side.
- `python3 tools/obelisk.py wall` after any change to Lean or to a certificate.
- `python3 tools/obelisk.py status`: short snapshot for a new session.

## How a result lands (from the approved design)

- It is run on every host in `arena/hosts.py`.
- Work happens in a worktree on a branch. A fresh session that has not seen the author's reasoning
  tries to reproduce the result on a weaker host or to satisfy the statement trivially. Will
  inspects and ratifies; then it merges to `main`.
- Heavy numerical search stays outside the repo; only its exact certificate comes in.
