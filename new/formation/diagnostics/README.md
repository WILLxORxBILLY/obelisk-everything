# Which calls does the evaluator actually make?

The register spells the binary constructor `[a,b]`. The pinned compiler spells it `other(a,b)` and parses literal brackets as a list. The controls below trace the compiler's Rust evaluator with the repository's stand-in for the unavailable original core.

The [per-pass table](evidence/per_pass.tsv) counts one evaluation of each named declaration. The original runner evaluates every program twice as a determinism check. Each instrumented run showed one setup and two identical passes. All eight stdout receipts matched the unmodified debug runner byte for byte.

| Control | Result per evaluation pass |
|---|---|
| [Generated](Generated.obl) | Both operands are generated profiles with no port of their own. Forming the sum calls zero scalar pairings, gated production calls one on the parents, and each explicit comparison makes one. Further production returns the opposite operand. |
| [Other](Other.obl) | `other(a,b)` materializes the complete [1,1] row with no scalar pairing call. |
| [Produce](Produce.obl) | `produce(a,b)` returns the same profile, with one scalar pairing for its gate. |
| [Triangle](Triangle.obl) | In the complete three-port table, the basis is a,b. The coordinate for a is 1 and for c is 3. Their XOR is 2. Materializing `other(a,c)` reads only basis row b, yielding [1,0,1]. |
| [Tuple](Tuple.obl) | `[a,b]` evaluates to two slots. Scalar comparison with that tuple reads the head a. At probes a and b the tuple answers 0,1 and the profile answers 1,1. |
| [Common](Common.obl) | At the same probe d, querying an already formed profile uses one scalar pairing. Expanding the comparison into two explicit readings and XOR uses two. Both give 0. |
| [Reciprocal](Reciprocal.obl) | The two named reciprocal readings each use one pairing. XOR of those names uses zero further pairings. Inlining the two calls into XOR uses two. |
| [Compound](Compound.obl) | Each of `produce` and `turn` invokes a pairing. XOR of the two existing names adds none. Nesting both computations inside the expression invokes both gates afresh. |

The [exact instrumentation](evidence/instrumentation.patch) emits stderr only. In the logs, `compare`, `produce`, `other` and `turn` mark dictionary dispatch. The lower-level `b x y` marks a call to `Space::b` with coordinate arguments. Each such call itself invokes `profile`. A `basis_row` line records a zero-based input row used in that reconstruction. The entire comparison table was supplied and processed at setup, including symmetry checks. These counts do not measure how the table was obtained or how many F20 events occurred. They give implementation evidence for these programs. They impose no evaluation rule on other realizations.

## Replay

Use the output of the earlier shared-boundary replay, Rust and Cargo 1.90.0, Python 3.12 and the already cached locked crates. Run from this folder with an unused output directory outside both source trees.

```sh
python -B inspect_calls.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/formation/diagnostics/extended
```

The [script](inspect_calls.py) pins the replay build sources by a combined digest, copies them to the fresh directory and rebuilds the instrumented copy with `cargo build --locked --offline`. It checks the calls per declaration, both passes, the output values, exact stdout equality and the original source digest after the runs. The output directory contains a new evidence folder. The included [commands](evidence/commands.log), [build log](evidence/build.log), [result](evidence/verification.log), raw stderr logs and JSON receipts preserve this run. The debug executable digest can vary with the build path.
