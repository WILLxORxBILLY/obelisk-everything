# A certificate with both four-level spacings free

**Partial theorem.** Throughout $\eta_0<\eta\le 2\sqrt2$, the prescribed form $F=(Xw)^*(X+aI)Xw$ is nonpositive at every spacing of four levels for any orthonormal complex ports whenever the four masses of $v$, in increasing level order, belong to an open neighborhood in the probability simplex of either
$$
 (1,1,1,1)/4,\qquad (4,9,16,25)/54.
$$
The neighborhoods are independent of the spacings, diameter, positive port and finite multiplicities. The proof gives their existence. Both centers admit arbitrary coherent positive ports. There is no overlap cutoff in this statement.

The sign for unrestricted four-level masses remains open. The path calculation below uses four distinct levels. All computations below use exact integers or rationals. The operator reduction is a written argument.

## A polynomial on the whole spacing triangle

Let $L,M,N$ be the three consecutive gaps in arbitrary common units. Set $S=L+M+N$ and
$$
 b=(-S,-S+2L,S-2N,S),\qquad x_i=h b_i/S .
$$
Every strictly ordered spacing has $L,M,N>0$. Use the chart $M=1$. All polynomials below can be recovered in homogeneous form in $L,M,N$.

For $t\ge0$, put $A=3+4t$, $B=4+4t$, $Q=2B^2-A^2$, $V=2B^2+A^2$ and $J=AB$. Then $h=\sqrt2 J/Q$ and $a=Q/V$. The starting diameter $24\sqrt2/23$ is below $\eta_0$, and $t\to\infty$ gives the upper endpoint. Write $K_{ij}=(1+i(x_i-x_j))^{-1}$. The overlap is
$$
 c_i=\frac{(2B+i\sqrt2 A)K_{i0}+(2B-i\sqrt2 A)K_{i3}}{4B}.
$$

Expand $F$ along paths of two and three matrix edges. A path $p=(i_0,\ldots,i_d)$ has spacing factor $\overline{c_{i_0}}c_{i_d}\prod_{r=0}^{d-1}K_{i_r i_{r+1}}$, multiplied by $a$ for $d=2$. Expanding both end factors gives four walks from an endpoint to an endpoint, each of length at most five.

In such a walk a given oriented edge occurs at most twice unless it connects the two endpoints. Three occurrences require five alternating steps because the walk must return after each of the first two traversals. The first and last vertices are then the ends of that edge. An oriented endpoint-to-endpoint edge can occur at most three times. This gives a common positive denominator
$$
 16B^2 V^7\prod_{\substack{i<j\\(i,j)\ne(0,3)}}
 \big[Q^2 S^2+2J^2(b_i-b_j)^2\big]^2 .
$$
Indeed $Q^2+8J^2=V^2$ clears the two endpoint orientations together, and $V$ clears the factor $a$. For each path the checker multiplies by the remaining linear factors after cancelling its visited edges. Each of the five variable gaps contributes four homogeneous factors in $L,M,N$, including the factors of $S$ from kernel numerators. The cleared numerator has spacing degree 20 and diameter degree at most 56.

## Keeping the positive port arbitrary

Use one axis at each level along the projection of $v$. The existing exterior-mass convexity argument concentrates the part of $u$ perpendicular to those axes on a single extra axis at any of the four levels. For fixed unnormalized amplitudes $(m_0,m_1,m_2,m_3)>0$, diagonal phases make $v_0=(m_0,m_1,m_2,m_3,0)$. In an inner product with weights $(1,1,1,1,E)$ the other port can be written
$$
 u_0=(-m_1z-m_2y-m_3,\ m_0z,\ m_0y,\ m_0,\ 1).
$$
The two complex parameters and $E\ge0$ suffice up to separate normalization on the dense chart where the fourth component of the projection of $u$ is nonzero. Continuity includes its complement. [Exterior-mass reduction](/Users/will/Developer/obelisk-v3/theory/acquisition/three-level-witness.md)

Write $n_u,n_v$ for the squared weighted norms. Every edge carries the port factor $D_{ij}=n_v(u_0)_i\overline{(u_0)_j}-n_u(v_0)_i(v_0)_j$. Clearing $n_v(n_u n_v)^3$ multiplies a path by the product of its edge factors, its two end amplitudes of $v_0$, its vertex weights and $(n_u n_v)^{3-d}$. The checker sums these polynomials over all paths which give the same level walk, including paths that visit the extra axis. It checks the conjugation symmetry under path reversal.

After negating the form, each coefficient of $L^iN^jt^k$ is a sum of $E^e m_{3-e}^*H_e m_{3-e}$ for $0\le e\le3$, where $m_j$ contains the monomials in $z,y$ of total degree at most $j$. The matrix orders are $10,6,3,1$. The block for $e=0$ is independent of the extra axis. Entries are integers in $\mathbb Z[i\sqrt2]$ at the two indicated integer amplitude ratios.

## The collision terms and the strict matrices

Group the three pure powers $L^{20},M^{20},N^{20}$ separately. The coefficient of each pure power, summed over the diameter powers and the phase forms, is the original cleared expression evaluated at that spacing vertex. At each vertex the levels collapse onto the two endpoints. The existing sign theorem supplies all three nonnegative terms for every port and every diameter. [Collision sign](/Users/will/Developer/obelisk-v3/theory/acquisition/off-center-witness.md)

There are $\binom{22}{2}-3=228$ other spacing monomials, 57 diameter powers and $1+4\cdot3=13$ phase blocks. At each stated mass profile, all $228\cdot57\cdot13=168948$ coefficient matrices are **strictly positive definite**. The checker uses fraction-free Hermitian elimination. At each pivot $d>0$ with previous pivot $d_0$ it replaces the trailing entries by $(dH_{ij}-\overline{H_{ki}}H_{kj})/d_0$, checking zero remainders in both integer components. The nonnegative monomial weights now give the sign throughout the spacing triangle and gap interval. The endpoint diameter follows by continuity.

For general positive real amplitudes the entries of each coefficient matrix are polynomials in the four amplitudes. Finitely many strict matrices remain positive definite on a common open neighborhood of their center. The three previously grouped vertex expressions retain the collision sign throughout this neighborhood. Taking the amplitudes to be a fixed common multiple of the square roots of the normalized masses proves the claimed open-neighborhood statement. [Exact checker](verify_spacing_triangle.py)

Run the checker with the repository's python-flint interpreter. The default amplitudes are $1,1,1,1$. The second run uses `--amplitudes 2 3 4 5`. The same sufficient test accepts other positive integer amplitude ratios as input. For the amplitude ratio $(10,1,1,10)$, the test fails on the $E^0$ block at powers $(i,j,k)=(0,5,53)$. This leaves the sign of the full weighted sum undecided.

## Why a boundary maximum argument fails

At $h=\sqrt2$ fix $v=(1,1,1,1)/2$ and $u=(-2-i\sqrt2,2+i\sqrt2,i\sqrt2,-i\sqrt2)/4$. On all three collision faces the fixed-port form satisfies $F<-1/20$. For each face, writing its free normalized level as $(x-1)/(x+1)$ gives 61 strictly positive coefficients after clearing the denominator of $-1-20F$. The leading coefficient covers the last endpoint.

At the genuine four-level spacing $(s,t)=(-1/5,1/4)$ the same ports give
$$
 \|w\|^2=\frac{106453}{187986}<\frac23,\qquad
 F=-\frac{1116857820553791367}{23573146703228863488}>-\frac1{20}.
$$
Thus the collision faces can all lie strictly below an interior value even with both ports held fixed. This interior value still satisfies the prescribed sign. [Exact comparison](verify_boundary_comparison.py)
