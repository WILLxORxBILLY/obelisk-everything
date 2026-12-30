# Two-site regression and checkpoint observations

This study starts at `47b952b34bb8bb76587f680889c86c455485909c`. The previous
[width receiver](../blueprint-width/README.md) and December 21 grammar,
[history semantics](../blueprint-dec21/lean/Joint.lean) and original compiler
are unchanged. Only tests and documentation in the sibling width crate change.

## Two sites with twelve labelled fresh draws

The [default stress test](../blueprint-width/tests/two_site/mod.rs) now holds
four parity cells per layer. The prior sweep is an optional control. Its
4,096 states record which profiles have survived the initial threshold.
For this fixed terminal event, after a draw only the two running XORs affect
the answer. There is no later reuse, filter on old labels or dependent weight.
For each destination b the three possible preceding cells are b, b XOR 1,
and b XOR 3, since applying the same prefix twice cancels it. The count uses
all three terms once. To accumulate mass, multiply the middle term by the
draw index i. Every history belongs to exactly one of these three branches.
The output array is computed from the whole old row before it replaces it.

| Sites 0,1 | Count | Mass | Count mod 2 | Reachable | Force for that exact event |
|---|---:|---:|---:|---|---|
| 00 | 132861 | 11136787200 | 1 | yes | Both |
| 10 | 132860 | 10897286400 | 0 | yes | Both |
| 01 | 132860 | 10897286400 | 0 | yes | Both |
| 11 | 132860 | 10657785600 | 0 | yes | Both |

The total is (531441,43589145600). The complement of 00 is
(398580,32452358400). Each side has witnesses. Support uses positive
count. A supplied weight only contributes to mass, and no history has
been selected. Four cells measure the logical layer size of this test,
excluding temporary arithmetic and the independent enumeration oracle.
The general `Wide.inspect` path retains its original behavior.

* [Rust log](evidence/two-rust.txt) covers all 531,441 histories and checks
  the previous evaluator separately for all four outputs.
* [Lean](lean/Two.lean) invokes December 21's `emit`, `prefixMask`, `run`,
  and `exact_readout`. It checks the four concrete cells by kernel reduction
  and transfers them to the labelled census. [Axiom log](evidence/two-lean.txt).
* [Chain.obl](native/Chain.obl) passes native outputs directly into the next
  step. [Two.obl](native/Two.obl) checks each step against explicit independent
  inputs. [How to run both](native/TWO.md).

The evaluator is the pinned [December 21 replay](../blueprint-dec21/README.md)
with the repository core stand-in. In [cert](evidence/cert/) the compiler
emits a raw file then exits 2 on the unavailable StandardComplexity module.
The checked copy drops just that unused import. Certificates check the
judgments on emitted columns. They do not certify the compiler or generators.

## What must a checkpoint remember?

[Exact restricted probes and a counterexample for separate answers](PROBES.md)
identifies when adjacent bins may merge, and when two individually
indistinguishable records give opposite Force answers after conditioning.

## Relationship to the December 21 results

The [December 21 evidence](../blueprint-dec21/README.md) records 1,597
four-letter support records and 452,954 event comparisons. The exact
archived event list was unavailable for that reconstruction. The tests
here have their own explicit inputs and totals. The
[shared-stop example](../blueprint-dec21/GAPS.md) explains why a terminal
answer can omit information that must survive a reuse.

The earlier [full-cube and shared-product discussion](../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md)
concerns which joint answers can occur and the cost of computing several
outputs with shared operations. The four reachable two-site words here
show a complete support table in this tiny example. Even here an even
count can be positive. A count of parity cells measures neither product
gates nor the cost of arbitrary shared outputs. These checks establish
no general computational lower bound or separation of complexity classes.

[Replay instructions and scope](REPLAY.md)
