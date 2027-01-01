# One more contrast, explained by six vertices

[Explore offline](index.html) · [Plate](plate.png) · [Raw inputs and derived counts](data.json) · [Capture proof](../README.md) · [Fifth turn](../../FiveTurns.obl)

The two initial selectors follow the original 44 signed histories. A selected four-tap cell lists every history in its fibre. Change the history to see all seven observations, the least repair and both emitted products. A turn acts on the **captured** register, not on a quota prefix. Each future question runs one word left to right and then asks the same sign. The selector lists one shortest word per distinct question. Appending an action may return a shorter equivalent word. The horizon bounds the lengths of these representatives. The rank comparison uses every question through the stated horizon.

## Why these particular counts occur

This is a finite proof for the measured turns. It gives a structural explanation independent of the matrix elimination. Use a six-vertex set with labels ★, 5, 13, 12, 14, 10. For XOR only give ★ the value zero. Assign edge $ij$ to cell $i\oplus j$. Every nonzero cell occurs exactly once, as shown by this list of endpoint pairs.

| First vertex | Remaining vertices in order | Corresponding cells |
|---|---|---|
| ★ | 5, 13, 12, 14, 10 | 5, 13, 12, 14, 10 |
| 5 | 13, 12, 14, 10 | 8, 9, 11, 15 |
| 13 | 12, 14, 10 | 1, 3, 7 |
| 12 | 14, 10 | 2, 6 |
| 14 | 10 | 4 |

Cell zero is fixed by every action and has zero sign. Direct substitution of the [four measured actions](../cell.json) and [fifth action](../../orbit.json) gives the following transpositions. [The verifier](build.py) checks every edge image and the sign pullback for every displayed word.

| Actor | Exchanged vertices |
|---|---|
| $p_0$ | 13 and 12 |
| $p_4$ | 12 and 14 |
| $p_5$ | 14 and 10 |
| $p_2$ | 5 and 13 |
| $p_0+p_5$ | ★ and 5 |

The first four swaps are the adjacent transpositions on the path $5,13,12,14,10$. The fifth extends this path at 5. Hence the two generated groups are respectively $S_5$ fixing ★ and $S_6$. The sign-1 edges form the square $5,13,12,14,5$ with pendants $13$–★ and $14$–$10$. Its automorphisms can swap the two degree-two vertices independently of the two degree-three vertices, with the leaves determined. There are four automorphisms, just two fixing ★. Orbit sizes are $120/2=60$ and $720/4=180$. No probability measure enters.

**Exact rank argument.** Take the binary vector space on the fifteen edges. A contrast is any future sign column XOR the original sign. The span of contrasts is group invariant since a permutation sends any contrast to the XOR of two orbit columns. Every column has even weight six. The ★-star has weight one on each of the 60 columns in the smaller orbit. Thus its contrasts have even weight separately on the five star edges and the ten internal edges, giving dimension at most $4+9=13$.

* Swapping 5 and 10 changes only edges $(13,5),(13,10)$. Conjugating the resulting contrast yields every pair of incident internal edges. Their XORs span the whole even internal space. Indeed one can connect any two edges by a path of incident edges and cancel the interior terms.
* Swapping 13 and 14 changes the two pendants and the two edges that replace them. Subtract the pair of changed internal edges, already available. The remaining two star edges and their conjugates generate the entire even star space.

The bound 13 is attained. Adjoining the original sign adds one dimension since the star has odd weight. Under the fifth turn the five star edges have weight two, so this contrast escapes the former span. All contrasts together now have dimension 14, the full even space. Both menus therefore have **ordinary rank 14**. Only one supplies rank 14 through **differences**. The 5-cell parity witness is also minimal. The orthogonal space to the old contrasts on the fifteen nonzero cells consists exactly of constants on each of the two edge sets. To pair to one with the original sign one must choose exactly one set, of size five or ten. Including cell zero cannot help.

## Scope and checks

The graph shows incidence alone. Position and distance of labels have no metric meaning. The upper triangle lists each edge once. Dark entries denote sign 1. History counts are exact integers. Colour does not encode count or likelihood. The atlas cannot establish a physical occurrence, prove a gate lower bound from a number of states, or recover a unique earlier history from four taps.

The page reads no external assets and can be embedded using `iframe.srcdoc`. [Build](build.py) joins [selected native readings](../cell.json), [Core decisions](../solver.json), [44 histories](../../../dynamic23/comparison.json), [Bristol wires](../build.json), [four-turn](../orbit.json) and [five-turn](../../orbit.json) columns. It reconstructs the graph, checks closure and compares both entire orbits against vertex permutations. [Receipt](build.log). [Render](render.py) checks 308 probe entries, 836 wire entries, every horizon, all 240 question displays, every appended generator, seven widths and standalone and embedded modes. [Receipt](render.log).

```sh
set -eo pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

Use the same Chromium and Playwright environment as [Report 23](../../../dynamic23/README.md). Browser pixels may vary with fonts or versions.
