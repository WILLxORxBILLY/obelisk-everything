# What the signed sum requires of the surviving words

Let $N=Mr$, $q=2N$, $H=N^{-1}\sum_e\sigma_e P_e$ as in [Rate](Rate.md). Write
$$
 f(z)=\tau\left(N^{-1}\sum_e z_e P_e\right)^q=\sum_{|n|=q} c_n z^n .
$$
Here $n$ is a **full multiplicity vector**, before reduction modulo two. Its coefficient sums over all orders, with their actual crossing signs and the uniform weight $N^{-q}$. Both the short-segment exchange and the prefix anticommutator regrouping preserve every coefficient separately. This follows for the exchange by preservation of the multiset and for the regrouping by the polynomial identity $J_z^q(I)=H_z^q$. An estimate of $\sum_{n\in E}|c_n|$ controls deletion of any selection of these entire classes for every signing. It would not justify selecting arbitrary orders inside one class.

## 1. Odd cycles are necessary for sign disagreement within a multiset

For a prefix-valid order, each letter commutes with the accumulated product when appended. Choose any two colors of the letters. Send new letters of the first color to the left of the whole product and the other letters to its right. This leaves the product unchanged. If each color consists of mutually commuting operators the final product depends only on the multiset. This proof is formalized for arbitrary monoids as `splitValid` and `bipartite` in [Probe.lean](Probe.lean). Thus opposite signs on the same multiset require a nonbipartite anticommutation graph on its support. The condition is necessary. [The exact count](cycles.txt) finds eight nonbipartite returning multisets at length six, all with just one sign among the prefix-valid orders.

In the three-direction incidence order the words
$$
 2,0,7,3,3,7,0,2\qquad\text{and}\qquad3,0,7,2,3,7,0,2
$$
give opposite signs. The cyclic obstruction is the anticommuting triangle $2,7,3$ with the additional conflict $0,7$. Their first four-letter products are opposite by `fourSwap`. Both pass all prefix checks. Append sixteen copies of 0 to reach $q=24$. The initial four letters have no isolated conflict edge. The criterion of the original initial-segment test therefore also retains both. Every incidence sign occurs evenly, making the example independent of the supplied signing.

## 2. A weighted rotation with a quadratic budget

**Theorem.** In one common state let $m_{ij}=|\langle P_{ij}\rangle|$ on the incidence graph. Then
$$
 \boxed{L=\sum_{i\sim j}m_{ij}^2\le e M.}
$$
In fact this only uses two unit-vector lists whose real cross Gram vanishes off the cube edges. For the physical menu use $Y_i\psi$ and $-\mathrm i Q_j\psi$ with $Q_j=Z^{A_j}$ on a purification. Off-edge products commute so the real cross Gram vanishes. On an incidence it equals the signed physical expectation.

Take $L>0$, $w_e=m_e^2/L$ and its side marginals $p_i,s_j$. Restrict logarithms to $w_e>0$. Start the direction matching sweep of [the previous proof](../../Proof.md) with the center list scaled by $\sqrt{s_j}$ and zeroes in the site slots. Project the final site slots against the first list scaled by $\sqrt{p_i}$. Each array has initial or test norm one. Choose the sign of each sine to align the edge and take
$$
 t_e^2=\tan^2\theta_e=2w_e/(p_i+s_j)
$$
with zero on unused edges. Each path switches mutually distinct directions, so an incident source can only contribute via a single switch. For each ordering the sum of aligned projections is at most one. Under a uniform random ordering the central cosine always occurs, and other incident cosines occur with probability one half. By Jensen and $\ln(1+x)\le x$, the expected cosine product for $e$ is at least $\exp(-c_e/2)$ where
$$
 c_e=\tfrac12\left(\sum_{f\ni i}t_f^2+\sum_{f\ni j}t_f^2\right),\qquad
 \sum w_e c_e=1 .
$$
Thus for $h_e=2p_i s_j/(p_i+s_j)$,
$$
 1\ge\sum_e m_e\sqrt{p_i s_j}\,t_e e^{-c_e/2}
   =\sum_e w_e\sqrt{L h_e}\,e^{-c_e/2}.
$$
The reciprocal mean $\sum w_e/h_e$ is half the number of nonempty endpoints on both sides, at most $M$. Take the log and use concavity twice to obtain $0\ge \ln L+\sum w_e\ln h_e-1\ge\ln L-\ln M-1$. This proves the claim. The [Lean proof](Probe.lean) verifies the scalar harmonic budget and weighted sweep implication. The rotation realization is written. This improves the [earlier quadratic bound](../../../../../../../../../../../../../../../../../../README.md) by itself. Section 5 combines it with a signed witness to improve the mean as well.

## 3. Deleting whole families on the actual exponential scale

Even for complex $z$, every eigenvalue of $H_z$ has modulus at most $\sqrt{eM}\|z\|_2/N$, by applying the preceding estimate to a unit right eigenvector and using Cauchy–Schwarz. No normality is needed. The normalized trace of a power is the mean of the eigenvalue powers with algebraic multiplicity. Consequently
$$
 |f(z)|\le\left(\sqrt{e/r}\sqrt{N^{-1}\sum |z_e|^2}\right)^q .
$$
First use radii $|z_e|=\sqrt{N n_e/q}$ and extract a single coefficient by Fourier averaging independent phases. Zero-count variables can be set to zero. With $p_e=n_e/q$, $D(p\Vert u)=\sum p_e\ln(Np_e)$ and $u$ uniform,
$$
 \boxed{|c_n|\le (e/r)^{q/2}\exp[-qD(p\Vert u)/2].}
$$
There are at most $\binom{3N}N\le\exp(3Nh(1/3))$ multiplicity vectors, $h$ the binary entropy in nats. Compare to $G_0=(er)^{-q/2}$. A maximizing signing gives $S_q\ge2^{-M}G_0$ by the product witness and spectral squeeze. For any $a>0$,
$$
 \sum_{D(p\Vert u)\ge a}|c_n|
 \le G_0\exp\{q[1+\tfrac32 h(1/3)-a/2]\}.
$$
In particular $a=4$ gives an exponent below $-0.045$. If $\epsilon$ of the letters occur on a fraction $\delta$ of the menu, the log-sum inequality gives $D(p\Vert u)\ge\epsilon\ln(1/\delta)-\ln 2$ for mass at least $\epsilon$. Consequently **any** sublinear number of distinct labels carrying a fixed positive fraction of the word contributes negligibly. The subset can depend on the word.

There is a sharper small-support result. Fix a set of $m$ edge labels, put all others to zero and average the squared absolute trace over unit phases on that set. Parseval gives a sum of squared coefficients at most $(e m/(rN))^q$. Exactly supported histograms number $\binom{q-1}{m-1}$. Cauchy–Schwarz followed by a sum over the $\binom Nm$ possible sets yields for $\delta=m/N$
$$
 \sum_{|\operatorname{supp} n|=m}|c_n|
 \le G_0 \exp\left(q\left[1+\tfrac12(\ln\delta+h(\delta)+h(\delta/2))\right]\right).
$$
For $0<\delta\le1/12$ the exponent coefficient is increasing and at most $-0.0124327\ldots$. Thus
$$
 \boxed{\sum_{|\operatorname{supp}n|\le N/12}|c_n|
 \le N e^{-0.0124q} G_0.}
$$
[The rational log checks](constants.py) certify both displayed numerical cutoffs.

There is a geometric consequence. A pairwise commuting edge family has at most $2M$ letters. Indeed for any two occupied site rows $i,h$, the indicators $A_{il}$ and $A_{hj}$ must agree for every choice of occupied $(i,j),(h,l)$. If the occupied center sets overlap then both indicators must always be one. Distinct rows share only two neighbors, so each such row has at most two choices. More precisely the union of both rows' choices has size at most two. A row with more than two choices therefore uses centers unique to that row. Rows with two or fewer choices could contribute up to $2M$ on their own. To see the joint bound, split rows into components linked by shared occupied centers. In each component all occupied centers are adjacent in the original graph to every row in it: propagate along a chain using a shared occupied center and the crossed-indicator equality. For a component with at least two rows and two centers, codegree two on both sides bounds both sizes by two. Every component with just one side singleton is a star. Each of these shapes has at most as many occupied edges as total vertices. Sum over components.

Hence the supported anticommutation graph needs **more than $r/24$ colors** on every class retained after deleting small supports. More strongly, removing any fixed fraction below one of the positions still leaves a linear-in-$r$ chromatic number after the entropy deletion. For instance, any half of a retained word uses at least $Ne^{-2(4+\ln 2)}$ labels by the entropy inequality, so requires at least $r e^{-8}/8$ colors. These statements concern surviving multiplicity classes after a controlled signed deletion, not ordinary uniform words.

## 4. The precise reduction

Let $\mathcal D$ be the classes with support greater than $N/12$ and divergence below 4. For every signing
$$
 \left|S_q-\sum_{n\in\mathcal D}c_n\sigma^n\right|
 \le (N e^{-0.0124q}+e^{-0.045q})G_0 .
$$
The removed contribution is exponentially small even relative to the target. Consequently the desired unrestricted limit is equivalent to an upper bound $G_0\exp(o(q))$ on the maximum absolute value of this **signed polynomial on the remaining classes**. The estimate leaves their relative signs and their total unresolved. No coefficientwise positivity is assumed.

## 5. A stricter unrestricted upper bound

Here $B_\sigma=\|\sqrt r H\|$. The quadratic bound interacts with the [earlier signed adjacency test](../../Proof.md) even when the physical state has arbitrary entanglement. Take $u_{ij}=\sqrt r\, m_{ij}$, $\mu=\mathbb E u$ under the uniform edge measure. Then $\mathbb E u^2=L/M\le e$. Let $S$ be the symmetric cube adjacency signed by the signs of the physical responses (choose either sign on zeros) divided by $\sqrt r$. Write $y_{ij}=\sqrt r\,\operatorname{sgn}(\langle P_{ij}\rangle)\,\operatorname{erf}(3S/2)_{ij}$ with those same choices. The earlier proof and its [rechecked scalar estimate](scalar.txt) give
$$
 \mathbb E y\ge 0.6349418,\qquad \mathbb E y^2\le 1,\qquad \mathbb E(uy)\le1.
$$
For $t=0.07733$, $a=1.69674$, use the square
$$
 0\le\mathbb E (u+ty-a)^2\le e+t^2+a^2+2t-2a\mu-2at(0.6349418).
$$
The rational calculation using $e<2.7182818286$ yields $\mu<1.647639$ in [Residual.rmsWitness](Probe.lean). Taking a norm-attaining eigenstate and using the triangle inequality gives
$$
 \boxed{B_\sigma<1.647639,\qquad B_\sigma^2<2.714714274321.}
$$
This improves the earlier $1.64847$ bound. The normalized signed return obeys $q^{-1}\ln S_q< -\tfrac12\ln r + \ln(1.647639)$. Closing the problem requires the asymptotic constant on the right after the logarithmic term to be $-1/2$. The gap is substantial.
