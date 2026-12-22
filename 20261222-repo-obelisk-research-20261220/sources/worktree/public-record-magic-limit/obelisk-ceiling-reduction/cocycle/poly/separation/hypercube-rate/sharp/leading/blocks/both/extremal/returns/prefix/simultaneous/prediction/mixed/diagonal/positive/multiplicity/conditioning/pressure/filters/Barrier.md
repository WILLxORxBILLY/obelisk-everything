# A degree barrier and a cancellation requirement on the actual signed cube

Throughout, $r\ge3$ is odd, $M=2^{r-1}$, $D=2^M$, $N=Mr$. The site–center incidence matrix $A$ of one cube satisfies $A^tA=AA^t=I$ over the binary field. Write $Q_j=Z^{A_j}$ for a column star,
$$
 P_{ij}=X_i Z^{A_j+e_i}=-iY_iQ_j,\quad
 K=\sum_{i\sim j}\sigma_{ij}P_{ij},\quad H=K/\lambda,\quad\lambda=\|K\|.
$$
Here $Y$ is the usual complex Hermitian Pauli. Global Z pairs the spectrum. All signs are allowed. Logarithms are natural and traces are unnormalized.

## 1. The exact cancellation before the next step

A word has two endpoint parity masks $a,b$ recording the odd sites and the odd centers. Up to phase its Pauli label is $Y^a Z^{Ab}$ or, in real coordinates, $R_{ab}=X^aZ^{a+Ab}$. All $D^2$ labels are distinct by invertibility. The identity occurs just at $(0,0)$. Expand $K^k$ in the real coordinates. To multiply by $K$ use $(KK^k+K^kK)/2$. For a step $(i,j)$ the two exponents are
$$
 c=a\cdot(A_j+e_i),\qquad d=e_i\cdot(a+Ab).
$$
Only $c=d$ survives and the multiplier is $\sigma_{ij}(-1)^c$. The destination toggles $a_i,b_j$. This deletion is valid after combining orders. Applying it separately to an arbitrary fixed word would be invalid. [All 32 three-direction representatives](engine_test.py) give the same matrices under left, right and averaged multiplication through degree six.

For any real polynomial $q$ of degree at most $d$, write $q(K)=\sum f_{ab} R_{ab}$ and $f$ for its signed coefficient array. Three equal definitions of the positive filter trace are
$$
 \sum_{x\in\operatorname{spec} K} q(x)^2
 =D\sum_{a,b} f_{ab}^2
 =\sum_{j,k}q_jq_k\operatorname{Tr} K^{j+k}.
$$
The center expression has already combined all interfering paths at each endpoint. Its support has $|a|,|b|\le d$.

## 2. A lower-tail estimate for every complex pure state

Define the probability $\pi(a,b)=|\langle\psi,R_{ab}\psi\rangle|^2/D$ for a unit vector. Parseval gives total mass one. Write $W=|a|+|b|$. Then for $0\le z\le1$,
$$
 \boxed{\mathbb E_\pi z^W\le ((1+z^2)/2)^{M/2}.}
$$

Indeed vectorize the projector as $\psi\otimes\bar\psi$. The orthonormal Bell basis is the vectorization of $R_{ab}/\sqrt D$. Conjugation by $Z_i$ has eigenvalue $(-1)^{a_i}$ in that basis. Conjugation by $Y^{A_j}$ has eigenvalue $(-1)^{b_j}$ by binary orthogonality. These are commuting measurements on the two copies with joint law $\pi$. In one copy the two lists anticommute precisely across incident edges.

Fix one coordinate matching. After deleting that coordinate, both sides are labeled by $(r-1)$-bit strings, and incidence means equality or distance one. Split matching labels by parity. Within either half all cross pairs with different labels commute and each matched pair anticommutes. Thus each half supplies $m=M/2$ ordinary Pauli pairs. To see this directly, simultaneously diagonalize the first list. The second list permutes the joint sign spaces by independent flips. Transport a basis of the all-plus space to every other space with the commuting flips. This realizes the tensor product with an untouched multiplicity space. The realizations for the two halves may differ.

For the number $W_h$ of negative outcomes in one half and $u=(1-z)/(1+z)$, expanding the Bell factors gives
$$
 \mathbb E z^{W_h}
 =((1+z)/2)^{2m}\sum_{S}u^{\ell(S)} |\operatorname{Tr}(\rho_h S)|^2.
$$
Here $S$ runs through the $m$-qubit Paulis, $\rho_h$ is the reduced state in this realization, and $\ell$ counts one for each X or Z and two for Y. The conjugate second copy cancels all phases. Replace $\ell$ by support size for an upper bound. Select whole sites independently with probability $u$. Conditional on the selected set $J$, the sum of squared coefficients supported there is $2^{|J|}\operatorname{Tr}\rho_J^2\le2^{|J|}$. Averaging gives $(1+u)^m$ and hence $\mathbb E z^{W_h}\le((1+z)/2)^m$. Apply Cauchy–Schwarz to the two halves with argument $z^2$. This step allows arbitrary dependence between them.

For $z=e^{-t}$ use $\cosh t\le e^{t^2/2}$ by the series. Then
$$
 \pi(W\le2d)\le\exp\{2td-Mt/2+Mt^2/4\}.
$$
For $d\le M/4$ take $t=1-4d/M$. The resulting exponent is $-(M/2-2d)^2/M$.

## 3. The filter cannot concentrate sooner

Take a unit top eigenvector of $H$ and $|q(1)|\ge1$. Pairing $q(H)$ with its projector and using Cauchy–Schwarz on the support in §1 gives
$$
 1\le\pi(W\le2d)\operatorname{Tr}q(H)^2,\qquad
 \boxed{\ln\operatorname{Tr}q(H)^2\ge (M/2-2d)_+^2/M.}
$$
This is a statement about each actual signing. No eigenvalue density hypothesis enters. More generally let $f\ge0$ throughout $[-1,1]$, $f(1)\ge1$, $\deg f\le2d$. Then $f(x)=q(x)^2+(1-x^2)b(x)^2$ with degrees at most $d,d-1$. The same lower bound holds on $\ln\operatorname{Tr} f(H)$.

Here is a proof of the factorization. For actual degree $l$, multiply $f((z+z^{-1})/2)$ by $z^l$. Its nonzero roots occur in reciprocal and conjugate pairs. Unit circle roots have even order by nonnegativity as a function of angle. Take all inside roots and half the circle roots respecting conjugation. The resulting real polynomial $g$ has degree $l$. Matching roots and evaluating at a nonzero value on the circle shows $f(\cos\theta)=|g(e^{i\theta})|^2$ after positive rescaling. Multiply $g$ by $e^{-id\theta}$ there. Frequencies are between $-d$ and $d$, so the real part is $q(\cos\theta)$ and the imaginary part is $\sin\theta\,b(\cos\theta)$ by the elementary angle recurrences.

Consequently a trace $\le e^s$ needs total degree at least $M/2-\sqrt{Ms}-1$. This leaves open the optimal degree for cube signings. Positivity only on a discrete set of eigenvalues does not justify the factorization.

## 4. How much cancellation is unavoidable?

Let $f(x)=\sum c_jx^j$ be as above with $R=\operatorname{Tr}f(H)=e^{o(M)}$. Define $U_j$ to be $D$ times the number of ordered length-$j$ words returning to zero endpoint parities. Let
$$
 A_f=\sum_j |c_j|U_j/\lambda^j,\qquad
 L_f=\sum_j |c_j|\operatorname{Tr}H^j.
$$
Odd terms vanish. $A_f\ge L_f\ge R$. The first reduction includes order signs and supplied edge signs. For flat signs it is purely the Pauli order. The second reduction is across polynomial coefficients.

For even $j$, averaging $(x^tAy)^j$ over two independent uniform sign vectors gives $U_j/D$ by parity. The all-plus term alone implies $U_j\ge N^j/D$. Put $b=N/\lambda\ge \sqrt r\,p_r$ by the [matching rotation bound](../../../../../../../../../../../README.md#a-universal-rotation-bound), $p_r=(1-1/r)^{(r-1)/2}$. Fix $0<\eta<1/2$ and take $n$ the largest even integer at most $(1/2-\eta)M$. Truncate $f(x)+f(-x)$ at $n$. Its uniform error on $[-1,1]$ is at most $E=2DA_f b^{-n}$. Adding $E$ preserves nonnegativity and the top constraint. The resulting trace is at most $2R+2DE$. Section 3 forces it to be at least $e^{\eta^2 M}$. Thus
$$
 \boxed{\liminf_{r\to\infty}\frac{\ln(A_f/R)}{M\ln r}\ge\frac14.}
$$
In particular, a successful filter must carry a very large absolute return mass even if it uses high-degree coefficients of tiny magnitude.

The loss from **Pauli returns alone** has a precise rate at each even order $j/M\to c>0$ on maximizing signings. Since $D^{-1}N^j\le U_j\le DN^j$ and $\lambda^j\le\operatorname{Tr}K^j\le D\lambda^j$, the matching upper and product lower bounds $M\sqrt r\,p_r\le\lambda\le M\sqrt r/p_r$ give
$$
 \frac{\ln(U_j/\operatorname{Tr}K^j)}{M\ln r}\longrightarrow c/2.
$$
This rate alone loses the order-$M$ term containing the unknown energy constant.

If also $\max_{[-1,1]} f\le e^{O(M)}$, the $1/4$ lower bound even holds for $\ln(A_f/L_f)/(M\ln r)$. To verify this, the even coefficient tail beyond $n$ has sum at most $DA_f b^{-n}$. The low part has sup norm at most $e^{O(M)}+DA_f b^{-n}$, using the even average. A degree-$n$ polynomial of sup norm $C$ has coefficient sum at most $2(n+1)3^n C$ by cosine orthogonality and the Chebyshev recurrence. Hence $L_f\le e^{O(M)}(1+A_f b^{-n})$. Apply the preceding lower bound and let $\eta$ decrease to zero. This extra sup norm premise holds for the filters constructed in [the quadrature proof](Quadrature.md).

## 5. At the actual power the unsigned side is asymptotically exact

Let $j>0$ be even and $b_0=2M-1$. The number of unsigned endpoint returns has the following two-sided bound, without any spectral calculation:
$$
 1\le\frac{D U_j}{4N^j}\le (1+e^{-2j/b_0})^{b_0}.
$$
To prove it, label all $2M$ cube vertices with signs. For a labeling $s$, let $c(s)$ count disagreeing edges and $m(s)=1-2c(s)/N$. The middle quantity is $\tfrac14\sum_s |m(s)|^j$. Four labelings contribute one each to the sum, by connectedness and bipartiteness. For an upper bound use
$$
 |m(s)|^j\le e^{-2jc(s)/N}+e^{-2j(N-c(s))/N}.
$$
Exchanging all signs on one side makes the two sums equal. Take an arbitrary spanning tree and send it through a uniform cube automorphism. By edge transitivity its expected disagreement count is $b_0 c(s)/N$. Convexity bounds the first exponential by the average of $e^{-2jc_{\rm tree}(s)/b_0}$. For each fixed tree, a root sign and any list of disagreement bits on its edges specify exactly one labeling. Summing over labelings gives $2(1+e^{-2j/b_0})^{b_0}$ as claimed. No independence of the cube edges is used.

At $j=2Mr$ the log error in this estimate is between zero and $b_0e^{-2j/b_0}<2^r e^{-2r}=o(1)$. Put $Z=\operatorname{Tr}H^j$ and $B=\lambda/(M\sqrt r)$. The exact signed cancellation exponent is therefore
$$
 \boxed{
 \ln\frac{U_j}{\operatorname{Tr}K^j}
 = Mr\ln r-2Mr\ln B-M\ln2+\ln4-\ln Z+o(1).
 }
$$
In this formula $2\le Z\le D$ and the error is uniform in the signing. Thus on maximizing signings the unrestricted $1/e$ assertion is equivalent to
$$
 \liminf_{r\to\infty}
 \frac{\ln(U_{2Mr}/\operatorname{Tr}K^{2Mr})-Mr\ln r}{Mr}\ge1.
$$
Indeed the expression differs from $-2\ln B$ by $O(1/r)$ and the product trial gives the matching limsup bound of one. This locates the unresolved term one order below the leading logarithm. The identity does not improve the known upper bound on $B$ by itself.

At $r=5$, [exact enumeration](tree.py) via the grouped star histogram gives an excess above the four-labeling contribution of $1.68438\cdot10^{-8}$ at length 160. The universal tree upper bound is about 0.001020 there. The [receipt](tree.txt) gives rounded values. The checker additionally verifies the weaker rational majorant using $e^{-x}\le1/(1+x)$ and checks the length-160 excess is below $10^{-7}$ with exact integers.
