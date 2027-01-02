# 29.4 · Why the integer list costs more

A return-only upper bound would leave the central compatibility problem unsolved. A late caller also gets the charge-dependent agreement margin on exactly the same run. We first show how to add that second distinction without paying another exponential factor. This applies to both models.

## Lemma 6 · A common refinement of return and agreement

Let $P_i$, $i=1,\ldots,N=256$, be projections of equal rank $r$ on dimension $D$ with
$$
 \sum_i P_i=sI,\qquad s=Nr/D\in[2,3].
$$
They may be diagonal. Identify their labels with the grade space. Store a **paid** uniform affine permutation $\pi$ of $\mathbb F_2^8$ once, and write $P_{\pi(x)}/r$ by Theorem 5. Use the same permutation at all times. It need not preserve charge. Distinct triples are sent uniformly to distinct triples since two distinct nonzero differences are independent over the binary field. Thus at most 72 bits suffice to specify the seed, including its offset. This randomization occurs inside the compiler. It is independent of any chart movement described in §29.3.

For one fixed seed abbreviate $Q_y=P_{\pi(y)}$. At a late $z$ use the return effect $Q_z$ and write $L=I-Q_z$. The mean return is one on the diagonal and $c=(s-1)/(N-1)$ elsewhere by summing overlaps. Let
$$
 \bar m=(N/2-1)/(N-1)=127/255,\quad
 h_y=m_{y+z}-\bar m\quad(y\ne z).
$$
These deviations sum to zero and have magnitude below $1/27$. For distinct $x,z$ put
$$
 d_1=\mathbb E_\pi\,\operatorname{Tr}(Q_x L Q_x L)/r,\qquad
 d_2=\mathbb E_\pi\,\operatorname{Tr}(Q_x L Q_y L)/r\quad(y\notin\{x,z\}).
$$
They are independent of the named pair or triple. Expansion gives $d_1\ge1-2c$ since the remaining square has nonnegative trace. Summing over $y$ gives $d_1+(N-2)d_2=s(1-c)$, with $d_2\ge0$. Hence $d_1-d_2> 97/100$.

The effect for other agreement is
$$
 H_z=\frac{\bar m-c}{1-c}L+
 \frac{1}{d_1-d_2} L\left(\sum_{y\ne z} h_y Q_y\right)L .
$$
On the range of $L$ the first term is between $0.49$ and $0.51$, and the perturbation has norm at most $3/(27\cdot0.97)<0.12$ by the frame sum. Both vanish on $Q_z$. Consequently $0\le H_z\le L$ on **each** installed branch. For $x=z$ its probability is zero. Otherwise the averaged second term contributes
$$
 \frac{h_x d_1+\sum_{y\notin\{x,z\}} h_y d_2}{d_1-d_2}=h_x.
$$
The total is exactly $m_{x+z}-c$. The remaining effect $L-H_z$ is disagreement. These three outcomes meet the joint law. Diagonal families yield purely classical tests. Rational matrices give rational coefficients, obtainable by pair sums and the displayed relation. This step uses only a single three-outcome stop. It has no extra sample of the input.

### Classical achievability

At $s=k=2,3$ use $N$ cyclic intervals of size $k$ on a labelled $N$-cycle as the coordinate family. Each $P_i$ selects $k$ consecutive points, so their sum is $kI$. The preceding construction is classical including the projection writer. It uses $\log_2(N/k)$ bits per write. Apply the bounded schedule of §29.3 with $\alpha=s-2$ to get the exact convex interpolation of false rates while retaining the same agreement law. This matches $\log_2 N-\ell(s)$ on the entire interval. There is no rounding of the worst-case response by typical frequencies.

### Quantum achievability for rational $s$

Here is an explicit version of [spectral tetris](https://arxiv.org/abs/1108.4061) with rational orthonormal columns after a constant enlargement. Take $s=p/q$ in lowest terms and $D_0=Nq$. Fill $D_0$ rows successively to squared norm $s$ using $Np$ unit columns. On the current row insert unit coordinate columns while the remaining budget is at least one. For a remainder $0<\lambda<1$ insert the pair on this row and the next
$$
 \begin{pmatrix} \sqrt{\lambda/2}&\sqrt{\lambda/2}\\
 \sqrt{1-\lambda/2}&-\sqrt{1-\lambda/2}\end{pmatrix}.
$$
The next row receives $2-\lambda\le s$. The last row needs an integer number of columns by total mass. Row inner products vanish. Each row touches a consecutive group of at most seven columns (two incoming, three singletons, two outgoing). Colour columns cyclically modulo $N$. Each colour receives exactly $p$ disjointly supported columns. The colour projections sum to $sI$ on $D_0$.

For rational operation, replace each scalar square root $\sqrt{a/b}$ occurring in the pair by a four by four rational block $A$ with $A^\top A=AA^\top=(a/b)I$. Express $ab$ as four integer squares and use left multiplication by this quaternion divided by $b$. Use the same two blocks in the two columns of the pair, with the indicated sign. Their off-row cross terms cancel and the column-block Gram has diagonal identity. **The different colours of the two column blocks matter**. They need not be orthogonal to each other. Each within-colour set remains orthonormal, and the total is $sI$ in dimension $4Nq$ with rank $4p$ per colour. Theorem 5 and Lemma 6 therefore achieve $\log_2(N/s)$ with rational data. A direct search for four squares terminates. This is a real construction on ordinary coordinates and uses neither complex phases nor an independent reference channel.

For any irrational $s$ the cap follows by rational parameters below it and monotonicity. With arbitrary real initialization even exact equality of the false probabilities follows by the schedule of §29.3 between arbitrarily close rational bracketing parameters. The upper limits agree by continuity. Requiring an irrational exact probability while restricting all finite matrices to rational entries would be inconsistent. Combining these results with §29.2 proves Theorems 3 and 4.

## A boundary of the mechanism

The integer penalty is exactly the gap of $\log_2 s$ over its adjacent-integer chord. At each endpoint it is zero. It is greatest at $s=1/\ln(3/2)$ on this interval by differentiation. If $s$ tends to 1 the diagonal still forces perfect return. Extrapolating the formula from $[2,3]$ all the way to 1 would require a new argument. Indeed a tight sum of $N$ projections cannot have $1<s<N/(N-1)$. Stack their orthonormal frames in $V$ and normalize by $\sqrt s$. The row isometry has Gram projection $P$ with each diagonal block $I_r/s$. Then $I-P$ has rank $Nr-D$ and has an invertible $r$ by $r$ principal block. Therefore $Nr-D\ge r$. This obstruction to the proposed exact tight representation alone does not rule out all limiting devices.

Dropping noncommutativity removes the gain throughout the interior by the commuting converse. Demanding only the individual mean comparison removes it by the one-bit implementation. Demanding the entire comparison column removes it by orthogonality. The separation belongs to a specific late decision problem.
