# Project composition fixture

Run `/usr/bin/python3 tools/research.py run project-composition`. See the [spec](spec.json) and [reusable implementation](../../tools/fixtures.py).

Lineage: the OB-3 request for finite controlled transition-system preservation kernels. This is a newly encoded elementary finite model, not a recovered theorem or evidence about real projects. For an allowed state set A, start K = A and repeatedly retain exactly those s with at least one nonempty action-successor set entirely in K. The fixed point is the greatest controlled invariant under full observation. A dead end or empty action does not sustain an infinite process.

A joint project uses A intersect B and requires a common control choice. The conflict witness has actions left/right at s reaching a/b: s is individually preservable for both allowed sets, but no joint action preserves their intersection. Adding hold at s produces the compatible witness. Other fixtures exercise universal nondeterministic successors and cascading dead ends.

Expected outcomes are hard-coded independently of computed kernels. A separate oracle enumerates every deterministic stationary policy and checks safety by graph reachability from each candidate initial state (without fixed-point pruning). It agrees for the five curated fixtures and for all 256 two-state/two-action nondeterministic systems, including empty actions, across every one of four safe sets: 1024 exhaustive comparisons. This is a finite oracle check, not a proof for arbitrary models.

Limits: fully observed finite-state safety, freely selectable stationary actions, no probability, cost, fairness, liveness beyond infinite non-dead-ending safety, partial observability or learning. Individual preservation need not imply joint preservation. No empirical validation, activation definition, universal project-composition claim or novelty is asserted.
