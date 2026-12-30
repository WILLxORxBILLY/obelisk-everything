# 36a · The mean row in a common spinor

[Incidence projection, Report 07](../../structure/planes/README.md#classification-of-the-symmetric-square-constraint) · [Harmonic lift, Report 16](../../support/codes/README.md#3-harmonic-lift-in-every-degree) · [Radial scalar bound, Report 33](../radial/README.md#1-one-common-five-space) · [Parent proof](README.md)

Here $X,Y$ are independent unit simple bivectors with joint radius marks from the same probability law. Put $m=X\cdot Y$, $z=|X\wedge Y|^2$. Suppose
$$
 \mathbb E K(X,Y)\le40/833,\qquad K(X,Y)=m^2+z/3-1/5 .
$$
For example this follows if the expectation of the mean of $g-G$ at cosines $m\pm\sqrt z$ is nonpositive, using the notation of Report 33. The function $g(c)=(c+b)(c-l)_+$ is convex. Average its scalar lower bound there over $c=m+\sqrt z\,Z$ with **uniform** $Z\in[-1,1]$, dominated by the endpoint average. Both $m$ and $m^3+m z-3m/7$ have nonnegative expectations by the harmonic lift. Thus $.833\,\mathbb E K\le.04$.

Let $\psi$ be one uniform unit complex spinor in dimension four, common to both slots. Form $m_\psi=\operatorname{Re}\langle H(X)\psi,H(Y)\psi\rangle$, $h_\psi(X)=\mathbb E_Y m_\psi$. Then
$$
 \boxed{\mathbb E_{X,\psi}h_\psi(X)^2\le(207/500)\mathbb E m < (4/9)\mathbb E m\quad\text{if }\mathbb E m>0.}
$$
If $\mathbb E m=0$, the left side vanishes. No physical sampling or additional state is prescribed here.

## Proof

Take the unit bivector $A=\mathbb E Y/|\mathbb E Y|$ when the mean is nonzero. A need not be simple. On simple X, $H(X)$ anticommutes with single incident coordinate edges in an adapted basis. Its half anticommutator with $H(A)$ is $(A\cdot X)I$ plus the traceless lift, up to sign, of the Hodge dual of $A\wedge X$ by linearity. The latter has trace-normalized squared norm $|A\wedge X|^2$. For a Hermitian matrix B with zero trace the squared Rayleigh quotient against a uniform complex unit vector has expectation $\operatorname{tr}(B^2)/20$. Indeed the squared coordinate weights in an eigenbasis are independent unit exponentials divided by their sum, hence uniform on the simplex with diagonal second moments $1/10$ and off-diagonal $1/20$. Therefore
$$
 \frac{\mathbb E h_\psi^2}{\mathbb E m}
 =\mathbb E_X [(A\cdot X)^2+|A\wedge X|^2/5]
 \le 1/5+\mathbb E_X K(A,X).
$$

For any unit bivector A let $C_A=|A\rangle\langle A|$, $P_A=AA^t$ using the skew matrix in the latter expression. With $L_B$ as in Report 07, $L_{(P_A-I/5)/4}$ is the orthogonal projection of $C_A$ onto the $L_B$ for symmetric B. Indeed $\langle C_A,L_B\rangle=\operatorname{tr}P_A B$ by diagonalizing B, and $\operatorname{tr}P_A=2$. Also, for arbitrary unit bivectors A and B,
$$
 |A\wedge B|^2=1-\operatorname{tr}(P_A P_B)+(A\cdot B)^2 .
$$
For clarity, expand in a basis where $A=\sum_{k=1}^3 a_k e_{2k-1,2k}$. On each double block the paired four-form coefficient is $a_k b_l+a_l b_k$, with $b_k$ the coefficient of B on the kth internal edge. Each B edge between blocks k and l contributes its square times the remaining $a_r^2$. Summing gives the identity. Thus K is $4/3$ times the Gram of the residuals of the projection.

One can remove a second orthogonal subspace. The linear map W taking $A\otimes B$ to $A\wedge B$ has $WW^*=6I$, since a coordinate four-set has six ordered decompositions into two disjoint edges. Also $W(L_B)=0$ by diagonalization. Project away $\operatorname{im}W^*$, which leaves every simple point's residual unchanged. With the factor $4/3$ the new Gram is
$$
 K'(A,B)=K(A,B)-\tfrac29\langle A\wedge A,B\wedge B\rangle .
$$
Here $K'(A,A)=4/5+|A\wedge A|^2/9\le4/5+4/27$ by $\sum a_k^2=1$ and $|A\wedge A|^2=2(1-\sum a_k^4)$. Cauchy–Schwarz against the mean feature of X gives
$$
 1/5+\mathbb E K(A,X)\le 1/5+\sqrt{(4/5+4/27)\,40/833}<207/500 .
$$
This proves the claim. The projection correction matters. Bounding the non-simple norm using K directly would give $0.4444529\ldots$, just above $4/9$.
