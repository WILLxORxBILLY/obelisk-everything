# Audit native synthesis and continuation

Start with the [four-case fixture](fixture/closure.obl) and its [derivation](ATLAS.md#four-cases). The native checker reports two separate facts. The computed verdict gives the semantic outcome. The satisfaction flag says whether that outcome agrees with the authored `prove` or `refute` directive.

Use Rust 1.88.0 and a Linux environment with `prlimit`. From the checkout root, prepare the release artifact through the [documented build](REPLAY.md#acquisition-and-signed-programs), then verify the fixture and run the corpus audit.

```sh
python3 -I canonical/tools/replay.py
build="$(git rev-parse --absolute-git-dir)/obelisk-build"
(cd "$build/w/fundamental/rust" && cargo build --release --locked --jobs 1)
python3 -B canonical/tools/synthesis_audit.py --fixture
python3 -B canonical/tools/synthesis_audit.py --output "$(mktemp -d)"
```

The fixture includes one valid formula, one least collision, one compiled quotient with reversible actions, two reuse verdicts, and one reversible verdict. The checker also inverts all five scoped directives and verifies the corresponding polarity. For a single indexed bank, pass its full local Git blob hash with `--blob`. The corpus run reads the public census, earlier census and supplement in blob order. Seed a partial clone with the pinned blobs using the [intake instructions](INTAKE.md). The audit uses a local-only Git object read and gives missing objects their own disposition.

When only the native supplement advances, pass `--base canonical/registry` with `--output` to reuse the published dispositions for identical blobs. The runner checks the baseline table digest and requires the same census and retry inventories. It replays new banks, retries missing objects and regenerates the comparison with the new supplement.

| Native construct | Independent check |
|---|---|
| `derive` | Compare Boolean target values on equal reading rows, including the least conflicting pair. For each successful formula, compute the full truth table with packed bit vectors and count every `change` node. |
| `compile` | Refine the partition of initial views by the successor class of every action until it stabilizes. Verify class numbering, each quotient action, and injectivity. Verify an explicit claimed class count when supplied. |
| `reuse` | Group state-action pairs by the old reading and action label. Verify identical permission and enabled successor readings within each group, or reproduce the first counterexample. |
| `reversible` | Check that the record determines the view and that each action preserves and reflects equality of records. Reproduce the first counterexample in the native test order. |

The runner links a small inspection program to the checked Fundamental release library. It reads evaluated operands from the engine's certificate payloads and captures the pre-quotient transition table by appending a `reuse` probe to the checked AST with the exact operands from each `compile`. It checks the public evidence fields against independent algorithms in Python. The source build uses the [documented stand-in](REPLAY.md) for Space and receipts. These checks take the native evaluation of readings, endogenous actions and enabled permissions as inputs. The formula tree cost is a count of the emitted expression. Minimum synthesis cost and physical realization require separate evidence.

The compressed rows give the Git blob, applicable inventory scopes, disposition and counts by audited verdict. The summary records the input and output digests and compares the counts with the archived receipts. Both omit the evaluated operands, model names and original source paths. The audit covers original judgments in emitted order and direct `compile` bindings. The retry passes cover the published reconstructions whose receipts include targeted judgments and count them separately. The code does not inspect nested `compile` expressions independently of their enclosing judgment or declaration. [Summary](registry/synthesis.json) · [Per-bank dispositions](registry/synthesis.tsv.gz)

| Disposition | Meaning |
|---|---|
| `checked` | Every emitted target judgment or direct compile binding passed the independent checks. |
| `no_candidate_token` or `no_target_ast` | No candidate call pattern was found, or the parsed bank emitted no targeted statement or binding. |
| `native_rejected` | Fundamental did not accept the checked candidate as a whole program. Look for a separately published retry before drawing conclusions about an extracted model. |
| `missing`, `limited` or `native_failure` | Local object availability, execution limits or process failure prevented inspection. |
| `independent_mismatch` | A checked operand trace and emitted outcome disagreed. Reproduce with the blob hash and local diagnostics. |

To read the counts, use `judgments` for the whole-bank outcomes and `retry_judgments` for extracted or extended runs. Keys beginning with `compile-binding:` count verified values rather than judgment directives. `comparison_with_archived_verdict_counts` reconciles the targeted outcomes with the archived receipts, including the applicable retries. The comparison counts each archived scope once.
