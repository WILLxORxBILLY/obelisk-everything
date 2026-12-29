# What the starting tests distinguish

An ordered tree has a **mask** recording the parity of its leaves at each named starting position. Its **row** gives the comparison answers against those positions. For start table $D$ the row is $u^T D$. The radical consists of masks with zero row. The Rust result field `coord` can already identify masks with the same row. The [Lean bridge](BeforeRows.lean) extracts the actual seed masks from the exported dictionary terms.

The unrestricted query `other` takes XOR. The positive closure starts with every seed and admits a product when the two inputs compare positively. At a silent pair `produce` returns zero as a placeholder. That return supplies no new item. The closure describes which constructions have witnesses. It imposes no order or selection on a run.

| Starting path | Masks | Rows | Reached masks | Reached rows |
|---|---:|---:|---:|---:|
| [A–B–C](Twins.obl) | 8 | 4 | 6 | 3 |
| [A–B–C–D](Path.obl) | 16 | 16 | 10 | 10 |
| [A–B–C–D–E–F](Line6.obl) | 64 | 64 | 21 | 21 |

## Three tests of the distinction

1. **Same row, different construction.** On three ports A and C agree, as do B and the positive construction $A*(B*C)$. In the second pair one is a leaf and the other is made. The two orders $A*B$ and $B*A$ even agree on their mask. The supplied C-parity and made columns refer to the six displayed trees. Lean checks those data, the legal constructors and the two orders. A later tree can have the mask of a seed without being a leaf. The query A+C is a nonzero mask in the radical and is absent from the positive closure.
2. **A new probe can reveal a difference.** Append D adjacent only to C. The old submatrix, masks and answers on old probes agree exactly with the three-port example. The answer at D equals C-parity on the six rows. Now A+C is visible to D alone, yet no positive construction reaches its row. Adding this probe is a change of input.
3. **Charge alone can miss the obstruction.** On each path the finite closure consists exactly of the nonempty consecutive intervals. The charge of a mask counts occupied sites plus occupied adjacent pairs modulo two, equivalently the parity of its occupied runs. The native programs compute it from the comparison columns. On four ports this picks out precisely the ten reached masks. On six, A+C+E has charge one and answers one at F alone. Its three runs keep it outside the checked list. Charge is a diagnostic here. No firing decision consults it.

For each path the bridge verifies a construction list from the seeds and tests every pair of listed masks for closure. Hence no further depth can add a mask. On the three-port example `legalTests` checks that agreement on all reached tests, including the seeds, is exactly row equality. It checks replacement on both sides of comparison, positive production and turn, also on the whole eight-mask cube. These are finite checks on the given tables. A chosen history reading can distinguish more, as in [the tree study](../HISTORY.md).

The [separate star experiment](STAR.md) distinguishes determination of a Boolean answer from its expression by a single XOR query.

## Minimality and controls

[before.py](before.py) independently enumerates **every labelled simple graph with at least one edge** on two through six ports. It closes each start by testing every unordered pair as the later mask is reached. The first nonzero radical mask occurs on three ports. The first missing nonzero comparison row occurs on four. Among connected starts, six is the first size missing a nonzero row represented by a charge-one mask. Charging refers to the mask because representatives need not share charge. The [log](before.log) includes all counts. Minimality here is an exhaustive Python result.

An isolated third seed already supplies the zero row. Two disjoint active pairs give six reachable nonzero rows out of fifteen because no cross-component pair fires.

## Sources and scope

- The original [F1–F22 specifications][spec] distinguish queries and pairing (F1–F8), Boolean operations (F9–F11), formulation, derivation and determination (F12–F17), and turns, crossings, traces and chosen future views (F18–F22). The checks use the archived [dictionary][dict].
- At [8132b39c][chain], steps 56, 59–61 and 81 already separate the fixed span, an added reader, charge and production. See [StartFixesPairs][span] and [Grown][grown]. Step 118 concerns readings satisfying carrying hypotheses. The native checks require no such hypotheses.
- [6bbd32eb][six] studies dependencies under specified commands and permissions. [351636c7][rank] locates loop displacements in a radical for a specified visible action. The present calculations use just the starting comparison tests and positive products.

## Replay

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u before.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u before.log -
```

The [shared runner](../../six/native/replay.py) checks 12, 13 and 6 native judgments respectively and rejects every single reversal at its changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The runner removes only that unused import, compares the stored bytes, and checks all three certificates and the bridge. Their 20, 27, 23 and 6 axiom reports have only standard dependencies or none.

[spec]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/8132b39cfe7a5cbd29a19d5d509f929279c00157/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec
[dict]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L205-L232
[chain]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md
[span]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/StartFixesPairs.lean
[grown]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/firing/Grown.lean
[six]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bbd32ebc81cd56094c8c0254668a35af5eada3d/new/open-exploration-20261228/dependence/README.md
[rank]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/351636c7c76e6db2618cad3bf2e1f4552727a48c/new/entropy-geometric-frontier-20261228/sweep/rank/README.md

[Seven old names and the new actor X](SEVEN.md) give an example where four questions are necessary even under adaptive access.
