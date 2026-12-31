# 03 · The uniform law for every residue

## Theorem 2 · Two scales and a sharp limit

Let $r\ge3$, $1\le j\le k$, $A=2/\pi$, $V=V_{k,j}(r)$. Uniformly in all three integers,
$$
 \boxed{\displaystyle V=\frac{2}{\pi}+
 \Theta\!\left(\frac1r+\frac{j^2}{k^2}\right).}                       \tag{3}
$$
Here the correction is **positive**. Explicit bounds are
$$
 \max\left\{\frac{1}{4000r},\frac{j^2}{20k^2}-\frac8{r-1}\right\}
 \le V-A\le \min\left\{1-A,\frac{24}{r}+\frac{500\pi^2 j^2}{k^2}\right\}.
$$
The constants are conservative. For the lower order claim, if $(j/k)^2\ge480/r$ the second term gives at least $(j/k)^2/40$. Otherwise the first term suffices. In particular $V\to2/\pi$ **if and only if** $r\to\infty$ and $j/k\to0$. No sequential order of limits is required. The crossover in the offset correction is $k/j$ of order $\sqrt r$.

In squared bias the exact step is $1-1/(r-1+V)$. Its excess above $1-1/(r-1+A)$ is of order $r^{-3}+(j/k)^2r^{-2}$. These are thresholds. The price at a threshold still counts integral dimensions.

### A weighted converse on one ordinary path

Let $P_L(r)=V_{L,1}(r)$ and first suppose $r\ge65$. We show
$$
 P_L(r)\le A+\frac5{r-1}+\frac{5\pi^2}{(L+1)^2}.                   \tag{4}
$$
For $L=1$ this is automatic. Use [12 §03](../report-12/03-path.md) at the maximum. Compress each degree-$r$ hub of internal degree $l_i\in\{1,2\}$ to dimension $l_i$ and its private leaves to one bank line $b_i$. The squared projection of $b_i$ onto its hub is at least $q(l_i-1+v)$, and the banks of each parity are orthonormal. At each link use unit top singular directions $x_e,y_e$ of real overlap $\rho_e\ge\sqrt p$, and put $z_e=(x_e-y_e)/\sqrt{2(1-\sqrt p)}$. These difference vectors have norm at most one.

For each hub,
$$
 \sum_{e\ni i}|\langle b_i,z_e\rangle|^2
 \ \ge\ \frac{1+\sqrt p}{2}\left(1-(l_i-1)q/p\right)(l_i-1+v)
 \ \ge\ l_i-1+v-5q .
$$
Indeed the opposite directions are orthogonal to the bank and to one another. Their projections onto the hub are the near directions times $\rho_e$, so the near directions have mutual overlaps at most $q/p$ by the complementary Gram. They span the compressed hub with the displayed lower frame bound. The final loss follows from $l_i\le2$ and $q/p\le2q$. Each individual squared overlap is at least $v-5q$ since all the others are at most one. Hence $c_{ij}=|\langle b_i,b_j\rangle|\ge 2v-10q-1>1/10$ on each link by the largest eigenvalue of the sum of two rank-one projections. We used $v>.636$ and $q\le1/64$.

Weight the hub inequalities by $w_i=d_i^2$, $d_i=\sin(\pi i/(L+1))$ for $1\le i\le L$. For each edge the upper bound from the two weighted rank-one projections is
$$
 \frac{w_i+w_j}{2}+
 \sqrt{w_i w_j c_{ij}^2+(w_i-w_j)^2/4}
 \ \le\ \frac{w_i+w_j}{2}+d_i d_j c_{ij}+5(d_i-d_j)^2 .
$$
For the last inequality subtract $d_i d_j c_{ij}$ from the radical and rationalize. The denominator is at least $c_{ij}(d_i+d_j)^2/2$.

Here is the global constraint on the middle terms. Phase the bank lines successively so each adjacent inner product is nonnegative. The cross Gram of the parities is a contraction. Consequently $\sum d_i d_j c_{ij}$ over edges is at most the nuclear norm of the weighted bipartite adjacency. Twice that norm is $\|D T D\|_1$ where $T$ is the bilateral line adjacency, $D=\operatorname{diag}(d_i)$ extended by zeros. Using the positive and negative parts of $T$,
$$
 \|D T D\|_1\le\operatorname{tr}D|T|D=\frac4\pi\sum_i d_i^2 .
$$
The diagonal of $|T|$ is the mean of $|2\cos\theta|$. This is where a single common readout enters the bound. Optimizing each pair in isolation would allow $c_{ij}=1$ everywhere.

Subtracting the weighted $l_i-1$ terms leaves half the endpoint weights in addition to the last two terms. These are absorbed by the two outside differences with $d_0=d_{L+1}=0$. Divide by $\sum d_i^2$ and use
$$
 \sum_{i=0}^L(d_i-d_{i+1})^2=4\sin^2\!\left(\frac{\pi}{2(L+1)}\right)\sum d_i^2 .
$$
This proves (4). Flat weights leave a first-order boundary loss. The sine weights make it quadratic.

### Passing from every forest to a path

At the optimum $v>.636$, [12 §05](../report-12/05-all.md) confines fewer than $4j$ savings to the exceptional hubs. Deleting them leaves at most $c+10(j-c)\le10j$ ordinary components. When $k>4j$ one has at least $L=\lceil(k-4j)/(10j)\rceil$ hubs. Restrict every cut link to its line. The ordinary component can be replaced by a path of the same length at no loss by [12 §03](../report-12/03-path.md), then shortened to $L$. The replacement is used only after cutting. There is no claim of a free reattachment. Thus
$$
 P_{\lceil k/j\rceil}(r)\le V_{k,j}(r)\le P_L(r)
$$
with the left inequality obtained by using $j$ balanced path components. For $j=2$ the count in Chapter 01 improves $L$ to $\max(1,\lceil(k-3)/6\rceil)$ when $k>3$. For $r\ge65$ use (4) and $L+1\ge k/(10j)$. Smaller $r$ or $k\le4j$ use $V\le1$. This proves the upper bound in (3). It also shows that for any fixed $r$ all residues $j=o(k)$ share the same limiting path price, since $P_L$ decreases and is bounded below. The difference from that degree-dependent limit tends to zero uniformly over $r$ by (4) and the lower bound below, treating any finite set of degrees separately.

### Constructing the quadratic improvement

Take $j$ balanced paths and let $M$ be the smallest even number at least $\max(4,\lceil k/j\rceil)$. Put $m=M/2$ and
$$
 B_M=\frac2M\csc(\pi/M).
$$
Use the two parity classes of a cycle of length $M$ to design bank bases in one $m$-space. Let $S$ be a cyclic shift with wrap sign $+1$ for odd $m$ and $-1$ for even $m$. Choose the cross Gram of the two orthonormal bases to be the unitary polar factor of $I+S$. The modulus at every adjacent pair is $B_M$. Indeed the eigenangles of $S$ in $(-\pi,\pi)$ are $(2a-m+1)\pi/m$, $0\le a<m$. The polar phases are the half angles. Their mean and the mean after multiplying by the inverse eigenvalues of $S$ are both $1/(m\sin(\pi/(2m)))$ by geometric summation. The diagonal and shift entries therefore have the stated magnitude, with the wrap sign respected.

Retain consecutive sites for the desired path. Choose the unit column $z_e$ proportional to the sum of the two rephased adjacent bank vectors. Each squared projection is $(1+B_M)/2$. Write $Z$ for their column matrix. Its norm is at most $2$ by adding the two parity synthesis maps, each of norm at most $\sqrt2$ before dividing by $\sqrt{2+2B_M}$. Put $a=q/(1+4q)$ and form the orthogonal or unitary block matrix
$$
 \begin{pmatrix}
 (I-aZ^*Z)^{1/2}&\sqrt a\,Z^*\\
 \sqrt a\, Z&-(I-aZZ^*)^{1/2}
 \end{pmatrix}.
$$
Every top diagonal entry is at least $1-a/(1+\sqrt{1-4a})\ge1-q/2\ge\sqrt p$ by spectral calculus and the unit column norms. Assign its top row and column to opposite incident hubs. On each lower side use the basis for the corresponding banks, restricting to actual sites. These are independent row and column basis choices of one contraction. No cycle is executed. It is a way to calculate the entries.

The private bank squared norm is $a l_i(1+B_M)/2$, sufficient for $q(l_i-1+v)$ for both possible internal degrees whenever $v\le B_M-8/(r-1)$. Isolated hubs use the star construction. Restore the paid private pairs and equalize. Since $\sin x\le x(1-x^2/7)$ for $0\le x\le\pi/4$ by the alternating expansion, $B_M\ge A+2\pi/(7M^2)$ and $M\le4k/j$. This proves the second lower estimate, including the vacuous case of a negative right side.

### Positive finite-degree improvement

It remains to keep a strict term of order $1/r$ even on very long paths. In the Fourier construction of [12 §03](../report-12/03-path.md), use the offset $A+z/1000$ at its unique crossing with $q=4z/(1+z)^2=1/(r-1+v)$. For $r=3$ the original guarantee suffices. For $r\ge4$ and $z\ge.006$ the old guarantee suffices because $.636+.110z>A+z/1000$ there. This comparison at the proposed crossing is valid since the physical offset is decreasing in $z$ while both targets increase.

For $0\le z\le.006$ keep the same reflection and set
$$
 d=-.61,\qquad L=1.39,\qquad
 g=\sqrt{4/(1+A)}+1.425z+5z^2 .
$$
At zero the normalized link excess in that proof equals zero and the averaged bank amplitude after division by $\sqrt q$ is $\sqrt{1+A}$, using the mean cosine $A$. [limit.py](limit.py) proves that the derivatives of both the link excess and that normalized bank amplitude exceed $.001$ on the whole interval. It encloses the derivative integrands by outward-rounded first-order series on 40 equal $z$ intervals and 1,600 equal angular intervals covering $[0,\pi/2]$, then averages the angular enclosures. All denominators stay positive by their formulas. Since the derivative of $\sqrt{1+A+z/1000}$ is smaller than $.001$, both requirements hold at every positive $z$ in this range. Finally $z\ge q/4\ge1/(4r)$. This proves (3) using only one common read.
