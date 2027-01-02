# A common cubic response for every physical signing

Let the two parity classes of the binary cube of dimension $r\ge4$ have $M=2^{r-1}$ elements each. Use one qubit per even site, the star $A_j$ of an odd center, $Q_j=\prod_{i\in A_j} Z_i$ and $P_{ij}=-\mathrm i Y_iQ_j$ on edges. The physical operator is
$$
 T_\sigma=\frac{1}{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij},\qquad B_r=\max_{\sigma}\|T_\sigma\|.
$$
The following finite estimate gives $B_r<1.576322$. The odd-dimensional application to the optimized shell uses the [earlier reduction](../../../../../Cover.md).

## 1. Three readings of the same response

Purify any state to $\psi$ and take the real cross Gram matrix $C$ of $Y_i\psi$ and $-\mathrm i Q_j\psi$. It is zero off incidence by commutation, and equals the expectation of $P_{ij}$ on edges. Put
$$
 \beta=\sum_{ij}|C_{ij}|/(M\sqrt r),\quad w_{ij}=\sqrt r |C_{ij}|,\qquad
 X=\begin{pmatrix}0&C\\C^t&0\end{pmatrix}.
$$
Use the symmetric normalized adjacency $S$ with entries $\eta_e/\sqrt r$ where $\eta_e=\operatorname{sgn} C_e$ on edges (either sign at zero). The sign $\eta$ is chosen for the proof. The externally supplied $\sigma$ can be different. For each $\sigma$, $|\langle T_\sigma\rangle|\le\beta$, and maximizing over states recovers $B_r$ by choosing signs.

Write $\tau$ for trace divided by $2M$. In a real eigenbasis of $S$, let $s$ be absolute eigenvalue and $x$ the corresponding diagonal entry of $X$ multiplied by the eigenvalue sign, with positive sign at zero. Use uniform means on eigenindices and edges respectively. Then
$$
 E_s sx=\tau XS=E_e w=\beta,\qquad E_s |x|\le\tau|X|\le1,\qquad
 E_s x^2\le\tau X^2=E_e w^2\le e.
$$
The first absolute inequality follows by expanding each diagonal in an eigenbasis of $X$. The second follows by pairing the two unit lists with an orthogonal polar factor of $C$. Squared diagonal entries cost at most the full squared Frobenius norm.

For clarity, the last estimate is the [weighted rotation argument](../../../../../../../Proof.md). For $L_0=\sum C_{ij}^2>0$ take weights $a_{ij}=C_{ij}^2/L_0$ with marginals $p_i,q_j$. Rotate disjoint coordinate pairs in each cube direction once, in a uniformly random order of directions, with signed tangents of magnitudes $d_{ij}=\sqrt{2a_{ij}/(p_i+q_j)}$ on support and zero elsewhere. Start with the center list scaled by $\sqrt{q_j}$, test against the site list scaled by $\sqrt{p_i}$. Both have norm one. A path reaching a neighbor switches exactly once since no direction repeats. Other endpoints contribute zero. Choose sine signs to align the surviving terms. The switched edge contributes its tangent and cosine, and each other cosine at its endpoints occurs with probability one half. By Jensen and $\log(1+y)\le y$,
$$
 1\ge \sum_{a_{ij}>0}a_{ij}\sqrt{L_0 h_{ij}}\exp(-c_{ij}/2),\quad
 h_{ij}=2p_iq_j/(p_i+q_j),\quad c_{ij}=(\sum_l d_{il}^2+\sum_k d_{kj}^2)/2.
$$
Direct summation gives $E_a c=1$ and $E_a(1/h)\le M$. Taking logarithms and using Jensen twice gives $L_0\le eM$. Zero response is immediate. Keep the slack $\zeta=e-E_e w^2$. It has an information-theoretic lower bound. On the support let $b_{ij}=a_{ij}/(M h_{ij})$, adding a dummy atom of mass $1-\sum b$ and assigning zero mass there to $a$. This is the equally weighted mixture of the row-conditional and column-conditional edge laws with uniform choice of vertex, sending missing rows or columns to the dummy. The log calculation above, before the last Jensen step, gives
$$
 D_{\rm KL}(a\Vert b)=E_a\log(Mh)\le1-\log(E_e w^2),\qquad
 \zeta\ge (E_e w^2)D_{\rm KL}(a\Vert b).
$$
The second bound uses $\log u\le u-1$. Here entropy uses natural logs and the weights are physically specified.

**The additional identity.** Let $n_e$ count negative square products through edge $e$ and $t_e=(1+n_e)/r$. Among length-three walks to a neighbor there are $2r-1$ backtracks and $r-1$ detours around squares. Multiplying by the edge sign therefore gives $\sqrt r\,\eta_e(S^3)_e=3-2t_e$. Hence
$$
 \boxed{z=E_s (s^3-3s)x=\tau X(S^3-3S)=-2E_e t w.}
$$
The last equality would fail if the edge weights and eigenbasis were chosen from different signings. No simultaneous diagonalization was used.

## 2. What the physical star flips additionally force

Choose any real orthogonal $U$ with $\operatorname{tr}U^t C=\|C\|_*$. In the simultaneous Y basis choose phases so that $Q_j$ exchanges $y$ and $y^j$ by flipping the whole star. Write
$$
 u_j(y)=\sum_{i\sim j}U_{ij}y_i,\qquad v_j(y)=\sum_{i\not\sim j}U_{ij}y_i,
 \quad \delta=E_{j,y} (|u_j|-\sqrt{1+v_j^2})^2 ,
$$
where $j$ is uniform and $y$ has Born law $\|\psi(y)\|^2$. Then
$$
 2(1-\tau|X|)=M^{-1}\sum_j\|((U^t Y)_j+\mathrm iQ_j)\psi\|^2\ge\delta.
$$
Indeed the two-point matrix is $vI+uZ+\mathrm i X_{\rm Pauli}$. The first and last terms together scale every vector by $\sqrt{1+v^2}$. Reverse triangle gives the **two-sided** squared difference, for either order of magnitudes, also with an ancilla. Equivalently the two real blocks act as $(b,d)\mapsto((v+u)b-d,b+(v-u)d)$ after a sign choice. This extends the [flat test](../../../../../../../Barrier.md) by using the physical cross Gram polar factor for arbitrary signs. Put $\varepsilon=\tau X^2-E_s x^2\ge0$, the mean squared off-diagonal mass in the chosen basis. These are state-specific losses.

## 3. A dual certificate with a common multiplier

All displayed finite decimals are exact rationals. Use
$$
 (a,b,c,\lambda,d)=(0.80412002,0.128532635,0.056931672,-0.046560674,0.013498905),
$$
$$
 P(s)=0.00531352-0.083514386s^2+0.335775419s^4-0.0580032071s^6+0.00273227398s^8,
$$
$$
 R(t)=0.04015344-0.143785866t-0.010139107t^2+0.297587404t^3.
$$
For $s\ge0,x\in\mathbb R,0\le t\le1,w\ge0$,
$$
 (1+\lambda)s x\le a|x|+b x^2+c(s^3-3s)x+P(s),\qquad
 -2ctw\le\lambda w+d w^2+R(t).
$$
One can minimize the right minus left over the free responses. The tests are $4bP\ge (|(1+\lambda)s-c(s^3-3s)|-a)_+^2$ and $4dR\ge(-\lambda-2ct)_+^2$. [Probe.lean](Probe.lean) proves the original inequalities using interval polynomial expansions, a translated tail and completion of squares. Averaging cancels both $cz$ and $\lambda\beta$ exactly. Thus
$$
 \beta+\tfrac a2\delta+b\varepsilon+(b+d)\zeta\le a+(b+d)e+\tau P(S)+E_e R(t).
$$

## 4. The four-dimensional table

Sample four distinct directions as an unordered set and all remaining bits uniformly. On that face let $A,B,C_8$ be signed rooted returns of lengths 4, 6, 8 using exactly 2, 3, 4 directions respectively. Sum over every root and ordering. Let $Y_8$ count length-eight returns using exactly three directions. Within the face count negative squares at each edge ($n$) and vertex ($d_v$). With falling factorials set
$$
 h=\sum_{edges}(n)_2,\quad j=\sum_{vertices}(d_v)_2-2h,\quad k=\sum_{edges}(n)_3.
$$
The subtraction removes ordered pairs of squares sharing a direction at either endpoint. Use $f=(576-A)/384$, $H=h/192$, $J_f=j/96$, $K=k/192$. In expectation these are probabilities of a negative square, two negative squares at an edge, two on disjoint direction pairs at a vertex, and three at an edge. For example the denominators are $32\cdot3\cdot2$, $16\cdot6$, $32\cdot3\cdot2$.

Write $v=1/r$. The following expressions on a single face yield the indicated global moments **after averaging**.
$$
\begin{aligned}
 m_4&=3-2v-2(1-v)f,\\
 m_6&=15-30v+16v^2-(1-v)((1-2v)(5760-B)/384+12vf),\\
 m_8&=(C_8/384)(1-v)(1-2v)(1-3v)+(Y_8/384)v(1-v)(1-2v)\\
 &\qquad +(63-56f)v^2(1-v)+v^3,\\
 p_1&=v+(1-v)f,\\
 p_2&=v^2+3v(1-v)f+(1-v)(1-2v)H,\\
 p_3&=v^3+7v^2(1-v)f+6v(1-v)(1-2v)H+(1-v)(1-2v)(1-3v)K .
\end{aligned}
$$
Here $E m_l=\tau S^l$ and $E p_i=E_e t^i$. For $q$ distinct directions multiply the rooted face total by $\binom rq/(16\binom4q r^{l/2})$. One direction gives $r$ unnormalized returns per vertex. On a two-cube the even diagonal powers at lengths 4, 6, 8 give 8, 32, 128 for positive squares and 4, 8, 16 for negative ones. Remove the two one-direction returns in each case. This gives the first three formulas. For the last three expand $(1+n)^i$ in falling factorials at a full-cube edge and sample distinct transverse directions.

**Compatibility across overlapping faces.** At each vertex consider the graph on $r$ directions whose edges mark negative squares. Let $p$ be its density, $H_v$ its probability of two marked edges sharing a specified common direction under random distinct labels, and $J_v$ the corresponding disjoint probability. Classifying two ordered edges by intersection and applying mean square to the degrees gives
$$
 r(r-1)p^2=2p+4(r-2)H_v+(r-2)(r-3)J_v,\quad
 (r-1)p^2\le p+(r-2)H_v.
$$
Eliminate $p^2$ and average. Thus $E D\ge0$ for
$$
 D=(1-3v)(H-J_f)+v(f-H).
$$
In fact the slack is a variance. At a vertex $x$, degree $d_i$ of direction $i$ in this graph equals $n_e$ of its incident edge. Its mean is $(r-1)p$ and second moment is $(r-1)(p+(r-2)H_x)$. Substitution gives
$$
 V=E_x\operatorname{Var}_{e\ni x}(t_e)=(1-v)(1-2v)E D.
$$
This is a population variance with divisor $r$. It is important to average here. A single four-face can have negative $D$ at the target $v$.

Let $F$ denote the sum of the polynomials $P,R$ evaluated linearly on the above moments, using $m_2=1$. For **every** face and $0\le v\le1/4$ the certificate gives
$$
 F+0.159722798(1-v)(1-2v)D\le0.38612.
$$
To reproduce it, fix 15 tree signs by vertex switching on 16 vertices. The 17 remaining edge signs are free. [Walk enumeration](faces.py) evaluates each ordering as a character of those signs and sums by the Walsh transform. [Matrix enumeration](independent.py) uses a different tree, powers of direction-restricted matrices and inclusion-exclusion. The two give identical [498 rows with multiplicities](independent.txt). [Rational arithmetic](final.py) expands the corrected cubic in the Bernstein basis $\binom3i (4v)^i(1-4v)^{3-i}$. The largest coefficient is exactly $965298731/2500000000$. [Atlas.lean](Atlas.lean) checks the four inequalities per listed row and the polynomial implication. Averaging now bounds $\tau P(S)+E_eR(t)$ by $0.38612-0.159722798V$.

For an ablation take $(448,1920,4480,0,32,0,19712)$ at $v=0$. The uncorrected value is $0.439360423933\ldots$, above budget. Its correction is $-0.159722798/3$. This proves the need for a further constraint **for these prices**. A face maximizing a local expression need not tile the whole cube.

## 5. Conclusion and the original clock

Since $e<2.718282$ the right side is below $1.57632179861428$. In particular
$$
 g=0.40206001\delta+0.128532635\varepsilon+0.14203154\zeta+0.159722798V,
 \qquad\boxed{\beta+g\le1.576322.}
$$
[Integrated.lean](Integrated.lean) verifies this finite weighted implication, the variance algebra, the real two-point inequality and the squared averaging step. The physical reconstruction, counting-to-moment map and exhaustiveness of the two enumeration programs are written or computational steps outside the Lean kernel.

Use a direct sum $T$ over all external signings and let $J_h=\mathrm{Tr}(T^{2h+2})/\mathrm{Tr}(T^{2h})$. Every eigenstate in every block obeys the bound. In particular $J_h\le B_r^2<2.484791047684$ for **every** $h$, including $h=Mr\lceil\log r\rceil$. More strongly, evaluate all four terms of $g$ on that eigenstate. With the exact joint weights proportional to $|\lambda_{\sigma,l}|^{2h}$,
$$
 J_h+E_h[2(1.576322)g-g^2]\le2.484791047684.
$$
One cannot substitute the mean energy in an even-powered mixed block for its root mean square. The displayed bound uses the eigenstate before taking the joint expectation. It neither samples independent maximizing states for different stars nor exchanges the powered weights with a uniform signing law. The [disjoint-star filter](../Window.md) inherits the same asymptotic upper bound through its earlier two-sided error estimate. The prior removal of the large-$K$ hypothesis is preserved. There is no proof here that $K$ is small.

## 6. Keep the sampled signing in the price

There is a stronger consequence. For any signing $\xi$ define
$$
 D_\xi=0.38612-\tau P(S_\xi)-E_e R(t_\xi)\ge0.159722798V_\xi\ge0.
$$
This depends only on the signing. Given the state, let $U_\xi=D_\xi+0.128532635\varepsilon_\xi$ with off-diagonal mass now computed in an eigenbasis of $S_\xi$. Put $G=0.40206001\delta+0.14203154\zeta$. Take $A=|\langle T_\sigma\rangle|$, reversing all external signs if necessary. This leaves $D_\sigma$ unchanged and permits the same eigenbasis. Set $w'_e=\sqrt r\,\sigma_e C_e$ with that orientation and $m=E_e(-w'_e)_+$. Then $\beta=A+2m$. The aligned proof, retaining all the unused face allowance, gives
$$
 A+2m+G+U_\eta\le B_*,\quad B_*=1.576322 .
$$
For signed $w'$ the edge inequality still holds after adding $\kappa(-w')_+$ to the right side, $\kappa=2c+\lambda=0.067302670$. This follows on the negative half-line from $t\le1$ and $R\ge0$. Both common-moment identities hold with $S_\sigma,t_\sigma,w'$ in place of $S,t,w$. Hence
$$
 A+G+U_\sigma\le B_*+\kappa m.
$$
Multiply the first bound by $\kappa$, the second by 2 and divide by their combined weight. This eliminates the mismatch **exactly**,
$$
 \boxed{ A+G+\frac{\kappa U_\eta+2U_\sigma}{2+\kappa}\le B_* . }
$$
The weighted integration theorem uses a general face allowance and a nonnegative fee, so it covers both estimates. [Lean](Integrated.lean) checks the negative half-line extension and the elimination. This bound allows the entire new penalty in place of $g$ in §5. Dropping the state-dependent terms gives a certificate on **the original signing blocks**,
$$
 \|T_\sigma\|\le B_*-\alpha D_\sigma,\qquad
 J_h\le E_{\sigma\sim\nu_h}(B_*-\alpha D_\sigma)^2,\qquad
 \alpha=2/(2+\kappa).
$$
Here $\nu_h(\sigma)$ is proportional to $\operatorname{Tr}T_\sigma^{2h}$. One need only count closed signed walks of length at most eight and negative squares for the block bound. This is polynomial work in the explicitly supplied cube size, for example via dense integer matrix powers. Computing $\nu_h$ is a separate task. When all cube edges have the same sign, $D_\sigma$ tends to about $5.08\cdot10^{-7}$, so this sign-only certificate by itself cannot get close to the conjectured constant.

## 7. A limit to using only the four losses

Take a product state with Bloch coordinates $(1/\sqrt r,0,\sqrt{1-1/r})$ on every site. Then $C$ is the positive normalized incidence block times $\beta_r=(1-1/r)^{(r-1)/2}$. Consequently $\varepsilon=V=0$ and $\zeta=e-\beta_r^2$. Since $\tau|X|=\beta_r\tau|S|$, the polar identity gives $\delta\le 2(1-\beta_r\tau|S|)$. The [cube spectrum](../../../../../../../Barrier.md) gives $\tau|S|\to\sqrt{2/\pi}$. Therefore
$$
 \limsup g\le0.80412002(1-\sqrt{2/(\pi e)})+0.14203154(e-1/e)
 =0.74880428\ldots < B_*-1/\sqrt e=0.96979134\ldots .
$$
A universal lower bound on $g$ sufficient for the target is false. The product state need not be a power-weighted eigenstate. This obstruction precisely distinguishes the two quantifiers.

## 8. Finite improvement and the full pair shell

The exact rotation cost matters for the transition dimension. In §1 multiply every tangent by $\sqrt\gamma$ for $\gamma>0$. The single switch improves the leading factor by $\sqrt\gamma$. Keep each cosine as $(1+\gamma d_{ij}^2)^{-1/2}$. In the log average over the switched edge and the rotation order, the coefficient of each log cosine is precisely $l_{ij}=(p_i+q_j)/2$. Indeed the switch at that edge contributes $a_{ij}$ and the other switches contribute $(p_i+q_j-2a_{ij})/2$. Sum over all cube edges, including unused edges. Then $\sum l=r$ and $\sum l d^2=1$. The pre-Jensen log inequality and concavity give
$$
 \log(L_0/M)+D_{\rm KL}(a\Vert b)
 \le\sum l_{ij}\log(1+\gamma d_{ij}^2)-\log\gamma
 \le r\log(1+\gamma/r)-\log\gamma.
$$
The derivative of the last expression has the sign of $(r-1)\gamma-r$. At the minimum $\gamma=r/(r-1)$ this yields
$$
 E_e w^2\exp(D_{\rm KL}(a\Vert b))\le e_r=\left(\frac r{r-1}\right)^{r-1}.
$$
In particular $\zeta\ge e-e_r$. The zero-response case needs no KL definition. This proves the rational bound
$$
 B_r\le u_r=0.80412002+0.14203154e_r+0.38612.
$$
The [previous full-shell construction](../../../../../Cover.md) identifies $\sqrt r E_r=B_r$ in either parity of dimension and proves $G_2\le E_r$ and $W_2^2\ge1/C_r$ for
$$
 k=\lfloor(r+2)/4\rfloor,\qquad C_r=13+\frac{(r-1)(r-2)}{k(r-2k)}\le21.
$$
Here $E_r$ is the physical response to uniform incidence, distinct from the rotation cost $e_r$. Thus $r-C_r u_r^2>0$ suffices. The [exact comparisons](margins.txt) use the full rational power. Simpler rounded bounds suffice for the proof.

| Dimension | Valid vector cost ceiling | Amplitude ceiling | Lower bound on $r-C_r B_r^2$ |
|---|---:|---:|---:|
| 51 | $267/13$ | 1.572531 | 0.2113 |
| 52 | $3472/169$ | 1.576322 | 0.9515 |
| at least 53 | 21 | 1.576322 | 0.8193 |

[Threshold.lean](Threshold.lean) checks the crucial finite rotation substitution at 51 using the weaker rounded §5 theorem, and the three numerical comparisons. It follows that
$$
 \boxed{G_2<W_2\quad\text{for every }r\ge51},\qquad
 \liminf_{r\to\infty}\frac{W_2}{\sqrt r\,G_2}\ge\frac1{1.576322\sqrt{21}} .
$$
At 50 the exact sufficient test has negative margin. This does not decide the actual comparison there. The finite gain does not change the limiting amplitude bound.
