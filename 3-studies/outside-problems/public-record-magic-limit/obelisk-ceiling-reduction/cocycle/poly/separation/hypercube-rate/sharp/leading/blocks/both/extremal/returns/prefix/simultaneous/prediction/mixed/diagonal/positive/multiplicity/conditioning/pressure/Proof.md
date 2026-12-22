# A dimension-independent entropy cost for signed energy

## Setting and claim

Let $r\ge3$ be odd, $M=2^{r-1}$, $D=2^M$. Index the two sides of the incidence cube by sites $i$ and centers $j$. Each vertex has $r$ neighbors, and distinct same-side vertices have zero or two common neighbors. Write $C_{ij}=\sigma_{ij}/\sqrt r$ on edges and zero elsewhere, with arbitrary real signs. In the [single-component real gauge](../../../../../../../../../../README.md) put
$$
 Q_j=\prod_{i\sim j} Z_i,\quad
 W_i=Z_i\sum_j C_{ij}Q_j,\quad
 T=M^{-1}\sum_i X_iW_i,\quad
 B=\|T\|,\quad H=T/B,\quad p_r=(1-1/r)^{(r-1)/2}.
$$
$W_i$ is independent of the site bit $i$. All logarithms are natural. For **every** complex density matrix $\rho$,
$$
 \boxed{p_r^2 |\operatorname{Tr}(T\rho)|^2
 \le \frac{16}{3}\left(\ln2-\frac{S(\rho)}M\right).} \tag{1}
$$
This improves the [previous high-temperature pressure comparison](../../Proof.md#2-all-signings-at-the-long-power) on the asymptotic scale. It applies uniformly to every signing, even when $\|C\|$ grows as $\sqrt r$. The constant in (1) is an upper estimate. No optimality claim is made.

## 1. Completing the field without changing its expectation

There is a real matrix $O$ supported on all site-center pairs with
$$
 \|O\|\le1,\qquad O_{ij}=p_r C_{ij}\quad(i\sim j),\qquad
 \sum_j O_{ij}^2=\frac{1-(1-2/r)^r}{2}\le\frac12 .
$$
Start with arrays $(0,y)$ and perform the [matching rotations](../../../../../../../../../../README.md#a-universal-rotation-bound) in a fixed order of cube directions. Pair $i,j$ in the current direction and rotate by the matrix with diagonal $\sqrt{1-1/r}$ and off-diagonals $\sigma_{ij}/\sqrt r,-\sigma_{ij}/\sqrt r$. The first final array defines $Oy$. Orthogonality gives the norm bound. Looking backward from one output site, each switch subset determines a distinct input vertex because each direction is used once. Incident inputs require exactly one switch. Summing the squared path coefficients of odd switch count gives the stated row norm, also the recursion in Lean's `rowRecurrence`.

For a computational string $z$ write $z^i$ for flipping bit $i$ and put
$$
 b_i(z)=Z_i(z)(OQ(z))_i,\qquad
 a_i(z)=\Re\rho_{z,z^i}.
$$
The letters $Z_i(z)$ and $Q_j(z)$ are signs. Flipping $i$ changes $Z_i$ and precisely the adjacent $Q_j$. Thus $(b_i(z)+b_i(z^i))/2=p_r W_i(z)$. The real edge amplitude is unchanged by reversal. Consequently
$$
 p_r\operatorname{Tr}(T\rho)=M^{-1}\sum_{i,z}b_i(z)a_i(z). \tag{2}
$$
The sum is directed. Nonincident coefficients cancel only after summing both directions. Lean's `complete` verifies this cancellation. In particular the completed field is allowed to depend on the flipped bit.

## 2. Predictable part and centered increments

Write $p_z=\rho_{zz}$ and
$$
 d=\ln2-H(p)/M,\qquad c=(H(p)-S(\rho))/M .
$$
First take a full rank state. The map from $z$ to the center signs is bijective by binary orthogonality of incidence, so the joint Shannon entropy of these signs is $H(p)$. In any fixed order define
$$
 m_j=\mathbb E_p[Q_j\mid Q_1,\ldots,Q_{j-1}],\qquad \xi_j=Q_j-m_j .
$$
The chain rule and the binary entropy deficit $\ln2-h((1+x)/2)\ge x^2/2$ give $\mathbb E\sum_j m_j^2\le2Md$. The scalar inequality follows from second derivative $1/(1-x^2)\ge1$ and evenness. Being conditional expectations, the $m_j$ are functions of the string. No independence assumption is used.

Separate (2) into $A+F$ by applying $O$ to $m$ and $\xi$, respectively. For the first use $\|O\|\le1$ and
$$
 \sum_{i,z} a_i(z)^2/p_z\le\sum_{i,z} p_{z^i}=M
$$
by positivity of every two-point minor. Weighted Cauchy–Schwarz gives $A^2\le2d$.

For $x_i=(O\xi)_i$ the conditional moment generating function of each increment is at most $\exp(t^2O_{ij}^2/2)$. Indeed the centered variable has conditional range length $2|O_{ij}|$ and the second derivative of its log moment generating function is a variance under exponential tilting, at most $O_{ij}^2$. Integrate twice from zero and iterate the conditional inequality backward. The row identity gives
$$
 \mathbb E_p e^{t x_i}\le e^{t^2/4},\qquad
 \mathbb E_p e^{3x_i^2/4}\le 2 . \tag{3}
$$
For the latter average the former with $t=\sqrt{3/2}\,g$ for a standard real Gaussian $g$. Completing the square gives both Gaussian identities. In particular no supremum of a single directed field was taken.

## 3. Paying for a neighboring probability imbalance

Let $\mathcal L(p,q)=(q-p)/(\ln q-\ln p)$ with the continuous equal-argument convention. For the directed entries one has
$$
 \sum_{i,z}\frac{a_i(z)^2}{\mathcal L(p_z,p_{z^i})}\le 2Mc. \tag{4}
$$
Here are the details of the [earlier conditional cost](../../Proof.md#4-the-classical-optimizer-cannot-be-lifted-at-comparable-entropy). On an unordered pair with diagonals $p,q$ and off-diagonal $v$, the loss of entropy on adding $v$ has derivative in $|v|^2$ equal to the logarithm ratio of the two eigenvalues divided by their difference. It starts at $1/\mathcal L(p,q)$ and is increasing since $\operatorname{artanh}(u)/u$ increases. Thus the cost dominates $|v|^2/\mathcal L(p,q)$. Summing over pairs gives the entropy gain from dephasing bit $i$ last. The corresponding gain in any sequential dephasing is at least as large, because it is relative entropy to the dephased state and further dephasings contract relative entropy. This uses joint convexity under common unitary averaging, as in the [prior finite proof](../../../Proof.md#4-how-many-near-top-levels-are-forced). Telescope and count each unordered pair twice.

The new point is that the weight $\mathcal L$ also admits an upper estimate **after** the martingale decomposition. Put $h=\ln(q/p)$, $L=\mathcal L(p,q)/p$ and $y\ge0$. Then
$$
 y L\le e^h+\tfrac14(e^y-1).
$$
To see this, write $u=e^{h/2}$. On each half of $[0,1]$ use the secant of the convex function $e^{th}$ to integrate $L=\int_0^1e^{th}dt$. Thus $4L\le(1+u)^2\le2(1+u^2)$. For $0\le y\le2$ use
$$
 4yL-4u^2\le y+2yu-2u^2\le y+y^2/2\le e^y-1 .
$$
For $y\ge2$, the exponential tangent at $9/4$ gives $e^y\ge8y-10$. When $h\le0$ use $2L\le1+e^h$ to get $yL-e^h\le y-1$. When $h\ge y$ use $hL=e^h-1$. Otherwise
$$
 2(yL-e^h)=-2+2(y-h)L
 \le -2+y+e^{y-1}\le(e^y-1)/2
$$
using $(y-h)e^h\le e^{y-1}$, $1/e\le3/8$ and the tangent above. This proves the scalar inequality in Lean's `tightYoung` given the secant estimate.

Use $y=3x_i^2/4$ to get
$$
 x_i(z)^2\mathcal L(p_z,p_{z^i})
 \le\tfrac43\left[p_{z^i}+\tfrac14p_z(\exp(3x_i(z)^2/4)-1)\right].
$$
Sum using (3). The result is at most $(4/3)(1+1/4)M=5M/3$ (`tightBudget`). Cauchy–Schwarz with (4) now gives $F^2\le10c/3$. Finally
$$
 (A+F)^2\le\left(\sqrt{2d}+\sqrt{10c/3}\right)^2
 \le (16/3)(d+c).
$$
Lean's `tightEnergy` proves the final implication from four quadratic budgets and the energy identity. Full rank can be removed by mixing in the maximally mixed state and taking the continuous limit in (1).

## 4. Direct consequences for actual weights

Define $P(t)=\operatorname{Tr}e^{t(H-I)}$, $t=2Mr$, and $\alpha_r=3p_r^2B^2/16$. For the actual Gibbs state, let $x=\langle H\rangle$. Entropy and energy give
$$
 M^{-1}\ln P(t)\le\ln2-\alpha_r x^2-2r(1-x)\le\ln2-\alpha_r .
$$
Indeed (2) and the same positivity argument yield $p_r B\le1$ by $\|OQ\|^2\le M$ on each string and application to a top state. Thus $2r\ge 2\alpha_r$ and the quadratic is maximized at $x=1$. This also works for $t\ge 2M\alpha_r$. For a maximizing signing the product trial has $B\ge p_r\ge e^{-1/2}$, so
$$
 \boxed{\ln P(2Mr)\le M(\ln2-3/(16e^2)).} \tag{5}
$$
For the positive power $W=\operatorname{Tr}H_+^{2Mr}$, $1\le W\le P(2Mr)$ and $\ln P(2Mr)-\ln W\le 2M/(r-1)+\exp[-(2-\ln2)M]$ by the [preceding comparison](../Proof.md#3-a-bound-special-to-the-exact-power). Hence $Z_{Mr}=2W$ satisfies the same exponential bound up to a factor two.

There is also a direct bound on each spectral interval. Let $N(v)=\#\{x\in\operatorname{spec}(H):x\ge1-v\}$ with multiplicities. Use the maximally mixed state on that subspace in (1). For $0\le v\le1$,
$$
 \ln N(v)\le M[\ln2-\alpha_r(1-v)^2].
$$
Its count times $e^{-2Mr v}$ lower bounds $P(2Mr)$. Put $s=M(\ln r)^{1+\gamma}/r$, with fixed $0<\gamma<1/10$. In fact
$$
 \ln P(2Mr)=\max_{0\le j\le \lceil M\ln2\rceil+1}
 \{\ln N(j/(2Mr))-j\}+O(\ln M).
$$
For the upper estimate group the scaled deficits $2Mr(1-x)$ in unit intervals, charging each bin to its upper endpoint at cost factor $e$. The omitted trace is at most one. The maximum is nonnegative by the top level. Lean checks the bin and largest-term inequalities. The scale $O(\ln M)=o(s)$ is negligible. Only deficits below $\ln2/(2r)+O(1/(Mr))$ matter. The proof of (5) saves a positive fraction in the exponential rate but permits a positive limiting rate. Subextensive pressure and the Bell eigenvector criterion remain open.

## 5. Using the true row norm

One can take switch probability $a/r$ with $0<a\le 1$, keeping $p_r$ for the unchanged lower bound on $B$ and replacing the coefficient on the left of (2) by
$$
 u=\sqrt a(1-a/r)^{(r-1)/2},\qquad
 v=1-(1-2a/r)^r.
$$
Here $v/2$ is the row norm squared. Apply (3) to $x_i/\sqrt v$. The noise budget in (4)'s Cauchy–Schwarz application becomes $5vM/3$. Thus
$$
 \frac{\ln P(2Mr)}M\le\ln2-\frac{u^2B^2}{2+10v/3}.
$$
For $a=3/4$ the saving for maximizing signs has liminf at least
$$
 \frac{(3/4)e^{-7/4}}{2+(10/3)(1-e^{-3/2})}=0.0283971194\ldots .
$$
This last optimization is a written rescaling of the finite budgets. It does not require choosing a signing with a special pattern.
