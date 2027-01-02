# 174 · The exact Fisher transition of each individual spectrum

[Historical program 04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/programs/04.md) · [Original Riccati argument V3-091](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/unrestricted-threshold.md) · [Independent checks](check.py) · [Lean scalars](Threshold.lean)

## 1. What is forced

Fix a finite Hermitian generator G in dimension at least two. Its extreme eigenvalues are a,b and its **actual** diameter is $\eta=b-a$. Over all orthonormal pairs u,v put
$$
 T=uu^*-vv^*,\qquad X+i[G,X]=T,\quad S=\operatorname{tr}X^2,\quad J=\operatorname{tr}(T^2 X),
 \qquad R_q=\frac{4\|X\|_{\rm op}^2}{S^2},\quad R=\frac{4\|X\|_{\rm op}^2}{S^2+J^2}.
$$
These are the original Fisher overheads. Their symbol T and sum S are local to this section, unrelated to the Finster size and action. Take each maximum over ports with **G held fixed**.

**Theorem.** The following three conditions are equivalent.
1. $\max R=1+\eta^2$.
2. $\max R_q=1+\eta^2$.
3. Every eigenlevel $\theta$ of G satisfies $(\theta-a)(b-\theta)\le2$.

When 3 fails, a single three-level choice beats the endpoint value for **both** measurements. Under 3 and positive diameter, equality holds in either ratio precisely when T has only cross entries between the two endpoint eigenspaces. A scalar G gives equality everywhere. This proves a three-level reduction for the existence of a strict excess at *every* gap. It does not prove the conjectured reduction of the **magnitude** of the maximum to three levels.

Maximizing the product of distances over a whole interval gives $\eta^2/4$, recovering $2\sqrt2$ as the universal threshold. The criterion resolves arbitrarily large gaps when their middle is empty. Under a scalar calibration $G\mapsto sG$ the squared critical scale is $2/\max_\theta(\theta-a)(b-\theta)$, infinite for at most two levels.

## 2. Sufficiency by a spectral constraint on the dual

Center G and put $h=\eta/2$. The new hypothesis is
$$
 0\le F=h^2I-G^2\le2I.
$$
We need both sides. A diameter bound alone gives only the first.

**Port dual, following V3-091.** Write G in $\mathbb Cv\oplus v^\perp$ with lower column k and lower block H. There exists $Z\ge0$ with $Z+Z^2-i[H,Z]=kk^*$. Indeed evolve $\dot Z=kk^*+A^*Z+ZA-Z^2$ from zero for $A=-iH-I/2$. The velocity satisfies $\dot V=(A-Z)^*V+V(A-Z)$ with positive initial value, hence stays positive by congruence. The trace bound $(\operatorname{tr}Z)'\le\|k\|^2-\operatorname{tr}Z$ gives global boundedness and convergence of the increasing trajectory. The velocity tends to the vector field at the limit, necessarily zero. With $Y=Z(I+Z)^{-1}$,
$$
 W=1\oplus Y,\qquad W-i[G,W]=ww^*,\qquad w=(1,-i(I-Y)k).
$$
Multiply the bottom block by $I+Z$ on both sides to check the identity. Let t be the second eigenvalue of W, $0\le t<1$. Duality gives
$$
 w^*Xw=\operatorname{tr}(WT)\le t-1,\qquad w^*w=\operatorname{tr}W.
$$
It remains to prove $\operatorname{tr}W\le (1-t)\sqrt{1+4h^2}$, immediate when $t=0$.

**Key compression.** In the eigenbasis of W, each positive eigenvalue is simple because compression of the identity above to its eigenspace gives a positive scalar times the identity equal to a rank-one compression. The kernel of W reduces G by the same identity. On the positive part, write the descending values $1,t,z_1,\ldots,z_n$, abbreviated $w_i'$ in this paragraph. Rephase to make the entries of w positive. For the following norm test replace G by its negative, leaving F unchanged. Its off-diagonal entries are then $i\sqrt{w_i'w_j'}/(w_i'-w_j')$. In particular its imaginary part is the real skew matrix
$$
 \begin{pmatrix}0&k_0&p^T\\-k_0&0&q^T\\-p&-q&A_0\end{pmatrix},\qquad
 k_0=\frac{\sqrt t}{1-t},\quad p_i=\frac{\sqrt{z_i}}{1-z_i},\quad q_i=\frac{\sqrt{t z_i}}{t-z_i},
 \quad (A_0)_{ij}=\frac{\sqrt{z_i z_j}}{z_i-z_j}\ (i\ne j).
$$
The real part is diagonal. Put $D=h^2-k_0^2$, $s=\sum z_i$. We need
$$
 D\ge L(s)=\frac{2(1+t)s+s^2}{4(1-t)^2}.
$$
If $s=0$ this follows by testing the first coordinate. Otherwise set $P=p^Tq$. Then
$$
 s/\sqrt t\le P=|\operatorname{Re} F_{12}|\le1
$$
since $\|F-I\|\le1$. Testing G on the real unit vector proportional to $(1,1/\sqrt t,0)$ gives $D\ge (1+1/t)s$, as $p_i\ge\sqrt{z_i},q_i\ge\sqrt{z_i/t}$. For $t\le3/7$ this suffices since $L(s)/((1+1/t)s)\le(21/16)(1+1/4)/2<1$ using $s\le\sqrt t$.

Assume now $3/7\le t<1$. Test on $\xi=(1,-\sqrt t,0)/\sqrt{1+t}$. With $d=p-\sqrt t q$, $e=\sqrt t p+q$, the real part of the tail of $G^2\xi$ is
$$
 \frac{-k_0 e+A_0d}{\sqrt{1+t}}.
$$
This follows by multiplying the skew part twice. For $f_i=\sqrt{z_i}$ and $M_i=(1-z_i)(t-z_i)$, the pole cancels exactly in the second term:
$$
 f^T A_0d=(1-t)\sum_{i<j}\frac{z_i z_j(t-z_i z_j)}{M_iM_j}
 \le (1-t)P^2/2.
$$
For the first,
$$
 k_0 f^T e-\frac{1+t}{1-t}s
 =\sum_i\frac{z_i^2(1+t^2-(1+t)z_i)}{(1-t)M_i}
 \ge \sqrt t(P-s/\sqrt t).
$$
Indeed $1+t^2-(1+t)z-(1-t)(1+t-z)=2t(t-z)$. As $\sqrt t\ge1-t$ and $s/\sqrt t\le P\le1$, the last lower bound covers $(1-t)(P^2-s^2/t)/2$. Thus the squared norm of the tail of $F\xi$ is at least
$$
 B(s)=\frac{s}{1+t}\left(\frac{1+t}{1-t}-\frac{1-t}{2t}s\right)^2 .
$$
The bracket is positive. In fact $3(1-t)^2\sqrt t<2t(1+t)$, already strict at $3/7$ after canceling $\sqrt t$, hence B increases on $[0,\sqrt t]$.

Write $c=\xi^*F\xi$. Then $0\le c\le D$ by the first two outputs of G. Since $F^2\le2F$, the squared tail norm is at most $2c-c^2$. But
$$
 B(s)> 2L(s)-L(s)^2\quad (s>0),
$$
because $L(s)^2/s^2\ge(1+t)^2/(4(1-t)^4)>1/t+1/(2(1-t)^2)$. For the strict inequality multiply by $4(1-t)^4$ and compare the increasing left side with the decreasing right side at $3/7$. If $L(s)\ge1$, continuity gives a smaller or equal argument at which L equals one and B exceeds one, impossible by monotonicity. Therefore $L(s)<1$ and $c>L(s)$, proving the required dual estimate.

**Finish.** Both signs of X reach magnitude at least $a_0=1/\sqrt{1+\eta^2}$ by interchanging ports. Hence $S\ge\|X\|^2+a_0^2\ge2a_0\|X\|$ (operator norm). Equality requires $S=2a_0^2$. In the G eigenbasis $S=\sum |T_{ij}|^2/(1+(\theta_i-\theta_j)^2)$ with numerator sum two. Thus T must cross the entire gap. Conversely such T gives X equal to $a_0T$ up to unitary endpoint rephasing, with $J=0$. Equal superpositions of one vector at each endpoint with relative signs plus and minus attain it.

## 3. Necessity, independent check and an admissible witness

The local variation test for contrast is already [Theorem 2a](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/acquisition/coactivity-overhead-bound.md). The new sufficiency makes this local test globally complete. Here is a fresh derivation including the full pair.

Shift the chosen levels to $(0,\eta,x)$, where $y=\eta-x$ and $xy>2$. On these coordinates start from the swap of the first two, zero on the third. Conjugate this symbol by $\exp(\epsilon K)$ with $K=\left(\begin{smallmatrix}0_{2\times2}&-z\\z^*&0\end{smallmatrix}\right)$, $z=(z_1,z_2)^t$. The ordered u,v are the rotated symmetric and antisymmetric superpositions of the endpoints. Write
$$
 k=(1-i\eta)^{-1},\quad q=|k|,\quad A=(1-ix)^{-1},\quad B=(1+iy)^{-1}.
$$
The first-order response column connecting the endpoints to the third level is $(A z_2,B z_1)^t$. The second-order endpoint block has diagonal $-\operatorname{Re}(z_1\bar z_2)$ and upper off-diagonal $-k\|z\|^2/2$, by expanding the conjugation. The positive endpoint eigenvalue q is simple with eigenvector $(k/q,1,0)^t/\sqrt2$. Its branch has quadratic coefficient
$$
 -q\|z\|^2/2-\operatorname{Re}(z_1\bar z_2)+|(\bar k/q)A z_2+B z_1|^2/(2q).
$$
Indeed solving the first-order eigenvector equation gives the tail component by dividing its driving entry by q. The quadratic coefficient of S is $2(|A z_2|^2+|B z_1|^2-q^2\|z\|^2)$, while $J=O(\epsilon^2)$ by the sign symmetry of the third coordinate. Replacing the operator norm by this eigenvalue gives a lower bound for both ratios. After dividing by $1+\eta^2$ its constant term is one, its linear term zero and the quadratic term is
$$
 q^{-2}\left((q^2-|B|^2)|z_1|^2+(q^2-|A|^2)|z_2|^2+
  2\operatorname{Re}\left[z_1\bar z_2((k/q)\bar A B-q)\right]\right).
$$
The cross coefficient in parentheses equals $qxy\bar A B$. Its squared modulus minus the product of diagonal entries is
$q^4 |A B|^2\eta^2xy(xy-2)>0$. This gives a positive direction, proving strict excess for small nonzero amplitudes.

**Four-dimensional control.** With $(0,\eta,\eta/2,0)$ add the scalar $1-3\eta/8$ to make a trace-four generator. For $\eta>2\sqrt2$ its spectrum has two positive and two negative entries. Thus the entire excess side of the original transition has witnesses inside the Finster single-site domain. At $\eta=3$ use $z=((-5+12i)/13,1)^t$ and the rational unitary $(64I+K)(64I-K)^{-1}$, acting trivially on the last coordinate. [Exact replay](check.py) gives a strictly negative determinant for $5(S^2+J^2)I/2-X^2$. Therefore $R>10$. At this same diameter the admissible spectrum $(-1/2,-1/2,5/2,5/2)$ gives maximum exactly ten by §2. No numerical spectral test is involved.

## 4. The cost of triggering this instability in the Finster problem

Use [169](../../resolve26/boost/README.md) with a trace-four shape M and identify $G=M$ in the calibrated experiment (equivalently $G=M-I$). This is a **supplied unit calibration**. For every Clifford ray the generator has two levels, so both maxima remain at baseline even at arbitrarily large radius. W has diameter $2\sqrt2$, D has diameter $\sqrt{10}$, and the 26 moving sites of [167](../../resolve26/rigid/README.md) are still two-level individually. Thus this transition by itself cannot select between the families. A common change of frame conjugates all the ports and generators and preserves all statements.

Write the eigenvalues $(1+r)\pm s,(1-r)\pm t$, with $r\ge1,0\le s\le r+1,0\le t\le r-1$. By §1 strict excess is possible exactly when
$$
 \max\{s(2r-s+t),\,t(2r+s-t)\}>1.
$$
The larger split gives the larger product since $s+t\le 2r$. Thus strict excess requires $\max(s,t)>1/(2r)$, sharp at equal splits whenever $r-1>1/(2r)$. Easily checked large splits need not trigger excess, as the extremal trace-four spectrum $(4,0,0,0)$ illustrates.

**Universal extra self cost.** For every triggering site,
$$
 C(M,M)-\tfrac7{50}d^2-4(1+d)>\frac{863}{5000},\qquad d=\sqrt{\det M}.
$$
Here C is the normalized cost at $7/172$. To verify this, let V be the variance of the four squared eigenvalues. The expansion in 169 gives
$$
 V-4(1+d)\ge\tfrac{16}{25}r^2(s^2+t^2).
$$
Indeed the coefficient for $s^2$ there alone is $2((r+1)^2+r)$. For $t^2$ and $w=r-1>0$ the lower coefficient $2(w^2-w+2/w)$ exceeds $16r^2/25$. Multiply the difference by $25w$ and put $u=w-5/3$ to obtain $34wu^2+(94/3)u^2-6u+80/27>0$. At $w=0$ the split t vanishes. The mean squared eigenvalue $m=1+r^2+(s^2+t^2)/2$ also has $m^2-(2+d)^2\ge(1+r^2)(s^2+t^2)$ since $d\le r^2-1$. Hence the reserve is at least $((43/50)(16/25)+7/50)r^2(s^2+t^2)$, giving the claim. For iid atoms of weights $p_i$ this adds **at least** $(863/5000)\sum_{\rm triggering}p_i^2$ to the diagonal lower bound when all self terms are retained. It gives no diagonal mass for a diffuse component. This is a strict price constraint on the actual matrices, not an assertion that Fisher information is their action.

## 5. What measuring a common frame actually buys

**Calibrated access.** Let $Q=\Gamma(n)$ be the Hermitian Clifford involution of a signed unit direction in the five-axis star of [164](../../resolve26/charged/README.md). Set $G=rQ$ at known radius. For each setting we may prepare a rank-two T and read one calibrated scalar slope $Y=w^*Xw$ for a specified unit direction w. There is no side report of n. Multiple settings on a shared n use conditionally independent preparations. The information assertions below concern the local zero-coupling Fisher model with known common baseline and fresh noise, as in [the historical statistical audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/04.md). A mixed moment of k settings denotes the expectation of their **conditional slope product**. It can be extracted as the mixed derivative at zero of the product of k baseline-centered powers averaged with k separate couplings, if the calibrated per-setting variance derivative is Y. For a common coupling it is the leading order k coefficient of the same product. The resource count is order and number of settings per block. No finite exact estimate from noisy powers is implied.

Set $p=(1+(1+4r^2)^{-1})/2,\ c=1-p$. Direct inversion gives
$$
 X=pT+cQTQ-\frac{ir}{1+4r^2}[Q,T].
$$
Every slope is a polynomial of degree at most two in n. For every setting, all mean-zero directions with covariance $I/5$ give identical average slope at matched r. For hidden n and uninformative baseline the score is the average conditional score. In particular independent resampling cannot distinguish W and D by first-order response at matched radius. At their own radii they have different p.

**A disclosed frame.** Take an orthonormal u,v spanning the positive plane of $\Gamma(a)$ for a unit axis a and set $T=uu^*-vv^*$. The compression of Q to this plane is $(a\cdot n)I$ by anticommutation. Thus the slopes in u and v are opposite with common magnitude $p+c(a\cdot n)^2$. In units of the common scalar Gaussian information multiplier, hidden-frame information per reading is $(p+c/5)^2$ for both designs. For a disclosed frame the conditional informations average, so W minus D equals
$$
 c^2(7\sum_i a_i^4-3)/25.
$$
Indeed the fourth moments are $\sum_i a_i^4/5$ and $(3-2\sum_i a_i^4)/25$ by the parity characters. The information ordering reverses when the same direction calibration changes from a coordinate to a cube diagonal. This is a comparison of chosen experiments, not a change of the variational objective.

**Exact hidden price threshold.** Choose a uniform D sign conditioned on each parity, with probabilities $\pi,1-\pi$ for the two parities. Let $m=2\pi-1$, $r=\sqrt{5/2}$, $n_i=\epsilon_i/\sqrt5$. Using the actual independent kernel in [170](../../resolve26/rays/README.md), the normalized price is
$$
 \mathcal C=\frac{47}{50}+\frac5{16}(1-m^2).
$$
For equal parities only identical signs pay angular cost, giving $10/16$. For opposite parities the five Hamming-one neighbors pay four each, giving $20/16$. The determinant floor is common. Thus the price is **unidentifiable** even from all shared-frame slope moments of orders one and two. Every polynomial of degree below five has the same expectation because the only varying Walsh character is the product of five signs.

Three suffice. Use two positive-plane probes as above with axes $(e_2+e_3)/\sqrt2,(e_4+e_5)/\sqrt2$, reading their u ports. Subtract $7/11$ from each slope to get $\epsilon_2\epsilon_3/11$ and $\epsilon_4\epsilon_5/11$. For the third, take a positive-plane pair for $e_5$ and read $w=(u+i\Gamma_1u)/\sqrt2$. The odd part of the slope is $-\epsilon_1/(11\sqrt2)$ since $\operatorname{Re}\langle\Gamma_1u,Qu\rangle=n_1$. The even part is a constant plus a quadratic. Multiplied by the four remaining signs it has neither constant nor fivefold coefficient. Consequently the centered triple expectation is exactly
$$
 -m/(1331\sqrt2).
$$
This order is minimal for identification through these moments. If readout is restricted to the two eigenports of each T, the commutator term is always zero and **no order** of such moments distinguishes the antipodal parity classes. If instead the three settings draw fresh independent directions, they give zero centered triple for every m.

To represent the price itself by a constant plus a *linear combination* of joint slope moments with arbitrary repeated settings and freely grouped independent frames, six slots are necessary and sufficient. Indeed each group contributes at most an affine function of m, and its linear term vanishes unless at least three slots use that group. The nonzero quadratic price coefficient therefore needs two such groups. Two independent copies of the common triple suffice. This lower bound does not apply to nonlinear decoding of known exact expectations or access to the raw frame label. The two copies enter the variational product independently. There is no replacement of an independent product by a shared frame.

## 6. Cost and verification

The historical [prior-art review](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/04.md) cites Bonifacio's resolvent and the standard optimal Gaussian variance probe. The operator, Rayleigh benchmark and local variation predate this proof. The claimed improvement here is a global criterion for each actual spectrum, not a novelty assertion about those tools. Given a list of n exact levels the test uses two linear scans and constant auxiliary scalar storage. For b-bit rational levels this is $O(n)$ comparisons and products of $O(b)$-bit integers, apart from input and any prior spectral computation. Rational Hermitian input can instead use real algebraic root isolation and exact sign comparison on the characteristic polynomial. An arbitrary closeness to equality precludes a uniform fixed-precision decision. Computing the entire operator response in a supplied eigenbasis requires $n^2$ entries. Realizing the calibrated ports, retaining n as a direction label for a triple (five bits suffice for the 32 signs), supplying the signed Clifford matrices and measuring a derivative are separate costs. The binary sign table by itself supplies no Euclidean radius, generator, clock or detector.

Run from this directory with Python 3, SymPy and Lean 4.36 with Mathlib, assertions enabled.

~~~sh
set -eu
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp check.py Threshold.lean "$w"
(cd "$w" && python3 -B check.py >check.log && lean -j1 Threshold.lean >lean.log)
for f in check.log lean.log levels.csv parity.csv; do cmp "$f" "$w/$f"; done
~~~

[Lean](Threshold.lean) checks scalar cancellation, surplus and threshold inequalities and Hessian signs. [Symbolic checks](check.py) use actual Clifford matrices, exact ordered products and a determinant certificate. The Riccati, matrix and statistical arguments are written proofs. No native operation is assumed to implement the supplied Gaussian measurement.
