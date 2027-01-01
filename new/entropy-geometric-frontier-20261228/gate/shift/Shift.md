# A shared shift can save an actual comparison

The [joint causal read theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/57e822f004e8bfb68fc46c4157bc0aea56cf96c6/new/joint-acquisition-frontier/JOINT-CAUSAL-READ-PRICE-20270101.md) treats the 16 histories whose first four successes use distinct actors. Here retain its known installed bank, immutable actors, numerical shift promise and trusted comparison cuts, and drop that distinctness receipt. The truth test is zero shift. On truth require additionally the relative sign of the word, or the whole ordered word. On falsehood reject without any further obligation. A fixed panel schedules its reads before seeing answers. Each scalar comparison of two current occupied slots costs one read. The test does not see a round label identifying the actor. No shift verification from the installation itself is available. Prepared layouts enter at the prepared target. We keep the original target, preparation and refusal in each layout, unlike the redesign in the [restore frontier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/57e822f004e8bfb68fc46c4157bc0aea56cf96c6/new/joint-acquisition-frontier/JOINT-RESTORE-PARETO-20270101.md).

## Exact fixed prices on the 270 installed layouts

| Layouts | Membership with sign | Membership with word |
|---:|---:|---:|
| 3 | 7 | 10 |
| 241 | 9 | 10 |
| 26 | 9 | 11 |

Use the three non-target residents outside $H$. For each take its four-bit comparison mask against $A,B,C,D$ with $A$ least significant, replacing it by the smaller of itself and its complement. Let $M$ be the resulting set. On these layouts sign costs 7 precisely if $5\in M$ and $M$ meets $\{3,6\}$. Word costs 10 precisely if $M$ meets $\{2,5,7\}$ or contains both 1 and 4. These are finite classifications of the installed set, without extrapolation to arbitrary banks.

The [unshifted fixed prices](../Access.md) plus three bare verification reads give the sign price throughout. For word they overcharge by one on exactly 241 layouts. In particular outer triples 000 and 002 have the same unshifted menu and different joint prices. On 002 use one stationary comparison to an actor for each zero-mask outer. Read the mask-2 outer against the target at cuts 3 and 5. Add six pure (cut, mask) reads $(1,1),(2,7),(4,1),(4,4),(6,7),(7,1)$. The two mask-2 replies give a time difference cancelling their common shift bit. Together with the pure replies this identifies the word. Substituting that word into one of those two replies recovers the shift bit. This uses ten readings and every one is necessary. The shift binds observations across time.

## Reduction and lower bound

Write the ordinary target as $x_k$ and the common added grade as $u\in W^\perp$, with $W=\langle H\rangle$. Four successes, possibly repeated, toggle the comparison with the distinct refused actor $E$ four times. Since $B(E,x_0)=0$, refusal is exactly $B(u,x_0)=0$. Then $B(u,x_k)=0$ for all $k$. At cut $k$ the shifted target is $x_k+(k\bmod2)u$. Every target comparison with a shifted actor gives the original result, by orthogonality and alternation. Hence all 44 legal words and only those words occur in the promise set for each of the eight shifts. The three outer values $r_i$ give independent coordinates $s_i=B(r_i,u)$ on this residual space. Indeed the bank spans, so vanishing against the actors, $x_0$ and these three residents forces $u=0$. Nondegeneracy and $\dim W=4$ in dimension eight give the three residual dimensions because $x_0\notin W$.

Strip known constants, including the mask complement correction from the known parity of the cut. Write $p_{kh}(w)=h\cdot v_k(w)$ for the four-bit target chart in [routes.json](../routes.json). All occupied-pair observations reduce to constants and

* pure reads $p_{kh}$ from masks $1,2,4,7$ at all interior cuts and all outer masks at even interior cuts,
* group $i$ reads $s_i$ from comparing the corresponding outside resident to a stationary actor, and $s_i+p_{k h_i}$ from that resident against the target at odd cuts.

Indeed actor pairs and outer pairs are constant, the fifth refusal repeats cut 4, and the two endpoints give no further target information. The letter $E$ has all-ones mask, constant on the cut. No arbitrary linear forms are added.

**Fixed-panel consequence.** A successful panel necessarily determines every shift and the requested word statistic on every shifted word. To see this, translate two equal responses by the first world's shift. All group replies translate by the same corresponding bit on both sides. The first translated world is true, so the second must be true with the same statistic. This argument needs the product promise and a common fixed panel. It does not assume that the reader was required to report any false-case details.

Every group must have a read because otherwise the same word with only that bit changed passes. Enumerate nonempty subsets of its five possible reads, indexing the stationary one by 0. A lone mixed read can be replaced by the stationary one. In fact a collision upon replacement has equal shift bit there, and in the original could be reproduced by adjusting the second world's bit to compensate for the word difference. The preceding consequence then forces equal statistics and all other bits equal. Zero-mask duplicates may be removed. With a stationary read present, mixed reads of masks $1,2,4,7$ can instead be taken pure at the same price by XOR with that stationary answer. These reductions preserve at least one optimum.

For a selected group, choose its first read as pivot. For a pair of words let $d_i$ be the difference of their pivot history terms, zero for a stationary pivot. An equal transcript is possible in that group iff all selected history differences equal $d_i$. Its required shift difference is then exactly $d_i$. Across all three groups keep only pairs passing that constancy test in each group. A surviving pair must be separated by pure probes iff the requested statistic differs **or** some $d_i=1$. Necessity uses the first world true and the second shifted by $d$. Sufficiency follows because all surviving collisions then have identical shifts and statistic. Taking only opposite signs and neglecting the pivot differences would lose membership soundness.

For residual mandatory pairs $S$, let $D_j$ be the pair set split by pure probe $j$. Pick any $e\in S$. The minimum additional cost is
$$
 F(\varnothing)=0,\qquad
 F(S)=1+\min_{j:e\in D_j}F(S\setminus D_j).
$$
Any valid panel hits $e$, and every candidate with its completing panel works. Strict decrease proves the recursion. Minimizing the group read count plus $F$ proves both lower and upper bounds. Sorting reads by cut makes the schedule chronological without rewind. The finite computation keeps the multiplicity of identical masks as they can carry independent shift bits.

## Replay and scope

Run `sh shift/verify.sh` from the gate directory with Python 3.10+. [solve.py](solve.py) computes minima on all 46 attained outer triples. [panels.json](panels.json) lists grouped cuts in ascending mask order, ties by slot, followed by pure pairs. [check.py](check.py) tests these panels directly with the eight-dimensional alternating form on the moving targets for $270\cdot44\cdot8=95{,}040$ worlds, including the preliminary turn where specified. It checks every success and refusal, the stronger translated conclusion, and a mandatory collision after deleting each individual read. [The log](check.log) records the census. Single deletions test witnesses, while the recursion rules out other shorter panels.

This is a fixed acquisition cost for the numerical shift promise. It grants no shift installer or source detector, no measurement of an independent physical sign, no probability on words or shifts and no scheduling authority. Counting layouts says nothing about their experienced frequency. The formal sign is the comparison with grouped squares given faithful signed execution. No identification of physical sign with a computed correction is needed.
