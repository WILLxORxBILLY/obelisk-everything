# 02A · The exact cost of reversible branching

## Interface

Take the finite deterministic **live** quotient from [the receiver](src/machine.rs), with $n$ reachable blocks. Every block may be initialized. Each supplied letter $a$ includes the actual input slot. On a block it determines legality, observed output, required command, occurrence weight and a partial successor $f_a$. The live quotient distinguishes states by these recursive signatures. A copy of a block can carry extra history, but all copies must implement the same legal forward interface. A run starts at a designated copy. For a reverse step the input letter is known. Only the current code and that step's receipt from $R\ge1$ possibilities are available. No inspection of older receipts, old commands or lost outputs is allowed. Undo is a partial decoder on the implemented image. It must reject unused combinations.

This is a history implementation, so different arrivals at the same raw state may have distinct codes. Requiring a single code per current raw state can make it impossible even on a finite path. If the caller needs reverse legality of each raw point, apply the separate two-way test in the report.

## Theorem and compiler

The exact feasible **capacities** are the positive integer vectors satisfying, for every letter and target,

$$
  \sum_{s:f_a(s)=t} c_s \le R c_t. \tag{1}
$$

A least vector exists whenever there is any finite solution. It minimizes every block simultaneously and hence the total number of reachable codes. No assumption about data probabilities is needed.

**Necessity.** Identical internal states must implement identical future live behavior, so each reachable internal state has a well-defined live block. Count them by block. On a fixed letter, all sources of $t$ have to fit injectively into pairs of destination copy and receipt. Otherwise the inverse fails. This gives (1), including sources with zero mass whenever they are legal.

**Sufficiency.** Order the source blocks separately for each $(a,t)$. Concatenate their copy intervals. From copy $i$ of $s$, let $k=P_{a,s}+i$ where $P$ sums preceding lengths. Send it to copy $\lfloor k/R\rfloor$ of $t$ and save $k\bmod R$. Emit the already prescribed output and command. By (1) it fits. To undo, form $k=Rj+d$, reject padding, locate the first right endpoint strictly above $k$, and subtract the corresponding prefix. This recovers both source block and index. Different letters can reuse the same space because the inverse is given the letter. This is one uniform online executor for arbitrarily many legal steps. It stores no table indexed by copy. Reserving a capacity need not fill every copy.

**Minimality.** Start with all ones. At each synchronous round replace $c_t$ by the maximum of itself and the ceilings of the incoming sums divided by $R$, separately for each letter. The sequence is nondecreasing, and by induction is bounded above by every feasible vector. If a finite solution exists, integer iteration reaches a fixed point and it is least. At that vector initialize copy zero of each block. If some copies were unreachable, deleting them would leave a smaller feasible vector by necessity. Thus all computed copies are reached. This least-count theorem imposes no canonical names on them.

**Deciding divergence.** The constraints have a finite solution iff the same inequalities over reals with $c_s\ge1$ are feasible. For the nontrivial direction minimize the sum on this polyhedron. A feasible sublevel is compact. An extreme point of the minimizing face is a vertex of the whole polyhedron with $n$ independent tight rows. Their entries and right sides are integers of absolute value at most $R$, even on self-loops. Cramer's rule and clearing the absolute determinant give a positive integer solution, since the transition inequalities are homogeneous. The determinant expansion bounds every scaled entry by $H=n!R^n$. Hence crossing $H$ proves impossibility. At most $n(H-1)$ strict rounds can remain inside the box. The reference implementation allows an earlier caller budget. Exhausting it returns `RoundBudget`, an inconclusive result. It never treats a timeout as impossibility. This bound is deliberately loose.

## Sharp reset family

There are $m$ distinct displays per stage and $m$ possible supplied letters. Letter $j$ sends every display to $j$ in the next stage. Displays include the public stage. Every stage can start with an arbitrary display and the last has no outgoing letter. This is a finite test interface. All transitions and commands are given.

At depth zero each display needs one copy. At depth $t+1$ each destination needs

$$
    C_{t+1}=\lceil m C_t/R\rceil .
$$

The upper and lower bounds coincide by (1). For $m=2,R=1$ each final display has $2^T$ necessary copies. For $m=2,R=2$ one copy suffices at every depth, at a cost of one saved bit per reversal. For $m=4,R=2$ one bit per step still leaves $2^T$ copies per final display. On the cyclic version with no terminal stage, summing (1) for the $m$ target letters gives $m\sum c\le R\sum c$. Thus finite live space exists exactly when $R\ge m$, achieved by one copy per display. External undo logs can still grow indefinitely.

The contrast with [fading schedules](SCHEDULE.md) is informative. Each supplied letter can independently consume the whole destination capacity. Different incoming sources for the **same** letter must compete. Starting with a single permitted schedule can therefore hide an unbounded cost of repeated resets.

## Cost and checks

For $E$ live transitions, $I$ rounds, and at most $B$ bits per intermediate index, one scan uses $O(n+E)$ additions, comparisons and divisions by a machine word. The additional final lookup construction uses $O(E\log(E+1))$ ordered-map operations. Precomputing the proof cap uses $n$ multiplications by word-sized factors, with $O(n\log(nR+1))$ bits in the result. Stored prefixes, ends and capacities use $O((n+E)B)$ bits plus the live machine, map keys, pointers and the scalar radix. Live dispatch has ordered-map lookup and $O(B)$ bit arithmetic for fixed word radix. Undo adds binary search through at most $n$ copy intervals, with worst-case $O(B\log(n+1))$ bit comparisons plus map lookups. The run carries a block index and one local copy index. It additionally needs the known input history for replay and up to $\lceil\log_2 R\rceil$ packed bits per saved receipt. The caller stores these. The timing harness also retains the test path for equality checks.

An acyclic live graph stabilizes in longest-path depth plus one scans. With word radix and finite explicit inputs this is polynomial **even when an expanded minimal machine is exponential**. General scan counts can be large. The cap argument is a termination proof, with no polynomial search guarantee.

- [Rust lift](src/machine.rs) and [reset harness](examples/lift.rs) exercise 36 layered cases up to depth 256 and cyclic controls for $2\le m\le5$. [Measured data](evidence/lift.csv) separate construction, whole forward path and whole reverse path. These are single timed runs with assertions and vector bookkeeping. Construction starts with the live quotient already compiled. Offset bits sum the binary lengths of the stored capacities, prefixes and exclusive ends.
- [Independent enumeration](tests/lift.rs) checks all 81 two-state two-letter partial maps at both radices 1 and 2 against exhaustive positive integer capacities through the proved cap. It checks valid and padding receipts and the budget outcome.
- [Lean](lean/Interval.lean) checks packing, disjoint intervals and recovery. The global inequalities, least-vector proof and determinant bound are proved here in prose.
