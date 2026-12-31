# 03 · Closed formulas, including a shared-readout obstruction

Use $p=\beta^2>1/2,\ q=1-p>0,\ r=\lceil1/q\rceil$. Let $k=2n-D_Q$ be the saving over separate perfect bits. The phrase “save $k$” below means save at least $k$. All endpoints marked by weak inequalities are attainable.

## Theorem 3 · Resource rules

1. Always
   $$
   \left\lfloor\frac{2n}{2r-1}\right\rfloor\le k\le
   \left\lfloor\frac{n-1}{r-1}\right\rfloor.
   $$
   The lower value is **exact** for $q=1/r$ at every $n$.
2. If $1+(r-2)q\ge 2\sqrt p$, the upper value is **exact** at every $n$.
3. The minimum number of cases needed to save one, two and three dimensions, respectively, is
   $$
   r,\qquad 2r-1,\qquad
   \begin{cases}
   3r-2 & q\ge 5/(5r-1),\\
   3r-1 & q<5/(5r-1).
   \end{cases}
   $$
   In the first branch $k\ge\lfloor3n/(3r-2)\rfloor$ for all $n$. These rules give the whole high-bias staircase for every $n\le8$ without algebraic elimination. Chapter 02 covers all other inputs, including arbitrary large $n$.

### Counting and constructions

A tree with saving $s$ has at least $(r-1)s+1$ edges by Chapter 02. For a star of degree $r$, use dimension $r-1$ at the center and one per leaf. Take a coisometry with kernel the constant line, hence every column norm is $\sqrt{1-1/r}$. This saves one. To save two, join two such centers by one edge, leaving $r-1$ private leaves at each. With $b_0=\sqrt{1-1/r}$ take the center block $Y=b_0 e_1e_1^*$, size $r-1$. Complete by the contraction
$$
 \begin{pmatrix}
 Y & (I-YY^*)^{1/2}\\
 (I-Y^*Y)^{1/2} & -Y^*
 \end{pmatrix}.
$$
The matrix is unitary by singular value decomposition. Rotate each leaf basis so its squared edge norms are constant, using a Fourier matrix in a singular basis. The value is $(r-1-b_0^2)/(r-1)=b_0^2$. More generally if the top row $[Y\ B]$ and first column $[Y\ C]$ are contractions, write $B=(I-YY^*)^{1/2}V$, $C=W(I-Y^*Y)^{1/2}$ for contractions $V,W$. These factorizations follow by inverting the square roots on their supports. The free corner $-WY^*V$ then completes the contraction, also for rectangular $Y$. This free block is part of the same readout.

Use pairs and a possible single star to save $s$ on $(r-1)s+\lceil s/2\rceil$ edges. The remaining cases each take two dimensions. This proves the two universal bounds. The pair construction already beats the single common Fourier block of Report 09, for example at $n=5,p=2/3$ it takes eight dimensions in place of nine.

For the second rule take a path of $s\ge2$ centers, each of total degree $r$. Each center $v$ has internal degree $l=1$ or 2. Choose a coisometry from its $r$ incident coordinates onto $\mathbb C^{r-1}$ whose kernel is a unit vector with squared entries $q$ on every private leaf edge and $(1-(r-l)q)/l$ on each internal edge. Leaves use the one-dimensional identity. For each color sum these coisometries to obtain $F_A,F_B$ on the **same** edge space. Take $K=F_A F_B^*$. This is a contraction. Each edge block is a single outer product because the endpoints share just that edge. The norm on a leaf edge is $\sqrt p$. On internal edges the two squared incidence norms are each at least
$$
 \min\{(r-1)q,(1+(r-2)q)/2\}=(1+(r-2)q)/2 .
$$
Thus the edge norm is at least $\sqrt p$ under the stated hypothesis. This realizes every saving $s$ on the minimum $(r-1)s+1$ edges. The edge space in this factorization is an index for computing matrix entries. The realized operator is the rectangular $K$ of Chapter 01.

## The exact three-center threshold

By the counting bound the only question for a saving of three is feasibility at $3r-2$ edges. Below $q_3=5/(5r-1)$ no vertex of saving $s\ge2$ can use its minimum degree $(r-1)s+1$, since $s/((r-1)s+1)\ge2/(2r-1)>q_3$. Thus only a path of three degree-$r$ centers with dimension $h=r-1$ each can attain the count there. We solve this path at every $q$ in the band.

Represent the contraction by two families of subspaces in a common inner product space, orthogonal within each color, with cross inner products $K$. For instance map the two sides by $x\mapsto(x,0)$ and $y\mapsto(Ky,\sqrt{I-K^*K}y)$. Conversely the cross inner product matrix is a contraction. This Gram argument introduces no persistent space. For a vertex $v$ write $H_v$ for its subspace.

On the two end centers choose orthogonal unit vectors $y_1,y_2$ with projections $z_1,z_2$ onto the middle center $H$ of norm at least $\sqrt p$. Put
$$
 t=1-(r-1)q=p-(r-2)q>0.
$$
The middle center's $r-2$ private leaves must capture at least $(r-2)p$ in total squared projection. Their contribution is bounded by the sum of the $r-2$ largest eigenvalues of $I_H-\sum z_jz_j^*$. Indeed the sum of their projected outer products has rank at most $r-2$ and is dominated by this residual. Hence the smaller eigenvalue of the two-column Gram of $z_1,z_2$ is at most $(r-2)q$. Both diagonal entries are at least $p$, so $|\langle z_1,z_2\rangle|\ge t$.

Now $w_j=y_j-z_j$ have squared norms at most $q$ and mutual inner product of absolute value at least $t$. Each end's $h$ private leaves span a subspace $L_j$ orthogonal to $H$ and to the other leaf subspace. They must capture at least $hp$ from the end center in total. At most $h-1$ comes from directions orthogonal to $y_j$ within that center. Hence $\|P_{L_j}w_j\|^2\ge hp-(h-1)=t$. Adjoin disjoint orthogonal coordinates to the two residual vectors to equalize their squared norms at $q$ if necessary. For projections onto disjoint subspaces the sum captured is at most
$$
 q+\sqrt{q^2-|\langle w_1,w_2\rangle|^2}.
$$
Indeed allow the second projection to be the complement of the first and maximize the trace against $w_1w_1^*-w_2w_2^*$. The positive eigenvalue is the square root displayed, by the two-dimensional characteristic equation. Consequently $2t\le q+\sqrt{q^2-t^2}$, equivalent on $0\le t\le q$ to $t\le4q/5$, or $q\ge q_3$.

**Attainment.** Use as $Y$ the middle-to-ends block with just the two distinguished nonzero columns having Gram
$$
 \begin{pmatrix}p&t\\t&p\end{pmatrix}.
$$
It is a contraction since $t\le q$. For the middle's own leaf block take the $r-2$ largest singular directions of $(I-YY^*)^{1/2}$, then equalize the column squared norms to $p$ by a Fourier change. The squared singular values used are $r-3$ ones and $1-p+t$. For the private rows of the two ends use $(I-Y^*Y)^{1/2}$, grouping rows by their own end. On the distinguished pair its diagonal entries have square $(q+\sqrt{q^2-t^2})/2\ge t$. On all other end coordinates it is the identity. Within each end rotate the $h$ rows to equalize their squared projections on that end to at least $(h-1+t)/h=p$. The free corner completion above now gives a single contraction. At equality $q=q_3$ the distinguished residual square root is $\sqrt{q/5}\left(\begin{smallmatrix}2&-1\\-1&2\end{smallmatrix}\right)$.

This proves the third rule, since a pair and a singleton cost $3r-1$. Groups of three, then a pair or single as needed, give the stated floor by the same integer calculation. In particular the first genuinely joint failure of the upper counting formula occurs at $n=7$: for $9/14<p\le2/3$ the answer is 12, even though every local row count allows 11.

## The saturation theorem at every reciprocal loss

Here $q=1/r,\ p=1-q$. We prove the sharper converse $2n\ge(2r-1)k$. Use the same Gram subspaces. On each edge choose a top singular pair of unit vectors, so their projections onto one another's vertex spaces are scalar multiples with the same nonnegative coefficient $\ge\sqrt p$. All the following projections use these fixed choices.

Root the tree of internal vertices arbitrarily. A vertex of total degree $d$, dimension $h$ and saving $s=d-h\ge1$ has integer slack $a=d-rs\ge0$. Let the weight of a rooted subtree of internal vertices be
$$
 W=\sum_{\text{in subtree}}(s+2a-2).
$$
We prove that $W\ge-2$ and propagate two extra conclusions towards the parent when the weight is negative. For an edge up from $v$ to its parent $u$ denote the chosen vectors by $x\in H_v,y\in H_u$.

* At weight $-1$, $x$ lies in the sum of all neighbor spaces of $v$, and its projection onto $H_u$ is $\sqrt p\,y$.
* At weight $-2$, $y$ is orthogonal to **all** the other neighbor spaces of $u$. More precisely $y$ lies in $H_v$ plus spaces strictly below $v$ of $v$'s color.

Only the weight bound is needed at a root. We give the induction including the case of multiple savings at a single vertex.

**Delete the forced single directions.** Suppose $f$ children have weight $-2$. Their directions at $v$ are mutually orthogonal since each is a normalized projection from its child and orthogonal to the other child spaces. They are also orthogonal to all projections from remaining neighbors. Remove those $f$ edges and those $f$ dimensions at $v$ for this local argument. The remaining edge tests still hold. Write $d',h',a'=a-f$ for the reduced parameters, with $s$ unchanged. The trace bound $h'\ge pd'$ implies $a'\ge0$. Any parent edge at $v$ keeps exactly its chosen projection. If $c$ children have weight $-1$, induction gives
$$
 W\ \ge\ s+2a'-2-c .
$$

**Exploit the common readout.** The $c$ incoming unit vectors from weight $-1$ children have projections of length $\sqrt p$ in $c$ orthogonal directions of the reduced $H_v$. Indeed their supports among their neighbor spaces intersect only at $v$ because this is a tree. Let $P$ project onto these directions. The remaining $m=d'-c$ chosen neighbor vectors are mutually orthogonal, and their projected outer products sum to an operator $T$ of rank at most $m$ satisfying
$$
 \operatorname{tr}T\ge mp,\qquad T\le I-pP .
$$
If $c\ge s$, then $m\le h'$ and $m-(h'-c)=d'-h'=s$. Thus the largest $m$ eigenvalues of $I-pP$ sum to $m-ps$. We get $mq\ge ps$ or $c\le s+a'$. The same bound holds trivially if $c<s$. Consequently $W\ge a'-2\ge-2$.

**Verify the signals.** For $W<0$ only $a'=0$ or $1$ is possible. If $a'=0$, all remaining $d'$ projections have squared length $p$ and their outer products sum to the identity by trace equality. In particular the reduced vertex space lies in the span of the chosen neighbor vectors. This gives the weight $-1$ conclusion whenever needed. If $a'=1$ and $W=-1$, necessarily $c=s+1$. Equality holds throughout the bound for $T$. On its range, $T$ agrees in quadratic form with $I-pP$ because the trace bound is tight and the difference is positive. Each remaining edge projection has squared length $p$. The sum of all projected outer products is the identity on that range. A unit vector there therefore lies in the span of the chosen neighbor vectors by equality in Bessel's inequality. The upward vector belongs to that range since its projection is one of the terms in $T$. This proves the weight $-1$ implication also in this case.

If $W=-2$ then $a'=0,c=s$. Write $E$ for the span of the $d'$ orthonormal chosen neighbor vectors. It contains the reduced vertex space of dimension $h'$. The $c=s$ weight $-1$ child vectors are independent modulo this space since their Gram after orthogonal projection off it is $qI$. Together these spaces thus span $E$ by $d'=h'+s$. In particular the parent's vector belongs to that sum. By induction each of these $s$ child vectors lies in $H_v$ plus its own lower neighbor spaces. These spaces are orthogonal to all other neighbors of the parent by the tree property and common color. This proves the stronger weight $-2$ conclusion. The same proof starts at a vertex with no internal children.

Finally an internal tree of total saving $S$ uses $j=1+\sum(d_v-1)$ edges. Hence
$$
 2j-(2r-1)S=2+\sum(s_v+2a_v-2)=2+W\ge0.
$$
A perfect one-edge component also satisfies the bound. Sum and apply the paired construction. This proof allows arbitrary block multiplicities, mixtures, complex vectors and all unspecified blocks of the terminal read.
