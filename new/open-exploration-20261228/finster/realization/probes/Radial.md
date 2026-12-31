# 77B · No finite list of local averages determines the full price

[Finite contacts](README.md) · [Pair price](../../support/codes/README.md) · [The crossing on independent radii](../../support/mixed/README.md) · [Full matrix converse](../../consistency/charge/README.md) · [Twin ledger](radial.csv)

One-draw scalar readings on an arbitrary population and pair experiments retaining the same draw answer different questions. Even **after fixing the 10 angular labels of W, with their true uniform frequencies and a common basis**, no finite list of one-draw integrals determines the action. There is a quantitative obstruction. It persists arbitrarily close to W. The obstruction here changes the measured price upwards from the minimum in this class. It gives no cheaper counterexample.

## 1. The surviving variable

Choose a signed W direction uniformly in the actual Clifford star and independently choose a nonnegative mark $u=R^2-1$. Take $X=I+\sqrt{1+u}\,U$ and use $X/4$ physically. The spectrum has at most two of either sign and trace one in physical units. Use two independent copies including the mark. In $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$ their law has
$$
 L=.14(Eu)^2+.4(1+Eu)+.8 E[1-uv]_+ .\tag{1}
$$
Indeed the determinant floor is $.14uv$. For the same axis, probability $1/5$, average $(R+R')^2$ and $(R-R')^2$ over the two relative signs, yielding $2+u+v$. For orthogonal axes use the balanced hinge $[1-uv]_+$. Thus even in this one fixed frame the actual diagonal and mixed radii enter through a moving hinge. For $Eu=1$ equation (1) has excess $.8 E[1-uv]_+$. This vanishes only for $u=1$ a.s., since any mass below one incurs a positive interaction with itself.

## 2. A uniform lower obstruction for m arbitrary readings

Fix $0<h\le1$ and m real one-draw readings finite at every shape, specified before selecting the law. There are two iid populations in $1-h\le u\le1+h$, each with at most $m+4$ radial values, with the same m means and the same $Eu$, yet
$$
 \boxed{|L_1-L_2|\ge h/[20(m+3)(m+2)].}
$$
Even functions constructed using all 10 authenticated angular names are allowed. An experiment releasing a finite alphabet on a single draw is covered by including all its output probabilities, including the transcript of a finite decision tree on that draw. Independent repetitions preserve indistinguishability. Continuous readings whose **entire distribution** is released need not reduce to finitely many averages. An adaptive choice among arbitrary new readings after learning the exact means is outside this fixed-list theorem.

To prove this put $n=m+3,\ \Delta=h/(n-1)$ and $u_j=1+j\Delta$ for $0\le j<n$. Take the readings averaged over the signed directions at each $u_j$. Include the two rows $1,u$. The resulting $(m+2)\times n$ matrix has a nonzero null vector a, scaled so $\sum|a_j|=2$. Its positive and negative parts give probability measures $p_+,p_-$ with all required equalities. Define
$$
 D_i=\sum_j a_j[1-u_j/u_i]_+,\quad
 W_i=u_i D_i=\Delta\sum_{j<i}(i-j)a_j .
$$
Set $W_{-1}=W_n=0$, legitimate by the two null rows. At every index the centered second difference is $\Delta a_i$, so $2\Delta\le4n\max|W_i|$. Some $|D_i|\ge\Delta/(4n)$ since $u_i\le2$.

Let c be the difference of the last hinge expectations for the original two measures. For the pair $(p_\pm+\delta_{1/u_i})/2$ it is $c/4+D_i/2$. The reciprocal belongs to the allowed interval. By the triangle inequality at least one of the two comparisons has absolute difference at least $2|D_i|/5$. All the linear data still agree in that comparison. Multiplication by $.8$ proves the stated, slightly rounded-down bound. A fixed linear test family therefore leaves a definite price uncertainty. This does not preclude such tests from proving a one-sided bound.

## 3. Explicit exact populations of every moment order

Take $\ell\ge1$, $n=2\ell$, $0<d\le1/(2\ell^2)$, and $u_j=1+(j-\ell)d$. In one population sample j with weights $\binom nj /2^{n-1}$ on even indices, in the other use the same prescription on odd indices. Within each population the two draws are independent. Every polynomial mark moment through degree $2\ell-1$ agrees by taking the nth finite difference. In particular both means equal one. All angular probe words also agree. Nevertheless
$$
 \boxed{L_{\rm even}-L_{\rm odd}
 =(-1)^{\ell-1}\frac{4}{5}
 \frac{\binom{2\ell-2}{\ell-1}}{2^{4\ell-2}}
 [2d+\ell(2\ell-1)d^2].}\tag{2}
$$

Indeed the positive hinge occurs on $i+j\le n$ up to a zero on the middle anti-diagonal. If $i+j\ne n$, the linear term in $(n-i-j)d-(i-\ell)(j-\ell)d^2$ dominates by $d^2\ell^2\le d/2$. On the boundary the quadratic term is nonnegative. At total degree $2k$ the difference of the two unnormalized convolution weights is the coefficient of $x^{2k}$ in $(1-x)^n(1+x)^n=(1-x^2)^n$. With the extra factor $(i-\ell)(j-\ell)$ apply $x\partial_x-\ell$ to each factor before multiplying, obtaining $\ell^2(1-x^2)^n$. Odd totals cannot occur. The sums over $k\le\ell$ of $(-1)^k\binom nk$ and $(\ell-k)(-1)^k\binom nk$ are respectively $(-1)^\ell\binom{n-1}{\ell}$ and $(-1)^{\ell-1}\binom{n-2}{\ell-1}$, by Pascal's identity twice. Combining the two terms in (1) yields (2).

For instance $\ell=2,d=1/8$ gives $6301/6400$ and $1589/1600$, a signed difference $-11/1280$ despite three matching mark moments. The [generator](radial.py) computes all prices directly, the [second reader](replay.py) sums just the positive hinges. [25 examples](radial.csv) reach order 49.

The moving hinge can itself be observed by one genuine two-point reading. It cannot be manufactured from a fixed finite list of separate local averages on all radial laws. Conditional reuse, retaining raw radial marks, and averaging anonymous responses are distinct resources.
