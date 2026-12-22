# Matching the cube exactly through six letters

## Statement

For every sufficiently large odd $r$ there is another conflict graph on $N=r2^{r-1}$ letters of the same degree as the cube conflict graph. It has the same unlabeled distribution of all-even signed shuffle coefficients through length six, the same number of negative six-step loops in the middle inclusion graph, and the same first three traces of its middle Gram matrix. Yet its maximum signed norm divided by $N$ tends to $1/\sqrt2$, while the cube value tends to zero. By the [layer comparison](Proof.md) this separation also holds for twice the corresponding middle singular norm divided by $N$.

The rival is an admissible Pauli conflict graph. It does not have the required original hypercube incidence geometry. This refutes an inference from local data alone and supplies no counterexample to the unrestricted cube conjecture.

## Exact counts on the cube

The graph has degree $d=2(r-1)(r-2)$. Every adjacent pair has $\lambda=3r-8$ common neighbors. Here is a direct count. Use binary direction masks $1,2,4,8,\ldots$. A conflicting pair has just one crossed incidence, so its endpoints form a three-step path in distinct directions. By translation, permutation and, if needed, exchange of the two parts, the pair is $(0,1),(3,7)$. Write $+$ for xor in this paragraph. Neighbors of the first letter are
$$
 (a+b,a)\quad\text{or}\quad (1+a,1+a+b)
$$
with distinct direction masks $a,b$ different from $1$. In the first family conflict with the second letter requires exactly one of $a=2$ and $\{a,b\}=\{2,4\}$. This yields $r-2$. In the second family exactly one of $2\in\{a,b\}$ and $a\in\{2,4\}$ must hold. This yields $2(r-3)$. The triangle count is therefore $T=Nd\lambda/6$.

For any regular graph write $x_i$ for the number of triples inducing $i$ edges. They are determined by
$$
 \sum x_i=\binom N3,\quad
 x_1+2x_2+3x_3=Nd(N-2)/2,\quad
 x_2+3x_3=N\binom d2,\quad x_3=T .
$$
The number of negative triangle signs is $x_1+x_3=Nd(N-2)/2-2N\binom d2+4T$. Its fraction among triples is asymptotic to $3d/N$, so it vanishes on both families.

Every all-even word of length at most six uses at most three letters. A signed coefficient on these depends only on the induced graph and the multiplicities assigned to its vertices. Relabeling preserves its sign since the counts are even. The triple counts fix the unlabelled graph counts on three vertices and the edge count fixes those on two. This proves equality of coefficient multisets for each multiplicity shape separately. For alternating closed walks the unused coordinates only contribute a number of completions depending on the starting pattern and layer size. Thus the alternating trace counts also agree through six letters. This does not claim equality with labels attached.

## Construction of the second graph

Set $C=\binom{d+1}{3}$, $b=2\lfloor T/(2C)\rfloor$ and $t=T-bC<2C$. Use disjoint components as follows.

1. Use $b$ copies of $K_{d+1}$, providing $bC$ triangles.
2. Use $t$ copies of a $d$-regular graph on $12d$ vertices with one triangle. Start with six disjoint $K_{d,d}$. In each of the first three choose a left vertex $x_i$ and two distinct right vertices $y_i,z_i$. Remove the six edges $x_i y_i,x_i z_i$. Join the three $x_i$ in a triangle and add the matching $y_i z_{i+1}$ cyclically. Degrees are restored. The only vertices meeting two new edges are the three $x_i$, each adjacent externally only to the other two. A single external edge cannot close a triangle with two internal edges. Thus there is exactly one triangle. The other three bipartite components are padding.
3. The remaining even size is $U=N-b(d+1)-12dt$. Because $b(d+1)\le N\lambda/(d-1)$ and $12dt=O(d^4)$, $U/N\to1$. For large $r$ use $h=\lfloor U/(2d)\rfloor-1$ copies of $K_{d,d}$. Fill the last even size in $[2d,4d)$ by a bipartite circulant between equal parts, joining each index to the shifts $0,\ldots,d-1$. This creates no triangles.

For any $d$-regular graph with $d>0$, in any common state let $u_i$ be the absolute Pauli expectations. On a conflicting pair $u_i^2+u_j^2\le1$, by squaring a real linear combination of the anticommuting involutions. Summing over edges yields $\sum u_i^2\le N/2$. Thus the signed norm is at most $N/\sqrt2$.

For the lower bound use the explicit strings from [§2](Proof.md) and put disjoint components in separate tensor factors. A $K_{d,d}$ contributes norm $d\sqrt2$ at the positive signing. Order the left part first. The left letters are $X_i$ times the product of the right $Z$ operators, and the right letters are $X_j$. Fix left $X$ signs positive. The span of the two right configurations with all $X$ signs respectively positive and negative realizes $d(X+Z)$. Other components can use a maximally mixed state and give zero expectation. The normalized lower bound $2dh/(N\sqrt2)$ therefore converges to $1/\sqrt2$. In contrast [the earlier estimate](../../Pruning.md) bounds the cube value by $1.647639/\sqrt r$.

## Smallest separating even order for the finite pair

At $r=3$, [the exact graphs](testdata.json) have $N=12,d=4,T=8$. Both have 128 negative triples out of 220. A seeded degree-preserving switch search found the second graph. All figures below are integer sums. The unrestricted column sums use even multiplicities for each individual letter. The alternating columns use the unnormalized trace starting at cardinality six.

| Length | Cube even | Rival even | Cube alternating | Rival alternating |
|---:|---:|---:|---:|---:|
| 2 | 12 | 12 | 5,544 | 5,544 |
| 4 | 312 | 312 | 66,528 | 66,528 |
| 6 | 9,888 | 9,888 | 937,440 | 937,440 |
| 8 | 339,456 | 337,792 | 14,152,320 | 14,200,704 |

The edge labels $(0,1,5)$ give opposite triangle signs, so the word $0,1,5,0,1,5$ separates them in one labeled test. The [native receipt](exchange-native/triple-replay.out.json) verifies $+I$ and $-I$ for the canonical realizations. The [recovery check](exchange-native/read.out.json) gives an exact one-bit repair on these two rows. The first divergent aggregate appears at length eight and the comparison direction reverses between the two conventions. A finite ordering of the two traces does not determine their limiting norm ordering.
