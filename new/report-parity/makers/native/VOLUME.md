# The volume word on three real wires

[Volume.obl](Volume.obl) gives one explicit realization of the signed edges of the complete graph on six vertices. It uses the existing word operations. The input words, vertex order and orientation are choices in the experiment.

## From the two-wire reading to five generators

Take the six labels from [SixGaps](../../six/native/SixGaps.obl) in the order $LR,R,L,B,C,BC$. The gap between two vertices is their bitwise XOR. On the first two wires use the unsigned masks of the [q section](../../six/native/TwoLifts.obl) at that gap. Here $J=XZ$, so $J^2=-I$. A final $J$ changes the square sign. Append it when the original square is positive and append $I$ otherwise. On the five edges from vertex 0 this gives the following representatives.

| Star edge | Gap | First two wires | Final wire | Input word |
|---|---|---|---|---|
| 01 | L | JX | I | JXI |
| 02 | R | JZ | I | JZI |
| 03 | LRB | XI | J | XIJ |
| 04 | LRC | ZI | J | ZIJ |
| 05 | LRBC | JI | J | JJJ |

The order of the letters gives the wire order. Fix $g_0=I$, write $g_i=e_{0i}$ for the five words, and set $e_{ij}=g_i^{-1}g_j$. Then $e_{ij}e_{jk}=e_{ik}$. Once the negative squares are checked, $e_{ji}=-e_{ij}$. Taking $i<j$ fixes the 15 representatives. Their signs need not match the original two-wire section.

## What the program tests

For words $u,v$ the order test forms $(uv)(vu)^{-1}$. It reads the sign of the quotient, where bit 1 on a scalar means $-I$. The [generated Lean certificate](Volume.cert.lean) also checks the masks and phase of the named words. This matters because the sign by itself cannot distinguish $I$ from $IIJ$.

* All ten star order quotients are $-I$.
* The ordered product $\Omega=g_1g_2g_3g_4g_5$ equals $IIJ$. Swapping the first two factors negates it. Its square is $-I$, and it commutes with each star generator.
* All 15 edges, including the five generators, square to $-I$. Every complementary representative $\Omega e_{ij}$ squares to $+I$. The two lifts agree on the first two unsigned wires.

In the five-generator product, moving one generator past the other four gives four sign changes. Squaring the product gives ten exchanges and five negative squares. This explains both commutation and the negative volume square. Multiplication by the central volume therefore reverses a square without changing order quotients.

## Replay and scope

With Lean 4.36 on PATH, use the same kernel directory and executable as the [six-point replay](../../six/native/replay.py).

~~~sh
python3 -IB replay_volume.py "$KERNEL" "$BINARY"
~~~

The [replay](replay_volume.py) checks the [native receipt](Volume.json) byte for byte. Each of 48 single judgment reversals fails at exactly the changed index. The raw exporter exits 2 because StandardComplexity is unavailable. The replay omits only its unused import and checks the resulting certificate with Lean. The [Lean log](Volume.lean.log) contains 177 axiom reports.

The additional Python checks represent each word by its signed action on the eight basis vectors of three wires. They verify all 120 orders of the five generators, all 120 oriented triangles, and all 105 pairs of distinct edges. Two edges anticommute precisely when they share a vertex. The 64 generated words have center $\{\pm I,\pm\Omega\}$, and each of the 15 remaining cosets has the four representatives $\pm e_{ij},\pm\Omega e_{ij}$. Both lifts project to the unsigned q word at the corresponding gap. These enumeration results belong to the [replay log](replay_volume.log). The native judgments concern the explicit word calculations above.
