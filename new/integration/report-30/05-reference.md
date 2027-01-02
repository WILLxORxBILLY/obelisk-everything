# 30.5 · The same table, two incompatible uses of a carrier

### Theorem 6 · Orbit identification

The hidden optimal Bob tables of Theorem 1, via their unique completions, are **exactly** the 61,440 signed positions of [Quaternionic Descent, COMMON](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c14d74243d2a9e253a36c446c40af64906e4ca6/new/quaternionic-descent/COMMON.md). This is equivariant under signed turns, including ones that move the split. Complete before turning and restrict afterwards. In particular identical hidden optima give identical future signs after arbitrary signed transports. Requiring just one fixed hidden sign after any word on the original eight forces **all** 61,440 classical states. This is a deterministic control task. A game strategy fixed once for all time has no such variable input.

**Proof and prior attribution.** Use the established cubic trace method of Jonah and [Robert et al.](https://arxiv.org/abs/2612.42128) for the **full** configuration. For full signs $b$ set $S_b=\sum_{g\ne0,q(g)=0}b_g J_g$, $P_b=(3I+S_b)/48$. If $e$ equations fail, trace orthogonality and six orderings per line give
$$
 \operatorname{tr}S_b^3=96(1575-2e),\quad
 \operatorname{tr}P_b=\operatorname{tr}P_b^2=1,\quad
 1-\operatorname{tr}P_b^3=(e-315)/576 .
$$
Indeed three nonzero singulars summing to zero necessarily commute. All eigenvalues of $P_b$ are at most one. The left defect is a sum of $\lambda^2(1-\lambda)$, vanishing exactly at a pure projector. At equality all singular expectations are $b_g/3$. The full spectral bound alone is insufficient on the hidden set. There it bounds the signed excess by $14\cdot100^{3/2}/(6\sqrt{15})>600$, even above the line count. The colored-edge obstruction and **unique** completion in §30.1 are essential.

Use the peer bitmap printed in [orbit.py](orbit.py) as a check on the correspondence. It has 315 failures. Conjugation by $(I+J_a)/\sqrt2$ sends the sign at $x$ to the sign at $T_ax$ multiplied by $(-1)^{B(a,x)\eta(a,x)}$. Two such turns translate signs by the character of $a$. Normalize by the least bitmap among the 256 translates. Breadth-first expansion on the original eight gives new normalized counts $1,8,40,100,79,12$. Each character occurs by squares, acts freely, and every normalized table has 315 failures. Thus this one orbit has $240\cdot256$ members, saturating Theorem 1. Repeating with just the 20 charged actors internal to the two halves also gives 240 normalized members and all characters. This second result ensures transitivity **while preserving the split**. These finite orbit checks need no subgroup classification. The stronger claim that every nonempty free-character action of the whole signed group needs this many points belongs to the peer report and uses additional classification input.

Starting at any one hidden test, F18 on the original eight reaches every nonzero singular test (135 by [traversal](data/orbit.json)). Any two full tables differ on some such grade. Pull the test back along a suitable word. Its section correction is common to both and cannot remove their difference. Thus even this one reusable bit forces all 61,440 labels by F15 and F22. A classical device can store a normalized index and eight character bits, or the full index. A quantum device required to answer the same signs **with certainty** needs orthogonal records for every pair, so its dimension is also 61,440. An unknown $P_b$ is different. For a nonzero singular translation its squared overlap with its translate is $1/9$, so no fixed finite number of such copies gives that deterministic readout.

**Sequential consequence.** If an arbitrary one of these labels must also be served sharply on Alice after every write and every common signed transport, and it is supplied independently of the incidence game, her joint price rises to $61440\cdot16(120L)^T$. Use a uniform label for the converse. At one fixed first write the reachable supports for distinct labels are orthogonal by the pulled-back tests. They each have entropy at least four from the game. Undo the write for the lower bound on seed entropy and telescope as before. An initialized label register and its permutation updates attain this simultaneously. The controller and its payload are explicitly present. This does not follow from counting pure states.

### Theorem 7 · Exact frontier when the physical factor itself must resemble the reference

Now fix the actual native projectors on both sides, in the same chart. No alternative readout or result relabeling. Write $P=P_b=vv^\top$ for any one optimal completed reference. On the two 16-spaces allow **any** initial density $\rho$. Let
$$
 F=\operatorname{tr}[(P\otimes I)\rho],\quad
 O=\sum_{g\in H} J_g\otimes J_g,\quad
 p=\tfrac12+\operatorname{tr}(O\rho)/200 .
$$
The score follows by uniform incidence and joint commuting measurements. $F$ is a local overlap constraint on the very factor used in the game. It is not a further released test. For $1/16\le f\le1$, the maximum at $F\ge f$ is exactly
$$
 p_{\max}(f)=\frac12+\frac1{200}\inf_{z>100}\left(z-\frac{f}{\mu(z)}\right).
$$
Here $\mu$ is the **larger eigenvalue of a two by two matrix**. With unit vectors $v_0=(1,0)$, $w_0=(\sqrt5,2)/3$, let $V=v_0v_0^\top$, $W=w_0w_0^\top$, $l_c=(z-c)^{-1}$. Use
$$
 M(z)=l_4 I+\frac{l_{100}-l_4}{16}V+
       \frac{l_{20}-l_4}{8}W+
       \frac{l_{-4}-l_4}{2}(I-V).
$$
For $f\le1/16$ value one is attainable. For $f=1$ the exact score is $1/2+(6+\sqrt{244}/3)/200$, about 0.556. For comparison using the same pure reference on both sides gives $5/9$. Even allowing an arbitrary Bob state on the fixed apparatus cannot approach $14/15$ at purity. This is an operational obstruction to using the optimal pure sign frame as the local half of the winning pair.

**Proof.** The orthonormal Bell vectors $\operatorname{vec}(J_t)/4$ diagonalize $O$ by conjugation with eigenvalues $c(t)$ from §30.4. Multiplicities for $100,20,4,-4,-20$ are $1,10,125,100,20$. Write $U:y\mapsto v\otimes y$. The compression $U^*(zI-O)^{-1}U$ is $\sum_c l_c E_c$ with
$$
 E_c=\frac1{16}\sum_{c(t)=c}J_t P J_t^\top.
$$
Transpose in vectorization contributes at most a cancelling sign. The following small integer certificate is included to make the reduction reproducible. Transitivity by the 20 internal actors suffices to use the single published bitmap for every $P$. On each side the same conjugation preserves $O$. With $R=48P$, $N_c=768 E_c$, $A=N_{20}R$, the [exact matrix checks](orbit.py) give
$$
 \begin{gathered}
 N_{100}=R,\quad N_{20}A=96A,\quad \operatorname{tr}A=2560,\\
 N_{-20}(R,A)=0,\quad N_{-4}R=0,\quad N_{-4}A=384A-8RA .
 \end{gathered}
$$
The spectrum of $N_{20}$ is $96,80^{[4]},16^{[4]},0^{[7]}$ (brackets give multiplicities). These identities can also be checked directly from the [five stored matrices](data/orbit.json). The span of $v,N_{20}v$ therefore reduces all five compressions, using $\sum E_c=I$. On it $E_{100}=V/16$, $E_{20}=W/8$ with squared overlap $2560/(48\cdot96)=5/9$, $E_{-4}=(I-V)/2$, $E_{-20}=0$. This gives the stated matrix. On the complement the top eigenvalue is at most $l_4+(80/768)(l_{20}-l_4)$. Already the Rayleigh quotient at $v$ exceeds this since $(l_{100}-l_4)/(l_{20}-l_4)>6$. Thus the compressed norm is exactly $\mu(z)$.

The inequality $UU^*\le\mu(z)(zI-O)$ follows by conjugation with the inverse square root. Taking expectations proves the upper bound. For a unit top eigenvector $y$ of the compression the normalized vector proportional to $(zI-O)^{-1}Uy$ attains the supporting equality. Its overlap is $\mu(z)^2/(-\mu'(z))$. The top eigenvalue is simple because the off-diagonal entry on the plane is positive. These overlaps vary continuously from $1/16$ as $z$ decreases to 100, to one at infinity, so every intermediate value has an attaining real vector. At the first endpoint use the top Bell state. At the other use the largest eigenvector of $U^*OU$, whose restriction is $10V+2W$ with top eigenvalue $6+\sqrt{244}/3$ and whose complement is smaller by the same estimate. No optimizer search or dimension extrapolation is involved.

This fixed-reader curve also gives attainable simultaneous experiments with the independent return tape. A separately supplied pure frame and a separate winning pair are allowed on larger registers. Theorem 7 addresses the genuinely **same** local factor. Requiring the returned physical factor to be pure after the terminal measurement is another instrument problem.

### Certified crossing of the classical value

There is one threshold $f_*$ for strict advantage over the **free classical answer** score $14/15$. At $f<f_*$ perfect calibration and optimized states with the fixed native measurements do better. At $f>f_*$ they do worse. The frontier is continuous and strictly decreasing above $1/16$ since each interior point has a supporting line of strictly negative slope. The threshold obeys
$$
 0.354280380 < f_* < 0.354280381 .
$$
The [rational certificate](data/crossing.json) uses $z=111.0500893415$ and $111.0500893416$. At the first support the attaining overlap exceeds the left endpoint and $3(z-F/\mu)>260$. At the second the attaining overlap is below the right endpoint and the inequality reverses. [Exact checks](crossing.py) reduce each comparison to signs and rational squares in a quadratic field. Decimal bisection only selects the trial inputs.
