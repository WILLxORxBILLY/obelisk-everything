# Report 22 · Depth obstruction

[Depth.lean](Depth.lean) proves nine statements in `Controller22.Depth`. The rank argument works over any field. The application uses binary columns on the attained states, with coordinatewise multiplication.

## Necessity and the exact converse

Let $V$ be a bank of columns and $D$ the span of the demands. Suppose $k$ slots $T_i$ cover $D$ together with $V$. If $\dim(V+D)-\dim V\ge k$, every slot must belong to $V+D$. Indeed $V+\langle T_i\rangle$ contains $V+D$ and has dimension at most $\dim V+k$, forcing equality. See `rank_cap`, `squeeze` and `individual`.

Write $T_i=b_i+\sum_j q_j L_{ij}\pmod V$ with **one shared assignment** $q$ across the slots. For every linear map $P$ killing $V+D$, coverage requires

$$P b_i+\sum_j q_j P L_{ij}=0 \qquad (\text{every }i).$$

This is `affine_required` followed by projection. In `reduced_obstruction`, if the stack $(P b_i)_i$ lies outside the span of the stacks $(P L_{ij})_i$ over $j$, coverage fails for every assignment. By `separator_iff` this inconsistency is equivalent to a linear functional vanishing on all the shift stacks with nonzero value on the base stack. The unprojected version `dual_obstruction` uses a family of functionals on the original columns.

The converse `cover_iff` uses $\ker P=V+D$, relative demand rank exactly $k$ and relative slot rank at least $k$ for the assignment being tested. With those hypotheses the equations suffice for coverage by $V$ and those slots. Dropping the last hypothesis permits all slots to vanish, satisfying the equations while failing any positive demand rank. Coverage speaks only about the indicated span. A relaxation granting extra bank columns provides a one-way test for a more restrictive executable model.

## Numerical interface

See [obstruction in proof.py](../proof.py) and [the stored certificates](../proof.json). Each of the four base columns is a square-free cubic on the four record bits. The shifts are grade functions. The bank includes all grade functions, their products with individual record bits and products of two distinct record bits times an affine grade function. In `cubic_translation` each term containing two or three shifts lies in the bank because it is a grade function times at most one record bit. The terms with one shift give the shared coefficient columns. The demand uses differences from the fifth offer in output columns 0–3, 8, 11 and 12 with zero-based indexing.

The projector reduces a column by the fixed echelon pivots of $V+D$. Each pivot step adds its row scaled by the current pivot coordinate, a linear operation over $\mathbb F_2$. Stacking four reduced 85-entry columns gives a 340-entry vector. The three chart checks report demand rank gain four and shift rank gains of one on appending the base stack. The code tests the dual values directly. Lean proves the general implications. Python constructs and checks the numerical instance.

## Replay

Use Lean 4.36.0 on PATH and point M to the built mathlib checkout pinned in [rebuild.log](rebuild.log). Run from this directory.

```sh
python3 -IB verify.py "$M" | diff -u rebuild.log -
```

The script recompiles in a temporary directory, compares the complete declaration log, checks dependencies and reimports the compiled module.
