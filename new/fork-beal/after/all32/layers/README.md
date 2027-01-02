# Strict saving at unbounded rank, with every type a triple

[Ten-position seed](../fraction/README.md) · [Two-call compiler](../../bank24/obtain.py) · [Diagonal model](../../price25/CODES.md) · [Check](grow.py) · [Lean](Grow.lean)

**Theorem.** For every integer $t\ge4$ there is a connected two-call incidence graph on $r=\binom t2$ ordinary vertices with a separate cancelling fold for the loop. Including the terminal, the rank is $r$. Every distinct column has multiplicity three. The minimum diagonal length is exactly $r+t+1$. Unrestricted sharing attains length at most $r+t$ in the same sign stage. Thus the corresponding four-turn full-bank bills are $L+t+1$ for the optimal diagonal construction and at most $L+t$ for unrestricted sharing under the hypotheses of [Report 24](../../bank24/FOUR.md). This gives infinitely many strict instances with growing redundancy and triple rank. The theorem gives a lower bound of one on the saving, independent of $t$.

## 1. Building the source and its shared products

Use the first four coordinates of $V=\mathbb F_2^t$ for the [seed](../fraction/README.md). Starting with its ten points, append all new coordinate units and every sum of two different units involving a new coordinate. There are $r+t$ points. The nonunits index an output basis. Label each nonunit with its basis vector and each unit with the sum of labels of nonunits containing it. Write $U$ for the label map, $p_a=(a\cdot x)_x$ for an evaluation word and $W(a,b)=U(p_a p_b)$ for the product of two such words followed by labeling. Pointwise multiplication is meant throughout.

By construction $U p_a=0$. The induced map $W:\Lambda^2 V\to\mathbb F_2^r$ is invertible. On old coordinate pairs its matrix is the seed basis $33,34,32,36,40,48$ in order $12,13,23,14,24,34$, with zero new components. Every remaining pair gives its own new unit. Use low-bit-first integer vectors below.

Begin with all edges of the complete graph on $0,\ldots,5$ and the loop. Set $H=4$ for the loop and choose spoke columns $F_1,\ldots,F_5=1,3,9,36,59$ as in the seed. An edge $ij$ away from vertex zero has column $H+F_i+F_j$. The key feature of these actual seed coordinates is

$$H+F_1=W(1,10),\qquad H+F_4=W(2,4).$$

The two pairs together form a basis of the old four-space. For each new coordinate unit $x$ and each $(i,a,b)$ in

    (1,1,10)  (1,10,1)  (4,2,4)  (4,4,2)

add a fresh vertex $j$ and two edges $0j,ij$. Assign $F_j=W(a,x)$. Then $H+F_i+F_j=W(a,b+x)$. For each pair of distinct new units $x,y$ add another fresh vertex $j$ with just the edge $0j$, assigning $F_j=W(x,y)$. These assignments, together with the loop, give a basis on the spokes plus loop. Indeed the old columns span all six old pairs, the four columns per new unit span its four pairs with old units, and the last columns supply all new-new pairs.

Triple every edge and the loop. Compile ordinary endpoints and three padding sites by the actual adjacent-switch and cut compiler in Report 24. The ordinary connected graph has $r$ vertices, so discarding its vertex-zero incidence row and the zero padding row leaves $r-1$ independent incidence rows. The terminal adds one by its loop bit. Sending the terminal unit to $H$ and incidence unit $i$ to $H+F_i$ gives exactly the columns above. This invertible row change uses free additions. The number of types is $r+10+4(t-4)$.

Every ordinary edge is a product target $W(a,b)$, hence has three disjoint masks by the seed argument. For the exceptional loop use the same $3\times3$ matrix construction on the low four bits of each point. New points project to zero or to an old unit, so every new matrix has rank at most one. The unique identity point 9 still carries label $H$. The weighted cancellations survive because the four old linear evaluation words still lie in the kernel. The [pure-tensor correction](../../price25/CODES.md) across distinct classes is unchanged. Thus $r+t$ positions suffice. For the diagonal upper bound append one position labeled $H$. Use the old singleton at 9, its XOR with $p_3$, and the appended singleton. These masks are disjoint since $3\cdot9=1$, and each has label $H$.

## 2. Why a different diagonal labeling cannot tie

Suppose a diagonal scheme uses at most $r+t$ positions. Its kernel $C$ has dimension at most $t$. The seed triple criterion gives an alternating product map $\Lambda^2 C\to\mathbb F_2^r$ whose image contains every triple target. Rank forces $\dim C=t$ and this map is an isomorphism. Pull all columns back along it. In the rest of the proof $H,F_i$ denote these **hypothetical** preimages, with no use of the chosen seed coordinates. Every pulled-back target is a nonzero decomposable bivector, the wedge of two independent vectors.

Put $A_i=H+F_i$ for $1\le i\le5$. For $i\ne j$ the four bivectors

$$H,\qquad H+A_i,\qquad H+A_j,\qquad H+A_i+A_j$$

are decomposable by the loop, spokes and edges. On any four basis coordinates the Plücker polynomial $q(v)=v_{12}v_{34}+v_{13}v_{24}+v_{14}v_{23}$ vanishes on every simple bivector by expansion. Adding these four equations gives the corresponding coordinate of $A_i\wedge A_j=0$. This holds on every four coordinates. In particular the independent five-dimensional span of the $A_i$ has all its pairwise wedge products zero.

Each $A_i$ is the sum of two decomposables. If their supporting planes intersect, this is a simple bivector since they share a factor and $A_i\ne0$. Otherwise take a basis in which $A_i=e_1\wedge e_2+e_3\wedge e_4$. Any $B$ with $A_i\wedge B=0$ then lies in the exterior square of the first four-space. Indeed every component with two outside indices is forced zero by its coefficient with $1,2$, and one outside index with an inside index is forced zero by pairing with the opposite inside pair. On that exterior square, wedge into the fourth power is a nonsingular alternating form in dimension six, pairing complementary basis pairs. A subspace annihilating itself has dimension at most three, contradicting the independent five. Thus every $A_i$ is simple. Also $H\wedge A_i=0$, by expanding $q(H+A_i)=0$ on each four-coordinate set now that both terms are simple.

Consequently the six independent bivectors $H,A_1,\ldots,A_5$ have pairwise meeting supporting planes. They share a line. To see this, take two planes meeting in a line $D$ and spanning a three-space $T$. Any further plane missing $D$ must meet these planes in distinct lines and hence lie in $T$. If one such plane exists, even planes containing $D$ must lie in $T$ to meet it. This would put all six bivectors in $\Lambda^2 T$ of dimension three. The common line follows. In particular $6\le t-1$.

Now the planes of $A_1,A_4$ together span a three-space $S$ containing that line. Unlike the concrete four-dimensional span used to construct the graph, this is forced in **every** putative diagonal solution at equality. For each new two-edge vertex $j$, simplicity of $F_j$ and $A_i+F_j$ implies $A_i\wedge F_j=0$. Their planes meet, so $F_j\in S\wedge C$. The six old directions also lie there by the common line. These directions are independent, requiring

$$6+4(t-4)=4t-10\ \le\ \dim(S\wedge C)=\binom t2-\binom{t-3}2=3t-6.$$

This implies $t\le4$, contradicting $6\le t-1$. The single appended diagonal position is optimal.

## 3. Scope and replay

The count of sites $m=3(r+10+4(t-4))$ is quadratic in $t$. Stable insertion on the two calls per site uses at most $\binom{2m}2$ swaps and $O(m^2\log m)$ encoded bits. The explicit point, mask and label arrays use $O(m^2)$ bits. Computing and inverting the basis map uses $O(m^3)$ bit operations by binary elimination. Even expanding every ordered site pair at every sign position is polynomial, with a conservative $O(m^4)$ bit-operation bound allowing $O(m)$ bits per coefficient. The full bank still pays for its output size. The proof concerns the comparison with the specific diagonal stage and does not establish optimality among unrestricted programs.

From this directory run

    python3 -IB grow.py | diff -u grow.log -
    lean -DwarningAsError=true Grow.lean | diff -u lean.log -

[Python](grow.py) replays the literal route and vector exchange, rank, product identities on all nine local coefficients per type and appended loop masks for $4\le t\le12$. In [the log](grow.log), required and fan_cap are the two sides of the final dimension test. At four they tie and the common-line dimension already contradicts feasibility. [Lean](Grow.lean) checks the polarization identity on a general Plücker coordinate and arithmetic contradiction given the dimension bounds. The geometry and unbounded construction are written proofs.
