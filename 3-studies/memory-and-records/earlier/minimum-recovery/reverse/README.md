# What can entropy force?

Start with the [pooled comparison](../otherness/Pooled.lean). Use **only the entropy** of the same/different answer. Can we recover geometry, recognize superposition and constrain evolution?

The strongest dynamical conclusion is conditional. Eleven specific one-bit comparisons certify that an affine transformation scales every direction equally. Enforce those balances throughout a stationary evolution and its surviving signal must be exponential. A fixed reference and a second evolving copy then see different exponents.

[Lean replay](replay.log) · [Exact finite checks and example](numbers.txt) · [Reproduction](#verification)

## 1. Five entropy readings recover a three-dimensional state up to reversal

Take real charge biases $v=(v_1,v_2,v_3)$ in the closed unit ball. Compare independent preparations $v,w$ on the same uniformly chosen charge. For sign outcomes $X,Y$, independence conditional on charge $j$ gives $\mathbb E[XY\mid j]=v_jw_j$. Discard the charge label. The sole retained number is

$$
R(v,w)=h_2((1-m)/2),\qquad m=v\cdot w/3,
$$

where $h_2$ is binary Shannon entropy in bits. This is the entropy **after pooling**. The [counting argument](../entropy/Counting.md) explains the logarithmic coding choice. Nothing here specifies how a separate detector must respond.

The entropy is even and strictly decreasing in $|m|$ on its positive range. Hence one bit means $v\cdot w=0$, and any exact reading determines $|v\cdot w|$. The three axes recover $v_j^2$, hence the radius, the two eigenvalues $(1\pm\|v\|)/2$ in the qubit chart, and the squared coherence $|\rho_{01}|^2=(v_1^2+v_2^2)/4$ in the third-axis basis.

Add the [two old crossed directions](../tie/Tie.lean)

$$
n=(1,2,2)/3,\qquad s=(2,1,-2)/3.
$$

**Theorem.** The readings against $e_1,e_2,e_3,n,s$ agree for $v,w$ iff $w=\pm v$. Five is minimal among fixed single-reference entropy readings for the entire ball.

**Proof.** Each reference annihilates either $v-w$ or $v+w$. Three of the five annihilate the same vector, and every triple spans. [Exact determinants](numbers.txt) and [Lean proof](Inverse.lean) verify this particular choice. Conversely split any four references into two pairs. Pick nonzero $a,b$ perpendicular to the respective pairs. Then $\epsilon(a+b),\epsilon(a-b)$ are in the ball for small positive $\epsilon$, have identical readings, and are neither equal nor opposite. This is the real phase retrieval argument of [Balan, Casazza and Edidin](https://arxiv.org/abs/math/0412411).

For example, $(2,-1,\pm2)/3$ agree on the first four tests but give fifth projections $-1/9$ and $7/9$. The residual sign has physical content in the qubit chart. Opposite pure Bloch vectors represent orthogonal rays. Multiplying a ket by a global phase leaves its Bloch vector unchanged.

## 2. Eleven preserved balances certify a scalar map

**Hypotheses.** A map respects classical mixtures, so write $T(v)=Av+b$ on the ball. In each test only the input evolves. The reference stays fixed. Let $u=(2,-2,1)/3$.

| Fixed reference | Inputs, one reading per input |
|---|---|
| $e_1$ | $e_2,-e_2,e_3$ |
| $e_2$ | $e_1,-e_1,e_3$ |
| $e_3$ | $e_1,-e_1,e_2$ |
| $n$ | $s,u$ |

All inputs and references are unit vectors. Every initial reading is one bit.

**Theorem.** All eleven output readings are one bit iff $T(v)=a v$. A ball map has $|a|\le1$. [Lean proof](Rigidity.lean).

**Proof.** Each condition is the linear equation $w\cdot(Av+b)=0$. The opposite inputs in each row kill the translation and one off-diagonal coefficient. The third kills the remaining off-diagonal coefficient. For diagonal entries $d_i$ the last two equations become

$$
d_1+d_2-2d_3=0,\qquad d_1-2d_2+d_3=0.
$$

Thus all three coincide. Conversely every scalar map passes. The dephasing map $(x,y,z)\mapsto(c x,c y,z)$ passes the first nine and gives $n\cdot T(s)=4(c-1)/9$. Even knowing that all three axis tests remain balanced can hide loss of coherence.

**Minimality.** Among fixed individual tests of preservation of an initial tie, eleven are necessary. The twelve affine coefficients form a real vector space. Ten homogeneous equations leave dimension at least two, containing the scalar line. Scale a nonscalar solution down until it maps the ball into itself. Even restricting to physical qubit channels in the usual chart leaves this obstruction. For a solution $Mv+c$, choose axis $j$ uniformly, measure the Pauli sign on that axis, then prepare the state with vector $\epsilon(c\pm 3Me_j)$ according to the sign. Choose $\epsilon>0$ small enough for all six preparations. Averaging gives $\epsilon(Mv+c)$. This last realization uses the usual qubit measurement model solely to exhibit counterexamples.

Four distinct reference directions are also necessary. If their span is proper, map into its orthogonal complement with a nonzero rank-one map. If three form a basis, choose them as left eigenvectors with unequal eigenvalues. Scale down as before. Both constructions preserve every tie for those references. The minimum concerns this specified test model, without any prior promise of unitality or a single aggregate oracle.

**Tolerance.** Suppose each reading is at least $1-\delta$ bits. Section 4 gives $|w\cdot T(v)|\le\tau=3\sqrt{2\ln(2)\delta}$. Then

$$
\sup_{\|v\|_2\le1}\|T(v)-A_{11}v\|_\infty\le18\tau .
$$

To verify, subtract $A_{11}I$ and omit its now zero first entry. The eleven residuals have row vectors $(w\otimes v,w)$ with that column deleted. [Exact rational code](verify.py) inverts this matrix. For each output component and cube vertex $x$, compose its evaluation at $x$ with this inverse and sum absolute coefficients. Maxima over eight vertices are $3,17,18$. Convexity extends each bound to the cube, which contains the ball. This is a deterministic bound on true entropies. Inferring them from a finite sample requires uncertainty intervals.

## 3. From preservation to natural time

Suppose the affine ball maps $T_t$, $t\ge0$, start at identity and pass the eleven tests at each time. Require stationary composition. In fact, after the tests it suffices to check $T_{s+t}(e_1)=T_s(T_t(e_1))$.

**Theorem.** Either every positive time sends everything to zero, or for some $\gamma\ge0$

$$
T_t(v)=e^{-\gamma t}v.
$$

**Proof.** The scalar $a(t)$ is bounded by one in absolute value and multiplicative under time addition. Since $a(t)=a(t/2)^2$, it is nonnegative. If $a(s)=0$ at positive $s$, choose $k$ with $kt>s$ for any $t>0$. Then $a(t)^k=a(s)a(kt-s)=0$. Otherwise $g=-\ln a$ is additive and nonnegative, hence increasing weakly. For each natural $k>0$, squeeze $kg(t)$ between $\lfloor kt\rfloor g(1)$ and $(\lfloor kt\rfloor+1)g(1)$. Divide by $k$ and pass to the limit. Thus $\gamma=g(1)$. [Lean proof](Flow.lean). No continuity assumption is needed. Survival at one positive time excludes instant erasure. The balances alone allow $a(t)=1/(1+t)$, and $\gamma=0$ allows permanent memory.

**A local version.** For a differentiable affine semigroup it suffices that all eleven entropy deficits are $o(t^2)$ at zero. The tolerance bound forces the derivative of the affine map at zero to be scalar, $T'_0(v)=c v$. Differentiating $T_{t+h}=T_h\circ T_t$ in $h$ gives $T'_t(v)=cT_t(v)$, and ball preservation gives $c\le0$. The threshold is sharp. Ordinary dephasing with $c(t)=e^{-t}$ in section 2 gives deficits of order $t^2$ on the oblique tests and zero on the other nine. A zero first derivative of entropy alone is uninformative here.

## 4. Why the exponents double, then double again

Write $\Delta(m)=1-h_2((1-m)/2)$ in bits. It measures the gap below one bit. For $|m|\le1$,

$$
\Delta(m)=\frac1{\ln 2}\sum_{k\ge1}\frac{m^{2k}}{2k(2k-1)}.
$$

Differentiate twice on the interior. The result is $1/((1-m^2)\ln 2)$. Expand the geometric series and integrate twice from zero, where both the value and slope vanish. At the endpoints use continuity and monotone convergence. The coefficients are positive and sum to one at $m=1$. Thus

$$
\frac{m^2}{2\ln 2}\le\Delta(m)\le m^2,\qquad
\Delta(a m)\le a^2\Delta(m)\quad(0\le a\le1).
$$

If the two preparations have decay rates $\gamma,\beta$, then $m(t)=m_0 e^{-(\gamma+\beta)t}$ where $m_0=v\cdot w/3$. Consequently

$$
e^{-2(\gamma+\beta)t}\frac{m_0^2}{2\ln2}
\le 1-R(v_t,w_t)\le
e^{-2(\gamma+\beta)t}(1-R(v,w)).
$$

[Lean proves both bounds](Fold.lean) using the repository's [entropy derivative and concavity lemmas](../../../obelisk-v6/ObeliskV6/Analysis/Information/UnreadEntropy.lean). The series additionally gives the exact asymptotic coefficient $m_0^2/(2\ln2)$ for positive total rate. Orthogonal pairs stay at one bit and reveal no rate.

| Retained quantity, assuming a nonzero initial signal and $\gamma>0$ | Large-time behavior |
|---|---|
| Coherence magnitude $\lvert\rho_{01}\rvert$ | exact factor $e^{-\gamma t}$ |
| Gap with a fixed reference | proportional to $e^{-2\gamma t}$ |
| Gap with a second independently prepared copy evolving at the same rate | proportional to $e^{-4\gamma t}$ |
| Number of pooled bits needed to detect the signal against zero | proportional to $e^{2\gamma t}$ or $e^{4\gamma t}$ respectively |

The number of records refers to a specific decision problem. It does not count quantum resources under arbitrary measurements.

**Detection proof.** Give a test $N$ independent pooled sign products, each either fair under the null or of mean $m\ne0$ under the alternative. Suppose each error probability must be at most $1/4$. Under the null the likelihood ratio $L=\prod_i(1+m X_i)$ has expectation one and second moment $(1+m^2)^N$. The two distributions must differ by at least $1/2$ on the acceptance event. Their total variation is $\frac12\mathbb E_0|L-1|\le\frac12\sqrt{(1+m^2)^N-1}$ by Cauchy–Schwarz. Therefore

$$
N\ge\frac{\ln2}{\ln(1+m^2)}\ge\frac{\ln2}{m^2}.
$$

Conversely test whether the absolute sample mean exceeds $|m|/2$. Either error requires a deviation of at least $|m|/2$ from the true mean. Variance is at most $1/N$, so $N=\lceil16/m^2\rceil$ suffices. The test needs only the magnitude of the empirical bias, which can also be read from empirical entropy. It assumes a specified target magnitude. At $\gamma=\ln2$, one additional time unit multiplies the fixed-reference scale $1/m^2$ by four and the two-copy scale by sixteen. [Illustration](numbers.txt).

## 5. What survives a fold?

In [Obelisk's qubit chart](../../../obelisk-v6/ObeliskV6/Analysis/FoldBit.lean), put $x=|v_3|$ and $y=\|v\|$. Folding about the third axis erases off-diagonal entries. Let $C(x,y)$ be the repository's loss in nats. Then $C(x,y)=\ln2\,(\Delta(y)-\Delta(x))$ for $0\le x\le y\le1$. For $0\le a\le1$,

$$
2a^2|\rho_{01}|^2=\frac{a^2}{2}(y^2-x^2)
\le C(ax,ay)\le a^2 C(x,y).
$$

Each term in the difference series is nonnegative and scales as $a^{2k}$. Keep the first term for the lower bound and replace all factors by $a^2$ for the upper. [Lean checks the inequality and matrix identity](Fold.lean). As $a\to0$, $C(ax,ay)/a^2\to 2|\rho_{01}|^2$. Thus the late-time fold cost recovers the initial squared coherence if the attenuation is known. The result concerns joint contraction of both depths.

For the pure state $(|0\rangle+e^{i\phi}|1\rangle)/\sqrt2$, the bias vector is $(\cos\phi,\sin\phi,0)$. Both this state and the equally weighted incoherent mixture give one bit against $e_3$. The pure state has fold cost $\ln 2$ and the mixture has zero. The other two axis readings distinguish them, even without sign information.

## 6. Orthogonality of actual complex amplitudes

This is a separate, dimension-independent statement. In a complex inner product space take $x,y$ not both zero. Recombine the amplitudes as $x+zy$ and $x-zy$ for $|z|=1$. Define a number from the **squared norm split**

$$
p_z=\frac{\|x-zy\|^2}{\|x-zy\|^2+\|x+zy\|^2}.
$$

With the inner product linear in the second entry,

$$
1-2p_z=\frac{2\operatorname{Re}(z\langle x,y\rangle)}{\|x\|^2+\|y\|^2}.
$$

**Two-phase theorem.** $h_2(p_1)=h_2(p_i)=1$ iff $\langle x,y\rangle=0$. The two tests kill the real and imaginary parts separately. [Lean proof](Superposition.lean). One fixed phase cannot suffice in general. At phase one, $y=ix$ with $x\ne0$ gives a perfect tie even though the vectors span the same ray. At phase $i$ the split becomes deterministic.

More generally the two entropies recover the absolute values of the two normalized components, hence the magnitude of the normalized overlap by Pythagoras. A third phase $(1+i)/\sqrt2$ recovers the absolute difference of the components up to a known factor. Squaring it recovers their product, fixing their relative sign when nonzero. The common reversal remains invisible.

The squared norm split is a geometric definition. Identifying it with observed frequencies would add a measurement law. The independent sign experiment in section 1 and this amplitude calculation carry different assumptions. No direct Born rule follows from their similar formulas.

## Verification

[Clean transcript](replay.log) for Lean 4.36.0 and built Obelisk v6 commit b52ee00427ee9f7ac1e694f1b616ac3aac4450c8. Run the following from this directory with an absolute path to the built checkout.

    bash replay.sh /path/to/obelisk-v6

The script builds thirteen local dependencies and five new modules into a temporary directory, treats warnings as errors, checks the printed axiom reports and runs the standard-library Python certificate. The Lean results cover the five-reference equivalence, axis recovery, eleven-test equivalence, time dichotomy, two-rate bounds, fold sandwich, coherence identity and two-phase theorem. Minimality, the channel construction, local derivative criterion, series and limits, sample complexity and third-phase extension have written proofs here. The robustness constant additionally uses exact rational computation. The numerical table is illustrative. No claim of historical priority is made.
