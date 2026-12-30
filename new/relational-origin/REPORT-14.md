# 14 · How much ordered history survives a reversible crossing?

[13 · The two exteriors](REPORT-13.md) · [Möbius calculation](exterior/fibres.py) · [Independent enumeration](exterior/direct.cpp) · [Exact tables](evidence/outside.json) · [Reproduction](CHECKS.md)

The strict construction of 13 is maximal among all transports with inverse backtracking. Its record is exactly the reduced path. Here we count **every remaining class**, including histories that erase themselves completely. We also test how many bits the directed table actually needs on the requested example.

## 1 · Eight calls with full span

Each word has exactly the specified singleton domain. Simultaneous relabeling identifies all pairs of the same type. For a positive pair, complete the pair to a symplectic basis by splitting off its orthogonal complement. For a silent independent pair choose a partner hitting the first and silent to the second, split off that plane and choose a partner for the second in the complement. For equal endpoints just choose one partner. Representatives are $x=1$, $y=1,2,4$ in the adjacent binary bit convention.

| Rank | Endpoint | Histories | Offline bits | Strict records | Histories alone in their strict class | Largest class | Extra bits |
|---:|---|---:|---:|---:|---:|---:|---:|
|4|Same|991,872|20|427,609|418,176|18,816|15|
|4|Positive|1,053,864|21|439,856|430,728|7,872|13|
|4|Distinct silent|1,075,200|21|442,788|433,664|7,872|13|
|6|Same|10,159,718,400|34|9,044,674,560|9,034,629,120|112|7|
|6|Positive|13,493,376,000|34|11,389,001,760|11,375,723,520|7,680|13|
|6|Distinct silent|13,714,587,648|34|11,544,734,336|11,531,206,656|7,680|13|

Offline bits are the ceiling of the base-two logarithm of the entire fibre size. Extra bits take that ceiling on its **largest** strict class when the strict record is already supplied. Picking an index within each indicated set suffices offline. Those prices need not be attainable by a compositional update using that many physical bits.

In rank four there are **18,816** full-span eight-call histories on a given start which completely unwind in every strict transport. All reduce to the empty path. The full partial effect still differs from that of the empty history. It has a singleton success domain. Observing just the given target and strict exterior would miss all 18,816.

## 2 · Counting a prescribed effect

For comparison rank $N$, start $x$, endpoint $y$ and duration $l$, take any actor subspace $S$. Form the graph on $x+S$ joining $u,v$ when $B(u,v)=1$. Each edge has actor $u+v$. Keep isolated vertices. Walks from $x$ to $y$ correspond bijectively to effective words using $S$ with those endpoints. Let $A_S$ be its adjacency matrix, using zero for an absent endpoint. Write

$$\mu_j=(-1)^j 2^{j(j-1)/2},\qquad G(n,t)=\#\{t\text{-dimensional subspaces in }\mathbb F_2^n\}.$$

The full-span count is

$$C_l(x,y)=\sum_{S\le V}\mu_{N-\dim S}(A_S^l)_{xy}.$$

A word with span $W$ contributes the sum over $S\supseteq W$. For $j=N-\dim W$ this is $\sum_i G(j,i)\mu_i=\prod_{h=0}^{j-1}(1-2^h)$. The product identity follows by expanding $\prod_h(1+2^h z)$ and applying the recurrence $G(j,i)=G(j-1,i-1)+2^iG(j-1,i)$ to the coefficients, then taking $z=-1$. The recurrence separates subspaces containing a given line from the $2^i$ graphs lifting each $i$-space in the quotient. Only full spans survive.

## 3 · Exact kernel sizes

For a reduced path let $k$ be its length and $s$ its actor rank.

**Number of reduced paths of type $(k,s)$.** Within $S$, the nonisolated component of $x$ has degree $q_t=2^{t-1}$ when $t=\dim S$ and $x$ hits something in $S$. Otherwise $x$ is isolated. Count nonbacktracking walks of each length from $x$. In the active case use $P_0=I$, $P_1=A$, $P_2=A^2-q_t I$ on that component and

$$P_k=A P_{k-1}-(q_t-1)P_{k-2}\quad(k\ge3).$$

An unwanted reversal at the last step appends an outward edge and its inverse to the shorter path, with every outward choice except reversal of its previous edge. At length two all choices are possible. Sum these counts over all $t$-spaces to get $M_{k,t}$. Each reduced path of exact span dimension $s$ occurs once per containing space. Recover $E_{k,s}$ in increasing order from

$$M_{k,t}=\sum_{s\le t} G(N-s,t-s)\,E_{k,s}.$$

**Number of words per reduced path.** Lift to the tree of reduced paths rooted at the initial point. Each step extends the reduced path or removes its last edge. The number of length-$l$ walks ending at a specified vertex depends only on its depth $k$. Write it as $c_q(l,k)$, with $c_q(0,k)=[k=0]$. Counting the last step gives

$$c_q(l+1,0)=q\,c_q(l,1),\qquad
c_q(l+1,k)=c_q(l,k-1)+(q-1)c_q(l,k+1)\quad(k>0).$$

For $q=1$ only depth zero and one occur. For $l>0$, inversion gives the exact multiplicity

$$m_{l,k,s}=\sum_{t=s}^N
\left(G(N-s,t-s)-[s=0]G(N-1,t)\right)\mu_{N-t}\,c_{q_t}(l,k).$$

Omit zero coefficients, including $t=0$. Every containing $S$ is active if $s>0$. For the empty reduced path subtract the spaces inside $x^\perp$ since they permit no positive walk. A space must contain the entire fixed reduced path, since cancellation never creates a letter.

For $k\le l$ of the right parity the multiplicity is positive exactly when $s+(l-k)/2\ge N$. Each deleted pair contributes at most one independent actor. Conversely the actors hitting $x$ span $V$. Extend the reduced span with such actors and prefix their doubled calls, padding with more pairs if required. Thus every positive term gives $E_{k,s}$ distinct records of multiplicity $m_{l,k,s}$. In particular $\sum E_{k,s}m_{l,k,s}=C_l(x,y)$ over the valid lengths and ranks. The programs check this identity with exact integers.

## 4 · Two asymptotic rates for the strict record

Fix any attainable effective nonempty action of actor rank $r\ge2$ as in [09](REPORT-09.md). Work on its regular target graph with degree $q=2^{r-1}$, from one specified successful input. Along attainable lengths let $R_l$ count strict records and $M_l$ be the maximum size of one such class. Then

$$\boxed{\lim\frac{\log_2 R_l}{l}=\log_2(q-1),\qquad
\lim\frac{\log_2 M_l}{l}=\log_2(2\sqrt{q-1}).}$$

For the first upper bound sum $q(q-1)^{k-1}$ through $k=l$ and include the root. For the lower bound start with each nonbacktracking opening of length $l-2r-4$. Use the repair of 09. The $2r$ paired basis calls vanish under reduction and only four further calls can affect the end of the opening. Thus all but four letters of the opening survive, bounding the number of openings sharing a result by a constant depending on $q$. This also gives the zero rate for $q=2$.

For the second upper bound the tree recurrence gives $c_q(l,k)\le(2\sqrt{q-1})^l(q-1)^{-k/2}$ by induction, using $q\le2(q-1)$ at the root. Restricting to exact span can only decrease this count. For each attainable parity fix one spelling of the desired effect of that parity. Prefix any walk in the tree returning to its root in the remaining $2n$ steps. This uses only actors in the effect span and the fixed spelling already supplies the full required span. All these words have the same reduced path. There are at least $\binom{2n}{n}(q-1)^n/(n+1)$ such walks by counting nonnegative up/down excursions. Each outward step has at least $q-1$ choices. The central binomial coefficient lies between $4^n/(2n+1)$ and $4^n$, proving the lower rate.

The full count has rate $\log_2 q=r-1$. The two boxed rates need not add to this. The largest class can be far larger than the average class. At $q=2$ only linearly many strict records can remain, even though the original fibre grows exponentially. At $q=1$ every feasible history is constant and duration already determines it given its effect.

## 5 · Exact finite precision and a reproducible collision

Reduce **every** link of the directed construction modulo $2^b$. The projection, crossing and inverse identities are polynomial and remain valid. For fixed endpoints the first bit of every link is already determined. The tested record is either all fifteen incoming links or both directions for those fifteen links. No intermediate reports are retained.

| Rank-four endpoint | Minimum $b$ for incoming only | Minimum $b$ for both directions | Joint records at one bit less | Example collision at that precision |
|---|---:|---:|---:|---|
|Same|13|9|991,848|`66215f6f` and `66215b6b`|
|Positive|13|11|1,053,861|`3f2bdddb` and `3f27ddd7`|
|Distinct silent|14|9|1,075,192|`ac188c4a` and `bc188c4b`|

Each hexadecimal digit is a single actor, in order. Start at 1. [Direct enumeration](exterior/direct.cpp) visits every one of $8^8=16,777,216$ paths from 1. The set of translations of the start keeping a word successful is the intersection of the kernels of the actors. Full rank requires only translation zero. We verify all fifteen endpoint totals, and on each of the three representative fibres decode the integer column in both models and compare the strict histogram. We sort the complete directed records by successive bit planes. Equal prefixes give the exact residue classes at each precision. No probabilistic hash or floating-point logarithm enters the counts. [A second implementation](exterior/check.py) replays all limiting witnesses on whole tables and checks both products and the first separating bit.

Consequently 11 bits per link in the joint experiment suffice **with the supplied effect and length**. This is 330 variable bits in a plain implementation with both directions, before any compression. The threshold concerns powers of two for this table and this experiment only. It is substantially more storage than the optimal offline index. Precision can be fixed for any bounded horizon by the integer bound in 13. No finite precision can handle all horizons. For example, at fixed actor $a$ the pivot is constant and $2^b$ uses erase the directed increment modulo $2^b$.

## 6 · Link to the recovered December defect

For a finite exact fibre of size $C$, a record partition with $R$ classes leaves $C-R$ independent real directions invisible under projection onto record-measurable functions. In the uniform **counting experiment** use one contrast $X_u=1-2[\,w=u\,]$ for each word. For $u$ in a class of size $m$, the mean signed compression defect of [Integration 08 `05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c73becb07441694f50e496d68c27c188e/new/integration/report-08/05-defect.md) is $4(m-1)/(m C)$. Indeed only its own bin contributes, with conditional mean $1-2/m$ and bin weight $m/C$. Summing over these specified contrasts gives $4(C-R)/C$. For any positive weights the common zero condition still means exact separation. The counting average would change. The older defect on one prespecified question can vanish while many trace distinctions remain invisible.

[Explore counts, residues and the last indistinguishable pairs](outside.html) · [Vector plate](evidence/plate-2.svg)

![Six exact effect fibres and three joint precision thresholds](evidence/plate-2.png)
