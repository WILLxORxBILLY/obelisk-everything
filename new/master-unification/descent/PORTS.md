# Projective calibration and live computing on the same five ports

[Formal bridge](Boundary.lean) · [Search](logic.py) · [Programs](data/Lines.obl) · [Exact counts](logs/logic.log)

## Projective realization and its missing coordinate

Give each of the ten positions a distinct rational t. A local line on positions u,v is the traceless matrix

    A(u,v) = [[u+v, −2], [2uv, −u−v]].

Its scalar square is (u−v)² and its fixed-direction polynomial at (1,t) is 2(t−u)(t−v). The direction at infinity is never fixed. Two distinct lines share exactly one fixed direction iff the native overlap is positive. By the v6 shared-port theorem this is equivalent to their commutator being nonzero with zero scalar square. Its kernel is the common direction. [Lean](Boundary.lean) instantiates the historical theorem on an arbitrary rational crossing. [spin.py](spin.py) checks all 400 comparisons with positions 0 through 9. Completing the triangle on a hit means replacing the two edges by their symmetric difference. The commutator is a witness of the shared port, not itself the third line.

One fixed projective calibration cannot respect all native turns. The ten local actors per cell generate S₅ on the positions. A projectivity preserving a five-set acts faithfully and preserves or reverses circular order, giving at most ten permutations. Thus a **labelled** five, modulo projective equivalence, requires at least 120/10=12 variants under native permutations. A regular five-set on the projective circle realizes the bound over ℝ by rotations and reflections. Over ℚ any nontrivial order-preserving rotation of this set would have order five. The squared trace divided by determinant of such a projectivity is (3±√5)/2 by the ratio of eigenvalues, impossible. Two symmetries are attained by 0,±1,±2 with reflection. This gives exactly 60 variants over ℚ. Independent calibration of the two blocks costs at least 144 or 3,600 variants over each unordered split. Choose the same shape on both blocks for exchange at no extra cost.

For **one common line** with ten distinct labelled positions and a partition into two unlabeled blocks the native permutation group has order 2·120². Independent permutations come from the edges and a native exchange exists. Over ℝ at most 20 symmetries preserve the ten-set, attained by a regular decagon partitioned alternately. Over ℚ the rotation subgroup has order dividing ten and contains no order-five element, so at most four symmetries survive. This is attained on

    {0, ±2, ±3}    and    {∞, ±1/2, ±1/3}

by negation and inversion. Exact minimum orbit sizes per split are therefore 1,440 and 7,200. These calculations charge sharp distinguishability of transported projective charts under relabelling. Quotienting the labels away, changing the physical field or supplying a reset changes the cost. A chart is additional structure even though the zero/nonzero commutator law is intrinsic.

## Exact logical gate costs

Use a charged edge to represent each bit. Fix a single two-edge code for all bits, read two live controls x,y without changing them, and update a single live target by one F18 turn per step. Each step takes either control or any of the ten installed edges of this same cell. Count all attempts including misses. At exit the target must again be in the designated code. No demand is made on unused states except the permutation already given by each turn.

| Code | NOT | CNOT | Toffoli |
|---|---:|---:|---:|
| Adjacent 39,34 | 1 | 7 | 11 |
| Disjoint 39,1 | 2 | 3 | 13 |

There are exactly two ordered pair orbits by the local S₅. In particular the better linear gate and the better nonlinear gate use different comparison types. The explicit eleven-turn word on adjacent edges is

    35 x 34 7 y 32 x 7 34 y 35.

The proof constructs each vertex as the eight simultaneous target values on the eight admitted triples. Compute its successors from the actual native 120 by 120 table. Every available instruction is an involution. Alternate complete breadth layers from the initial and requested tuples. The first intersecting balls give the minimum, since every shorter path would already have a midpoint in the previous balls. [Replay](logs/logic.log) records the two ball sizes, then re-enters the words in the Rust interpreter on all eight starts with correct and inverted comparison judgments. The checker additionally demands exact endpoint coordinates, since a coverage judgment alone need not distinguish a bit from its complement. Breadth search takes at most 10⁸ vertices and twelve updates of eight entries per vertex here. A general simultaneous gate table on b input bits can have an alphabet to the power 2ᵇ vertices. This is a synthesis cost. With routing and suitable ancillas supplied, gate-by-gate reversible circuit evaluation has constant overhead in this fixed contact grammar.

## The exact coherent interface

Two pure singular positions s,t in one cell have B(s,t)=1. Their signed operators square to +I and anticommute. Choose a basis of the + eigenspace of the first and transport it by the second. This makes them Z and X with a common spectator. Consequently their normalized sum is H. Up to the ordered sign convention it is a quarter-turn about the charged product followed by Z. This statement concerns the real data algebra. To act on the logical edge code one still needs an intertwining interface carrying **that same logical factor** and leaving the spectator independent, and a coherent lift of the live words.

Under those assumptions Toffoli and H give computational universality by [Shi's theorem](https://arxiv.org/abs/quant-ph/0205115), including real simulation of complex circuits with an extra real two-level factor. Compare the [Claude two-sector construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md). This conditional route uses a different operation contract. The comparison truth table alone permits dephasing, while conjugation by the charged rotations alone permutes signed word operators and cannot generate arbitrary rotations densely.

There is a precise cleanliness test. On a fixed ready environment, correct pure outputs on all eight basis starts force a dilation of the form |i⟩ ↦ |f(i)⟩|aᵢ⟩. Correct output also on the equal positive superposition forces every pairwise environment inner product to be one by comparing off-diagonal entries. Thus all aᵢ agree and every coherent input, even entangled with a spectator, is correct. A surviving copy of a variable hit passes the basis tests but fails the last test. To reuse the device the resulting environment must also admit the next call under the same guarantee.

Exact synthesis is a different matter. Any fixed finite word of basis permutations and unconditional H with clean computational ancillas has entries in ℤ divided by a common power of √2. It cannot contain both a unit and an entry of absolute value 1/√2. Thus exact controlled-H is impossible even up to a common phase. A supplied +1 eigenstate of H suffices catalytically. Route the data to H on the active branch and the catalyst to H otherwise, by two conditional swaps with one unconditional H between them. The catalyst returns on both branches and Fredkin reduces to CNOT, Toffoli, CNOT. A sharp H measurement with outcome correction by XZ can prepare this eigenstate if that measurement is supplied. A real mixer, coherent routing, preparation, stable return and occurrence are distinct dependencies.
