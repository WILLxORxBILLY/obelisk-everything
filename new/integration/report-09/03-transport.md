# 03 · A sharp growth law for continually maintaining an effect

## Theorem 2

Use all feasible words, the empty root, the complete effect as sharp label, and the independent reversible exterior updates of 01. Each supplied actor enables its **own** permutation or unitary. The target's guarded step is prescribed. Appending another identical actor is another occurrence. The exterior updates need not be involutions. There is no released answer. Write $D_N(T)$ for the least dimension to supply the effect at any stop through $T$, and $D_N^{+}(T)$ when the exact **duration** is also compulsory. Then for each positive even $N$, in both classical and quantum models,
$$
 \boxed{\ D_N(T),\ D_N^{+}(T)
 =\frac{(2^N-1)^2 p(N,N)}{2N!}T^N+O_N(T^{N-1}).\ }
$$
Each has this expansion separately. For $r\ge1$ and even $0\le k\le r$ define
$$
 p(1,0)=1,\quad
 p(r,r)=2^{r-2}p(r-1,r-2),\quad
 p(r,k)=\frac{2^{r-1}-1}{2}\,p(r-1,k)\quad(k<r,\ r>1).
$$
In particular the coefficients for ranks 2, 4 and 6 are $9/4,225/8,3969/2$. The memory in bits grows as $N\log_2 T+O_N(1)$. A rank cap $r\ge1$ on allowed actor spans gives order $T^r$ in dimension for $r\le N$. This holds at zero error. The cost of all literal histories grows exponentially when $N\ge2$.

| Quantity | Rank 4 through 8 | Rank 6 through 10 |
|---|---:|---:|
| Distinct nonempty maps including identity reached through the horizon | 1,366 | 289,486 |
| Closed dimension, effect only | 91,816 | 860,898,655 |
| Closed dimension, effect and duration | 92,881 | 876,062,944 |
| Additional uniform private slots with literal effect and duration display | 119 | 54,972 |
| Bits for that private factor | 7 | 16 |
| Total histories through horizon including empty | 278,592,631 | 70,964,974,101,017,809 |

The third row counts actual tagged sectors. The fourth sizes a separate private tensor factor if a literal display of every tag must be supplied. Multiplying that factor by the number of tags generally overallocates. The fixed extra spelling bits of 02 ask for more information than this private factor provides.

### Setup and exact computation

A nonempty effect fixes $W$, a start coset represented by $x$, and the output $y$ there. Write $r=\dim W$, $k=\operatorname{rank} B|_W$, $\lambda=B(x,-)|_W\ne0$. At fixed $W,\lambda$ the possible endpoints are
$$
 C=(x+W)\setminus W^\perp .
$$
Internal edges are $z\to y=z+a$ where $a\in W$, $B(z,a)=1$. This is the connected degree $2^{r-1}$ graph of [Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md). For a direct proof, two distinct silent vertices admit an actor in $W$ hitting both, giving a two-edge path. A basis of actors hitting $x$, used twice each, realizes the rank before routing to any endpoint. When $k=0$ only the parity $\lambda(y+x)=t\bmod2$ is possible. When $k>0$ there is a triangle through $x$: choose $a$ hitting $x$ outside the radical, then choose $b$ hitting $x$ and $a$. Thus after bounded time every attainable phase occurs at each vertex by backtracks and a triangle.

Let $c_t(y)$ be the slot recurrence of 01 suppressing $W,\lambda$, and $l_t(y)$ the same recurrence for the **single layer of date $t$**. In the latter start from one empty slot and take only the maximum over letters from the preceding layer, with no carry. Indeed adjoining duration to the labels excludes every other predecessor. The total dated dimension sums the layer counts through $T$ including the empty slot. For an incoming actor to a nonempty effect there is always exactly one internal predecessor, with endpoint $z=y+a$. All other predecessors have rank $r-1$. The inverse restriction is automatic since each output hits the last actor. At rank one an external source can be the empty word. A nonempty rank-one sector alternates the two endpoints, so $c_t=t/2+O(1)$ per endpoint and $l_t=1$ on its legal parity, zero otherwise. In particular the empty root is a competing input to a fixed physical letter even without an idle command.

Here is the higher-rank edge calculation. Put $q=z+x$, $\mu=B(z,-)|_W$. The lower sources on this edge correspond bijectively to hyperplanes $\ker\phi$ of $W$ with
$$
 \phi(q)=0,\qquad\phi(a)=1,\qquad \phi\ne\lambda,\mu .
$$
Indeed their span must contain the old displacement $q$, gain the missing dimension on $a$, and admit both a start and an endpoint. These are exactly the two nonvanishing restrictions. Each such source is reachable by the source graph argument. Its restricted rank is $k-2$ if $\phi$ vanishes on the radical and $k$ otherwise, by quotienting by the radical. Thus no accidental multiplicity comes from choosing a representative $x$.

### The edge price and its maximum mean

We prove by induction, for each endpoint,
$$
 c_t=\frac{p(r,k)}{2}\frac{t^r}{r!}+O(t^{r-1}),\qquad
 l_t=\begin{cases}
 \frac{p(r,k)}{2}\frac{t^{r-1}}{(r-1)!}+O(t^{r-2}) & k>0,\\
 p(r,0)\frac{t^{r-1}}{(r-1)!}+O(t^{r-2}) & k=0\text{ on legal parity},\\
 0 & k=0\text{ on wrong parity}.
 \end{cases}
$$
At rank one the layer statement is exact. For $c$ use an edge weight equal to the sum of $p(r-1,k')$ over its lower sources. Claim its maximum cycle mean is $p(r,k)$. For the layer calculation track the parity of the source time, toggling on every edge. Each nonsilent lower source pays its same $p$, each silent one pays **twice** its $p$ when phase-compatible and zero otherwise. We claim the same maximum mean for $k>0$, and twice the mean for silent $W$ on its one legal phase component.

First ignore phase. On edges out of $x$ there are $2^{r-1}-1$ lower sources. Into $x$ there are none. Other edges have $2^{r-2}$ candidates before exclusions since $q,a$ are independent. For $k=0$ write $C_0=p(r-1,0)$. The two sides have $\lambda(q)=1$ or 0. Away from $x$, sources on side one retain all candidates, those on side zero lose one. The sides alternate and excursions leave and return to $x$ equally often. Thus the mean is $(2^{r-1}-1)C_0/2$, attained already by an out-and-back at $x$. In the dated graph every existing lower source has the correct parity. This proves both silent claims.

For $k>0$ let $A=p(r-1,k-2)$. When $k<r$ also put $C_0=p(r-1,k)$. The recursion gives
$$ A/C_0=1-2^{1-k} $$
by taking the ratio at $r-1=k$ and canceling later identical factors. Write $H=2^{r-2}A$ for $k=r$, and $H=(2^{r-2}-1/2)C_0$ otherwise. Edges leaving $x$ cost at most $2H$, canceled by the zero price on return. In the full-rank case each other edge costs at most $H$. In the degenerate case call $z$ adjacent when $\lambda(q)=1$. For edges away from $x$:

* Between two adjacent vertices $\lambda(a)=0$ and $B(q,a)=1$. The projections of $q,a$ modulo the radical are independent. Exactly $2^{k-2}$ candidates vanish on the radical. Neither exclusion applies. The weight is $2^{r-2}C_0-2^{k-2}(C_0-A)=H$. In the full-rank case all candidates pay $A$, again giving $H$.
* Between two nonadjacent vertices at least $\mu$ is lost, of weight at least $C_0/2$, so the mean bound holds pointwise.
* From adjacent to nonadjacent the excess is at most $C_0/2$. In reverse $\lambda(a)=1$ and both $\mu,\lambda$ are excluded. If different, their prices sum to at least $C_0$. If equal, $q$ is radical and the common exclusion may have price $A$ **when $\lambda$ kills the radical**. In that case every functional killing the radical already satisfies $\phi(q)=0$, and $a$ is outside it. The $2^{k-1}$ such candidates already reduce the unexcluded weight by $C_0$. Otherwise the exclusion costs $C_0$. In either case there is a deficit of at least $C_0/2$.

These crossings balance on a cycle, including excursions through $x$ whose neighbors are adjacent. A two-edge reversal between adjacent neighbors of $x$ attains the bound.

### Why the duration layer has the same leading constant

For $k\ge4$ there are no silent lower hyperplanes, so the preceding argument works in the double cover by time parity. For $k=2$, put $C_0=2p(r-1,0)$, also when $r=2$. A surviving compatible silent source pays $C_0$ and an incompatible one pays zero. Each nonsilent one also pays $C_0$ when present. Set $H=(2^{r-2}-1/2)C_0=p(r,2)$. Define
$$
 \delta=(t+\lambda(q))\bmod 2,\qquad
 \Phi(z,t)=\delta+
 \begin{cases}
 -(2^{r-1}-1)&z=x,\\
 0&\lambda(q)=1,\\
 1&\text{otherwise}.
 \end{cases}
$$
For each edge with dated weight $w$,
$$
 2(w-H)/C_0\le\Phi(y,t+1)-\Phi(z,t).
$$
On exit from $x$ or return this follows from the counts above. On crossing between adjacency classes $\delta$ stays fixed. From adjacent to nonadjacent the excess is at most one in these units. In reverse at least one candidate is excluded. Between nonadjacent vertices at least one is also excluded, enough even when $\delta$ decreases. Between adjacent vertices exactly one candidate kills the radical and no exclusions apply. That candidate contributes precisely when $\delta=0$. Thus the inequality there is equality, since $\delta$ toggles. The reversal between two adjacent neighbors attains the mean over two steps. This proves the parity claim, including the plane.

### From means to sharp asymptotics

Expand the max recursion backwards along an internal walk, adding the lower-source rewards at each step. The undated carry is a zero-weight loop. For the dated graph omit it. On a fixed finite graph with maximum mean $M$, every subwalk of length $b$ has weight at most $bM+O(1)$ by removing cycles. Hence the sum weighted by increasing powers $s^j$ at dates $s<t$ is at most $M\sum_{s<t}s^j+O(t^j)$ by summing the suffix bounds. Repetition of a maximizing cycle attains this estimate to the same order. A bounded initial path and bounded final routing can be used for each required endpoint and phase. In the nonsilent double cover connectivity follows from the odd cycle. In the silent case use the legal component. For a reversal the initial parity may be chosen by starting at the corresponding vertex at a sufficiently late bounded date. Unreachable early layers cause only bounded terms. Lower-order induction errors sum to the stated remainder, taking the rank-one layer exactly when $r=2$. This gives the two expansions. Summing the legal dates restores the factor $1/2$ even for silent spans.

Finally there are $(2^N-1)^2$ full-rank maps, one per ordered pair of nonzero profiles, and finitely many lower sectors. This proves the displayed theorem. The computation uses maximum cycle means with an independent potential inequality and a tight cycle check for every sector through rank six, in both phase conventions. Direct permutation replay on literal partial maps checks both rank-four widths.

### Inverse and failure audit

The physical inverse restores the previous **slot** given the actual letter. If the next identical actor were required to undo the whole exterior record as well, $aa$ would restore the empty slot. Its label is instead a nontrivial restriction of the identity. This is impossible already at length two. Separate undo names on a promised stack of actual reversals can use the inverse permutations. No inverse name was supplied to the current decoder. Adding failure as a continuing observable absorbing effect changes the recurrence. The result above is for feasible prefixes. A target profile that only has to move by guarded turns never by itself stores this exterior account of all possible starts.
