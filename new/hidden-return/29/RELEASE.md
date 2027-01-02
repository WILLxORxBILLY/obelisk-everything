# 29.5 · The experiment

Use the no-vertex, single-write charged law of [Integration 29](https://github.com/WILLxORxBILLY/obelisk-everything/tree/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29). The supplied cases are all ordered pairs $(u,v)$ of occupied odd grades. Write $x=u+v$. A question supplies a second such difference $z$. Supply a nondegenerate alternating comparison $B$ on a binary $2r$-space, a refinement $q$, $s=2^r\ge8$, $N=s^2$, and $\sum_x(-1)^{q(x)}=\sigma s$. Put
$$
 A=q^{-1}(1),\quad a=|A|=(N-\sigma s)/2,\quad
 \chi_i(x)=(-1)^{B(i,x)},\quad K(x)=a^{-1}\sum_{i\in A}\chi_i(x).
$$
At $d=x+z$, write $m=(1+K(d))/2$. The three outcomes are return, other agreement and disagreement with probabilities
$$
                       p,\quad m-p,\quad 1-m,\qquad p=K(d)^2 .
$$
The charged chart has $s=16,\sigma=+1$. Since $q(i+d)=q(i)+q(d)+B(i,d)$, shifting the signed sum gives $K(0)=1$ and $K(d)=-\sigma(-1)^{q(d)}/(s-\sigma)$ otherwise. Every nonzero difference has $a-N/4$ ordered witnesses by expanding the autocorrelation of the odd indicator. Thus $c=(s-\sigma)^{-2}$ is the false return probability. The uniform average defines a response law. It supplies no stored comparison index.

Between questions simultaneous odd turns on both endpoints are legal. They preserve $q$ and permute both charge classes. Additional acts will be explicitly named. Each new answer must have the stated law **conditional on every positive transcript** and current actual input, including when the question depends on the preceding outcomes. Equality questions can be repeated with no intervening change. All lower bounds on size here still hold with false return merely capped by $c$.

<!-- page -->

## 29.6 · Who tells the device which release this is?

Pay for the entire persistent memory across cuts. Allow arbitrary preparation, fixed unitaries for the reversible turns and quantum instruments for each release. Arbitrary mixed or complex devices and private discarded work are allowed. In the classical comparison allow an arbitrary finite probability register, stochastic updates and terminal randomization. A public result goes out. It cannot reappear as a private controller input for free. No external source can be queried again. Subsequent commands can depend on released answers, but being told which command was chosen does not include the transcript.

* **Staged** means a different instrument may be addressed on each use. A two-stage solution can pass to a smaller space after use one. The outer scheduler supplies the distinction. A device emitting the answers as a joint batch would also know its position in the batch.
* **Same reader** means the first and second return effects for each question are identical on the common paid space. The lower bound even allows different post-measurement operations. A finite internal flag is included in the dimension. No timing, question numbering or side input distinguishes the two effects.

Here are the exact minima for the common turns, for all $s\ge8$.

| Contract | Quantum, plus | Quantum, minus | Classical |
|---|---:|---:|---:|
| One answer | $a$ | $a$ | $N$ |
| Two staged | $N-1$ | $N$ | $N$ |
| Two, same reader | $N$ | $N$ | $N$ |
| Three or more, either interface | $N$ | $N$ | $N$ |

These are mathematical memory dimensions. One write from a common blank can use a different reversible encoder per write command in all upper bounds. The instruments are open. Protecting each discharged environment would change the bill. In particular 255 and 256 both require eight binary digits as raw dimensions. The single missing dimension measures an exact obstruction, not a whole saved qubit.

<!-- page -->

## 29.7 · From a residual collision to a dimension bound

The following argument works for **any** finite set of $M$ histories. For each distinct pair suppose there is a common continuation, possibly chosen for just that pair, giving an event certain at one and of probability at most $\alpha$ at the other. The event pulls back to an effect $F$ at the original cut. Certainty on $\rho_i$ implies that $F$ fixes its support. Therefore $\rho_i\preceq F$ and $\operatorname{tr}\rho_i\rho_j\le\alpha$. With $S=\sum_i\rho_i$,
$$
 D\ \ge\ \frac{(\operatorname{tr} S)^2}{\operatorname{tr} S^2}
 \ \ge\ \frac{M}{1+(M-1)\alpha}.
$$
If $(M-1)^2\alpha<1$, then $D\ge M$. This is the elementary trace or Welch bound. Its application requires neither a single test working for all pairs nor a prior distribution. A conjunction of $h$ returns gives $\alpha=c^h$ by conditioning. No independence of unobserved random variables is inferred.

For $M=N$, one release gives $D\ge a$. At two, the minus case forces $N$. For plus, $N(N-1)c^2-1<1$, since $(N-1)^2c^2=(s+1)^2/(s-1)^2$ and $s\ge8$. More explicitly $N(N-1)c^2=s^2(s+1)/(s-1)^3$ decreases from $576/343$. Thus $D\ge N-1$. At three, $(N-1)^2c^3<1$ for both signs.

Classically, fewer than $N$ points give a dependence among the $N$ probability columns. Split its two signs into equal convex mixtures on disjoint sets. Testing any label in one set against the two mixtures bounds its mixture weight by $c$. Each set would have at least $1/c$ labels, impossible since $2(s-1)^2>N$. Storing the difference suffices even with a deterministic start, arbitrary many releases and common turns.

<!-- page -->

## 29.8 · A second bank made from the other charge

On the odd bank write $u_x=(\chi_i(x))_{i\in A}/\sqrt a$. Write $Z_x$ for the diagonal signs. On either bank let $C_{ij}=B(i,j)$ as ordinary zeros and ones. On the odd bank the degree is $a-N/4$. In fact for every odd $d$ exactly that many ordered charged pairs have sum $d$, and on the bank $q(i+j)=B(i,j)$. Thus for a late query $z$, with $P_z$ projection on $u_z$, the effects
$$
 P_z,\quad M_z-P_z,\quad I-M_z,\qquad
 M_z=(I+Z_z C Z_z/(a-N/4))/2
$$
are positive, have the required means and sum to identity. The degree bounds the norm and $M_z$ fixes $u_z$. This completes the one-answer bound as in Integration 29.

For the plus case **remove zero** from the even bank. Denote this set by $E$, $e=|E|=(s-1)(s+2)/2$, $k=N/4$, and write $w_x=(\chi_i(x))_{i\in E}/\sqrt e$. The graph on $E$ has degree $k$. Summing the characters on all even grades, including zero, gives
$$
 C^2=(k/2)I+(k/2)\mathbf1\mathbf1^\top-(s/4)C .
$$
Indeed for distinct nonzero even $i,j$ the number with both comparisons positive is $(e+1-s+(s/2)(-1)^{B(i,j)})/4$. On constants the eigenvalue is $k$. On the complement the two eigenvalues are $s/4,-s/2$ with multiplicities $(s^2-4)/3$ and $b=(s+4)(s-1)/6$ by zero trace. Write $R$ for the latter projector. It is exactly
$$
 R=\frac{(s/4)I-C+(k-s/4)\mathbf1\mathbf1^\top/e}{3s/4}.
$$

<!-- page -->

## 29.9 · Calibration without an extra slot

On $E$ use $M_z=(I+Z_z C Z_z/k)/2$ and return effect
$$
                   F_z=w_z w_z^\top+\frac{2}{sb}\,Z_z R Z_z .
$$
Split $M_z$ as in 29.8. All three effects are positive since on $R$ the agreement eigenvalue is $(1-2/s)/2$. The ordered edge differences are uniform on odd grades by the even autocorrelation, so the agreement mean is $m$.

For odd $x$, $Cw_x=(s/4)(w_x-\mathbf1/\sqrt e)$ by summing characters, hence $Rw_x=0$. For nonzero even $x$, $Cw_x=(s/4)(\mathbf1/\sqrt e-w_x)-k\,\mathbf e_x/\sqrt e$ where $\mathbf e_x$ is a coordinate vector. The formula for $R$ then shows $w_x^\top R w_x$ is constant on those $e$ labels. Its value is $Nb/e^2$ by summing the tight frame. Meanwhile the bare squared overlap with $w_0$ is $c$ on odd labels and $(s/2-1)^2/e^2$ on nonzero even ones. The missing amount $2s/e^2$ is exactly the added term. On the original bank $b=50$ and the projector coefficient is $1/400$. Omitting this term fails the calibrated law even though it meets the cap.

**Compression before the question.** The tensor $w_x\otimes u_x$ has entries $\chi_{i+j}(x)/\sqrt{ea}$. Only nonzero sums occur. Their multiplicities are $k-1$ on odd sums and $k$ on nonzero even sums. Indeed each nonzero shift takes $k$ odd points to even, and deleting zero removes one precisely for an odd shift. Normalize the disjoint fiber indicators as the columns of an isometry $J$. Thus the product bank needs just $N-1$ input coordinates
$$
           v_x(d)=\sqrt{n_d/(ea)}\,\chi_d(x),\qquad d\ne0 .
$$

<!-- page -->

## 29.10 · The staged protocol

Encode by a sign diagonal from $v_0$. Each shared turn permutes sum labels and intertwines both factors after expansion. The first release uses the even POVM of 29.9, discarding the even factor and retaining the odd one. In full, for an even-bank effect $G$ its subchannel is
$$
        \rho\ \longmapsto\ \operatorname{Tr}_E[(G\otimes I)J\rho J^*].
$$
It is completely positive by moving the two square roots around the partial trace. On every actual word and every positive outcome the residual density is $u_xu_x^*$. Apply any subsequently requested turns and then the odd measurement. Even if the first answer controls the entire future word, its conditional probabilities are exact. This proves the staged upper bound with first width $N-1$ and least possible second width $a$, since a second recipient that gets no transcript must handle all $N$ labels.

This can be made rational in the sense of rational densities, superoperators, turn matrices and effects. The $k$-fibers have integral square root. Group the $a$ remaining fibers in fours ($4\mid a$). Use an integral four-square matrix $H$ with $H^\top H=(k-1)I$, obtained from quaternion multiplication by a representation of $k-1$ as four squares. Change those input bases by $H/\sqrt{k-1}$. Now $J$ has rational entries, $v_x$ has integer numerators over $\sqrt{ea}$, and the block change makes both signs and permutations rational under conjugation. For the eight use $(7,3,2,1)$ and $k=64$. This is a coordinate device. It supplies no physical quaternionic operation.

In a literal expanded realization the workspace is $ea=16,200$ joint coordinates for the original bank. The input and residual have 255 and 120 dimensions. The premeasurement factor has 135. Charging a coherently copied outcome or retaining a discarded environment across later operations is additional. Rational CP data do not imply rational elementary unitary synthesis or exact fair-coin sampling in bounded time.
