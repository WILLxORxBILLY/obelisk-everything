# The defect cannot hide at an edge

## Unrestricted Sparse A now costs at least 151

For the normalized fixed-roster problem of [21](../21/Deficit.md#model-and-theorem) we obtain
$$
 151\le m_{\mathrm{Sparse\,A}}\le169,\qquad B(12)\ge151.
$$
This also raises the lower bound on the [enumerated sparse stratum](../20/Twelve.md#the-sparse-upper-certificate). The upper bound is on the candidate. Denser rosters and the exact second term in the general asymptotics remain open.

The target is the common residual $rr^t$ on the eleven independent actors encoded by graph6 J?AA@AOU@I?, $r=1181$. The cumulative matrix for a word sends an initial guard $y$ to the result of starting at zero and repeatedly toggling actor $i$ on $y_i+B(e_i,x)=1$. Test all columns on one word. Assume a shortest solution of price at most 149, minimizing counts of $9,3,8,0,5,10$ lexicographically. The [rank parity law](../21/Fork.md#result) forces odd length. The central target permits rotation. [Checkpoint 22's completed join](../22/Splice.md#one-layer-farther) has $C_{129}=169$. Thus no gathered block on $0,1,3,4,6,8,9$ has length 20 or more. It would leave at most 129 outside, contradicting the join.

Use the [cyclic gathering lemma](../21/Fork.md#the-silent-interval-theorem) and [left strengthening](../22/Splice.md#a-nineteen-letter-dichotomy). There are at least ten nines. Each gap between successive occurrences of a listed actor contains at most one successor. Each nine gap contains a 1 or 4, at least two such letters if the three is missing (commute intervening sixes off the relevant side and braid otherwise). All these statements apply around the cut.

## Every defective word has a tight local test

Take five consecutive nines and six adjacent left groups on $1,4,6$, counting both boundary groups. Let $x,y,z$ be the numbers of interior threes, eights between the selected threes and zeros between the selected eights. With at most one zero they gather. The same holds for two zeros without an intervening five.

If $z=0$, grow at one end to the first $z=1$ or eight nines. Each step increases $z$ by at most one. At $p\ge6$ and one zero the total is at least
$$p+(p+1)+(p-1-x)+x+2+1=3p+3>19.$$
At eight with no zero even omitting the last three terms except $x$ gives 24. Thus $z=0$ is impossible.

If $z=1$ then $3\le x\le4,\ 2\le y\le x-1$. Count at least $6+(4-x)$ occurrences of 1 or 4. The total before sixes is at least 18. The [six-free subgroup table](../22/twins.txt) excludes five nines at both 18 and 19 by lexicographic minimality. Thus the tight block has exactly 19 letters, **one six, two eights**, and the minimum number of left neighbours.

There are exactly two types. Either one of four interior gaps omits its three, or one of three gaps between the four threes omits its eight. Each left group has one of 1 and 4 except the missing-three group which has two. For a canonical ordering put each three immediately after its nine, each selected eight after its preceding three, and the zero immediately after the first eight. Left groups stay between nines and at the boundaries. These swaps are legal since the chain interacts only at consecutive levels, the left groups commute with the right chain and six commutes with nine. Reinserting the one six in **all** slots includes every allowed relative order, even a split repeated pair.

## The sliding test

[Exact search](windows.cpp) runs the 121-bit recurrence inherited from [the correction code](../22/corr.cpp). Breadth first through depth 24 in the seven-letter subgroup stores the least tuple of length and counts $9,3,8,0$. Updating tied distances before the next layer suffices. The four count fields are base 64. All candidates have length 19, so no longer path is relevant. A lex-smaller local representation contradicts global minimality.

| Location of omission, from left | Trials | Lex-minimal trials | Distinct residuals |
|---|---:|---:|---:|
| Three at first gap | 2432 | 44 | 4 |
| Three at second gap | 2432 | 0 | 0 |
| Three at third gap | 2432 | 0 | 0 |
| Three at fourth gap | 2432 | 20 | 4 |
| Eight at any one of three gaps | 1216 each | 0 | 0 |

Counts are $19\cdot 2^7$ or $19\cdot 2^6$ per omission. Trial multiplicities depend on the chosen commuting order. [Eight actual survivors](windows.txt) prevent a one-window proof. A preliminary generator accidentally added a double at the last boundary on the first missing-eight case. The final version separates the types, asserts 18 letters and two eights before insertion, and includes every double and slot. No preliminary counts are used.

Slide any missing three to the **second** gap. The resulting window cannot have two zeros because $x\le3$. The exhaustive test excludes it. Hence every nine gap contains a three. Every omission of an eight likewise puts a five-nine window in an excluded type. With both levels full, a missing zero gives $z\le1$ with three eights, impossible by the tight count. With both zeros present, a missing five allows all $5+6+4+3+2=20$ letters to gather. Thus perfect alternation is forced through the five.

## The remaining global test

Use the [round normal form and suffix proof](../21/Fork.md#excluding-the-rigid-schedule). Rounds have shape $L_j\,9\,3\,8\,0\,5\,T_j$ with $T_j$ on $2,7,10$ reducible to at most four. Four nines and six chain letters always gather with five successive left groups, giving total left length at most **nine**. Each group has length at most four since 4 commutes with 1 and 6 and the latter generate a braid pair. Two fours within a five-group window are impossible. A four has neighbours of length at most two. Replace it by $6\,1\,4\,6$, moving the outer sixes across the adjacent nines to their neighbours. New lengths are at most three and different repairs cannot overlap. This extends the [earlier cap-eight repair](../22/Splice.md#the-four-letter-trap-and-the-last-search). Some group has length at least two since 6 is compulsory. Rotate it first.

There are 10 to 24 rounds by the six-call minimum. [Program](perfect.cpp) projects columns with masks $4,128,1024,32,1$, keeping cheapest prefixes for each joint state. It prunes only by two-column suffix lower bounds with and without the triangle stage. The first group requires length at least two. Later groups use the enlarged set containing all lengths one through three with a 1 or 4. A successful full word must pass. [Every completed run](perfect.txt) has terminal cost zero as the absent-target sentinel. Peak completed layer 12,008,779 at 19 rounds. [Positive target](positive.txt) planted at 80 is reached for 76. This proves exclusion through 149, hence 151 by parity.

Cost is exponential in general. Here the backward arrays store $4\cdot49\cdot2^{22}$ bytes, plus frontiers and live hash maps with 55-bit keys. The forward run took about 14 minutes on this host, one CPU thread. Its guard aborts above 30 million pre-triangle states, without trimming. No cap was reached. The upstream $C_{129}$ proof is a separate large dependency. At 151 the inherited cap is 21. A 20-letter two-zero block may then gather without a five. The one-six count no longer follows, so a longer perfect-round computation alone would not settle that budget. The immediate sufficient repair is a certified $C_{131}>151$ and the corresponding larger schedule exclusion.
