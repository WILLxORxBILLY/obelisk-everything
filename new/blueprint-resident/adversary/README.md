# Reuse defects in the rank-six candidate circuit

[Data](panel.json) · [Source](Panel.obl) · [Finite proof check](query.py) · [Resource and replay verifier](verify.py) · [Native receipts](checks.log)

The source benchmark is [Reuse-rigidity](../packet/Reuse-rigidity.md). Work in its coefficient chart, $g=I$, with symmetric cubic, fixed diagonal and calibrated unit $\mathbf1$. The test interface releases a defect $D_x=M_x^2+M_x$, or a scalar $z^tD_xy$. Inspections of $M_x$ or even the two separate scalar outputs are stronger interfaces. The monitor can hold the first return and compare it with the second internally. All valid frames give the all-zero defect history. Thus lower bounds on the all-zero branch cover deterministic adaptive testing too.

## 1 · Analytic classification and a normal form for failure

For distinct indices mark the triple $ijk$ if $C_{ijk}=1$. The link at $i$ is the simple graph of marked pairs $jk$ on the other five vertices. Its adjacency matrix is the off-axis summand of $M_{e_i}$, the remaining summand being $[1]$. Passing basis tests makes this alternating symmetric matrix idempotent.

Its image is nondegenerate for the dot product by self-adjoint projection, and alternating since $\langle Ax,Ax\rangle=\langle x,Ax\rangle=0$. Thus rank is 0, 2 or 4. Rank 4 projects onto the entire even subspace, giving the complete graph on five vertices. Rank 2 projects onto a plane with alternating basis $u,v$, $u^tv=1$, so the matrix is $uv^t+vu^t$. Vertices with identical two-bit labels are nonadjacent. Distinct nonzero labels are adjacent. All three nonzero label classes have odd sizes by evenness and $u^tv=1$. Therefore the only link types, with sorted degrees, are

| Label | Graph | Degrees |
|---|---|---|
| Z | Empty | 00000 |
| T | Triangle plus isolates | 00222 |
| S | Complete tripartite, sizes 3,1,1 | 22244 |
| F | Complete | 44444 |

A pair has the same codegree seen from either endpoint. A Z excludes S and F. In the resulting Z/T case each T and its three neighbors form a complete four-vertex marked block. Each neighbor has already met all three possible neighbors in that block and must have a triangle link. Distinct blocks are disjoint. With six vertices there is room for at most one. Complementation of every triple exchanges Z/F and T/S, so this also settles F and the unmixed S case. The resulting 32 possibilities are the empty marking, a four-block marking (15 choices), and their complements. The four-block frame uses $I+J_4$ on those columns. Applying $I+J_6$ to any such frame complements each odd column and toggles every distinct triple, by orthonormality and the odd row sums. All 32 are true frame products. This claim concerns the abstract metric. Positivity in a contact chart is a separate filter.

In the remaining mixed T/S case a T has two zero-codegree neighbors, both T. An S has two codegree-four neighbors, both S. Hence there are exactly three of each. The S triple $A$ determines the marking uniquely. A triple is marked iff it has at least two vertices in $A$. There are 20 such assignments.

### A family in every odd-by-odd split

Let $A,H$ partition the coordinates into odd sets of sizes at least three. Use the same majority marking on distinct indices, with $A$ the winning side. For a vector $x$ write $u=x_A+\mathrm{parity}(x_A)1_A$ and $v=x_H+\mathrm{parity}(x_H)1_H$, padded by zeros. Then

$$D_x=uv^t+vu^t.$$

To verify, put $a=1_A$, $s=\mathbf1$. Distinct basis products are $s+e_i+e_k$ on $A$, zero on $H$ and $a+e_i$ for $i\in A,j\in H$. Squares are the basis elements. Summing gives $M_i s=e_i$ on either side, where $M_i=M_{e_i}$. Also $M_i a=a$ on $A$ and $M_j a=0$ on $H$. Applying the product rules again to each column gives $M_i^2=M_i$. Same-side maps commute. On three distinct indices in $A$ the result of two successive maps is the sum of the three axes. For two maps from $A$ applied to an $H$ axis the result is $a+s+e_i+e_k$. Two maps from $H$ give $a+e_i$ on an $A$ axis and zero on a third $H$ axis. For a cross pair $i,j$, the commutator vanishes on those two axes and maps the remaining $A$ axes to $1_H+e_j$, the remaining $H$ axes to $a+e_i$. This is the symmetric outer sum of $a+e_i$ with $1_H+e_j$. Expand $D_x$ and sum these commutators to get the formula.

Therefore the defect has rank two exactly when $x$ is nonconstant on **both** sides. Otherwise it vanishes. Complementary majority forms have identical defects on **every** launch, although the products differ.

## 2 · A growing lower bound even for full defect maps

On $n\ge6$ coordinates, after all reference-basis tests, any panel of extra whole-map defect tests certifying frame membership throughout the calibrated candidate class needs at least $\lfloor n/2\rfloor-1$ tests. This lower bound applies to deterministic adaptive panels with no extra readings. It concerns the full candidate class, independently of whether a given false product is physically offered.

**Proof.** Fix the $t$ launches along the zero branch. Reserve three coordinate positions $H$, and on the remaining $m=n-3$ positions let $W$ be the span of the restricted launches and the all-ones row. If $W^\perp$ is not totally isotropic, take $u,v$ there with dot product one. They are even. Choose an odd vector $w$ orthogonal to their plane such that the rest of its complement has an orthonormal basis. This is always possible. The plane complement is nondegenerate and nonalternating since it contains the nonzero norm-functional representative $\mathbf1$. Split off odd unit vectors until the remainder is alternating. Each residual hyperbolic pair $p,q$ together with one odd unit $b$ can be replaced by the three orthonormal units $b+p,b+q,b+p+q$. Hence the plane complement has an orthonormal basis and $w$ may be its first member.

Now use the three orthonormal directions $w+u,w+v,w+u+v$ as the first half of the six-axis majority example, with the three reserved axes on the other side. On every unused direction use ordinary coordinate AND as a direct summand. Orthogonal transport preserves the unit, diagonal and symmetry. Every original basis vector has zero projection onto at least one of the two halves, so every basis test passes. The three new coordinates of every prescribed launch agree, so every requested map passes too. A sum of one axis from each side still fails.

It remains to choose the reserved triple. If $n\ge2t+6$, then $\dim W^\perp\ge m-t-1>m/2$ and any triple works. For $n=2t+5$, failure for every triple would force $W=W^\perp$ on every retained subset. Every launch would be even on every such subset. Swapping one coordinate implies it is constant, contradicting $\dim W=m/2$.

For $n=2t+4$ and $t\ge2$, suppose all choices fail. Then $W^\perp\subset W$, so the dot product restricted to $W$ has rank at most $2(t+1)-m=1$. The ones row has norm one. Writing $c_i$ for the column of all $t$ launch bits at position $i$, every retained subset $R$ of size $m$ satisfies

$$\sum_{i\in R} c_i c_i^t=\left(\sum_{i\in R}c_i\right)\left(\sum_{i\in R}c_i\right)^t.$$

Take the XOR of four such identities, choosing either $i$ or $j$ and either $k$ or $l$ with a fixed common remainder. For all four distinct positions the two differences $c_i+c_j,c_k+c_l$ are dependent. Thus at most two distinct columns occur. Indeed with three distinct columns a fourth cannot repeat one of the three, and it must equal their sum. A fifth would be forced to equal the fourth, contradicting the same no-repeat condition on three of the first four and the fifth. Hence $\dim W\le2$, again impossible since $m\ge5$. At $n=6,t=1$ any binary launch is constant on a triple. This finishes the bound.

## 3 · Sharp scalar and preparation costs at six

After all basis tests no single full defect map suffices. Two **scalar bits** do suffice. In integer bit coordinates, take $(x,y,z)$ equal to $(3,4,8)$ and $(21,3,12)$. They are complementary on every majority marking, as the outer-sum formula verifies on the ten unordered splits. Thus their XOR is the exact rejection flag. Across all unrestricted single scalar tests there are 31 distinct failure supports, one empty, fifteen of size eight and fifteen of size twelve. The [checker](verify.py) uses the complement symmetry in each argument to cover the full space. The all-ones vector is killed by $D_x$, and $D_{x+\mathbf1}=D_x$. The peer minimum of three whole maps restricts $x$ to pair sums.

Use the rank-six [positive chart](../packet/Action.md) with pairing columns $36,20,11,4,2,1$, so $L=B$ for the two reference frames. An ambient triple $(p,q,r)$ supplies coefficient arguments $(Bp,Bq,Br)$. The product result is fed back as a general vector. Only the three initial directions are charged here. No positivity restriction is assumed on that feedback vector.

| Allowed initial directions | Optimal residual queries | Example ambient triples |
|---|---:|---|
| Six axes | Impossible | Both forms 367 and 656 survive even unrestricted second inputs and readers |
| One new positive production | 3 | (1,2,32), (4,8,16), (18,1,32) |
| Two new positive productions | 3 | Same panel |
| Three new positive productions | 2 | (18,12,33), (12,32,16) |

The blind split is $A=52$ or $11$. Each bare first direction is constant on one side. Prepare $18=T_2(16)$, $12=T_4(8)$ and $33=T_1(32)$ by actual positive turns. To prove the preparation bound start with the six axes, keep all previous values, and append each absent sum of hitting stored inputs. At exact budgets 0,1,2,3 the numbers of distinct resulting menus are 1,5,20,78. Of these 0,2,11,59 admit a separating panel of any size and 0,0,0,5 admit a two-bit panel. This exhausts any such production policy along the zero branch. An arbitrary free XOR, an extra prepared direction, permission to read intermediate outputs, or another contact geometry changes this cost model.

## 4 · Native implementation and limits

Run `python3 -B verify.py /absolute/path/to/obelisk-lang | diff -u checks.log -` in this directory with Bash pipefail. Passing `-` instead of a binary runs only the structural checks. [Panel.obl](Panel.obl) evaluates 52 parallel candidate columns using ten supplied 52-bit readings. The model has six named chart axes and 36 table entries. The six names are ambient calibration directions. They are not assumed to be the elementary decomposition. The program constructs the remaining ten cubic coefficients by the unit constraint, implements the basis projections and both iterations of each scalar probe with native AND and XOR, and forms the decision bit. The ambient preparations and their returns are native turns. Each generated direction is compared against the six axes. The returned preparations are checked against the same axes.

The [ledger](checks.log) counts source assignments and cumulative operations through each cut. Through the restoration cut it uses six turns, 72 comparisons, 2,310 vector XORs and 2,622 vector ANDs. Audit adds 711 XORs and 237 ANDs and then two output aliases and two judgments. The expected 237 columns of 52 bits include both actual intermediate vectors for each probe. Expected values enter only after the computational cuts. The verifier also compares the returned verdict and residual directly and reverses each judgment independently. [panel.json](panel.json) records each coefficient word, majority mask and the two vectors and bit for each test. The source is 207,099 bytes. Six nominal ports and three generated directions do not certify attachment to any true source. The candidates are supplied algebraic controls. No claim is made that a false product is an elementary apparatus or that a passing circuit authenticates provenance.
