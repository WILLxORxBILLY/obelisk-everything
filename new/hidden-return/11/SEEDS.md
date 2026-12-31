# Supplement 11.7 · Exact memory at the minimum order

[Report §3](REPORT-11.md) · [Proof of the clock bound](COUNTING.md) · [Independent check](checks/price.py) · [Orientations](data/price.json)

**Theorem 11.7.** For the full upper target of Theorem 11.2 with $m\ge3$ and $p=2m-1$, restrict the wait order to its minimum $p$. The minimum number of positive initial points and the minimum physical carrier size both equal
$$
 p\big(m+1+1_{\{m\text{ even}\}}\big).
$$
At $m=6$ this is 88 instead of the 132 points in the symmetrically doubled experiment in the atlas. The formula already holds if the row $BC'$ is omitted. The proof uses $AA'$. The five-step projection retains the general lower bound $m^2$. This supplement does not optimize over larger wait orders.

## 1 · The shape of every positive point

Write all words at length $p$, including every starting phase. Since $p$ is odd, both $C$ and $B$ repeat at least once. Their expected counts are each $pr=1$. Thus every positive point has exactly one repetition of each. There can be no shorter orbit on the supported carrier.

By A2 the good start rate is at least $r$, the entire supply of C repeats. So each point has one good interval. Its start is the C repeat $D_t$ and the end is the B repeat $E_{t+h}$, possibly at the same phase after a full circuit. Its two lengths per group are $2i-1,2i$. The $m$ groups must each use exactly $q$ since $r=mq$. Their shortest lengths already attain $H=L_m$. Every interval therefore has odd length.

Fix the date $t$ of a possible start, using the **original** preparation. The event of starting there with length $h$ lies inside $D_t$ with $A_{t+h}=C_t$. Each such joint event has probability $q$ by A1. The $m$ disjoint start events cover $D_t$ of probability $r=mq$. Hence they have weight $q$ each and exhaust those match events. On a point with this start let $S=C_t$. Among the odd offsets $1,3,\ldots,p$, only $h$ matches $S$.

Every A word has at least two flips because there is a match and a nonmatch. The expected count is exactly two by $AA'=1-4r$. Thus its matches form one circular run. Offset $h-1$ is a nonmatch by the good end condition. After $h$, the next odd offset is a nonmatch. For $h=p$ the next slot is already the nonmatching offset one. Thus the only possible extra match is $h+1$ when $h<p$. At this fixed $t$, the $m-1$ positive even offsets require total match mass $(m-1)q$ by A1. This exhausts every possible extra match. The words are precisely the upper rows of A4, with phase and sign still free.

## 2 · A split forced by fairness

For any date $s$, fairness of $C$ implies $E[S1_{D_s}]=0$ by averaging $C_s,C_{s-1}$. Summing over the unique start gives $ES=0$. Similarly $E[S1_{E_s}]=0$ since the B repetition is at $-S$. The forced A run gives
$$
 A_s=-S+2S1_{E_s}+2S1_{E_{s-1},\ h<p}.
$$
By fairness of A, subtraction yields $E[S1_{E_{s-1},\ h=p}]=0$. On that longest row the end and start coincide. Hence **at each start date** the longest group has to split its weight $q$ equally over both signs.

The other $m-1$ groups each have mass $q$ and must have total signed weight zero at this date. If $m$ is even there are an odd number left. At least one more group must split. Different dates, lengths or signs require distinct initial points since the signs determine the start, length and orientation. This gives the stated lower bound.

## 3 · Attainment

Use equal row mass and uniform phase as in A4. Split the longest row equally. Pair the shorter rows, giving one only the positive sign and the other only the negative sign. If a row remains, split it equally too. This preserves every product on every row. The orientation biases sum to zero and vanish on the longest row. Averaging across phases makes $C$ and $B$ fair since their unsigned template sums are $1$ and $-1$ respectively. A has template sum $4-p$ on every shorter row and $2-p$ on the longest. It too is fair.

One point per used signed row and phase executes the construction with identity reads and actual identity undo. A binary storage implementation needs the ceiling of the base-two logarithm of this point count for an arbitrary injective state code. The count does not include an exterior occurrence log. [Exact controls](checks/price.log) reconstruct the signed mixtures independently, count distinct rotations and check all lags.
