# X10 · One positive phase law, all matching orders

[05 U2, bigons and their boundary](../05/Bigons.md) gives the minimum Taylor coefficient for a specified boundary. Here is a finite-coupling alternative. The price is a different observable and access to the face amplitudes. It recovers the **entire** constant-background reading from the permitted rectangle, without introducing off-triangle faces.

For the $N$ square of allowed bigons put $A=\tau PXP$ or supply any complex matrix. Let $x_i,y_k$ be unit phases on its two families of bonds with independent Haar reference measure $\mu$. Set
$$ S=\sum_{ik} A_{ik}x_i\overline{y_k},\quad
 p_s=e^{2s\mathrm{Re} S}/Z_s,\qquad Z_s=\int e^{2s\mathrm{Re} S}d\mu,\quad s>0.$$
This is positive with face couplings $2s|A_{ik}|$ and offsets $\arg A_{ik}$, including zero couplings by continuity. A face boundary is the radial bond minus the vertical bond. This uses the finite complex only, independent of the box or large-charge results in [05](../05/Wilson.md). Let $e_j$ denote an elementary symmetric polynomial. Define
$$ D_s=\sum_{j=0}^N \frac{e_j(\bar x)e_j(y)}{s^j(2N)_j},\qquad
 F(A)=\sum_{j=0}^N\frac{\sigma_j(A)}{(2N)_j}.$$
Then the following are **exact**:
$$ F(A)=\int e^{s S}D_s\,d\mu
=\frac{\mathbb E_{p_s}e^{-s\bar S}D_s}{\mathbb E_{p_s}e^{-s\bar S}},
\qquad \mathbb E_{p_s}e^{-s\bar S}=Z_s^{-1}.$$
Indeed for each selected pair of sets the Haar integral forces the row and column exponents in $e^{sS}$ to be their indicators. All contributing edges form a matching. Its factorial in the exponential cancels the ordering count. Empty sets give one. The ratio follows by multiplication by the density. No small-$s$ extrapolation or exchange of limits enters. This is a complex reweighting, and a single cosine or an uncorrected loop moment does not supply it. It requires coherent values of all phases on each draw and the matrix to compute $S$. Without the matrix or calibrated control of the action it is a stronger oracle.

## A two-sided cost for this estimator

With known $Z_s$ the unbiased per-draw variable $W=Z_s e^{-s\bar S}D_s$ obeys
$$ \mathbb E_{p_s}|W|^2=Z_s K_s,\qquad
 K_s=\sum_{j=0}^N\frac{\binom Nj^2}{s^{2j}(2N)_j^2}.$$
The density cancels the squared magnitude of the reweighting. The remaining boundary characters are orthonormal. For the ratio estimator the corresponding centered linearization has second moment $Z_s(K_s-1+|1-F|^2)$ by the same argument.

Suppose $\|A\|_{\rm op}\le C N$ and at least $\eta N$ rows have Euclidean length at least $aN$, with fixed positive constants. Then
$$ \inf_{s>0} Z_s K_s = \exp(\Theta(N)).$$

* For $s=1/N$, $|S|\le N\|A\|_{\rm op}$ gives $Z_s\le e^{2CN}$ and $K_s\le4^N$ by $(2N)_j\ge N^j$.
* If $sN\le1/2$, the middle term alone gives $K_s\ge 4^N/(N+1)^2$, and Jensen gives $Z_s\ge1$.
* Otherwise integrate over $x$ first, giving $Z_s=\mathbb E_y\prod_i I_0(2s|B_i|)$ for $B=A\bar y$, where $I_0(2z)=\sum_{k\ge0}z^{2k}/(k!)^2$. For each indicated row, $\mathbb E |B_i|^2$ is its squared length and $\mathbb E |B_i|^4$ is at most twice the square of that by phase pairing. Paley–Zygmund gives probability at least $1/8$ of $|B_i|\ge aN/\sqrt2$. By Jensen on the log, $\log Z_s\ge(\eta N/8)\log(1+a^2/8)$. No independence between rows is needed.

For $|\tau|/\sqrt N$ in a compact positive interval these matrix hypotheses hold with probability $1-e^{-\Omega(N)}$. For the norm take $1/4$-nets of the complex unit spheres of size at most $9^{2N}$ each by volume packing. For fixed vectors the iid bilinear form has Gaussian magnitude tail $e^{-t^2}$. Union bound at $4\sqrt N$ and approximation give $\|X\|_{\rm op}\le8\sqrt N$ except exponentially rarely. Projection cannot increase it. Each row of $PXP$ has squared norm distributed as $(1-1/N)$ times a sum of $N-1$ independent mean-one exponentials. Chernoff and a union bound suffice. In the bounded critical window [X4](../04/Spectrum.md) gives $\mathbb E_X|F|^2=O(1)$. Thus except exponentially rarely the subtraction of $|F|^2$ leaves exponentially large variance uniformly in $s$.

For independent exact draws and known normalization the sample mean therefore needs $\exp(\Theta(N))/\varepsilon^2$ draws for RMS error $\varepsilon$ on such typical inputs. This is an exact variance barrier for this family of sample means. It does not lower-bound arbitrary Wilson algorithms. For unknown normalization at $s=1/N$, the ratio also has an exponential sufficient budget. The denominator mean is at least $e^{-2CN}$, the two single values have magnitudes at most $e^{CN}$ and $2^Ne^{CN}$, and $|F|\le 2^N e^{CN}$. Estimating each mean to $\varepsilon e^{-2CN}/[4(1+2^N e^{CN})]$ suffices for $0<\varepsilon<1$ by the quotient rule. Hoeffding on both quadratures gives an $\exp(O(N))\varepsilon^{-2}\log(1/\delta)$ budget. Even generating a draw has a cost. Haar rejection with envelope $e^{2CN}$ accepts with probability $Z_s e^{-2CN}\ge e^{-2CN}$. This presumes ideal randomness.

Both arrays of $e_j$ are computable by multiplying the linear factors sequentially. A draw takes $O(N^2)$ arithmetic operations plus complex evaluations. For deterministic measurement error, if all phase angles have error at most $h$ and entries have complex error at most $h$, then $|\Delta S|\le h(N^2+2\sum|A_{ik}|)$ and $|\Delta D_{1/N}|\le2Nh\,2^N$ by telescoping. The exponential mean-value bound and $\sum |A_{ik}|\le N\|A\|_F\le C N^{5/2}$ give sufficient fractional precision $O_C(N+\log(1/\varepsilon)+\log N)$ bits for the above mean tolerances, allowing guard bits in the polynomial-length recurrences. This bounds evaluation on given samples. It is not a mixing or finite-precision hardware theorem. The Haar identity also bounds the sensitivity of $F$ itself under entry error by $Nh\,e^{CN+Nh}2^N$.

## Where positive mass stops

For actual nonnegative cell tables of mass $M$ on $n$ bins, [04 X6](../04/Geometry.md) proves the sharp finite window from $1+M/n$ to $\sum_{j=0}^n(M/n)^j/j!$. A nonnegative zero-margin perturbation is zero. For a real zero-margin difference $V$, the **minimum common mass** of two nonnegative equal-profile tables realizing it is exactly $\|V\|_1/2$ (entrywise norm). The positive and negative parts attain this simultaneously at both ports and any other realization dominates these parts. On the same support fixed mass can be increased by adding common mass. For fixed prescribed margins one must also be able to place the residual common table.

At critical scaling even a real Gaussian analogue requires expected common mass $|\tau|N^2(1-1/N)/\sqrt{2\pi}$, by the individual entry variances. The complex field requires signed quadratures if represented this way. Neither a normalized positive phase density on bond variables nor the positivity of the all-ones background is positivity of perturbing cell masses. The [sealed walk](Walk.md) uses cell masses and an ordinary endpoint sensor. The Wilson experiment supplies a new state space, a new sampling law and a new readout.

## Example used in the plate

Take even $N$ and $N/2$ disjoint alternating two-by-two squares with entries $\pm aN$. For one square the two minus signs can be removed by phase shifts of one row and one column. Haar integration forces the four Fourier currents to have a common absolute value and alternating signs. Therefore
$$Z_s=\left(I_0(2asN)^4+2\sum_{k\ge1} I_k(2asN)^4\right)^{N/2}.$$
The [lab](lab.html) displays natural logs per row, truncating to $k<40$ and terms through index 48 in $I_k(2u)=\sum_{i\ge0}u^{k+2i}/(i!(k+i)!)$. This is a numerical display for $u\le8$. The exact estimator identities above do not rely on truncation.
