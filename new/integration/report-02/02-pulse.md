# 02 · The price of withholding the readout

## Same cells, different operations

* [Original return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65d657a7/new/hidden-return/REPORT-01.md). At the restored cut $Y=0$ two possible preparations retain $K$ with supplied weights $2,1$. Hold alone gives one row. Permitting one terminal reuse reads $K$ and costs exactly two dimensions in either theory. For arbitrarily repeated reuse with a terminal display after **any** number of moves, the point configurations reached are $(0,0),(1,0),(1,1)$ in $(K,Y)$ order. The display columns for even and odd suffixes and the constant have rank three, and each pair is sharply separated. Three states suffice by swapping the last two. This is a reachable-state count. If an unconditional flip is also installed, all four configurations occur and are pairwise separated, costing four. Weighting gives $1/3$ on replay from the restored mixture and one conditioned on the original write being one. A fresh independent stop changes that conditional answer. It cannot stand in for reuse.
* [Four pasts and two stops](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf6468/new/blueprint-memory/graph/OBSERVABLE.md). With fixed margins the free variations are $\Delta w_{a1}=x_a=-\Delta w_{a0}$ with sum zero. Separate $UK,VK$ readings leave $x=s(1,-1,-1,1)$. At row totals four, $(3,1,1,3)$ and $(1,3,3,1)$ at stop one agree on both, but the first cell at stop one differs by two. For full recovery the repair rank is three from margins, one after these gates. The weighted question $\sum a w_{a1}$ alone costs one unrestricted scalar from margins, two separate bit gates or four joint labels. Keeping the two bits as **alternative** terminal questions returning $(U,K)$ or $(V,K)$ has linear rank six (two three-dimensional blocks). On actual cells this already forces eight physical states by pairwise sharp distinguishability. Storing all eight implements both questions. Running a deterministic rotor before a terminal question is a permutation. An extra parity gate or a rotated read can detect the residual. This does not turn a population histogram into a point preparation.
* In the uniform cell inner product take the retained margins and $UK,VK$. The only missing character is $h=(-1)^{U+V+K}$. After one passive dispatch with retention $\rho$, the conditional mean of the sign of $V'\oplus K'$ is $\rho h$. Its defect is $\rho^2$, whereas the indicator $V'K'$ has defect $\rho^2/16$. At $3/4$ these are $9/16,9/256$. Different contrasts have different units. A literal keep can be implemented as a terminal success flag plus a conditional answer, or coherently recorded with its workspace charged. A normalized postselection is not a deterministic affine update on input mixtures.

## The terminal pulse experiment

Use the [eight-state switch](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65d657a7/new/hidden-return/02/REPORT-02.md#3-predictive-classes-and-a-minimal-failure) with all eight possible starting cells. A letter $e=0,1$ holds or pulses $K$ by $eU$, turns $(U,V)$ to $(V,U\oplus V)$, and refreshes the new sign to a fair one with probability $1-\rho$. These transition probabilities define the **target**. Only $K$ at the chosen stop is read. Sum out every earlier outcome. No visitor, service bit, earlier sign or time is provided to the device or reader. The externally observed switch in the source has rank eight for positive retention and 300 observer records at tick six for interior retention. Those conclusions use sign transcripts. Here pulse is available at every tick as in the switch table, not merely once as in the illustrative atlas.

After a word $e_0\ldots e_{n-1}$ the requested expectation is exactly
$$\rho^n (-1)^{K+\sum_{i<n}e_i g_{i\bmod 3}},\qquad (g_0,g_1,g_2)=(U,V,U\oplus V).$$
Each refresh multiplies the conditional mean by $\rho$ and does not affect the rotor. The formula follows by induction. With $0<\rho\le1$ the future span by depth two consists of the constant and four signed characters $(-1)^{K+g}$, $g=0,U,V,U\oplus V$. They are independent by character orthogonality. All eight point rows differ. From margins alone three linear scalars repair this full menu, and the two separate gates leave one to repair.

### Exact static size at retention 3/4

Give each suffix its own terminal test for this static comparison only. Sharp $K$ splits the encoding into two orthogonal blocks. In each, the three nonconstant characters on the rotor plane and the constant force classical size four, attainable by storing the cell. The quantum minimum is **three per block**.

For a putative qubit block let $r_{uv}$ be the Bloch vectors. The three earliest character contrasts have magnitudes $\rho,\rho^2,\rho^2$ (words 1, 01, 11). Each is at most the norm of the corresponding Walsh coefficient of $r$, since the vector part of a binary sign observable has norm at most one. Parseval bounds the sum of their squares by one. Here $\rho^2+2\rho^4=153/128>1$. This test is also sufficient for a qubit when the sum is at most one. Use those three signed coordinates and Pauli tests, with later contrasts attenuated. Dimension one is excluded for positive retention.

For a qutrit encode the real vector
$$\left(\sqrt{3/8},\,(-1)^U\sqrt{3/8},\,(-1)^V/2\right).$$
The three symmetric off-diagonal matrix units $E_{ij}+E_{ji}$ have norm one and contrasts $3/4,\sqrt{3/8},\sqrt{3/8}$ on the appropriate characters. Multiply by the required sign of $K$ and attenuate to each later requested contrast, using a scalar observable for constant characters. This proves static quantum size six. It proves nothing about simultaneous implementation of the suffixes as products of the same two letters.

## Sharp growth theorem for exact closed realization

For every fixed $0\le\rho<1$, horizon $T\ge1$, write $d_C,d_Q$ for exact classical and quantum dimension in the terminal experiment. Then
$$T+1\le d_C\le8(T+1),\qquad
 d_Q(d_Q-1)\ge T,\qquad
 d_Q\le8(k+\lceil 2T/k\rceil),\quad k=\lceil\sqrt{2T}\rceil.$$
Thus exact memory is $\log_2 T+O(1)$ classical bits versus $\tfrac12\log_2 T+O(1)$ qubits. Both rates per update vanish. At $\rho=1$ eight states work forever in either model and suffice minimally by sharp separation. At zero retention the prediction rank drops to two, yet the growth obstruction persists.

**Lower bound.** On a fixed $K=0$ start repeated holds give $\rho^n$, including one at zero. A permutation yields a combination of at most $d_C$ unit phases to the $n$th power. Unitary conjugation yields at most $1+d_Q(d_Q-1)$ by eigenphase differences, for arbitrary mixed states and effects. If there are $m\le T$ phases, apply the polynomial vanishing on them to the first $m+1$ samples as coefficients of a linear functional. Its value at $\rho$ would vanish, impossible. No assumption on input distributions at later times is involved.

**Upper bound.** Keep the eight-cell noiseless permutation and a clock, advanced by either action. A classical cycle of length $T+1$ permits terminal multiplication of the sign by $\rho^n$ in expectation, using a stochastic terminal response. The quantum construction compresses the clock, including the full contrast at time zero.

Set $m=2T,\ \theta_\ell=2\pi\ell/m$. The sequence $f_n=\rho^{\min(n,m-n)}$ on the cyclic group, with $f_0=1$, has probability Fourier weights
$$p_\ell=\frac{(1-\rho^2)(1-(-1)^\ell\rho^T)}
 {m(1-2\rho\cos\theta_\ell+\rho^2)}.$$
Indeed applying $(1+\rho^2)f_n-\rho(f_{n-1}+f_{n+1})$ leaves $(1-\rho^2)(\delta_0-\rho^T\delta_T)$, including $T=1$. Fourier inversion gives the formula and normalization, and the numerator and denominator are positive.

Arrange $p_{a+kb}$ as a rectangle $P_{ab}$ with zero padding, $0\le a<k$, $0\le b<\lceil m/k\rceil$. Let $r,c$ be its row and column sums. In the direct sum of the two coordinate spaces use
$$
 \psi=2^{-1/2}(\sqrt r,\sqrt c),\quad
 U=\mathrm{diag}(e^{-2\pi i a/m},e^{2\pi i kb/m}),\qquad
 H=\begin{pmatrix}0&C\\C^*&0\end{pmatrix},\quad
 C_{ab}=\frac{P_{ab}}{\sqrt{r_a c_b}} .
$$
Set null entries to zero on unused rows or columns. Cauchy-Schwarz under the joint law $P$ gives $|x^*Cy|\le\|x\|\|y\|$. Hence $H$ is a legal sign observable. Its expectation at $U^n\psi$ is $\sum P_{ab}\cos(2\pi n(a+kb)/m)=f_n$. Tensor with the noiseless sign observable at the stop. Both letters use the same clock unitary. The decoder is fixed. The construction works verbatim for the real part of any cyclic probability Fourier transform. It stores no copy of the word.

### Error changes the resource

For fixed probability tolerance $0<\epsilon<1/4$ and fixed $\rho<1$, quantum dimension is $\Theta(\log(T+1))$. For the upper bound sample $L$ frequencies independently from $p$. A uniform superposition over the $L$ indexed phases paired with a stationary reference (weight one half on each side) and an off-diagonal contraction between the uniform vector and reference gives the empirical mean cosine. Hoeffding and a union bound give a simultaneous deterministic choice if $2(T+1)e^{-2L\epsilon^2}<1$. Fix it at design time. For necessity pick $s$ with $\rho^s<1-4\epsilon$ and an integer $M$ with $4\pi/M<1-4\epsilon-\rho^s$. Partition the $d$ eigenangles of powers $U^{js}$ into $M$ arcs per coordinate. If $T\ge s M^d$, two powers occupy one box. At their positive time difference the unitary is within $2\pi/M$ of identity, so the sign expectation changes by at most $4\pi/M$, contradicting the required contrast. This lower proof uses recurrence, not a rank bound at nonzero error. Neither fixed-error statement computes a positive information rate.
