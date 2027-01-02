# Verification and cross-session handoff

## Where the assumptions enter

The baseline is [8de013c7](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/new/separate-ancestry). [December 21 recovery](../observable-act/Atlas/Dec21-recovery/Fork-0118-to-0124-contact-permission.md) separates contact from permission. The earlier [anonymous selection study](../exchange-enactment/SELECTION.md) prices one actor, [intrinsic order](../intrinsic-order/README.md) excludes asymmetric comparisons without marks, [the tree](../intrinsic-order/TREE.md) constructs a consistent graph, and [the field](../separate-ancestry/ACT.md) fixes that graph before testing movement. Here both route selection and the assumption of an executed interaction are removed. There is no premise of the form “at least one interaction occurred.”

* [F2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) Self-silence and a positive pair give possible changes. Under act identity this implies a nonempty act carrier.
* [F8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) The quotient by indistinguishability gives separation, bilinearity and the alternating form.
* [F15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) A covers collision supplies an actual pair of cases with identical records.
* [F16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) Force tests a nonempty fibre. A failed unconditional force remains a failed inference.
* [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) The turn defines an exact transformation. The specification explicitly leaves execution and scheduling open.
* [F20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) Trace ordering is a separate formulation. A trace model allowing the empty word cannot force a first letter without additional restrictions.

## Evidence and scope

* [Original 32-word dictionary](../observable-act/Atlas/src/engine/w/fundamental/rust/src/dictionary.rs) · [Evaluator](../observable-act/Atlas/src/engine/w/fundamental/rust/src/engine.rs) · [Input masks and charge adapter](../physical-bridge/source.py) · [Movement acquisition](../intrinsic-order/swap.py). Rust and Swift sources are included unchanged. The native calls feed the searches. No physical output or external manuscript claim is assumed.
* [Lean source](Collapse.lean) · [Axiom report](Collapse.log). Theorems triangle, star, spread, collapse, rigid, turnCover, noEdge, routeRigid and invisible compile without admitted goals or additional axioms. The proof uses standard Lean principles listed in the report. In particular routeRigid needs no self-silence assumption on the assignment. Its hypotheses include the comparison geometry, label laws, actor availability and agreement of descriptions. The infinite random and orbit-counting results are paper proofs. Lean checks neither those arguments nor the evaluator.
* [Native experiment log](Replay.txt) includes the exact compiler versions. The proof and control scripts are Python 3.12 with standard library only. The comparison tables are supplied through the historical port construction. JSON records include source digests. Native reverse controls invert expected judgments and are required to fail. Exploratory force questions with mixed answers also return the evaluator's expected status 2. A successful replay exits 0 after comparing every generated file against the archive.
* The reusable mathematical ingredients are the elementary orbit-stabilizer argument, transvections, quadratic refinements, binary rank, topological induction, and countable additivity. The results here concern the specified Obelisk models. No general priority claim is implied. Testing a relation or solving consistency equations does not instantiate a history.

## Reproduce

Run in this directory, either in the source checkout or in the extracted archive. Cargo needs the locked dependencies. The optional screenshot script uses Python Playwright and Chromium. Screenshot bytes can vary across systems.

    sha256sum --quiet -c CONTENTS.sha256
    bash replay.sh
    python3 lab.py
    python3 ui_test.py

Open Lab.html locally. Rebuild from clean inputs with `python3 bundle.py` and verify `sha256sum --quiet -c SHA256SUMS`. The ZIP contains the required source subtrees and data. Historical links resolve in the repository.

## Next challenges

1. **Physical bridge.** Derive a test distinguishing absence of execution from application without naming an occurrence or an initial input. Any law demanding nonidentity must independently justify why the identity is inadmissible. A unique invisible change can still leave every measured edge reading constant.
2. **Choice.** To rehabilitate a beginningless tree, state which structure beyond the unmarked comparison algebra selects finite parents. A probability distribution over such trees must explain how the single-turn transitivity proof is evaded. Infinite incoming explanations and extra random priorities are different hypotheses.
3. **Costs.** Test which primitive operations physically implement the charge-changing actor. Repeating positive port-derived turns cannot synthesize it. Distinguish unrestricted other, a callable profile, and a performed interaction. A new implementation should replay both the nine-source and ten-source controls and expose any preference introduced by its schedule.
