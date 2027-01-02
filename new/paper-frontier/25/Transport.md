# The reduction to three candidate lengths

## The common mask and the 139 join

For [Sparse A](../21/Fork.md#result) write the eleven comparison rows as
$$ (288,576,1152,768,512,1025,2,1028,9,26,164). $$
The bit of actor zero is least significant. For guard $y$ start at $x=0$. Letter $i$ toggles bit $i$ iff $y_i+(\Gamma x)_i=1$. The displacement $X:y\mapsto x$ is linear. The missing sign direction requires $X=R=rr^t$, $r=1181$. This target is central for $X*Y=X+Y+Y\Gamma X$, reversal transposes and admissible lengths are odd. The panel in Checkpoint 21 witnesses that this direction is needed even on a live orbit. The [169 word](../20/trees.txt) supplies it on the whole domain. This is the normalized simple-call metric.

For the four guards $4,128,1024,32$ the alphabet $K=\{0,1,3,4,6,8,9\}$ fixes zero. Use [the completed join](../22/Splice.md) and [silent dominance](../24/Transport.md#silent-subgroup-dominance) to compute the shortest return admitting a contiguous $K$ factor with at most $b$ letters **outside** it. The result includes the price of the inside correction.

| Outside $b$ | Opposite meetings | Eligible pairs | Largest endpoint | Completed price |
|---|---:|---:|---:|---:|
| [137](join137.txt) | 1,465,902 | 32,699,924 | 40 | 169 |
| [139](join139.txt) | 2,408,583 | 75,974,608 | 48 | 169 |

[wave.cpp](wave.cpp) visited [764,120,477 compressed states](wave.txt) through radius 70. The [41-bit key](../21/Fork.md#a-four-column-distance) keeps the first mask and three live differences modulo the radical. Charge uniquely selects their lifts. The hash stores a reversible scramble using bucket, displacement and eleven high bits. The allowance excess is at most $139-126=13$ by projected distance. Probe and excess overflow abort. Sorted predecessor requests include stationary calls. The two runs clear duplicate tags between budgets.

[join.cpp](join.cpp) uses the same full matrix recurrence as Checkpoint 24. At opposite ends of an outside path cut into halves of at most $\lceil b/2\rceil$, the remaining correction is determined. In each allowance layer discard a lift only when a cheaper lift can be prefixed by a silent element to reproduce it within cost. This replacement persists under a common continuation. At the join, prefix corrections from the two halves are adjacent to the closing factor on the circle, and can be absorbed there. With strict descent this preserves the minimum. The final two columns of the logs are minimum total and minimum correction among retained pairs. The latter is not an unconditional correction lower bound.

Thus through 163 a shortest target word has **no gatherable silent factor of length 24 or more**. Such a factor would leave at most 139 outside. The cap is a consequence of the join, not a constraint on the original problem.

## Turning a local failure into a global search

Take the cyclic normal representative minimizing counts of $9,3,8,0,5,10,1$ lexicographically among shortest words. [The gap argument](../24/Transport.md#cyclic-normalization) gives at least ten nines and the left groups $L\in\{1,4,14,61,614\}$ before them. The [cap-23 screen](../24/Next.md) forces a three between nines, at least three hits among each four successive positions for an eight, and one zero between successive eights. Missing eights are separated by at least four positions.

Every two successive zeros have a five between them. Indeed consider the three eights bracketing the zeros. On consecutive positions this follows from entry 9 of the [five-nine table](../24/cap23.txt). Across one missing eight the three lie in four positions. Without a separating five the gathered length is at least $6+7+5+3+2=23$. Equality would require a six-free word with six nines, impossible by [the lexicographic table](../22/twins.txt). There cannot be more than one five by the gap rule. All these gathering arguments use the same cyclic word. In particular no claim is being made that the earlier single-five subgroup test rejected the missing eights.

[cases.py](cases.py) rejoins entries 6, 5, 4 of the cap table by exact overlap. It yields 48 eight-group strings. Reversal with each possible incoming six leaves [45](cases.json). In indices zero through seven the hole follows $L_2\,93$. In every case
$$
 L_1\in\{4,14\},\quad L_2\in\{1,14,61\},\quad L_3=614,
 \quad L_4\in\{14,614\},\quad L_5\in\{61,614\}.
$$
The strings in the atlas show only the nested interior letters. No triangle information is inferred from one of these strings.

Commute each right letter to just after its preceding occurrence on the parent chain. Equivalently, order the cyclic word using the successive two-letter projections along the chain. These fix every noncommuting pair between levels. Collect the triangle as in [Checkpoint 24](../24/Transport.md#exact-round-solver). Use a colon for actor ten in the machine words. Each round becomes $P\,93805\,T$, where
$$
 T\in\{\varnothing,\mathtt{:},\mathtt{2:},\mathtt{7:},\mathtt{27:},\mathtt{72:},\mathtt{272:}\}.
$$
An ordinary prefix $P$ is $L$. A defect consumes two nines and uses $P=L_2\,93\,614$. Since the holes are isolated this consumes all nines exactly once. Rotate to end in the four rounds with prefixes $L_1,L_2\,93\,614,L_4,L_5$. Their ordinary neighbours cannot belong to another defect by the spacing bound. Allow **all eight** prefixes at every earlier position. This is a superset, covering mixed and repeated defects. For a word with no holes use ordinary rounds throughout.

## State search and reconstruction

The [anchored solver](anchor.cpp) uses the above final four rounds. It tries four through 27 rounds since each costs at least six. The [perfect solver](perfect.cpp) starts at ten rounds. The forward table stores one virtual cost per 55-bit state, the five simultaneous masks on $4,128,1024,32,1$. Open addressing compares exact keys. Before growing a state, lower-bound its remainder cost by exact reverse distances on pairs of columns. The reverse recurrence first undoes all possible tails, then the fixed chain and the left prefix. Distances at 200 or above can be represented by infinity.

In addition to the first column paired with each other one, use the second column paired with the last three by swapping actors 2 and 7 in every mask. The goal and graph are invariant. The triangle menu is preserved in action and cost because $727=272$. Thus the new comparisons are legitimate even for a prescribed defect anchor. Minimum pair costs need not be jointly attainable. Only a failed lower bound eliminates a path.

For the perfect language use [the cyclic cut](../24/Cut.lean). Rotate $m$ rounds so that every suffix of $r$ rounds costs at most $\lfloor br/m\rfloor$ at total budget $b$. For a forward transition of cost $c$ leaving $r$ rounds set
$$
 p'=\max(p+c,b-\lfloor br/m\rfloor).
$$
By [Guard.allowance](Guard.lean), $p'+s\le b$ iff both the old bound with continuation $c+s$ and the new suffix bound hold. This operation is monotone in $p$. Minimum virtual prices therefore suffice. The anchored search cannot rotate again and uses actual prices.

Starting at the full 121-bit target, undo one complete round at a time. Keep a suffix only if the corresponding projected prefix minimum plus the suffix cost fits. Check the cyclic suffix bounds too when used. At a fixed depth the same full matrix with a cheaper admissible suffix dominates, since any common prefix still works and all crossing constraints become weaker. This recursion never requires that the chosen history actually use the cheapest projected prefix. At depth zero demand the full zero matrix. A projected terminal flag by itself proves nothing.

## Results before the final join

[Anchored 163](anchor163.txt) reaches projected targets at 18 and 19 rounds. [Perfect 163](perfect163.txt) reaches them at 19–22. Neither produces a single full return. Thus **all 45 missing-eight configurations and the perfect case are excluded through 163**. With [the ceiling and strict competitor gap](Ceiling.md),
$$
 \boxed{B(12)=m_A\in\{165,167,169\}.}
$$
All extremizers have the Sparse A comparison graph up to relabeling. The assertion is about the graph. It does not require every initial guard to have the same price.

[No-memo control](full159.txt) counts 6,256,000 and 39,168 actual projected histories at 20 and 21 rounds. The latter includes the illustrated false positive. [Lean](Guard.lean) checks all eleven columns and [Obelisk](Trial.obl) propagates all eleven rows. Both failure sets are $\{6,8,9\}$ in this example. The [unanchored mixed run](mixed159.txt) uses all eight choices even at the end. The [159](exact159.txt) and [161](exact161.txt) perfect controls omit the swapped pair bounds. The [projected run](round159.txt) is a deliberately weaker baseline.

[Perfect 167](perfect167.txt) excludes that entire schedule independently of any silent cap. The 139 join alone gives only cap 25 at 165 and cap 27 at 167. The larger caps admit different local lists. [The strengthened exclusion](Remaining.md) handles all 45 strings through 167 and reduces the larger caps to fixed residual targets. The [143 join](Join.md) eliminates both remaining shorter lengths and proves 169.
