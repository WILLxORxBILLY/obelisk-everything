# One observed difference

Start with a single kind of mark. Take a block of identical copies, with no marks distinguishing positions. Ask one fixed question. Assume just one result about its answers:
\[
                 \boxed{Q(2)\ne Q(4).}
\]
No answer to the one-copy or three-copy question is given.

## The Two and Four Theorem

**Three distinguishable records are necessary and sufficient.** If the only standalone readout is binary, two of those records must have the same reading. Some relevant distinction is therefore hidden from that reading.

The reuse rule is simple. If two blocks have the same record, putting one more copy beside either must give the same new record. The answer is determined by the record. The notation counts copies in a composite. It does not measure time.

Write \(s_i\) for the record of \(i\) copies. Examine the only three possible identifications among the first three.

| Try to identify | What reuse implies |
|---|---|
| \(s_1=s_2\) | \(s_2=s_3\) and then \(s_3=s_4\) |
| \(s_1=s_3\) | \(s_2=s_4\) directly |
| \(s_2=s_3\) | \(s_3=s_4\) |

Every row contradicts the one observation. To realize the bound use records \(1,2,3\), join by \(i\oplus j=\min(3,i+j)\), and let the question be true exactly at record 2. This join is associative and commutative. The records for one and three copies have the same answer. Placing one more mark beside each separates them.

**What was actually necessary?** For the lower bound it suffices that the same one-copy extension respects equality in those three cases. The answer test need only tell two copies from four. We can express the entire premise as four possible records \(a,b,c,d\), one difference \(b\ne d\), and three implications
\[
 a=b\Rightarrow b=c,\quad a=c\Rightarrow b=d,\quad b=c\Rightarrow c=d.
\]
Each implication is independently necessary in this local proof. Delete them in order and the respective two-record countermodels are \(0011,\ 0100,\ 0110\), writing the four labels consecutively. No full composition operation on records is needed for this obstruction. The attaining construction does supply one.

**Why count this as memory?** In any realization, the three blocks even have different profiles under the question with zero, one or two extra marks where needed. For lengths one and two, equality under all three extensions would give \(Q(1)=Q(2)=Q(3)=Q(4)\). For one and three use the one-copy extension. For two and three use zero and one. These are distinctions in possible observations. The lower bound does not count arbitrary labels added by a programmer.

The number three follows without limiting the answer alphabet. Only the conclusion that some record distinction is hidden requires a coarse readout. If every record is displayed in full, there need be no hidden information. Removing the observed difference allows one constant record. Allowing an unrecorded side input reporting the copy count abandons the reuse rule.

[Explore the three attempted mergers](copies.html) · [Lean certificate](Copies.lean)

## The Single Difference Theorem

Let \(p,d\ge1\). Keep only one observed inequality \(Q(p)\ne Q(p+d)\) for identical marks. Write \(\nu(d)\) for the least positive integer that does not divide \(d\). The minimum number of distinguishable records is exactly
\[
 \boxed{\displaystyle M(p,d)=\min\{p+1,\nu(d)\}.}
\]
It is the same minimum whether one asks for a consistent one-copy extension or a full associative, commutative scheme for joining arbitrary blocks. Only nonempty blocks are counted.

**Lower bound.** Write \(m\) for the displayed minimum. If two of the first \(m\) records coincide, say at \(i<j\), then \(i\le p\), and \(h=j-i<m\) divides \(d\). By reuse \(s_t=s_{t+h}\) for each \(t\ge i\) needed up to \(p+d\). Chain these equalities from \(p\) to \(p+d\). The answers would agree. The same argument works with equality of all available question profiles in place of literal record equality.

**Attainment.** A capped sum with cap \(p+1\) separates the two counts. Addition of residues modulo \(\nu(d)\) also separates them because the gap is nonzero modulo that number. In either case one binary test suffices. Choose the smaller construction. No intermediate answers had to be fitted.

To force a third record one needs \(p\ge2\) and an even gap. The earliest possible larger count is four, attained only by two versus four. With no given answers except a single binary disagreement, this is the smallest witness in the identical-copy model.

## The Unbounded Record Theorem

One binary difference can force **any prescribed finite minimum** \(m\ge2\). The smallest possible larger count for that minimum is
\[
 \boxed{m-1+\operatorname{lcm}(1,\ldots,m-1).}
\]
Indeed the formula above requires \(p\ge m-1\) and every integer below \(m\) to divide the gap. Take equality in both choices. The capped sum attains the bound even if \(m\) itself divides the chosen gap.

| Required records | Compare these copy counts | Least number of additional tags at a common binary reading |
|---:|---:|---:|
| 3 | 2 and 4 | 2 |
| 4 | 3 and 9 | 2 |
| 5 | 4 and 16 | 3 |
| 6 | 5 and 65 | 3 |
| 8 | 7 and 427 | 4 |
| 10 | 9 and 2529 | 5 |

The last column is the minimum size of a tag alphabet shared across two answer values when the answer itself is also stored. At least \(\lceil m/2\rceil\) records share an answer. The attaining records can be split as evenly as possible between two answers while separating the required two, then numbered within each answer class. This counts capacity, not a probability distribution or a physical storage cost.

This argument gives a precise sense in which the degrees of freedom can be derived from otherness. One witnessed difference, together with substitution into the same combination, rules out many possible identifications. It does not derive the witnessed difference or the availability of substitution from nothing.

