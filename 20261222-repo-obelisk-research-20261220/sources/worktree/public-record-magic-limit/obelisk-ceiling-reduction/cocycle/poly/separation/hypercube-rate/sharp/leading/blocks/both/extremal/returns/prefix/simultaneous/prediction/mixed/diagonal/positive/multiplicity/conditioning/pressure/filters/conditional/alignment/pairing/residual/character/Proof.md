# A sharp threshold for extracting one coefficient

The unrestricted leading constant remains open. The theorem below gives an equivalent problem involving one multiset and one ordinary graph, with no maximization over signings or quantum states. It also proves that one multiset at the original length cannot generally stand in for the total, even for this particular family. All logs are natural.

## 1. Three measurements of one rate

Use the [previous odd component](../Rate.md) with $M=2^{r-1}$ and $N=Mr$ incidences, $q=2N$, $D=2^M$. Take $r$ odd and at least 7 for the explicit phase bound. On edge $e=(i,j)$ the real Hermitian Pauli is $P_e=X_i Z^{A_j+e_i}$, with $A_j$ the indicator of the neighbors of center $j$. Write
$$
 T(z)=\frac{\sqrt r}{N}\sum_e z_e P_e,\qquad B=\max_{\sigma\in\{\pm1\}^N}\|T(\sigma)\|,
 \qquad F_t(z)=D^{-1}\operatorname{Tr}T(z)^t=\sum_{|n|=t}c_n z^n .
$$
The coefficients here include the scaling $r^{t/2}$ relative to [the previous convention](../Pruning.md). For $p$ any positive integer put $t=pq$. Define
$$
 R_p=(\mathbb E_\sigma F_t(\sigma))^{1/t},\qquad
 C_p=\max_{|m|=pN} (\max(0,c_{2m}))^{1/t}.
$$
There is a positive coefficient, for example by repeating one edge. Let $\Delta_p=\log(B/C_p)$, $P=\max(p,1600)$. Then
$$
 \boxed{\frac{\log(P/400)}{128P}-\frac{\log(2PN+1)}{2PN}
 \le \Delta_p \le \frac{\log2+1+\log(p+1)}{2p}.}
$$
The lower bound holds even if $C_p$ is enlarged to the largest absolute coefficient root over **all** histograms at degree $t$. One can always replace a negative lower bound by zero. The upper bound above uses a positive all-even coefficient.

Uniformly in $p$ for sufficiently large $r$ this gives
$$
 \Delta_p=\Theta(\log(1+p)/p).
$$
Indeed the subtracted correction divided by the positive term is $64\log(2PN+1)/(N\log(P/400))=O(\log N/N)$ uniformly for $P\ge1600$. The leading term divided by $\log(1+p)/p$ has a positive infimum, since it is positive and tends to $1/128$. In particular **$C_{p(r)}/B\to1$ if and only if $p(r)\to\infty$**. The result concerns a single coefficient. It gives no necessity claim for $R_p$.

Three rates are now equivalent up to $o(1)$ whenever $p\to\infty$, however slowly. They are the optimized scaled norm $B$, the uniform projection $R_p$ and the single coefficient rate $C_p$. The original fixed-length quantity $\max_\sigma F_q(\sigma)^{1/q}$ lies in $[2^{-1/(2r)}B,B]$. The original question and the amplified one therefore have exactly the same limsup.

## 2. Why the signed optimization disappears

Each normalized trace monomial has a fixed dependence $\prod_e\sigma_e^{n_e}$ on the signing. Averaging independent signs projects onto the even sector,
$$
 R_p^t=\sum_{|m|=pN}c_{2m}.
$$
This identity requires no positivity of individual coefficients. Every even trace value is nonnegative. Row and column sign switches preserve it, since a returning word has even degree at each vertex by invertibility of $A$ in the binary field. The connected cube gives $2^{2M-1}$ distinct switches, with the two constant joint choices in the kernel. There are $2^g$ signing classes, $g=N-2M+1$. Keeping just a maximizing class and just one norm-attaining eigenvalue gives
$$
 B^t\le 2^{g+M}R_p^t \le 2^{g+M}\binom{pN+N-1}{N-1} C_p^t .
$$
Use $g+M\le N$ and $\binom{(p+1)N}{N}\le (e(p+1))^N$ for the stated upper loss. In particular $0\le\log(B/R_p)\le(g+M)\log2/t$. This extra factor of $p$ in length pays for exact projection onto the trivial character.

There is also a positive count for the projection. Order the edges once. Let $G$ be their anticommutation graph, so $e=(i,j)$ conflicts with $f=(h,l)$ iff $A_{il}\ne A_{hj}$. Sorting a word $w$ gives sign $s(w)=(-1)^{I_G(w)}$ where only inversions of conflicting letters count. Let $x(w)$ be the parity mask of all $N$ edge counts. Write $a_k(x)=\sum_{|w|=k,x(w)=x}s(w)$. Splitting at the midpoint and reversing the second half gives
$$
 \boxed{(N/\sqrt r)^t R_p^t
 =\sum_{x}a_{pN}(x)^2
 =\sum_{|m|=pN}\sum_{w:\, n(w)=2m}(-1)^{I_G(w)}.}
$$
Indeed if the masks match, the sorted products coincide and the reverse is the inverse. Unequal masks vanish under sign projection regardless of their Pauli endpoints. Thus the only needed graph for the single coefficient is $G$. With $A_G(2m)$ the inner sum, the answer to the unrestricted upper-bound question is exactly the answer to
$$
 \boxed{\limsup_{r\to\infty}\frac{\sqrt r}{N}
 \max_{|m|=pN}\big( A_G(2m)_+\big)^{1/(2pN)}
 \le e^{-1/2}.}
$$
It suffices to choose, for example, $p=\lceil\log r\rceil$. Replacing the positive part by absolute value is equivalent by §3. This is a signed count of shuffles of repeated letters. There is no longer any need to coordinate phases across different histograms. There is still genuine cancellation **inside** each histogram.

## 3. Why a fixed multiplier provably fails

This is the obstruction specific to the response geometry. For any unit vector $v$ put $u_e=\sqrt r |v^*P_e v|$. The [weighted rotation estimate](../Pruning.md) and the product witness imply
$$
 N^{-1}\sum u_e\le B,\quad N^{-1}\sum u_e^2\le e,\quad B\ge e^{-1/2}.
$$
The first inequality takes the signs of the responses. For the last one may take the real product state with one-site means $\langle X\rangle=1/\sqrt r$, $\langle Z\rangle=\sqrt{1-1/r}$ and all positive signs. Then $B\ge(1-1/r)^{(r-1)/2}\ge e^{-1/2}$. No product condition is placed on $v$.

Take independent uniform phases $z_e=e^{i\theta_e}$. For any eigenvalue $\lambda$ of $T(z)$ take a unit right eigenvector. Its scalar expectation is $\lambda$ even when the matrix is nonnormal. Thus $|\lambda|\le B$ and
$$
 |\operatorname{Re}\lambda| \le N^{-1}\sum_e u_e |\cos\theta_e|.
$$
Let $s=N/32$, integral for the stated dimensions. Let $c$ be the $s$th largest absolute cosine. Any $s$ coordinates have normalized response mass at most $\sqrt{e/32}\le B/2$ by Cauchy–Schwarz. Even if that mass is placed at the largest cosines, the rest has weight at most $c$ per unit of response. Hence $|\operatorname{Re}\lambda|/B\le Z=(1+c)/2$.

For any even $T=2PN$,
$$
 \mathbb E Z^T \le
 \sum_{|S|=s}\mathbb E \prod_{e\in S}
 \exp\left[-\frac{T}{2s}(1-|\cos\theta_e|)\right]
 \le \binom Ns(\sqrt{\pi s/T})^s
 \le (20/\sqrt P)^s .
$$
For the first inequality keep the top $s$ and use $\log Z\le Z-1$. For the next, the distance $d$ to $\pi\mathbb Z$ is uniform on $[0,\pi/2]$. Use $1-\cos d=2\sin^2(d/2)\ge2d^2/\pi^2$ and integrate the resulting Gaussian on the positive half-line. The last constant uses $4e\sqrt\pi<20$.

For the complex modulus average over an additional common phase. The eigenvalues rotate together and the joint phase law stays invariant. Since $\mathbb E_\phi |\cos\phi|^T=2^{-T}\binom{T}{T/2}\ge1/(T+1)$,
$$
 \mathbb E_z D^{-1}\sum_j |\lambda_j(z)/B|^T
 \le (T+1)(20/\sqrt P)^s.
$$
Multiplicity is algebraic throughout. Fourier coefficient extraction on the unit torus and the power-mean inequality on the joint phase and uniform eigenvalue law now give, for every histogram $|n|=t\le T$,
$$
 |c_n|^{1/t}/B \le
 (\mathbb E_z D^{-1}\sum_j |\lambda_j(z)/B|^t)^{1/t}
 \le [(T+1)(20/\sqrt P)^s]^{1/T}.
$$
Taking logs gives §1. The enlargement to $P=1600$ at small $p$ is only an integration estimate. The coefficient being bounded is still at degree $2pN$.

**Consequence at the requested length.** Let $\kappa=\log 4/204800$. At $q=2Mr$ any one coefficient has magnitude at most $B^q\exp[-(\kappa-o(1))q]$. Any collection reproducing a fixed positive fraction of the maximizing signed return in magnitude must therefore contain at least $\exp[(\kappa-o(1))q]$ histograms. This applies after the isolated swaps and the Jordan regrouping, which preserve each coefficient. It concerns raw coefficients summed with unit-modulus signs, without reweighting. By [the preceding deletion](../Pruning.md) it holds inside the dense surviving classes as well.

## 4. A necessary response profile for a large coefficient

For any possibly mixed state put $a_e=\sqrt r |\langle P_e\rangle|/(NB)$ and take the convex hull $K$ of these vectors. They are subprobabilities with $\sum a_e^2\le e/(NB^2)$ by convexity. For a histogram frequency $f=n/t$ choose $a^*\in K$ maximizing $\sum_{e:f_e>0}f_e\log a_e$. Compactness and the positive product witness give a finite optimum. Differentiating along the segment to each $a\in K$ gives $\sum_{e:f_e>0} f_e a_e/a_e^*\le1$.

Take the coefficient radii $f_e/a_e^*$ on the support and zero elsewhere. Every eigenvalue has modulus at most $B$ on this torus by the displayed directional inequality. Thus for $c_n\ne0$,
$$
 -\log\sum_{e\in\operatorname{supp} f} a^*_e
 \le \sum_{e:f_e>0} f_e\log(f_e/a_e^*)
 \le \log(B/|c_n|^{1/t})=d .
$$
The first step is log concavity. In particular
$$
 |\operatorname{supp} n|/N\ge B^2 e^{-1-2d}.
$$
So a sequence capturing the rate must occupy at least $(e^{-2}-o(1))N$ labels. It must also approach a mixture of absolute response profiles, since appending the missing probability as a dummy coordinate and applying Pinsker gives $\|f-a^*\|_1\le\sqrt{2d}$. This does not identify the mixture with one pure state. The support inequality alone restricts the final graph test to density at least $e^{-2}-o(1)$, for example $e^{-2}\exp[-(\log2+1+\log(p+1))/p]$ at finite $p$.

## 5. Exact reusable record

The operation here is to read a prefix of length $k=pN$ and then receive any reversed prefix of length $k$ as suffix. The target is its contribution after uniform sign projection, before averaging over words. The response to $z$ is $s(w)s(z)$ if $x(w)=x(z)$, zero otherwise. Taking $z=w$ separates any distinct pairs $(x,s)$. This proves necessity for arbitrary decoders. Updating the parity mask and multiplying by the crossing sign at each step attains it.

For $p\ge2$ all masks of the allowed parity occur with both signs. Write the occupied letters in increasing order, use four letters $aabb$ or $abab$ for a conflicting pair $a,b$, and fill the even remainder with adjacent equal pairs. There is room since $k\ge 2N$ and $N\ge4$. Thus the exact number of continuation classes is $2^N$ and the minimum is $N$ bits. The linear span of profiles has dimension exactly $2^{N-1}$ since distinct masks have disjoint nonzero support and opposite signs are negatives. At $p=1$ the same conclusion holds for this cube. A mask of size at most $N-4$ uses the same argument. Larger admissible masks contain a conflicting pair, since each edge has $2(r-1)(r-2)$ conflicts (choose one crossed incidence and exclude the reverse, by codegree two). Place that pair first and interchange it. This changes only the sign. The lower bound concerns the complete continuation task. It does not assert a space lower bound for computing one moment.

For the graph itself, knowing all labeled all-even coefficients determines each conflict bit. On $a^2 b^2$ the signed shuffle sum is 6 for commuting and 2 for anticommuting letters. Length two is blind. Thus the labeled graph is exactly the record for **all** such coefficient queries on real Pauli involutions, even though one extremum could need less.
