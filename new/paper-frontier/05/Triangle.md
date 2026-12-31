# U4 · What the actual triangle adds at high charge

The [rectangle correction](Correction.md) does not apply on the original ordered support. Here is a replacement. Fix $n\ge3$, **every** cell $i\le j$ with positive real weight $A_{ij}$, zero offsets, unit row and column boundary multiplied by $k$, and the convention of [U2](Bigons.md). Write
$$B_k=\prod_i (A_{ii}^k/k!),\qquad
q=k^{1-2/n},\qquad g^n=A_{1n}\prod_{i=1}^{n-1} A_{i,i+1}\bigg/\prod_{i=2}^{n-1} A_{ii}.$$
Then
$$\log(Z_0 W_k/B_k)=n g q+O(1+\log k+ k^{1-4/n}).$$
In particular the normalized moment divided by the minimum coefficient grows without bound. Its leading logarithmic correction comes from the chain $1\to2\to\cdots\to n$ closed by the **single reverse edge** $n\to1$, even though the sole minimum filling is diagonal. The result also holds with any other off-diagonal entries deleted as long as this chain and shortcut remain. This is a fixed-size high-charge theorem, with no dimension-uniform error claimed.

**First proof.** Use nonnegative forward and reverse counts for every face as in U1. Interpret each off-diagonal forward count as an arc $i\to j$ and each reverse count as $j\to i$. Equal row and column targets force flow conservation. If $m_i$ is the signed sum in off-diagonal row $i$, the signed diagonal count is $k-m_i$. For $a=A_{ii}$ its integrated contribution is $I_{|k-m_i|}(2a)$, where
$$I_r(2a)=\sum_{h\ge0}a^{r+2h}/(h!(r+h)!).$$
Dividing by $a^k/k!$ bounds it above by $e^{a^2+2a}(k/a)^{m_i}$ for large $k$, uniformly in the counts. For $m_i\le k$ use the factorial ratio and bound the series by its first term times $e^{a^2}$. Otherwise use $I_r(2a)\le e^{2a}$ and $k!\le k^k$, $k\ge a$.

Multiply the arc weights by potential ratios $v_i/v_j$ in their traversal directions, which telescope by conservation. Put $v_i=u_i k^{2(i-1)/n}$. The resulting forward and reverse rates for $i<j$ are
$$f_{ij}=\frac{A_{ij}}{A_{ii}}\frac{u_i}{u_j}k^{1-2(j-i)/n},\qquad
r_{ij}=\frac{A_{ij}^2}{f_{ij}}.$$
Choose the positive $u_i$ recursively so that the consecutive forward rates equal $gq$. Their product times $r_{1n}$ equals $(gq)^n$, so the closing reverse rate equals $gq$ too. Every other rate is $O(k^{1-4/n})$. Discard conservation for an upper bound and sum the exponential series. For the lower bound take $\lfloor gq\rfloor$ copies of the displayed cycle only, and use the minimum diagonal counts. The internal $m_i$ equal this integer, the end values vanish. Replacing the diagonal falling factorials by powers costs $O(q^2/k)$ in log by summing $\log(1-h/k)$, and Stirling on the $n$ arc factorials costs $O(1+\log k)$. This proves the estimate.

## Full relative asymptotic by a finite saddle

There is also a relative $1+o(1)$ formula, so large higher-order exponent corrections need not be discarded. Use $2n-1$ coordinates consisting of the row sums and the first $n-1$ row-minus-column sums. Put $e_n'=0$, $e_i'$ the standard basis for $i<n$, and $d_{ij}=(e_i,e_i'-e_j')$. Put $b=(\mathbf1,0)$. For the unique real vector $\theta$ solving
$$\sum_{i\le j}d_{ij}(\lambda_{ij}^+-\lambda_{ij}^-)=kb,\qquad
\lambda_{ij}^\pm=A_{ij}\exp(\pm d_{ij}\cdot\theta),$$
write $\Phi=\sum_{i\le j}(\lambda_{ij}^++\lambda_{ij}^-)-k b\cdot\theta$. Then
$$Z_0 W_k\sim \frac{\exp\Phi}{(2\pi k)^{n/2}(2\pi gq)^{(n-1)/2}\sqrt n}.$$
The Hessian of $\Phi$ is positive definite because the diagonals and consecutive edges span. The objective is coercive since in any direction at least one absolute pairing grows linearly in norm. Thus the minimizer exists and is unique.

**Scales.** Parametrize forward diagonal rates as $k e^{z_i}$ and forward off-diagonals as $e^{z_i} f_{ij}$ with $u_n=1$. These are exactly the above exponential coordinates by using row potentials $\log(k/A_{ii})+z_i$ and difference potentials $\log(v_i/v_n)$. Divide the row equations by $k$ and the difference equations by $q$. They extend analytically to $\epsilon=k^{-1/n}=0$. At zero the rows require $z_i=0$ and the difference equations require conservation on the dominant cycle, giving the $u_i$ above. The Jacobian in $z_i,\log u_i$ is block triangular with identity first block and $g$ times the reduced cycle Laplacian second block. Hence by the implicit function theorem the solutions converge to these values, with errors $O(\epsilon^2)$ since all perturbations start at that order.

**Local limit.** Independent Poisson counts of the two signs with these means hit the required signed totals with probability $e^{-\Phi}Z_0 W_k$, exactly by expanding the mass function. In Fourier inversion rescale row angles by $1/\sqrt k$ and difference angles by $1/\sqrt q$. The limiting covariance after rescaling is block diagonal, with identity and $g$ times the reduced cycle Laplacian. Cross terms vanish as $O(\sqrt{q/k})$. Taylor remainders vanish on compact sets since each jump in rescaled coordinates tends to zero and total rescaled variance is bounded.

For domination take as torus coordinates the phases of the diagonal and consecutive forward edges. Their integer transformation has determinant of absolute value one by taking successive differences along the path. On the principal cube the modulus is bounded by the exponential of minus a positive constant times $k$ times the squared diagonal phases plus $q$ times the squared consecutive phases, both terms with negative sign, by $1-\cos t\ge 2t^2/\pi^2$. After the two scalings this is an integrable Gaussian bound. The change between scaled coordinates and scaled edge phases has a nonsingular limit. The determinant of the reduced cycle Laplacian is $n$ by deleting one cycle edge for each tree. The Gaussian integral gives the displayed prefactor.

At three levels the unadjusted potentials already give $\Phi$ to $o(1)$. Indeed the diagonal terms cost $O(k\epsilon^4)$ by stationarity of $e^z-z$ at zero, the perturbed main arc rates change by $O(q\epsilon^2)$, and the other rates vanish. Stirling gives the explicit specialization
$$Z_0 W_k/B_k\sim \exp(3gk^{1/3})/(2\pi\sqrt3\,gk^{1/3}).$$
For all weights one, conservation leaves a single signed integer $m$. The numerator is exactly $I_k(2)^2\sum_{m\in\mathbb Z}I_{|k-m|}(2)I_{|m|}(2)^3$. This independent series is checked in [the replay](checks.py). At two levels the only possible net off-diagonal current vanishes, as [U3](Correction.md) shows. That is why the growing scale starts at three.
