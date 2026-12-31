# X5 · Interior degrees against circuits with bounded permutation defect

**Written derivation.** Assume the Gaussian circuit conclusion of [Xu, Thm 1.1, pp 1–2](https://www.alphaxiv.org/abs/2612.gaussian-correlation-permanent-circuits.pdf#page=1), with the [external dependencies and circuit conventions recorded here](../03/Xu.md). Only some positive exponent for each fixed size power is needed. In the notation of [X4](Spectrum.md), fix $1/4<\eta<1$. Uniformly for $\eta N\le j\le N$, the unit vector along $\sigma_j(PXP)$ has absolute correlation at most $2^{-N^\delta}$ with any sum of at most $2^{N^\delta}$ circuits of size $(2N)^p$ each in **all** the iid Gaussian entries, provided the degree-$j$ centered output has the slot restriction below, for some $\delta(p,\eta)>0$ and sufficiently large $N$.

The proof has three parts. A product of one-variable functions gives the exact desired direction after projection with only polynomial loss. An adaptive family of linear maps takes that product to a smaller permanent in the correlation numerator. A finite spectral filter removes the allowed nonsymmetric terms before the two maps are applied.

## 1. Normalizations and product representation

Use holomorphic Gaussian Hilbert space (Fock space), with $z^u/\sqrt{u!}$ orthonormal, and tensor inner products linear in the first argument. Write $V=\mathbb C^N$. A symmetric ordered-slot tensor $U$ represents $U\cdot z^{\otimes j}/\sqrt{j!}$ by bilinear contraction. This is an isometry by Wick pairing. For matrices regroup the $j$ slots as row and column tensors, with **simultaneous** permutation invariance. The separately symmetric subspace contains the target. Indeed, with $v=e_j(Pz)$, its tensor is $\sqrt{j!}\,v\otimes v$ for $\sigma_j(PXP)$ in these identifications. Evaluate first at $X=xy^T$ to get $j!v(x)v(y)$ and observe that the coefficients are separately symmetrized by summing all matchings.

Set $s=\sqrt{j/N}$, $b=\sqrt s$, $a=\sqrt{1-s}$, $\lambda=ab$, $q(z)=a+bz$. The map
$$D f(z)=e^{-\lambda^2/2-\lambda z} f(z+\lambda)$$
is unitary by change of Gaussian variable. Let $g=Dq$, $G=g^{\otimes N}$. Project $G$ onto degree $j$ and onto the centered modes by substituting $Pz$. The exponential in the sum of variables disappears, giving $H=e^{-N\lambda^2/2}(a+b\lambda)^{N-j} b^j v$ (empty powers one). Thus
$$\|H\|^2=e^{-Ns(1-s)}[(1-s)(1+s)^2]^{N-j}s^j A_j.$$
This is at least $N^{-O(1)}$ by the uniform exponential estimate in X4, including $j=N$. For a circuit $Q$, take its homogeneous part $j$ and substitute $PXP$, obtaining $f$. These are orthogonal projections, preserving the target pairing and costing polynomial size by truncated convolution. For its tensor $U$ the desired numerator against the normalized target is exactly $\langle U,G\otimes G\rangle/\|H\|^2$, with only the separate symmetric degree $j$ parts of the two factors entering.

## 2. A single coordinate with two outcomes

Put $x=a/b$, $t=-x$, so $0\le x\le x_0<1$. Fix $r=\sqrt{3}/2$. We give a measured family of maps $K$ with
$$A=\int K^*K\le I,\qquad Aq=q.$$
One outcome keeps a variable and sends $f$ to $\sqrt h f(t+r y)/r$. On $q$ this gives $\sqrt h\, b y$. The other outcomes evaluate $f$ at $\zeta=R e^{i\theta}$ with a positive angular density against normalized angle. Here $h>0$ is sufficiently small uniformly in $x$. Take $R^2$ near one solving
$$1/R^2+h/(R^2-x^2)=1.$$
Write $D_0=R^2-x^2$. Use the density $c_0+2\sum_{n\ge1}c_n R^{-n}\cos(n\theta)$ where
$$c_n=\mathbf1_{n=0}/R^2-h t^n\big((n+1)/D_0+x^2/D_0^2\big).$$
It is $1+O(h)$ uniformly by the geometric series, and $\int \zeta^n=c_n$ for this density. Testing on $1,z^n$ gives $xc_0+c_1=x$ and $xc_n+R^2c_{n-1}+h n t^{n-1}=\mathbf1_{n=1}$ for $n\ge1$. This proves $Aq=q$.

At zero $h$, $A$ is diagonal with entries $1/n!$. The perturbation is $O(h)$ in operator norm. Evaluation on a compact disk is norm smooth as a function of the two real coordinates by the factorial series, and $f(t+r y)$ is uniformly bounded as a map by integrating $|f(w)|^2\le e^{|w|^2}\|f\|^2$. On $\{1,z\}$ the complementary eigenvalue of the compression is $1-(1+x^2)[c_1/x-h/r^2]$ by the off-diagonal entry $c_1-hx/r^2$, with the continuous value at zero. Indeed $c_1/x=h(2/D_0+x^2/D_0^2)$, so its deficit is at least a fixed multiple of $h$. The block from degrees at least two has norm at most $1/2+O(h)$, and its cross term with the complementary line is $O(h)$. Completing the square gives $A\le I$ for small $h$. The same conclusions hold at $h=0$ using just circle evaluations.

Apply these maps after $D^{-1}$. Scan the coordinates independently until $m=\lfloor N^{1/20}\rfloor$ variables have been kept, then use $h=0$ thereafter. Start with $h=2m/(Nb^2)$. Denote a complete path map by $K_\omega$. Integrals below use the outcome measures, with the keep weight already inside the map. By successive contraction and equality on the remaining product,
$$\int K_\omega^* K_\omega\le I,\qquad \int K_\omega^*K_\omega G=G.$$
Under the probability density $\|K_\omega G\|^2$, failure to reach $m$ has probability $e^{-\Omega(m)}$ by the binomial lower tail. On success $K_\omega G$ is a scalar times $y_1\cdots y_m$. Moreover for arbitrary input the path acts as
$$K_\omega f=C_\omega e^{L\sum_i y_i} f(u+r E y),\qquad L=\lambda r,$$
where $E$ inserts the kept coordinates in order, $u$ consists of evaluation points or $t$, shifted by $-\lambda$, and $|u_i|\le C$. This follows directly from $D^{-1}$. All constants here and below can depend on $\eta$.

## 3. A circuit map on ordered slots

On success define $B_\omega:V^{\otimes j}\to(\mathbb C^m)^{\otimes m}$. For output list $i_1,\ldots,i_m$, sum over $S\subseteq[m]$, $d=|S|$, with weight
$$\frac{C_\omega}{\sqrt{j!m!}} (j)_d r^d L^{m-d}.$$
Contract the input with $E e_{i_k}$ at slot $k\in S$ and $u$ at every other slot. On symmetric input this is precisely degree $m$ of $K_\omega$, by expanding the exponential and using $\binom md (j)_d/m!=\binom jd/(m-d)!$. On general input it intertwines permutations of the first $m$ positions and averages over the last $j-m$.

For two independently successful paths the tensor $(B_\omega\otimes B_{\omega'})U$ is simultaneously symmetric, hence is a polynomial in an $m$ by $m$ matrix $Y$. It is computable with only polynomial overhead. In detail, form
$$M=(L u+z r E)\,Y\,(L' u'+w r E')^T,$$
where a vector in a matrix sum is repeated across all $m$ columns. In $f(uu'^T+v M)$ take the coefficient of $v^m z^d w^{d'}$, multiply by $(j)_d(j)_{d'}$, and sum over $d,d'$. Multiply by
$$C_\omega C_{\omega'}/\big(\sqrt{j!}\,(m!)^{3/2}\binom jm\big).$$
Indeed the $v$ coefficient chooses the first $m$ slots up to the binomial factor by simultaneous symmetry. The other two markers choose the row and column subsets independently. The prefactor includes conversion of the output tensor back to a polynomial. Truncation in three scalar variables suffices even with cancellations. Xu allows arbitrary hardwired complex constants.

## 4. The precise output restriction and its removal

Let $C$ be the sum of all transpositions of the **row slots**. It commutes with simultaneous permutations. Put $D=\binom j2 I-C$. Require $U$ to have support on at most $N^{2\delta}$ distinct **nonzero eigenvalues** of $D$, plus the zero space. This hypothesis is on the centered degree component of the sum, independent of the gate types used to compute it. In the inhomogeneous application impose it for each $j\ge\eta N$. The zero space is exactly the separately symmetric sector, since each $I-(ab)$ is positive semidefinite and row symmetry plus simultaneous symmetry implies column symmetry.

For example this includes every tensor with symmetric-group types having first row at least $j-\lfloor N^{\delta/2}\rfloor$. Indeed the transposition class sum acts on type $\theta$ by the sum of the column-minus-row contents of its Young diagram (the usual Young seminormal basis formula, summing the Jucys–Murphy elements). For a fixed number $l$ of boxes below the first row the remaining sum is an integer of magnitude at most $l(l+1)$, giving $O((1+N^{\delta/2})^3)$ values altogether. This example is optional. The theorem uses just the explicit eigenvalue count.

If $\Lambda$ is the nonzero support, apply
$$\prod_{\rho\in\Lambda}(I-D/\rho).$$
The result is the orthogonal projection $U_0$ on the separately symmetric space. We use nonuniform constants, with no algorithm for finding $\Lambda$ required. This filter can be computed by small **sums**. Expand in words of transpositions of length at most $r_0=|\Lambda|$. Each word moves at most $2r_0$ row slots. To read a word back as a polynomial, evaluate on $X^{\otimes j}/\sqrt{j!}$, thereby automatically symmetrizing simultaneous positions. Expose the $k\le 2r_0$ affected matrix indices in the original tensor by taking $k$ ordered partial derivatives of $f$. Multiply by the $k$ corresponding entries with row labels permuted as prescribed, sum over the $N^{2k}$ lists and divide by $(j)_k$. Simultaneous symmetry gives exactly this formula, including repeated indices. Each derivative can be obtained as the coefficient of $z_1\cdots z_k$ in $f(X+\sum z_i E_i)$ modulo the individual squares. To keep **each circuit** polynomial size, use instead the alternating subset sum of $[z^k]f(X+z\sum_{i\in S} E_i)$ over $S\subseteq[k]$, with sign $(-1)^{k-|S|}$. This costs $2^k$ summands of polynomial size. In total the count increases by at most $N^{O(r_0)}$ and the size power by an absolute constant. Even though a single word may leave the simultaneous invariant space, the full central filter preserves it.

## 5. Applying the permanent bound

We have $\langle U,G\otimes G\rangle=\langle U_0,G\otimes G\rangle$. Insert the two independent resolutions from §2. Failure of either scan costs $e^{-\Omega(m)}\|U_0\|$ by Cauchy and contraction. On success the image of $G\otimes G$ is a scalar multiple of the unit tensor corresponding to $\mathrm{Per}_m(Y)/\sqrt{m!}$. Pairing keeps only degree $m$ on each side. On $U_0$ the map in §3 is the product of the two degree projections of the path maps. Its integrated squared norm is at most $\|U_0\|^2$.

For each fixed pair of paths the output has size at most $m^{p'}$ per summand for some fixed $p'$ depending only on $p$, by §§1,3,4. Take Xu's exponent $\gamma>0$ for that power, decreased below one if necessary. Choose $0<\delta<\gamma/80$. Then the log count is at most $O(N^{2\delta}\log N)=o(m^\gamma)$. Xu bounds the success pairing by $2^{-m^\gamma}\|U_0\|$ after integrating by Cauchy. Divide by $\|H\|^2$, absorb polynomial loss, and use $\|U_0\|\le\|Q\|$. This proves X5. In particular the theorem covers fully separate symmetry, and arbitrary mixtures of a small number of nonzero eigenvalues even far from that symmetry.

## Where unrestricted hardness stands

There are two traps. The map in §3 before the filter can detect symmetry under the two blocks of slots separately without symmetry across their cut. For $j=2,m=1$, the row tensor $e_1\otimes e_2-e_2\otimes e_1$ pairs to zero with every symmetric tensor, yet inserting $e_1$ in slot one and filler $e_2$ in slot two gives one. Its tensor square is simultaneously invariant. Also if $l$ marked slots all ask for one repeated coordinate, the chance a random $m$-set contains it is $m/N$, not $(m/N)^l$. Thus neither a numerator identity nor the needed second moment follows from treating selected positions as independent. Projecting the entire unrestricted circuit first would require a better circuit construction or a different estimate. The counterexamples concern proof steps, not the unrestricted conjecture.

We can narrow the unrestricted upper range from [X3](../03/Cells.md). Let $\gamma_0\in(0,1)$ be an admissible Xu exponent for size power $p+1$. For any $0<\beta<\gamma_0$, **all** Xu tests with a sufficiently small positive count exponent have stretched exponentially small cosine whenever
$$|\tau|\ge N^{3/2-\beta}.$$
In the X3 proof take $\beta<\xi<\gamma_0$ and cut at deficit $N^\xi$. In units of the unprojected top norm the tail is bounded by $\sum_{l\ge N^\xi}(2N^\beta)^l/l!=e^{-\Omega(N^\xi\log N)}$ by Stirling and the ratio test. The head costs at most $\exp(2N^\beta+O(N^\xi\log N))\,2^{-(N/2)^{\gamma_0}}$ by the minor argument. The projected top retains $b_N\to1/2$. The count exponent and final hardness exponent can both be chosen below $\xi$. No such cut reaches the interior saddle at fixed $c$.
