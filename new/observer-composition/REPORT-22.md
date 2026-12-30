# 22 · How much do all the extra retests buy?

[21.1 · Exact invariant](REPORT-21.md) · [Lean](history/proof/Paths.lean) · [Census](history/trees.py) · [Class sizes](history/trees.json) · [Compare the records](history/index.html)

**A large finite gain coexists with no change in the exponential rate of the worst remaining ambiguity.** At rank four, for a fixed singleton return of length eight, arbitrary strict retests reduce the worst ambiguity from 18,816 histories to 24. The number of distinguishable records grows at a strictly greater exponential rate than for a single successful run. The largest group still indistinguishable grows at the same exponential rate as before.

This addendum compares the independently updated [Relational Origin 13](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bab659d9/new/relational-origin/REPORT-13.md) and [14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bab659d9/new/relational-origin/REPORT-14.md) with the stronger test of [21 §2](REPORT-21.md). The new [peer sources](history/update/pins.tsv) supplement the [original pins](history/pins.tsv). The strict **endpoint** rate and its ambiguity rate are from Origin 14. The rates proved below are for the **complete retest**.

## 1 · The finite gap

A strict lift undoes the entire step on a second forward use of that actor. The integer reflection of Origin 13 realizes the full reduced path on one successful run. In the stronger experiment we may additionally test all other prepared inputs with their own partial guards. By [Paths.exact_retest](history/proof/Paths.lean) this retains both the reduced path and the tree of visited reduced prefixes. A single equipped system realizing that maximum is constructed in 21. An implementation must actually have those test inputs and access to the results. The directed law of Origin 13 has a separately oriented inverse and unbounded integer precision. Given that law, its incoming column recovers the whole fixed-actor history and its start.

Here are the exact counts **per old singleton effect**. A singleton *record* below means just one spelling in its class.

| Endpoints | Words | Strict endpoint classes | Largest | Strict retest classes | Singleton records on retest | Largest after retest |
|---|---:|---:|---:|---:|---:|---:|
| Same | 991,872 | 427,609 | 18,816 | 913,816 | 885,120 | 24 |
| Distinct silent | 1,075,200 | 442,788 | 7,872 | 974,048 | 937,216 | 18 |
| Hit | 1,053,864 | 439,856 | 7,872 | 959,424 | 924,240 | 18 |

[trees.py](history/trees.py) takes every successful opening of seven calls from 1 and every eighth actor giving the desired endpoint. It tests full span on the original profiles. The [same three orbits](history/liftcounts/COUNTS.md) cover all 225 singleton effects. Each reduced stack is encoded as a string of nonzero hexadecimal digits, with zero denoting the empty stack. A final stack of length eight already specifies the word. Otherwise the script groups by the final vertex and the **set** of all visited vertices. It reproduces the three passive counts, their singleton counts and their maxima from Origin 14, and checks a maximizing tree for each retest row again by counting walks that visit exactly all its vertices. The multiplicity histograms are [saved here](history/trees.json).

For example at input 1 use actors 2, 3, 6 and 10. They hit the start and span the four-dimensional space. Walk out and immediately back with each in any order. These $4!=24$ histories fix just 1 and have exactly the same visited tree, with four leaves at the root. Covering that tree and returning in eight calls allows only such orders. The maximum over all trees is the finite computation above. Even granting the full retest signature leaves a worst-case five-bit index at eight. This is conditional static storage. If the observer receives only that signature, no amount of processing can supply the index.

## 2 · Exact growth for a fixed complete action

Fix a feasible nonempty word effect $g$ in the finite generated space, its actor span $W$ of dimension $r\ge2$, and one successful start $x$. Put $q=2^{r-1}$. Write $N_n$ for the number of different retest signatures of length $n$ for $g$, and $M_n$ for the largest number of words for $g$ giving one such signature. Take limits through attainable lengths. These numbers describe the universal strict test. They do not count the size of the testing apparatus.

**Theorem 22.1.** At $q=2$ one has $N_n=\Theta(n^3)$. For $q>2$, let $u>1$ be the unique solution of

$$ (q-1)^2(u-1)u^{q-3}=1,\qquad \alpha=(q-1)u^{q-2}.$$

Then

$$ N_n=\Theta(\alpha^n),\qquad q-1<\alpha<q.$$

For every $q\ge2$,

$$\boxed{\lim M_n^{1/n}=2\sqrt{q-1}.}$$

The respective factors in rank four at full span are approximately 7.818932 and 5.291503. The maximum rate of additional bits for spelling given the complete signature is $\log_2(2\sqrt{q-1})$ per call. In the rank-one case there is just one spelling per attained length.

### Counting trees with an endpoint

By [Origin 09 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) the accessible graph on $x+W$ after deleting isolated points has degree $q$. Each edge has a unique actor. Its tree of reduced walks from $x$ has $q$ children at the root and $q-1$ elsewhere. Every extension by a hit either backtracks on the last edge or grows a unique child. At each vertex the possible next letters give precisely the incident edges. Therefore the retest signatures before imposing final effect are finite connected rooted subtrees with a marked terminal vertex.

A tree with $e$ edges and terminal depth $k$ requires at least $m=2e-k$ steps. Each edge off the terminal path must be crossed both ways. Each edge on the path must be crossed at least once. Visiting all branches before advancing along the terminal path attains the bound. Apart from the edgeless case, any even surplus can be spent on a visited edge.

Let $G(z)$ count one optional side branch by minimum duration. An absent branch costs zero. A present branch costs two for the edge and permits $q-1$ new optional branches, in distinguishable positions. Thus

$$G=1+z^2G^{q-1}.$$

Marking the root as endpoint gives $G^q$. At depth $k\ge1$ there are $q(q-1)^{k-1}$ path choices. The two ends have $q-1$ free positions apiece and each internal vertex has $q-2$. The generating series by minimum duration is consequently

$$A(z)=G^q+\frac{qzG^{2q-2}}{1-(q-1)zG^{q-2}}.$$

For $q=2$ this is the line. On each side choose the extent of the interval visited, then choose an endpoint in that interval. There are $O(n^3)$ choices through cost $n$. Choosing both extents between $n/10$ and $n/6$ and any endpoint at a depth of the desired parity gives $\Omega(n^3)$ choices even with a fixed amount of slack. Pad to the desired length by traversing one visited edge and back.

For $q>2$ the positive branch of $G$ starts at 1. The function $z^2=(G-1)/G^{q-1}$ increases until $G_*=(q-1)/(q-2)$. The denominator in $A$ vanishes earlier, at $G=u$, since $(q-1)^2(G-1)G^{q-3}$ increases from zero to more than one by $G_*$. Let $\rho=1/\alpha$ be the corresponding $z$. The series for $G$ converges in a larger disk. Indeed iterate its defining equation from 1 at any slightly larger positive argument with a finite fixed point. The nonnegative polynomials increase coefficientwise and are bounded there by the fixed point. The denominator has a simple zero at $\rho$ by positive derivative of the subtracted term. This is the only zero on or inside that circle. Equality in the triangle bound would require the positive terms of degrees one and three to have phase one. The numerator is strictly positive at $\rho$. Subtract the resulting positive multiple of $1/(1-z/\rho)$ and the remainder is analytic in a larger disk. Thus the coefficient of $z^m$ is $\Theta(\alpha^m)$. Summing through $n$ has the same exponential order.

The formula gives $\alpha>q-1$. To see strict loss relative to $q$, a minimum traversal uses each edge at most once in each direction. It cannot contain three identical consecutive letters. Of the $q^3$ three-step continuations from any vertex, $q$ are such triples. Hence the number of minimum traversals grows at most as $(q^3-q)^{m/3}$ up to a constant. Each marked tree has one, so $\alpha<q$.

### Restoring the prescribed effect

The upper bounds continue to hold upon restriction. For the matching lower bound take $c=2r+4$ and a distinct marked tree for each minimum walk signature of length $n-c$. In the line case use all the padded choices just described at length $n-c$. Complete each walk to the exact effect in $c$ steps using the bounded repair of Origin 09. For a fixed final signature and fixed suffix of $c$ letters, reverse those letters on the stack to find the old terminal stack. The old visited tree can differ from the final one only by a subset of at most $c$ newly visited vertices along this suffix. There are at most $2^c$ such subsets and at most $(2^r-1)^c$ suffixes. This constant bounds the collapse, proving the required lower bounds within the exact fibre.

### Why the worst ambiguity keeps its exponent

Fixing the visited set can only decrease the number of walks to a given vertex. For depth $k$, an upper bound on the number of $n$-step walks to a specified vertex is
$$(2\sqrt{q-1})^n(q-1)^{-k/2}.$$
Induct using one predecessor at depth $k-1$ and $q-1$ at depth $k+1$, and at the root use $q\le2(q-1)$ as in Origin 14.

For the reverse bound fix a ball of radius $L\ge1$ in the reduced tree. Begin with a fixed tour of every edge both ways returning to the root. Then take **any** closed walk of length $2j$ from the root inside that ball. End with a fixed word of effect $g$ of the required parity, chosen once per attained parity. Every walk has the same visited set after adding the fixed suffix and the same final reduced word. Its initial loops use only actors of $W$ and return to $x$. They restore every point of the domain $x+W^\perp$, and the suffix already forces the exact domain. All words are distinct because the original starting point and actor sequence determine the walk.

The ball contains the rooted tree of height $L$ with $q-1$ children everywhere before the leaves. Its adjacency matrix has a positive eigenvector constant at depth $i$ with value

$$(q-1)^{-i/2}\sin\!\left(\frac{(i+1)\pi}{L+2}\right)$$

and eigenvalue $\lambda_L=2\sqrt{q-1}\cos(\pi/(L+2))$, by the sine recurrence. The root entry of the even matrix power is at least $\lambda_L^{2j}$ times the squared root coordinate of the normalized eigenvector. Every other spectral contribution is nonnegative. For fixed $L$ the tour and suffix have bounded cost. First let $n$ grow, then let $L$ grow. This gives the claimed limit. No exchange of moving cutoffs or probability law is needed.

## 3 · Crossing versus physical splitting

The directed construction of Origin 13 is a useful countercheck. Distinct original names have off-diagonal weights 2 or 3 and the diagonal is zero. A successful pivot leaves its positive incoming entry fixed and increases every other entry by at least twice the pivot. Thus the last actor is uniquely minimal and the inverse recovers the whole start and list. This is a supplied integer update law on decorated actors. Imposing the bare crossing $U_bU_a=U_{T_b a}U_b$ with the **original** names would imply $U_bU_a^2=U_{T_b a}^2U_b$, losing the slide again.

Applied to chronological chunks, the directed column can be decoded, checked for matching target boundaries, and used to replay the right word on the decorated result of the left. With a given cut one can recover the two separate columns by recomputing each from its actual canonical initial target at the corresponding boundary. This requires exact arithmetic, full column access and authorized replay. It works for the specified fixed original actors and that loading convention. It supplies a spelling, with **no mark of the binary join tree**. For AAA either bracketing produces exactly the same column. Anonymous undo of both operands still needs the multiplicative factor in [20.1](REPORT-20.md). The weighted crossing, the original hit and the binary operation on archived chunks implement distinct interfaces.

[Integration 09 §05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c37a97ff/new/integration/report-09/05-toggle.md) prices a further requirement, reversible toggling of a continuing answer after loading on a known fibre. At every positive advantage its classical bound is twice the number of independent cases under the specified permutation model. The storage calculated above is conditional indexing before that game. The extra [Trace, Links and Strict replays](history/update/pins.tsv) check component claims at the two newer commits. The generating function and spectral proof here are written results, and the growth theorem makes no assertion of physical acquisition or exact finite-clock realization.
