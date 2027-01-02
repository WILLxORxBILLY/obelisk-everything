# 31.8 · Compiling the second answer

Keep the return probability $c=1/225$. For contrast $s$ and sign $r$ let
$$
 a_b(s,r)=q_b+k_b sr/2,\quad
 q=(c,1/2-c,1/2),\quad k=(0,1,-1).
$$
The sign score is $+1,+1,-1$ in this order. Its mean is $sr$. The first contrast is $t$, the second $u$, each positive and at most $1/15$. Report 30 uses $t=u=1/15$.

Define $P^-_a=(I-U_a)/2$ and
$$
 F_a=-\frac65(P^-_a-I/5)+\frac34(P_a-I/35).
$$
These are traceless. Their three eigenvalues on the minus, root and remaining spaces are $-687/700$, $678/700$ and $153/700$. The root line is fixed by the turn. The first two terms of 31.7 and the counts of [30.25](../30/ONE.md) give
$$
 \operatorname{tr}(F_a D_x/7)=\frac{171}{1960}(\chi_a(x)+1/15).
$$
All $F_a$ lie in $S$. Let $b_*=171/2240$, which includes the weight $7/8$. Hence $A_a=F_a/b_*-I/15$ reads $\chi_a$ as an expectation on the moving encoding. It is a score used for linear synthesis.

On the second request the actual three effects at actor 1 are
$$
     q_b I + k_b(F_1-uI/15)/2 .
$$
They are positive since $\|F_1\|_\infty+u/15<223/225$ and sum to identity. Each intervening motion is still $U_i$. Thus any legal second measurement pulls back to the same formula at the corresponding $a$. A prelude before the first answer never changes which hardware effects are used.

<!-- page -->

## 31.9 · From the blind comparison to a conditional map

For a real column $v$ on positions with mean $\bar v$, define
$$
 B(v)=\bar v I+\frac{7}{9p}\sum_x(v_x-\bar v)D_x .
$$
By 31.4 it has expectation $v_z-(Rv)_z$ on every encoding arriving at $z$. For $f=1\mathbin{\mathrm{xor}}a$ put
$$
 H_f=B(\chi_f)+
   \begin{cases}
        M(f)/e & f\text{ nonzero singular},\\
        0 & \text{otherwise}.
   \end{cases}
$$
Then $H_f$ has expectation $\chi_1(z)\chi_a(z)$ by 31.7 for all allowed prehistories. These matrices are allowed to have large norm. They are internal coefficients of a single instrument.

Let $F^a$ be the Hilbert–Schmidt duals in the span of the 115 reachable $F_a$. Define complex linear maps with $\tau=I/35$,
$$
 \begin{aligned}
 \Lambda(X)&=\alpha X+(1-\alpha)\operatorname{tr}(X)\tau,\quad
 \alpha=u/b_*,\\
 \Delta(X)&=\operatorname{tr}(A_1 X)\tau+
 u\sum_{a}\operatorname{tr}((H_{1\mathbin{\mathrm{xor}}a}+A_1/15)X) F^a,\\
 \mathcal I_b&=q_b\Lambda+(k_b t/2)\Delta.
 \end{aligned}
$$
All duals are traceless. The fixed first instrument uses every coefficient in the sum irrespective of the question that will be asked later. The sum of the branches is trace preserving. Its action on the initial signal is precisely tuned to the sensitivity of the terminal measurement.

<!-- page -->

## 31.10 · Checking the actual two-time law

For the reached density $X$ just before the first release and current position $z$, let $r=\chi_1(z)$ and $l=\chi_a(z)$. Define $J_a=F_a-uI/15$. Direct substitution gives

| Map on $X$ | Trace | Pairing with $J_a$ |
|---|---:|---:|
| $\Lambda$ | $1$ | $ul$ |
| $\Delta$ | $r$ | $url$ |
| $\mathcal I_b$ | $a_b(t,r)$ | $a_b(t,r)ul$ |

For example the $+A_1/15$ term exactly cancels the nonzero charged mean in the second row. The joint law is therefore $a_b(t,r)a_j(u,l)$ for every pair of outcomes, including return. All first probabilities are positive. Dividing gives the required conditional probability even if the second word is chosen using that first answer. Each adaptive leaf has fixed words. No resupply of the first answer or hidden position is involved.

These linear equalities hold even at $t=u=1/15$. At that point both the preparation and the second detector are physical and the three first traces also have physical effects since $\|A_1\|_\infty<14$. The obstruction is in the state delivered to the second stage. Correct scalars for every allowed continuation do not imply the existence of a positive intermediate operation. Sections 31.13–16 prove this failure for *any* instrument on the specified writes and turns.

For contrast pairs satisfying the bound on the next page the whole device is physical in the finite-dimensional quantum model. One can implement its branch maps from a spectral decomposition of the three Choi matrices. This requires supplied state preparation and disposable environments. It makes no claim of a protected write of the initial physical source.

<!-- page -->

## 31.11 · Complete positivity in a nonempty region

The $120$-row Gram of $F$ kills constants and has eigenvalues $62380800/2800^2$ and $91411200/2800^2$ on their complement, both greater than seven. [channel.py](channel.py) checks the annihilating polynomial, zero sum and the exclusion of additional zero eigenvectors. Restricting to 115 coordinates gives a lower bound $7(1-115/120)=7/24$ by Cauchy. Thus the synthesis operator for the dual family has norm at most $\sqrt{24/7}$.

Write $\mathcal C$ for the unnormalized Choi matrix, with an input transpose in trace functionals. We have $\|A_1\|_\infty<14$, $\|A_1\|_2<40$ and $\|B(\chi_f)\|_2<55$ from 31.4 and $\|\chi_f\|_2=\sqrt{135}$. Therefore every $H_f+A_1/15$ has Frobenius norm below 13,100. By the dual synthesis bound on the output tensor factor,
$$
  \|\mathcal C(\Delta)\|_\infty
  \le 14/35+u\sqrt{115\cdot24/7}\,13100
  \le 14/35+262000u .
$$
The first term uses operator norm directly. The second bounds operator norm by Frobenius norm after synthesis. The depolarizing part of $\Lambda$ contributes $(1-\alpha)I/35$. Consequently a sufficient condition is
$$
       t(14+9170000u)\le\frac{223}{225}
                             (1-2240u/171).
$$
For the return branch positivity is automatic. This proves a 35-level realization at equal contrasts $1/3200$, at $(1/15,1/20000000)$, and at $(1/6000000,1/15)$. All have the original return probability. The sufficient condition is conservative. Its failure alone would give no impossibility result.
