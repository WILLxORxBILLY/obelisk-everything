# What one extra comparison can and cannot settle

[Ordered pair test](../../LISTS.md) · [CNF semantics](../../Promise.lean) · [Shared cost](../../../ALGORITHM.md) · [Native data](matrices.json) · [Lean proof](PairFamily.lean)

## Two actual formula families

Each formula has two declared variables $x,z$, in that order. Only the first variable belongs to the prefix. One input $F_b$ has the unit clause $(x=b)$. A second input $G_b$ has $(\neg x\lor x)$ followed by the same unit clause. Each has the two solutions $(b,0),(b,1)$. Neither the tautology nor the unused variable adds a new answer. In [the exact data](matrices.json) a literal is a pair of the zero-based variable index and its satisfying value. $F_b$ uses one clause with one literal. $G_b$ uses two clauses with three literals total. Four independent entries give 16 answer vectors and 16 joint completions per vector when suffix variables are kept separate. The model counts each list once.

Let $s(H)$ be the sign of the first literal of the first clause, using zero if absent. This is the syntactic [`panel 1`](../../Promise.lean) on one-bit inputs. Set $P(H,K)=s(H)\oplus s(K)$. Take every ordered pair of positions, including repetitions. For each fixed positive list length $m$ this gives $m^2$ indexed readings. Adding the query $P(H_1,F_0)$ gives one more bit. The constant $F_0$ has a known first sign of zero.

### Checked for every positive length

On lists of $F$ inputs equality of all pair readings is equivalent to differing by a common XOR shift. Comparing position $i$ to the first proves the necessity. A common shift cancels out of every pair. The two shifts yield distinct words, so every attained record contains exactly two words on this family. The extra anchor separates the two shifts. On lists of $G$ inputs every question sees two zero signs, even with the anchor. The all-zero record therefore contains the full answer cube.

[PairFamily.lean](PairFamily.lean) uses `Packet.observe` on the actual ordered CNF type. Theorems `solutions` and `targets` check the promise and answer. Theorems `signed_pair`, `padded_pair`, `same`, `distinct`, `singleton` and `full_even_with_anchor` establish these conclusions. [Eight dependency reports](PairFamily.log) use only standard Lean axioms.

This gives a counterexample to extrapolating a bounded support or a successful anchor from one syntactic family. The pair test is fixed in advance. The second family has the same answers and completions while changing which literal this test reads. On these two families another test can simply read the final unit. The example proves no lower bound against all polynomial-time questions. It does not exhibit a finite nontrivial minimum cap on the whole promise.

## Four positions

For signs $a,b,c,d$, the path rows are $1100,0110,0011$ over $\mathbb F_2$. Summing consecutive rows gives any other pair. Omitting the middle edge frees two independent flips, one per component. On the signed family the anchor adds $1000$. A disconnected graph needs a separate anchor on each component to fix every flip by this method.

| Test | Family | Width as recorded | Binary rank | Records | Words per record | Shared products |
|---|---|---:|---:|---:|---:|---:|
| Constant unary at each position | F | 4 | 0 | 1 | 16 | 0 |
| Edges AB and CD | F | 2 | 2 | 4 | 4 | 0 |
| Path AB, BC, CD | F | 3 | 3 | 8 | 2 | 0 |
| All ordered pairs | F | 16 | 3 | 8 | 2 | 0 |
| Path plus anchor | F | 4 | 4 | 16 | 1 | 0 |
| Four individual signs | F | 4 | 4 | 16 | 1 | 0 |
| All ordered pairs | G | 16 | 0 | 1 | 16 | 0 |
| All ordered pairs plus anchor | G | 17 | 0 | 1 | 16 | 0 |

The path plus anchor row is the shorter equivalent encoding of the 17 readings on $F$. At the path label `000` the answer support is `0000,1111`. At disconnected label `00` it is `0000,0011,1100,1111`. [matrices.json](matrices.json) records every binary matrix, label, and list of answers. Rows are ordered by the indicated columns, and answer vectors run lexicographically from `0000` to `1111`. The paid count starts with the four varying signs as raw wires for these fixed layouts. All readings are affine or constant. With the existing `Build` definition their minimum shared cost is zero. Neither this count nor the free decoder convention pays for parsing a general variable-length input, writing the transcript or running an arbitrary decoder.

## Evidence and replay

[PairControl.obl](PairControl.obl) checks 16 zero-budget builds, 30 coverage statements including collisions, and eight constant force checks. In the archived CLI a constant build target alone produces a Lean definition with an unused argument. The constant values here are verified on all rows with `force` instead. Warnings remain fatal. The full matrices, support counts and solution sets are also checked independently by [verify.py](verify.py) from the exported columns. The repeated zero readings use a common constant column. The evaluator is not a CNF parser.

Run from this folder with Python 3.12, Lean 4.36.0 and the [pinned mathlib and earlier modules](../../../INDEX.md). Put `Local` and its dependencies on `LEAN_PATH` for the first check. For the second, use the [pinned binary and dictionary](../../../native/README.md#reproduction-and-limits) and put the [independent replacement dependency](../../../standard/README.md#unedited-native-certificates) on `LEAN_PATH`.

```sh
set -eo pipefail
lean -j2 -DwarningAsError=true PairFamily.lean | diff -u PairFamily.log -
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

The [first native pass](verify.log) runs the interpreter, reverses each judgment individually, and checks the [filtered export](PairControl.cert.lean) in Lean. Dictionary-only certification is expected to exit 2 for the missing `StandardComplexity` import. The separate replay supplies the independently rebuilt dependency and checks the unedited raw export and its SHA-256. [Axiom output](PairControl.lean.log) is identical on both passes. The matcher rejects unexpected declarations, unchecked placeholders, payload changes and altered evidence. `--record` is used only to regenerate the finite evidence.
