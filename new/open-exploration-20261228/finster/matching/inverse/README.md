# 103 · Every first strict defeat carries a matching

[Compact excess, 72](../../consistency/charge/README.md) · [Minimal witnesses, 91](../../population/correspondence/README.md) · [Uniform cells, 100](../../assembly/panel/README.md) · [Checkpoint 10, Network](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Network.md) · [Information](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12e0a5b9ebb993f1898b7a674d18d72cc6/new/paper-frontier/10/Information.md)

**Theorem.** A strict saving at the unrestricted crossing forces one symmetric coupling of its minimal support that admits a common perfect-matching realization. The coupling satisfies an inverse identity on **all** rows simultaneously. This gives a linear alternative for the original sign, a weighted cut dual and a reciprocal-eigenvalue bound. The compact saving on inclusion-minimal defeating supports of size n is $O(n^{-76/35})$. No strict example or uniform sign certificate over every list is claimed.

## 1. Inverse law and an exact dual

Use [72](../../consistency/charge/README.md). On any list of n actual compact shapes z of normalized squared norm one, trace average $t_z\ge0$ and at most two eigenvalues of either strict sign, use
$$
 K_{ij}=.215\sum r_a^2-.045(\sum r_a)^2-.94t_i^2t_j^2 ,
$$
where the four $r_a$ are the moduli of all product eigenvalues with multiplicity. Let $J=\mathbf1\mathbf1^\top$. The original bound $S+(7/172)T\ge47/2752$ for all admissible populations is equivalent to the following family of **linear** feasibility tests, one on every finite list:
$$
 \exists\,W\in\mathbb R^{n\times n},\qquad \operatorname{tr}W=1,\qquad
 D=\tfrac12(W^\top K+KW)\ge0\quad\text{entrywise}. \tag{1}
$$
Every sublist counts. One W on a given list alone need not test its faces.

For proof the alternative to (1) is a symmetric entrywise nonnegative R with $KR=-I$. Indeed separate $-I$ from the finitely generated cone of all KR with these constraints on R. A separating functional has $\langle W,-I\rangle<0$, $\langle W,KR\rangle=\langle D,R\rangle\ge0$ identically, giving (1) by scaling. Here the pairing sums entrywise products. If R exists put $s=1/\sum R_{ij}$, $Q=sR$, $p=Q\mathbf1$. Invertibility gives $p>0$. Then $Kp=-s\mathbf1$, and **independent draws** of p give $-s<0$. This transfers back to physical laws by 72.

Conversely any strict counterexample has a finite inclusion-minimal defeating list by 91. Minimize over its weights p and write its price $-s<0$. By 91, $Kp=-s\mathbf1$, K is strictly positive on nonzero zero-sum vectors, and $-K^{-1}$ is entrywise nonnegative, strictly so off the diagonal. Thus R exists. For this list
$$
 Q=-sK^{-1}=pp^\top-sG,\qquad G=K^{-1}+pp^\top/s,\qquad
 G\succeq0,\quad \ker G=\mathbb R\mathbf1 . \tag{2}
$$
The last facts follow from the K-orthogonal splitting into p and the zero-sum subspace. Therefore Q has margins p and every nonconstant scalar label has strictly negative covariance between its two positions. Crucially $KQ=-sI$. Conditional on first label i, the law of its partner has price zero against *every other label* and $-s/p_i$ against i. The matched expected excess is $-ns$. Using that dependent price as the original objective would give a spurious factor n.

## 2. Perfect matching with the actual weights

For rational p take even N with $n_i=Np_i$ integers at least two. Make $n_i$ distinct copies of label i. Define a symmetric coupling B on copies with zero diagonal, entries $Q_{ij}/(n_i n_j)$ across labels and $Q_{ii}/(n_i(n_i-1))$ between distinct copies of i. Then $B\mathbf1=\mathbf1/N$ and $B\preceq J/N^2$. Indeed on vectors constant per block the latter assertion is (2). On deviations of zero mean within a block B is a nonpositive multiple of the identity, with no cross terms. Thus $NB$ has degrees one. Every odd subset A of a copies has crossing weight at least $a(N-a)/N$. For $3\le a\le N-3$ this exceeds one, while singletons and their complements have crossing weight exactly one. By Edmonds' perfect matching polytope theorem as used in checkpoint 10, $NB$ is the edge marginal of a random perfect matching. Select a uniform copy and its matched partner. Erasing copy indices recovers Q.

For real p the same conclusion holds exactly with random counts in $\{\lfloor Np_i\rfloor,\lceil Np_i\rceil\}$. Let $q_0=\min_{i\ne j}Q_{ij}>0$ and $\lambda$ the least eigenvalue of $sG$ on $\mathbf1^\perp$. Take an even integer
$$
 N\ge\max\{2/\min p_i,\ 2/((n-2)q_0),\ 2/((n-2)\lambda)\}.
$$
Here $n>2$ by [23](../../joint/rank/README.md). Randomly round $Np$ to counts preserving the sum and coordinate expectations. This follows by perturbing any two fractional entries oppositely to the neighboring endpoints with zero mean change until integral. Write $p'$ for these proportions, $\delta=p'-p$, and set
$$
 E_{ii}=0,\qquad E_{ij}=(\delta_i+\delta_j)/(n-2)\quad(i\ne j).
$$
Then $Q'=Q+E$ is nonnegative with margins $p'$ and mean Q. On $\mathbf1^\perp$ the form of E equals that of $-2\operatorname{diag}(\delta)/(n-2)$, of norm at most $2/(N(n-2))$. Thus Q' is nonpositive on that subspace. Since $Q'-p'p'^\top$ annihilates constants, it is nonpositive everywhere. Apply the copy construction conditional on counts. Only the average coupling is asserted to satisfy the inverse equation. No irrational approximation enters the conclusion.

The odd cuts are substantive. Two disjoint triangles with edge weights $1/2$ have degree one and no common perfect matching. Their component cut has weight zero. Such data also violate the inverse covariance condition on the centered component sign. The proof uses the same matching theorem as the peer obstruction, but the price equation forces the cuts here. The copies carry no interpretation as physical sites.

## 3. A cut bound without copies

For nonempty proper A put $a=p(A)$ and
$$
 d_{ij}=K_{ii}+K_{jj}-2K_{ij}>0,\qquad d_A=\min_{i\in A,j\notin A}d_{ij}.
$$
Then $Q(A,A^c)=a(1-a)+s\mathbf1_A^\top G\mathbf1_A\ge a(1-a)+s/d_A$. Indeed for $x=e_i-e_j$ crossing the cut, $KG\mathbf1_A=\mathbf1_A-\mathbf1 a$ and $GKG=G$. Apply K-Cauchy on the zero-sum vectors $x,G\mathbf1_A$.

Take arbitrary W and D as in (1), dropping its constraints. For any potentials $h_i$ and nonnegative cut weights $\alpha_A$ such that
$$
 D_{ij}+h_i+h_j\ \ge\ \sum_{A:\,|\{i,j\}\cap A|=1}\alpha_A\quad(i\ne j),
 \qquad D_{ii}+2h_i\ge0,
$$
the same defeating list must satisfy
$$
 \boxed{\quad
 s\left(\operatorname{tr}W+2\sum_A\alpha_A/d_A\right)
 \le 2h^\top p-2\sum_A\alpha_A p(A)(1-p(A)).\quad} \tag{3}
$$
Pair the entry bounds with Q and use $KQ=-sI$. In particular a nonpositive right side and a positive coefficient exclude a first defeat. For any even terminal set T one may put weight just on cuts with $|T\cap A|$ odd. The edge constraints are then precisely the cut packing inequalities for the minimum weighted T-join with capacities given by the left side as edge costs. Every T-join pays each such cut at least once by parity. Equation (3) prices each cut by the stronger specific crossing requirement on Q, with no assumption that the original law is itself a join. The terms in (3) share the same p, s and K.

## 4. Harmonic obstruction, including arbitrarily split spectra

Let $P=\operatorname{diag}(p)$ and $L=P^{1/2}(K+sJ)P^{1/2}$. It is PSD of rank $n-1$ with kernel generated by $\sqrt p$. Direct multiplication gives $L^+=P^{-1/2}G P^{-1/2}$ since their product is the orthogonal projection off $\sqrt p$ and both annihilate it. Write $\lambda_1\ge\cdots\ge\lambda_{n-1}>0$ for the positive eigenvalues. Then
$$
 s\sum_{k=1}^{n-1}1/\lambda_k=1-\sum_i Q_{ii}/p_i\le1,
 \qquad
 s\le\frac{\sum_{k>r}\lambda_k}{(n-1-r)^2}\quad(0\le r<n-1). \tag{4}
$$
The first is the trace of (2) after scaling, the second is Cauchy. At $r=0$ this includes $s\le E_p K_{ii}/(n(n-2))$. Each approximate rank bound on the centered Gram yields a saving bound without another probe.

There is also a direct weighted **maximum matching** bound. For any set M of disjoint pairs,
$$
 s\sum_{ij\in M}\frac{p_i^{-1}+p_j^{-1}}{d_{ij}}\le1. \tag{5}
$$
Indeed the normalized vectors proportional to $P^{-1/2}(e_i-e_j)$ are orthonormal and perpendicular to $\sqrt p$. The Rayleigh quotient of L on each is $d_{ij}/(p_i^{-1}+p_j^{-1})$. Its reciprocal is at most the corresponding Rayleigh quotient of $L^+$ by Cauchy, so sum and use (4). This rewards close partners with low probability and disallows charging the same vertex repeatedly.

One can reuse the nearest neighbor for a separate sharper test. K-Cauchy on $e_i-e_j$ and $G e_i$ yields $1\le d_{ij}G_{ii}$. Hence $s\le p_i^2\min_{j\ne i}d_{ij}$ by the diagonal of (2), giving
$$
 s\le\left(\sum_i(\min_{j\ne i}d_{ij})^{-1/2}\right)^{-2}.
$$
This is at least as strong as (5), since $s/(p_i d_{ij})\le p_i$. Replacing the nearest squared distance by the minimum of $x^\top K x$ over all zero-sum x with $x_i=1$ gives $1/G_{ii}$, attained by $G e_i/G_{ii}$. This uses signed affine projection, not an allowed new population.

For an explicit uniform tail use [100 §2](../../assembly/panel/README.md). Its proof requires positivity of $K+sJ$ and the spectral break. For an inclusion-minimal defeating list, traces are positive by (2) and $Kp=-s\mathbf1$. Reweighting by $t_i^2$ gives shape row price $.94-s/(t_i^2 E_p t^2)<.94$. The determinant estimate of [63](../../bridge/adj/README.md) therefore gives the same break. No optimality against additional atoms is needed. For every integer $h\ge16$ take
$$
 r=1818\cdot10^{120}h^{54}+(9000+19380\cdot180\cdot10^{60})h^{70}.
$$
For rational weights replicate each point according to numerator count. The Gram divided by total count has L's nonzero eigenvalues, by compression to normalized block indicators. The trace estimate (2) of 100 and continuity in the weights on this fixed support imply
$$
 s\le\frac{423000}{h^{12}(n-1-r)^2}\quad(r<n-1).
$$
Taking h of order $n^{1/70}$ with $r\le n/2$ gives the announced exponent. The constants are large. The bound is for the compact saving on a **minimal defeating support**, which can be much smaller than a proposed initial saving. It is not a uniform approximation claim for a given population.

## 5. Sharp controls

Take even $n=2k$, $u=1/n^2$, $P_-$ the projection onto the k within-couple differences, and
$$
 H=I-J/n-(1-u)P_-,\qquad K=H-sJ,\qquad
 s=1/[n(k-1+k/u)] .
$$
For uniform p, $Q=J/n^2-s(I-J/n+(1/u-1)P_-)$ has zero diagonal, positive off-diagonal and $KQ=-sI$. The reciprocal bound is exact. All proper principal blocks are PSD. Indeed L has the displayed positive spectrum on centered vectors and $G_{ii}=p_i^2/s$, so any mass-one vector missing i differs from p by a zero-sum vector costing at least $p_i^2/G_{ii}=s$ by the Cauchy argument of §3. Zero-sum vectors already cost nonnegatively. The pair distances are $2u$ within couples, so (5) gives $u/(nk)$. The diagonal bound divided by the true saving is $(n^2+1)^2/(4n^2)$. These are **abstract** sharp controls. No claim is made that these Gram matrices are physical shapes. The separate W and demicube controls deliberately shift the target as in 91. At the actual crossing neither has a strict saving.

[Ledger](spectra.csv) · [Rational checks](check.py) · [Independent reader](replay.py) · [Primary log](check.log) · [Replay log](replay.log) · [Lean scalar controls](Pressure.lean) · [Dependencies](lean.log). The matrix and matching arguments are written proofs. The scripts test their finite controls.
