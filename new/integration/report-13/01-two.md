# 01 · The second residue and the first forced branching

Use the [full-word contract](../report-10/01-normal.md). Write $p=\beta^2$, $q=1-p$. For the step saving $k$ dimensions from $2n$ define
$$
 r=1+\lfloor(n-1)/k\rfloor,\quad j=n-(r-1)k,\quad
 v=1/q-r+1 .
$$
The [band theorem](../report-11/04-bands.md) puts its endpoint at $0<v\le1$ for $r\ge3$. Denote the largest feasible offset by $V_{k,j}(r)$. When pricing an input in the step's band one has $r=\lceil 1/q\rceil$. The surplus in this report is the integer $j$, including the first component.

## Theorem 1

At $j=2$ the following holds for **every** degree $r\ge3$. List only the internal hubs, then restore private leaves to reach the specified degrees. Each number in a shape is the length of one arm measured in hubs beyond the central vertex.

| Saving | Location of optimum | Forced internal geometry at contact |
|---|---|---|
| $2,3,4$ | $V=1$ | Pairs and a possible singleton suffice, no uniqueness asserted |
| $5$ | $V>.9015$ | $2+2$ |
| $6$ | $V>.88$ | $2+2+1$ |
| $7$ | $V>.831$ | $2+2+2$ |
| $k\ge8$ | $V\le4/5$ | The bounded list below, priced by Chapter 04 |

For the three unique shapes the center saves one with total degree $r+1$, every other hub saves one with degree $r$. The winners at six and seven have three arms. Even an arbitrarily long path with one extra private edge cannot give the general residue law.

The exact price for each of the three rows is a **single real linear matrix inequality** at the requested offset, of order $3k-2$. Take the [Gram test](../report-12/01-cones.md) with one slot for each internal incidence and one for each private bank. A hub of internal degree $l$ uses its $l$ slots for the internal incidences and their negative sum for the bank direction. Use link targets $\sqrt p$ and private targets $\sqrt{q(l-1+v-\lambda)}$, with $\lambda=1$ at the center and zero elsewhere. Bank slots have color opposite their hub. Require all squared incidence norms at least one. The upper end is included. Testing this single shape also works below the optimum by monotonicity in the original variables.

## The two local prices

In the [forest reduction](../report-12/05-all.md) each hub has saving $s$, degree $d=(r-1)s+1+\lambda$ and dimension $d-s$. For $c$ components containing hubs,
$$
 c+\sum\lambda\le j,\quad sv\le 1+\lambda.
$$
Call $\lambda=0$ ordinary. At $v>.636$ such hubs save one. To test a connected part, replace each cut neighbor by the line of its edge witness. Acyclicity makes the neighbors distinct. Choose top singular pairs of the original edge blocks, with phases making their overlap positive. Use the Gram realization of the common readout. All orthogonality statements below concern subspaces of the same color.

**First price, number of ordinary neighbors.** Let $m$ be their number at a given hub, $a=1+\lambda-sv$ and $m\ge s+a$. Then
$$
 m\sqrt v\ \le\ \sqrt{s(m-a)}+\sqrt{(m-s)a}.                 \tag{1}
$$
Project their orthonormal witness directions to the hub $H$, forming columns $Y$, and set $R=I-Y^*Y$. Its trace is at most $mq$ and its top $s$ eigenvalues sum to at least $q(m-a)$. Indeed the other $d-m$ projections spend at least $(d-m)p$ among the largest $d-m$ eigenvalues of $I_H-YY^*$. Subtract from $d-m$ and transfer the nonzero eigenvalues to $Y^*Y$. Each selected direction projects onto its own remaining neighbor spaces with squared length at least $(r-1)p-(r-2)=vq$ since the other $r-2$ directions at its hub contribute at most $r-2$ to the required trace. The remaining spaces for different arms are disjoint. Normalizing these projections and pairing with the residual columns gives $m\sqrt{vq}\le\operatorname{tr}\sqrt R$. Cauchy–Schwarz on the two eigenvalue groups gives (1), since assigning more than $m-a\ge s$ of $m$ to the first group only decreases the upper bound.

**Second price, continuing a second step.** Suppose $b$ of the neighbors have a further ordinary hub. For $v\ge4/5$,
$$
 b\big(v\sqrt v-\sqrt{(1-v^2)(1-v)}\big)^2\ \le\ 1+\lambda-sv .       \tag{2}
$$
The inequality holds at **any** hub in any residue. This time retain the entire outside experiment.

For an arm $H,U,F$, take unit vectors $x\in H$, $y\in F$ on the two links. Project them off $U$. Each residual has norm at most $\sqrt q$ and their absolute inner product is at least $vq$. Indeed the two projections onto $U$ have squared norms at least $p$, while the other $r-2$ incident directions force the smaller eigenvalue of their two-column Gram to be at most $(r-2)q$. This gives overlap at least $p-(r-2)q=vq$. Orthogonality of $H,F$ transfers that overlap to the residuals.

Let $L$ be the sum of all neighbor spaces of $F$ except $U$. It is orthogonal to all neighbors of $H$ by the tree condition. The residual of $y$ has at least $vq$ squared norm in $L$. Divide both residuals by $\sqrt q$. Write $z=\|P_L x\|/\sqrt q$. If $z<\sqrt v$, Cauchy–Schwarz after splitting along $L$ implies
$$
 v\le z\sqrt v+\sqrt{1-z^2}\sqrt{1-v}.
$$
Thus $z\ge v\sqrt v-\sqrt{(1-v^2)(1-v)}$, also true for $z\ge\sqrt v$. The spaces $L$ on the different arms are orthogonal. Their **total** squared projection from $H$ is at most $(d-s)-dp=q(1+\lambda-sv)$ because the actual neighbor spaces already take at least $dp$. Summing the lower bounds proves (2). No orthogonality between the various $x$ in $H$ is needed.

## Proof and exhaustive list

At $j=2$ either there are at most two ordinary trees or there is one hub with $\lambda=1$ in a single tree. In the latter case $s\le3$. At $v>.636$ inequality (1) excludes respectively $6,7,6$ ordinary neighbors for $s=1,2,3$. A larger count is excluded by retaining the indicated subset. The right side decreases with $v$ in this range when the test is used. The [rational comparisons](loss.py) use upper and lower square-root bounds.

Thus for **arbitrary $k$** it suffices to compare the following families.

* Two ordinary paths of lengths $\lfloor k/2\rfloor,\lceil k/2\rceil$ in hubs. A single tree and any unbalanced split cannot improve on these, by cutting and [path extremality](../report-12/03-path.md).
* A single center saving $s=1,2,3$ with at most $5,6,5$ attached ordinary trees respectively. The sum of their sizes is $k-s$. Each is a path, attached at any vertex, or one of the branched trees on at most fifteen hubs of [12 §05](../report-12/05-all.md), rooted anywhere. Check degree capacity after attachment. At most twelve nonnegative lengths and one sum suffice, so there are $O(k^{11})$ possibilities, including all root positions. Chapter 04 removes the remaining continuous choice by finite convex tests.

These restrictions apply at the optimum since [12 §03](../report-12/03-path.md) guarantees an offset strictly above $.636$. In the first family the comparison retains a winner and may discard ties. To recover all tied shapes retain all ordinary trees from the same bounded list.

Above $4/5$ every connected group of three ordinary hubs is impossible by the [triple bound](../report-10/03-breaks.md). A two-hub group attaches at an end. Ordinary components alone therefore give at most four. A center must have $s\le2$. Equation (1) excludes $m=4$ at $s=1$ already at $4/5$ and at $s=2$ strictly above $4/5$. For $s=2$, (2) allows at most one long arm since the charge equals $1/5$ at $4/5$ and increases. Above $.88$ it allows none. Above $.9$ inequality (1) also excludes three neighbors at $s=2$. Consequently $k=s+m+b$ is at most seven, and the only possibilities for six above $.88$ and seven above $.831$ are the stated shapes. For five above $.9015$ they are $2+2$ and $2+1+1$.

In these comparisons the compressed one-relation test loses nothing. At an ordinary hub this follows from [12 §03](../report-12/03-path.md). If the exceptional relation omits a link, split that incidence into a leaf. If it omits the bank, split that incidence into a leaf and restore the perfect private pairs separately, keeping the other matched directions at the hub. In detail, with $a$ private leaves before compression, there are $a-1$ restored directions. Use one isolated perfect edge for the removed bank incidence and use the $a-1$ perfect directions against $a-1$ private leaves. The internal span then has dimension at most $l-1$. Both splits produce only ordinary components and possible perfect padding at unchanged savings. This contradicts $k\ge5$ above $4/5$. Hence the relation has full support. Propagate the common edge scales on the tree as in Report 12. The [uniform certificates](02-contacts.md) separate the two five-saving diagrams and supply all required lower bounds. This completes the theorem.
