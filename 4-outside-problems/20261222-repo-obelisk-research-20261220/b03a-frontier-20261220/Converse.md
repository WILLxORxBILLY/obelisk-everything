# An intrinsic converse for ordinary hypergraph products

Let $W\ge5$ be fixed, $k\ge3$, $D\ge2$, and let $N_{\rm HGP}(k,D;W)$ be minimum length among binary ordinary CSS hypergraph products with distance at least $D$, intrinsic check weight at most $W$, and full logical GL by physical coordinate permutations. We allow arbitrary redundant input matrices and impose no degree bound. I obtain
\[
 D\,\max\{D,2^{k(k-1)/2-C_W k}\}
 \ \le N_{\rm HGP}(k,D;W)
 \ \le C D\,\max\{D,k F_k\},\qquad F_k=\prod_{j=1}^k(2^j-1).
\]
In particular the logarithm in base two equals $\log D+\max\{\log D,k^2/2\}+O_W(k)$ uniformly. The lower bound does not require physical permutations to preserve a supplied presentation or to lift from a factor.

## 1. Recovering the active grid

Use [He et al., Theorem 3, Appendix A, (67)](https://arxiv.org/html/2607.12948v1#A1) only for the unique active summand and the dimensions before deleting any coordinates. Alternatively the argument for those dimensions is as follows. In each nonzero X summand, a simple tensor of a surviving coordinate class and a minimum kernel vector achieves the kernel distance. Contracting with a dual kernel vector proves the reverse inequality. If both summands survive, choose these minimum representatives in the two summands. Every representative of their sum has at least the sum of these two weights, one forced in each block. This contradicts transitivity. If both dimensions of the surviving summand exceed one, choose two independent surviving coordinate classes and two independent kernel vectors. Dual contractions selecting each one and their sum give three nonzero kernel words. The sum of their weights is at most twice the weight of the block, coordinate by coordinate. Thus this class costs at least three halves of the minimum, again impossible. The block quotient decomposition used here is ordinary Künneth over a field.

After block exchange, transposition or sector exchange as necessary, let $A,B$ be binary matrices with $\ker A=\langle r\rangle$, $\dim\ker B=k$. Full action remains full under dualization. Set $I=\operatorname{supp} r$, $J$ the union of supports in $K=\ker B$. The X and Z stabilizers are respectively
\[
 (L,R)=(A^T\Lambda,\Lambda B^T),\qquad
 (L,R)=(\Gamma B,A\Gamma).
\]
The X class is $r^TL=b^T$ on cycles. For $i\in I$, $(e_i b^T,0)$ achieves its lower bound $|b|$. Thus all nonzero $b$ have one weight $d_X$. Similarly $(r e_j^T,0)$ for $j\in J$ is a Z logical, so $|I|\ge d_Z\ge D$. In fact equality $d_Z=|I|$ follows by pairing with copies in each layer of any X class hitting that Z logical.

Every minimum X representative has $R=0$ by the contraction bound. Its rows then lie in $K$ by the cycle equation $LB^T=A^TR$. Exactly one row is nonzero, necessarily in $I$. Two distinct nonzero words in the same layer intersect in $d_X/2$ by the one-weight property. Different layers are disjoint. Thus the connected components of the intersection graph of minimum X supports recover exactly the sheets $\{i\}\times J$ by taking unions. The whole rectangle is intrinsic.

Project the X stabilizer onto this rectangle. Its image is **all** patterns even down each column, because $\operatorname{im}A^T=r^\perp$ and columns of $\Lambda$ are independent choices. Weight-two vectors in this projection recover each column. Every automorphism therefore acts by $(i,j)\mapsto(\pi i,\sigma j)$ on the rectangle, even when its action off the rectangle is complicated. Its logical action is precisely $\sigma$ on $K|_J$ by the minimum representatives. In particular these column permutations induce full GL.

## 2. Recovering bounded incidence despite arbitrarily many layers

Take as $\mathcal Z$ the **union** over all distinct $i,h\in I$ of the restrictions to $J$ of $(L_i+L_h)^T$ from Z stabilizers $(L,R)$ of weight at most $W$. This union is invariant under the common permutations $\sigma$. Its span is $(K|_J)^\perp$, since the short stabilizers span, the unrestricted row difference for any fixed pair is the row space of $B$, and coordinates outside $J$ vanish identically in $K$. Pure-sector short generators exist by projecting even a mixed CSS generating set.

A union bound over layers would lose exactly the factor we need. Instead each $z\in\mathcal Z$ has a hidden binary witness
\[
 (\widehat z,t),\qquad \widehat z=B^Tt,\quad
 \widehat z|_J=z,\quad |\widehat z|+|t|\le W.
\]
Indeed for $(L,R)=(\Gamma B,A\Gamma)$ realizing $z$ on a pair $i,h$, take $\widehat z=(L_i+L_h)^T$. Solve $A^T u=e_i+e_h$ using $\operatorname{im}A^T=r^\perp$. Then $t=R^Tu$ works and $|t|\le |R|$, while $|\widehat z|\le|L|$. The weight here is Hamming weight on entries.

Conversely we have sparse tests spanning the **full** column space of positions of $B$. Fix one layer $i\in I$. Take $s=L_i^T$ from short X stabilizers. The $s$ span the entire ambient binary vector space because projection of $r^\perp$ to coordinate $i$ is onto. Also $|s|+|Bs|\le W$ since $LB^T=A^TR$. Hence every test $(s,Bs)$ is short and orthogonal to every witness. Passing every test is sufficient for the equation $\widehat z=B^Tt$.

Starting from $\mathcal Z$, repeatedly adjoin the common core and all petals of every sunflower of $R_0=H!W^H+1$ distinct equal-size supports with nonempty core, where $H=2^W W$. Include all possible such operations until stable. The closure is invariant. Every new member still has a witness, with the revised budget
\[
 |\widehat z|+|t|\le 2^{W-|z|} W.
\]
To see this, choose one witness per member of the sunflower. Their supports on the disjoint union of ambient and auxiliary positions are distinct. By [the sunflower bound, Mao–Sun–Zhang Lemma 5.1](https://arxiv.org/html/2609.16542v1#S5), at least $W+1$ of the witnesses form a sunflower. Its core restricts to the prescribed core. Every test misses at least one of the $W+1$ disjoint petals, so pairs evenly with the core. Thus the core is a witness. Its weight is at most the smallest budget of the selected members.

There is a subtlety. For an unselected member, the core witness need not be contained in its witness. Because the projected supports have equal size, the core witness has budget at most that of any member. Subtracting it from each original witness gives a valid petal witness of at most twice that budget, allowed since each petal has strictly smaller support. The core itself is also smaller. Hence the induction is valid for this uniform-size rule, which is the rule used throughout. No group action on witnesses is needed.

Retain those nonzero members of the closure which cannot be expressed as the sum of two strictly smaller members on disjoint supports. They span by induction and still generate exactly $(K|_J)^\perp$ by the witness property. At each active column there are at most $\sum_{j=1}^W j!(R_0-1)^j$ retained members through it. Otherwise a uniform-size sunflower of size $R_0$ through that column would split every member into a nonempty core and nonempty petal in the closure. This gives a bounded-degree, invariant incidence graph on $J$ and these members.

The incidence graph is connected. Otherwise its kernel splits over components and each component meeting $J$ contributes a nonzero word by activity. Two such disjoint words contradict the one-weight property by addition. All retained supports are nonempty. Thus the stabilizer of any column in the column permutation group has only prime factors at most the degree bound $\Delta_W$, by propagating through distance shells. As in [Mao–Sun–Zhang Lemmas 5.5–5.6](https://arxiv.org/html/2609.16542v1#S5), each column orbit size is divisible by the entire part of $|\mathrm{GL}(k,2)|$ supported at primes above $\Delta_W$. In particular
\[
 |J|\ge 2^{k(k-1)/2-C_W k}.
\]
Together with $|J|\ge d_X$ and $n\ge |I||J|$ this proves the lower bound. The constants from the sunflower argument are very large. This is an asymptotic theorem.

## 3. Upper bound and its consequence

Use the complete-flag matrix in [the threshold proof](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/threshold/POST.md). Its $Q_0=(4k-5)F_k/3$ sites and $M_0=(6k-11)F_k/3$ indexed checks have weights and degrees at most three. Replace each chamber site by a path of copies with consecutive equalities. Allocate its at most three original incidences at distinct copies. Use
\[
 p=\max(3,\lceil 2D/((k-1)F_k)\rceil)
\]
on each chamber site and no replication at hubs. The action and kernel persist. Of the $(k-1)F_k$ original chamber sites, at least half are nonzero in any nonzero codeword by transitivity on line labels. Thus classical minimum distance is at least $D$. Length and row count are $O(k F_k+D)$, degree and weight at most three. Tensor with the repetition interval of length $D$ as in that proof. This gives both budgets at most five and distance exactly $D$ on $O(D(kF_k+D))$ qubits.

Consequently at any fixed $k/\sqrt{\log_2 n}\to c$ with $0<c<\sqrt2$, the optimal exponent for ordinary phantom HGP is
\[
 \min\{1/2,\ 1-c^2/2\}.
\]
Indeed the logarithmic upper bound follows from the two lower bounds. To attain it take $\log_2 D\sim k^2/(2c^2)$ for $c\le1$ and $\log_2 D\sim(1/c^2-1/2)k^2$ otherwise. At $c=\sqrt2$ subquadratic $\log D$ is attainable, for instance $D=2^k$. For $k=o(\sqrt{\log n})$ choose $D$ dominating $k F_k$ on the log scale. The statement refers to achievable sequences, without prescribing every integral length.

The more general tensor construction need not be an ordinary HGP. In particular the weight-five construction with exponent above one half cannot be an ordinary HGP even up to coordinate permutation. This converse does not cap the exponent of all CSS codes.

## 4. A sharp leading constant above the flag scale

The [independent review](Flags/ConverseReview.md) sharpens the finite lower bound. Full GL on $K$ makes every nonzero coordinate functional occur equally often, so $d_X=|J|2^{k-1}/(2^k-1)$. Both input check counts dominate their ranks. Therefore with $J_*=(2-2^{1-k})D$,
$$
 n\ge |I||J|+(|I|-1)(|J|-k)
 \ge D J_*+(D-1)(J_*-k).
$$
For $k\to\infty$ and $k F_k=o(D)$ this is $(4-o(1))D^2$. In the replicated construction $Q=p(k-1)F_k+(k-2)F_k/3=2D+O(k F_k)$. Subdivision adds equal counts of sites and checks, so $M=Q+O(kF_k)$. Its length $DQ+(D-1)M=(4+o(1))D^2$ matches. Thus the optimal constant in $d/\sqrt n$ in this regime is **one half**, improving the earlier balanced example's $1/\sqrt5$. The construction retains weight and degree five. For fixed $k$ and $D\to\infty$ use $p=\lceil(2-2^{1-k})D/((k-1)F_k)\rceil$ instead, since the exact active fraction is known. The same argument gives $N_{\rm HGP}/D^2\to4-2^{2-k}$.
