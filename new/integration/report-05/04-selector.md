# 04 · A zero-price obstruction from the disturbance of the mean

## Theorem 5

Fix the readable destination. Use $z=(a,c)$, independent fair signs and a fair predecessor $i$. In the notation of [Report 04 §04](../report-04/04-price.md), on the two output qubits put
$$
 b=(I+X/5)/2,\quad d=2Z/5,\quad
 B=b\otimes b,\quad A=(b+d)\otimes b,\quad m=(A+SAS)/2 ,
$$
with $S$ swap. Conjugation by the appropriate product of bit flips $V_z$ maps $A,SAS$ to the prescribed outputs. Dilate the shared decoder isometrically into output and environment. Put $M_z=(\tau_{0z}+\tau_{1z})/2$, $K=\sum_z M_z/4$. The marginal of $K$ is $B$. For **any** complementary projections $P_{0z},P_{1z}$ separating the two supports at the same command define
$$
 B_z'=V_z^*\,\operatorname{Tr}_E\bigg(\sum_i P_{iz} K P_{iz}\bigg)V_z,\qquad
 t_z=\tfrac12\|B_z'-B\|_1 .
$$
The projections exist by the same-letter condition, with arbitrary completion on the unused space. They are proof tests only. They need not be a common measurement. Pinching means retaining the diagonal blocks and ignoring the cross terms. It leaves $M_z$ unchanged, but its action on the **overall** mean matters.

Let $D_z=D_{\rm bits}(M_z\Vert K)$. Then the uniform cost and new lower bounds are
$$
 C=1+\tfrac14\sum_z D_z,\qquad
 D_z\ \ge\ \max\{0.27042209,\ 0.2707184-2.343\,t_z\}.
$$
The first term is the ordinary averaged-output bound. The second term is valid even with arbitrarily large environments. More strongly,
$$
 C\ge 1.2707184-2.343\,D_{\rm tr}\left(\tfrac14\sum_z B'_z,B\right).
$$
Thus every family at or below $1.270541306944$ bits must satisfy all of the following.

* The sign-aligned average disturbance exceeds $0.0000755$ in trace distance. Cancellations that restore the aligned mean are impossible.
* For **every two different commands** $z,w$, $t_z+t_w>0.0000493$. In particular at least three commands must disturb the output marginal of the common mean. This holds even if the support completions and dilation are chosen to minimize disturbance.
* If two selectors commute with $K$, or even just preserve its output marginal under pinching, the lower cost is at least $1.270570245$. This excludes such a structure at the unrestricted optimum. Environment-only selectors preserve the marginal for every input.

All inequalities have slack at the displayed competitive threshold, so the exclusions apply to optimizing sequences as well. The uniform cost equality follows by conditioning first on both signs. The origin contributes exactly one bit by orthogonality.

## A finite, output-side supporting test

At a fixed command apply the channel that projects onto the two origin blocks, records the label for this proof, traces out the environment and aligns the signs. The images of $M_z$ have blocks $A/2,SAS/2$, and those of $K$ have blocks $R_i/2$ with $R_i=2V_z^*\operatorname{Tr}_E(P_{iz}K P_{iz})V_z$. These positive matrices satisfy $(R_0+R_1)/2=B_z'$ and need not have individual trace one. Data processing gives
$$
 D_z\ln2\ \ge\ \frac12\left[\mathcal D(A,R_0)+\mathcal D(A,SR_1 S)\right],
 \qquad \mathcal D(A,Y)=\operatorname{Tr}A(\ln A-\ln Y).
$$
Take the rational matrix
$$
 T=B+10^{-8}\begin{pmatrix}
 0&x&-x&0\\x&y&0&w\\-x&0&-y&-w\\0&w&-w&0
 \end{pmatrix},\qquad (x,y,w)=(1662659,20070815,2960138).
$$
It is positive definite. With $G=D\ln(T)[A]$, the Fréchet derivative of the matrix logarithm, convexity in the second argument yields
$$
 \mathcal D(A,Y)\ge\mathcal D(A,T)+1-\operatorname{Tr} GY .
$$
Indeed the log derivative is self-adjoint for the trace product and $D\ln(T)[T]=I$. Singular $Y$ can be handled by a positive limit. Write $G_\pm=(G\pm SGS)/2$. The odd term in the averaged linear penalty has magnitude at most $\|G_-\|_\infty$ since the traces of $R_0,R_1$ sum to two. Hence
$$
 D_z\ln2\ \ge\
 \mathcal D(A,T)+1-\operatorname{Tr}(G_+B)-\|G_-\|_\infty
       -\operatorname{Tr}(G_+(B_z'-B)).
$$
The last term can be **averaged before estimating**. For a traceless difference its absolute value is at most the spectral diameter times trace distance. The [checker](price.py) encloses $\|G_-\|_\infty$ below $10^{-6}$ by the maximum absolute row sum, and the spectrum of $G_+$ inside $(0.1889,1.8128)$. The constant term divided by $\ln2$ is greater than $0.2707184$ even with the full odd penalty. The ordinary term is $S(B)-S(m)>0.27042209$. These yield the asserted inequalities and the pair bound by using the ordinary term twice and the new one twice. The rounded cost for two nondisturbing commands is $1+(0.2707184+0.27042209)/2$.

For reproducibility [price.json](certificates/price.json) gives integer brackets at scale $10^{12}$. The calculation isolates the four positive simple eigenvalues of $T$ with Arb, constructs their projectors by polynomial interpolation and evaluates the log derivative in those projectors using divided differences and $1/\lambda$ on the diagonal. There is no optimizer in the verification loop.

## How the negative-price rigidity enters

Let $g=C-\eta-\Delta$ be the residual in [Report 04 §07](../report-04/07-stability.md). At the exposed negative-price endpoint the parity construction admits environment-only selectors. More generally along **every** sequence with $g\to0$ the above disturbances converge to zero for every choice of exact support completions. Here are the details to rule out hidden unused-space effects.

Use the product row averages $A_r\otimes\xi$ and complementary environment projections $J_{iz}$ obtained there. For each command the true states are within $o(1)$ trace norm of $2J_{iz}(A_{iz}\otimes\xi)J_{iz}$, with $A_{iz}$ the corresponding aligned-back target, $J_{0z}+J_{1z}=I$, and $\|[J_{iz},\sqrt{I\otimes\xi}]\|_2=o(1)$. Since the target matrices have a fixed positive eigenvalue floor, applying the wrong selector gives
$$
 \|(I-P_{iz})J_{iz}\sqrt{I\otimes\xi}\|_2=o(1).
$$
The estimate for the other origin bounds $\|P_{iz}(I-J_{iz})\sqrt{I\otimes\xi}\|_2$ as well. Subtracting gives the weighted estimate for $P_{iz}-J_{iz}$. Also $K=B\otimes\xi+o_1(1)$ by row averaging. Replacing the selectors in the pinched product therefore costs $o(1)$ in trace norm by Hilbert–Schmidt Hölder. The environment projections do not alter its output marginal. This proves the claim and shows why the negative-price structure is incompatible with a zero-price optimum. The new affine inequality gives a **numerical disturbance requirement** independent of the unspecified stability constant. It does not evaluate the full lower boundary as a function of $\eta$.

## Physical and limiting statements

For the exact Bloch machine use the uniform diagnostic and time-by-destination conditioning in [Report 03 §03](../report-03/03-information.md). From update two onward the previous destination is readable, so undoing the letter gives the required same-letter support separation. Average the affine inequality over these local ensembles and apply the entropy telescope. At limsup rate at most the certified upper bound, the liminf time-and-destination mean of $t_z$ averaged over signs is at least $(0.2707184-0.270541306944)/2.343$. The upper limiting fraction of individual command tests with zero disturbance is at most
$$
 \frac{0.270541306944-0.27042209}{0.2707184-0.27042209}<0.40234 .
$$
The single-ensemble pairwise obstruction need not hold at **each** time of a sequential realization. For vanishing error the exact replacement construction in Report 03 applies, giving these exclusions on the corrected ensembles. We make no assertion about an arbitrary discontinuous choice of projectors on uncorrected noisy states.

The unrestricted zero-price interval remains $1.270450366546<R<1.270541306944$. Chapter 01 establishes that it brackets the exact sequential rate too. Neither the disturbance calculation nor the existence of a good finite coupling supplies universal Gibbs equality.
