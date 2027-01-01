# The same entire shift word attains both extremes

## From the temporal residual to the actual double gain

The [new temporal F09 note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/562874d68ebe1188b66bd3533fd4e9915302ef62/new/joint-acquisition-frontier/TEMPORAL-F09-HIDDEN-MEMORY-20270101.md) gives $L^*H^\ell L$ on its stationary hidden space, writing H for the lifted transition. We can ask a stronger deterministic question on the attained 52-position bank. Even if the entire sequence of first versus second shifts is known, is the mean double gain fixed?

First consider arbitrary circular banks. At a middle role i let incoming arc angles be $a$ and outgoing angles $b$ in the fitted interval. Their actual double multiplier is
$$
 G(a,b)=k^3(\sin a+\sin b-\sin(a+b)).
$$
The mixed derivative $k^3\sin(a+b)$ is strictly positive. Accordingly every ordered two-by-two contrast $\Delta=G_{11}+G_{22}-G_{12}-G_{21}$ is positive. With given integer incoming and outgoing lists, the largest sum pairs sorted angles in the same order, the smallest in reverse order. Interchanging a misordered pair strictly improves the appropriate bound unless a tie occurs. This works independently at each middle for a collection of closed walks, since matching incoming and outgoing copies permutes the arc copies. A single walk imposes connectivity too.

Here is the precise missing statistic. With fixed local marginals, the mean gain is determined for *all* pairings exactly if at every used site one angle is fixed on at least one side. Otherwise one two-by-two exchange changes the sum. For arbitrary restricted supports replace the rectangle test by testing zero alternating sum on each even cycle of the attainable bipartite support, for unrestricted fractional couplings. Differences of feasible arrays decompose into signed cycles by following positive and negative entries alternately. Conversely average feasible arrays witnessing all attained edges to get a strictly positive array on that support. A small perturbation in either direction on any cycle then fits.

For two shifts with the same nondegenerate first fraction $p$ everywhere on both sides, let $X,Y$ equal $+1$ on the first and $-1$ on the second. Each row of the local joint table has its margin fixed. Relative to the product table its four changes are $(c_i,-c_i,-c_i,c_i)/4$ where $c_i=E[XY\mid i]-(2p-1)^2$. Thus for equal site counts
$$
 \overline G-\overline G_{\rm prod}=\frac1{4n}\sum_i \Delta_i c_i.
$$
Product here is an arithmetic baseline. This is a **geometrically weighted lag-one residual**. Compression onto the site gives residuals $X-(2p-1),Y-(2p-1)$. Their local inner product is $c_i$, with squared norms $4p(1-p)$. A shift of a cyclic word with declared counting supplies the paired test directly. No assumption of Markovian dynamics enters. At fixed interior global correlation, the scalar lag suffices for all fractional allocations precisely if $\Delta_i$ is constant. Otherwise transfer a small amount of correlation from one site to another. More generally, the coarsest partition whose group correlation totals always suffice is equality of contrasts. One weighted sum suffices if arbitrary such sums can be read.

## Sharp single walks with identical temporal data

Use [the exact census](joins.json) on the 52-position rational bank. Require each directed edge equally often and all four consecutive shift types equally often. Hence $p=1/2$, local entropy of the shift at either endpoint is one bit, the sign plane turns a quarter, and the global lag-one correlation is zero. These are requirements on a test population. They give $-1\le c_i\le1$ and $\sum_i c_i=0$. There are three exact contrast classes of sizes 44, 4, 4. Let $\delta$ be the least contrast and let $E$ consist of the eight sites above it, positions $0,1,24,25$ and their antipodes. Therefore
$$
 |\overline G-\overline G_{\rm prod}|\le
                 \frac1{208}\sum_{i\in E}(\Delta_i-\delta).
$$
Equality at the upper end requires and suffices that $c_i=1$ throughout E under the stated constraints. Reverse signs for the lower end.

Take $c=1$ on E, $-1$ on $E+13$ and zero elsewhere. At each site use counts $(1+c,1-c,1-c,1+c)$. Make a graph with vertex $(i,a)$ for arrival by shift $a$ at site i and that many edges to $(i+b,b)$ for departure by b. [Exact traversal](joins.py) returns to its start after 208 transitions, checks every edge multiplicity and every triple, and supplies its whole ordered list. Add 13 to every site modulo 52. This reverses the field c since E is antipodal, hence attains the other extreme. The shift word is identical at every time. Even all its joint histories, lag correlations and net shifts coincide. The mean gains are approximately 0.41828830 and 0.41887058. The rational values are in the file. Neither reaches one.

**Minimum length.** Equal edge counts demand a multiple of 104. At 104 each site routes its two arrivals by a permutation. Exactly 26 sites must exchange them. The route with no exchanges has three cycles, one for shift one and two for shift two. Each exchange toggles cycle-count parity. This leaves open the possibility of one cycle, subject to the sharp endpoint constraint above.

A shortest pair exists. Keep the arrival type on the inclusive intervals 0–10, 15–22, 24–28 and 50–51. Exchange it elsewhere. Starting at $(0,1)$ this visits all 104 states once and returns. This is a finite certificate checked by the loop at the end of [joins.py](joins.py). It keeps throughout E and exchanges throughout $E-13$. Translation by 13 again takes the upper endpoint to the lower. This time $H(Y\mid X,i)=0$ bits. At the same upper value the 208-step walk has $H(Y\mid X,i)=36/52$ bits. At either length $H(Y\mid i)=1$. Even fixing the maximal mean leaves different future questions. These are closed mathematical walks on legal arcs. The algorithm does not select a walk or supply repeated unit inputs.

## Price of the missing position

Given the upper 208-step word and its start in time, allow all 52 cyclic translations of the site labels relative to the fixed bank. Antipodes have identical gain histories. The list of exact mean gains, encoded by ascending rank from zero, is twice the following list
$$
 8,7,6,5,4,4,4,4,4,4,3,2,1,0,1,2,3,4,4,4,4,4,4,5,6,7.
$$
Thus nine labels are needed for the mean. All future exact product gains require 26, or five binary bits in a fixed record. Direct comparison of the 52 rational traces gives 26 classes. Alternatively a single marked maximum per half proves period 26 for the table of means if varying the translation itself is allowed. For chronological gain observations alone, 67 readings from the listed start separate the 26 classes. The best and worst start need 29 and 85 respectively. The script checks all shorter prefixes for each start. The minimum 104-step construction has eleven different means and 26 distinct traces. These costs assume exact comparison of real gains, with rational data here.

For the 208-step test [Align.obl](Align.obl) checks that a common shift answer leaves the peak free, even though the group mean table is determined by the offset modulo 26 and the extra antipodal bit remains hidden. Its constant shift column represents the entire common shift trace on these cases. Equality of that trace follows independently by construction. The supplied anchor comparison is precisely the predicate of offset zero modulo 26. It is sufficient and minimal for the peak as a binary question. There is no claim that a physical anchor is provided. The temporal operator test concerns the shift observable only. Measuring an absolute site or a product gain changes the observable.
