# Integer observations on the split graph

Use the split graph H of the [hidden-return theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md).
Each edge is a possible joint cell. The two sets of vertices carry the
supplied row and split-stop margins. This note assumes all nonnegative
**integer** tables on H with those margins are allowed and at least one
exists. Remove only edges that carry zero in every such table. In
particular, never remove a possible witness because its weight is zero.

## 1. The distinction that survives rounding

For one observed side of a legal continuation, let f(e) be the number of
witnesses contributed by one witness at cell e. This includes later filters,
empty menus and fresh draws. Write z for a fundamental cycle of H, with
alternating signs around its edges.

* The exact count is determined by the margins iff every alternating
  sum f·z is zero.
* Count parity is determined iff every such sum is even.
* The same exact-sum statement applies to integer mass when its own
  table ranges over the entire integer family with its own margins.
  Use the future mass multiplier instead of the witness multiplier.

Test every requested row. For a restricted list the criteria can succeed
even with many cycles. A forest always suffices. A single supported cycle
prevents full cell recovery because a row selecting one of its edges sees
an alternating sum of one.

**Proof.** Every difference preserves margins. Eliminating chords using
their fundamental cycles leaves a zero-margin table on a forest, hence
zero. With integer entries the chord coefficients are integers. This
proves sufficiency, including the parity statement.

For necessity there is a subtlety. A single cycle need not be the difference
between two feasible integer tables. For example, use all cells of a 3×3
table except the bottom right, with every margin one. The upper-left square
is a cycle. Its two opposing placements each occupy the first two rows
and columns, leaving only the forbidden cell for the last row. Neither
placement by itself extends to a feasible whole table.

For a cycle z choose one feasible integer witness table for each negative
edge, positive there. Add the chosen tables to get X. If m tables were
used, X has m times the given margins and Y = X + z is nonnegative
with the same enlarged margins. **Y decomposes into m feasible tables
with the original margins.** To see this, choose a subtable of Y with the
original margins and upper bounds Y. A fractional candidate is Y/m.
The usual bipartite source-to-row, row-to-column, column-to-sink network
with integer capacities admits an integral flow of the same required
total by flow integrality. The row-to-column capacities are the entries
of Y. Subtract this subtable and repeat, reducing m by one at every step.

Thus z is a difference of two sums of equally many feasible tables.
If every table had the same answer, both sums would give that same
multiple of the answer, exactly or modulo two. Hence f·z must vanish
at the requested precision. This proves necessity without assuming an
integer interior point. The lifting step from such batches is formalized
in [Integer.lean](lean/Integer.lean) as `cycle_test`. The existence and
decomposition arguments are written proofs.

## 2. Support uses feasible zeros

For the same f put S = {e | f(e) > 0}. A positive response is possible
iff S meets the retained graph, since every surviving edge has a witness.
A zero response is possible iff a feasible table remains when all of S
is deleted. This is exactly a feasibility test with the same margins.
The support bit is fixed iff these two possibilities do not both occur.
Test the two sides separately for Force. The four verdicts encode those
two bits bijectively, even when the conditioning event is empty.

On the full 2×2 unit-margin square the event “on the diagonal” has counts
0 and 2. Its parity never changes. Its support changes and its two Force
answers are opposite. Conversely on the full 3×3 unit-margin graph the
event comprising row zero together with cell (1,1) has count 1 or 2.
Both sides always have support, and parity changes. Cycle dimension alone
therefore cannot be interpreted as a number of missing Force bits.

## 3. Assumptions and replay

Fixed weights per cell, restrictions coupling count to mass, or a promised
finite list of records can shrink the family. If a criterion above fails
on the larger family, necessity must be checked on actual feasible
differences. Extra arbitrary linear observations do not automatically
give another transportation graph. The [general target test](graph/OBSERVABLE.md)
uses real interior perturbations under its own assumptions.

[integer.py](graph/integer.py) exhausts all edge masks on 2×2 and 3×3,
each with unit margins. It identifies supported edges from the complete
table list, checks alternating sums on all simple cycles, and tests zero
feasibility independently by the neighbor inequalities for a matching.
For 254 feasible input masks, all 126,576 event checks agree with direct
evaluation. Nine pairs of input mask and cycle on 3×3 cannot occur as one
feasible difference. The [raw totals](graph/integer.json) record whether
count, count parity, positive-side support, and Force are each constant
in that order. The complement count is determined by the total here.
Run `python3 -B graph/integer.py` from the study directory.
