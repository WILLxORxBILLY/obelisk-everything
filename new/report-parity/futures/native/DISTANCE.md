# One changed pair gives 608 failed crossings

Start with the [Volume](../../makers/native/VOLUME.md) table. Reverse the order of multiplication exactly when the two labels are 02 and 12, in either order, for either sign on each input. The ordinary products anticommute there, so the change negates eight signed products. Silent steps still hold the input fixed. This is a choice of table among the order-separating tables. The dictionary operations stay unchanged.

## Two examples

[Distance.obl](Distance.obl) compares $L=R_a(R_y x)$ with $R=R_{R_a y}(R_a x)$. Write $ij$ for $e_{ij}$. In both examples the original table has $R=L$.

| Vertices | $(x,y,a)$ | $L$ | $R$ after the switch | Changed step |
|---|---|---|---|---|
| 012 | $(01,02,12)$ | $-12$ | $+12$ | $R_a y$ |
| 0123 | $(02,03,12)$ | $+13$ | $-13$ | $R_a x$ |

The first example holds $R_y x$ fixed at the second step because its label is 12. The second holds $y$ fixed under $a$ because the labels 03 and 12 are disjoint.

## Why the actors cannot all be interchanged

The program computes the sign of $R_c^2(x)x^{-1}$ on the eight active labels for each of two actors. The seven silent rows contribute zero. The square of the 01 turn flips all eight active labels. The square of the 02 turn flips just six, since it returns the states over 01 and 12 to themselves. This holds for both signs of either actor. On the full 30-state set the two squares move **16 and 12 states**. A symmetry carrying one actor to the other would conjugate their turns and preserve these counts.

## Counting and scope

[DistanceRows.lean](DistanceRows.lean) represents signed states by ordered pairs of distinct vertices. It verifies the identification with the 30 different dictionary words, checks all 900 steps against actual word multiplication, and checks closure and the permutation property. Its signed count enumerates the two crossed results on every ordered triple. The square calculation includes both signs of the two actors.

The [Python replay](distance.py) independently builds all signed words from the five star generators. It checks them against the original Volume inputs and evaluates all 27,000 triples in both tables. The original has zero failures. The modified one has four failing label triples using exactly 012 and 24 for each of 0123, 0124 and 0125. All eight choices of input signs fail in each case, giving

$$8(4+3\cdot24)=608.$$

These counts verify attainment for this table. The universal lower bound requires the separate argument over all order-separating tables.

## Replay

Run with Lean 4.36 on PATH and the same kernel directory and executable as [Futures](FUTURES.md).

~~~sh
python3 -IB distance.py "$KERNEL" "$BINARY"
~~~

All 10 judgments in the [native receipt](Distance.json) passed. The [run log](distance.log) includes 10 individual reversal controls. Raw export exits 2 because StandardComplexity is unavailable. The [certificate](Distance.cert.lean) omits just its unused import. See the [certificate reports](Distance.lean.log) and [finite bridge reports](DistanceRows.lean.log).
