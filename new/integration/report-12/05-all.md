# 05 · Arbitrary savings with extra cases

## Theorem 4 · A compact law parameterized by the residue

Use $0<p\le1/2$ and $p=1$ as in [Report 11](../report-11/04-bands.md). In the open high band, put
$$
 r=\lceil 1/q\rceil,\quad v=1/q-r+1,\quad
 D_Q=2n-\sum_{k=1}^{\lfloor(n-1)/(r-1)\rfloor} A_k,
 \qquad j=n-(r-1)k .
$$
Here $A_k$ indicates feasibility of saving at least $k$. The following is an exact test for each summand.

* Accept if $2j\ge k$ by paired components. Accept also if $v\le v_0(r)$ by one long path plus perfect padding. In particular throughout this latter region the price is exactly $2n-\lfloor(n-1)/(r-1)\rfloor$.
* For $j=1$ use **just the single path** of Chapter 03. The scalar tests for one and two savings already passed.
* Otherwise use the following list of exceptional vertices and ordinary components. Accept if any choice passes the matrix test below. The choices involve $O(j)$ integers for topology, lengths and multiplicities and at most $O(j^2)$ real continuous parameters outside **one positive semidefinite test of order at most $4k-2$**. At $j=1$ there are no such parameters.

This is an exact structural formula. For growing $j$ it still has a discrete choice and may have a nonconvex choice of local relations. It does not assert a single optimal diagram at every residue. Exact real feasibility is meant, including singular boundary points.

### The list

Use $c\ge1$ internal trees. Mark exceptional hubs with positive integers $\lambda_i$ and savings $s_i\ge1$, satisfying
$$
 c+\sum_i\lambda_i\le j,\qquad
 s_i v\le1+\lambda_i,\qquad d_i=(r-1)s_i+1+\lambda_i.
$$
All remaining hubs are ordinary, with saving one and total degree $r$. Use exactly $k-\sum_{\rm exceptional}s_i$ of them. The number of edges used before padding is $(r-1)k+c+\sum\lambda_i$. Let $e$ denote the number of exceptional vertices. Then
$$
 e\le j-c,\qquad \sum_{\rm exceptional}s_i<4(j-c)
$$
when $e>0$. The inequality follows from $v>.636$, since the numerator summed over these vertices is at most $2(j-c)$.

After deleting exceptional vertices, admit only the following ordinary components.

1. A path of arbitrary positive length, including isolated hubs.
2. A tree with exactly one branch of degree three, with arm lengths bounded by $2,2,2$ at $r=3$ if there is only one branch, and by $10,2,2$ for $r\ge4$.
3. At $r=3$ only, two adjacent branching hubs with two further neighbors each, all four terminal in this component.

These are necessary shapes by the baseline fork exclusions in Chapter 03. For the second type, at $r=3$ two branches are covered separately by type 3. At larger $v$ use the further exclusions proved there. In particular $v>2/3$ allows only paths in the ordinary part, and $v>4/5$ allows only paths with at most two vertices. Attach ordinary components to exceptions at specified vertices, allowing exceptional-to-exceptional links. Require a forest, nonnegative counts of private leaves, the stated component and saving totals, and these bounds:
$$
 \#\{\text{exception-to-ordinary links}\}\le10(j-c),\qquad
 \#\{\text{ordinary components}\}\le c+10(j-c).
$$
Components having no exception can always be replaced by paths by Theorem 3. The bounds give the claimed description length, even if a path between attachments is arbitrarily long.

### Why one exceptional vertex cannot feed arbitrarily many ordinary neighbors

Let such a vertex have degree $d$, saving $s$, and $m$ ordinary hub neighbors. Restrict the other $d-m$ incident edges to their witnessing lines. Write $Y$ for projections of the $m$ chosen opposite unit directions onto this hub and $R=I-Y^*Y$. Then $\operatorname{tr}R\le mq$. For $m\ge s$ the top $s$ eigenvalues of $R$ sum to at least
$$
 s-(d-m)q=q(m-a),\qquad a=1+\lambda-sv.
$$
Indeed the $d-m$ other projections spend at least $(d-m)p$ among the largest $d-m$ eigenvalues of $I-YY^*$ on a space of dimension $d-s$. Hence the smallest $d-m$ eigenvalues of $YY^*$ sum to at most $(d-m)q$. Equivalently its trace outside the largest $m-s$ eigenvalues is at most $(d-m)q$, that is, the smallest $s$ eigenvalues of $Y^*Y$ sum to at most that amount, padding with zeros as needed.

Each opposite direction has at least $vq$ squared projection on its own outside neighbors. The reason is the same as in Chapter 02, with $(r-1)p-(r-2)=vq$. These outside spaces are orthogonal for different branches. The trace norm bound now gives
$$
 m\sqrt{vq}\le\operatorname{tr}\sqrt R
 \le\sqrt{smq}+\sqrt{maq}.
$$
Thus $m\le 2(s+a)/v\le 2(1+\lambda)/v^2<5(1+\lambda)$, also true for $m<s$. Summation over exceptions proves the stated link bound. Deleting one vertex increases the component count by at most its incident edge count, and a sharper count follows by contracting every ordinary component to one node, with only exception-to-ordinary and exception-to-exception edges remaining. Equivalently each ordinary component either stood alone or has at least one exceptional link. This proves the second bound.

### An exact matrix test with only local freedom

Write $l_i$ for internal degree, $a_i=d_i-l_i$, $b_i=\max(0,a_i-s_i)$,
$$
 m_i=a_i-b_i,\qquad h_i=d_i-s_i-b_i=l_i+m_i-s_i,\qquad
 \delta_i=a_i p-b_i .
$$
These are the compressed bank size, compressed hub size and required squared bank norm. A nonpositive requirement needs no contribution. All charges are restored before execution.

For hub $i$ form a list $X_i$ of $l_i$ internal endpoint vectors followed by $m_i$ auxiliary hub vectors $V_{i,a}$. Add a separate list $W_i$ of $m_i$ bank vectors of the opposite color. Use a single Hermitian Gram matrix on all lists, of order
$$
 \sum_i(l_i+2m_i)\le 2(k-c)+2k .
$$
Impose within-color orthogonality between different lists. At each hub specify an $(l_i+m_i)\times s_i$ complex matrix $N_i$ of full column rank. Require $X_i N_i=0$, meaning the vectors in $X_i$ are the columns of a synthesis map. This is linear on the Gram matrix by extending $N_i$ by zero rows and imposing that its columns are killed. Thus at most $h_i$ local dimensions suffice without imposing a rank constraint on the whole Gram matrix.

At internal links use $2\Re\langle x,y\rangle\ge\beta(\|x\|^2+\|y\|^2)$ with both squared norms at least one. For $m_i>0$ use $W_i^*W_i=t_i I$ with $t_i\ge1$. For $\delta_i>0$ impose
$$
 2\Re\operatorname{tr}(V_i^*W_i)\ \ge\
 \sqrt{\delta_i/m_i}\,(\|V_i\|_F^2+m_i t_i).
 \tag{7}
$$
Here $V_i$ is the last part of $X_i$. If $\delta_i\le0$ omit (7). The diagram and the selected $N_i$ now give an ordinary linear matrix inequality.

**Necessity.** Use the actual compressed Gram realization, with equal unit scales at the two internal endpoints. Use an orthonormal bank basis and take $V_i$ proportional to its projection on the hub, scaled to Frobenius norm $\sqrt{m_i}$ when required. This gives (7). If no demand exists take zero auxiliary vectors. The length of $X_i$ exceeds the available dimension by $s_i$, so $s_i$ independent relations exist. **Sufficiency.** Let $P_i$ project onto the span of $X_i$. Cauchy–Schwarz gives $\Re\operatorname{tr}(V_i^*W_i)\le\|V_i\|_F\|P_i W_i\|_F$. With (7) this gives $\|P_i W_i\|_F^2/t_i\ge\delta_i$. Normalize the banks, use the local spans and cross inner products, and apply [10 §04](../report-10/04-certificate.md) in reverse. The internal tests are sufficient by normalization. This is a single common decoder on the charged spaces.

**Where continuous geometry remains.** At every ordinary hub with a neighbor the sole relation can be taken to be the all-ones vector by the same subset argument as in Chapter 03. For $l_i=0$ the ordinary star compresses to a zero-dimensional hub with a single zero auxiliary vector and the same relation. Relations on adjacent ordinary hubs are rescaled together as in Chapter 01, with equal rescaling of both lists for the private demand. Incident exceptional rows can absorb this change. At an exceptional hub one may choose arbitrary full-column-rank relations, including ones with zero rows. Even here for $s_i=1$ one needs only the discrete support of the relation. Indeed propagate equal endpoint scales through the forest of supported incidences, normalizing every nonzero coefficient and absorbing scales on unsupported edges and at larger-saving vertices. A single-saver bank has at most one coordinate. One final common scaling restores all positive lower bounds. The remaining $N_i$ can be chosen with orthonormal columns. Their total parameter count is at most $2\sum_{\rm exceptional}s_i(l_i+m_i)=O(j^2)$ since the total exceptional internal degree is at most $10(j-c)+2e$.

This proves the exact law. The semidefinite variables, auxiliary Gram space, relation matrices and interpolation certificates specify the implementation. None is available as a free record during execution.
