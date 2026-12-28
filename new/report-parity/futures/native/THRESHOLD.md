# Seven watched gaps can miss every crossing error

[Threshold.obl](Threshold.obl) tests one example of the [lifted crossing](../Cross.lean). Start with [Volume](../../makers/native/VOLUME.md), where $e_{ji}=-e_{ij}$ and $e_{ij}e_{jk}=e_{ik}$ for distinct vertices. Keep silent turns fixed. On active pairs, negate the product exactly when its output edge is $r=01$. This selects another signed table by reversing the two anticommuting factors at those entries. The native word operations are unchanged.

Read the sign on 01 and on the six edges disjoint from it, and read zero elsewhere. These seven gaps are the nonzero part of the hyperplane $B(z,r)=0$. Their four-bit masks are taken from the first two wires. For $r$ the mask is $(1,1,1,0)$ in X-then-Z order, so the hyperplane equation is $x_1+z_1+z_2=0$.

## One missed discrepancy

Take $x=e_{02}$, $y=e_{03}$ and $a=e_{12}$. Compare $L=R_a(R_y x)$ and $R=R_{R_a y}(R_a x)$. The edges 03 and 12 are disjoint, so $R_a y=y$. Only $R_a x$ has output gap 01 among the active steps of this crossing.

| Table | $R_a x$ | $L$ | $R$ |
|---|---|---|---|
| Volume | $-e_{01}$ | $+e_{13}$ | $+e_{13}$ |
| Modified | $+e_{01}$ | $+e_{13}$ | $-e_{13}$ |

The sign difference on 13 is invisible. One more turn by $e_{03}$ sends the modified outputs to $-e_{01}$ and $+e_{01}$ respectively. The same readout now distinguishes them.

## Scope and replay

The native program checks the routed products, the order quotient for the silent pair and both readout comparisons. It compares a supplied column marking whether **any** crossing fails at each output gap against $B(z,r)$. The [replay](threshold.py) rebuilds that column from all 27,000 signed triples. The original table passes every crossing. In the modified table each of the eight gaps with $B(z,r)=1$ has 160 discrepancies, giving 1,280 in all. Every one can be exposed at 01 by one further turn, chosen using its output label.

The squared turn by 01 moves 16 signed readings, while that by 02 moves 12. These counts from the replay prevent conjugacy of the two turns. For a direct check on $e_{12}$ the native program obtains $-e_{12}$ and $+e_{12}$ respectively. This example witnesses the obstruction for one hyperplane. It does not prove the general spanning criterion.

Run with Lean 4.36 on PATH and the same kernel directory and executable as [Futures](FUTURES.md).

~~~sh
python3 -IB threshold.py "$KERNEL" "$BINARY"
~~~

The [receipt](Threshold.json) has 11 successful judgments. The [run log](threshold.log) includes all 11 individual reversal controls. The raw exporter exits 2 because StandardComplexity is unavailable. The [checked certificate](Threshold.cert.lean) omits just that unused import. Its [Lean log](Threshold.lean.log) contains 50 axiom reports.
