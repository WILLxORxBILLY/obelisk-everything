# 25 · Attainment, order and the price of return

[Report 24 checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b6e358ef555eae05f25b4cc02702f653228acae9/new/hidden-return/24) · [First proof increment](https://github.com/WILLxORxBILLY/obelisk-everything/commit/fe1f627dbda704268613f6bee9679ba4148b659a) · [Algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6b8257634992669a75e47aee8c1e4f0249b151d/algorithm-20261223/ALGORITHM.md) · [Shared ledger, section M](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6b8257634992669a75e47aee8c1e4f0249b151d/algorithm-20261223/joint-closure/LEDGER.md)

## Fixed ground

The [14 new source pins](checks/pins.tsv) include the prior proof, code inputs, previous manifest, Algorithm and evaluator. [Object audit](checks/pins.py) checks commit-qualified source bytes. The current Algorithm adds §1.22 on native turns, Clifford and coherent operations. Its §4.1 and alternate evaluator still match [the operational protocol](../23/source/Protocol.md) and [the normalized evaluator](../23/source/obl_eval2.py) as audited through [the earlier pins](../23/checks/pins.tsv). This publication cross-references the shared ledger without editing it.

The [32-word dictionary and D1–D7, F1–F22](../23/LEDGER.md) remain fixed. D1–D7 supply the question, readings and comparison costs. F1–F11 retain their existing Boolean and composition meanings. F12–F17 apply to the cases, joint answer, first collision and minimum supplementary distinction. F18–F22 authorize no new dynamics. In particular testing closure on supplied columns grants neither a transition mechanism nor permission for physical reversal.

The ring, renewal, weights, generalized powers, stationary channels, conditioning, affine costs and all displayed geometry outside the named dictionary are adjacent language and explicitly supplied structures. The XZ visualization is the Bloch representation of the concrete instrument in 25.16–17. It makes no assertion that native turns implement a qubit. There is no added occurrence law or modified compiler.

## Evidence and dependencies

| Claim | Written proof | Checked portion |
|---|---|---|
| Strict envelope, attainment, dimension and return | [25.4–8](ATTAIN.md) depend on [24.19–23](../24/UNIFORM.md) and [24.24–27](../24/MINIMAX.md) | [Attain.lean](proof/Attain.lean) proves the all-length endpoint lemma under the prefix/suffix condition. [Rust](checks/audit.rs) independently multiplies in the reverse direction and tests the broader prefix condition. |
| Classical two-state rigidity, exact contrast range and irrational calibration | [25.9–11](RIGIDITY.md), including the elementary continued fraction argument using Lagrange's periodicity theorem | [Interval arithmetic](attain.py) bounds the target, maximum and matching calibration. |
| Three classical states, one qubit and their retention limits | [25.12–17](TRANSPORT.md), including tangent cones, oriented edge inequalities, the trace norm quotient and an explicit channel construction | Lean checks the integer polynomial identities. [Independent controls](checks/independent.py) use five pairs of rational Choi matrices, 150 principal minors, 3,536 interior triangles and a 10,000-point grid. |
| Conditional histories, causal distinction and test bank | [25.18–22](AUDIT.md) | [Data](data) and [offline tests](checks/browser.py) at widths 390, 790, 1340. |

The new computations rely on integer word matrices and real enclosures regenerated in Report 24's core. The [Rust checker](checks/audit.rs) also computes its own homogeneous 34-letter error bracket. The unbounded claims are proved by analysis and induction. Neither the finite sample nor the numerical displays decide a limiting equality. [Prior work on the shear family and quantum realization](../24/AUDIT.md) is retained through the original ledger. The minimum-dimension statements are conditional on the precise single-read comparison and public menu. The arithmetic exclusion covers two classical states only.

## Native and formal receipts

The [latch](native/Latch.obl) and [endpoint](native/Edge.obl) programs use integer point cases, comparison and product, followed by joint tests. The native bank has 14 supplied columns, all reconstructed independently from the word list. The order flag on Latch is the Boolean final-letter class used in the supplied two-state examples. It is not a channel implementation or a general formula for the trajectory. The joint length/count collision is AB versus BA. On Edge the minimum one-bit repair is available from the full issued history at this depth.

[Engine checks](checks/native.py) reverse each of the 22 judgments individually and require exactly the selected failure. [Independent verdicts](checks/alternate.log) agree on the originals. [Compiler run](checks/cert.sh) retains [Latch raw](native/Latch.raw.log) and [Edge raw](native/Edge.raw.log). The pinned `certify` command exits 2 twice due to the missing `StandardComplexity` import. Removing only that generated import allows all 22 generated declarations to pass Lean. The scratch path in diagnostics is normalized. [Axiom logs](proof/Attain.log) accompany the 11 separate Lean declarations. No `sorry`, `native_decide` or new axiom is used in the checked proofs. The limit arguments, full minimax proof, real geometry and quantum claims have not been formalized end to end.
