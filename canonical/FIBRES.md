# Independent checks for archived covers and force

The [summary](registry/fibres.json) records the pinned input ledgers, check counts and dispositions. The [compressed table](registry/fibres.tsv.gz) gives one row per archived result or adapter. This covers decided requests in the bulk and historical corpora, the advance ledger, the successful whole-program and separate-model retries, and the supported adapters.

## What the checker compares

Fundamental's compiler and evaluator resolve each program to its concrete case vectors. The usual runtime receipt omits those operands. A private instrumented build exposes copies at the decision boundary, including whether `force` had an explicit fourth argument. [The checker](tools/fibres.py) compares the new receipt's ordered head, mode, verdict and satisfaction with the archived receipt. It then computes the answer and evidence independently from the observed operands.

The language execution path enters `compile_and_check` before `execute_program`. The latter uses `to_u64_vec` to normalize records and coverage targets, and `to_bool_vec` for force targets. The archived certificate generator emits the corresponding coverage theorem or records the computed force value. The additional operand observation on force lets the independent checker test the optional expectation as well. [Runtime](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · [Dictionary evaluators](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs) · [Lean certificate generator](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/lean_cert.rs)

* For `covers`, group the cases by record and remember the first index for each distinct target inside each group. The target is determined if every group has one answer. Otherwise the lexicographically least collision comes from taking the first index and the first differently answered index of each nonconstant group, then minimizing over those groups. Within each group, distinct answers need distinct supplementary labels. Reusing the same label set across groups attains the largest group answer count. The check compares the full decoder or witness, including its ordering and label count.
* For `force`, restrict to the requested record and gather the Boolean outcomes. An empty fibre is infeasible. A singleton forces its value and supplies the least witness. Two values are free and give the least index for each. An assertion with no explicit expected value is true only for a single forced value. An explicit expectation is true when it matches the observed case. Compare statement truth before applying the request's `prove` or `refute` mode.

Both routines consume runtime-resolved vectors in case order. This validates the decision and witness layer conditional on those admitted cases. Text parsing, type checking, upstream expression evaluation, certificate validity in Lean and physical assumptions have other replay and review routes. See [replay](REPLAY.md) and [audit](AUDIT.md).

## Run the check

Use the pinned Python and Rust environment in [replay](REPLAY.md), a local checkout with the pinned blobs, Linux `prlimit` and an ordinary release interpreter already built. The ordinary binary is used for control comparisons. Cargo builds the instrumented copy offline from the same tracked sources and dependency lock. The default work directory is private under the Git directory.

```sh
python3 -I canonical/tools/replay.py
build=$(git rev-parse --absolute-git-dir)/obelisk-build
(cd "$build/w/fundamental/rust" && cargo build --release --locked --jobs 2)
python3 -B canonical/tools/fibres.py --jobs 2
```

Use `--output DIR` to write to an existing review directory, `--work DIR` to place the private build elsewhere, or `--reuse DIR` to reuse previously verified rows with matching input fingerprints from a verified fibre ledger. Suitable local Git objects are necessary for a fresh replay. The checker reports missing blobs and never fetches them implicitly.

The ten-request control exercises both `covers` outcomes, the first-pair ordering, three supplementary labels, all four `force` outcomes, explicit expected values, and the three-argument form. The exact same ten requests run with inverted modes. For both runs the instrumented output, after dropping the operand observations, must equal the ordinary runtime output. The tool also compares the independent rules against direct enumeration in 7,380 small covers banks and 37,296 small force cases.

The whole-program attempts use two workers at most and impose memory, CPU, wall-time and output limits. If the historical dialect needs an adapter, the checker reuses the published model-splitting, typing and sparse synthesis rules. The compatible weighted fixture omits cancellation requests handled by the separate parity replay. The Boolean controller columns are independently reconstructed from the pinned straight-line expressions before checking the cross-row question. Every translated program runs with its original modes and again with inverted modes.

## Read the ledger

Each table row has six tab-separated fields. In order they are population, Git blob, model block number, archived disposition or adapter route, fibre check disposition, and JSON counts. Block zero denotes the whole program unless the adapter row aggregates several blocks. Populations are kept separate because the same source can occur in several ledgers. Before summing counts for a different purpose, account for overlaps.

* `verified` records independent agreement with the replayed and archived requests. `satisfied` and `unsatisfied` count the results relative to their original modes. An unsatisfied request still has independently checked semantics.
* `verified-literal` records agreement with the archived request outcomes in large banks whose operands can be resolved directly. Their restricted reader checks the case declaration, literal columns, pointwise `other` and the runtime's first-occurrence coding for column tuples. It bypasses an expensive rerun of the native decision routine. It verifies the archived labels and computes its own evidence.
* `verified-query-slice` retains all program definitions and executes only the original fibre requests in specifically pinned banks with expensive synthesis goals. The runtime resolves the case vectors, and their independent outcomes are compared with the matching archived subsequence.
* `verified-translation` covers the explicitly adapted program. Its candidate markers count original `covers` and `force` requests. The sparse decoder adds four generated `force` checks in each of two models. Those checks have a separate count.
* `outside-scope` indicates there was no issued `covers` or `force` judgment in that row. `archived-rejection` preserves the earlier outcome when no judgment was available. Candidate markers from rejected source are potential questions, even when the whole program has no valid case interpretation. See the [exception routes](AUDIT.md#accounting-for-every-first-pass-exception-at-the-tips).
* Missing blobs, timeouts, resource interruptions and discrepancies remain explicit. The table stores identifiers, counts and discrepancy positions. Operand vectors, raw receipts, original source text and restricted custody data are absent.

The checker refuses to finalize if the pinned input files change during a run. It saves a private resume ledger for unchanged request fingerprints. The published summary contains the SHA-256 of the table and the exact input ledger digests.
