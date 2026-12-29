# What two new probes can recover

[Reading copy](Reduction.pdf) · [Proof ledger](Replay.md) · [Previous participation study](../participation/README.md) · [December 21 report](../README.md)

**An old history can act exactly like the identity on the original table and on every extension by one probe. Yet making two probes available together can expose a change.** Four turns suffice. The positions needed for this example can all be made by positive interactions.

This gives a finite answer to the question of what must survive. For an old word of turns, one binary matrix describes its effect on every larger table. Two added probes always suffice to distinguish unequal matrices. For a connected start, the information missed by all one-probe tests is exactly one bit per unordered pair of certain silent directions. Every setting of those bits occurs.

**The population problem is different.** On a six-position star there are six such bits. A population with just three bits of entropy gives the maximum possible entropy on every individual pair test. Fixing even one nontrivial XOR of the six bits raises the minimum to four bits if the promise is feasible. The general theorem gives the entire attainable entropy interval for every number of new probes.

The same matrix comes from the order of firing. Before taking any averages, that order gives the exact number of bits missing from a net change, a minimum length for keeping them available, and a way to recover the original comparison geometry from record sizes.

## Statements and their domains

**The response of an old word.** Begin with a finite binary comparison table. Retain the expressions for the actors. Enlarge the table without altering its old entries, evaluate the same actors, and read the total action on the enlarged profiles. Equality under every such test has a complete invariant $Z$. Arbitrary new columns are allowed. No new actor is inserted into the word.

**The memory of a known word.** Vary the input on a full nondegenerate comparison space. Retain only the net change. If the actors span $m$ dimensions and the change spans $d$, the exact supplement for all firing questions is $h=m-d$ bits. A word of length $n$ satisfies

$$
n=d+2h+e,\qquad e\ge0 .
$$

Here $e$ is the rank of a specified bilinear form on the relations among the positions. If any nonzero actor in the prescribed span can be used, the shortest presentation of that action and span has $e$ equal to zero or one. A charge test decides which.

**The hidden population.** Fix the answers to every one-probe test, and vary the old word. In the connected positive-construction model let $t$ be the dimension of the zero-charge radical defined below. There are $2^{\binom t2}$ distinct total responses above those answers. Put $m_0=\lfloor t/2\rfloor$. If every batch of at most $k$ probes has maximum attainable joint entropy, then for $m_0>0$ the exact range in bits is

$$
\boxed{\quad \frac{\min(\lfloor k/2\rfloor,m_0)}{m_0}
\binom t2 \ \le H(Z)\le\ \binom t2 .\quad}
$$

The entropy is zero for $m_0=0$. All bounds and every intermediate value are attained. No input law is required for the first two results. The last classifies laws meeting an explicit observation condition.

## The four-turn witness

Use a star with centre $s$ and leaves $a,b,c$. Only centre-to-leaf comparisons are positive. In the order displayed, turn the centre by $c,b,a$, then turn the result by $s$. Each step compares positively. The result is $v=a+b+c$ in original name parities. It has the same old profile as each leaf.

Let the four mutually silent actors $a,b,c,v$ act on a target. Put $u=a+c$ and $w=b+c$. These are **differences** of old names, silent on the old table. For any target in any enlarged table, write $f$ for its column of comparisons with the original names. Direct expansion gives the total change

$$
a f(a)+b f(b)+c f(c)+v f(v)=u f(w)+w f(u).
$$

Every old input produces zero. On one new probe, comparison of the change with the probe itself gives $f(u)f(w)+f(w)f(u)=0$. The old names also see zero. This is equality of total actions on the entire enlarged profile space, by linearity.

Add instead two probes, one against $a$ alone and the other against $b$ alone. Turn the first by the four actors. Its change is $w$, which the second sees. Exchanging the probes gives the same discrepancy. Their mutual entry can be chosen zero.

[Single.obl](Single.obl) and [Pair.obl](Pair.obl) run the two experiments. The latter also checks that two readings suffice to derive the changed answer while still leaving distinct input cases merged. The proof above covers every single column. No claim is made that the two added columns are already available inside the star.

## Reduce any word to a response matrix

Write $P=\mathbb F_2^N$ for parities of the original indexed names. The alternating matrix $D$ gives $B(a,b)=a^\top Db$. Distinct old parities can have identical old profiles. Passing to $P/\ker D$ before admitting larger tables would erase the distinction we are testing.

A word $w=(a_1,\ldots,a_n)$ means $T_{a_1}\cdots T_{a_n}$ with the rightmost turn acting first. The [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) adds the actor exactly on a positive comparison. Let $A$ have the actor parities as columns. Make $L$ unit upper triangular with $L_{ij}=B(a_i,a_j)$ for $i<j$. For a target with old column $f$, the actual firing bits obey

$$
\lambda_i=f(a_i)+\sum_{j>i}B(a_i,a_j)\lambda_j .
$$

These are just the comparisons after the suffix has acted. Consequently the added parity and the change against a listener of column $g$ are

$$
Z_w f=A\lambda,\qquad
\boxed{Z_w=A L^{-1} A^\top},\qquad
\Delta(g,f)=g^\top Z_w f .
$$

The triangular solve works for repeated names, dependent actors and the empty list. For a pair of arbitrary new columns $f,g$ the two-probe experiment reads exactly this bilinear entry. Conversely every target and listener on any larger table has such columns. Thus two old words agree in every extension exactly when $Z$ agrees. Testing on the coordinate columns recovers its entries. [Lean recurrence](Probe.lean).

This is a criterion for the **total transformation**. If names, order, costs, intermediate firings or refusals are also questions, each must be preserved separately.

## Composition, inversion and the exact record

The response of one turn is $aa^\top$. Applying $Y$ first changes the arriving column from $f$ to $f+DYf$. Hence the response of two successive blocks is

$$
X\star Y=X+Y+XDY .
$$

The empty word gives zero. Reversing the word transposes the matrix by reversing the triangular solve. Each turn is an involution, so $Z^\top$ is the inverse under $\star$. In particular

$$
Z+Z^\top=Z^\top DZ=ZDZ^\top.
$$

These identities also follow from $L+L^\top=A^\top DA$. The [F19 crossing](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) changes the actor coordinates and the firing bits in opposite ways, leaving $Z$ unchanged in every extension.

**Minimality.** Suppose two histories are merged by a retained record. If their matrices differ, a single matrix entry supplies a two-probe request with different answers. Conversely the matrix evaluates all total-action requests and updates by $\star$ upon adjoining any specified old word. It is therefore the exact future quotient for these requests under common admission. Within a retained fibre, the minimum supplemental alphabet size is the number of distinct matrices there. Take the maximum over fibres when reusing the same alphabet.

A fixed record of arbitrary histories need not be finite if exact syntax is required. Here even unbounded histories on $N$ original names have at most $2^{N^2}$ different responses. The next argument counts exactly what information is lost on restricting tests to one probe.

**Scope of the extension.** The enlarged table retains each original indexed position. It may separate old names with identical profiles. If every new column must respect all old XOR equalities, it kills the radical and the following hidden effect is inaccessible. These are different experiments.

## The area hidden from every single probe

From here take a connected old comparison graph with at least one positive edge. Allow the starting names and their closure $S$ under sums of positive pairs as actors. All finite words of such actors are considered. Put

$$
q(x)=\sum_i x_i+\sum_{i<j}D_{ij}x_i x_j,\quad
R=\ker D,\qquad R_0=R\cap\ker q,\qquad t=\dim R_0 .
$$

The formula is the unique quadratic refinement with value one on each name. Its polar form is $B$. A positive sum of two ones has value one, so all available actors have charge one. On $R$ the charge is linear. No sign observation is being assumed.

**Theorem.** The responses indistinguishable from the identity on every table with at most one new probe form exactly

$$
\mathcal K=\bigwedge\nolimits^2 R_0
=\operatorname{span}\{uv^\top+vu^\top:u,v\in R_0\}.
$$

This is a central subgroup. Each nonempty fibre of all one-probe answers is an ordinary translate of this space.

**Necessity.** A probe of column $f$ as target and an old listener give $DZf=0$. Listening with that same probe gives $f^\top Zf=0$. For all $f$ the latter means $Z$ is symmetric with zero diagonal, called alternating in characteristic two. Moreover

$$
q(Zf)=f^\top Zf .
$$

Indeed after a partial change $y$, adding $a$ on the active branch changes $q(y)$ by $1+B(a,y)=f(a)$. The silent branch changes neither side. Thus every column lies in $R_0$. In a basis adapted to $R_0$ the alternating matrix has only the $R_0$ block. Conversely any such matrix passes all single tests and adds under $\star$ on either side since $DZ=ZD=0$. It remains to prove attainability.

## Why the full hidden space is attainable

Let $H=\{h\in R:S+h=S\}$. This subspace consists of the differences that can translate **every** available actor to another available actor. We use a precise result from the [indexed parity study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c84066ae63657d065eb833afe9a4362845bf7dec/new/report-parity/before/GEOMETRY.md#the-one-missing-bit-in-a-fibre). In the connected positive closure, $H\le R_0$ and $R_0/H$ has dimension at most one. The proof and its exceptional case are reviewed in the [dependency note](Sources.md).

For $h\in H$ and $a\in S$, use the two silent partners $a,a+h$. Their combined response is

$$
U(a,h)=ah^\top+ha^\top+hh^\top.
$$

Fix $h$. For a list of available $a_i$ summing to $r$, multiply their doublets. Each cross term $U(a_i,h)DU(a_j,h)$ equals $B(a_i,a_j)hh^\top$. Every term involving three doublets vanishes. Thus the product is

$$
rh^\top+hr^\top+q(r)hh^\top.
$$

Every $r\in R_0$ is a sum of original names. This realizes every wedge with one leg in $H$ and the other in $R_0$. Since at most one basis vector of $R_0$ falls outside a basis of $H$, these wedges span the entire exterior square. Central addition finishes the proof. A turn by a made actor can itself be expanded into old seed turns using $T_{T_a b}=T_aT_bT_a$. The response group is therefore the same for unrestricted seed words.

The dimension and the exact number of possible responses above each one-probe record are

$$
b=\binom t2,\qquad |\mathcal K|=2^b .
$$

These are operational possibilities. No probability on words or actor selections was used.

## Which distinctions must persist?

For $Z$ in a fixed one-probe fibre subtract a reference response. Write $K$ for the remaining alternating form on $E=R_0^*$. Restriction of old columns to $R_0$ reaches every element of $E$. Hence a new probe can point in any direction of $E$ and the new information is precisely $K(f,g)$.

**Why two directions matter.** For a wedge $u\wedge v$ the value is

$$
\begin{vmatrix}f(u)&f(v)\\g(u)&g(v)\end{vmatrix}.
$$

This is a binary area test, zero for parallel readings. An alternating form of rank $2s$ requires exactly $s$ such terms. Each term has rank at most two, and splitting off nondegenerate pairs attains the bound. Geometry here means a bilinear incidence structure. There is no assumed angle, length scale or area density.

**A fixed observational boundary.** If the new probes span a subspace of dimension $l$, their entire joint action table determines $\binom l2$ independent bits. Complete them to a basis of $E$. The missing entries are arbitrary. If the next request can bring one more probe of any direction and use all retained probes, exactly $l(t-l)$ additional bits are needed beyond that table. Those are the entries of the rectangular cross block. Each is testable, and together they suffice since the new diagonal is zero.

With two more arbitrary probes, all $b-\binom l2$ missing bits are necessary. This gives a precise future-memory requirement even when the present table shows no effect at all.

If the graph has several connected components, positive sums stay within components. Responses are block diagonal and the hidden spaces form a direct sum, with no wedges across components. An isolated seed has no such hidden pair. The population theorem below is stated for one connected component.

## The exact price of making a hidden effect

Charge one position per turn and allow every positively generated actor. The cost of making actors in advance is excluded. Fix a nonzero $K\in\mathcal K$ of rank $2s$ and put $U=\operatorname{im}K$.

**If $U\subseteq H$, the minimum is $2s+2$.** Indeed $U$ lies in the span of the actors. Every available actor has nonzero old profile, while $U$ is silent. Thus the span has dimension $m\ge2s+1$. For $n$ positions,

$$
2s=\operatorname{rank}(A L^{-1}A^\top)\ge 2m-n,
$$

by the rank inequality for a product through $n$ dimensions. This proves the lower bound.

Take a basis $u_1,\dots,u_{2s}$ of $U$ in which $K$ is represented by $I+J$ with $J$ all ones. This is possible because $I+J$ is alternating and squares to the identity in this even dimension, and nonsingular alternating forms admit paired bases. Take any $a\in S$. Use the actors

$$
a,\quad a+u_i\ (1\le i\le 2s),\quad a+\sum_i u_i .
$$

All are available and mutually silent. The sum of their outer products is $K$ since the constant and mixed terms cancel. Zero response needs no turns.

The four-turn star is the first case. If only seed turns themselves count as available, the price can rise. In this star the shortest seed word costs twelve by [exact breadth-first search](classes.log). A direct expansion realizes twelve as well. Conjugate the central turn by three leaves and the centre to realize the fourth actor, then include the three leaf turns.

## The exceptional cost is also exact

If $U\not\subset H$, the [exceptional geometry](Sources.md) identifies $P/H$ with even subsets of $2c$ sites, where $2c$ is divisible by four and at least eight. Available actors project to all pairs. The nonzero element of $R_0/H$ is the full set.

**The minimum now is $2c+2s-2$.** The projected actor span contains the full set, so even a basis of projected pairs has to cover every site. This needs at least $c$ pairs. The actor span also contains $U\cap H$ of dimension $2s-1$. The same rank inequality gives the bound.

For equality write $K=w\wedge h+K'$ with $w\in U\setminus H$, $0\ne h\in U\cap H$ and $K'$ supported in $H$ of rank $2s-2$. To see the splitting, contract $K$ with the functional on $U$ of kernel $U\cap H$ to obtain $h$. Choose $w$ paired with $h$ in a symplectic basis of $U$ for the inverse form. The perpendicular complement of that pair lies in $H$.

Partition the sites into $c$ disjoint pairs. Choose available lifts $a_i$ summing to $w$ by translating one lift within $H$. Use the doublets $a_i,a_i+h$. The sum of their outer products is $w\wedge h$ since $c$ is even. All these actors are mutually silent.

To include $K'$, replace the first doublet by $a_1+h$ and the $2s-1$ actors $a_1+v_i$, where the $v_i$ are a basis for $K'$ in the preceding $I+J$ representation together with its sum. For $K'=0$ just take the zero shift. These shifts sum to zero and their outer products sum to $K'$. The replacement costs exactly $2s-2$ extra positions.

## One invariant, two kinds of forgetting

There are two uses of the response matrix. For the extension experiment, $A$ records the actual leaf parities. For a fixed nondegenerate profile space $V$, take $A$ in that space and denote its comparison by $B$. All old columns then have the form $Bx$, and

$$
Gx+x=Z Bx,\qquad \lambda(x)=L^{-1}A^\top Bx .
$$

Alternatively embed the parity table in a nondegenerate space by adjoining private duals to its names. This realizes every column without changing old pairings. Both interpretations use the same triangular calculation.

Let $C$ be the attainable firing lists, $K_A=\ker A$ the position relations and $F=C\cap K_A$. Then

$$
C=\{v:u^\top L v=0\text{ for all }u\in K_A\},
\qquad L+L^\top=A^\top BA .
$$

The first equality follows by solving for the initial comparisons. The second makes the two orders of pairing agree whenever one argument is a relation. By dimension, $F$ is exactly the space pairing to zero on **both** sides of each restricted form, on $C$ and on $K_A$ separately. This is their common radical.

On the actual firing lists it is precisely the information missing from the net displacement. On the relations it measures which formal cancellations can really fire. Set $m=\operatorname{rank}A$, $d=\operatorname{rank}Z$, $h=\dim F$ and $e=\operatorname{rank}(L|_{K_A})$. Then

$$
m=d+h,\qquad n-m=h+e,\qquad n=d+2h+e.
$$

Every attainable displacement has exactly $2^h$ firing lists above it. This is an exact minimal record size if the change alone is retained. The final target itself, together with a known invertible word, would already determine the initial target. [All-word Lean proof](form/Word.lean).

## The geometry left after removing the hidden bits

Write $M=\operatorname{im}(I+G)$. The firing map descends through $C/F$ to $M$ by $v\mapsto Av$. On this quotient the ordered form becomes

$$
\chi(u,(I+G)x)=B(u,x).
$$

Indeed $v^\top L\lambda(x)=B(Av,x)$. The preceding radical identities give independence of representatives. This is the classical Wall form, recovered here by the same calculation that determines how many bits must be kept. In the previous order-three example $(I+G)^{-1}=G$ on the moving space, recovering the second comparison $B(u,Gv)$ of the [participation geometry](../participation/README.md). No order-three hypothesis is needed for the reduction.

**Completeness under linear recoding.** Say two presentations are equivalent if an invertible change of position coordinates preserves the actor map and the ordered form. The [classification proof](form/README.md) gives exactly the following invariants.

* The total action and the actual actor span $W$.
* The dimension and alternating status of the symmetric form on $K_A/F$.
* When it is alternating, the quadratic form $Q(Av)=v^\top L v$ on $W$.

The last expression descends exactly in this case. It assigns one to every actor and has polar form $B$. The proof splits off the symmetric space and removes the residual differences by explicit linear changes of coordinates. Examples show the need for each datum.

Every F19 crossing gives such a recoding. The converse fails. The four disconnected families of shortest words for the six-position return have the same linear invariants. Their histories remain distinguishable by a request for a former participant.

## The shortest word preserving reuse

Consider an arbitrary comparison-preserving action $G$ on $V$ and a prescribed actor span $W\supseteq M$. All nonzero actors of $W$ are allowed in this experiment. Hold the action and the span fixed. The second requirement keeps exactly the original target distinctions that a full list of firing questions can recover, up to reversible recoding.

**Sharp length theorem**

$$
n_{\min}=d+2h+\epsilon,\qquad
d=\dim M,\quad h=\dim W-d,\quad \epsilon\in\{0,1\}.
$$

The extra turn is necessary exactly when no presentation of that action and span, of any length, can give every actor charge one for a common quadratic refinement. The [complete proof and length spectrum](length/README.md) reduce this to at most sixteen extension tests, even for degenerate spans.

**Mechanism.** The movement already fixes $Q(u)=\chi(u,u)$ on $M$. Test extensions to $W$ with the required polar form. Their units must span. The only further failure is a four-dimensional quotient by the radical with two disjoint unit triangles, when the charge descends and $G$ exchanges those triangles. Unit turns preserve them separately. Otherwise a suitable extension lets one grow the moved space by $h$ turns and remove its $\dim W$ dimensions one at a time. In an obstructed case a single rank-preserving turn repairs the moved form before removal.

This settles the precise price of a hidden firing bit in the large-rank regime. Once the comparison on the prescribed spans has rank at least six, adding a dimension of actor memory at the same total action costs exactly two more positions. At smaller ranks the obstruction can appear or disappear. [Independent search on 6,099 cases](length/check.log).

## Recover geometry by measuring memory

Start with the ordered word, possibly with unknown, repeated or dependent actors. Allow adjacent forward crossings. Observe firing records over all targets in a nondegenerate space. The following single schedule works independently of the names and the target.

Move the first position to the last, leaving it there. Move the new first position to the penultimate place. Continue on the remaining prefix. This takes $\binom n2$ crossings. On each pair the firing bits transform by

$$
(r,s)\longmapsto(s,r+B(a,b)s).
$$

The unprocessed actors have been turned by the same isometry, so each pair of original positions meets with its original comparison. A bit moving right accumulates the triangular correction in its row. The final list, read in reverse, is exactly

$$
L\lambda=(B(a_1,x),\ldots,B(a_n,x)).
$$

**Only record sizes are needed to reconstruct the labeled geometry.** At each crossing count the attainable joint values of the left bit before and the right bit after on the same target. If comparison is zero, they coincide. If it is one, both direct comparisons vary independently, and all four pairs occur. Thus these sizes recover the entire comparison table.

At the end the base-two logarithm of the number of attainable answers on any chosen subset is the rank of its actors. Greedily select a basis. For every other actor, replacing a basis member by it preserves rank precisely when its coefficient there is one. This recovers every binary relation in at most $n+m(n-m)$ further size tests.

An unknown unused ambient space remains undetermined. The reconstruction is of the labeled span with its comparison. It uses support across attainable targets. It does not estimate probabilities. [Proof and control on 69,904 words](cost/README.md#one-fixed-sweep-recovers-an-unknown-geometry).

## A sharp storage and readback tradeoff

Now the word is known. Look through fixed visible positions, or windows, after each crossing. Let the initial possible firing patterns form an affine space of dimension $p$. This covers a complete displacement fibre, with $p=h$. Order positions by distance to the nearest window and keep an entry exactly when it adds an independent reading on that affine space. Let their distances be $c_1,\dots,c_p$ in increasing order and put $L_*(j)=\sum_{i=1}^j c_i$.

With an arbitrary supplemental record of $M_*$ possible values, capped at $2^p$, put $b_*=\lfloor\log_2 M_*\rfloor$. The exact minimum worst-case number of forward crossings to recover everything is

$$
L_*(p-b_*).
$$

For a deadline $T$, put $s=\max\{j:L_*(j)\le T\}$. The exact maximum number of cases answered correctly, even allowing errors on others, is

$$
\min(2^p,M_*2^s).
$$

These bounds include nonlinear records and adaptive commands on one evolving word. Across each distance boundary one crossing imports at most one bit. Summing the required imports bounds observation rank on each branch. An adaptive binary tree cannot get more leaves than that bound permits. Conversely read nearer independent positions first. The closer bits they traverse are known and the XOR changes can be undone. Store distant independent answers and use the remaining alphabet flexibility to balance branch lengths.

The [cost proof](cost/README.md) supplies the exact mean, optimal placement and entropy version. For independent positions and one end window the complete cost without storage is $\binom n2$. Dependencies can lower that number even with the same window and the same length.

## An entropy test the entire pair family misses

Use the five-leaf star with leaves $a,b,c,d,e$ and centre $s$. Its radical has basis $a+b,a+c,a+d,a+e$, all of charge zero. All four directions can translate a leaf within the positive closure. Thus there are six independent hidden entries $K_{ij}$. Choose probes against $b,c,d,e$ individually. They form the dual basis on those four directions.

Read entries in order $12,13,14,23,24,34$. Consider the eight equally weighted responses

$$
\begin{array}{cccc}
000000&001100&100101&111001\\
110110&011010&010111&101011 .
\end{array}
$$

[Star.obl](Star.obl) realizes all eight with actual positive-made actors. Entry $ij$ is toggled by the four-turn construction on the centre and the three leaves $a,i,j$. Commute the silent actors and cancel repeats. One word is empty and each other word has six positions.

**Every independent pair of probe directions is balanced.** The [exhaustive check](star.py) covers all 105 unordered independent pairs, including combined columns. The 35 different nonzero area questions all have four answers of each kind. Even every three-probe restriction has its full uniform law, as proved next.

Yet the parity $K_{14}+K_{23}$ is one in six cases out of eight. Its bias has magnitude $1/2$. The full uniform law gives 32 of each parity. The eight responses contain just three bits of entropy and the first three entries recover them all.

This extends the [earlier joint-entropy obstruction](../README.md) to the entire family of new pair comparisons. The weights here exhibit one allowed law. They are not assigned by the turn algorithm.

## Exactly which statistics can be seen?

Fix one fibre of all single-probe answers in the connected model. Let the random hidden effect be $K\in\Lambda^2 E^*$, an alternating form on the $t$-dimensional space $E=R_0^*$. We use bits of entropy throughout. A batch of probes acts on the **same sampled word**. The observation is the restriction of $K$ to their span. Separate batches used to compare laws need not see the same word.

For an exterior tensor $Y=\sum_i x_i\wedge y_i$ on $E$, set

$$
[K,Y]=\sum_i K(x_i,y_i),\qquad
\widehat\mu(Y)=\mathbb E_\mu(-1)^{[K,Y]}.
$$

In coordinates this pairs the independent upper-triangle entries. On $E^*$, $Y$ is an alternating matrix. Its rank is twice the smallest number of wedge terms, and its column span is the smallest subspace supporting it. These facts follow by successively splitting off pairs.

**Observation theorem.** Two laws agree on every batch of at most $k$ probes exactly when all their coefficients of rank at most $2\lfloor k/2\rfloor$ agree.

Indeed a batch spanning $U$ tests the coefficients supported on $U$. Those coefficients determine the entire restricted law by binary character inversion. A rank-$2j$ tensor fits precisely within a span of dimension at least $2j$ containing its support. All such directions are attainable as columns. If a higher rank remains, the laws proportional to $1\pm\eta(-1)^{[K,Y]}$ for a tensor of that rank agree on all admitted batches, even with full support for $0<\eta<1$.

Thus two probes distinguish deterministic responses. Distinguishing all **laws** requires $2\lfloor t/2\rfloor$ probes per batch. At odd $t$ the last direction is unnecessary for this purpose, since an alternating tensor has even rank.

## The sharp entropy theorem

Write $m_0=\lfloor t/2\rfloor$, $j=\min(\lfloor k/2\rfloor,m_0)$ and let $n_0$ be the largest odd integer at most $t$, taking $t\ge2$. Then $\binom t2=n_0m_0$. Suppose the entropy on every admitted batch of at most $k$ probes is as large as its attainable response space allows. Equivalently, each rank-$l$ span in range has a uniform table on its $2^{\binom l2}$ possible restrictions.

**Result.** Every individual mass is at most $2^{-n_0j}$. The full entropy range is

$$
n_0j\le H(K)\le n_0m_0 .
$$

The lower equality requires uniformity on exactly $2^{n_0j}$ responses. Every two distinct members of such a minimizing support differ by a matrix of rank at least $2(m_0-j+1)$. The upper equality requires the full uniform law.

For $j=0$ there is no constraint. For $j=m_0$ the observation theorem forces uniformity. For $0<j<m_0$ we prove two facts.

1. The low-rank coefficients that must vanish determine the expectation of a nonnegative polynomial of the kernel size, centred at any specified response.
2. There exists a law satisfying those tests whose other support points all fall on roots of that polynomial. Translating it computes the expectation at every centre and gives the atom bound.

The witness uses finite fields as a way to list actual binary matrices. The formulas add no operations to Obelisk. Every listed matrix can be made by the earlier word construction. The argument uses the geometry of alternating forms familiar from coding and design theory. The claim here concerns the exact probe and entropy problem for this response space.

## Lower bound from kernel sizes

Fix a possible response $K_0$. Write $X(K)=|\ker(K+K_0)|$. For $a\le j$, $X^a$ counts ordered $a$-tuples of vectors killed by $K+K_0$. Each such test has the same probability as under the full uniform law.

Indeed for a tuple $x_i$ the joint constraints are the vanishing of the functionals $(K+K_0)(x_i,-)$. Each character of their values tests a sum of $a$ wedges $x_i\wedge y_i$ up to a known sign from $K_0$. Its rank is at most $2a$. The observation theorem gives equality of all those moments, even though the joint constraints can involve more than $k$ named probes.

Put $\delta=t\bmod 2$ and

$$
P_j(X)=\prod_{i=0}^{j-1}(X-2^{\delta+2i}).
$$

Every possible nullity has parity $\delta$. Hence $P_j$ vanishes at the first $j$ possible kernel sizes, is nonnegative everywhere attainable, and is positive at $2^t$. Its expectation is fixed by the moments just proved.

Take the witness promised above, translated to contain $K_0$. Off the centre its differences have rank at least $2(m_0-j+1)$, so the polynomial vanishes there. Consequently

$$
\mu(K_0)P_j(2^t)\ \le\ \mathbb E_\mu P_j(X)
=2^{-n_0j}P_j(2^t).
$$

This proves the atom bound. [Lean](Character.lean) proves that products of up to $j$ pair signs determine the first $j$ moments. Each nonzero row cancels under translation by a vector it detects. The [polynomial argument](Bound.lean) then gives the atom comparison. Averaging $-\log_2\mu(K)$ proves the entropy bound. Equality forces the mass ceiling at each occupied point, so every other occupied point must give a root there. Mixing the witness with uniformity preserves all tests and, by continuity, attains the whole interval.

## Construct the witness in odd dimension

Let $F$ be the field of $2^{n_0}$ elements with absolute trace $\operatorname{Tr}$. First take $t=n_0$ odd and identify $E$ with $F$ as a binary space. Use equally all $j$-tuples of field elements $b_i$ in the alternating forms

$$
K_b(x,y)=\operatorname{Tr}\sum_{i=1}^j b_i(xy^{2^i}+x^{2^i}y).
$$

**Distance.** In the trace pairing, the equation for a radical vector $x$ is

$$
L_b(x)=\sum_{i=1}^j
\left(b_i x^{2^i}+(b_i x)^{2^{n_0-i}}\right)=0.
$$

Raise it to $2^j$ and use $x^{2^{n_0}}=x$. The resulting polynomial is nonzero for $b\ne0$. The two families of exponents are indexed by $j+i$ and $j-i$, all distinct and below $n_0$. Its degree is at most $2^{2j}$. Thus nullity is at most $2j$, and at most $2j-1$ by odd parity. Differences have the same form. This also proves distinctness.

**Probe balance.** Write a nonzero rank-$2s$ test, $s\le j$, as $\sum_{\nu=1}^s x_\nu\wedge y_\nu$ with the $2s$ vectors independent over the binary field. Let $v$ be the row of these entries in paired order, $J$ the matrix swapping each pair and $v_i$ the entrywise $2^i$ power of $v$.

A nonzero expectation would require $vJv_i^\top=0$ for $1\le i\le j$ by nondegeneracy of the trace pairing. Raising these equations to powers of two makes $v_0,\ldots,v_s$ mutually perpendicular. They are independent over $F$, impossible in a nondegenerate alternating space of dimension $2s$.

## Construct the witness in even dimension

For the independence just used, a relation among $l$ successive rows from $v_0$ would give a nonzero binary-linear polynomial of degree at most $2^{l-1}$ vanishing on the binary span of all $2s$ entries. This is impossible for $l\le2s$. Shifting the rows by Frobenius preserves independence.

Now let $t=n_0+1$ be even. Identify $E$ with $F\oplus\mathbb F_2$. Use the preceding trace construction with only $j-1$ coefficients on the field coordinates, and add the following form for one independent field parameter $a$. Write $l_a(x)=\operatorname{Tr}(ax)$.

$$
\begin{aligned}
D_a((x,u),(y,v))={}&\operatorname{Tr}(a^2xy)+l_a(x)l_a(y)\\
&+u\,l_a(y)+v\,l_a(x).
\end{aligned}
$$

It is alternating because trace is unchanged by squaring. Use all parameter tuples equally.

**Distance.** Compare two choices and put $c=a+a'$. Use $L_b$ for the difference in the first $j-1$ coefficients. If $c=0$ and the forms have different parameters, the odd-dimensional bound on the field coordinates gives nullity at most $2j-3$, plus one for the extra bit. For $c\ne0$ a vector $(x,u)$ in the radical must satisfy

$$
l_c(x)=0,\qquad L_b(x)+c^2 x=(u+l_a(x))c.
$$

The left side has kernel dimension at most $2(j-1)$ by the polynomial argument, now with a nonzero middle term. The right side ranges over a line. Thus there are at most $2^{2j-1}$ possibilities for $x$, each determining $u$. Even parity improves the nullity bound to $2j-2$, as required. This proves distinctness and separation. It remains to verify that all low-rank tests are balanced.

## The last balance test reduces to an odd cycle

Write a rank-at-most-$2j$ test as $Y+e\wedge w$, where $e$ is the extra binary coordinate and $Y$ is on the field coordinates. If $Y=0$ and $w\ne0$, $l_a(w)$ is balanced. If $0<\operatorname{rank}Y\le2j-2$, the odd construction balances it. Otherwise $Y$ has rank $2j$ and $w$ lies in its support $U$, since adding a wedge with $w$ outside would raise rank by two.

Write $Y=\sum_{\nu=1}^j x_\nu\wedge y_\nu$ as before. The first $j-1$ coefficients already balance the test unless $vJv_i^\top=0$ for $1\le i<j$. In this last case put

$$
z=\sqrt{\sum_\nu x_\nu y_\nu}.
$$

The test on $D_a$ equals $l_a(z+w)+\sum_\nu l_a(x_\nu)l_a(y_\nu)$. If $z\notin U$, translate $a$ by a trace functional vanishing on $U$ but taking one on $z$. The value flips, proving balance.

**Suppose instead that $z\in U$.** Express $z$ as a binary combination of the entries of $v$, with coefficients $c_i$. The quadratic form on $F^{2j}$

$$
Q(X)=\sum_\nu X_{2\nu-1}X_{2\nu}+\sum_i c_i X_i^2
$$

vanishes on $v$ and all its Frobenius shifts. Its polar form is $J$. The surviving equations make any $j$ consecutive shifts pairwise perpendicular. They therefore span a totally singular $j$-space. Consecutive spaces intersect in dimension exactly $j-1$ by the preceding independence argument. After the odd number $n_0$ of shifts the first space returns.

## Why the odd cycle cannot exist

Over the field $F$, fix the first totally singular $j$-space $L$. Color each such space $M$ by the parity of $\dim(L\cap M)$. We prove that adjacent spaces $M,N$, sharing a hyperplane $H'$, have opposite colors.

Put $r=\dim(L\cap H')$. Since $L^\perp=L$, the pairing of $L$ with $H'$ has rank $j-1-r$. Thus $L\cap(H')^\perp$ has dimension $r+1$. Its image in $(H')^\perp/H'$ is one singular line. This quotient is a nondegenerate quadratic plane with the two distinct singular lines $M/H'$ and $N/H'$. They are its only ones, since in those line coordinates the quadratic form is a nonzero multiple of $xy$.

The image must therefore be exactly one of the two lines. The intersection dimensions with $L$ are $r+1$ and $r$, in some order. Each shift flips the color. Returning after an odd number of shifts is impossible.

This excludes $z\in U$, completes the even construction and proves the entropy theorem. The finite-field facts used here are elementary. The field trace is nonzero since $n_0$ is odd and $\operatorname{Tr}(1)=1$. Multiplication by a nonzero element is onto, so the trace pairing is nondegenerate. Squaring permutes the field, giving the unique square root.

**Independent checks.** [Integer computation](entropy.py) enumerates the full alternating spaces through dimension seven. It checks every low-rank character of the nontrivial witnesses, the first failing rank, the exact moment bound and the required ranks of differences. In dimension eight it also checks difference ranks for the first two nontrivial budgets. [Log](entropy.log). No floating point or sampling enters these tests.

## Back to the upper disk

Consider the eight-word star population. Let $X=(-1)^{K_{23}}$ and retain $K_{14}$. Both entries are balanced. They disagree in six of eight cases. In each retained fibre the probability of disagreement is $3/4$. Therefore the absolute conditional bias is $1/2$ on **every** retained answer.

In the [December 21 coordinates](../README.md), the depth is $d=|\mathbb E X|$, unresolved variance is $U$ and $r^2=d^2+U$. Thus

$$
d=0,\qquad U=\tfrac34,\qquad r=\sqrt3/2,\qquad
H(X\mid K_{14})=h_2(1/4).
$$

Here $h_2$ is binary entropy in bits. Constant absolute conditional bias puts the example exactly on the sharp upper envelope. With the full uniform law on the 64 matrices, the same two entries are independent. The same retained question gives $U=1$ and one conditional bit. Both populations maximize entropy on every batch of at most three probes. The difference appears only in a joint observation using four directions.

Mix the eight-word law with the full uniform law, giving the former fraction $\alpha$. The single answers remain balanced. The conditional bias magnitude is $\alpha/2$ and the radius is $\sqrt{1-\alpha^2/4}$. The whole segment consists of maximal laws for every three-probe test. No actual mixing instruction follows.

This is the operational content of a point moving on the disk. The input being averaged is a population of reusable responses, the retained record is specified, and the answers belong to the same sampled history. Using two independent samples would discard the correlation.

## Which records can hide a bit completely?

The observation theorem has an exact conditional version. Fix any linearly independent list of revealed parity questions with span $L\subset\Lambda^2 E$. Call their answer vector $R$. Assume all tests in $L$ have rank at most $2j$, so $R$ is uniform under every allowed law. Ask a further signed question $X=(-1)^{[K,Y]}$ with $Y\notin L$ of rank at most $2j$. Write $m(R)=\mathbb E(X\mid R)$.

**Conditional classification.** The possible functions $m$ are exactly those with $|m|\le1$ whose Fourier coefficients at $\ell\in L$ vanish whenever

$$
\operatorname{rank}(Y+\ell)\le 2j.
$$

Indeed the coefficient is precisely $\widehat\mu(Y+\ell)$. Conversely give each matrix $K$ the mass

$$
2^{-b}\bigl(1+(-1)^{[K,Y]}m(R(K))\bigr).
$$

It is nonnegative and sums to one by independence of the questions under the counting reference. Its only new Fourier terms are the allowed ones on $Y+L$. It has the stated conditional mean and retains all required batch laws. The counting reference is useful for constructing a witness. The necessary condition holds for every input law.

There is a dichotomy. If the entire coset has low rank, the answer is always fully hidden. If one term has higher rank, put any multiple in $[-1,1]$ of its record character in $m$. This realizes every radius of the balanced disk on the sharp conditional envelope, with the same observed batch laws. If $Y$ belongs to $L$ instead, recovery is already exact.

## The entire conditional entropy region

At $t=4$ use the fixed record $R=(K_{12},K_{13},K_{14})$ and ask $X=(-1)^{K_{23}}$. Retain maximal entropy in every test through three probes. The record is uniform because every nonzero combination has rank two. The coset has rank four exactly when its $14$ coefficient is one. Hence

$$
\mathbb E(X\mid R)=(-1)^{K_{14}} f(K_{12},K_{13})
$$

for an **arbitrary** four-entry real function $f$ in $[-1,1]$. These statements also follow by evaluating the four-dimensional alternating determinant. With $g(p)=h_2((1-p)/2)$, put $U=r^2$ and let $v$ be the fractional part of $4U$. The full region is

$$
\boxed{\quad
\frac{\lfloor4U\rfloor+g(\sqrt{1-v})}{4}
\ \le\ H(X\mid R)\ \le\ g(\sqrt{1-U}) .
\quad}
$$

Indeed $U$ is the average of the four entries $u_i=1-f_i^2$. Conditional entropy is the average of $\phi(u_i)=g(\sqrt{1-u_i})$. Its derivative on the interior is $\operatorname{atanh}(p)/(2p\ln 2)$ with $p=\sqrt{1-u}$. The ratio $\operatorname{atanh}(p)/p$ increases strictly by its power series, so $\phi$ is strictly concave.

Equal $u_i$ give exactly the upper equality. Pushing any two interior entries apart at fixed sum until one hits an endpoint decreases the sum. Thus the minimum has at most one fractional entry, giving the lower expression including both endpoints. The box slice at fixed sum is connected and every choice is realizable, so no intermediate value is missing. At $U=1/2$ the range is $0.5$ through approximately $0.6008760367$ bits.

## When the whole population must carry extra entropy

In the same six-bit example let $H_c=H(X\mid R)$. Splitting the six entries into the three recorded ones, the requested bit, and two remaining bits gives

$$
3+H_c\ \le H(K)\le\ 5+H_c .
$$

The upper bound is attained for every allowed $f$ by the constructed density, which leaves the other two bits free and uniform. **The lower bound is attainable at a given radius, and equality forces the upper conditional envelope.**

To prove necessity, equality makes $K_{24},K_{34}$ deterministic given $(R,X)$. Write the other triple as $T=(K_{34},K_{24},K_{23})$. For every nonzero three-bit vector $q$, define $m_q(s)=\mathbb E((-1)^{q\cdot T}\mid R=s)$. The only allowed record frequencies $p$ obey $p\cdot q=1$, by the same alternating determinant. Thus $m_q(s+q)=-m_q(s)$.

At each $s$, the conditional law of $T$ is on at most two points. If there are two, let their difference be $w_s$ and let $\beta_s=|\mathbb E(X\mid R=s)|$. For the four $q$ with $q\cdot w_s=1$, the magnitude of $m_q(s)$ is $\beta_s<1$. All other magnitudes equal one. Thus each of the four distinct neighbors $s+q$ also has two points and the same $\beta_s$. Every nonempty class with a given $\beta_s<1$ has at least five vertices out of eight.

A deterministic vertex cannot itself be one of those neighbors. In fact the conditional bias magnitude repeats on pairs differing only at the third record coordinate. We must still rule out a mixture of deterministic and two-point vertices.

## Rigidity of the lower equality

Put $w_s=0$ at deterministic vertices. The condition $|m_q(s)|<1$ is now exactly $q\cdot w_s=1$. Its invariance under $s\mapsto s+q$ reads

$$
(s+t)\cdot(w_s+w_t)=0\qquad\text{for every }s,t .
$$

If there is a deterministic vertex, translate it to the origin. Then $s\cdot w_s=0$ and $s\cdot w_t=t\cdot w_s$. Testing $t$ at basis vectors proves that $s\mapsto w_s$ is linear and alternating. Every nonzero $w_s$ has third coordinate one, since two conditional points must differ on the requested answer. A linear subspace with that property has dimension at most one. Alternating rank is even, forcing all differences to vanish. So either all vertices are deterministic or every vertex has the same two-point bias magnitude by the preceding count.

**Sharp construction.** The eight-word example determines all entries from $R$. Translate that population by toggling only $K_{23}$, an attainable four-turn change. Mix the original and translated populations in proportions $(1+\beta)/2$ and $(1-\beta)/2$. Each satisfies the same local maximal tests. At each record the two completions differ on exactly the requested bit. This gives

$$
U=1-\beta^2,\qquad H_c=g(\beta),\qquad H(K)=3+g(\beta).
$$

For this same conditional law the upper total entropy is $5+g(\beta)$. Interpolating between the two witnesses fills the interval without changing $R$ or the conditional answers. Thus on the conditional envelope and at fixed radius, two full bits of population entropy remain adjustable. The equilibrium value $\beta=1/\sqrt2$ can be approached by rational occurrence frequencies. Exact attainment on this envelope requires irrational conditional probabilities, which finite equal-count occurrences cannot supply.

## One sign survives both entropy readings

Even fixing the radius and both single-answer entropy values can miss a necessary feature of an optimal population. Suppose $|f|=\beta>0$ at all four entries. The lower total $3+g(\beta)$ is attainable for this specified $f$ **exactly when its four signs multiply to minus one**.

**Necessity.** If the lower total holds, for each $s$ there is a unique most likely value $y_s$ of $T$, with mass greater than half. Every nontrivial character of the conditional triple therefore has sign determined by $y_s$. The preceding sign flip gives

$$
(s+t)\cdot(y_s+y_t)=1\qquad(s\ne t).
$$

Replace each $y_s$ by $y_s+y_0$. This sets $y_0=0$ without changing the four-sign product. Thus $s\cdot y_s=1$ for $s\ne0$. For distinct nonzero $s,t$ expansion gives $s\cdot y_t+t\cdot y_s=1$. Set $t=e_3$ and sum over $s=e_1,e_2,e_1+e_2$. The first terms cancel. The third bits of the three $y_s$ sum to one. Including the normalized zero vertex gives precisely an odd number of negative signs at records with third bit zero.

**Sufficiency.** The eight-word example has one of these patterns at $\beta=1$. Translating either of the first two record bits permutes the four entries transitively. Toggling the requested answer reverses every sign. Together these give all eight odd patterns, since either one sign or three are negative. Mix the selected population with its answer toggle as before. Each translation is itself an attainable hidden response.

At $\beta=0$ the sign condition disappears. [Exhaustive verification](disk.py) finds 64 optimal eight-point supports, and checks the obstruction to mixing one-point and two-point conditional fibres. This sign is a relation between conditional answers. No identification with a spatial orientation or a signed interaction angle is needed.

## A nonlinear saving of exactly one bit

Call a population affine if it is uniform on a translate of a binary subspace of responses. It can be generated by independent fair choices of which fixed hidden words to append. More generally, consider the **dimension of the affine span** of the support of any population. Keep all pair and triple tests maximal.

**For every $t\ge3$ the smallest possible affine dimension is $t$. Every law in that dimension is uniform on the entire affine space.** Hence at odd $t$ the minimum entropy is achievable by affine populations. At even $t\ge4$ it takes precisely one bit more to do it that way. Every entropy minimizer then spans at least $t+1$ dimensions.

Translate a supporting affine space to a subspace $W$. For each nonzero $x$, the map $K\mapsto K(x,-)$ must cover every functional killing $x$. Otherwise some $K(x,y)$ is fixed with $y$ independent of $x$. Therefore $\dim W\ge t-1$. At equality these maps are bijections, so all nonzero members of $W$ are nonsingular. This is impossible at odd $t$.

At even $t$, the determinant of an alternating matrix is the square of the sum, over perfect matchings, of products of the matched entries. In the determinant expansion, reversing the first cycle longer than two cancels those permutations in pairs. The remaining products give the square. On $W$ the matching sum has degree at most $t/2<t-1$. Its sum over the whole binary parameter cube is zero modulo two since each monomial misses a variable. It cannot equal one everywhere except the origin.

For attainment on the field of $2^t$ elements take
$K_a(x,y)=\operatorname{Tr}(a(xy^2+x^2y))$.
For independent $x,y$ the multiplier $xy(x+y)$ is nonzero. The trace is a nonzero functional even at even $t$, since its defining polynomial has degree $2^{t-1}$ and cannot vanish on the entire field. Thus these forms pass every pair test. Their dimension is exactly $t$ by the bound just proved.

Finally a nonuniform law on a minimal supporting space has a nonzero coefficient at some nonconstant character there. That character cannot be the restriction of any pair test, even up to sign. Uniformity on one of its level hyperplanes would therefore still balance every pair, contradicting minimality. This proves the assertion for arbitrary weights.

## Fixing one hidden XOR costs a full bit

On the six-position star there is a stronger result. **If any nontrivial XOR of the six hidden entries is fixed, the least possible entropy is four bits, whenever the promise is compatible with maximal pair tests.** This includes arbitrary laws on the promised set. In particular every optimal eight-point support spans all six dimensions.

Return to the ordering $R=(K_{12},K_{13},K_{14})$ and $T=(K_{34},K_{24},K_{23})$. A rank-two parity cannot be fixed. Any rank-four parity can be written as $K_{14}+K_{23}$ in a suitable basis, by splitting it into two independent pairs. A translation changes a prescribed one into a zero. Write

$$
R=(x,z),\qquad T=(y,w),\qquad x,y\in\mathbb F_2^2,\qquad z,w\in\mathbb F_2 .
$$

In these coordinates the promise is $z=w$. A nonzero character with coefficients $(u,a;v,b)$ on these variables is required to vanish in expectation whenever $u\cdot v+ab=0$.

**Four free bits are forced.** Consider any nonzero character of $(x,y)$. If $u\cdot v=0$, it is already tested. If $u\cdot v=1$, add the promised parity, so $a=b=1$. Its value is unchanged on the support and it is now tested. Thus $(x,y)$ is fully uniform. This proves the lower bound by projection.

**All completions.** Only $z$ remains. Its signed conditional mean $m(x,y)$ may have Fourier terms exactly at

$$
\{(u,v):u\cdot v=1\}.
$$

Indeed using either $z$ or $w$ gives $ab=0$. The terms using neither or both have already been handled. Every such function with $|m|\le1$ therefore works. Taking it to be a single allowed character gives four bits of total entropy. Taking zero gives five bits. Scaling fills the entire interval.

Here a restriction on the eligible population raises the minimum entropy. It prevents the nonlinear eight-point support while keeping every pair and triple observation maximal.

## All twelve ways to pay exactly four bits

Equality requires $m(x,y)$ to take only values $\pm1$. We can classify these functions without searching over populations.

Associate $(u,v)$ with the two-by-two matrix whose first column is $u$ and second column is $v$ with coordinates exchanged. The determinant is $u\cdot v$. The six allowed frequencies are the invertible matrices. They split into two triples, each a binary plane with zero removed. Indeed take

$$
A=\begin{pmatrix}0&1\\1&1\end{pmatrix}.
$$

Then $I+A+A^2=0$. The first triple is $I,A,A^2$. Left multiplication by any other invertible matrix gives the disjoint second triple. The planes are complementary.

Use dual coordinates for these planes. The allowed expansion is now

$$
m=F(i)+G(j)
$$

for two independent two-bit coordinates $i,j$, with each summand centred. If both are nonconstant, their sum has at least three distinct values. Thus only one summand can be nonzero. A balanced sign function on four points is a signed nonconstant character, since any two points form an affine line.

There are exactly six choices of frequency and two choices of sign. Each of these twelve populations is uniform on sixteen responses. Equivalently, the first fixed XOR forces a second independent fixed XOR at the minimum. If two independent XORs are prescribed compatibly, these prescriptions alone and maximal pair tests force uniformity on their common sixteen responses. To see this, the second XOR must involve $z$ after using $w=z$, because $(x,y)$ is uniform. It then fixes $z$ everywhere.

The [finite check](affine.py) verifies every Boolean completion on the sixteen projected values. It also checks all 28 possible rank-four promises and the 56 compatible planes of two homogeneous promises. Every response in these populations has a positive-construction realization by the preceding wedge theorem.

## The cost of a nearly fixed XOR

Return to the four signs of $f$ at constant magnitude $\beta>0$. When their product is positive, their sign exponent is affine on two bits. Write it as $l\cdot x+c$. Replacing $w$ by $w+l\cdot x+c$ and $y$ by $y+zl$ preserves the test family. In the frequency condition the two extra dot products cancel. This reduces to the case where $C=z+w$ is zero with probability $p=(1+\beta)/2$ independently of $R$. Put $q=1-p$.

Let $P,Q$ be the subprobabilities of $(x,y)$ on $C=0,1$ respectively. For each nonzero frequency $(u,v)$, the Fourier coefficients of $P,Q$ coincide up to sign. Indeed for $u\cdot v=0$ their sum vanishes, and for $u\cdot v=1$ their difference vanishes by testing with $C$ added. At frequency zero they are $p,q$. Parseval therefore gives

$$
16\sum P^2=p^2-q^2+16\sum Q^2\le p^2+3q^2.
$$

The last inequality holds since $Q$ has mass $q/4$ above each $x$. Conditional on $C=0$, entropy is at least that of $(x,y)$, which is at least $-\log_2\sum (P/p)^2$ by convexity. On either attained value of $C$, the uniform $R$ still gives three bits. The chain rule gives

$$
H(K)\ge 3+g(\beta)+p\max\{0,\,1-\log_2(1+3(q/p)^2)\}.
$$

At $\beta=1$ the full extra bit is sharp. At equilibrium $\beta=1/\sqrt2$ the positive-product law needs **at least 4.3502 bits** while a negative-product law can use approximately **3.6009 bits**. Both cases have identical radius, conditional entropy and complete statistics through three probes. Whether the bound at intermediate biases is sharp remains open.

## What is forced without a law?

The number and arrangement of possible responses are forced by the old comparisons and the admitted constructions. The classification determines which questions can still distinguish two histories. It also determines how much of a distribution can be visible at once. None of these statements uses a law of visitation.

There is one particularly direct test of a proposed measure. Within a fixed one-probe fibre every hidden wedge has a realizable old word. Appending it translates the response by that wedge while preserving every single-probe answer. If a probability on the fibre must itself be unchanged under all these continuations, all singleton masses agree, since the translations act transitively. Conversely uniformity suffices. It is enough to require invariance under words producing a wedge basis.

Permission to apply those words is weaker. The eight-word law and the full uniform law both live on the same machine and pass identical maximum-entropy tests through three probes. If full support is required, mixing either with a positive fraction of the uniform law preserves the tests. Their four-probe statistics still differ.

**Remaining frontier.** To turn this invariant measure into an execution frequency requires an independently established invariance requirement or a rule generating those frequencies. A reversible continuation can be available without ever being selected. Nothing here assigns one particular charge direction to a packet address or supplies the 512-to-one event ratio.

What has changed is the available test. A proposed identification must say which old expressions survive extension, which directions the experiment can jointly inspect, and whether its observed law distinguishes the higher-rank correlations. The six-position star supplies an executable counterexample to any inference from maximal pair answers alone.

[Detailed sources and qualifications](Sources.md) · [Replay and proof status](Replay.md) · [Earlier entropy atlas](../atlas/Obelisk-atlas.pdf)
