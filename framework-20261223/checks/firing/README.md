# The firing rule from Billy's decisions: Lean, rechecked here

Agent-written, Dec 26. These eight Lean files were written by another session on branch `claude/charming-lamport-jwhw0a` (`beal-pickup-20261223/lean/`, commit 2b9f356). They are copied here unchanged and rechecked by the framework session: every file compiles with no `sorry` (`check.log`). Seven use core Lean only. `Distinction.lean` needs the register kernel, which is built from the collection by `build.sh`.

Main theorems (`PairLaw.lean`):
- `law_shape`, `bare_laws`: a law that reads a pair (u, v) only through its own anchors has the form c ⊕ (d ∧ B(u, v)). With no constant, it is "nothing" or B itself. Reading only the pair's anchors is decisions 3 and 4 (no priority; present state only).
- `witnessed_performs_every_positive` (no axioms): if such a law fires on some positive pair (decision 1: a step has happened), it fires on every positive pair.
- `turn_from_grammar`: an update whose coefficients are such laws, that merges no two profiles and keeps neither, is the identity or the turn.
- `no_last_step`, `endless_chain_of_new_steps`: with decision 2 (a trace is a new item), every performed step forces a later one, and one witnessed comparison starts an endless chain of new steps.

`Grown.lean` (added Dec 26, from the same branch's section 15b, commit 24fe3a3): once the trace is read by a new anchor W, the meanings of u, v, the trace t and W span two pairs (`nondegenerate`), and the witness gives a quarter turn (`quarter_turn_from_witness`). See `CHAIN.md` step 59.

Each premise is needed (`Formulation.lean`): with a priority, or with a law that reads history, the steps can stop (`priority_stops`, `history_stops`).

Rerun: `bash build.sh WORK` (Lean 4.15.0 in `WORK/lean-4.15.0-linux`, Lean 4.36.0 in `WORK/lean-4.36.0-linux`).
