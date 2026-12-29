# The one weight that survives every triple

[Reading copy](Flexibility.pdf) · [Proof and replay ledger](Replay.md) · [Four signs](../sign/README.md) · [Original atlas](../atlas/Obelisk-atlas.pdf)

### 1. What is forced

Remove the requirement that every record predict equally well. Keep the positive sign sector, including its boundary, and every maximum entropy test through three probes. The least entropy of the **whole six-bit response** is exactly **3.75 bits**. Only the squared radius $U=1/2$ attains it. The minimizing records are half perfectly predictive and half completely blind. This differs from the historical simultaneous equilibrium.

There are 14 distinct responses. Two occur twice as often as each of the other twelve. Under the probe tests alone the only sizes below 19 are 8, 14 and 16.

* The fifteen three-probe tests are the fifteen perfect matchings of six objects. Three chosen tests suffice. Even four badly chosen tests fail.
* All fifteen together leave one free number. A unique nontrivial translation preserves the support. It swaps the two sides of this last freedom. One four-direction parity detects the imbalance exactly.

One common turn of a fixed three-probe observer either gains nothing or separates all 14 responses in two snapshots. The maximum possible gain of $3/4$ bit recovers the same weights using only one initial uniform triple. Admitting a turn leaves its frequency open.

## The experiment in Obelisk

Use the [algorithm, steps 1–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e8ab650d84a0c37ff9d373b9d6f3866673fd6a2e/algorithm-20261223/ALGORITHM.md#L1190-L1232). In its F12 formulation the cases are distinct attained total responses of one word of turns. Keep its first three entries $R$. Demand its remaining three entries $T$ jointly. There is exactly one correct answer per case. The available constructions are the displayed comparisons and turns, `other` (XOR) and `change` (AND). Count extra labels and, separately, distinct `change` nodes to **encode** them. The decoder can use arbitrary formulas. Additional questions must be available before the response is discarded.

### Building all six entries

[Focus.obl](Focus.obl) uses centre $s$ and five mutually silent leaves $a,b,c,d,e$. The centre meets each leaf. Number the last four leaves $1,2,3,4$. Let $u_i=a+i$ in binary expression coordinates. Every old listener is silent on each $u_i$. We retain the old expressions on adjoining new comparisons. Quotienting them by old silence before the extension would erase these directions.

The [turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) sends a target $v$ to $v+B(h,v)h$ for actor $h$. Turn $s$ in order by $j,i,a,s$. All four comparisons are positive and the result is $h=a+i+j$. Now turn a target by $a,i,j,h$. These actors are mutually silent. For incoming comparison column $f$ the total addition expands to

$$
a f(a)+i f(i)+j f(j)+h f(h)=u_i f(u_j)+u_j f(u_i).
$$

Old readings do not change. A listener with column $g$ sees $g(u_i)f(u_j)+g(u_j)f(u_i)$. This vanishes for $g=f$. Two probes dual to $i,j$ see a one. Composition adds these effects, so the six elementary toggles are independent. Cancelling repeated turns by these silent actors gives the actual words in the fixtures. The [earlier reduction](../reduction/README.md#the-area-hidden-from-every-single-probe) gives the converse for the complete single-probe fibre. Here it suffices that these words produce every alternating four-by-four binary response $K$.

## How the observations constrain a population

Use bits in order from least to most significant, writing $\oplus$ or $+$ for binary addition on vectors. Set

$$
R=(K_{12},K_{13},K_{14})=(x_1,x_2,z),\qquad
T=(K_{34},K_{24},K_{23})=(y_1,y_2,w).
$$

Write $s=(x,z)$ for a record value from now on. Give the attained responses arbitrary positive weights summing to one. Absent responses have mass zero. One batch reads the same response throughout.

A pair measures $f^\top K g$. Its coefficient is a wedge. For coefficients $(a,b)$ in the displayed complementary order the alternating determinant is $(a\cdot b)^2$. A nonzero coefficient with $a\cdot b=0$ has rank two and is a wedge, by choosing a symplectic pair off its radical. Every parity of a three-direction batch is of this type or zero, since alternating rank on three directions is at most two. Thus maximal joint entropy on every independent triple is equivalent by character inversion to

$$
\mathbb E(-1)^{a\cdot R+b\cdot T}=0
\quad\text{for all 35 nonzero pairs with }a\cdot b=0.
$$

There are seven with $b=0$ and four for each other $b$. The first seven force $R$ uniform. For $b\ne0$ the permitted record frequencies pair to one with $b$, equivalently

$$
m_b(s)=\mathbb E[(-1)^{b\cdot T}\mid R=s],
\qquad m_b(s+b)=-m_b(s). \tag{1}
$$

In particular $X=(-1)^w$ is balanced and $\mathbb E[X\mid x,z]=(-1)^z f_x$. Put $\beta_x=|f_x|$, $g(t)=h_2((1-t)/2)$ and $H_c=H(X\mid R)$. Then

$$
d=0,\qquad r^2=U=1-\tfrac14\sum_x\beta_x^2,\qquad
H_c=\tfrac14\sum_x g(\beta_x).
$$

For $\prod_x f_x\ge0$ choose signs at zeros to obtain even parity. On two bits the sign exponents are affine, $\ell\cdot x+c$. The bijection $w\gets w+\ell\cdot x+c,\ y\gets y+z\ell$ preserves (1) because the two extra frequency products cancel. Hence we can take $f_x=\beta_x$.

## The first bound comes from the heaviest replies

Let $H=H(K)$ in bits, $H_s=H(T\mid R=s)$. Hence $H=3+\sum_s H_s/8$. At each $x$ define subprobability rows on $y$,

$$
P_z(y)=\Pr(y,w=z\mid x,z),\qquad Q_z(y)=\Pr(y,w\ne z\mid x,z).
$$

Their masses are $p_x=(1+\beta_x)/2$ and $q_x=(1-\beta_x)/2$. Superscript $v$ denotes summing with signs $(-1)^{v\cdot y}$. For $v\ne0$ define

$$
a=(P_0^v+P_1^v)/2,\quad A=(P_0^v-P_1^v)/2
$$

and $b,B$ analogously from $Q$. Write primes at $x+v$. Equation (1) for $(v,0),(v,1)$ reverses $P_z^v+Q_z^v$ and exchanges the two $P_z^v-Q_z^v$. Adding and subtracting gives

$$
(a',A',b',B')=(-b,-A,-a,-B). \tag{2}
$$

Let $M_s$ be the largest reply probability and $e_s=(2M_s-1)_+$. We claim $e_{x0}+e_{x1}\le\beta_x$. This holds if at most one row exceeds half, since $M_s\le p_x$. Otherwise both heavy atoms belong to $P$. Choose a nonzero $v$ perpendicular to the difference of their $y$ locations. They contribute with the same sign. Their total is at most the mass in that sign class of $P_0+P_1$, at most $p_x+|a|\le p_x+q_{x+v}$. The excess sum is then at most $\beta_x-\beta_{x+v}$.

Grouping the largest atom against the rest gives $H_s\ge g(e_s)$ when it exceeds half. Otherwise $H_s\ge-\log_2 M_s\ge1$. Concavity and decrease of $g$ put the smallest pair sum at $(0,\beta_x)$. Also $g(t)\ge1-t^2$, strictly inside the unit interval, by the [binary bound](../formal/Sharp.lean). Consequently

$$
\boxed{H\ge 7/2+H_c/2\ge 7/2+U/2.} \tag{3}
$$

Equality at the right requires each row to be a point or a fair pair. Indeed $H_s\ge1-e_s^2$ and $\sum e_s^2\le\sum\beta_x^2$. A peak of half costs exactly one bit only for a fair pair.

## The second bound comes from collisions

For any finite probability row $v$ put $C(v)=\sum_j v_j^2$. In bits,

$$
H(v)\ \ge\ 2(1-C(v)).
$$

Starting from a point, split an atom of mass $m$ in proportions $t,1-t$. Entropy increases by $m h_2(t)\ge4mt(1-t)$, the right side by $4m^2t(1-t)$. Thus equality requires a point or a fair pair. [Modal.lean](Modal.lean) gives a separate logarithmic proof of the inequality.

Put $C=\sum_s C(\Pr(T=\cdot\mid s))$. Use ordinary squared Euclidean norms on the four entries of each row. Parseval and (2) give a conservation identity, since for each $v$ the shift $x\mapsto x+v$ permutes the four positions,

$$
\begin{aligned}
\sum_x\|P_0+P_1\|^2
 &=\sum_x\left(p_x^2+\sum_{v\ne0} a_{x,v}^2\right)\\
 &=\sum_x\big(p_x^2-q_x^2+\|Q_0+Q_1\|^2\big).
\end{aligned}
$$

Expanding $C$ now gives an exact deficit. The difference $\sum_x(p_x^2+5q_x^2)-C$ equals the sum over $x$ of

$$
2\langle P_0,P_1\rangle+
(4q_x^2-\|Q_0+Q_1\|^2)+
(2q_x^2-\|Q_0\|^2-\|Q_1\|^2).
$$

Every term is nonnegative. With $L=\sum_x\beta_x(1-\beta_x)$ the upper estimate for $C$ expands to $4+2U-2L$. Therefore

$$
\boxed{H\ge 5-C/4\ge4-U/2+L/2.} \tag{4}
$$

Combine (3) and (4) to obtain a disk-wide bound independent of the individual magnitudes,

$$
\boxed{H\ge 15/4+\tfrac12|U-1/2|.} \tag{5}
$$

[Radial.lean](Radial.lean) proves both entropy deficit identities and (5) given the two aggregate peak and collision inequalities proved here.

## The minimum and the meaning of equilibrium

Equality at $15/4$ forces $U=1/2$, $L=0$, so precisely two magnitudes are one and two are zero. By (3) there are two deterministic rows and six fair pairs. For each unit magnitude exactly one of its two rows is deterministic by the excess bound. Thus two responses have weight $1/8$ apiece and twelve have weight $1/16$ apiece. Equal occurrence counting requires and permits exactly multiples of 16.

For the converse take, in record order $s=0,\ldots,7$,

$$
Y=(0,1,3,6,7,4,5,2),\qquad D(s)=(0,z,x_2).
$$

Mix the graphs $T=Y_s$ and $T=Y_s+D(s)$ equally. Both obey (1). This follows from $(s+t)\cdot(Y_s+Y_t)=1$ for distinct $s,t$ by the 28 direct substitutions, and $(s+t)\cdot(D(s)+D(t))=0$. The resulting $f=(1,1,0,0)$ attains the bound. [The words](Focus.obl) give the support. [The audit](build.py) checks all 105 independent direction pairs.

### Strict signs

When all four signs must exist and multiply to $+1$, $15/4$ is the exact **unattained infimum** at $U=1/2$. For $n\ge3$ set $\epsilon=2/(n^2+1)$, $t=2n/(n^2+1)$. Use the displayed law with mass $1-\epsilon-t$, an all-unit positive law with mass $t$, and a zero-profile law with mass $\epsilon$. The latter two are given below. Then

$$
f=(1-\epsilon,1-\epsilon,t,t),\qquad (1-\epsilon)^2+t^2=1.
$$

All weights are rational and entropy converges by continuity.

### The earlier equality family

At the minimizer $H_c=1/2$. The [simultaneous equilibrium](../sign/README.md) at the same radius has $H_c=g(1/\sqrt2)=0.600876\ldots$ and requires all magnitudes $1/\sqrt2$. Its positive minimum remains $4+\frac12 h_2(1/\sqrt2)=4.436214\ldots$. Dropping the equality of magnitudes saves up to $0.686214\ldots$ bits in the limit and changes which records predict perfectly.

## Exactly where the convex bound touches

At $U=1$ mix $Y$ and $Y+(0,0,1)$ equally. At $U=0$ split equally on the pairs

$$
01,\ 01,\ 23,\ 23,\ 67,\ 67,\ 45,\ 45
$$

in record order, with digits denoting $T$. Here $w=z$, $y_2=x_2+z$, and $y_1$ is fair. For a nonzero tested character to survive averaging requires the $y_1$ coefficient zero. The $x_2$ and $z$ coefficients must cancel the $y_2,w$ contributions. The nonconstant surviving frequencies then have dot product one. Thus (1) holds. Both endpoints cost four bits. The three contacts make (5) the **greatest convex lower bound as a function of $U$** by interpolation between consecutive contacts.

There are no other contacts. For $0<U<1/2$, equality in (4) needs $L=0$, hence three unit positions and one zero. At the zero, equality of the norm bound forces both $Q$ rows to be the same point of mass $1/2$. At any unit position, (2) then gives exactly one $a$ of magnitude $1/2$ and two zero. Inverting the four sums makes the entries of $P_0+P_1$ equal to $3/4$ or $1/4$. Rows made of points or fair pairs cannot do this. For $1/2<U<1$, (3) requires one unit and three zero positions. The affine direction theorem on the next page excludes this.

### Stability

If $H\le15/4+\delta$, then $|U-1/2|\le2\delta$, $L\le4\delta$, and $\sum_x\min(\beta_x,1-\beta_x)\le8\delta$. Round each magnitude to its nearest endpoint, breaking ties either way. Write $k$ for the number rounded to one and $S=\sum\beta_x^2$. Equations (3) and (4) give

$$
2-8\delta\le S\le2+8\delta-4L.
$$

Below half, $\beta^2\le\beta(1-\beta)$. Above half, $1-\beta^2\le3\beta(1-\beta)$. Thus $S-L\le k\le S+3L$ and $\delta<1/12$ already forces $k=2$. This does not require the actual rows to have small support.

## Two replies force an affine direction field

Assume each record permits at most two replies. Write $D_s$ for their XOR, zero for a singleton. Then $b\cdot D_s=1$ exactly when $|m_b(s)|<1$. Equation (1) implies

$$
(s+t)\cdot(D_s+D_t)=0\quad\text{for all }s,t. \tag{6}
$$

Put $A(s)=D_s+D_0$. Setting $t=0$ yields $s\cdot A(s)=0$. Expansion gives $t\cdot A(s)=s\cdot A(t)$. The right side is additive in $s$ for every $t$, so separation gives additivity of $A$. Conversely every $D_s=c+As$ with $A$ alternating satisfies (6). Thus variation of the third reply bit occurs exactly where the third component of $D_s$ equals one. This is affine in $x$ alone, and holds at zero, two or four positions. For a binary row in which $w$ varies, $\beta_x<1$. Otherwise $\beta_x=1$.

### The probabilities cannot be chosen row by row

On nonsingleton rows let $\gamma_s$ be the absolute difference of the two conditional masses. For each $b$ with $b\cdot D_s=1$ the absolute reading is $\gamma_s$. It is transmitted unchanged to $s+b$. These four neighbors and $s$ give at least five records for each occurring value. Thus there is a single $\gamma$ on all nonsingleton rows.

The same propagation works in any finite binary dimension, since each nonempty class has more than half the records. There is a version without a counting argument. For two different nonsingleton rows $s,t$, either they are directly joined, or choose $b$ pairing to one with both $D_s,D_t$. Such a $b$ exists by separation and addition. Then $s+b$ joins both, by (6).

[Direction.lean](Direction.lean) proves the affine equivalence for arbitrary additive groups of exponent two with a Boolean bilinear pairing separating the second argument. [Selector.lean](Selector.lean) proves the connectivity argument and a consequence for any two deterministic solutions. Choosing separately between them at each row preserves (1) only if the resulting graph is one of the original two.

## Every minimizer splits in exactly one way

At the minimum the affine map $D$ vanishes twice. Translate the record to make one zero the origin. Its linear part has rank two, kernel $\{0,k\}$, and image the plane $k^\perp$. A deterministic solution $Y$ obeys

$$
(s+t)\cdot(Y_s+Y_t)=1\quad(s\ne t). \tag{7}
$$

The explicit eight-entry example supplies one in these coordinates. All others differ from it by an affine alternating field by subtracting (7) and using (6). Conversely any such change works. There are $8\cdot8=64$ graphs.

### Extending the two mandatory answers

First adjust a graph to agree with the actual responses at $0,k$. A constant sets its value at zero. The remaining error at $k$ is perpendicular to $k$ by (1) on the two singleton rows. It is $Bk$ for some alternating $B$, as is seen by putting $k$ first in a basis and filling the first column and row symmetrically. Use $Y_s+Bs$.

At any other $s$, the characters indexed by $s$ and $s+k$ must be deterministic by (1) from the singleton rows. Hence every reply differs from the adjusted $Y_s$ by an element of the annihilator of $s,k$. This is exactly $\{0,D_s\}$. Both are attained. The second graph $Z=Y+D$ satisfies (7), and the law is their midpoint. Selector rigidity proves uniqueness up to interchange.

### Counting without quotienting the answers

For a fixed profile with two specified signed units and two zeros, $D_3$ is fixed and nonconstant. Its two linear coefficients leave one free entry in the alternating matrix. For each such matrix, $c$ must lie in its image and have prescribed third bit, giving two choices. Thus there are four fields. The third bit of $Y$ can be shifted by any affine function of $x$. Two specified values impose two independent conditions, leaving 16 graphs. Each unordered pair is counted twice. This gives **32 minimizers per signed profile**, or 768 over all 24 profiles. [Independent enumeration](audit.py) also builds the canonical minimizers directly by joining rows.

## A gap in the possible support sizes

There is a second way to reach the same object. Keep all 35 balance tests, drop the sign condition for now, and minimize the number of distinct attained responses. No entropy inequality is required for the following dichotomy.

**Below sixteen responses only eight and fourteen are possible.** At eight the law is uniform on a graph (7). At fourteen it is a strict mixture of the unique two such graphs contained in the support.

Indeed $R$ has eight attained values. Fewer than 16 responses require at least one singleton row. If there were only one, every other row would have exactly two replies, since a third would give at least sixteen. But an affine alternating direction field on three bits cannot have exactly one zero. An alternating three-by-three matrix has even rank, hence a nonempty zero set of the affine map has size two or eight.

With two singleton rows at records $s,t$, look at any other record $u$. Equation (1) forces the values of the two characters $u+s,u+t$ there, since they have modulus one at their respective neighbors. These are distinct nonzero binary vectors, hence independent. At most two replies remain. Thus the direction field applies again. Either every row is a singleton or two are singletons and six are pairs. The extension argument on the preceding page required only the two singleton answers and (1). It gives the unique pair of graphs in the latter case. Along the connected graph of nonsingleton rows in (6), each character separating the replies identifies the same graph choice at both ends by (7). Equation (1) therefore propagates one common mixture coefficient.

### Restoring the sign sector

An eight-point graph has odd sign product. At fourteen the third component of $D$ is either identically zero or nonconstant, since it vanishes at the singleton rows. In the former case the graph signs are unchanged. In the latter, two signs are multiplied by the same real mixture bias $\theta$. The product is $-\theta^2$. Hence in the closed positive sector **the smallest support and the smallest entropy have exactly the same minimizers**. Strict positivity requires at least sixteen responses, attained by the all-unit positive example.

This also identifies the scope of the coming symmetry result. Its 14-point geometry holds for every population below sixteen that is a mixture of two graphs, irrespective of which direction was originally singled out as the question.


## A second gap and the sharp nineteen-point threshold

**Every law with at most 18 responses has at most two replies per row.** Thus 17 and 18 are also impossible. We already handled two or more singleton rows. With at most one singleton, let $S$ consist of the records with one or two replies. Put $m=8-|S|$. Counting gives at least $16+m$ responses without a singleton, or $15+m$ with one. Hence $|S|\ge5$.

On $S$ define the difference $D_s$ as before. It still obeys (6) for pairs in $S$. It extends to an affine alternating field on all records. Translate a member of $S$ to zero and subtract its value. The translated set spans since it has more than four points. Choose a basis there. The linear extension from its three values is alternating by (6) on those basis vectors and zero. Symmetry with the basis fixes every remaining value in $S$.

Suppose $t$ outside $S$ has at least three replies. Their differences span at least two dimensions. At most one nonzero character on this row is deterministic. For at least $|S|-1$ of the $s\in S$, (1) and (6) therefore imply

$$
1=(s+t)\cdot D_s=(s+t)\cdot D_t,
$$

where $D_t$ denotes the extension. At most four $s$ are possible. Thus $|S|=5$ and the count forces one singleton. Place it at zero. Then $D$ is linear, and for each of the three excluded $t$ the four nonzero elements of $S$ pair to one with $D_t$. They span the space, being the entire affine plane on which this functional equals one. All three $D_t$ must be identical and nonzero. A nonzero alternating map has rank two and no fibre of size three. This is a contradiction.

### Sharpness for strictly positive, nonconstant profiles

At 16 every row is a pair. If the split is biased, the majority graph forces odd signs. If it is fair, strict sign requires all magnitudes one. Thus a strictly positive product with any subunit magnitude costs at least 19 responses. Mix the all-positive endpoint law with the earlier graph $Y$ in proportions $1-a,a$, $0<a<1/2$. They intersect at records $0,1,2,4,6$. The support has $16+8-5=19$ points and profile $(1,1,1,1-2a)$. Thus 19 is exact at every $0<U<1/4$ when profiles may vary in the strict sector.


## Every population containing a one-eighth atom

The preceding gap has a geometric completion. A response of mass $1/8$ is a singleton in every triple projection. Translate it to $K=0$, which only permutes records and possibly flips all four signs. Every other occupied response has rank four. Indeed rank two would vanish on some three-space, colliding with zero. There are 28 rank-four candidates $(s,t)$ with $s\cdot t=1$.

### The eight vertices and the 28 edges

Take the eight graphs (7) through zero as vertices. Any two differ by a nonzero alternating linear map, so they agree at zero and at exactly one other record. Conversely each rank-four point belongs to exactly two graphs. For $s\ne0$ the evaluation $A\mapsto As$ on alternating matrices surjects onto $s^\perp$ with kernel of size two. Thus the 28 possible companions are canonically the edges of the complete graph on eight vertices.

At each of the 15 triples, each of seven nonzero answers picks out a **perfect matching**. Every vertex graph answers exactly once and each selected point belongs to two graphs. No matching repeats. Within one projection the fibres are disjoint. Across two projections the common kernel on forms has dimension one, so two joint records have at most two points in common, whereas each matching has four. The $15\cdot7=105$ answers exhaust the $7\cdot5\cdot3=105$ possible matchings.

### All the weights

In eighths the origin has mass one. For the others the complete set of equations is that every perfect matching has sum one. Comparing pairings on four distinct vertices while fixing the remainder gives

$$
w_{ij}+w_{kl}=w_{ik}+w_{jl}=w_{il}+w_{jk}.
$$

Thus $w_{ij}=c_i+c_j$. For example set $2c_i=w_{ij}+w_{ik}-w_{jk}$ for any distinct $j,k$ other than $i$. The four-index identities make this independent of replacing either auxiliary vertex, and adding the formulas for $c_i,c_j$ gives the claim. Conversely the matching equations and nonnegativity hold exactly when

$$
\boxed{\sum_i c_i=1,\qquad c_i+c_j\ge0\quad(i\ne j).}
$$

This is a seven-dimensional description of the entire face. [Exact rank check](eight.log).

## When a graph mixture fails and what replaces it

For nonnegative $c$ the law is the mixture of the eight deterministic graphs with weights $c_i$. If exactly $k$ coordinates are positive its support has size

$$
1+28-\binom{8-k}{2}.
$$

There can be at most one negative entry. If $c_i=-a<0$, all other coordinates are at least $a$, so $6a\le1$. Use the exceptional vector with value $-1/6$ at $i$ and $1/6$ elsewhere, with mixture weight $6a$. Add the vertex graphs with weights $c_j-a$ for $j\ne i$. This produces the given law. The exceptional law has zero weight on the seven incident edges and $1/24$ on each of the other 21 edges in ordinary probability units, plus the origin of mass $1/8$.

These eight exceptional vectors and eight graph vectors are exactly the vertices. Each exceptional vector uniquely minimizes its chosen coordinate. Each graph vector uniquely maximizes it, since the sum of the other seven coordinates is nonnegative and can be zero only if all seven vanish. The explicit mixtures exclude any further vertices. Negative-coordinate cases have at least 22 responses. Thus **nineteen responses with a singleton require precisely three positive graph coefficients**.

### Which radii can those three graphs produce?

At the origin $f_0=1$. Each graph gives odd signs on the other three positions. At most two distinct patterns give nonpositive product, since two distinct patterns differ in two places. For three distinct patterns, an even sign change fixing position zero takes the missing fourth pattern to all minus on the remaining positions. The three present graphs then have one minus each. In a suitable order

$$
f=(1,1-2a,1-2b,1-2c),\qquad a+b+c=1.
$$

Strict positive product requires all three coefficients strictly below $1/2$. The exact range is

$$
U=1-a^2-b^2-c^2\in(1/2,2/3].
$$

Cauchy gives the upper endpoint, and $\sum a^2<\frac12\sum a$ gives the strict lower bound. Taking $b=c=(1-a)/2$ for $0<a\le1/3$ attains the entire interval. Each of the four patterns occurs on two graphs, so all choices used here exist.

## The exact nineteen-response region

It remains to check nineteen responses without a singleton. There are at least five rows with exactly two replies. Call their set $S$. The partial affine extension argument bounds $|S|$ by five whenever a larger row exists. Thus there are five pairs and three triples. For each excluded $t$, exactly four records $s$ satisfy $(s+t)\cdot D_t=1$, all in $S$. These four-element affine planes in record space must coincide. Distinct planes intersect in at most two points, whereas two four-element subsets of five meet in at least three.

Consequently the three excluded $t$ have identical nonzero $D_t$ in the extension. Its alternating linear part must vanish since a nonzero one has fibres of size two. Write $D=v$ for the constant nonzero direction. All excluded records lie in a single plane $v\cdot t=b$. There is exactly one member of $S$ in that plane. It links to each of the other four members of $S$ by a character separating their replies. Equation (1) therefore forces a common absolute difference of masses $\gamma$ on those five rows.

If $v_3=1$, each pair of records differing only in $z$ meets $S$. Under strict signs $\gamma>0$. The five heavy replies satisfy (7) on $S$ and extend to a graph. Subtract any reference graph and apply the partial affine extension proof. Since $w$ separates the two replies of every row in $S$, this graph predicts the sign at every $x$. Its odd product is impossible.

If $v_3=0$, the third bit is fixed on every row of $S$. At most one $x$ can have both records outside $S$. Thus at most one magnitude is subunit. Strict signs and $U>0$ force $0<U<1/4$.

### Sharp conclusion

For **strictly positive product and $U>0$** the minimum support is 19 exactly for

$$
\boxed{\,0<U<1/4\quad\text{or}\quad 1/2<U\le2/3\,}.
$$

The earlier graph plus endpoint construction and the three-graph family supply both intervals. Elsewhere at least twenty responses are necessary, including at $U=1/2$. This lower bound alone does not assert that twenty suffice. At the same radius the closed-sector extremum needs fourteen.


## The unique translation inside the support

Continue with the two common graph points at records $0,k$. Translate the reply so $Y_0=0$. Put $\Omega=(k,Y_k)$, the difference of these points. Let $Q(s,t)=s\cdot t$ denote the Pfaffian and let $\langle u,v\rangle_Q=Q(u+v)+Q(u)+Q(v)$ denote its polarization.

For every nonzero $s$, $s\cdot Y_s=1$. For distinct nonzero $s,t$, expansion of (7) gives

$$
s\cdot Y_t+t\cdot Y_s=1. \tag{8}
$$

For $s\notin\{0,k\}$ put $h=Y_s+Y_k+Y_{s+k}$. Equation (8) shows $s\cdot h=k\cdot h=0$. For any $t$ outside their span, adding (8) against the three indices gives $t\cdot h=1$. Therefore $h=D_s$. Since $D_{s+k}=D_s$,

$$
(s,Y_s)+\Omega=(s+k,Z_{s+k}).
$$

Translation by $\Omega$ exchanges the graphs and swaps their two common points. It is a genuine composition of the six hidden toggles. Any subgroup of translations preserving this 14-point support acts freely, so its order divides 14 and is a power of two. This proves **uniqueness of the nonidentity translation** among fixed additions to $K$.

### Six objects determined by the support

Call the remaining points of the first graph $P_0,\ldots,P_5$. The six in the other graph are $P_i+\Omega$. The six objects are their unordered pairs. Their labelling and the choice of first graph are immaterial. From (7),

$$
Q(P_i)=Q(\Omega)=Q(P_i+\Omega)=Q(P_i+P_j)=1\quad(i\ne j).
$$

Consequently all different $P_i,P_j$ pair to one under the polarization, as do $P_i,\Omega$. All the nonzero cross differences $P_i+P_j+\Omega$ for $i\ne j$ have rank two. This rank distinction controls what each three-probe question can identify.

The six objects also identify the six unused vertices of the eight-vertex description. For each $i$ the eight forms
$$
0,\quad P_i,\quad P_i+\Omega,\quad P_i+P_j\quad(j\ne i)
$$
have all pair differences of rank four by the displayed identities. Thus their records are distinct and they form a graph (7). These six graphs are distinct since each contains only its own $P_i$ from the first six points. The edge between vertices $i,j$ is exactly $P_i+P_j$.

## Fifteen questions become fifteen matchings

Three independent directions span a hyperplane $W=\ker n$ of the four-dimensional probe space. A choice of basis in $W$ only renames the eight joint answers. No rank-four alternating form vanishes on $W$, since a totally isotropic subspace of a nondegenerate four-space has dimension at most two. Thus restriction to $W$ is bijective on each graph by (7).

The two common points give singleton answers. Adding the nonzero restriction of $\Omega$ permutes the other six answers in pairs, since it already interchanges the two singleton answers. This defines a perfect matching on the six objects. Edge $ij$ means precisely

$$
P_i|_W=(P_j+\Omega)|_W,\qquad
P_j|_W=(P_i+\Omega)|_W.
$$

Equivalently the eight-vertex matching for the answer of $\Omega$ contains the edge $\Omega$ and precisely these three edges $P_i+P_j$. Deleting its two distinguished vertices gives the six-object matching directly.

### Why no matching repeats

Write $K_{ij}^*=P_i+P_j+\Omega$. Distinct edges have distinct forms. Edges sharing an endpoint are immediate. For disjoint edges, equality would give a sum of four different $P$'s equal to zero. Pairing with one of them gives $1+1+1=1$, impossible.

A form vanishing on $\ker n$ is $n\wedge a$ for some covector $a$, by expansion in a basis starting with $n$. For two distinct normals $n,m$ the only common nonzero form is $n\wedge m$. Thus two hyperplanes can share at most one edge. There are fifteen normals and $5\cdot3=15$ perfect matchings. This proves the bijection.

### Recovering orthogonality from the collisions

Two distinct normals share an edge exactly when $n^\top\Omega^{-1}m=0$. Indeed on sharing $ij$, $n\wedge m=K_{ij}^*$, which pairs to zero with $\Omega$. This polar pairing equals $n^\top\Omega^{-1}m$, seen in a symplectic basis with $\Omega_{12}=\Omega_{34}=1$ and other upper entries zero. Each matching shares an edge with $3\cdot2=6$ others. Exactly six other normals are perpendicular to a given one. The implication is therefore an equivalence. The form was extracted from the two mandatory responses.

## Exactly which families suffice

Suppose a nonempty family of triples must be uniform on this support. Form the simple union graph $G$ of their matchings. Measure weights in eighths, writing $a_i$ at $P_i$ and $b_i$ at $P_i+\Omega$. The singleton weights are one. The complete remaining equations are

$$
a_i+b_j=a_j+b_i=1\qquad (ij\in G). \tag{9}
$$

Put a variable $a_i$ on one copy of each vertex and $1-b_i$ on the other. Each edge equates opposite copies across its ends. Traversing a path switches copies at every step. A connected component therefore contributes two free parameters if bipartite and one if it has an odd cycle. The parameters are independent in $[0,1]$, with endpoints omitted for exact support. Normalization follows from any one matching.

**All low tests are recovered exactly when $G$ is connected and nonbipartite.** Then $a_i=\lambda$, $b_i=1-\lambda$ throughout. This gives the entire segment joining the graphs. Every smaller rank leaves an explicit perturbation at the midpoint.

### Sharp counts

One or two matchings never work, since two give disjoint even cycles or shared edges. Three work exactly 240 ways. Among $\binom{15}3=455$ triples of matchings, a disconnected union must have a common edge. Its other four vertices use all three pairings. There are 15 such choices, each containing a triangle. A bipartite union lies across a three-three split. There are ten splits and six possible matchings on each. Any three of these are connected by the preceding disconnected case and have a unique split. This excludes another $10\binom63=200$.

Every seven distinct matchings suffice. A disconnection allows at most three and a bipartition at most six. All six matchings across a split show sharpness. The [audit](audit.log) verifies the dimension formula on all 32,767 nonempty families against the actual joint fibres. [Exact elimination](tests.log) independently checks the minimum number of three-probe batches.

## Why four coordinate triples miss a distinction

For [Focus](Focus.obl) label $P_i$ by the graph point at record $s=i+2$. Here $\Omega$ toggles $K_{12}$ and $K_{34}$. For normals $1,2,4,8$ the four coordinate triples give the following matchings in order. Digits in a pair label objects.

$$
(05,12,34),\quad (01,23,45),\quad (01,25,34),\quad (05,14,23).
$$

They all respect the even versus odd partition. The first two form a six-cycle. The third and fourth add no weight constraint. Replace them by normal 5, with probe directions $(2,5,8)$ and matching $(02,15,34)$. Edge 02 closes a triangle. Thus just the first two and this tilted triple recover every low test.

[Pairings.obl](Pairings.obl) reads all fifteen triples from the actual words. For example the tilted triple reads $K_{12}+K_{23}, K_{24}, K_{14}+K_{34}$. The arm bit is zero on graph $Y$, including the common points, and one on the other six. For each triple `force` checks that bit against its **joint** answer. The first two attained answers force zero. Each other answer admits both arms. For normal 1 the first such witnesses are cases 2 and 10. The [log](pairings.log) records all least witnesses. The [independent reconstruction](pairings.py) compares the 630 raw readings to the actual bilinear forms.

## The exchange within a fibre is itself a turn

Translate by either common response so the two common points are $0,\Omega$. This translation can be undone afterwards. In the probe space equip expressions with the comparison form $\Omega$ recovered above. For $W=\ker n$, solve $\Omega(v,\cdot)=n$. There is exactly one solution. It belongs to $W$. Apply the F18 turn to each probe,

$$
L_v f=f+n(f)v.
$$

It fixes $W$ pointwise and preserves $\Omega$ by direct expansion. Rereading $K$ on the turned probes gives

$$
L_v^* K=K+n\wedge K(v,\cdot). \tag{10}
$$

The correction uses only the three current answers on $W$. Indeed $v\in W$ and extending the functional $K(v,\cdot)|_W$ in two ways changes it only by a multiple of $n$. The wedge kills that ambiguity. This is linear in current comparison bits.

### Why this is the actual twin

The common responses stay fixed. Let $K$ be an exclusive point. Its twin has form $K'=K+n\wedge a$, where $a$ is taken modulo $n$. All four forms $K,K',K+\Omega,K'+\Omega$ are nonsingular. Expanding their Pfaffians forces the correction to pair to zero with both $K$ and $\Omega$. Equivalently

$$
a(K^{-1}n)=a(\Omega^{-1}n)=0.
$$

The two input vectors are independent, since their equality would give a nonzero vector killed by $K+\Omega$. Hence the solution space of $a$ has dimension two. It contains $n$, leaving just one nonzero class. The functional $K(v,\cdot)$ belongs to that class. It vanishes on $v$ and $K^{-1}n$, and cannot equal zero or $n$ by the same nonsingularity conditions. This proves (10) exchanges all six twin pairs simultaneously.

There is no choice of a partner or extra arm tag. A nonidentity linear map fixing $W$ pointwise and preserving $\Omega$ must be this turn. Indeed it adds a vector in $W^\perp$ to an outside basis vector, and the only nonzero option is $v$. Changing the common origin by $\Omega$ gives the same absolute permutation.

## One turn gives either nothing or everything

Keep one basis of $W=\ker n$. Record the three pair bits $B$ there. Turn all probes by a nonzero actor $v$, obtaining $B'$. Use the same sampled response in both snapshots. There are two cases.

**Actor inside $W$.** The new triple is an invertible recoding in the original plane, so $B$ determines $B'$. For the special actor $\Omega^{-1}n$ even the individual bits are unchanged.

**Actor outside $W$.** The new plane has normal $m=n+\Omega(v,\cdot)$. Then $n^\top\Omega^{-1}m=1$. The two matchings have no edge in common. A collision in both snapshots would have to be a common edge since neither singleton collides. Therefore **the two snapshots identify the whole response**.

For each observer seven nonzero actors are inside and eight outside. The [direct computation](turns.log) checks the dichotomy for all 225 ordered choices. With all low tests imposed, (9) and the entropy chain rule give

$$
H(B'\mid B)=
\begin{cases}
0 & v\in W,\\
\frac34 h_2(\lambda) & v\notin W .
\end{cases}
$$

### A sufficient experiment using only one initial triple

Fix the 14-point support, require this one initial triple to be uniform, and admit one outside turn. There are two singleton answers and six two-point answers. The maximum possible new information in the next reading is $6/8$ bit. It is attained exactly when **each actual two-point fibre is fair**. This forces the two masses $1/8$ and twelve masses $1/16$, hence all other low tests and the closed positive profile. This argument needs no other initial triple test and no prior sign condition. The maximum new information requirement is a supplied operational objective.

On the same support the whole entropy is then $3+3/4$. The minimum in the closed sign problem equals the maximum new information experiment plus its three initial bits. Unconditional maximization of the joint entropy on fourteen answers alone would instead give fourteen equal masses and spoil uniformity of the first triple.

## How the native probes acquire their form

[Turns.obl](Turns.obl) uses the **unchanged** star matrix of [Focus](Focus.obl). The initial probes $p,q,r,v$ are mutually silent. Apply the second common word, with effect $K_{12}+K_{34}$ in elementary matrix notation, to $q,v$ alone. They become $q'=q+u_1$, $v'=v+u_3$. The four probes $p,q',r,v'$ still have the same columns on the silent directions. Their mutual comparisons are exactly $\Omega$ since the only new pairs are $p,q'$ and $r,v'$. The fixture keeps a before column and subtracts it by XOR from the after column for each pair.

More generally any required alternating matrix on independent listeners can be realized by adding combinations of the $u_i$ to their lifts, one triangular half of the matrix at a time. The added vectors are mutually silent, and a desired $u_i$ can be added to listener $j\ne i$ by the $ij$ word. Only the canonical instance is executed here.

### Two snapshots of the same three listeners

Use $q',r,v'$ as observer, reading $K_{23},K_{24},K_{34}$. Turning by $q'$ leaves all three unchanged. Turning by $p$ gives successive XOR differences $K_{13},K_{14},0$. Each snapshot alone fails §perp§, on cases $(2,10)$ then $(2,6)$. Together they pass. Writing $a=K_{13},b=K_{14}$ for the first two differences, one stored supplement

$$
a+b+K_{23} b
$$

suffices for all missing entries. Indeed the two possible replies behind a fixed initial triple differ on $(a,b)$ by $(K_{23},K_{24})$, by (10). The bit toggles for all three nonzero possibilities. All three occur and defeat any fixed XOR. [The native trace](turnNative.log) checks joint §covers§ and an explicit §derive§ result. The third tested actor $q'+v'$ realizes normal 5 using §other§.

The probe turn changes how the original word is queried. The translation by $\Omega$ changes the word's effect. The former exchanges twins and fixes the common points. The latter also exchanges the common points.

## The action generated by the fifteen turns

Each turn (10) acts on the six objects by one perfect matching, hence by a product of three disjoint transpositions. It interchanges the two graph arms at every exclusive point. A word of turns acts on the twelve points by its permutation on the six objects, exchanging arms exactly when that permutation is odd.

Every product of two disjoint transpositions on six objects is a product of two perfect matchings. Keep the pair on the other two objects fixed and use the two other matchings on the four moving objects. Multiplying two such double transpositions with a common transposition and overlapping remaining ones yields a three-cycle. Thus all three-cycles occur. They generate the alternating group, and any one matching is odd. The induced group is consequently **the full symmetric group on six objects**, acting faithfully on the twelve points. The two common points stay individually fixed. [Closure by direct composition](turns.py) also gives 720 permutations.

### One graph answers two operational questions

For any selection of turns, draw an edge between exclusive responses exchanged by a selected turn. This is literally the two-copy graph of (9). Thus the number of independent low-test weight parameters is **exactly the number of orbits of those turns on the exclusive points**. Equality of weights along an orbit is a different requirement from the complementary sums in (9). Only the orbit count is identified with the dimension.

In particular three chosen turns are necessary and sufficient for transitivity on the twelve. For the three normals $1,2,5$ the generated group has order 24 and is already transitive. Three is a minimum for this purpose because two matchings cannot make a connected nonbipartite graph. Any seven suffice. On the full segment (9), invariance under even **one** fibre-exchanging turn sets $\lambda=1/2$. Invariance under every such turn without a triple frequency requirement leaves the two common masses unconstrained except by positivity and normalization.

The geometric form, the twin exchange, the predictive two-snapshot test and the dimension of the surviving weight family thus come from the same attained distinctions. None of the permutation statements assigns a probability of executing any particular turn.


## 2. What is supplied

**Admissible experiments.** The star, retaining old expressions under extension, arbitrary new probe columns and co-observation of the same total effect are specified. If only old listeners are permitted, all six additions are silent. If each probe gets a freshly sampled word, a joint reading of one word no longer follows. The proof concerns response classes and their possible laws. It says nothing about preference for a particular raw word among many with the same effect.

**Statistical requirements.** Maximal through three independent probes means exactly the 35 balance equations. The language tests support, determination, construction and reuse. For example `perp` tests for hidden twins. It never counts visits. The entropy optimization also specifies its sign sector. Remove the low tests and a fair record with $T=(0,0,z)$ has positive profile and $H=3$ at $U=0$. Remove the sign restriction and the graph $Y$ alone costs three bits there. At $U=1/2$ the negative sign family costs $3.600876\ldots$ on the conditional envelope.

**An explicit failure of frequency forcing.** For the same 14 cases take the mixture of $Y,Z$ with $\lambda=3/4$ instead of $1/2$. The two common points have count four each, the first six count three each, the other six count one each, in 32 visits. All triple projections are uniform. The native Boolean columns, least witnesses and future classes stay identical. The four biases change to $(1,1,1/2,-1/2)$. This example isolates precisely the premise removed, the closed positive sector or an equivalent extra condition on this support.

**The cost and the layer.** The storage question allows extra comparisons on the response at encoding time. A function of $R$ alone cannot split its twins. The alphabet bound is worst-case exact recovery, while $H$ averages the information in the full response. The number of `change` nodes concerns computation using the raw comparison bits. Each count has a different set of rivals. The later transition experiments specify a turn alphabet and whether the decoder knows the turn. Ordinary admissibility supplies neither a time average nor a reset schedule.

## 3. The minimum repair

### One independent comparison of frequencies

With all low tests the entire remaining uncertainty in the law on this support is $\lambda$. Write $\theta=2\lambda-1$. Two entries of $f$ are the specified signed units. The other two are $\theta$ times their signs in $Y$. All deterministic graphs have odd sign product, by the oddness argument below. Consequently

$$
\prod_x f_x=-\theta^2,\qquad
U=(1-\theta^2)/2,\qquad H=3+\tfrac34 h_2(\lambda).
$$

On this segment the minimum of the closed positive problem is the **maximum** entropy point of the segment. The sign condition singles it out because every other point has negative product.

In the canonical labelling, use just one additional statistic,

$$
J_*=x_1+z+w,\qquad \mathbb E(-1)^{J_*}=\theta/2.
$$

This follows by summing the four biases with signs $(-1)^{x_1}$. It is the XOR of two individual pair readings, $K_{12}+K_{14}$ and $K_{23}$. Both are already fair. Their joint entropy is two bits exactly when this parity is fair. Its coefficient has rank four. No motion among three-probe questions can substitute for it. For any minimizer a tested scalar of rank four detecting the graph difference exists by character inversion. In fact after normalizing the two units to $+1$ and moving them to positions 0 and 1, the same formula works up to sign. Every permutation of the four positions is affine and extends by the inverse transpose on $y$.

One scalar is necessary and sufficient beyond the low tests, by the nontrivial segment and this measurement. Starting with only the known support, independent scalar **linear** expectation equations fixing an interior law require at least 13 by dimension. Twelve low parities plus $J_*$ attain this in [exact arithmetic](tests.log). The three-batch optimum counts uniform joint triples needed to recover the low constraints.

## An admitted turn that exchanges the weights

On the segment (9) the following are equivalent.

* The law is invariant under the unique translation $\Omega$.
* The two points over any one nonsingleton projection answer have equal mass, for any one triple.
* The additional parity just constructed is balanced.
* $\lambda=1/2$, equivalently $U=1/2$ or $\prod f_x\ge0$.

Indeed $\Omega$ interchanges $P_i$ and $P_i+\Omega$ and the two common points. Every nonsingleton projected answer pairs one point from each side. Nothing about this equivalence prescribes execution.

### What the actual turn preserves

[Orbit.obl](Orbit.obl) stores the five bits $(x_1,x_2,z,y_2,w)$ in the star bank defined later. They separate all 14 cases. On this support the effect of adding $\Omega$ is exactly the bank turn by leaf $b$. The [projection check](orbit.py) verifies the correspondence pointwise. Write $A$ for the arm bit, $D_*$ for membership in the twelve exclusive points, and $J_*$ for the additional parity. The evaluator verifies

$$
A'=A+D_*,\qquad J_*'=J_*+1.
$$

Cases 0 and 2 have equal arms and different successor arms. Thus `reuse` fails for the arm alone. The histories are constant zero, alternating from zero, or alternating from one. The exact predictive quotient has three states. The active bit repairs it. The parity alone is reusable with two states. [Native verdicts](orbit.log) include both `compile` counts. This is a statement about the specific stored representation on the support.

### When time actually forces the last equality

For any finite sequence formed by concatenating $m$ fragments following this turn, of total length $N$, the absolute empirical mean of $(-1)^{J_*}$ is at most $m/N$, since each fragment alternates. Thus if $m/N\to0$ and the limiting frequencies meet the low tests, the midpoint follows. One uninterrupted orbit visits only two points. To realize the whole law one must also provide relative exposure across the seven orbits. Equal visits to all seven orbits would give the wrong weights. No assumption of recurrent use is hidden in (9).

## When one extra bit is possible

For a prescribed profile $f$ ask whether **some** law with all low tests allows at most two replies per record. The following list is exact.

* All magnitudes are one.
* Exactly two or four magnitudes are below one. These subunit magnitudes are all the same $\gamma$. Either $\gamma=0$ or the sign product is negative.

The affine direction and propagation theorems prove the magnitude conditions. If $\gamma>0$ there is a unique heavy reply on every row, including the singleton rows. Its character signs are the signs of $m_b(s)$ for all $b$. Thus (1) makes this graph satisfy (7). It predicts every majority $w$ correctly. To see its odd sign product, translate $Y_0$ to zero. In (8) fix $t=(0,0,1)$ and sum over the three nonzero $s=(x,0)$. Their sum is zero. Thus the XOR of the four third bits at $z=0$ is one. Undoing the translation flips either zero or four signs.

### Sufficiency and the exact cost under this restriction

All odd patterns occur by adding constants and alternating maps to $Y$, which implements all even sign flips. For a zero magnitude choose signs there to complete an odd pattern. Choose $D_3$ to indicate precisely the subunit positions. For two positions this is nonconstant affine. Complete it to an alternating linear part and choose the offset in its image with the required third bit. This makes exactly two zeros. For four take the constant vector $(0,0,1)$. Mix $Y$ and $Y+D$ with probabilities $(1\pm\gamma)/2$. A row with $D_s\ne0$ costs $g(\gamma)$ conditionally. A nonconstant third bit forces at least six such rows, and a constant one forces eight. Thus the respective minima under the two-reply restriction are

$$
3+\tfrac34g(\gamma),\qquad 3+g(\gamma).
$$

For all-unit odd patterns one graph suffices. For all-unit even patterns the endpoint construction and (4) give exactly four bits. The argument distinguishes a restriction on the possible replies from a restriction on their probabilities.

## The least encoding cost on every minimizing support

A single extra bit is sufficient as an abstract label, and necessary by any two-reply row. But a fixed affine bit of $(R,T)$ restricts to the same linear functional on reply differences everywhere. On every minimizing support the three nonzero vectors of the plane $L=\operatorname{im}A$ all occur. Any linear functional vanishes on at least one. Even arbitrary XORs of the raw entries, with constants, fail.

Pick linear functionals $u,v$ on $T$ restricting to a basis of $L^*$. Put $B(s)=u(D_s)$. It is affine and can be read from $R$. The bit

$$
J=u(T)+v(T)+B(s)v(T)
$$

has difference $B+V+BV$ across the two replies, where $V=v(D_s)$. This is one whenever $D_s\ne0$. A constant in $B$ can be absorbed in the linear part. Thus **one `change` is necessary and sufficient** to encode the single supplement with XORs free. Two fixed linear bits $u,v$ are sufficient and necessary when nonlinear encoding is forbidden. Both can be measured as pair readings on the last three directions, where every nonzero alternating coefficient is a wedge.

### The native collision certificate

In [Focus](Focus.obl), $D=(0,z,x_2)$ so the extra bit is

$$
J=y_2+w+zw.
$$

`covers` first fails on cases 2 and 3, with $R=2$ and $T=3,7$. Adding in turn the seven nonzero parities of $T$ gives least collisions $(2,3)$ three times, $(6,7)$ twice, and $(10,11)$ twice. Against the joint record, `force` on $w$ gives zero at 0 and 1, one at 4 and 5, and both values at 2, 3, 6, 7. All eight records occur. No query exhausted its work bound.

The new bit makes `perp` and joint `covers` pass. Three `derive` certificates give the remaining entries. Their tree costs concern those particular formulas. The one-gate optimum is for the encoder and follows from the plane argument, independently of what decoder the tool synthesizes. [Full trace](native.log).

## What must survive the next turn

There are three different information patterns. If one encodes the original response once and retains the result, it can be decoded before any known word. If instead a fixed encoder is applied **after** an unknown shift and the decoder knows the shift, there is a new restriction. If neither knows it and the full translation group is admitted, every $T$ is possible at every $R$, so eight labels are needed.

For the middle case let the shifts form a subgroup containing all pure $T$ translations, with projection $E$ to the record coordinates. Fix a new record $s$. The possible within-shift differences there are

$$
(D_s+AE)\setminus\{0\}.
$$

Indeed the original record is $s+r$, $r\in E$. Each difference occurs at every translate in reply space since pure reply shifts are available. The encoder must separate each such pair, while a decoder knowing the shift can resolve all remaining ambiguities.

* If $\dim AE\le1$, choose $u$ annihilating $AE$ and nonzero on the plane $L$. The preceding bit still works since $u(D_s)$ does not change under record shifts. One bit remains necessary.
* If $\dim AE=2$, every coset of $L$ at a fixed record is a four-clique of required separations. Even arbitrary nonlinear encoding needs four labels. Two functionals independent on $L$ suffice.

### An autonomous realization of the change

[Bank.obl](Bank.obl) uses the 32 actual expressions $s_{\rm centre}+\sum c_i\lambda_i$, storing $(x_1,x_2,z,y_2,w)$ on leaves $(b,c,d,e,a)$. Every leaf sees the centre and no other leaf, so its turn toggles exactly its stored bit. Four listeners read the first four bits. The centre sees total parity, giving the last bit by XOR. This is the five-bit projection of the translation experiment. It omits $y_1$.

For $(R,J)$, all turns except $d$ preserve equivalence. The current 16 classes suffice for all those futures. Turning $d$ toggles $z$, so $J'+J=w$. Now $y_2$ follows as well. Cases 0 and 24 collide now and separate next. `compile` refutes 16 and proves **32**. The calculation is for this bank on its whole domain, distinct from the earlier 14-state orbit.

## Two bits always suffice for a chosen realization

Allow any profile in $[-1,1]^4$. Relabel $x$ by an affine permutation and $y$ by its inverse transpose on linear parts. There are $4\cdot6=24$ such permutations. Using also the even sign changes, arrange $f_0\ge f_1\ge f_2\ge |f_3|$.

Let $e_i$ be the four signs with only position $i$ negative. They are orthogonal as real vectors. Set $S=\sum f_i$ and $c_i=(S-2f_i)/4$. Then $f=\sum c_i e_i$ and $c_i\ge0$ for $i\ge1$.

* For $S\le2$, $\sum |c_i|$ equals $S/2$ if $c_0\ge0$ and $f_0$ otherwise. Use weights $|c_i|$ on the signed vertices and split the remaining mass equally between $e_0$ and $-e_0$.
* For $S\ge2$, give $e_i$ weight $(1-f_i)/2$ and the all-positive vertex weight $S/2-1$. Direct addition gives total one and profile $f$.

For $e_0,e_1,e_2,e_3,-e_0$ use the following deterministic graphs, respectively, read left to right in record order.

$$
41320765,\quad 05326147,\quad 10634725,\quad 03257641,\quad 05764321.
$$

Each satisfies (7) by direct substitution. Use the all-positive split of the endpoint construction. The union of the six menus has rows

$$
014,\quad 0135,\quad2367,\quad2356,\quad0467,\quad1367,\quad2456,\quad1457.
$$

Thus at most four labels suffice. In the displayed coordinates, put $a=x_2+y_2+w$. An encoder using exactly two `change` nodes is

$$
\big(y_1+(x_1+w)a,\quad y_2+(z+w)a\big).
$$

[The direct check](build.py) verifies rowwise injectivity. Affine coordinate changes cost no products in a circuit with constants. In the comparison-only setting one may expand products of affine forms and remove constant output bits, which do not affect separation.

## Three replies generically fail

Suppose $0<\beta_x<1$ are pairwise distinct. Use $P,Q$ as earlier, now with masses $(1\pm f_x)/2$ irrespective of sign. If there are at most three replies in a row, one slice is a singleton and the other has one or two points. Say a nonzero two-bit direction $v$ is unsplit when each slice has constant $v\cdot y$. At least one exists, by taking a perpendicular to a two-point difference.

For the two readings with indices $(v,0),(v,1)$, the magnitudes at an unsplit row are $\{1,\beta_x\}$. At a split row both are below one. Its two split directions give the same unordered pair of magnitudes, since the singleton contributes a fixed mass and the other projection contributes a signed difference of two masses.

### Unit readings force a four-cycle

A unit reading at $x$ must reach a unit at $x+v$ by (1). Both rows at $x$ cannot be unsplit in the same direction. Their two units would reach different rows there, each of which can accommodate only one unit. The two remaining readings would then match $\beta_x$ to $\beta_{x+v}$. Thus the two rows have disjoint sets of unsplit directions, each of size one or three, hence each of size one. These directions give a simple graph of degree two on four positions, a cycle.

On an edge $ij$ the two unsplit rows match their unit readings. Their other readings cross to the split rows, since one index preserves $z$ and the other switches it. The two leftover readings match each other with magnitude $v_{ij}$. The split pair at $i$ therefore has magnitudes $\{\beta_j,v_{ij}\}$. A signed sum of its readings is twice the singleton mass, giving $v_{ij}=|1\pm\beta_i\pm\beta_j|$.

In cycle order $0,1,2,3$, compare all four readings across diagonal 02. Cancelling the common $\beta_1,\beta_3$ gives $\{v_{01},v_{03}\}=\{v_{12},v_{23}\}$ as multisets. The other diagonal gives $\{v_{01},v_{12}\}=\{v_{03},v_{23}\}$. Hence opposite residuals agree. Some signed sum of the four magnitudes must equal $0$ or $\pm2$. Outside these finitely many hyperplanes four replies are necessary.

## Even two fixed parity readings can fail

Suppose the four $f_x$ are distinct and $51/52<f_x<1$. We prove that **no realization** admits two fixed linear reply readings with $R$ retained. Such a decoder would exclude a common difference $v\ne0$ in the kernel at every row. This limits the row to four points. Since the minority slice is nonempty, the majority slice contains at most three $y$ values.

Set $C_*=z+w$, $q=\Pr(C_*=1)$ and $\epsilon=16q<2/13$. Define

$$
p^*(x,y)=16\Pr(x,y,C_*=0),\quad
m(x,y)=16\sum_z(-1)^z\Pr(x,y,z,C_*=0).
$$

Every nonconstant Fourier coefficient of $p^*$ in normalized function convention has magnitude at most $q$. Indeed the corresponding sign on $(x,y)$, or that sign times $(-1)^{C_*}$, is tested, according to the dot product of its two coefficients. Thus its unnormalized expectation restricted to the majority equals up to sign that on the minority. The constant coefficient is $1-q$. Hence $|p^*-1|\le16q$ and $|m|\le1+\epsilon$.

The only possible frequencies $(u,d)$ of $m$ satisfy $u\cdot d=1$, since the majority indicator times $(-1)^z$ is the half-sum of the $z,w$ signs. These six frequencies split into two complementary planes with zero removed. Indeed writing the columns as $u$ and $d$ with the entries of the second column exchanged identifies the dot product with determinant. The invertible matrices are $I,A,A^2$ and their left translates by an invertible matrix outside that triple, with

$$
A=\begin{pmatrix}0&1\\1&1\end{pmatrix},\qquad I+A+A^2=0.
$$

Thus in dual two-bit coordinates $i,j$ the function $m$ is $F(i)+G(j)$ with both summands centred. At every $x$ each $z$ misses some majority $y$. At such a cell $m=\pm p^*$ with sign fixed by the other $z$. There are at least four cells of each sign with $|m|\ge1-\epsilon$. We now show that a single signed character agrees at **all** missing cells.

## The obstruction survives every choice of support

For each summand take the sets within $2\epsilon$ of its maximum and minimum. Every positive missing cell belongs to the product of the two upper sets, and every negative one to the product of the lower sets, by the bound on the global range of $m$.

If upper and lower sets are disjoint for both summands, let their sizes be $a,c$ for $F$ and $b,d$ for $G$. Then $ab,cd\ge4$ and $a+c,b+d\le4$. The product bound forces all four sizes to be two. The balanced sign of the two sets for $F$ works.

Otherwise suppose the sets for $F$ overlap. Its range is at most $4\epsilon$, so centring on four entries gives $|F|\le3\epsilon$. At the missing cells $G$ is at least $1-4\epsilon$ or at most $-1+4\epsilon$ with the required sign. Also $|G|\le1+\epsilon$ by averaging over $i$. Each such set has size at most two since $3(1-4\epsilon)>1+\epsilon$ and $G$ is centred. Complete these assignments to a balanced sign of $j$. The case with $G$ overlapping is identical.

A balanced sign on four points is an affine character. Returning to $(x,y)$ gives a sign with exponent $u\cdot x+d\cdot y+c$, $u\cdot d=1$. Hence for each $x,z$ the majority support contains the full line

$$
d\cdot y=z+u\cdot x+c.
$$

Indeed a missing value there would require the opposite sign. If the excluded difference $v$ leaves $w$ fixed, at most two majority locations are allowed. Thus the majority is exactly that line. If $v$ changes $w$, it forbids a parallel line in the minority, forcing the minority onto the complementary line. In either case a slice has constant $d$ projection at each $z$ with opposite signs across $z$. Therefore $|A|=p_x$ or $|B|=q_x$ for every $x$ in (2). The equality at $x+d$ contradicts distinctness.

This proof excludes every pair of fixed parities, even if one first optimizes the supporting law. It leaves adaptive readings and nonlinear encoders available.

## The exact gate obstruction on a native menu

[Menu.obl](Menu.obl) uses

$$
f=(997,989,984,981)/1000.
$$

These four numbers are distinct, exceed $51/52$, and miss every signed hyperplane in the three-reply obstruction. The [audit](audit.py) checks all sixteen sign choices using exact rationals. Thus every realization needs at least four supplement values on some row, and every pair of fixed parities fails in every realization.

Use the five deterministic graphs in the given order and the split all-positive law with weights

$$
(3,9,14,17,2,1955)/2000 .
$$

Direct summation gives the stated profile. This uses all 31 responses of the common menu. The [generator](build.py) checks the external integer counts, all low tests, the 105 independent direction pairs, and the exact encoder. In the native evaluator the first collision is cases 0 and 1. The initial joint `covers` demands four supplement labels. Two nonlinear bits pass, with positive `derive` results for all three replies.

### Why a single product cannot work here

On any four-point row, two successful output bits use all four words. Every nonzero linear combination of the two outputs must therefore split that row two against two. A circuit with at most one distinct `change` node has some nonzero linear combination cancelling that node. The result is affine in $R,T$, so it tests a fixed parity of $T$ up to a row constant.

The zero parity fails everywhere on four-point rows. For the seven nonzero masks $1,\ldots,7$ the first unbalanced four-point rows are respectively

$$
1,\ 1,\ 3,\ 1,\ 5,\ 3,\ 1.
$$

This proves the exact cost of **two** for the menu. The two fixed parity impossibility applies to every alternative support in the specified region. The single-product lower bound here uses the actual menu. They have different quantifiers.

## 4. The next irreducible reduction

The curve (5) is the exact convex lower bound in $U$, with only three contacts. Between those contacts, computing the **pointwise** minimum with variable magnitudes is still open here. One exact reduction for a fixed profile is [the rank-40 system](../sign/README.md#what-if-the-four-magnitudes-differ). Varying the profile on a sphere still requires a global comparison. At $U=1/2$ the infimum question and all boundary equality cases are settled.

The weight question on every minimizing support now has just one remaining scalar. The [language tests](Pairings.obl) recover the distinctions on which the matching equations act. Statistical maximality of the chosen batches is supplied. Once imposed, membership in the closed positive sector, fairness of the rank-four parity, and invariance under the sole support-preserving translation are equivalent. From the native perspective the last two are testable in different ways.

For a proposed execution rule, the precise next question is whether every limiting occupation law supported on those 14 cases and satisfying the low tests must have zero time average of the signed parity. A sufficient condition is a vanishing fraction of breaks in the admitted two-cycle motion. A counterexample without execution constraints is the 32-visit asymmetric law above. Mere pointwise success of `reuse` and `compile` is unchanged by that reweighting.

The result does not identify these probe frequencies with the older [294 contexts](../intrinsic/README.md), force their 512 to one ratio, or identify packet curvature with pivotality. It supplies an independent instance where one can derive which weights are invisible, which added interaction detects them, and exactly which treatment of time would fix them.

[Proof status and replay](Replay.md) · [Source snapshot](heads.txt) · [Previous sign theorem](../sign/Signs.pdf) · [Historical architecture](../history/README.md) · [Unified original report](../Report.pdf)
