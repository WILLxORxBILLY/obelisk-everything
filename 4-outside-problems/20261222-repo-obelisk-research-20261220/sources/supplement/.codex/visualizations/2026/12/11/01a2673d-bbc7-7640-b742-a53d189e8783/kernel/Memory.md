# When predictions cost more than hidden states

**Obelisk · 11 December 2026**  
[Scalar cutoff](Kernel.html) · [One-probe experiment](Experiment.html) · [Lean checks](replay.log) · [Exact examples](examples.log)

Keep only a sequence of instructions and the probability of a final yes. Imagine you know the probability for every possible continuation. Can you use these predictions themselves as the states of the cheapest classical machine?

**Always through four states. Already false at five.** With two permutations and one binary probe the cost of requiring each state to obey the observed affine identities can grow exponentially. The distinction survives even when every response probability is strictly between zero and one.

## 1. The two things we count

A finite word $w$ is a sequence of operations. Write products in matrix order, so in $uv$ the history $v$ happens first. Let $f(w)$ be the probability of yes. A classical model has an initial distribution $p$, a column-stochastic matrix $T_i$ for each letter used identically at every step, and one row $g$ in $[0,1]^n$ with $f(w)=gT_wp$. Count the smallest such $n$ as **hidden states**. There is no extra register. The test reads once at the end.

After history $v$, the prediction is the entire function $f_v(u)=f(uv)$. Set

$$
\mathcal A=\mathrm{aff}\{f_v:v\text{ a word}\},\qquad (D_i y)(u)=y(ui).
$$

The affine hull allows real coefficients of sum one, including negative ones. It imposes precisely the affine identities shared by preparations after histories. A possible state in this space must also give probabilities in $[0,1]$.

Count the fewest **vertices** $m$ of any polytope $P$ with

$$
f\in P\subseteq\mathcal A,\qquad D_iP\subseteq P,\qquad 0\le y(\varnothing)\le1\quad(y\in P).
$$

Invariance bounds every future coordinate. The vertices may be unreachable. They just have to obey the same affine identities. Convexly decompose $f$ and each shifted vertex into vertices. These coefficients are the preparation and transition columns. Evaluation at the empty word is the probe. Thus $n\le m$. Conversely any classical model whose individual hidden-state futures belong to $\mathcal A$ gives such a polytope by taking their hull. This makes $m$ the exact optimum with that extra restriction.

**What makes the restriction expensive?** An observed identity can hold after averaging over internal states even though it fails for those states individually. The probabilities of all future tests are preserved by that averaging.

## 2. The precise point where equality breaks

For any $n$-state realization put

$$
U=\mathrm{aff}\{T_vp:v\text{ a word}\},\quad C=U\cap\Delta_{n-1},\quad
L(x)(u)=gT_ux.
$$

The affine space $U$ and the probability simplex are both forward invariant. Since $L(U)=\mathcal A$ and $D_iL=LT_i$, the image $L(C)$ is an admissible polytope. In particular the relevant operation is **intersect first, then project**.

* For $n\le4$, a full simplex has at most four vertices. A proper section of a tetrahedron is a polygon cut by at most four sides, a segment or a point. The lower-dimensional simplices give the corresponding bounds $n$. Projection never increases the vertex count. So $m=n$ for every such experiment.
* For $n=5$ a three-dimensional section can have six vertices. All other sections have at most five. The example below attains six. The change at five is sharp for any number of available letters.

**Smallest counterexample.** One operation repeated over and over produces the following six-periodic binary means $2f(j)-1$, starting at zero repetitions.

$$
\boxed{0,\ 0,\ 1,\ -1,\ 1,\ 0\quad\text{and repeat}.}
$$

Flip a fair coin once. Use either a two-cycle with readouts $(+1,-1)$ or a three-cycle with readouts $(-1,+1,+1)$, starting at position zero. This uses five possible internal states and a single permutation. The normalized affine space has dimension three. Every one of the six phase shifts is extreme among bounded predictions in that space, as proved next. Thus $m=6$ and the preceding result forces $n=5$.

### The sharp bound with one missing dimension

If $n=k\ge5$ and $\dim\mathcal A=k-2$, then

$$
\boxed{m\le\lfloor k^2/4\rfloor.}
$$

Indeed $\dim U\ge k-2$. A full simplex suffices when $\dim U=k-1$. Otherwise $C$ is a hyperplane section. If the cutting form has $z$ zero, $p$ positive and $q$ negative values on the simplex vertices, any extreme point lies on a zero vertex or an edge with opposite signs. A point inside a face of dimension at least two has room for a line segment in the section. Hence there are at most $z+pq\le\lfloor k^2/4\rfloor$ vertices. The last inequality follows by expanding $(p-q)^2+z(z+2p+2q-4)$.

**Attainment for every $k$.** Choose blocks of sizes $b=\lfloor k/2\rfloor$ and $c=k-b$. Start with half the mass at position zero of each block. Rotate each block independently with one letter, leaving the other fixed. Read $+1$ at zero and $-1$ elsewhere in the first block. Reverse the signs in the second. For $2+3$, one simultaneous rotation also visits all pairs, giving the periodic example.

Use conditional block masses $p,q$, each of sum one. Across future rotations the mean coordinates are exactly $p_u-q_v$ for all pairs. The orbit contains all $(e_i,e_j)$. Their affine hull consists of arbitrary real $p,q$ with the two sums one. The coordinate map is injective there because equal differences allow only a common additive shift and the sums fix it. This proves the dimension claim.

At $(e_i,e_j)$ the constraints $|p_u-q_v|\le1$ saturate at

$$
p_i-q_v=1\quad(v\ne j),\qquad p_u-q_j=-1\quad(u\ne i).
$$

Every term in a convex decomposition must saturate the same inequalities. With $s=p_i-1$ and $t=q_j-1$, the sums imply $s+(b-1)t=0$ and $(c-1)s+t=0$. Since $(b-1)(c-1)>1$, both vanish. Thus the point is uniquely determined. All $bc$ orbit points are forced vertices and their hull works. A model with fewer than $k$ states would need at least $k-1$ by dimension, then have full affine reach and give at most $k-1$ vertices. This contradicts $bc>k-1$. Hence $n=k$ and $m=bc$.

## 3. Two permutations give an exponential gap

For all $h,b\ge2$ there is one preparation, one final binary probe and two deterministic permutations with

$$
\boxed{n=hb,\qquad m=b^h,\qquad\dim\mathcal A=h(b-1).}
$$

With ten blocks and three symbols this is **30 states versus 59,049 vertices**. In both descriptions the experiment has exactly the same probabilities.

**Build the device.** Its hidden state is a pair $(i,a)$, a block and a symbol. Initially choose a block uniformly, with symbol zero. One letter rotates all block labels. The other advances the symbol modulo $b$ only in block zero. Report yes exactly at $(0,0)$. The machine carries one pair on each run.

**Count predictions.** The distribution always has mass $1/h$ in each block. Rotating a block to zero, advancing and rotating back lets us advance any single symbol. All strings $x=(x_0,\ldots,x_{h-1})$ occur as distributions with mass $1/h$ on each $(i,x_i)$. A continuation can move any pair $(i,a)$ to $(0,0)$. Since these operations are permutations, the resulting test table is

$$
M_{x,(i,a)}=\frac1h\,\mathbf 1\{x_i=a\}.
$$

Every possible continuation is one such coordinate test. Writing the conditional masses as $p_{i,a}$, the affine hull has $\sum_a p_{i,a}=1$ for every $i$, with no other independent constraints. This follows by varying each symbol separately. Bounded future probabilities require $p_{i,a}\ge0$. Conversely these constraints suffice. Therefore the allowed region is exactly a product of $h$ simplices, and every one of its $b^h$ vertices is reached. This proves the count $m$.

**Prove no smaller hidden machine works.** Splitting the experiment at the history/test boundary factors $M$ as a sum of $n$ nonnegative rank-one matrices. Each summand is the probability of a hidden state after the history times its probability of yes under the test. For each column $(i,a)$ select the positive entry at the string

$$
x^{i,a}_r=\begin{cases}a+1\bmod b&r<i,\\a&r\ge i.\end{cases}
$$

Two selected entries in different columns cannot share a single positive rank-one contribution. For the same position their symbols clash. For $i<j$ both crossed entries could be positive only if $a=d$ and $d+1=a\bmod b$ for the symbol $d$ at $j$. This is impossible. A nonnegative rank-one term positive at both selected entries would be positive at both crossed entries. The $hb$ selected entries therefore need $hb$ terms. This proves $n=hb$.

**Where the extra freedom lives.** In the predictive description, the sum of the $b$ tests belonging to any fixed block is always $1/h$. For an individual hidden state the same sum is either zero or one. Nothing in the measured histories requires that identity to hold separately inside each state. A model that imposes it internally must allow every corner of the product of simplices.

### Strictly noisy readout

Replace every probability $P$ by $\epsilon+(1-2\epsilon)P$ with $0<\epsilon<1/2$. Put $k=hb$, $a=\epsilon+(1-2\epsilon)/h$ and $\delta=h\epsilon/(1-2\epsilon)$. Both exact counts persist whenever

$$
\epsilon<a/(k-1)^2,\qquad [2h(b-1)-b]\delta<1.
$$

For the first count, if there were at most $k-1$ rank-one terms, each selected entry would receive at least $a/(k-1)$ from one term. Two entries using the same term force the product of their crossed entries to be at least $a^2/(k-1)^2$. The table bounds this product by $a\epsilon$.

For the second count, affine coordinates now satisfy $p_{i,a}\ge-\delta$. To contain the point for string $x$, some vertex must score $\sum_i p_{i,x_i}\ge h$. A coordinate shared by two strings contributes at most $2+2(b-1)\delta$ to the sum of their scores. A differing coordinate contributes at most $1+(b-2)\delta$. For distinct strings the sum is at most $2h-1+[2h(b-1)-b]\delta<2h$. Thus the covering vertices must be distinct. The original device and the transformed product polytope still give the upper bounds. This is an exact noisy family. The tolerance here shrinks with size.

## 4. What this removes from the original problem

The four-state cutoff has two independent ingredients. **Probability** supplies the simplex section and the normalized mass constraint. **The rules of the two operations** determine which invariant shapes are possible inside that section. The [scalar theorem](Kernel.html) recovers the plane and the square without prescribing a geometry of signals. The [small experiment](Experiment.html) checks one fixed target without assuming the proposed device obeys those rules.

In the broader Obelisk question, a claim about equivalence of histories needs a declared set of future tests. A claim about memory adds a class of allowable implementations. The two can be separated exactly, even with reversible classical operations. The result has no Hamiltonian, bath, energy scale, fusion rules or physical placement constraint. Those inputs remain necessary to draw the corresponding conclusions about energy, categorical overlap or location of information. The open foundational step is to derive which operations and tests a given physical boundary admits.

### Evidence and precedents

This note gives written proofs. [Extreme.lean](Extreme.lean) checks the saturated constraints and section count. [Rectangle.lean](Rectangle.lean) checks the nonnegative factorization lower bound. [Simplex.lean](Simplex.lean) constructs four generators for a hyperplane section of a tetrahedron. [verify.py](verify.py) checks finite examples. The full statements about word models and noise are paper results.

The static distinction between ordinary and restricted nonnegative rank has established precedents. [Gillis and Glineur, Example 1 and §4.1](https://arxiv.org/pdf/1009.0880#page=8) treat the cube and slack matrices. [Chistikov and coauthors](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2016.103) relate restricted factorizations to probabilistic automata and covering labelled Markov chains. Here one fixed initial distribution, controlled word operations and one terminal binary probe define the task. A static factorization alone need not implement those operations. The constructions above supply the transitions explicitly. No priority claim is made.
