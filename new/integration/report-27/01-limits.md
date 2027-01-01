# 27.1 · A necessary spectral geometry in unbounded dimension

## Which rate?

We use the terminal channel, fair diagnostic, faithful correction and reversible coding theorem of [Flow](../capacity/Flow.md), [03](../report-03/03-information.md), [05](../report-05/01-reset.md) and [01](../report-01/04-coupling.md). Logs on this page are in bits except for ln and relative entropies marked nat. Commands $(j,z)$ with $z=(a,c)\in\{-1,1\}^2$ are available at either predecessor $i$. The next vertex is $j$. Only a terminal stop gives $j$ and the requested state
$$
 \sigma_{0z}=(b+a d)\otimes b,\quad \sigma_{1z}=b\otimes (b+c d),
 \qquad b=(I+X/5)/2,\quad d=2Z/5 .
$$
No read during operation, supply of $i$ or command transcript to the decoder, or export of garbage. The error is worst-history trace distance, including the readable vertex. One common closed implementation pays for seed support, flag spaces and the clock if used. A uniform diagnostic is a proof choice.

For a fixed destination take four pairs of density matrices with $\tau_{0z}\tau_{1z}=0$ and **one** channel giving the required marginals. Set
$$
 M_z=(\tau_{0z}+\tau_{1z})/2,\quad K=\tfrac14\sum_z M_z,\quad
 m_z=(\sigma_{0z}+\sigma_{1z})/2,\quad B=b\otimes b .
$$
Use $C=1+\tfrac14\sum_z D_2(M_z\Vert K)$ and $L=1+S(B)-S(m_{++})$. The sequential rate is the infimum of $C$ over finite extensions. Recall why. The old readable vertices are distinguishable, so a fixed update preserves their separation. After the first step the fair independent command test gives one bit of destination and the extra sign information by the entropy telescope. Vanishing errors allow a common dilation and projection onto the old vertex sectors before applying the update, changing the ensembles by $o(1)$ in trace distance. Full rank allows exact marginal correction by mixing in private orthogonal labels with vanishing weight. The information change tends to zero by continuity with a finite classical input. Conversely sign flips and exchange, with the corresponding output corrections, symmetrize the ensemble so the worst prior costs the uniform value. The reversible block coding theorem, including faithful final correction for the exact version, gives rate achievability in the infimum sense. These supplied results do not assert that an arbitrary static ensemble is itself an online update.

We replayed the rational coupled frame and one-selector polynomial witness. The frame has 48 rows, orthogonal 24-column ranges related by swap, a common solution to all marginal equations and nonzero cross-copy coherences. The verifier solves the marginal system independently and checks 96 integer inertia tests. The lower audit integrates the trial and checks the positive matrices by exact characteristic coefficients. They retain
$$
 1.270450366546 < R < 1.270541306944.
$$
The following are obstructions to **limits** within those bounds. Neither presupposes a dimension bound, compactness of encoders or existence of a minimizer.

## Theorem A · Spectral weight cannot escape

Fix any two adjacent letters (one sign changed). Write $\rho=M_z,\ \sigma=M_w$ with positive eigenvalues $\lambda_i,\mu_j$ and overlap matrix $U_{ij}=\langle v_i,w_j\rangle$. Partial overlaps include all degeneracies. Define
$$
 W=\sum_{1+5\cdot10^{-8}<\max(\lambda_i/\mu_j,\mu_j/\lambda_i)<10^5}
 \min(\lambda_i,\mu_j)|U_{ij}|^2 .
$$
For **every** extension with $C\le1.270541306944$, each of the four adjacent pairs satisfies $W>0.000053$. This holds also for the liminf of the mean of each such statistic on the uncorrected physical mixtures along competitive devices, averaging over update times after the first and destinations under the diagnostic. In particular even mixtures of arbitrarily many flat levels separated by diverging ratios cannot approach the optimum. Here within-level relative spreads must tend to zero uniformly, with a common collection of levels for the two spectra, as in the isospectral physical update. A dense ladder of comparable levels remains possible.

### Proof

Let $J$ be the binary equal-prior Holevo information of the pair and $D=\|\rho-\sigma\|_1/2$. The changed output bit gives $D\ge2/5$. Splitting the four letters into this pair and its complement and using data processing on both the partition and each pair gives, as in [06](../report-06/06-pair.md),
$$
 J\le E+2(C-L),\qquad E=S((b+Z/5)\otimes b)-S(m_{++}).
$$
The right side is below 0.15021. A spectral converse in the other direction is needed.

First suppose a common orthogonal decomposition makes both states scalar times projections in each block with the **same scalar** there. Two projections split into lines and two-dimensional principal-angle planes by diagonalizing their compression to the first range. A plane has equal conditional priors and two pure states with Holevo value
$$
 g(D)=h_2\big((1-\sqrt{1-D^2})/2\big)
$$
at its local distance. A shared line costs zero, an exclusive line resolves the label and costs one. Indeed $1-H(\text{label}\mid\text{state})$ is the average of these values with weights the average-state block traces. Distance averages with the same weights. The function is increasing and convex, with second derivative $(\operatorname{atanh} c-c)/(c^3\ln2)$ for $c=\sqrt{1-D^2}$. Thus $J\ge g(D)$.

Now bin the natural logarithms of **positive** eigenvalues on a shifted grid of width $w=1/500$. Attach the bin to each spectral summand as an orthogonal label. This proof operation can only increase distance and information. The original and tagged average states have the nonzero spectra of the two Gram matrices
$$
 G(U)=\tfrac12\begin{pmatrix}\Lambda&\sqrt\Lambda U\sqrt N\\
 \sqrt N U^*\sqrt\Lambda&N\end{pmatrix},\quad G(U'),
$$
where $\Lambda,N$ are the diagonal spectra and $U'$ keeps only same-bin entries. Individual entropies are unchanged. Put $\delta=\|\sqrt\Lambda(U-U')\sqrt N\|_1/2$, exactly the distance of the Grams. The increase of $J$ is at most
$$
 F(\delta)=\delta+(1+\delta)h_2(\delta/(1+\delta)).
$$
Indeed each Gram and its reflection by the block sign have fixed dephased average. Their binary information equals dephased entropy less Gram entropy. The two corresponding label-state joint laws have distance $\delta$. Add the opposite Jordan parts of their difference and normalize by $1+\delta$ to make the same mixture. Conditional label entropy lies in $[0,1]$ and mixing increases it above the weighted mean by between zero and the mixing entropy (reveal the mixing index). This proves the claimed bound without using the Gram dimension.

Round positive eigenvalues down to each bin's lower endpoint. Move each remainder to the same vector in a further exclusive copy for its signal. Forgetting this three-valued marker recovers the tagged pair. Its total exceptional probability is at most $1-e^{-w}\le w$, so its information increment is at most $h_2(w)+w$ by the chain rule for a classical marker. The result has the common flat decomposition. Consequently
$$
 J\ge g(D)-h_2(w)-w-F(\delta).
$$
At $\delta=7/1000$ and $D=2/5$ this exceeds 0.1601. Thus every shift has $\delta>7/1000$.

Let $T$ sum the minimum weights of all off-bin entries. Split the difference matrix according to which eigenvalue is smaller. On $\mu\le\lambda$ factor off $\sqrt\Lambda$ on the left and on the other part factor off $\sqrt N$ on the right. Schatten Cauchy gives $2\delta\le\sqrt{2T}$. Hence $T>98\cdot10^{-6}$. Averaging over grid shifts, a ratio $r\ge1$ crosses with frequency $\min(1,\ln(r)/w)$. The near-equal part contributes at most $25\cdot10^{-6}$ since total minimum mass is at most one. The far tail contributes at most $2/10^5$ by charging the larger eigenvalue and using row and column squared norms at most one. Subtraction proves the result, independently of eigenbasis choices.

For actual devices $M_z$ at each destination is the conjugate of the same average pre-update memory under the command. The entropy telescope bounds the average of $1+I(z;M\mid j)$ by rate plus $o(1)$ because the readable destination contributes $1-o(1)$ bits. The fixed output dimension gives the displayed pair inequality up to $o(1)$ and $D\ge2/5-o(1)$ directly, with no spectral continuity assumption on the correction. Average the last information bound over stages, destinations and grid shifts. Convexity of $g$, concavity of $F$ and $\mathbb E T\ge2(\mathbb E\delta)^2$ give the same strict conclusion by the numerical slack. In particular a flat initial seed alone is not forbidden. The constraint concerns occupied mixtures during growth.
## Theorem B · No fixed polynomial degree closes the resolvent method

Consider **any** matrix polynomial trial $X(u)$ of degree at most $d$ in the resolvent formula of [01 §02](../report-01/02-dual.md), even chosen afresh knowing the entire extension and with unrestricted coefficient matrices. In nats its deficit for every letter is at least
$$
 a_d=\frac{2(1/5)^{2d+4}}{\sum_{\ell=0}^{d+1}(2\ell+2){2\ell+1\choose\ell}^2}>0 .
$$
This rules out saturation by fixed-degree trials along any dimension sequence. It does not exclude an independent inequality that compensates their loss.

Indeed the integrand being maximized, with measure $(1-u)\,du$, is
$$
 2\Re\operatorname{Tr}(M-K)X-u\operatorname{Tr}MX^*X-(1-u)\operatorname{Tr}KXX^* .
$$
Use row eigenbasis of $K$, column eigenbasis of $M=M_z$, including zeros. For eigenvalues $k,m$ and overlap $v$ put $x=(m-k)/(m+k)$ and probability mass $\nu=(m+k)|v|^2/2$, dropping zero masses. Completing squares, the gap is at least the mean of
$$
 \int_0^1\frac{(1-u)|R(u)|^2}{1+(2u-1)x}\,du,\qquad
 R=2x-(1+(2u-1)x)X_{ij}(u)/v .
$$
Zero-overlap entries can only add cost. For $x\ne0$ the residual takes value $2x$ at $2u-1=-1/x$, even at an endpoint. Its norm with weight $1-u$ controls that evaluation. In the basis $P_\ell^{(1,0)}(2u-1)$ the squared norms are $1/(2\ell+2)$ by Jacobi orthogonality. The binomial expression in powers of $u,u-1$ bounds the evaluation by $\binom{2\ell+1}{\ell}|x|^{-\ell}$ by Vandermonde. Cauchy and the denominator bound two give the stated numerator with $|x|$ in place of $1/5$. Finally $\mathbb E_\nu x^2\ge(\|M-K\|_1/2)^2$ by testing with the polar unitary and Cauchy with weights $(m+k)/2$. The output first marginal forces distance at least $1/5$. Jensen finishes the proof. The replay adds $a_9$ to the previous nats certificate before conversion. This changes none of its twelve displayed decimals.

## Limits of transfer

For simultaneous ports at growing width with joint tolerance taken to zero sufficiently slowly, binning and gentle recovery reach $L$. Already width $2^{48}$ with joint tolerance $2^{-32}$ beats 1.270434 per port [01 §05](../report-01/05-parallel.md). The proof of A uses a single sequential sign command and the old one readable vertex. Regrouping updates changes the service. Neither result changes the classical balanced-flow penalty $I(I;A\mid J,Y)$ or supplies a command to the terminal decoder. The matching unrestricted sequential primal and converse remain open.

## A measured witness for A

For the rational 48-dimensional frame, the unequal-level weight is in
$$
 [0.498843743371253642,\ 0.498843743371253645].
$$
The heat map uses one adjacent pair. Sign conjugation and swap give the others. Every off-diagonal pair of levels falls inside the specified band. This very substantial slack is evidence against treating the necessary condition as sufficient.

Here is the error proof for [spectrum.py](spectrum.py). Treat the 40-decimal columns $V$ in [bases.txt](data/bases.txt) as arbitrary rational proposals. The check bounds every entry of $V^t V-I$ and $MV-V\Lambda$ by $10^{-37}$. The 24 distinct proposed positive centers have pairwise gaps above $10^{-5}$ and multiplicity two. Each exact spectral window of radius $10^{-6}$ contains at least two eigenvalues. Otherwise a unit combination of the two columns could avoid the window and have residual at least $10^{-6}$ times its norm, contradicting the entry bounds. By dimension these exhaust the spectrum. Both eigenvalues in each window coincide since the original $H,G$ are unitarily related with orthogonal supports. Each differs from its proposed value by less than $10^{-34}$ by the single-column residual bound. Projecting each pair of columns to the corresponding eigenspace changes its Frobenius norm by less than $10^{-29}$ in the sense of norm of the difference (residual divided by the window radius). Orthogonalizing by the polar factor changes it by less than another $10^{-27}$ since the projected two-column Gram differs from identity in operator norm by less than $10^{-28}$. Therefore every two-by-two overlap against the sign conjugation has Frobenius error below $10^{-25}$ and every weighted squared norm has absolute error below $10^{-23}$. Even the sum over 576 cells loses less than $10^{-18}$. The recorded enclosures expand the rational floor and ceiling by that amount. The two spectrum strips use the independent inertia bounds with a further outward grid step of $10^{-16}$. Neither rounded eigenvectors nor the numerical eigensolver are trusted.
