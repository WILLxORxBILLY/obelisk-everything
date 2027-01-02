# Recover the directed response from an undirected question

## The experiment

Take the original J8 F8 comparison $B$ and the actual positive production panel $S$. As [VIII](../residue/GATES.md) and the native replay here verify, in suitable binary coordinates $V=\mathbb F_2^4\oplus\mathbb F_2^4$,

$$Q(a,b)=a^t b,\qquad S=\{Q=1\},\qquad B(x,y)=Q(x+y)+Q(x)+Q(y).$$

There are 120 such operands. The definition of $S$ is production closure of the original eight bank ports, excluding the failure value. Neither sign nor a product order is an input.

**Only one answer is owed, the original F8 comparison.** Use one reusable binary table $H$ in the two argument orders. The decoder gets $H(x,y),H(y,x)$ and nothing else. Require F15 recovery of $B(x,y)$, initially just on $S^2$. No decoder rule is prescribed. Price a grade independently in the two argument positions by the number of distinct rows $R$ and columns $C$ of $H$ on this panel. These are the least sufficient alphabets for those partial evaluations. The interface and separate accounting are added F12 choices. Any exact size price strictly increasing in both counts has the same optimum. Rounded bit width can have more ties.

**Theorem.** Always $R,C\ge15$. Equality together is possible. At joint equality the decoder is XOR. Up to complementing the table there is a unique bilinear extension of the normalized table of the form

$$D(x,y)=B(Px,y),\qquad V=U\oplus W,\qquad P(u+w)=w,$$

where $U,W$ are complementary four-dimensional subspaces silent under $B$. After one canonically determined F18 turn of the inputs the diagonal is $Q$. Already before that turn, $D(x,y)+D(y,x)=B(x,y)$ on **all** grades. Every such ordered pair works. No gate bound, linearity of $H$, decoder symmetry, square test, signed input, preselected split, or assignment of a phase enters this optimization.

### Facts about the panel

A subspace silent under $B$ has dimension at most four by nondegeneracy. If four-dimensional it is its own orthogonal complement. Call it a Lagrangian. On each of its 16 cosets the charge is affine. Exactly one coset is constant because the linear part is $Q|_U+B(x,-)|_U$, and $V/U$ maps bijectively to the dual of $U$. The other 15 contribute eight points apiece to $S$. Hence the constant coset is entirely uncharged. The panel spans $V$ since it contains the positive frame. For every nonzero $v$, $S$ meets both comparison halves $B(v,x)=0,1$, and some $x,x+v$ both belong to $S$. Indeed

$$\sum_x(-1)^{Q(x)+B(v,x)}=(-1)^{Q(v)}16$$

by shifting $x$ by $v$ and using $256-240=16$. The 128 grades with $B(v,x)=1$ thus contain 56 charged points for $Q(v)=1$ and 64 for $Q(v)=0$. To keep $x+v$ charged choose $B(v,x)=Q(v)$. In particular $S$ has no translation period.

### Proof against arbitrary decoders

If the table is symmetric, one bit alone determines the nonconstant $B$ and hence the table is $B$ or its complement on the panel. It has 120 rows and columns by separation. Otherwise both mixed pairs of output bits occur, with the same decoded value by symmetry of $B$. The diagonal inputs to the experiment always require output zero. If both diagonal bit patterns occur there, the decoder must be XOR. If just one occurs, normalize it to 00 by complementing $H$. Apart from XOR the only possibilities allowing both answers are OR and AND.

For XOR, let $U$ be the span of all within-row differences $x+x'$ of operands with equal rows. Then $B(x+x',y)=H(y,x)+H(y,x')$ depends only on the row of $y$. Thus $U$ is silent. Every row class lies in an affine coset of $U$, with at most eight panel members (dimension up to three is immediate, dimension four uses the panel fact). Likewise for the column span $W$. This gives both lower bounds.

For OR or AND each row class is pairwise silent, since two members give 00 in either order by the common diagonal. Its span is silent, so again at most eight members are possible. The column argument is identical. At joint equality each class has eight members and spans a Lagrangian. Indeed on a silent subspace the charged set, if nonempty, has exactly half its size.

* OR cannot attain equality. A one entry would give a rectangle of positive comparisons between its entire row class and column class. The row class comprises the eight charged members of its span $U$. Any grade comparing positively with all eight satisfies $B(y,-)|_U=Q|_U$ by linearity. It belongs to the unique constant coset, containing no charged grade.
* AND cannot attain equality. A fixed row vanishes on the eight column classes occupied by members of that row, all distinct by joint separation. Joint separation follows since equality of row and column would make the two grades compare identically against $S$. At most seven classes of eight remain. Every charged grade has exactly 56 positive neighbors, so the support of the row must equal its positive neighborhood. Two distinct members of the same row would have identical neighborhoods, impossible.

### The geometry of equality

For XOR at equality $U$ must have dimension four. In dimension three every row class would be an entire coset, giving nonzero translation periods of $S$. Thus the 15 nonempty intersections of $S$ with $U$-cosets are exactly the rows. Similarly $W$ gives the columns. Their intersection is zero, since each nonzero $v$ occurs as a difference in $S$ and would identify a pair in both positions. Write $x=u+w$. On the full rectangle, including the row and column absent from the panel, set $D(x,y)=B(w,u_y)$. Its sum with the transpose is $B$. The difference between $H$ and $D$ on the panel is symmetric and constant on rows in its first variable and columns in its second. Symmetry gives both constancies in both variables. The incidence graph of the 15 rows and 15 columns has degree eight on both sides. Any two rows share a column, hence the graph is connected. The difference is a global constant.

Conversely any ordered complementary Lagrangians give such a table, since each has exactly 15 nonempty cosets on the panel and the two slots separate complementary coordinates. A bilinear difference vanishing on $S^2$ vanishes everywhere since $S$ spans. A nonzero constant difference there cannot be bilinear since $S$ has no constant-one linear functional. Thus there is exactly one normalized bilinear extension among the two output namings.

## The two missing classes prescribe a single correcting turn

The minimum does not fix the raw diagonal. Write $q_D(x)=D(x,x)$. It has polar form $B$ and 120 ones (in dual bases it is the four-pair dot product). Hence $q_D=Q+B(v,-)$ for one $v$, and $Q(v)=0$ by the shifted sum above. The two missing cosets actually give $v$ without knowing the diagonal. The empty row coset is $v+U$, because $Q(u)=B(v,u)$ on $U$, so $Q(v+u)=0$. Likewise the empty column coset is $v+W$. Their intersection is the single point $v$. For instance take one member of each occupied row, XOR the fifteen, and take its coset in $V/U$. The XOR of all 16 cosets is zero, so this gives the missing row. Do the same for columns and intersect.

Now use F18 at this inferred grade, $T_v x=x+B(v,x)v$. The identity

$$q_D(T_v x)=q_D(x)+B(v,x)(q_D(v)+1)=Q(x)$$

is exact. Thus $D_0(x,y)=D(T_v x,T_v y)$ has exchange $B$ and diagonal $Q$. This is the unique single F18 turn that does so if the error is nonzero, since any actor $t$ changes $q_D$ by either zero or $B(t,-)$. At zero error take the identity. For $v\ne0$ the needed actor is a fused **uncharged** grade. The construction re-expresses inputs to the extended mathematical table, not a claim that a panel-only device accepts that operand or an interaction must fire.

### When is no correction needed?

Exactly when any of the following holds at the minimum.

* The missing classes intersect at the neutral grade.
* The common-role bit $H(x,x)$ is constant as $x$ ranges over the produced panel. Observe that this does not name its value.
* The normalized directional comparison has no zero row and no zero column on the panel.

For the second test use $q_D(x)=1+B(v,x)$ on the panel and the nonconstancy fact. For the third, a zero row is precisely a charged element of $U$, and likewise for $W$. Thus the original **raw** diagonal can also be forced by minimizing the number of distinct self-readings as an additional F15 price. A zero correction is attainable. This is a different price from minimizing the two alphabets alone.

## Enumeration and an exact gap

There are $\prod_{i=1}^4(2^i+1)=2295$ Lagrangians. Count choices of a nonzero pointed vector two ways and pass to its orthogonal quotient, reducing the symplectic dimension by two. For a fixed Lagrangian a complementary one exists by symplectic basis extension. All complements are graphs of symmetric four-by-four matrices in such coordinates, giving $2^{10}$ choices. There are **2,350,080** normalized minima. Each of the 136 possible errors $v$ occurs 17,280 times, since the correcting turn bijects the class with error $v$ and the class with error zero. For nonzero $v$, precisely 64 of the 120 normalized diagonal readings are wrong. Thus all minima agree on the exchange, and only one error class has the intended raw square.

In coordinates $Q(a,b)=a^t b$, $D(x,y)=b_x^t a_y$ works. Replacing $b_1$ by $b_1+a_1$ in the left slot gives an equally cheap comparison with square $Q+a_1$. The two orders together still give the same $B$. This witnesses failure of unqualified selection.

## From a panel table to an actual minimum program

If the device need only answer panel pairs, its values on other operands are unspecified. Even changing just one entry off the panel can spoil bilinearity. For the following **global extension theorem**, require F8 recovery on all fused grades by the same decoder. Keep the two panel prices minimal and minimize F9 products per evaluation of $H$ with free XOR and zero, without a supplied one. Then the program computes exactly the normalized $D$ above on every grade.

Indeed the decoder must be XOR from its panel behavior. Two evaluations on swapped inputs give the quadratic $B(x,y)$ on 16 independent bits with full polar rank 16. The [circuit lemma](../residue/GATES.md) therefore requires eight products in all, hence at least four per table call. Four suffice by the projected four-pair dot product. At equality the two copies together are an optimal circuit. By the same lemma their product inputs are linear after redundant XOR cancellation, so $H$ has degree at most two. Its polar rank is at most eight.

The difference $H+D$ is symmetric and constant on $S^2$. Its bilinear mixed part vanishes by taking one difference in each argument, since differences of panel members cover $V$. Therefore $H+D=f(x)+f(y)$ with $f$ quadratic or lower, $f(0)=0$ and $f$ constant on $S$. To see that $f$ is zero or $Q$, fix nonzero $t$. The affine derivative $f(x+t)+f(x)$ vanishes on $S\cap(S+t)$. These points span affinely the hyperplane $B(t,x)=Q(t)$. For a direct verification see [audit](audit.py). Alternatively, on this hyperplane the charged points are unions of $t$-pairs. Modulo $t$ they form a level set of a nonsingular quadratic on six variables. Each of its two levels meets both halves of every nonconstant affine test, by the shifted-sum bound $8$ in dimension six (each half has at least $16-4$ points of either level). The polar row of $f$ at $t$ is thus zero or $B(t,-)$. Linearity in $t$ forces the same multiplier on every nonzero row by adding independent vectors. Removing this multiple of $Q$ leaves a linear form constant on $S$, hence zero.

The alternative $D+Q(x)+Q(y)$ has polar rank 16. Indeed replace $Q$ by $q_D$ for rank purposes, and in coordinates $x=(a,b), y=(c,d)$ this gives $b^tc+a^tb+c^td$. The derivatives along $a,d$ first force $b,c$ zero in the radical, then the other derivatives force $a,d$ zero. This contradicts rank at most eight. Hence $H=D$ globally.

The result concerns the function. A compiler may still implement the same function with redundant direct linear terms whose effect is cancelled by its products. [Delay](DELAY.md) gives an exact test of that separate freedom.

## Why there can be no canonical first side

A complementation of the transmitted bit is unobservable on the panel. Even after fixing the bit name and zero error, reversing the two ports transposes $D$ and leaves the decoded answer unchanged. More strongly, no such directed table can be invariant under every panel and comparison symmetry. For two distinct mutually positive frame letters $i,j$, the turn about $e_i+e_j$ exchanges them and preserves $Q$. Invariance would identify the two ordered readings whose XOR must be one. Thus the original symmetric comparison cannot prefer either orientation. The factorization selects a directed *ability*. Exposing either directional answer is a separate observation decision.

Once $D_0$ is constructed, the same response measured by the first-pin parity of VIII is computable by an ordinary call $D_0(x,h)$ on prefix and increment. Accumulating these calls by F7 gives the signed product, square and frame-substitution law of VIII. It never needs to inspect a transient gate value. An opaque unit returning only the XOR and a unit exposing both internal bits give identical ordinary comparisons. Neither F12 nor F21 compels that port to be exposed.
