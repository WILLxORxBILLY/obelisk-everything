---
title: The critical quartic on the matrix moment domain
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-witness-remainder.md
  - engine/coherent_bridge/critical_quartic_smt.py
---

# The critical quartic on the matrix moment domain

The [preceding results and attaining family](critical-witness-remainder.md) and their exact checkers are preserved at Git tag `critical-witness-source-0f477db521ee`, commit `0f477db521eef7bbc091fe8b7ebe3eda3ea2872c`, based on `9ff9a88df10e114b3c2a930d96d7cfb4c8512ec8`. The sign of the quartic on the full domain is open. Everything below uses the fixed critical parameter.

## Exact decision problem

Use $h=\sqrt2$, $y=x/h$, $J_0=i\sqrt2$, and ordered nodes $r=(-1,0,1,-1/6,1/6,-1/2,1/2,-5/6,5/6)$. Define $d_j=1+J_0(y-r_j)$, $P=\prod_j d_j$, $p_j=\prod_{k<j}(d_k-1)\prod_{k>j}d_k$, and $p_w=(2+J_0y)P/(d_1d_3)$ with one-based indices. Write $S(f)=\sum_k f_k S_k$ for twenty Hermitian two-by-two moments $S_0,\dots,S_{19}$. The full constraints are
$$
 [S_{i+j}+S_{i+j+1}]_{i,j=0}^{9}\succeq0,\qquad
 [S_{i+j}-S_{i+j+1}]_{i,j=0}^{9}\succeq0,\qquad S(|P|^2)=I_2 .
$$
The equality enforces unit and mutually orthogonal port columns. With $Y=S(y|P|^2)$ impose $\Im Y_{12}=0$, $Y_{11}\le Y_{22}$, which selects the phase of the positive port. Write $\mathbf1=(1,1)^T$, and impose $1/2\le s=\mathbf1^* S(|p_w|^2)\mathbf1/2\le2/3$. These conditions include both endpoints of the search interval.

Set $H_{ja,kb}=S(\bar p_jp_k)_{ab}$, $b_{ja}=[S(\bar p_jp_w)\mathbf1]_a/\sqrt2$, and $J=I_9\otimes\left(\begin{smallmatrix}0&-1\\-1&0\end{smallmatrix}\right)$. Put $e_+=P/d_3$, $e_-=P/d_1$, $\omega=(1+2J_0)/3$. Then
$$
 D=S(|e_+|^2)_{11}+S(|e_-|^2)_{22}-2/9+
 2\Re[\omega S(\bar e_+e_-)_{12}].
$$
The decision problem is whether any feasible moment list satisfies
$$
 \mathcal P=b^*(JHJHJ+JHJ/3)b+(11/2700)D>0.
$$
The two moment pencils give exact realizability, even on their singular faces. Their sum is twice the Gram matrix of vector polynomials through degree nine. On its quotient by null vectors their difference defines a self-adjoint contraction by the two inequalities. Applying its powers to the two constant columns reproduces the moments through degree nineteen. Multiplication of the columns by $P$ restores the original port normalization. The realization has dimension at most twenty. The quartic term $F_9$ before adding $11D/2700$ is exactly the witness form for the nine-feature kernel. The only transfer to the physical form here is the established bound $|F-F_9|\le11D/2700$. A positive value of $\mathcal P$ would require reconstruction and an independent sign check of $F$.

## A certified neighborhood in every finite dimension

Let $U,V$ be the matrices whose columns are $(p_j/P)(G/h)u$ and $(p_j/P)(G/h)v$, respectively. Put $A=U^*U$, $B=V^*V$ and $C=U^*V$. These are blocks of $H$ after the orthogonal change of channels from $L,R$ to $u,v$. Both diagonal blocks are contractions because the sums of their diagonal entries are bounded by the respective unit port masses and the feature kernel has diagonal at most one.

There is a fixed unit vector $q$ with $w=Vq$. Indeed in the time Hilbert space $g$ is a linear combination of the two endpoint kernels and has norm one. The nine orthonormalized kernel features span those kernels: their Gram kernel agrees with the original at every node against every evaluation point. Thus $c=\sum_j q_j p_j/P$ with $\|q\|=1$. In particular $VV^*\succeq ww^*$. Writing $N=VV^*$, the spectral distribution of $N$ in $w/\sqrt{s}$ has mean at least $s$. Its third moment is at least the product of its first and second moments (integrate $(x-y)(x^2-y^2)\ge0$ against two independent copies), and its second moment is at least $s^2$. Consequently
$$
 w^*(-N^3+N^2/3)w\le -s^3(s-1/3).
$$
Each other word in the expansion of $F_9$ has at least one $UU^*$ between the initial and terminal $V$ channels. Its path therefore includes both $C$ and $C^*$. Every remaining factor has norm at most one, so its absolute value is at most $\|C\|_{\rm op}^2$. There are seven such cubic words and three quadratic words. Also $D\le37/18$ since the pointwise trace of $W$ is at most $2(3+x^2)/((x^2-1)^2+8)-2/9\le37/36$ and the port measure has trace mass two. This gives the uniform, explicit estimate
$$
 \mathcal P\le -s^3(s-1/3)+8\|C\|_{\rm op}^2+11D/2700 .
$$
For $\|C\|_{\rm op}\le1/26$ this is at most $-1/48+8/676+407/48600<0$. This neighborhood includes arbitrarily many levels and repeated eigenvalues. It requires no width assumption in the overlap deficit.

Port orthogonality also constrains the trace of the large cross block. The matrix $I_2-\sum_j H_{j\cdot,j\cdot}$ is the Gram matrix of the two ports filtered by the discarded Blaschke factor, since the diagonal of the nine-feature kernel is $1-|B_{\rm tail}|^2$. It is positive and its trace is at most $D/600$ by the established nine-pole bound. In the $u,v$ channels its off-diagonal entry is $-\operatorname{Tr} C$, since $u^*v=0$. The geometric mean of its diagonal entries is at most half its trace. Hence $|\operatorname{Tr}C|\le D/1200$, simultaneously with the necessary lower bound on the norm. The executable cut imposes both consequences.

The exact remaining coupling can be written in nine-dimensional blocks. Set $l=Cq$, $m=Bq$. Then
$$
 F_9=\|Al-Cm\|^2-\|C^*l-Bm\|^2+
 (l^*Al-2\Re(l^*Cm)+m^*Bm)/3 .
$$
This follows by writing $X_9w=Ul-Vm$. To settle the certificate one must dominate the first square and the last quadratic expression by the second square minus the defect allowance on the remaining moment domain. The blocks must come from the same two moment pencils. Any violating point has $8\|C\|_{\rm op}^2>s^3(s-1/3)-11D/2700$.

## Executable problem

With Python and z3-solver installed, run
```sh
python engine/coherent_bridge/critical_quartic_smt.py --restrict-cross --export critical.smt2 --seconds 30
```
The [generator](../../engine/coherent_bridge/critical_quartic_smt.py) uses rational real arithmetic for pairs representing $a+bi\sqrt2$. It factors each full pencil as a lower triangular complex Gram matrix, including singular factors. Auxiliary equalities evaluate the quartic without expanding its monomials. The optional cut uses the weaker necessary condition $\|C\|_F^2>1/676$. Omitting it emits the original decision problem. A satisfiable model concerns the sufficient certificate only. The bounded runs, eight seconds on the original query and thirty seconds with the cut, returned unknown on timeout. No numerical deficit cutoff was used.

## Exact convex problem conditional on three vectors

All remaining nonconvexity can be placed in three nine-component complex vectors. Fix $l,m,k$, retain both full moment pencils and all linear port and overlap constraints, and impose the linear equations $U^*w=l$, $V^*w=m$. Define the affine functions
$$
 p=Al-Cm,\qquad n=C^*l-Bm,\qquad
 t=2\Re k^*p-\|k\|^2+(\Re l^*p-\Re m^*n)/3+11D/2700 .
$$
With these vectors fixed the violation test is the single additional **strict affine matrix inequality**
$$
 \begin{pmatrix}t& n^*\\ n&I_9\end{pmatrix}\succ0 .
$$
The Schur complement gives $t>\|n\|^2$. Maximizing $2\Re k^*p-\|k\|^2$ in $k$ gives $\|p\|^2$ exactly, attained at $k=p$. Thus some fiber is feasible if and only if the quartic fails. It suffices to take all three norms at most $\sqrt{s}\le\sqrt{2/3}$, since $l=U^*w$, $m=V^*w$, and the maximizing $k=U^*X_9w$ is also obtained by contractions. This isolates the unresolved simultaneous choice of $l,m,k$. The optional `--fiber path.json` accepts each of these vectors as nine pairs of rational coefficients in $1,i\sqrt2$, under the keys `l`, `m`, `k`. It encodes the exact Schur complement on that fiber. Omit `--restrict-cross` for a convex fiber; the optional lower bound on the Frobenius norm is nonconvex. The equivalence over all fibers allows arbitrary complex coefficients.

The [exported constrained query](../../engine/coherent_bridge/certificates/critical_quartic_cut.smt2.gz) can also be decompressed and passed to an SMT-LIB solver. With Z3 5.4.1 the uncompressed SHA-256 is `718ee825878aa9b3c56f175b035f8f791e9d1f529bbad6c99b51bc56facb6d50`. As an independent exact substitution check, take normalized locations $(-1,0,1)$, $u=(2,-2,-1)/3$ and $v=(2,1,2)/3$. The evaluator of the generated moment objective and a direct rational calculation on the three physical axes both give $\mathcal P=-29812/1476225$; the original $F=-1240/59049$. All three support points are interpolation nodes, so $F_9=F$ for this check.
