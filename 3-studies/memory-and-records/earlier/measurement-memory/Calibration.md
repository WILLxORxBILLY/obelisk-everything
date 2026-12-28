# The Joint Record Theorem

Take the [four-wire observation](Window.md), write $Py=i+t$ before each reading, and allow the within-cell write to contract toward any fixed $c\in[0,1]$. In place of $t$ use $c+\lambda(t-c)$. Put $A=3^d$ for the even gap $d$, $g=A\lambda$ and $\delta=(A-g)c$. The map between readings is

$$
y'=\left\{\frac{Ai+\delta+gt}{P}\right\}.
$$

The endpoint convention is the same as in [Window.md](Window.md). An update to the upper endpoint is reduced on the circle. The recovery target is the original direction **at the first reading**, before the write.

**For every nonzero gain at most $P$, all starting information survives in the combination of the report and the next exact state.** This property fails on the full circle at gain zero or any gain above $P$.

If two current readings agree, either both identify the same exact boundary or they put both inputs inside the same open cell. In the latter case the next exact states agree precisely if $g(t_1-t_2)\in P\mathbb Z$. At $0<g\le P$ this implies $t_1=t_2$. At $g=0$ the whole cell merges. At $g>P$ take two interior points separated by $P/g$ in the $t$ coordinate. This proves both directions.

The positive conclusion composes. Save each pre-write report and the exact state after the final transition. Unwind the last transition, then its predecessor, and so on. The argument still works when the gain and anchor at each step are chosen by a known policy from the reported past, including the current report, within the indicated positive gain range.

For any finite ensemble with any prior, write $S$ for the initial state, $W$ for the saved sequence and $Y$ for the final state. The deterministic map and the entropy chain rule give

$$
H(S)=H(W)+H(Y\mid W)+H(S\mid W,Y).
$$

In the injective range the last term vanishes for every prior. The two remaining quantities can change, while their sum stays fixed. At gain one the observations can remain unchanged forever for a whole interval of starts. The exact state still contains the missing distinction. Reading an exact real-valued state is an extra resource. This argument puts no bound on the physical cost of accessing it.

## The Aligned Grid Theorem

For $A\ge P$, choose $g=P$ and $\delta$ integral, for instance $c=\lfloor(A-P)/2\rfloor/(A-P)$ when $A>P$. The write then advances a known whole number of cells plus $Pt$. For each pair of successive observations

$$
\lfloor Pt\rfloor=(i'-Ai-\delta)\bmod P,\qquad t'=\{Pt\}.
$$

This reveals exactly the next base-$P$ digit, using terminating expansions at cuts. The actual four-wire observation can also reveal that the new position lies exactly on a cut. Given the first report and $n$ more, the largest remaining diameter, as a supremum, is

$$
\boxed{P^{-(n+1)}}
$$

in units of $\pi$. Every initial direction is determined by the complete infinite history. The first observation supplies the initial cell. Every further observation gives a digit. Open intervals of that width avoiding all earlier boundaries have common histories. Circular and lifted diameters agree inside the initial cell.

**Optimality.** No policy of the specified contracting affine form, even one responding to past reports, can do better in this worst-diameter criterion. Each positive-length prefix has at most $P$ positive-length child histories. To justify this for policies allowing zero gain, work on each fixed prefix. On the intervals realizing that prefix the exact state is piecewise affine with finitely many pieces. If all past gains are positive, all slopes are nonzero, and the next boundary preimages are finite. If a past gain was zero, the state from that step on is completely determined by the prefix, including on disjoint intervals, so that node has just one continuation. This gives at most $P^{n+1}$ positive-length histories in total. Their union has length one up to finitely many points. One has length at least $P^{-(n+1)}$, and diameter at least its length inside the first cell. This proves the bound.

For $P\ge4$, attainment after the very first transition in every initial interior cell forces $g=P$ and $\delta$ integral there. Indeed, inside any one first cell, each positive-length next-report set must have length $1/P$ in local coordinates to meet the lower bound. A set with length equal to its diameter fills an interval up to a null set. Thus the next report cuts the cell into exactly $P$ equal intervals, without any repeated label on separated pieces. Consecutive interior cuts of the affine map are spaced $1/g$ apart. Two consecutive cuts exist, forcing $g=P$. The first cut at $1/P$ then forces integral $\delta$. This does not constrain the rule on singleton boundary histories.

The underlying digit shift is familiar from [symbolic dynamics and the doubling map](https://u.math.biu.ac.il/~solomyb/TEACH/19/SYMDYN/Lec1.pdf#page=1). Here the calibration, the finite-depth lower bound and its dependence on admissible interventions follow from the displayed equations.

## The Half-Cell Theorem

Hold the clock, gain, binning and first observation fixed. Take $Q=9$, $P=18$, $A=81$ and $g=18$, so $\lambda=2/9$. Change only the contraction anchor.

* At $c=1/2$, the shift is $\delta=31.5$. Two interior residual coordinates $t=1/38$ and $37/38$ in the same first cell have identical reports forever. Their positions within each next cell are exchanged at every step. [Proof](Window.md#two-possible-starts-with-both-attained)
* At $c=31/63$, the shift is $\delta=31$. The same two starts differ at the second report and the entire real circle is observable in the infinite-history sense.

The change in the written direction is only $\pi/(2AP)=\pi/2916$ radians. After the advance it amounts to half an effective cell. No stored first reading changes. These are exact statements under the specified mathematical write. Stability under noise is a separate problem.

**Finite sampling caution.** On $18^3=5,832$ evenly spaced midpoint samples in a single cell, four reports distinguish every input for *both* anchors. This successful finite test misses the perpetually indistinguishable pair. The [check](clockwork.py) tests the alternating pair separately. This is why a passing grid alone is insufficient for the whole-circle claim.

## The Hidden Branches Theorem

For a centered write, take a positive odd integer $m=g\le A$. Given $n$ successive pre-write reports and the exact state after transition $n$, the largest possible number of compatible initial directions is precisely

$$
\left\lceil m/P\right\rceil^n .
$$

**Upper bound.** On any one open cell the lifted transition ranges over an interval of width $m$ in cell units. The possible preimages of a fixed next state in that interval correspond to values spaced $P$ apart. There are at most $\lceil m/P\rceil$ of them. A boundary report contributes at most one. Work backwards $n$ times.

**Attainment.** Use the centered coordinate $x=t-1/2$. The $m$ consecutive integers from $-(m-1)/2$ to $(m-1)/2$ include some residue modulo $P$ exactly $\lceil m/P\rceil$ times. At each step choose any of those integers $k_j$ in that residue class. Start with final residual zero, and work backwards by $x_j=(k_j+x_{j+1})/m$. All $x_j$ lie strictly inside $(-1/2,1/2)$. From a common initial cell all branch choices produce identical cell indices at every step because the residues agree. Their final states are identical. Their initial positions are different because the actual sequence of branch integers is deterministic. This proves equality.

At passive gain 81 and $P=18$, the integers $-36,-18,0,18,36$ suffice. Five transitions allow **3,125 starts** to have identical records and exactly the same final state, requiring 12 fixed backup bits on that ensemble. [Exact enumeration](clockwork.log)

These capacity statements take a maximum over starts. On the original eight-start example the passive trajectory instead remains injective at every time because of the selected denominator.
