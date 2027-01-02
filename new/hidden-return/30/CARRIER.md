# 30.10 · Use the hidden space as the carrier

Let $C_{ij}=B(i,j)$ on the 135 positions, as ordinary zeros and ones. Let $J$ be all ones. Use
$$
           R=(36I-9C+4J)/108 .
$$
By the counted incidence identities of [29.21](../29/CELLS.md), $R$ is the rank-50 orthogonal projector onto the signed perturbations invisible to every single charged mean. Equivalently $R=I-J/135-D^\top D/1440$ using only the signed difference $D$ of the two five-case fields across the moving charts.

Use the complex range of $R$ as the memory. Write
$$
 v_i=\sqrt{135/50}\,R e_i,\qquad P_i=v_iv_i^*,\qquad M_i=(50/135)P_i .
$$
Each $v_i$ is unit. The $M_i$ sum to identity on this space. Write position $i$ as $P_i$. Each shared turn permutes the positions, commutes with $R$ and restricts to a unitary carrying $v_i$ to the correctly updated vector. There is no stored turn counter. A reversible write from a fixed blank may use a different unitary for each supplied write address.

Why can a space blind to the desired means carry them? Its **vectors** miss those characters. Its density matrices see their pair products. In fact the 135 positions are linearly independent as densities. The overlap experiment has transition matrix
$$
 Q_{ij}=\operatorname{tr}(M_jP_i),\qquad
 Q^{-1}=V/189,\qquad V=516I-J-3C .
$$
To verify, the vector inner products are $1,1/10,-1/8$ on equal, distinct silent and hitting positions. Square and multiply by $50/135$. Then use $C^2=32I+32J-4C$. The eigenvalues of $Q$ are $1,3/8,7/20$ on the constant, visible and blind parts.

<!-- page -->

## 30.11 · Invert the observation without negative probabilities

The hidden detector sign is $r_i=(-1)^{B(1,i)}$. In outcome order return, other agreement, disagreement let $a_b(i)$ be the first probability specified in [29.33](../29/TRANSFER.md). Here is the entire readout table. The right two columns will be applied to the internal measurement result on the second use.

| Outcome | $225a_b(-)$ | $225a_b(+)$ | $675d_b(-)$ | $675d_b(+)$ |
|---|---:|---:|---:|---:|
| Return | 1 | 1 | 3 | 3 |
| Other | 104 | 119 | 53 | 653 |
| Disagree | 120 | 105 | 619 | 19 |

On the first use measure $\{M_j\}$. For internal result $j$, the positive subnormalized preparation associated with public result $b$ is
$$
 W_{jb}=\sum_i (Q^{-1})_{ji}a_b(i)\sigma_i,\qquad
 \sigma_i=\tfrac45 I/50+\tfrac15 P_i .
$$
The apparent signed coefficients make positivity the key issue. The trace is $z_{jb}=(Q^{-1}a_b)_j$. The column sums of the probabilities imply $\sum_b z_{jb}=1$. All charged signs have mean $-1/15$ here. Their centered parts are in the $3/8$ eigenspace of $Q$. Thus $225\min_j z_{jb}$ is respectively $1,277/3,275/3$.

The only negative entries of $V$ are $-1,-4$. Since $\sum_i P_i=(135/50)I$,
$$
 W_{jb}\succeq
 \left(\frac{4z_{jb}}{250}
       -\frac{4}{945}\frac{135}{50}\max_i a_b(i)\right)I .
$$
The three uniform lower bounds are $4/196875$, $44/84375$ and $2/4725$, all positive. The inverse is used to compile positive operations and is never applied as a physical inverse to an unknown record.

<!-- page -->

## 30.12 · Two conditional releases on fifty levels

The first instrument is the measure-and-prepare operation
$$
             \mathcal I_b(\rho)=\sum_j\operatorname{tr}(M_j\rho)W_{jb}.
$$
It is completely positive with trace-preserving sum by 30.11. Exactly,
$$
              \mathcal I_b(P_x)=a_b(x)\sigma_x .
$$
The identity holds before normalization, for all 405 branches. The second device only receives the resulting density. Each further shared turn simply permutes the $\sigma_x$. Measure the same tight frame and select the answer by $d_b$ in the table.

Indeed on $\sigma_x$ the frame transition is $Q'=4J/(5\cdot135)+Q/5$. It fixes constants and acts by $3/40$ on centered charged signs. Thus
$$
                d_b=\overline{a_b}+\tfrac{40}3(a_b-\overline{a_b})
$$
is a lawful conditional law with $Q'd_b=a_b$. The first outcome can select any subsequent actions. The branch identity still gives the correct second law. Even repeated questions on a single cut work. The construction therefore handles **every turn horizon** with two staged answers. It supplies the fixed detector alone.

The witness is explicit in an overcomplete rational coordinate chart. Projectors, probabilities, permutations and the restricted channels are specified exactly. No basis change to a particular hardware gate set is included. The hidden result $j$ has 135 possible values. It is consumed locally within the instrument. One implementation can use an eight-bit temporary outcome, and a further register for generating or purifying the mixed output. These are real execution costs even though the memory carried across cuts is 50-dimensional. The two release maps need a stage choice. A device without it may use two orthogonal copies at a cost of 100, moving from the first to the second on each first outcome. No automatic refusal after two is requested.

<!-- page -->

## 30.13 · Where the construction can fail

Remove the uniform padding by replacing $\sigma_i$ with $P_i$. Even the constant return branch then has a negative direction. In zero-based numeric order write $H=108R$ and test against $u=40H_{1,*}-H_{1,0}H_{0,*}$, where $H_{1,0}$ here denotes the entry at row 1, column 0. This nonzero vector in the range has $u_0=0$. Every other coefficient of $V_{0,*}$ is negative, and $\langle v_i,u\rangle$ is proportional to $u_i$. So $W_{0,\text{return}}$ fails positivity. In the opposite direction, using weight $1/10$ instead of $1/5$ on $P_i$ makes the required terminal table in this design negative.

A fresh internal sample with the plain frame probabilities would contract the desired signed variation to $3/8$ of its value, and on the padded residual to $3/40$. Correcting only the one-time marginals does not verify the joint experiment. [carrier.py](carrier.py) checks positivity bounds, full inversion, all eight intertwiners and the 145,800 scalar joint probabilities covering the 135 initial points, all 120 transported second questions and all nine outcome pairs. Relabelling the input absorbs the first prelude.

The supplied deterministic write address need not be disclosed to the reader. It must be available to whatever prepares $P_x$. Neither the 50 levels nor the signed inverse supplies an authenticated source. The measure-and-prepare operation can destroy correlations with a coherent input reference. It is valid here because the requested conditional law concerns supplied classical positions. A coherent control or reference-return task, as in Integration 31–32, requires a different instrument analysis.
