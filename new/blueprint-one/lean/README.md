# Lean controls for one extra live bit

[One.lean](One.lean) imports only Init. With Lean 4.36.0, run

```sh
set -o pipefail
lean -DwarningAsError=true One.lean | cmp - One.axioms.txt
```

The [34 axiom reports](One.axioms.txt) use only standard Lean axioms. All integer calculations use exact naturals or integers. Controller rows are lists of incoming labels for each target and Boolean input. An empty list contributes zero. All legal occurrences count even when assigned zero mass.

## Local consistency at small integer totals

`One.Local.depth_three` starts with consistent nonnegative integer tables of positive total at most $K$. For any family of forbidden patterns of length at most three, it proves that depth $3+\lfloor\log_2 K\rfloor$ suffices to extract a single Boolean assignment avoiding all forbidden patterns. The general `extraction` result allows arity $r$ and total below $2^{j+1}$ at depth $r+j$.

A table entry is indexed by a list of bit requests. For ordinary subset tables, ignore duplicate equal requests and assign contradictory lists zero. Consistency under projection gives the split equation on these lists, including queries of already fixed bits. Only the equations through the specified depth, permutation symmetry and zero counts on forbidden patterns are used. `pin` proves closure under conditioning, and `minority` selects a positive branch whose count is at most half the parent count. When no bit splits, `no_split` shows the determined bits have full count jointly on every queried pattern of their values up to the remaining depth. Thus every forbidden pattern differs from those values. This is an existence proof about a certificate. It introduces no native selection operation.

`paired_penalty` proves that $(-z\bmod M)+(z\bmod M)$ is zero at divisibility and exactly $M$ otherwise, for integer $z$ and positive integer $M$. The reduction of a given circuit to a family of consistent local tables is a separate mathematical obligation.

## Capacity, width and accelerated lower witnesses

* `meet`, `least` and `unique` prove that any minimum-total feasible vector is simultaneously least and unique when the summation list covers all labels. `scale_fit` and `multiple` prove that a nonempty feasible system also has distinct accepted allocations. A bare feasibility check cannot establish optimality.
* `width_iff`, `budget_iff`, `budget` and `factor_two` give exact thresholds for a globally packed index. If $L$ is a lower bound on the optimum and $U$ the total of a feasible candidate, $U\le 2\cdot 2^{\lceil\log_2 L\rceil}$ suffices for one extra bit. This includes $U\le 2L$.
* `fixed`, `monotone`, `subadditive`, `subscale` and `lower_step` handle the inflationary integer update that takes the maximum of the current coordinate and two incoming half-ceilings.
* A stage carries the lower bound $x+td$ to $y+te$ for $0\le t\le K$. Each output coordinate must exhibit the same incoming row or retained-coordinate inequality at the two endpoints. The integer half-ceiling comparison is exactly $2(y_i+te_i)\le 1+\sum_j(x_j+td_j)$ for the chosen row. `interpolate` proves that checking both endpoints suffices. `concatenate` joins stages. When one period carries $x+td$ to $x+(t+1)d$, `jump` certifies the lower vector at $K+1$ for any feasible allocation dominating $x$. This proof charges no native phase or action. It assumes a supplied valid template and makes no universal convergence-speed claim.

## Transient floor rounding and saturated sinks

For denominator $D>0$, `Guard.floor_row` proves that $2V_i\ge\sum_j V_j+D-1$ suffices after flooring every $V_j/D$. The target discards at most $2D-2$ numerator units, leaving a possible deficit strictly below one integer unit. `Guard.sharp` gives a failure at $D-2$ for every $D\ge 2$ with three unit inputs. `Guard.even_row` needs only the original inequality if the **rounded incoming sum** is even.

`Guard.floor_fit` combines these results for a masked slack LP with $V_i\ge D$ and extra numerator slack $D$ on guarded rows. The remaining rows must have independently verified even rounded loads. `Guard.discount` gives a sufficient comparison with $g_i=2c_i-b_i\ge1$ when

$$
  2b_i+\mathrm{guard}_{ia}\le
  \sum_{j\in S_{ia}} b_j + 2\left(2c_i-\sum_{j\in S_{ia}}c_j\right).
$$

`Guard.doubled_width` proves the width guarantee when $b=0$, all guarded rows are strict at the comparison allocation $c$, and the LP numerators are least on their denominator grid. Taking $c$ to be the integer optimum gives a conditional one-bit theorem. It does not decide whether the strictness hypothesis holds. `Sink.transport` proves that if all exterior demands grow by at most an integer factor $q\ge1$, the least multiplier on an already supplied primitive balance ray grows by at most that factor. Its proof allows the multiplier to cover any number of external rows.
