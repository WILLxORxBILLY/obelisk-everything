# 05 · The limiting geometry of every fixed saving

At high precision, the two singular vectors of each internal edge almost coincide. The **differences** between them, on the scale $\sqrt q$, decide how much of the private demand each vertex can still serve. A naive replacement by exactly coincident directions loses this information.

## Theorem 5 · A finite Gram law and a strict obstruction

Fix $k,j$ in [Chapter 04](04-bands.md) and let $r\to\infty$ through integers. Take its finite template list, now ignoring $a_i<0$ since eventually $a_i\ge s_i$ for all of them. For a template use the following Gram data.

* Each vertex $i$ has an $s_i$-dimensional subspace $B_i$ for its bank. Banks of the same color are mutually orthogonal. The bank has the color opposite to its hub.
* Each internal edge $e$ has one vector $z_e$ of norm at most one. No mutual orthogonality of these vectors is required.

All vectors and bank bases together fit in dimension $k+h-c\le2k-1$. For $0\le v\le1$ the entire test is
$$
 \boxed{\displaystyle
 \sum_{e\ni i}\|P_{B_i} z_e\|^2\ \ge\ s_i v+l_i-1-\lambda_i\quad (\text{every }i).}
 \tag{6}
$$
Write $V$ for the largest $v$ passing in at least one template, when the list of templates is nonempty. This is an attained real algebraic number by compactness of the finite Gram tests and real quantifier elimination over rational coefficients. The single hub with $\lambda=j-1$ gives $V\ge j/k$.

Then $V_{k,j}(r)\to V$. More precisely, for all sufficiently large $r$,
$$
 V-\frac{k(1+9k^2)}{\sqrt{r-1}}
 \ \le\ V_{k,j}(r)\ \le\
 V+\frac{k^2}{r-1}.
 \tag{7}
$$
Moreover $V=1$ **if and only if** $2j\ge k$. Thus every nonsaturated residue remains strictly nonsaturated in this scaling. The critical squared loss satisfies
$$
 1-p_k(n)=\frac{k}{n}-\frac{k(kV-j)}{n^2}+O_k(n^{-5/2}).
$$
The exact laws above give $V_{3,1}=4/5$ and $V_{4,1}$ equal to the cubic root in [Chapter 03](03-use.md) where here the subscripts denote the limiting constants. Even the limiting offset depends on the interactions of different hubs.

### From a device to (6)

For large $r$, every hub and its bank compress to dimensions $l_i,s_i$. The exact bank demand becomes
$$
 a_i p-b_i=s_i-a_iq=q(s_i v+l_i-1-\lambda_i).
$$
Represent the contraction as cross inner products of two families of subspaces orthogonal within each color, by the Gram dilation of [10 §03](../report-10/03-breaks.md). For each internal edge choose a top singular pair $x_e,y_e$ in colors A and B. Their inner product is real $\rho_e\ge\sqrt p$, and each projects onto the other hub as $\rho_e$ times the other vector. Set
$$
 z_e=(x_e-y_e)/\sqrt{2(1-\sqrt p)}.
$$
Its norm is at most one. At hub $i$ write $u_e$ for the endpoint vector on its own side. The opposite endpoints for $e\ni i$ form an orthonormal system. Their projections onto the hub are $\rho_e u_e$ with Gram dominated by identity. Cauchy–Schwarz on the complementary Gram gives
$|\langle u_e,u_f\rangle|\le q/p$ for distinct incident edges. The frame operator of the $l_i$ unit vectors on this $l_i$-dimensional hub is therefore at least $(1-(l_i-1)q/p)I$, by row sums on the Gram and equality of the two square spectra.

The opposite endpoints are orthogonal to $B_i$ by color. Summing squared projections gives at least
$$
 \frac{1+\sqrt p}{2}\left(1-(l_i-1)q/p\right)
     (s_i v+l_i-1-\lambda_i)
$$
in (6) whenever the demand is positive and $r$ large. For $l_i=0$ any positive demand is already impossible. The positive factor in parentheses and the prefactor together are at least $1-2kq$ for $p>1/2$ and $l_i\le k-1$. More precisely the loss is at most $q/2+2(l_i-1)q$. Also the exact positive demand divided by $q$ cannot exceed $l_i$. To see this, the incident top singular tests already consume at least $l_i p$ of the hub trace budget $l_i$. The resulting additive deficit is at most $2k(k-1)q$.

For the sharper constant in (7), take $r$ large enough that $p\ge1-1/(2k)$. Then $q/2+(l_i-1)q/p\le kq$ for every $1\le l_i\le k-1$. Lowering $v$ by $k^2 q$ pays all deficits because every $s_i\ge1$. This proves the upper bound since $q\le1/(r-1)$. The ambient space can be restricted to the span of the bank bases and difference vectors.

### From (6) to an actual contraction

The two bank families in (6) can intersect. It need not be possible to decompose an arbitrary $z_e$ as a difference of vectors perpendicular to the respective families. The following construction resolves this issue without purchasing any flag.

Set $\tau=(r-1)^{-1/2}$ and $\gamma=9k^2\tau$. Work at large enough $r$ that $\gamma<1$, $4k\tau<1/2$ and $v=V-k(1+9k^2)\tau>0$. Use $q=1/(r-1+v)\le\tau^2$. In the **auxiliary Gram calculation** replace every bank basis vector $b$ by
$$
 b'=\sqrt{1-\tau}\,b+\sqrt{\tau}\,e_b
$$
using fresh orthonormal directions orthogonal to the entire old span. Denote the resulting banks by $B'_i$. Set $D_e=\sqrt{1-\gamma}\,z_e$. Choose $U_e$ supported on the new directions $e_b$ belonging to banks of color B, with the same projections as $D_e$ onto every B bank. Specifically take coefficients $\langle b',D_e\rangle/\sqrt\tau$ in the convention linear in the second argument. Put $W_e=U_e-D_e$. Thus $U_e$ is orthogonal to all A banks and $W_e$ to all B banks. The matrices with columns $U_e,W_e,D_e$ have Frobenius norms at most $\sqrt{k/\tau},2\sqrt{k/\tau},\sqrt k$ respectively by Bessel's inequality.

Adjoin one common orthonormal coordinate per internal edge for this Gram calculation. Use the following two orthonormal frames, taking the incident columns as the basis of each hub in its own color.
$$
 X=\begin{pmatrix}(I-qU^*U)^{1/2}\\ \sqrt q\,U\end{pmatrix},
 \qquad
 Y=\begin{pmatrix}(I-qW^*W)^{1/2}\\ \sqrt q\,W\end{pmatrix}.
$$
The two top blocks $A,C$ have eigenvalues at least $1/\sqrt2$. From
$A(A-C)+(A-C)C=q(W^*W-U^*U)$, diagonalize on the left and right to obtain
$$
 \|A-C\|_F\le q(\|W\|_F+\|U\|_F)\|D\|_F\le3kq/\sqrt\tau .
$$
Thus the squared distance between paired columns is at most
$q(1-\gamma)+9k^2q^2/\tau\le q$. Their real inner product is at least $1-q/2\ge\sqrt p$. This suffices for every internal link.

For an incident edge, only the column on the hub side can project onto its bank. Its squared projection there is exactly $q(1-\tau)(1-\gamma)\|P_{B_i}z_e\|^2$. The sum in (6) loses at most $k(\tau+\gamma)$ before multiplication by $q$. This is covered by the chosen decrease from $V$ to $v$. Hence every exact bank condition holds. Use only the cross inner product matrix between the frames and banks, restore matched directions, equalize and load as in Chapter 04. The auxiliary coordinates, including all the $e_b$, specify scalar matrix entries. None is a physical register. This proves the lower bound.

### Why the limit cannot approach saturation from a forbidden residue

If $2j\ge k$, finite saturation and (7) already give $V=1$. Conversely suppose (6) holds at $v=1$. Put $a'_i=1+\lambda_i-s_i$. Each $a'_i\ge0$ since the demand is $l_i-a'_i$. Root each internal tree. Give each rooted subtree weight
$$
 W=\sum_i (s_i+2a'_i-2)
$$
over its vertices. We prove $W\ge-2$. For a nonroot subtree of weight $-1$ its upward vector is a unit vector in its root's bank. At weight $-2$ its upward vector is orthogonal to the parent's bank.

Indeed let $f$ children have weight $-2$, and $m$ have weight $-1$. The first group contributes nothing at this bank. The second supplies $m$ mutually orthogonal unit vectors since their banks have the same color. By Bessel, their total contribution is at most $\min(m,s_i)$. All remaining incident edges together contribute at most $l_i-f-m$. Thus $b=a'_i-f\ge0$ and $m\le s_i+b$. It follows that
$$
 W\ge s_i+2b-2-m\ge b-2.
$$
If $W=-1$ then either $b=0$ so every nonexcluded edge has projection one, or $b=1$ and $m=s_i+1$, forcing all edges outside the two groups to have projection one. This includes the upward edge if present. If $W=-2$ then $b=0$ and $m=s_i$. The bank is spanned by these children's upward vectors, all orthogonal to the parent's bank by color. The upward edge has projection one here, proving the stronger assertion. This starts at the leaves and gives the claimed weight bound also at the roots.

Summing gives $2j-k\ge 2c+2\sum\lambda_i-k=2c+\sum W_{\rm root}\ge0$. Compactness rules out even a limiting sequence reaching one for $2j<k$. Finally expand the exact formula of Chapter 04 using (7) to get the displayed second-order law.

### An exact intersecting example

For a three-hub path with one saving at each and $j=1$, take orthogonal end banks on the two coordinate axes and the middle bank on their constant line. Use the two columns of
$$
 Z=\frac1{\sqrt5}\begin{pmatrix}2&1\\1&2\end{pmatrix}
$$
as the difference vectors. The ends receive $4/5$ each and the middle receives $9/5$. This attains (6) at $v=4/5$. The A bank lies entirely in the B bank sum. Splitting the old vectors as differences of vectors perpendicular to the two bank sums is impossible because their constant components are nonzero.

[Exact replay](bandcheck.py) uses $\tau=10^{-4},\gamma=81\tau$, degree $100000001$ and $v=3/4$. The bank contributions divided by $q$ are $0.793440648,1.785241458,0.793440648$, strictly above the respective demands $3/4,7/4,3/4$. Both top square roots diagonalize on the constant and alternating lines. Rational square-root lower bounds certify the actual internal bias. The [receipt](certificates/bands.json) represents a device on $300000001$ cases in $599999999$ charged dimensions. This checks a factored construction without allocating a dense matrix of that order. The three-saving theorem and degree count independently give the same dimension.
