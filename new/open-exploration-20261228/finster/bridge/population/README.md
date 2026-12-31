# 66 · Independent draws beat the sharp pair coefficient

[Report 63, all hypotheses and sharp example](../adj/README.md) · [Quadratic separation](../wall/RankOne.md) · [Triple test](../obstruction/README.md) · [Rational corners](corners.csv) · [Lean](Charge.lean)

**The coefficient $8.294683\ldots$ is sharp for one actual pair. It can be replaced by $7.9794$ for every independently sampled population.** The new argument charges the determinant on the population where the two cells interact. It needs neither constant spectra nor angular symmetry. In particular the preceding sharp pair itself cannot make the integrated bound sharp.

Use the definitions of [63 §§1–3](../adj/README.md) at $\kappa=7/172$ with iid trace-four shapes X,Y. Set $N=E\det X$, and let r be the real dimension of the linear span of $X-I$ on the support of the measure weighted by $\det X$. Thus $r\le15$. When $0<N<\infty$ set
$$
 Z=E[\det X\det Y\,1_{\operatorname{tr}(XY)\ge4}],\qquad
 \Lambda_r=\frac{r\Lambda+13/4}{r+1}.
$$
In (1) of Report 63 one may replace the option $\Lambda N^2$ successively by the following upper bounds for the required payment:
$$
 \boxed{\Lambda N^2-(\Lambda-13/4)Z\ \le\ \Lambda_r N^2\ <\ 7.9794 N^2 .}
$$
Keep the whole positive tensor and signed exterior-cube terms. For $N=0$ the payment is zero, and if N is infinite the other options still apply. Any law tying or beating $.94$ must now satisfy
$$
 N>.00613,\qquad \sqrt{\det X}\le .226\ \text{a.s.}\quad\Longrightarrow\quad N>.01 .
$$
The separate $G>.043$ restriction survives. In particular the necessary mean determinant under the displayed cap is now above $1/100$ even with singular admixture. These numbers refer to the positive-trace normalized probability of [15](../../support/mixed/README.md). This strengthens an exclusion. It does not certify all remaining N.

## 1. A lower payment on the large-trace pairs

Keep the feature, pointwise allowances and signed exterior payment in 63 unchanged. For $s=\sum|\lambda_i(XY)|\ge4$ the quadratic option in (3) there needs only $13/4$ instead of $\Lambda$. Here is an exact check. Write $P\ge Q$ for the two products of moduli as in 63, $T_0=.4234$, $b_0=13/4$. Then $PQ=\det X\det Y$. If $P\ge T_0/b_0$ use the **same** three-survivor collapse from 63, costing at most $T_0 Q\le b_0 PQ$. Otherwise both products are at most $T_0/b_0$ and
$$
 T_0(P+Q)-b_0PQ\le T_0^2/b_0
$$
by multiplication of two nonnegative differences. The required residual inequality from 63 is now
$$
 B_s=(.0625-.75B-.5Ds)s^2-As+E\ \ge\ T_0^2/b_0 = 4481689/81250000 .
$$
Indeed in $\alpha e_2+D e_3$ the term independent of the two products is at most $\alpha s^2/4$ and both product coefficients are at most $T_0$.

At 4 use $B\le.017,D\le.011,A\le.27^2,E\ge0$. Both the desired strict inequality and $B'_4>0$ follow. The derivative is a concave quadratic or increasing linear function, so it remains to check the upper endpoint S from 63. With at least one high mark use $B_S\ge.0085 S^2-.054 S$ and $S\ge8$. For two low marks the separate worst ratio estimates lose too much. Use the **actual pair of upper bin endpoints** $m_i,m_j$ together in
$$
 B_S\ge(E_i+E_j+h_i m_j/m_i+h_j m_i/m_j)/2,\quad
 h_i=(.0625-.75 b_i^2-.5 d_i^2m_i)m_i^2-a_i^2m_i .
$$
This is AM–GM on the coefficient products after dividing by $S^2=m_im_j$. The minimum over the 2485 unordered pairs is exactly $88494726511/1600000000000$ at $(0,0)$, strictly above the required threshold. [First check](check.py) and [independent reconstruction](replay.py) use rationals throughout. The reduction includes zero products and tied roots.


## 2. Why a definite share must be paid at the cheaper rate

Normalize $\det X\,d\mu(X)/N$ to a probability. The two draws remain independent under this product reweighting. On this probability $Z/N^2$ is the chance that the inner product of $X-I$ and $Y-I$ is nonnegative, since both traces equal four. Such a pair satisfies $s\ge\operatorname{tr}(XY)\ge4$.

In real dimension r at most $r+1$ vectors can have strictly negative mutual inner products. Otherwise an affine dependence gives two disjoint positive combinations equal to each other after zeros are removed. Their mutual inner product would be negative, contradicting the squared norm of the common vector. The following sampling proof includes atoms. Sample n independent weighted vectors and join indices with **nonnegative** product. In a uniform random order select indices earlier than all their neighbors. They form an independent set, so its expected size is
$$
 r+1\ \ge\ \sum_i\frac1{1+\deg i}\ \ge\ \frac{n^2}{n+\sum_i\deg i}
$$
conditional on the sample. Rearrange and take expectations to get $n+n(n-1)Z/N^2\ge n^2/(r+1)$. Let n tend to infinity. The fraction $1/(r+1)$ is sharp for the inner-product argument alone by a uniform centered regular simplex. No sharpness for the matrix price is asserted.

Use §1 on these pairs, and the old coefficient elsewhere. Integrating gives the claimed payment. This is compatible with each of the other integrated bounds by taking their minimum **after** integration. For example one may also integrate the pointwise minimum of the linear payment and the appropriate quadratic payment. The two thresholds follow from the positive $.0003$ reserve and, under the cap, $F=N$ and concavity of $.0003+.05N-7.9794N^2$ on $[0,.01]$.

[Log](check.log) · [Replay](replay.log) · [Lean axiom reports](lean.log). The combinatorial and measure arguments are written proofs. The independent law is a hypothesis of the supplied action. No execution or hidden-variable rule has been added.
