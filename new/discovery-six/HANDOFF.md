# Cross-session handoff

Branch research/force-discovery-d92abba. Parent 654378df established the [seven-turn result](../discovery-seven/README.md). All changes in this pass are in new/discovery-six.

* **Acquisition** — The [new optimum](THEOREM.md) simultaneously attains the 11.5 lower bound on mean readings. [The 84 viable orbits](evidence/six.ids) are an exact boundary for hard six-turn service. They cannot be substituted into a problem permitting occasional seventh turns without further proof.
* **Control** — Use the [packed image](evidence/packed.bin) with the original [dispatch ABI](../discovery-internal/dispatch.h). Handoff signs matter. The [kernel](evidence/verified.json) records transition counts and per-template joint cost distributions separately. Do not infer independence between the destination and cost.
* **Foundations** — The [triple](BOUNDARY.md) at 9310 is a counterexample to both a per-object action test and a pairwise feasibility test. Obelisk minimum repair on downward-closed demands extracts smallest losing sets. Formalizing the general reduction from arbitrary signed histories to the finite comparison is still open.
* **Tradeoff** — [The intermediate optimum](PRICE.md) isolates the cost of removing five orbits. A complete mean-versus-seventh-turn frequency curve would need to allow occasional returns to those orbits. The two increments alone do not determine supporting slopes. The minimum rate of sixth movements among mean-optimal six-turn controllers also remains open.

## Checkpoints and verification

| Commit | Result |
|---|---|
| ae2ab102 | Seventh-turn locations and tightened late cut |
| 4ccf6fa1 | Exact viable set and first controller |
| 0fa5999d | Six-turn minimum, joint optimum and packed deployment |
| 2fd5bc16 | [Full discovery replay](evidence/remote.log) from a separate remote checkout |
| 095b77af | Independent Lean exclusion and control |
| f73afd08 | [Intermediate optimum and native conflict replay](evidence/remoteExtra.log) from a second fetched worktree sharing unchanged historical dependencies |
| 52f7b6d0 | [Fourth-action control and figure byte checks](evidence/remoteFigure.log) |

All three replay jobs exited zero. The replay used prebuilt pinned engines. SHA256SUMS covers the recorded files in this directory except the manifest itself. The final documentation and receipts are checked against the fetched branch tip separately.
