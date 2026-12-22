# Two sharp prices for a disappearing difference

The [local theorem](Local.md) produces independent columns, and the [time integration](bridges/Time.md) finds the orthogonality they enjoy. One more constraint closes the remaining gap for finite pasts. Here the carrier is named, all degrees are even and finite, the adjacency is symmetric and simple, and evolution is simultaneous binary squaring. There is no prescribed maximum degree.

**Theorem.** Suppose two histories agree at zero and differ in row $v$ one step earlier, with $k\ge1$ past steps available. On the same side identified in the local theorem,

* the union of the $k$ past neighborhoods of $v$ has at least $2k$ members,
* the component of $v$ at time $-k$ has at least $2^k+2$ vertices.

Each inequality is best possible separately for every finite $k$. The first is also sharp in a single beginningless example for all $k$. We do not require the two extremizers to agree or impose connectivity at all later times. The [degree-eight example](Local.md) serves that additional purpose.

## Why the odd candidate fails

Let $m=2^{k-1}$ and $A=D_{-k}$ on the side whose sequence of neighborhoods fails to be periodic from time $-1$. The $m$ vectors $A^i e_v$ for $1\le i\le m$ are independent, pairwise orthogonal, even and zero at $v$. Each fact is proved in the preceding two chapters. The $k$ dyadic columns among them span a self-orthogonal subspace on the union of past neighbors. Its dimension cannot exceed half the coordinate count. This gives $2k$. Applying the same argument to all $m$ vectors on the component minus $v$ gives at least $2m+1$ vertices including $v$.

If the component has exactly $2m+1$ vertices, those $m$ columns span a subspace equal to its own orthogonal complement on the remaining $2m$ coordinates. The vector of ones there is orthogonal to every column by parity. Extending by zero at $v$ gives
$$
 \mathbf1_C+e_v=f(A)e_v,\qquad f(0)=0,\quad \deg f\le m,
$$
where $C$ denotes the component. Even degree and absence of edges leaving $C$ imply $A\mathbf1_C=0$. Thus
$$
 A(1+f(A))e_v=0 .
$$
This particular annihilator has a factor $X$ only once. Its residual factor has constant term one and degree at most $m$. As in the local proof that residual factor divides $X^{lm}-1$ for some odd $l$. Therefore the powers at exponents $m,2m,4m,\ldots$ are periodic from the first one. This contradicts the selected side. The entire **component** matters to the argument because the constant vector on a ball need not be killed by $A$.

## Attaining the component minimum

Here is an explicit construction in dimension $2m+2$. Take two chains $f_0,\ldots,f_m$ and $g_0,\ldots,g_m$ over the binary field. Define a symmetric bilinear form by
$$
 \langle f_i,g_j\rangle=[i+j=m],\qquad
 \langle f_0,f_0\rangle=1,
$$
with every other same-chain entry zero. Let $A$ shift both chains up one index, killing their last elements.

The operator is self-adjoint because either shift has the same effect on the index sum. The exceptional diagonal entry never occurs as the output of a shift. Every basis vector has zero pairing with its shift. By symmetry and characteristic two, $\langle x,Ax\rangle=0$ for all $x$. Also $\langle x,x\rangle=\langle x,g_m\rangle$ and $Ag_m=0$.

To turn this into a graph, take $f_0,f_0+g_m$ as the first orthonormal pair. Each remaining pair $u=f_i,w=g_{m-i}$ has zero norms and mutual pairing one. Take one already constructed orthonormal vector $x$ and replace the triple $x,u,w$ by $x+u,x+w,x+u+w$. Their norms are one and all three mutual pairings vanish. Iterate. In the resulting orthonormal coordinates $g_m$ becomes the all-ones vector, since its pairing with every basis element is one. The matrix of $A$ is therefore symmetric, zero-diagonal and even at every site.

We have $A^m\ne0$ and $A^{m+1}=0$. Start at $A$ and square successively. At time $-1$ the matrix is $A^m$, and at zero it is zero. Compare with the identically zero history. Choose any site witnessing the nonzero penultimate matrix. Its starting component must occupy the entire constructed graph by the lower bound just proved. This also proves starting connectivity.

## Attaining the contact minimum

Use the cycle of length $2^{k+1}$. At each squaring the two translations double their increments. The $k$ positive increments $2^j$ for $0\le j<k$ and their negatives give $2k$ distinct neighbors at a fixed site over the past. At the following step the two half-turns coincide and cancel. Compare with the zero history. For a beginningless version take all dyadic fractions modulo one and use increments $\pm2^{-(j+1)}$ at time $-j$. This attains the contact count simultaneously for all $k$, with disconnected snapshots.

[Exact examples](sharp.py) · [Checks through depth eight](sharp.log). These build and square the actual matrices. At depth eight the minimum component uses 258 vertices. A separate 512-cycle uses just 16 distinct contacts at each site. The first family is allowed larger instantaneous degrees. The theorem counts graph resources under this rule, independent of how many memory states a device needs to report an event.
