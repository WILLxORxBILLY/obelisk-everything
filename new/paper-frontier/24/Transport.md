# A compressed correction search and a longer exclusion

## Result and reduction

Continue the normalized simple-call problem from [Checkpoint 23](../23/Transport.md), roster J?AA@AOU@I? with 11 independent actors, guard update $x\gets x+e_i(y_i+B(e_i,x))$ and common target $R=rr^t$, $r=1181$. A projected equality on a few columns is necessary. The target itself requires **every column simultaneously**. It is central and involutive under the chronological product $X*Y=X+Y+Y\Gamma X$. Reversal transposes the displacement. These statements, the odd length and the trace obstruction use [the earlier reduction](../21/Fork.md#result). In particular a lower bound here gives the same lower bound on $B(12)$.

The [completed-join theorem](../22/Splice.md) prices the best word with a contiguous silent-alphabet factor whose outside length is at most $b$. Silent means on the seven actors $0,1,3,4,6,8,9$ fixing the four initial test columns. The inherited $C_{129}=169$ and new **$C_{131}=169$** imply that a shortest solution of length at most 151 or 153 respectively can have no gathered silent factor longer than **21**. We prove a single schedule reduction for this cap. It does not assume a tree, fixed number of passes or periodicity.

## Cyclic normalization

Choose a shortest representative lexicographically minimizing the counts of $9,3,8,0,5,10,1$. Apply the [cyclic gap rule](../21/Fork.md#the-silent-interval-theorem). It depends only on the earlier counts. There are at least ten nines. Between consecutive nines there is at most one three and at least one 1 or 4. If the three is missing at least two occurrences of 1 or 4 are needed or the flanking nines braid down. The chain continues from 3 to 8 to 0 to 5 to 10, with at most one successor per gap. The triangle actors 2 and 7 commute with everything outside the triangle.

In a nine gap there is at most one 4, by commuting and cancelling. Between two consecutive ones in the gap the only relevant letter is 6. Two sixes there cancel. A single one gives the braid $161=616$, reducing the last minimized count. Thus there is at most one 1. Globally a six commutes across everything except a one. Move it to immediately before the next one cyclically. No two can meet by minimality, and 1 occurs because otherwise the compulsory 6 could occur at most once and would be an isolated nonidentity block, incompatible with the rank-one target on all guards. Alternatively use [the omission test](../21/Fork.md#the-silent-interval-theorem). The normalized left groups, before their nines, are therefore
$$1,\quad4,\quad14,\quad61,\quad614.$$
Missing a three forces $14$ or $614$.

## The 21-letter test

Gather five successive nines, their six adjacent normalized left groups and the nested interior threes, eights and zeros with counts $x,y,z$. The [gathering proof](../21/Fork.md#the-silent-interval-theorem) lets all fives leave if $z\le1$ or if two zeros have no intervening five. With $z=0$ extend at one end until one zero or eight nines, without skipping a zero count. For $p\ge6$ with one zero the base length before any six is at least
$$ p+(p+1)+(p-1-x)+x+2+1=3p+3\ge21.$$
At eight with no zero even dropping the eights and zero gives 24. Equality at 21 with no six contradicts the [six-free lexicographic table](../22/twins.txt) whose maximum is four nines. Hence every five-nine window has a zero.

A missing three inside forces $(x,y,z)=(3,2,1)$. Four threes with a missing eight force $(4,2,1)$. The remaining defects are $(4,3,1)$ and $(4,3,2)$ without a separating five. Enumerate all left groups above and place each right letter immediately after its predecessor, by commuting the unrelated letters. The full residual breadth-first search [cap.cpp](cap.cpp) stores least counts of 9,3,8,0,1 among shortest paths in the silent subgroup. All candidate lengths are at most 21, all count fields radix 32. Local shortening or a lower tuple contradicts the chosen global word. The inserted 1 criterion follows the unchanged counts of 5 and 10 because neither occurs in the replacement.

| Omitted | Distinct surviving residuals by position |
|---|---|
| Three | 47, 0, 0, 49 |
| Eight | 2, 0, 2 |
| Zero | 0, 0 |
| Separating five | 0 |

[All surviving trials](cap.txt). Move any missing three to an interior gap, and after excluding those move any missing eight to the middle. Both contradict the table. It is then impossible to omit a zero or a five. The [23-letter control](cap23.txt) has 22 distinct middle missing-eight residuals. An analogous inference at that cap would fail.

## Exact round solver

We have perfect alternation through the five. Apply the [round decomposition](../21/Fork.md#excluding-the-rigid-schedule), with each round $L\,9\,3\,8\,0\,5\,T$. In successive five gaps there is at most one actor 10. Move all 2 and 7 letters to immediately before their next 10. Between tens they reduce to the six words of the two-generator braid pair. Thus
$$T\in\{\varnothing,10,2\,10,7\,10,2\,7\,10,7\,2\,10,2\,7\,2\,10\}.$$
Rotate to a first left group containing compulsory 6. This leaves 35 ordinary transition choices. The independently retained suffix lower bounds allow the larger old left and triangle menus. Computed in reverse on four pairs of guards they can only underestimate the remaining price. Cost truncation at 200 is safely above the test budgets.

[Compact solver](compact.cpp) retains the cheapest price per 55-bit joint state on columns $4,128,1024,32,1$ at each completed round. The nine remaining high bits store cost plus one. Hash collisions are resolved against exact keys. Rehashing never discards a state. There are at most $\lfloor m/6\rfloor$ rounds for budget $m$. The [151 run](compact.txt) and [153 run](compact153.txt) exclude all 10 through 25 rounds. A [planted 85-call positive control](positive.txt) checks the same transition path. This gives **$155\le m_A\le169$** before using any larger searches. The upper bound is the [full 169 witness](../20/trees.txt), not a universal ceiling on arbitrary rosters.

## Sharing prefixes across all meetings

The earlier per-meeting recursion repeatedly solved the same allowance problem. A direct extension was stopped during recomputation. The replacement [wave.cpp](wave.cpp) builds the entire projected ball to radius 66 in 32 bits per hash slot. Mix the 41-bit key by invertible XOR shifts and odd multiplication modulo $2^{41}$. Use the lower 30 bits as home and store the upper 11 bits plus linear-probe displacement, distance plus one and an allowance tag. Equality of home and high bits recovers the full key. Displacement and allowance overflow abort. The larger variant [wider.cpp](wider.cpp) reserves one more bit for allowance and one less for displacement.

For each opposite pair $x,x+R$ in the ball, seed demands at allowances $\min(\lceil b/2\rceil,b-d_{\rm opposite})$. Omit pairs over budget. From demand $(x,a)$ request each predecessor at $a-1$ whose projected distance is small enough, including stationary moves. Merge identical requests. The tags are only for duplicate suppression. Sorted distinct frontiers are written at every layer. [Recorded wave](wave.txt).

Reverse the order. For each requested state store all full lifts of cost at most its allowance, appending one letter to every predecessor lift. Seed zero at every requested allowance at zero. Deduplicate by **full 121-bit displacement** at minimum price. Keep only successive layers plus demanded endpoints. This is the exact [unpruned recurrence](layers.cpp). It joins 205,920 meetings and 124,300,368 eligible lift pairs, finding minimum 169 and smallest silent correction 38. [Log](layers.txt).

## Silent subgroup dominance

For fixed projected node and allowance define a lift $Y$ of cost $s$ to be dominated if another lift $Z$ of cost $t<s$ satisfies
$$t+\ell_K(Y*Z^t)\le s.$$
The correction $H=Y*Z^t$ is silent because the endpoints agree. Thus $Y=H*Z$. Prepending $H$ to $Z$ costs at most the discarded price. Under an arbitrary common suffix $A$, $Y*A=H*(Z*A)$, so the same domination persists. At the final opposite meeting the silent prefix is cyclically contiguous with the closing silent correction. For the reversed half its inverse is already adjacent. Absorbing both corrections cannot raise total cost or increase the outside budget. Repeated replacement terminates by strict reduction of the retained outside price. This proves equality of the minima for any group word metric with such a silent subgroup and the central return setup. It does not preserve all words or the separate minimum correction statistic.

[Pruned recurrence](front.cpp) sorts by cost before testing dominance. It retained at most 18 lifts per state at the final meeting versus 1,208 before. The [131 replay](front131.txt) reaches the same minimum after just 985,256 eligible joins. This is a reduction of more than 126 times in that count. Each undominated frontier can still be large. No polynomial-time bound follows.

## The full obstruction through 155

The [wider wave](wider.txt) visited 478,868,133 projected nodes through radius 67. We recovered [the 129 control](control129.txt), including the old 5,686,616 joins and minimum correction 40, from this larger ball. At 133 the [dominance search](front133.txt) uses 491,818 meetings, 3,904,976 eligible joins, at most 26 lifts at a meeting endpoint, and returns **$C_{133}=169$**. Thus at length at most 155 the same 21-letter cap still holds.

The five-column target now **passes**, so the previous decision procedure alone fails. [Full lifting](lift.cpp) retains all successive tables of cheapest projected prefix prices. Start from the projected target and undo every possible last round. Continue recursively if the cheapest price at the previous layer plus the entire chosen suffix fits the budget. A feasible history survives because its own prefix bounds that minimum from above, and earlier suffix pruning used lower bounds. In particular this enumerates even histories with noncheapest prefixes. The check at layer zero forces the actual starting state. For each leaf, replay all eleven columns on that one word.

[10 to 18 rounds](early155.txt) give no projected solution. [19 to 26](lift155.txt) give **4,096 histories**, all at nineteen rounds and none successful. The first witness fails on precisely columns 1, 6, 8 and 9 indexed from zero, mask 834. Its actual residual columns are independently computed in [Python](delay.py) and [Lean](Guard.lean). Thus by odd parity
$$157\le m_{\mathrm{Sparse\,A}}\le169,\qquad B(12)\ge157.$$
This last bound permits all words on the example. The [sparse ceiling](../20/Twelve.md#the-sparse-upper-certificate) has a different quantifier. Even a matching lower bound on this example would still need an upper argument on the uncovered rosters to close the entire maximum.

The 133 wave took about 403 seconds in this workspace, the pruned join 142 seconds and the 19–26 lift run 370 seconds. The ball alone reserves 4 GiB plus the two queues and requests. These searches use ordinary RAM, storage and processor time. No group lookup, acquisition or preparation is made free in a physical experiment by this compression.

## Cutting at a minimum excludes 157

The [radius-68 ball](wide135.txt) contains 560,890,033 states. For the [135 join](front135.txt) the largest retained list at a meeting endpoint was 30. Of 908,036 meetings, the eligible pairs totalled 12,319,302. The minimum is **$C_{135}=169$**. So any shortest solution through 157 again has silent cap 21.

[The fast solver](fast.cpp) uses the same dominance proof. To compute $X*Y^t$, start with $X$. For each $j$, spread row $j$ of $Y$ into the low bits of eleven separate fields and multiply by the eleven-bit row $e_j^t+(\Gamma X)_j$. No fields overlap, so this computes the binary outer product exactly. XOR these terms. At opposite meetings add $R$ by XOR. The checks for one allowance layer read an immutable previous layer. The solver also reproduces the entire 131 dominance log. The larger wave took 546 seconds and the three-thread join 63 seconds here.

For $m$ rounds of costs $c_i$ and budget $b$, assign integer weights $m c_i-b$. Their total is nonpositive. Cut after a minimum partial sum. Every suffix after rotation has nonpositive weight, by subtracting prefix sums on either side of the cut. [Cut.rotate](Cut.lean) proves this for arbitrary integer lists. Rotation preserves the target. Drop the first-six restriction and allow every initial group. At a boundary with $r$ rounds remaining impose both the usual total bound and a suffix allowance $\lfloor br/m\rfloor$. The minimum stored prefix price is only a lower bound. During backwards enumeration require the actual suffix at each boundary to obey its own allowance. Thus no admissible rotated history can disappear from the tables or the enumeration.

[cycle.cpp](cycle.cpp) runs all 10–26 rounds at 157 in about 537 seconds. The [record](cycle157.txt) shows positive projected terminal flags for 19, 20 and 21 rounds. In all three cases there are **zero** histories satisfying the actual cyclic suffix constraints. This is consistent with the earlier 4,096 paths because a projected equality alone is not preserved by rotation. Only the full return is central. The largest layer stored 32,724,893 projected states. With the odd parity law we obtain
$$
 \boxed{159\le m_{\mathrm{Sparse\,A}}\le169,\qquad B(12)\ge159.}
$$
The remaining lengths below 169 are 159, 161, 163, 165 and 167. At 159 the current join only forces cap 23. [Further local analysis](Next.md) eliminates the missing-zero obstruction but leaves missing eights. No conclusion on the exact maximum follows.
