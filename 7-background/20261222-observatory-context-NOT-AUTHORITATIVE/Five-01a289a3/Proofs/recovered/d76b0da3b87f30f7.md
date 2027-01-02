# How unpredictable must the late question be?

A public row schedule can make two questions likely and leave the others nearly unused. We can price the opposite demand. Even after reading the schedule and every previous answer, the controller must spread its next choice sufficiently widely. As the largest permitted probability falls, the required memory increases in discrete steps.

### The experiment

Use the public clock, erased writing seed and calibrated all-mask product signs of the [Two-Choice Schedule Theorem](Clock.md). Here $n=8$, $D=256$, $N=255$ and the clean 95% count is $R_0=175{,}927$. Each station reserves a **fixed whole binary width** throughout the run. A row's program is deterministic and public in advance. The stations receive no information about previous outcomes. A fresh independent classical coin shared only at reading may also be allowed. It cannot carry a writing choice across the delay.

For each row and each earlier history with positive probability, let $q_t$ be the conditional probability of choosing mask $t$ given that history and the public program. The controller's fresh draw is independent of the current inputs and station randomness. The controller uses the same conditional choice rule under both hypotheses. Every station resets between rows. Demand $\max_t q_t\le\lambda$. This is a bound on predictability before the draw. A controller may adapt to previous results. Each named mask still has a positive calibrated response even if it is rarely asked.

The bill counts reserved delayed storage across both arms for every row. The clock, the supplied source, gates and readout are outside this bill. The classical column uses only ordinary records. The separable column uses qubits with a separable writing source. The unrestricted column permits an entangled writing source.

## The Question Probability Theorem

For $2\le j\le7$ put $\lambda_j=1/(2^j-1)+1/1378$, and put $\lambda_8=1/255$. At cap $\lambda_j$, the minimum **total** reserved storage bill is $R_0$ times the corresponding width below.

| $j$ | Questions in each constructed menu | Classical bits | Qubits with separable source | Qubits with unrestricted source |
|---:|---:|---:|---:|---:|
| 2 | 3 | 9 | 5 | 5 |
| 3 | 7 | 9 | 6 | 5 |
| 4 | 15 | 9 | 8 | 5 |
| 5 | 31 | 10 | 10 | 6 |
| 6 | 63 | 12 | 12 | 6 |
| 7 | 127 | 14 | 14 | 8 |
| 8 | 255 | 16 | 16 | 8 |

Equivalently these widths are $\max(9,2j)$, $\max(5,2j)$ and $\max(5,2\lceil j/2\rceil)$ respectively. All three minima use the clean trial count. Both the lower and upper bounds remain valid if every mask must have strictly positive selection probability on every row. The claims hold at these seven caps and on the additional intervals proved below. They do not assert switch locations throughout the gaps.

### Upper bound by exact balancing

Identify the dual space of masks with the additive group of the field of 256 elements. The finite check uses the polynomial $X^8+X^4+X^3+X^2+1$ and its residue $\alpha=X$ of multiplicative order 255. The first eight powers $1,\alpha,\ldots,\alpha^7$ are a binary basis because an element of degree below eight would lie in a smaller field and could not have order 255. For $j<8$ set
$$
S_j=\operatorname{span}_{\mathbf F_2}(1,\alpha,\ldots,\alpha^{j-1}),
\quad H_j=\{h\pmod N:\alpha^h\in S_j\},\quad m=2^j-1.
$$
The set $H_j$ has $m$ members and includes $0,1$. The menu for index $i$ contains $\alpha^{i+h}$ for $h\in H_j$. It consists of all nonzero masks of a $j$-dimensional subspace. Indices are cyclic modulo $N$.

Set $a=R_0/N$, $u_i=\{(i+1)a\}$, using fractional part, and
$$
m_i=\lfloor(i+1)a\rfloor-\lfloor ia\rfloor=a-u_i+u_{i-1}.
$$
Assign $m_i$ rows to menu $i$. These counts sum to $R_0$ and each equals 689 or 690. Start with aggregate mass $m_i/m$ on each member of this menu. Define
$$
b_i=\frac1m\sum_{h\in H_j}u_{i-h},\qquad x_i=\tfrac12-b_i.
$$
Transfer signed mass $x_i$ from $\alpha^i$ to $\alpha^{i+1}$ in that menu. Divide all its masses by $m_i$ to obtain the common probability vector for those rows.

Before the transfers, the total mass at mask $\alpha^i$ was $a-b_i+b_{i-1}$. The net change is $x_{i-1}-x_i=b_i-b_{i-1}$. Thus every mask receives total weight exactly $a$ over the run. Since $u_i,u_{i-1}$ cannot both vanish and $0,1\in H_j$, we have $0<b_i<1$. In particular $|x_i|<1/2$. Every probability within a menu is positive, since $m_i/m>1/2$, and the largest is less than $1/m+1/(2\cdot689)$. At $j=8$ simply use a uniform independent draw over all 255 masks on every row.

### Register construction

Split each displayed width as evenly as possible between the stations. For the first two columns each station has at least $j$ ordinary binary slots. Use $j$ linearly independent mask coordinates spanning the menu. Store their signs, masked by the same $j$ independent fair pad signs at both stations. A separable quantum implementation stores these signs in the computational basis. Unused slots are independently maximally mixed. A nonzero mask in the span is answered with the product of the indicated slots. Among the full traceless Walsh or Pauli observable bases on the registers, only the $2^j-1$ aligned pairs of these diagonal products have nonzero joint expectation. All other pairs vanish by diagonal encoding, independent mixing of spare slots or pad averaging.

For the unrestricted column take $e=2\lceil j/2\rceil$. Extend the menu coordinates to $e$ independent binary masks when needed, and use $e/2$ Bell pairs. Every station has room. The $e$ mask coordinates determine an $e$-bit input word $v$ locally. Use Pauli labels $h$ on $e/2$ qubits. Their commutation sign is $(-1)^{h^{\mathsf T}Jw}$ for the invertible binary symplectic matrix $J$. Write Pauli label $J^{-1}v$ locally, transposing the left write. The two readers use conjugate and ordinary Hermitian Pauli observables for label $h$. By conjugation their answer product is the mask specified by $h$, since $h^{\mathsf T}JJ^{-1}v=h^{\mathsf T}v$. Trace orthogonality in the Bell state gives zero joint expectation for differing labels. Mix all spare slots independently. This reserves the $2^e-1$ aligned pairs, even when the actual menu is smaller.

In either construction, inject every mask outside the reserved span into an unused ordered pair of basis observables. There is space by the Erased Seed Rank Theorem's count. The ordinary registers have at least 9 bits in total and each quantum design at least 5 qubits, with balanced splits. The smallest available pair counts are $15\cdot31$ classically and $15\cdot63$ quantumly. If any outside masks exist, with probability $\epsilon=10^{-7}$ use the alternative writing branch of the Two-Choice Schedule Theorem. It writes only a randomly selected outside mask by using the two corresponding eigenspace mixtures and a shared fair sign. Discard the branch flag, pads and all choices before storage. The readouts are unchanged. The resulting strengths are $1-\epsilon$ on the reserved span except at zero, and $\epsilon$ divided by the number of outside masks elsewhere. When the span already contains every mask, omit the alternative branch and use strength one.

The late choices are independent across rows. Each mask has total mass $R_0/N$, and all asked masks have the same strength. The Unequal Vote Theorem therefore guarantees at least the binomial success at correctness $(1+(1-\epsilon)/N)/2$. The [finite clock check](Clock.log) bounds this success below by $0.95000041198$. To give every mask positive selection probability, replace the choice on each row with an independent uniform question with probability $10^{-13}$. This preserves the cap by convexity. Couple to the original experiment until the first replacement. The chance of any change is at most $R_0\,10^{-13}$, smaller than the certified confidence slack.

### Lower bound against weaker instruments and more trials

Let $g$ be total width and $G$ the table entry to be proved. The rank condition requires $g\ge r$ with $r=9$ for classical storage and $r=5$ for either quantum column. A fresh shared classical reader coin only replaces a product observable by a convex combination, which leaves the rank argument intact. The opposing uniform populations of the Two-Choice Schedule Theorem require at least $R_0$ rows independently of width. Hence it suffices to rule out $r\le g<G$ with $gR\le GR_0$.

On each row an arm of width at most $l=\lfloor g/2\rfloor$ has local dimension at most $2^l$. For that row
$$
\sum_{t\ne0}\beta_t^2\le 2^{cl}-1,
\qquad
c=\begin{cases}
1&\text{classical or separable},\\
2&\text{unrestricted quantum}.
\end{cases}
$$
Indeed extract the character coefficient of the calibrated product, as in the [Schmidt Capacity Theorem](previous/Frontier.md). Its modulus on each pure component is at most the norm of the local Fourier pullback applied to the source vector, since the other arm is a contraction. The sum of squared local norms is bounded by the local dimension minus one for a separable source or a classical arm, and by its square minus one for a quantum arm. Jensen's inequality gives the displayed bound after averaging. If a fresh common reader coin is used, couple the possible coin draws for all masks into a table independent of the writing, condition on that table in the calculation, then average. Only one mask is actually asked.

For every history the probability cap and Cauchy–Schwarz now give
$$
B=\sum_t q_t\beta_t\le\sqrt{\lambda(2^{cl}-1)}=\rho.
$$
At $\lambda=\lambda_j$ the following finite inequalities hold for every relevant $c,r,j,g$.
$$
10^6\lambda_j(2^{c\lfloor g/2\rfloor}-1)G^2
\le982^2 g^2 .
$$
They are direct rational comparisons over $2\le j\le8$ and $r\le g<G$. The largest $\rho G/g$ is below $0.981411$, at $j=7,c=2,g=6$. In particular $B\le\rho<1$.

Under the two opposing populations the observed sign at mask $t$ has mean $\pm\beta_t/N$. The next theorem bounds success by that of an experiment with at most $\rho R$ informative signs in expectation. But $\rho R\le0.982R_0<R_0-2$, below even the last unsuccessful odd clean count. This proves strict exclusion of all smaller widths, completing the lower bound. ∎

## The Random Exposure Theorem

Under those opposing populations, suppose the conditional average strength $B$ is at most a constant $\rho\le1$ on every row and every history. Let $S_m$ denote clean majority success with $m$ signs of mean $\pm1/N$, with fair ties. Let $J$ linearly interpolate $(0,1/2),(1,S_1),(3,S_3),(5,S_5),\ldots$. Then even an adaptive controller has worst-case success at most $J(\rho R)$.

**Proof.** A stronger experiment independently exposes a clean sign with probability $\rho$ per row and reports when it did so. On an exposure, use the sign with probability $B/\rho$ and otherwise ignore it. When using it, choose mask $t$ with probability $q_t\beta_t/B$. In every remaining case choose $t$ with probability $q_t(1-\beta_t)/(1-B)$ and return an independent fair sign. Omit zero-probability branches. This reproduces the conditional mask law and the exact sign distribution at each mask. All choices use the public program and simulated history, so induction handles adaptation and stopping.

Conditional on the exposure pattern the equal-prior optimal success of the stronger experiment is $S_M$, where $M$ is the number of exposures. The pattern is independent of the hypothesis. An even jury has the same success as its odd predecessor, so $S_M\le J(M)$. The function $J$ is increasing and concave. Indeed, setting $p=(1+1/N)/2$,
$$
S_{2h+1}-S_{2h-1}=\frac1{2N}\binom{2h}{h}[p(1-p)]^h,\qquad h\ge1,
$$
by conditioning on a tie before the last vote. These increments decrease since consecutive ratios are $(4-2/(h+1))p(1-p)<1$. The first interpolation segment also has greater slope than the second. Jensen's inequality gives $\mathbb E S_M\le J(\mathbb E M)=J(\rho R)$. The prior average bounds worst-case success. ∎

## The Probability Interval Theorem

Each entry in the table remains exact throughout $\lambda_j\le\lambda\le1.03\lambda_j$. At $j=2$ it remains exact up to $\lambda=1$.

**Proof.** The construction remains feasible when the cap is relaxed. In the lower bound the factor $\rho$ grows by at most $\sqrt{1.03}$. Since $0.982\sqrt{1.03}<0.997$ and $0.997R_0<R_0-2$, the same exclusion applies. At $j=2$ all three widths already equal their rank minima. ∎

[The schedule checker](Ladder.py) verifies the finite balancing and width inequalities. These bounds concern the information available about a future question before storage. Neither peak memory nor the conditional probability caps alone determine physical energy consumption.

