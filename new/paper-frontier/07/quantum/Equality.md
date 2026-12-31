# Q2 · When does the physical preparation pay exactly the spin price?

**Theorem.** Equality $\chi=C$ in [Q1](Spin.md) holds exactly under the following alternatives, independently in each record. They include singular states.

* If all $a$ coincide, all prepared states must coincide, with any common physical realization of that vector.
* Otherwise there is a single density $S$ with all spin means zero, commuting with $Q(u)$ on $V=\operatorname{span}\{a\}$, such that
$$R_a=(I+Q(a))S,\qquad T=(I+Q(b))S.$$
Here $S$ is unique. The span is linear, even if the affine hull misses the origin. The entropy cost can be exact while every physical projection channel fails on that ensemble. See [Q3](Chirality.md).

## Equality without assuming recovery

Omit the record index. Every pair $(R,T)$ has finite relative entropy. Each data-processing loss is nonnegative, so equality requires equality separately. At $a=b$, zero input relative entropy forces $R=T$. When there is any variation, $\|b\|<1$ by strict convexity of the Euclidean ball.

Take $a\ne b$. On the line $A(t)=(1-t)R+tT$ put $c(t)=(1-t)a+tb$. By [Frenkel, Theorem 6, Lemma 8 and Proposition 10](https://arxiv.org/pdf/2208.12194v4#page=9), with trace preserved, equality holds iff
$$\operatorname{tr} A(t)_-=\operatorname{tr}(E A(t))_-=\tfrac12(\|c(t)\|-1)_+ \qquad(t\in\mathbb R).$$
Indeed the relative entropy in nats is the integral of the first quantity against $dt/(|t|(t-1)^2)$. The integrand difference is continuous, nonnegative, zero between 0 and 1, so equality suffices even at singular endpoints. This is a second proof of the data-processing step here. No recovery theorem for general positive maps is needed.

At both unit-sphere intersections $u,v$ the physical pencil gives densities $U,W$ supported on the respective positive eigenspaces. Outside the ball, the projector $P_-=(I-Q(c)/\|c\|)/2$ attains $\max_{0\le P\le I}-\operatorname{tr}(PA)=\operatorname{tr} A_-$. Attainment forces $P_- A_+=0$ and $(I-P_-)A_-=0$ by positivity, hence $[Q(c),A]=0$. The commutator is polynomial in $t$, thus zero on the entire line.

If the endpoints are antipodal, $S=(U+W)/2$ commutes with $Q(u)$, gives both endpoint formulas and has zero means by linearity. Otherwise the axes in their plane are Pauli matrices tensored with an identity. To see this, diagonalize the first axis and identify its positive and negative spaces by the second, perpendicular involution. Thus $U=P_u\otimes S_1$, $W=P_v\otimes S_2$ with rank-one qubit projectors and normalized spectators. Expanding the commutator at the midpoint gives $[P_u,P_v]\otimes(S_2-S_1)=0$. The first factor is nonzero. Therefore $S=I_2/2\otimes S_1$ works for both endpoints and every affine combination. Its means vanish in-plane by the qubit trace, and off-plane by conjugating by an in-plane axis.

For each line $S=(I+Q(b))^{-1}T$, so the same $S$ works for every label, including the members with $a=b$. Conversely these formulas give the claimed means by anticommutation and cyclicity of trace. On each extrapolated line the two spectral projections of $Q(c)$ have equal $S$-weight by balance, and $S$ commutes with them. Hence the negative trace equals $(\|c\|-1)_+/2$, proving sufficiency.

## Accessible information

For these nonconstant equality families the entire set of single-measurement classical experiments coincides with that on the canonical ensemble. On outcome $j$ of a POVM $(M_j)$ the probability is $p_j(1+d_j\cdot a)$ where $p_j=\operatorname{tr}(M_j S)$ and the linear coefficient on $V$ is $p_j d_j$. Positivity for every vector in that unit ball gives $\|d_j\|\le1$ and zero coefficients at zero weight. Also $\sum p_j=1$ and $\sum p_j d_j=0$. Conversely the POVM $p_j(I+Q(d_j))$ realizes these probabilities on either family. This proves equality of experiments with separate choices of measurement, without constructing one channel valid against an entangled reference.

Take equiprobable $\pm r e_i$ on $m$ orthonormal axes. Then $\chi=f(r^2)$ and the **accessible information is exactly $f(r^2)/m$**. In fact the information of that POVM is $\sum_j p_j m^{-1}\sum_i f(r^2d_{ji}^2)$. Superadditivity and monotonicity give the bound, and measuring a single axis attains it. For $r=1$ and five axes the Holevo price is one bit, the best single measurement obtains $1/5$ bit, and each canonical state still has two bits of entropy. Even without equality, measuring one of the supplied axes obtains at least $f(v/k)$ with available record $X$, since some coordinate contributes at least $v/k$ mean-square gain and [06/Z2](../../06/Area.md) applies to its binary outcome in bits.
