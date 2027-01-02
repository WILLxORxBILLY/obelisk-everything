# A second bound for arbitrary signs with small adjacency norm

Write $S_{ij}=\sigma_{ij}/\sqrt r$ on edges and zero elsewhere. Put $L=\|S\|_{op}\ge1$, and let $\beta\ge0$ be the signed physical amplitude, after flipping the state if needed. Let $m$ be the same unsigned mean as in [the flat proof](Proof.md). Then, with $c=4\log 2$,
$$
 \boxed{\beta\le \frac{m+\sqrt{c((1+c)L^2-m^2)}}{1+c}.}
$$
This holds for arbitrary signs and odd $r$. It improves the elementary $L$ ceiling for $r>1$. It can be intersected with the earlier 1.60576 ceiling. It is useful near $L=1$.

**Orbit estimate.** Keep the same $Y$-basis distribution $p$ and currents as in the flat proof. Put $H=S^Ty$. On a pair $y,y^j$, $H_j$ changes sign. Write $t$ for the difference of the two probabilities divided by their sum, using zero on null pairs. The absolute contribution of the pair to the current weighted by $H_j$ is at most the pair probability times $|H_j|\sqrt{1-t^2}$. Thus
$$
 \beta\le\mathbb E |H_j|\sqrt{1-t^2},\qquad
 \beta^2\le L^2(1-\mathbb E t^2).
$$
The expectations sample a uniform center and $p$. The second inequality uses the deterministic bound $\|S^Ty\|^2\le ML^2$.

**One entropy in two coordinate systems.** Set $D=M\log 2-\mathcal H(p)$ in nats. The star flips form a binary basis. In those coordinates $t$ up to sign is the conditional bias given every other bit. Conditioning on more coordinates reduces entropy, so the chain rule gives
$$
 D/M\le \mathbb E d(t)\le(\log 2)\mathbb E t^2,
 \quad d(t)=\tfrac12((1+t)\log(1+t)+(1-t)\log(1-t)).
$$
Indeed $d(t)=\sum_{k\ge1} t^{2k}/(2k(2k-1))$ by integration for $|t|<1$ and monotone limits at the endpoints. Hence $t^2/2\le d(t)\le (\log 2)t^2$.

Return to ordinary site coordinates. Generate $y$ sequentially with its given conditional biases $b_i$ given preceding sites. Construct $x$ by flipping the more probable value at each site with probability $|b_i|/(1+|b_i|)$ and leaving the less probable value alone, with independent fresh coins. Given the joint past, $x_i$ is fair. Hence $x$ is uniform. Conditional on the entire $y$, the mismatch probability $q_i$ is the stated flip probability on the majority value and zero otherwise. Therefore
$$
 \mathbb E\sum_i q_i^2=\sum_i\mathbb E\frac{b_i^2}{2(1+|b_i|)}
 \le\sum_i\mathbb E d(b_i)=D.
$$
Take $z=\operatorname{sgn}(S^Ty)$ with arbitrary tie breaking. Pointwise,
$\|S^Ty\|_1-\|S^Tx\|_1\le (Sz)^T(y-x)$.
Taking the conditional expectation over $x$ first bounds this by $2L\sqrt M\|q\|_2$. The unsigned mean $m$ is the uniform expected absolute star sum after normalization, independent of signs. We conclude
$$
 \beta\le m+2L\sqrt{D/M}\le m+\sqrt{c(L^2-\beta^2)}.
$$
The larger quadratic root gives the stated formula when $\beta\ge m$, and it exceeds $m$ since $L\ge1$.

**All squares negative.** This is exactly the condition $L=1$. The normalized columns have unit norm, so $L=1$ forces orthogonality by trace. Distinct columns with a common neighbor have exactly two. Their dot product vanishes precisely when the corresponding four-cycle has negative sign. Such signings exist in every dimension by giving direction $i$ at vertex $v$ the sign $(-1)^{\sum_{k<i}v_k}$, which is independent of $v_i$. Around each square the higher-index sign changes once across parallel edges and the lower-index sign stays fixed.

For $L\to1$, the resulting limsup is at most
$$
 \frac{\sqrt{2/\pi}+\sqrt{4\log 2\,(1+4\log 2-2/\pi)}}{1+4\log 2}
 =0.9931035022\ldots.
$$
In particular the Gram optimum 1 at full frustration is unattainable even in the limit. The Gram value follows by taking one vector list orthonormal and the other the columns of $S$. The argument also applies to sequences with $L=1+o(1)$, with no uniformity assumption on their signs.
