# Pending: under independent audit

Agent-written, Dec 26. These three Lean files came from the nested Lincoln session (`related/LINCOLN.md`). At its request they are saved and rechecked here, but no result from them is recorded in `CHAIN.md` or elsewhere until its independent audit ends.

- `Whole.lean`, `Lift.lean`, `OneLaw.lean`: each matches the sha256 the session gave, and each compiles with Lean 4.15.0 core (exit 0, no `sorry`; logs beside them).

They are not run by `tools/run_all.sh` while pending.

## Audit result (Dec 26)

The auditor's own files are now here: `Audit.lean` (matches its sha256, compiles here, exit 0, no `sorry`; `main` uses `Classical.choice`, the others only `propext` and `Quot.sound`) and `AUDIT.md`, verbatim. Its paths (`SYMMETRY-PREMISE.md`, `FORMULATIONS.md`, `NEW-RESULTS.md`) are not in this branch; they are on the other working branches where Billy's decisions are recorded.

The proofs hold, but the headline does not. **The lift does not replace P1 and P2.**
- On one pair, once all three meanings occur, the lift and "every positive comparison counts the same" are equivalent (`lift_iff_same`). So the lift restates the conclusion; it is not a weaker premise.
- It does not cover the start {is, isn't}; it covers P2 only for laws written as w(i, j), which already ignore what else is present; it forces P1 on positive pairs only; it fails on two pairs; and the suggested grounding in F4 fails (F4's wholes are XOR).
- What stands, as the session gives it: on one pair, with signed items, traces as items, and a count per ordered pair that does not read what else is present, "the lift holds and the signed total never changes" is equivalent to "for one n, every positive comparison leaves n traces and every silent one none". That is a characterization of the firing rule. P1 and P2 stay Billy's choices.
- `Whole.lean` stands (the total is kept exactly when silence leaves nothing and actor and target are alike, under the conditions it states).
- The comments "One law, two choices gone" and the header lines of `OneLaw.lean` and `Lift.lean` overstate the result. The files are kept exactly as sent, so their hashes still match; read this note in their place.
