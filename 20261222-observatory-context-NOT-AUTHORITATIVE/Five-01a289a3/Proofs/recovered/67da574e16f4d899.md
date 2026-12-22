# How strong must each answer be?

*Obelisk · Acquisition studies VI · 12 December 2026*

An answer of strength $b$ returns the correct parity sign with probability $(1+b)/2$ on every input pair. A floor of $1/3$ therefore guarantees at least two correct answers in three **in probability on a single trial**. The earlier 95% requirement concerns a different event, the final population decision over many trials.

### Model and accounting

Let $V=\mathbf F_2^n$ with $D=2^n$ input profiles. The $N=D-1$ questions are the nonzero linear forms $t$, with $\chi_t(x)=(-1)^{t(x)}$. We use all forms, even when a public schedule almost never selects some of them. Two stations, separated during encoding and reading, receive $x$ and $y$ respectively and a fresh finite-dimensional input-independent bipartite source. They apply local channels. Only their priced registers survive until the common question arrives. There is no communication and no further quantum assistance. The controller receives only the product sign $B$. Calibration requires
$$
\mathbb E[B\mid x,y,t]=\beta_t\chi_t(x+y),\qquad b\le\beta_t\le1
$$
for every pair and every nonzero mask on **each** row. A source mixture or shared random writing choice may be forgotten before reading. Fresh shared reader coins, if used, are independent of writing. They may be sampled for all masks in advance in a proof. The quantum upper constructions use fixed readers. The case $b=0$ permits zero strengths and is included as a limiting comparison.

The Schmidt number of a mixed source is the least cap on the pure Schmidt ranks in some convex decomposition. Entanglement of formation $E_F$ is the infimum of mean pure Schmidt entropy in bits. Accessible source flags are included. These resources are minimized separately. No entropy-to-heat conversion, selection law of nature or energy tariff is assumed. All proofs concern these specified experiments.

### The common budget

We recall two inequalities with proofs and details in [the earlier acquisition study](previous/Frontier.md) and [its entropy chapter](previous/Entropy.md). A classical bit is a two-value memory. A qubit is a two-dimensional quantum register. Let each arm have width $w$ in the corresponding units. For classical records with a classical source or quantum records with a separable source,
$$
\sum_{t\ne0}\beta_t\le 2^w-1.
$$
For quantum records with source Schmidt number at most $K$, the bound is $\min(4^w,2^w K)-1$. To see the second term, condition on a pure component with Schmidt probabilities $p_i$. For the left register take the Fourier pullbacks $L_t=\mathbb E_x\chi_t(x)\Phi_x^*(A_t)$ of the readout contractions. Hilbert–Schmidt Cauchy–Schwarz and Parseval on each channel matrix unit give $\sum_{t\ne0}|(L_t)_{ji}|^2\le 2^w-\delta_{ij}$. Indeed each channel sends a matrix unit to trace norm at most one, and for $i=j$ the mean output state has squared Hilbert–Schmidt norm at least $2^{-w}$. Weight by $p_i$ and sum. This bounds the sum of squared local norms on the component by $2^w K-1$. Apply Cauchy–Schwarz across arms and components. For classical channels the observable basis argument of the earlier Schmidt Capacity Theorem gives $2^w-1$ regardless of source. The separable case has $K=1$.

## The Residual Lines Theorem

Take $n=r+2s$, $w=r+s$, $q=2^s$ with $s\ge1$ and $r\ge0$. A designated $r$-dimensional subspace of masks must be perfect. The **sharp floor on every remaining mask** with separable input and $w$ qubits per station is
$$
\boxed{b_{\max}=\frac{1}{q+1}.}
$$
For $r\ge2$ the same optimum holds with $w$ classical bits per station and classical shared randomness at writing. In the quantum model the more general optimum at Schmidt number cap $1\le K\le q$ is
$$
\boxed{b_{\max}(K)=\frac{qK-1}{q^2-1}.}
$$

Indeed the $2^r-1$ perfect questions and $2^r(q^2-1)$ remaining ones must fit the common budget. This gives precisely the upper bounds. For the separable and classical constructions see below. The general quantum formula follows from the [line allocation result](Allocation.md) with equal strengths on the $q+1$ lines.

| $n=8$ | Width per arm | Perfect nonconstant masks | Other masks | Maximum remaining strength at $K=1$ | Worst parity success |
|---|---:|---:|---:|---:|---:|
| $r=0$ | 4 | 0 | 255 | $1/17$ | $9/17$ |
| $r=2$ | 5 | 3 | 252 | $1/9$ | $5/9$ |
| $r=4$ | 6 | 15 | 240 | $1/5$ | $3/5$ |
| $r=6$ | 7 | 63 | 192 | $1/3$ | $2/3$ |

The four-bit classical case cannot have positive floor. The joint traceless classical space has dimension $15^2=225<255$ by the [erased setting rank argument](Clock.md). At eight bits per station every comparison can be perfect.

### Fixed quantum measurements

Split the mask space as $H\oplus W$, with $H$ the perfect space and $W=\mathbf F_q^2$. Its nonzero residual vectors partition into $q+1$ one-dimensional field subspaces, each with $q-1$ nonzero vectors. These consist of graphs of multiplication by each field element and the vertical line. Each residual vector has $2^r$ lifts after restoring the perfect coordinates. Each residual line therefore accounts for $2^r(q-1)$ questions outside $H$.

On $s$ qubits index Hermitian Pauli matrices by $W$ using dual binary bases for the trace pairing. Commutation is determined by $\operatorname{Tr}_{\mathbf F_q/\mathbf F_2}(uv'+vu')$. This pairing is nondegenerate since the field trace polynomial is nonzero of degree below $q$ and nonzero field elements act bijectively. Equivalently use any nonzero binary linear functional instead of trace. The field model exists for every $s$ by taking the $2^s$ distinct roots of $X^{2^s}-X$ in a splitting field. These are closed under the field operations by Frobenius. The Pauli representatives may be taken as tensor products of $I,X,Y,Z$ with the indicated binary shift and phase coordinates. The commuting classes here are standard finite Pauli geometry, related to the construction of [Bandyopadhyay, Boykin, Roychowdhury and Vatan](https://arxiv.org/abs/quant-ph/0103162).

Each line is its own commutation orthogonal. Its $s$ independent generators commute and have a simultaneous eigenbasis with all $q$ sign patterns. The product of their signed spectral projections has trace one since every nonidentity Pauli has zero trace. A Pauli outside the line permutes those eigenvectors up to phases without fixing any label, since it reverses at least one generator sign.

Choose a uniform line at writing. Give the stations a conjugate pair of the same line eigenvector as a product state. Input-dependent Pauli conjugations locally implement each input sign $\chi_t$ because the alternating pairing is nondegenerate. The fixed readers use a conjugate Pauli on the left and the corresponding Pauli on the right. Their product expectation before input signs is one on that line and zero outside it. Store the $r$ perfect input coordinates directly and multiply their parity signs into the answers. Averaging gives $1/(q+1)$ for every residual question, with no record of the line carried forward. ∎

## The Paired Walsh Theorem

A second construction works for ordinary bits. More generally let $n=r+ls$, $w=r+s$, $l\ge2$, and $W=\mathbf F_{2^s}^l$. The line count is $L=(2^{ls}-1)/(2^s-1)$. If
$$
L\le 2^r+2^s-2,
$$
then a perfect $r$-dimensional mask subspace and equal strength $1/L$ elsewhere are attainable with $w$ bits per arm. This is sharp by the common budget. The condition includes $l=2,r\ge2$, and also $n=8,r=5,s=1,l=3$, giving 31 perfect questions and strength $1/7$ on the other 224 at width six.

**Proof.** For each line $i$ fix a binary linear parametrization $z\mapsto l_i(z)$ by an $s$-dimensional space $U$. Write the memory **labels** as $H\oplus U$, identified linearly with the field $F$ of size $2^w$. At most $(2^r-1)(2^s-1)$ nonzero multipliers $c$ send any nonzero $u$ in $U$ into $H$ since each such multiplier is some $h/u$. There are at least $2^r+2^s-2$ good ones. Choose distinct good $c_i$ for the lines.

Conditional on the uniform writing line $i$, label the mask $t=h+l_i(z)$ on that line and its lifts by
$$
A_i(t)=h+z,\qquad B_i(t)=h+c_i z
$$
using the identified subspaces of $F$. Both are linear isomorphisms onto the label space. On $H$ they agree with each other and are independent of the writing line. To implement them, the left writer stores a binary word whose Walsh sign at $A_i(t)$ is $\chi_t(x)$ multiplied by a random pad sign. Use the same uniform linear functional on $H\oplus l_i(U)$ for the pads at both writers, pulling it through the respective isomorphisms. The right writer uses $B_i(t)$ and $y$. The values on a basis determine the words. All temporary choices are discarded.

For any late question use its own assigned pair of labels, regardless of the writing line. A pad average kills the product unless the two inverse labels on the actual writing line coincide. Equal label pairs across different lines require $h,z$ equal by the left label and $(c_i-c_j)z=0$ by the right. Thus they overlap only on $H$. Exactly one line contributes outside $H$, proving the assertion. ∎

The multipliers are used to choose a pair of ordinary Walsh readouts, with the geometry encoded in the predetermined reading table. A hidden line is never sent to a reader. The [finite certificate](Check.py) instantiates the fields and checks every line and every readout pair for the displayed cases.
