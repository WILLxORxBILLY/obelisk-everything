# Which cycles can a future question see?

Start from a supplied table on past reading $a$ and stop $k$. Both margins
are known. The original [split-graph theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md)
asks for the entire table. Here the receiver names a finite list of future
answers. Even one unrecovered cycle can be harmless for all of them.

## The test for a particular future

Work first with a single real nonnegative mass column $w$ on the edges.
The existing **joint** past code $c$ supplies bins at each $(k,c(a))$.
Use a constant code for margins alone. Discard cells forced to have mass
zero and take a feasible $w_*$ strictly positive on the remaining cells.
The family here contains all such nonnegative tables consistent with
the readings, including boundary tables. Call this family a fiber.
This reduction applies only to mass.

Let $Z$ have as columns the alternating $+1,-1$ fundamental cycles of the
graph joining $a$ to $(k,c(a))$. By the cited theorem all differences
preserving the existing readings lie in the span of $Z$. Every direction
in that span permits a small perturbation at $w_*$.

For a fixed continuation, evaluate each requested total separately on a
unit input at every cell. The resulting row $f$ gives the answer $fw$ by
[additivity](../../blueprint-dec21/RECORDS.md). For example, keep $C$,
then ask $Q$. With no further weights the two rows are the indicators
of $C\cap Q$ and $C\setminus Q$. Stack the requested rows as $F$.

* A cycle $z$ is invisible to these answers iff $Fz=0$. Each entry is
  the alternating sum of the corresponding row around that cycle.
* All answers follow from the readings iff $FZ=0$. Equivalently each row
  on the surviving edges has form $u_a+v_{k,c(a)}$. Such sums cancel on
  cycles. Conversely assign potentials along a spanning forest starting
  with one arbitrary value per component. Every chord equation then holds
  by its fundamental cycle.
* If only a normalized answer $Yw/Tw$ is requested and $Tw_*>0$, it is
  constant wherever defined on this fiber iff
  $((Tw_*)Y-(Yw_*)T)Z=0$, by cross multiplication and small perturbations.
  To report undefined cases as well, check whether a feasible table with
  $Tw=0$ also exists. If $T$ is nonnegative and $Tw_*=0$, every table
  here gives an undefined answer.

**Two by two.** With one witness per cell take masses
$((t,4-t),(4-t,t))$ in row order. Given $a=k$, ask $a=0$.
Both side masses equal $t$, so their ratio to the retained total is
$1/2$ for $t>0$ but undefined at zero. The witnesses on both sides
survive even there.

Now give every witness zero weight. Take **counts**
$((t,2-t),(2-t,t))$ for $t=0,1,2$. Given $a=0$, ask $k=0$.
The answers are forced false, Both, forced true. The endpoints even
agree on every cell's count parity. Count support determines Force,
including Neither if the condition retains nothing. Deleting zero-mass
cells would destroy that information.

## How much more must be measured?

For exact linear totals the least number of additional unrestricted real
linear scalars is

$$d=\operatorname{rank}(FZ).$$

Select $d$ target rows independent on the cycle space. Subtracting their
linear combinations from the other rows leaves quantities determined by
the existing readings. For necessity, a stack $R$ of extra measurement
rows must satisfy

$$\ker(RZ)\subseteq\ker(FZ).$$

Otherwise a small perturbation at $w_*$ preserves every measurement and
changes a requested answer. This condition is also sufficient by taking
differences. It gives an exact test for a **restricted menu**. Minimize the number
of legal settings whose stacked rows satisfy the inclusion. Even the
entire menu may fail. With separate reports, test combinations of cycles
too. Testing only which individual cycles survive can miss cancellation.

For deterministic adaptive tests with a fixed legal menu and fresh reads
of the same record, follow the transcript at $w_*$. Any offending
perturbation for that stack follows the identical transcript by induction.
Hence that very stack must suffice as a fixed list. Adaptation cannot
improve the exact worst case on this family. This argument includes
unrestricted linear measurements. It gives no lower bound for arbitrary
encodings of bounded integers.

For one extra **joint label** $b(a)$ read together with $c$, refine the
split graph by $(c,b)$. The least alphabet size is the smallest number
of past classes for $b$ such that every remaining cycle has zero
alternating sum for every target. The criterion follows by applying the
first test to the refined graph. A label with $q$ values may expose many
scalars. In the [prefix experiment](../../blueprint-probes/PROBES.md),
one binary setting gates a reuse and reads every site. Tail differences
recover all its stop bins using the known selected row sum. Starting with
margins, $q-1$ class settings suffice to realize a $q$-label histogram.
Separate bit marginals need not realize it.

Apply the linear test to count and mass separately. A paired read of an
event supplies two scalars. For the same cycle space and target rows
on both columns, $d$ paired linear reads suffice by the same basis.
They are necessary when mass can vary freely at fixed positive counts
and each read returns one scalar of each kind. For different allowed
supports, test the two inclusions separately. Integer records with a
finite promise need their own lower bounds.

### Stability for just these answers

Hold the input margins fixed, now allowing the joint bins $B$ to vary.
Use the support after eliminating cells forced zero by the margins alone.
In the cited theorem's augmented graph each split stop connects to its
original stop by a meter edge. For a signed simple cycle let $z$ be
its restriction to the table edges and $m$ its number of meter edges.
The best constant bounding $\|F(w-w')\|_1$ by a multiple of
$\|B-B'\|_1$ is

$$\max_{\text{cycles}}\frac{\|Fz\|_1}{m}.$$

Ignore zero over zero, take a positive number over zero as infinity
and an empty maximum as zero. In the theorem's circulation decomposition
the meter norms add exactly. For the target, the triangle inequality
suffices. A small multiple of a maximizing cycle at a positive table
attains the bound. Both norms use totals after tail differencing, with
all labels included, even a label computed by subtraction.

## Four pasts and two stops

Take full support, margins alone and $x_a=w_{a,1}$ for $a=0,1,2,3$.
Stop zero follows from each row total. For each past form the vector
$D_a=F_{:,a1}-F_{:,a0}$ of stop contrasts. The four-cycle on $a,a'$
changes answers by $D_a-D_{a'}$ per unit. Thus the scalar cost is the
dimension of the span of these differences. The joint label cost is the
number of distinct vectors $D_a$. Two pasts in one class admit the
exchange direction. Conversely, if their vectors agree throughout
each class, its measured stop-one sum suffices for that class.

| Requested mass totals | Scalars | Joint labels | Binary settings | Singleton settings | Threshold settings |
|---|---:|---:|---:|---:|---:|
| $x_0$ | 1 | 2 | 1 | 1 | 1 |
| $\sum_a a x_a$ | 1 | 4 | 2 | 3 | 3 |
| $x_2+x_3$ and $x_1+x_3$ | 2 | 4 | 2 | 3 | 3 |
| All cells | 3 | 4 | 3 | 3 | 3 |

The weighted answer uses supplied multipliers $a$. Twice the high-bit
answer plus the low-bit answer gives it. One binary gate has at most two
contrasts after scaling and adding a constant. Two singleton gates leave
two pasts together, and two thresholds leave an adjacent pair together.
Three of either kind suffice for all cells. Each binary setting supplies
one independent mass reading at most since there are two stops.

For any sufficient joint labeling here, the sharp constant is
$\max_{a,b}\|D_a-D_b\|_1/4$. Pair positive and negative changes
in class stop-one totals into equal transfers. A unit transfer costs
four bin units across both stops, and a single transfer between
maximizers suffices for equality. Thus the weighted answer has constant
$3/4$ and the two separate bit answers together have $1/2$ when measured
against the full joint histogram. The entire table has constant one.
Counting only the stop-one column halves its absolute error because the
inferred stop-zero column changes by the opposite amount.

Take every row total equal to four. The vectors $(3,1,1,3)$ and
$(1,3,3,1)$ both give four on each separate bit and agree on the weighted
answer. A future that keeps past zero and asks for stop one sees three
versus one. Repeating only the two bit settings cannot answer it.

## A promise that changes the adaptive cost

Give each past one unit-weight witness. Exactly one past $i$ has stop
one. The target is the entire table and the only legal settings test
$a\le j$ at stop one, $j=0,1,2$. Each returns two identical numbers
$[i\le j]$. A fixed list needs all three cuts since only cut $j$
distinguishes $j$ and $j+1$. Ask cut 1 first, then 0 on yes or 2 on no.
Two suffice and one binary answer cannot distinguish four records.
The real family with the same margins contains $x_a=1/4$ and still
needs three settings by the interior argument.

## Replay

From the parent directory run `python3 -B graph/check.py`. Use
`--emit` to print the recomputed [data](records.json). The [check](check.py)
compares direct event sums on 19 positive integer tables with exact
rational rank tests for all 256 events, 15 partitions and 128 menus of
the seven nonconstant gates up to complement. Of 3,840 joint cases
1,118 determine the answer. Of 32,768 separate cases 26,608 do.
It also checks the cost table, the stability constants on all 171 pairs
of sampled tables per partition and all five threshold trees after pruning
constant questions and stopping at singletons. These are finite checks
of the examples. The general arguments above are written proofs.
