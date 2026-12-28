# Brief: the trunk (tracker #211, workstream P4)

Agent-written 2026-11-13 by the head session `b7231f99`, tracker #211. Owner: alpha-trion (workstream P4) for the head session; reviewer: starscream (review R1 in `review.md`, rechecked there). The build receipt for the final tree is `records/runs/20261113-head-integration/reproduce-211.log` with its toolchain line and the commit it ran at.

**Source.** Will's condoned plan (ledger `dec-20261113-trunk-choices-gemini-text-condoned`, another assistant's text he condoned) and his acceptance of the head session's objections (`dec-20261113-accept-objections`). They give four trunk choices (W-097, W-098: the surface counted all the way round the centre line, stores responding per unit of surface, an even split, arrivals that add) and the plan's step 2: one core Lean module in the core build. His typed correction "Prove it with math" (`dec-20261113-prove-it-with-math`) set the standard for the reply rule.

**What was built.** `theory/proofs/lean/Obelisk/Trunk.lean` (in the build root) on the reply that conserves (`Obelisk/ReplyConservation.lean`, records/runs/20261113-reply-conservation/): T1 conservation, T2 silence, T3 the threshold bracket, T4 unique runs, T5 order and fates, T6 the loudest lit state is not level, T7 the arrow fails (an exact two-band counterexample). Records C-079, C-080.

**Files here.** The build and axiom logs of workstream P4 (`build_root.log`, `build_trunk.log`, `axioms_trunk.log`, `axioms_reply.log`, `trunk_scan.out`), run in the working copy `.claude/worktrees/head-b7231f99` with a clone of the main checkout's Lean packages, nothing downloaded; and `review.md`, the independent review R1 of commit `ca5393e0`. The full reproduce run that follows the review fixes is in `records/runs/20261113-head-integration/`.

**Not decided by Will:** the reply rule (worked from the head's reading of W-095, C-079), the family store law and the answer law, the casting medium.
