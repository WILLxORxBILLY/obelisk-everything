# 28.2 · Three choices cross a computability boundary

## Theorem 4

Keep exactly the two-vertex service of §28.1. There are **three letter choices per destination**, six full commands. Even for real rational density matrices of variable dimension $d\ge16$ with

* every eigenvalue at least $d^{-42}$,
* the same fair origin mean for every letter, and
* noncommuting outputs within each letter,

there is no algorithm separating the following two promises. It need only terminate and be correct on the promises.

| Low | High |
|---|---|
| $D_T\le C\,2^T$ at every horizon for some finite $C$, with an explicit type of exact writer as in Theorem 2 | $D_T\ge 2^{T+(T-1)d^{-180}}$ at every horizon and $R\ge 1+d^{-180}$ |

This is a fixed inverse-polynomial rate gap, not a fixed positive constant. The alphabet threshold for deciding the **one-bit floor** is sharp by Theorem 3. The dimension of the one terminal state is allowed to grow. Every entry of a supplied instance is specified. No part of the output is left for a device to choose.

### External input and kind of reduction

Use Ji, Natarajan, Vidick, Wright and Yuen, [MIP* = RE, v3, Theorem 12.6](https://arxiv.org/html/2001.04383v3). Their map produces finite nonlocal games. In the halting case there is a finite perfect synchronous strategy. In the nonhalting case every finite tensor-product strategy scores at most $1/2$. We use the effective explicit game after expanding its finite description, with the list of losing events on the support of its question distribution. Padding the question and answer sets is harmless. See also [Goldbring and Hart, §§3–4](https://arxiv.org/pdf/2006.05629) on the corresponding tracial obstruction. These are external mathematical inputs. No assertion about a formally verified MIP* proof is made here.

A perfect finite synchronous strategy supplies projective measurements $P_{x,a}$ in a matrix algebra with normalized trace $\tau$ such that
$$
 \sum_a P_{x,a}=I,\qquad \tau(P_{x,a} P_{y,b})=0
$$
on every losing pair of events. To see the reduction, in Schmidt coordinates vectorize a positive matrix $D$ for the bipartite state. Synchronous projective measurements satisfy $P_{x,a}D=D Q_{x,a}^{\mathsf T}$ by zero mismatch. Both sides have squared norm the same marginal, and their inner product equals it. Hence $P_{x,a}$ commutes with $D^2$. Resolve its positive eigenspaces. The probabilities are weighted normalized traces on those blocks and every losing probability is nonnegative in each. Any occupied block suffices. Equivalently use the perfect PCC strategy directly. For soundness we will produce an ordinary bipartite strategy with POVMs. It need not be exactly synchronous.

The reduction makes a **finite list** of full rational rate instances from one game. Halting implies at least one low entry. Nonhalting implies every entry high. This truth-table construction is sufficient for undecidability. For a partial promise solver dovetail all calls. Accept on any low answer and reject after all answer high. An off-promise answer cannot turn a halting game into all high, since at least one call is genuinely low. All calls are on-promise in the nonhalting case. The empty list means reject. No many-one or efficient running time claim is needed.

## 1 · Store the whole game in three reflections

Number all question-answer events by $i=1,\ldots,N$. Let $m=2N+1$. Use formal self-adjoint involutions $S_0,S_1,S_2$ and put $U=S_1S_0$, $V=S_2S_0$. Define the following polynomials, with $x$ a question:
$$
 A=(2I-V^2-(V^*)^2)/4,\qquad
 F_i=(2I+U^{-i}(V+V^*)U^i)/4,\qquad
 L_x=\sum_{i\in x}F_i-I .
$$
For every substitution $0\le A,F_i\le I$. The coefficient absolute sums are at most one for $A,F_i$ and at most $N+1$ for $L_x$. The trace targets are
$$
 \tau(A^2)=1/m,\qquad \tau(A L_x^2 A)=0,\qquad
 \tau(A F_i A F_j)=0\quad\text{for losing }(i,j).
 \tag{1}
$$

**Completeness.** Write $R_i=2P_i-I$ and let $U_0$ be a forward cyclic shift on $m$ locations tensored with the identity on the game space. Use the block diagonal unitary
$$
 V_0=\operatorname{diag}(\mathrm i I,R_1,\ldots,R_N,R_N,\ldots,R_1).
$$
For any unitary $W$ put $S(W)=\left(\begin{smallmatrix}0&W\\W^*&0\end{smallmatrix}\right)$. Choose $S_0=S(I), S_1=S(U_0), S_2=S(V_0)$. Thus $U,V$ have two diagonal blocks, one forward and one adjoint. $A$ is exactly the marker projection at location zero in both. At this marker $F_i$ acts as $P_i$ in both orientations, by the mirrored list. Consequently (1) holds with normalized trace. The marker is a polynomial of the supplied matrices. It is never passed to a decoder. All three symmetries have one common grading. One may double with complex conjugates for real traces, or use the realification of the unitary matrices, replacing $\mathrm i$ by a planar quarter turn.

**Soundness with slack.** Suppose $d\ge\max(16,m)$ and a tracial matrix substitution satisfies (1) to additive $b\le d^{-14}$ for each scalar. A direct sum with any probability weights is allowed. Write $\tau(X)=\operatorname{Tr}K X$, where $K$ commutes with all three signs. Then $t=\tau(A^2)\ge1/(2d)$. Use the unit vector obtained by vectorizing $A\sqrt K/\sqrt t$ and the local effects $F_i$ and $F_j^{\mathsf T}$. The unnormalized list of answers has pair expectations $\tau(A F_i A F_j)/t$, by commutation with $K$. No commutation of $A$ with $F_i$ is required. On either side the norm of the local sum defect applied to the vector is at most $\rho=\sqrt{b/t}\le d^{-6}$.

Correct each question separately. For $T=\sum_{i\in x}F_i$ put $J=\max(I,T)^{-1/2}$ by functional calculus. Use $J F_i J$ and add the positive deficit $I-JTJ$ to one answer. This is a POVM. Both $(I-J)$ and $I-JTJ$ applied to the vector have norm at most $\rho$, by the scalar bounds by $|T-I|$. Against any effect on the other side, sandwiching changes an expectation by at most $2\rho$ (expand once on each side), and the added deficit by at most $\rho$. Correct both players to change any pair probability by at most $6\rho$. Thus for each question pair the total losing probability is at most
$$
 d^2(2db+6d^{-6})<1/2 .
$$
This contradicts the high-loss promise independently of the distribution on questions.

## 2 · Make products observable with a single terminal state

The following construction extends the [twelve-dimensional word obstruction](../capacity/Words.md). Here the number of signs stays three as the game grows, and all the path relations are extracted with quantitative stability.

Expand the polynomials in (1) into words over $0,1,2$, retaining written order. Take a finite prefix-closed list $\mathcal W$ containing those words, the empty word $e$ and the three singletons. Pad by prefixes of $0^{\max(16,m)}$ if needed. Let $d=|\mathcal W|$, $\ell=d-1$ and
$$
 c_e=\frac{100\ell-1}{100\ell+1},\qquad c_w=\frac{20}{100\ell+1}\quad(w\ne e).
$$
Then $\sum c_w^2=1$, $c_e^2>0.9$ and $\min c_w>1/(6d)$. The number of words is polynomial in the explicit game size. There are at most quadratically many event pairs, a bounded number of monomials per expanded pair, and linear length. Free reductions can be omitted.

Consider a compact rational spectrahedron of real symmetric matrices $B,D_0,D_1,D_2$ of order $d$. Here $D_a$ is a signed output matrix, distinct from $D_T$ at horizon $T$. Require

1. $B\pm D_a\succeq0$, $B_{ww}=c_w^2$, $(D_a)_{ww}=0$.
2. $(D_a)_{x,xa}=c_x c_{xa}$ for every written prefix edge.
3. The linear functional $f(w)=B_{w,e}/(c_wc_e)$, extended linearly to the expanded polynomials, satisfies (1) in place of $\tau$.

Any perfect substitution from step 1 gives such a table. Put $U_w$ equal to the ordered product of its reflections, $U_e=I$. Use
$$
 B_{xy}=c_xc_y\tau(U_x U_y^*),\quad
 (D_a)_{xy}=c_xc_y\tau(U_x S_a U_y^*).
$$
Use the realified construction. The one channel is the isometry $v\mapsto\sum_x c_x |x\rangle\otimes U_x v$ followed by tracing its second factor at the stop. It maps $(I+s S_a)K$ to $B+sD_a$. There is no question index other than the single terminal request. In particular two tests in (1) cannot be realized with independently chosen memories.

**Why noncommutation survives.** Each $B_{xy}$ and $(D_a)_{xy}$ has magnitude at most $c_x c_y$ by the two PSD conditions. The empty-to-singleton entry of $[B,D_a]$ is at least $c_e c_a(c_e^2-2(1-c_e^2))$ by isolating the empty summand and using the prefix edge. Thus $[B+D_a,B-D_a]\ne0$ with a margin exceeding $1/(10d)$ in operator norm. This is forced on the whole spectrahedron.

## 3 · Robust extraction from an arbitrary tracial realization

Suppose a table of the finite tracial form of Theorem 1 differs from a spectrahedron point in every signal entry by at most $\eta\le4d^{-40}$. Its mean and signed differences have the same error bound. Dilate its **one** channel with coordinate maps $V_x$ satisfying $\sum_x V_x^*V_x=I$. Write
$$
 Y_x=V_x\sqrt K/c_x,\qquad h=36d^2\eta .
$$
The extracted diagonal means give $|\|Y_x\|_2^2-1|\le h$, and the normalized edge inner products have real part at least $1-h$. Consequently
$$
 \|Y_x S_a-Y_{xa}\|_2\le2\sqrt h,\qquad
 \|Y_w-Y_e U_w\|_2\le2d\sqrt h .
$$
In this argument $U_w$ now denotes the actual product of the extracted signs. No ideal representation relation is assumed. Put $D=Y_e^*Y_e$. Isometry completeness and the trace-norm inequality for differences of squares give
$$
 \left\|K-\sum_w c_w^2 U_w^*D U_w\right\|_1\le 6d\sqrt h .
$$
Here the two Hilbert–Schmidt norms summed in each term are below three. The same average fixes $K$ because every $S_a$ commutes with it. The weight of the empty word gives
$$
 (2c_e^2-1)\|D-K\|_1\le6d\sqrt h,\qquad
 \|D-K\|_1\le8d\sqrt h .
$$
This is the necessary cancellation step. Saturation by itself would leave an arbitrary weight $D$ on the extracted products.

Taking the mean entry against the empty word gives
$$
 |\operatorname{Tr}K U_w-f(w)|\le h+4d\sqrt h+8d\sqrt h
 \le 13d\sqrt h \le 156 d^{-18}\le d^{-16}.
$$
The coefficient sums for $A^2$ and each losing term are at most one. For $A L_x^2 A$ the sum is at most $(N+1)^2\le d^2$. Thus all scalar errors are at most $b=d^{-14}$ and step 1 applies.
## 4 · Rational full-rank data with an explicit gap

Take
$$
 \mu=d^{-40},\qquad q=d^{-46},\qquad \gamma=d^{-180}.
$$
For each spectrahedron point depolarize the signals with weight $\mu$ toward $I/d$. Keep the resulting rational diagonals of the mean and differences and use a mesh $q$ on the off-diagonals of the four real symmetric matrices. List every mesh table in $[-2,2]$ within entrywise distance $q$ of **some** such depolarized point, on those four matrices. This is an effective finite construction by existential real-algebraic feasibility. The continuous variables never reach the output instance. The enumeration may be large. No solution to a game is needed to make this list.

Each signal is within $2q$ entrywise of a depolarized signal. Its eigenvalue floor is at least $\mu/d-2dq\ge d^{-42}$. The signal pair commutator changes from the original by at most $4(\mu+2dq)$ in operator norm, using unit norm bounds for density matrices. Thus every entry on the list meets the hypotheses of Theorem 4.

**Halting.** Take the actual finite table produced in step 2 and round its depolarization. Denote the errors in the four matrices by $\Delta B,\Delta D_a$. They are traceless. Reserve a branch of probability $\mu$. In it use a uniform register of three signs $z$ and the commuting symmetries that read its three coordinates. Conditional on input $s,a$ the distribution is uniform on $z_a=s$. Given $z$, the branch decoder emits
$$
 I/d+\big(\Delta B+\sum_a z_a\Delta D_a\big)/\mu.
$$
These are exact density matrices since the perturbation norm is at most $4dq/\mu\le1/d$. Opposite sign patterns can be paired, so this branch has a common grading. With probability $1-\mu$ use the finite graded witness of step 2. The weights are charged inside the machine. The conditional outputs equal the rounded signals exactly, and Theorem 2 supplies the low writer. This repair is important. Arbitrary small perturbations of a boundary point of the one-bit body need not stay in that body.

**Nonhalting.** If an exact local family has diagnostic $g\le\gamma$, Theorem 1 puts its signals within $\omega_3(\gamma)\le 4d^{-45}$ in trace norm of a finite tracial table. Indeed $u=2\sqrt3\,d^{-90}$, so the assertion holds already for $d\ge16$. The input signals are within $\mu+2q$ entrywise of an undepolarized spectrahedron point. Even allowing an additional $\mu$ in trace norm for local output error, the total entrywise discrepancy is below $4d^{-40}$. Steps 3 and 1 yield a forbidden finite strategy. Thus no such family exists, even at this positive tolerance. The direct entropy telescope of §28.1 proves the finite lower bound. The vanishing-error converse gives $R\ge1+\gamma$. This proves Theorem 4.

## Consequences

1. **The one-bit locus cannot be decided uniformly for three choices.** Even a semidecision accepting all high instances and never accepting a low instance is impossible. Otherwise wait until all members of the finite list accept. This would semidecide nonhalting. This implication makes no claim that membership in the one-bit locus itself is semidecidable.
2. **The exact rate is not uniformly computable.** An error less than $d^{-180}/3$ would decide the promise. Nor can a sound effective family of lower certificates detect every such positive excess. The result concerns the storage exponent of a closed reversible experiment. It is distinct from transmission capacity of a memoryless channel.
3. **No computable horizon for seeing the price.** For faithful data the exact limit agrees with $R$. Even without invoking this, a computable horizon after which the exact normalized log dimension always lay below $1+\gamma/3$ in the low case would decide the promise by taking this horizon or 4, whichever is larger. Each finite instance can be solved. For example compare to $1+\gamma/2$ using integer powers. There is no computable upper bound on the required low-case constant $C$, even one depending on the full rational data and guaranteed only when low, if the bound must be a total algorithm. The construction of a finite low witness does not yield a uniform finite search budget.
4. **No computable auxiliary cutoff even at positive precision.** A total bound guaranteeing, on low instances, a witness of dimension at most the bound, output trace norm error at most $\mu$ and maximum information at most $1+\gamma/3$ would decide the promise. Optimize the uniform diagnostic in the bounded dimension at that tolerance. The compact feasible set is semialgebraic and nonemptiness is decidable. Entropy can be approximated uniformly by polynomials on the eigenvalue interval, e.g. approximate $-x\log_2 x$ on $[0,1]$ by Bernstein polynomials with its computable modulus. Trace polynomial evaluation then reduces the required precision to real algebra. High instances have diagnostic strictly above $1+\gamma$, giving room to separate. This goes beyond excluding a constant bound for a family approaching singular outputs.
5. **Effective direction.** On faithful data $R$ is upper semicomputable by enumerating auxiliary dimensions and taking running upper bounds for the minimum maximum Holevo information at exact output. The faithful correction in [Flow](../capacity/Flow.md) and finite-alphabet continuity justify exact-output infima. Polynomial approximation as above handles the additional universal prior. Thus as an oracle problem on this rational faithful class, evaluating $R$ to arbitrary precision has the Turing degree of the halting problem. A halting oracle decides whether a running upper estimate ever falls below a rational threshold. Conversely a rate oracle decides the finite-list promise above.

An important qualification in item 3 is that the cutoff is a uniform tail guarantee. Particular instances can have immediate witnesses. This proof uses neither a fixed number of output dimensions across all games nor a constant gap independent of dimension. It does not assert that a given fixed noncommuting four-dimensional row has a noncomputable price.
### Every hard instance has parallel price one

For each input on the list the two-origin mean is the same $B$ at every letter. For any prior, writing $m_a$ for its conditional output, data processing through the binary preparation channel for that letter gives
$$
 \chi(p_A,m_a)\le\sum_a p_a D_2(m_a\Vert B)
 \le\sum_a p_a(1-H(S\mid a)).
$$
The [parallel formula](../capacity/Parallel.md) therefore equals exactly one, with the fair conditional origin attaining it. Consequently **even deciding whether the sequential price equals the known parallel price is impossible** on the stated promise. This is the width-first limit with worst joint error tending to zero. Neither fixed-width zero-error optimization nor grouping successive arrival times is used.
