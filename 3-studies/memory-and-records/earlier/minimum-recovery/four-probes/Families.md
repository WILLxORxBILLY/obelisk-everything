# What survives a change of table?

[Return to the identical distinction](README.md)

## The Sharp Width Theorem

Take any nonempty list of $m$ sign rows used with nonzero real coefficients to give a sign-valued target $f$. Absorb each coefficient's sign into the corresponding row $g_i$, leaving positive weights $w_i$. Write $L=\sum_i w_i$. Suppose each $g_i$ differs from $f$ somewhere. This is automatic if no available signed row realizes $f$.

**Without balance, symmetry or a silent row,**

$$
(m-2)L\ \ge\ m,\qquad mL\ \ge\ 8.
$$

Equality in the second bound is possible only at $m=4,\ L=2$. These numbers are conclusions of an inequality. Taking the product $mL$ as a cost to minimize would be a separate decision. Otherness alone supplies no such objective.

**Proof.** At each probe $t$, multiply $f=\sum_i w_i g_i$ by $f$. Agreement has sign $+1$ and dissent has sign $-1$. Subtracting the resulting equality from $L$ gives

$$\sum_{i:g_i(t)\ne f(t)}w_i=(L-1)/2.$$

Each participating row dissents somewhere, so every $w_i\le (L-1)/2$. Summing yields the first inequality and forces $m>2$. It follows that

$$mL\ \ge\ \frac{m^2}{m-2}=8+\frac{(m-4)^2}{m-2}.$$

Equality forces $m=4$, $L=2$, all four weights equal to $1/2$ and one dissenter per probe. [Lean proof of the inequalities and product equality case](Width.lean)

**Sharpness at every width.** For each $k\ge2$ take a silent point $o$, a set $U$ split into $k$ classes $P_0=\{a,b\}$ and $P_i=\{x_i\}$ for $1\le i<k$, and $k$ more points $r_0,\ldots,r_{k-1}$. Inside $U$ join $a$ to every other point and add no other edge. Each $r_j$ is joined precisely to $U\setminus P_j$. All edges are undirected, with no loops.

The two endpoints $a,b$ disagree exactly on $U$. Each point in $U$ sees $k-1$ of the $r_j$. Everything outside sees none. Converting those counts to signs gives

$$h_a h_b=\frac{\sum_j h_{r_j}-h_o}{k-1}.$$

The signed rows are independent. To see this, subtract the silent row from each active sign row and remove the silent coordinate. It suffices to show the active adjacency matrix is invertible. Write it in blocks as
$\left(\begin{smallmatrix}A&H\\H^\top&0\end{smallmatrix}\right)$.
Here $H$ is the $k$-square all-ones matrix minus identity with its first row duplicated. Its columns are independent, since the original square matrix has eigenvalues $k-1$ and $-1$. The kernel of $H^\top$ is spanned by $d=e_a-e_b$. In any kernel vector $(u,v)$ we thus have $u=td$. Multiplying $Au+Hv=0$ by $d^\top$ gives $-2t=0$ from the single edge $ab$. Hence $u=v=0$.

The expansion is unique, so the actual width is $m=k+1$ and $L=m/(m-2)$. Widths three, four and five are all possible, and the last has $L=5/3$. This is why the older balanced-table gap cannot be applied to bare comparisons. [Finite determinants and sign checks](widths.py) · [Results for widths 3 through 16](widths.log)

## The Unbounded Refutation Theorem

Even with **four compulsory real terms**, a silent row and exact pair balance, the least number of probes needed to disprove every single-row explanation can be any integer from four upward. The construction has a positive pair, and all probes of the shortest refutation can be external witnesses.

**Construction.** Fix $d\ge3$ and let $V=\mathbb F_2^d$. Use addition and dot products modulo two. Write $s=e_1+e_2$, $q(v)=v_1 v_3$ and $[P]$ for a truth bit. Compare objects of $V^2$ by

$$D((u,v),(a,b))=u\cdot b+a\cdot v+[v=s]q(b)+q(v)[b=s].$$

Symmetry and zero diagonal follow by exchanging the arguments. The origin is silent. For distinct rows with different $v$, varying $a$ balances their difference at every fixed $b$. For equal $v$ the difference is a nonzero linear form of $b$. Hence every two distinct rows disagree on half the table.

Choose $x=(e_2,e_1)$ and $y=(0,e_2)$. Then $D(x,y)=1$, and the target is

$$F(a,b)=e_2\cdot b+a\cdot s.$$

For $v=s$ the extra term is $q(b)$. The identity
$2(-1)^{b_1 b_3}=1+(-1)^{b_1}+(-1)^{b_3}-(-1)^{b_1+b_3}$
therefore gives

$$2(-1)^F=h_{(e_2,s)}+h_{(e_2+e_1,s)}+h_{(e_2+e_3,s)}-h_{(e_2+e_1+e_3,s)}.$$

Pair balance makes the sign rows orthogonal. These are exactly the four required terms.

**Why $d$ tests always leave a candidate.** Choose $k\le d$ arbitrary tests $(a_i,b_i)$. Let $A,B$ have rows $a_i,b_i$ respectively. If $\operatorname{rank}B\le1$, all sampled $b_i$ are zero or one common nonzero vector. On these values $q$ agrees with some linear form $w\cdot b$. The row $(e_2+w,s)$ matches every test.

Otherwise consider $t\mapsto At\bmod\operatorname{im} B$. Its kernel has dimension at least $d-k+\operatorname{rank} B\ge2$. Choose a nonzero $t$ in that kernel with $t_3=0$. Put $v=s+t$. Then $v\ne s$ and $q(v)=0$, so both extra terms vanish. Solve $B(u+e_2)=At$. By construction the row $(u,v)$ passes all tests. This accounts for arbitrary probes, including those requiring a zero.

**Why $d+1$ tests suffice.** Use

$$
(0,s),\quad(e_1,e_3),\quad(0,s+e_3),\quad(e_2,0),\quad
(e_1+e_i,0)\quad(4\le i\le d).
$$

Each is outside the pair and has target one. Suppose a row $(u,v)$ passes and put $t=v+s$. The tests with second coordinate zero force $t_2=0$ and $t_i=t_1$ for all $i\ge4$. Adding the first three test equations cancels $u$ and gives

$$t_1=[v=s]+q(v).$$

If $t_1=0$, then $v=s$ or $v=s+e_3$, so the right side is one in both cases. If $t_1=1$, then $v_1=0$ and the right side is zero. Both cases contradict the equation. This proves exact minimality.

[Independent computation](verify.py) tests all shorter restrictions at $d=3,4$ by intersections of candidate masks. For $d=4$ every quartet splits into two pairs, so intersecting every pair of pair masks covers every quartet. Through $d=8$ it verifies the formula on every probe and rejects every candidate with the displayed tests. The parameterized proof is written mathematics. [Run log](verify.log)
