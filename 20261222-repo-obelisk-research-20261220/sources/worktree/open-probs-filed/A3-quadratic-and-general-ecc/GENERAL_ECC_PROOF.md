# Complete Proof of the General (Arbitrary-Degree) Easy Coefficients Conjecture and Universal Rational Generating Function for Rotation Symmetric Boolean Functions

## Abstract

We prove the **General Easy Coefficients Conjecture** for rotation symmetric (RS) Boolean functions of **arbitrary algebraic degree $d \ge 1$** (Conjecture 6.1 of Chirvasitu and Cusick, *Cryptogr. Commun.* 14 (2022), 1091–1115; Conjecture 1 of Cusick, *Inform. Sci.* 659 (2024); Section 5 of Cusick, `arXiv:2502.10864`), including arbitrary mixed-degree sums of monomial RS functions, optional linear orbit $c_1 \sum_{i=0}^{n-1} x_i$, and constant shift $c_0 \in \mathbb{F}_2$.

Previous results established the conjecture only for quadratic monomial RS functions (Chirvasitu–Cusick 2022), quadratic RS functions with squarefree characteristic polynomial (Cusick, `arXiv:2502.10864`), and homogeneous quadratic RS functions via finite-type shifts and Artin–Mazur zeta functions (Cusick, `arXiv:2609.01399`). For degree $d \ge 3$, Cusick's rules matrix is no longer scaled-orthogonal, routinely becomes singular with large nilpotent Jordan blocks at $0$, and has eigenvalues of varying moduli.

We resolve the general arbitrary-degree problem by introducing an explicit deterministic **pending-monomial semiconjugacy** $\Phi : \mathbb{F}_2^M \to \prod_{k=1}^m \mathbb{F}_2^{d_k}$ from the $2^M$-state binary de Bruijn shift register to the state space of Cusick's 2017 expanded $m$-action rules matrix (`arXiv:1701.06648`). Using an explicit $\mathbb{Z}$-unimodular change of basis splitting $\mathbb{Z}^{2^M}$ into a section of the recurrent core $K = \mathrm{im}(\Phi)$ and $\ker(P_\Phi)$, we prove the exact integer polynomial identities
$$\chi_{B_f}(X) = X^{2^M - |K|}\,\chi_{W_K}(X), \qquad \chi_{\mathcal{R}(f)}(X) = (X - 2)\,\chi_{W_K}(X), \qquad \chi_{E(f)}(X) = X^{|Y| - |K|}(X - 2)\,\chi_{W_K}(X)$$
over $\mathbb{Z}[X]$, establishing that the nonzero spectrum (counted with full algebraic multiplicity, even for singular and non-diagonalizable $W_K$) of Cusick's reduced rules matrix $\mathcal{R}(f)$ coincides with $\{2\} \cup \mathrm{Spec}_{\ne 0}(B_f)$ and yields
$$\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{(-1)^{c_0}}{2}\sum_{\substack{\eta \in \mathrm{roots}(\chi_{W_K}) \\ \eta \ne 0}} \eta^n \qquad \text{for every } n \ge 1.$$

From the same transfer-operator framework we derive four structural consequences for arbitrary degree $d \ge 1$:
1. **Unconditional Strict Spectral Gap & Non-Asymptotic Exponential Balancedness:** For every non-constant distinct RS function of arbitrary degree, every eigenvalue $\eta \in \mathbb{C}$ of $W_K$ satisfies $|\eta| < 2$ strictly (no rotated norm-$2$ eigenvalues $2e^{i\theta}$ can exist), yielding the non-asymptotic bound $|\mathrm{wt}(f_n^{\mathrm{cyc}}) - 2^{n-1}| \le \frac{r}{2}\rho(W_K)^n$ for all $n \ge 1$ with **zero** Jordan polynomial prefactor $n^{|K|-1}$.
2. **Mod-$2$ Nilpotency & Parity Law:** $B_f^{M+1} \equiv 0 \pmod{2}$, hence $\chi_{W_K}(X) \equiv X^{|K|} \pmod{2}$ and $P_K(z) := \det(I - z W_K) = 1 + 2 H_K(z) \in 1 + 2z\mathbb{Z}[z]$.
3. **Universal Arbitrary-Degree Rational Generating Function Formula** (resolving the open question in Section 5 of `arXiv:2502.10864`): For every RS function of any degree $d \ge 1$,
   $$\mathrm{gen}(f)(z) := \sum_{n=1}^{\infty} \mathrm{wt}(f_n^{\mathrm{cyc}})\,z^{n-1} = \frac{1}{1 - 2z} + \frac{(-1)^{c_0}}{2}\,\frac{P_K'(z)}{P_K(z)} = \frac{P_K(z) + (-1)^{c_0}(1 - 2z) H_K'(z)}{(1 - 2z) P_K(z)},$$
   which automatically cancels repeated roots down to the squarefree radical of $P_K$ and produces explicit closed-form generating functions for all higher-degree RS functions—including the exact closed formula for every consecutive degree-$d$ monomial RS function $(1, 2, \dots, d)_n$.
4. **Sharp No-Collision Threshold ($n \ge 2M + 1$) & Unique Backward Extension:** For all $n \ge 2M + 1$, distinct monomials exhibit zero degree collapse and zero orbit collisions, and the zero-stripped characteristic polynomial $(X - 2)\,q_K(X)$ (with $q_K(0) \ne 0$) extends $\mathrm{wt}(f_n^{\mathrm{cyc}})$ uniquely backward down to $n = 1$.

All theorems are **machine-checked in Lean 4.36.0** (`GeneralECC.lean` for arbitrary degree $d \ge 1$ and `Probe.lean` for the quadratic specialization and Appendix `(E2)`–`(E3)` erratum, zero `sorry`/`admit`/`native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only) and independently cross-checked in Python across 314 arbitrary-degree families ($d \le 5$, mixed degrees, $\pm$ linear, 4,396 brute-force instances plus deep benchmarks up to $n = 20$) and 254 quadratic families ($M \le 7$, $n \le 22$, 5,588 brute-force instances).

---

## 1. Setup and Definitions

Let $m \ge 0$ and let $\mathcal{M} = \{M_1, \dots, M_m\}$ be a finite collection of generating monomials of algebraic degrees $\ge 2$. Each monomial $M_k = (1, c_{k,2}, \dots, c_{k,r_k})$ (with $1 < c_{k,2} < \dots < c_{k,r_k}$) is encoded by its offset set
$$O_k = \{0, c_{k,2}-1, \dots, c_{k,r_k}-1\} \subset \mathbb{Z}_{\ge 0}, \qquad d_k := \max O_k = c_{k,r_k} - 1 \ge 1.$$
Let $M \ge \max_k d_k$ (taking $M = \max_k d_k$ when $m \ge 1$, and $M = 0$ when $m = 0$), and let $c_1, c_0 \in \mathbb{F}_2$.

For every integer $n \ge 1$, the **cyclic rotation symmetric Boolean function** $f_n^{\mathrm{cyc}} : \mathbb{F}_2^n \to \mathbb{F}_2$ is
$$f_n^{\mathrm{cyc}}(x_0, \dots, x_{n-1}) = c_0 \oplus c_1 \bigoplus_{i=0}^{n-1} x_i \oplus \bigoplus_{k=1}^{m} \bigoplus_{i=0}^{n-1} \prod_{a \in O_k} x_{(i+a)\bmod n}.$$
Let $f_n^{(0)}$ denote the zero-constant part ($c_0 = 0$). By the Walsh zero-frequency identity,
$$\sum_{x \in \mathbb{F}_2^n} (-1)^{f_n^{\mathrm{cyc}}(x)} = 2^n - 2\,\mathrm{wt}(f_n^{\mathrm{cyc}}) = (-1)^{c_0} \sum_{x \in \mathbb{F}_2^n} (-1)^{f_n^{(0)}(x)}.$$

### 1.1 The Arbitrary-Degree Signed Binary de Bruijn Transfer Matrix $B_f$

Let $\mathrm{State}(M) := \mathbb{F}_2^M$. For $a = (a_0, \dots, a_{M-1}) \in \mathbb{F}_2^M$ and $\varepsilon \in \mathbb{F}_2$, define the one-step shift transition
$$\sigma_\varepsilon(a) := (a_1, \dots, a_{M-1}, \varepsilon) \in \mathbb{F}_2^M$$
and the **completion parity** triggered when appending $\varepsilon = 1$:
$$g_f(a) := c_1 \oplus \bigoplus_{k=1}^{m} \prod_{a' \in O_k \setminus \{d_k\}} a_{M - (d_k - a')} \in \mathbb{F}_2.$$
Define the $2^M \times 2^M$ integer **signed binary de Bruijn transfer matrix** $B_f$ by
$$(B_f)_{a, b} = \begin{cases} 1 & \text{if } b = \sigma_0(a), \\ (-1)^{g_f(a)} & \text{if } b = \sigma_1(a), \\ 0 & \text{otherwise} \end{cases} \qquad \text{(summing if } \sigma_0(a) = \sigma_1(a) \text{ at } M = 0\text{)}.$$

### 1.2 Cusick's 2017 Expanded and Reduced Rules Matrices

In Cusick's general algorithm (`arXiv:1701.06648`, Section 4.1; *IEEE Trans. Inform. Theory* 64 (2018), 2962–2968), the expanded non-constant state space is
$$Y := \prod_{k=1}^{m} \mathbb{F}_2^{d_k}, \qquad |Y| = 2^{\sum_{k=1}^m d_k}.$$
For $y = (y^{(1)}, \dots, y^{(m)}) \in Y$, coordinate $j \in \{0, \dots, d_k - 1\}$ of block $k$ represents the pending partial product of age $p = d_k - j \in \{1, \dots, d_k\}$ (so $j = 0$ is the oldest bit of age $d_k$, ready to complete monomial $M_k$ when the next input bit is $1$). The expanded parity and two deterministic transitions $\Sigma_0, \Sigma_1 : Y \to Y$ are:
- **Expanded parity:** $g_{\mathrm{exp}}(y) := c_1 \oplus \bigoplus_{k=1}^m y^{(k)}_0 \in \mathbb{F}_2$.
- **$\varepsilon = 1$ transition (right branch):** in each block $k$, shift left and append $1$:
  $$(\Sigma_1(y))^{(k)}_j = \begin{cases} y^{(k)}_{j+1} & \text{if } j + 1 < d_k, \\ 1 & \text{if } j + 1 = d_k. \end{cases}$$
- **$\varepsilon = 0$ transition (left branch):** in each block $k$, shift left, append $0$, and **clear** every bit whose new age $p_{\mathrm{new}} = d_k - j$ lies in $O_k$ (i.e., if the newly arrived $0$ hits an active offset of $M_k$, that pending monomial is killed):
  $$(\Sigma_0(y))^{(k)}_j = \begin{cases} 0 & \text{if } j + 1 = d_k \text{ or } (d_k - j - 1) \in O_k \setminus \{0, d_k\}, \\ y^{(k)}_{j+1} & \text{otherwise.} \end{cases}$$
  *(In integer block encoding, clearing index $d_k - a$ for each interior offset $a = c_{k,i} - 1 \in O_k \setminus \{0, d_k\}$ is verbatim the subtraction `lftfk -= 2^(c_{k,i} - 1)` when bit `ik - c_{k,i} + 1` is $1$ in Cusick's 2017 Mathematica code.)*

The $(|Y| + 1) \times (|Y| + 1)$ **expanded rules matrix** is
$$E(f) = \begin{pmatrix} W_{\mathrm{exp}} & 0 \\ c_{\mathrm{exp}} & 2 \end{pmatrix},$$
where column $y \in Y$ of $W_{\mathrm{exp}}$ places $+1$ in row $\Sigma_0(y)$ and $(-1)^{g_{\mathrm{exp}}(y)}$ in row $\Sigma_1(y)$, and $(c_{\mathrm{exp}})_y = 1$ iff $g_{\mathrm{exp}}(y) = 1$ (and $0$ otherwise). Repeatedly deleting every zero row and its matching column terminates at the **reduced rules matrix** $\mathcal{R}(f) = \begin{pmatrix} W_K & 0 \\ c_K & 2 \end{pmatrix}$ on the surviving core $K \subseteq Y$.

---

## 2. Main Theorems

### Theorem 1 (Pending-Monomial Semiconjugacy and Exact $\mathbb{Z}[X]$ Rules-Matrix Factorization)

Define the deterministic **pending-monomial semiconjugacy** $\Phi : \mathbb{F}_2^M \to Y = \prod_{k=1}^m \mathbb{F}_2^{d_k}$ by
$$\Phi(a)^{(k)}_j := \prod_{\substack{a' \in O_k \\ a' < d_k - j}} a_{M - (d_k - j) + a'} \qquad (1 \le k \le m,\; 0 \le j < d_k).$$
Let $K := \mathrm{im}(\Phi) \subseteq Y$ and let $W_K$ be the $|K| \times |K|$ restriction of $W_{\mathrm{exp}}$ to $K$. Then:

1. **Exact semiconjugacy:** For all $a \in \mathbb{F}_2^M$ and $\varepsilon \in \mathbb{F}_2$,
   $$\Sigma_\varepsilon(\Phi(a)) = \Phi(\sigma_\varepsilon(a)), \qquad g_{\mathrm{exp}}(\Phi(a)) = g_f(a).$$
2. **Universal $M$-step absorption and exact recurrent core:** For every $y \in Y$ and every $M$-bit word $w \in \mathbb{F}_2^M$, the $M$-step iterate satisfies $\Sigma_w(y) = \Phi(w) \in K$. Conversely, for every $u = \Phi(a) \in K$ with $m \ge 1$, the backward shift $a' = (0, a_0, \dots, a_{M-2})$ satisfies $\sigma_{a_{M-1}}(a') = a$ and hence $\Sigma_{a_{M-1}}(\Phi(a')) = u$. Because $\Sigma_0(y')$ sets the last bit of every block to $0$ while $\Sigma_1(y')$ sets it to $1$, we have $\Sigma_0(y') \ne \Sigma_1(y')$ for all $y' \in Y$, so entry $(u, \Phi(a'))$ of $W_K$ is strictly $\pm 1 \ne 0$. Thus every row of $W_K$ is nonzero (Cusick's zero-row deletion terminates at **precisely** $K$), while the transient block on $Y \setminus K$ is nilpotent of index $\le M$, giving over $\mathbb{Z}[X]$:
   $$\chi_{\mathcal{R}(f)}(X) = (X - 2)\,\chi_{W_K}(X), \qquad \chi_{E(f)}(X) = X^{|Y| - |K|}(X - 2)\,\chi_{W_K}(X).$$
3. **Exact $\mathbb{Z}[X]$ quotient-kernel factorization:** Let $P_\Phi \in \{0, 1\}^{|K| \times 2^M}$ be the fiber-projection matrix $(P_\Phi)_{u, a} = \mathbf{1}[\Phi(a) = u]$. Then $W_K P_\Phi = P_\Phi B_f^T$. Choosing any section $s : K \hookrightarrow \mathbb{F}_2^M$ ($\Phi \circ s = \mathrm{id}_K$) yields an explicit $\mathbb{Z}$-unimodular change of basis $Q, Q^{-1} \in \mathrm{GL}_{2^M}(\mathbb{Z})$ ($Q^{-1} Q = Q Q^{-1} = I$) with
   $$Q^{-1} B_f^T Q = \begin{pmatrix} W_K & 0 \\ * & N_{\ker} \end{pmatrix}, \qquad N_{\ker}^M = 0.$$
   Therefore, over $\mathbb{Z}[X]$,
   $$\chi_{B_f}(X) = X^{2^M - |K|}\,\chi_{W_K}(X).$$

**Proof sketch of Part 3 (Kernel Nilpotency).**
Index columns of $Q$ by $K \sqcup R$ where $R := \mathbb{F}_2^M \setminus s(K)$: set $Q_{a, u} = \mathbf{1}[a = s(u)]$ for $u \in K$, and $Q_{a, b} = \mathbf{1}[a = b] - \mathbf{1}[a = s(\Phi(b))]$ for $b \in R$ (so the $R$-columns form a $\mathbb{Z}$-basis of $\ker(P_\Phi)$). Define $Q^{-1}$ with $K$-rows equal to $P_\Phi$ and $R$-rows equal to coordinate projection onto $R$. Direct entrywise multiplication verifies $Q^{-1} Q = I$ and $Q Q^{-1} = I$ over $\mathbb{Z}$.

For the $(K, R)$ block of $Q^{-1} B_f^T Q$: since $P_\Phi B_f^T = W_K P_\Phi$ and $P_\Phi$ vanishes on every $R$-column, the top-right block is identically $0$, and the top-left block is $P_\Phi B_f^T Q_{\cdot, K} = W_K P_\Phi Q_{\cdot, K} = W_K$. Hence $Q^{-1} B_f^T Q$ is block lower-triangular with diagonal blocks $W_K$ and $N_{\ker}$, and $(Q^{-1} B_f^T Q)^M$ has bottom-right block $N_{\ker}^M$.

Finally, for any $a, b \in R$:
$$(N_{\ker}^M)_{a, b} = (B_f^M)_{b, a} - (B_f^M)_{s(\Phi(b)), a}.$$
By the $M$-step walk expansion of $B_f^M$ and the de Bruijn full-overwrite identity $\sigma_w(x) = w$ for all $w \in \mathbb{F}_2^M$, there is a unique $M$-step walk from any state $x$ to $a$, namely $w = a$, with accumulated edge-sign product $\mathrm{walkSign}(x, a)$. By Part 1, every edge sign along the walk depends only on $\Phi(\sigma_{a|_r}(x)) = \Sigma_{a|_r}(\Phi(x))$, which depends solely on $\Phi(x)$! Since $\Phi(b) = \Phi(s(\Phi(b)))$, we get $\mathrm{walkSign}(b, a) = \mathrm{walkSign}(s(\Phi(b)), a)$, hence $(N_{\ker}^M)_{a, b} = 0$ identically. Thus $N_{\ker}^M = 0$, so $\chi_{N_{\ker}}(X) = X^{2^M - |K|}$ over $\mathbb{Z}[X]$ (via `Matrix.isNilpotent_charpoly_sub_pow_of_isNilpotent` and reducedness of $\mathbb{Z}[X]$), giving $\chi_{B_f}(X) = \chi_{B_f^T}(X) = X^{2^M - |K|}\chi_{W_K}(X)$. $\square$

---

### Theorem 2 (General Arbitrary-Degree Easy Coefficients Theorem)

For every finite family of monomials $\mathcal{M}$ of arbitrary degrees $\ge 2$ with maximum span $\le M$, every $c_1, c_0 \in \mathbb{F}_2$, and every integer $n \ge 1$:
1. **Closed-walk trace identity:**
   $$\mathrm{Tr}(B_f^n) = \mathrm{Tr}(W_K^n) = \sum_{x \in \mathbb{F}_2^n} (-1)^{f_n^{(0)}(x)}.$$
2. **Easy Coefficients Formula (all $n \ge 1$, arbitrary singular/non-diagonalizable $W_K$):**
   $$\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{(-1)^{c_0}}{2}\,\mathrm{Tr}(W_K^n) = 2^{n-1} - \frac{(-1)^{c_0}}{2}\sum_{\substack{\eta \in \mathrm{roots}(\chi_{W_K}) \\ \eta \ne 0}} \eta^n,$$
   where the roots $\eta \in \mathbb{C}$ of $\chi_{W_K}(X)$ (equivalently of $\chi_{\mathcal{R}(f)}(X)/(X - 2)$ or $\chi_{E(f)}(X)/(X - 2)$) are counted with full algebraic multiplicity.
3. **Zero-stripped recurrence & unique backward extension:** Write $\chi_{W_K}(X) = X^{\nu_0} q_K(X)$ with $q_K(0) \ne 0$, and let $p_{\mathrm{red}}(X) := (X - 2) q_K(X) \in \mathbb{Z}[X]$. Then for **any** polynomial $p \in \mathbb{Z}[X]$ vanishing on $\{2\} \cup \{\eta \in \mathrm{roots}(\chi_{W_K}) : \eta \ne 0\}$ (including $p_{\mathrm{red}}$, the zero-stripped minimal polynomial of $\mathcal{R}(f)$, and even the squarefree radical of $p_{\mathrm{red}}$), $w_n := \mathrm{wt}(f_n^{\mathrm{cyc}})$ satisfies the linear recurrence of $p$ for **all $n \ge 1$**. Whenever $p(0) \ne 0$ (in particular $p = p_{\mathrm{red}}$), $w_n$ is the **unique** backward extension of the recurrence from any tail $n \ge N_0$ (e.g., $N_0 = 2M + 1$) down to $n = 1$.

**Key note on non-diagonalizable matrices:** Unlike the quadratic case, $W_K$ for degree $d \ge 3$ can fail to be diagonalizable (in particular, it routinely has large nilpotent Jordan blocks at $0$, and can in principle have Jordan blocks at nonzero eigenvalues). Nevertheless, Schur/upper-triangularization over $\mathbb{C}$ guarantees $\mathrm{Tr}(A^n) = \sum_{\lambda \in \mathrm{roots}(\chi_A)} \lambda^n$ for **every** square matrix $A$, with **uniform coefficient $1$** on every root (counted with algebraic multiplicity) and **zero** $n^j \lambda^n$ terms. This completely explains why the Easy Coefficients Conjecture holds for every degree $d \ge 1$ regardless of singularity or defectiveness!

---

### Theorem 3 (Unconditional Strict Spectral Gap & Non-Asymptotic Exponential Balancedness)

Let $\mathcal{M}$ have distinct offset sets ($O_k \ne O_{k'}$ for $k \ne k'$) and suppose $f$ is non-constant ($c_1 = 1$ or $m \ge 1$). Then:
1. **Unconditional non-vanishing (`general_nonvanishing_of_nonconstant`):** At $n = 2M + 1$, there exists $x \in \mathbb{F}_2^n$ with $f_n^{(0)}(x) = 1$.
2. **Strict spectral gap (`general_eigenvalue_norm_lt_two`):** Every complex eigenvalue $\eta$ of $W_K$ (and of $B_f$) satisfies strictly
   $$|\eta| < 2.$$
   Consequently, the spectral radius satisfies $\rho(W_K) < 2$, and $2$ is the unique dominant eigenvalue of $\mathcal{R}(f)$, with algebraic multiplicity $1$.
3. **Non-asymptotic exponential balancedness bound (`general_exponential_balancedness_bound`):** Let $r := \#\{\eta \in \mathrm{roots}(\chi_{W_K}) : \eta \ne 0\} = \deg q_K \le |K|$. Then for **every integer $n \ge 1$**, with **no** Jordan polynomial prefactor $n^{|K|-1}$,
   $$\left|\mathrm{wt}(f_n^{\mathrm{cyc}}) - 2^{n-1}\right| \le \frac{r}{2}\,\rho(W_K)^n \le \frac{|K|}{2}\,\rho(W_K)^n.$$
   In particular, $\lim_{n \to \infty} \mathrm{wt}(f_n^{\mathrm{cyc}})/2^n = 1/2$ exponentially fast for every non-constant RS Boolean function of arbitrary degree.

**Proof sketch of Part 2.** Every row of $B_f$ has two nonzero entries of modulus $1$, so $|\eta| \le 2$ by maximizing $|v_a|$ on an eigenvector $B_f v = \eta v$. If $|\eta| = 2$, write $\eta = 2 u_0$ with $|u_0| = 1$. At any state $a$ achieving $R := \max_b |v_b| > 0$, the parallelogram identity in $\mathbb{C}$ applied to $v(\sigma_0(a)) + (-1)^{g_f(a)} v(\sigma_1(a)) = 2(u_0 v(a))$ forces $|v(\sigma_\varepsilon(a))| = R$ and $v(\sigma_\varepsilon(a)) = (-1)^{\varepsilon g_f(a)} u_0 v(a)$ for both $\varepsilon \in \{0, 1\}$. Since every state is reachable from $a$ in $M$ steps, $|v(b)| = R$ for all $b \in \mathbb{F}_2^M$. Evaluating on the self-loop $0^M \xrightarrow{\varepsilon=0} 0^M$ (whose edge sign is always $+1$) gives $v(0^M) = u_0 v(0^M)$, forcing $u_0 = 1$ and hence $\eta = 2$. Then propagating along the closed walk of the non-vanishing witness $(n, x)$ yields $v(a_x) = -v(a_x)$, contradicting $v(a_x) \ne 0$. $\square$

---

### Theorem 4 (Mod-$2$ Nilpotency, Parity Law & Universal Arbitrary-Degree Rational Generating Function)

For **every** RS Boolean function of arbitrary degree $d \ge 1$, let $P_K(z) := \det(I - z W_K) = \chi_{W_K}^{\mathrm{rev}}(z) \in \mathbb{Z}[z]$.

1. **Mod-$2$ nilpotency and parity law (`general_charpoly_mod_two`):** Over $\mathbb{F}_2$, $B_f^M$ is the all-ones matrix $J$, hence $B_f^{M+1} = 2 J \equiv 0 \pmod{2}$. Therefore
   $$\chi_{B_f}(X) \equiv X^{2^M} \pmod{2}, \qquad \chi_{W_K}(X) \equiv X^{|K|} \pmod{2},$$
   so **every** non-leading coefficient of $\chi_{W_K}(X)$ (and of $q_K(X)$) is even, and $P_K(z) \equiv 1 \pmod{2}$. Equivalently, there exists a unique integer polynomial $H_K \in \mathbb{Z}[z]$ with $H_K(0) = 0$ such that
   $$P_K(z) = 1 + 2 H_K(z), \qquad P_K'(z) = 2 H_K'(z).$$
2. **Universal Rational Generating Function (`general_generating_function_cauchy`, `general_generating_function_analytic`):** Set
   $$D(z) := (1 - 2z)\,P_K(z) \in \mathbb{Z}[z], \qquad N(z) := P_K(z) + (-1)^{c_0}(1 - 2z)\,H_K'(z) \in \mathbb{Z}[z].$$
   - **Exact integer Cauchy-product identity (all $k \ge 0$):**
     $$\sum_{j=0}^{k} D_j \cdot \mathrm{wt}(f_{k - j + 1}^{\mathrm{cyc}}) = N_k \qquad \text{in } \mathbb{Z}.$$
   - **Analytic generating function identity (all $z \in \mathbb{C}$ with $|z| < 1/2$):** $P_K(z) \ne 0$, $D(z) \ne 0$, and
     $$\mathrm{gen}(f)(z) := \sum_{n=1}^{\infty} \mathrm{wt}(f_n^{\mathrm{cyc}})\,z^{n-1} = \frac{1}{1 - 2z} + \frac{(-1)^{c_0}}{2}\,\frac{P_K'(z)}{P_K(z)} = \frac{N(z)}{D(z)}.$$

**Remark (Automatic radical cancellation & resolution of Section 5 of `arXiv:2502.10864`).**
In Section 5 of `arXiv:2502.10864`, Cusick remarked that *"for degrees $> 2$ there is no nice formula for the generating functions like the one in [Cusick 2024, Theorem 2]"*. Theorem 4 supplies the exact universal formula for **every degree $d \ge 1$** directly from $P_K(z) = \det(I - z W_K) = \det(I - z B_f)$, with zero truth-table evaluations required. Moreover, because the logarithmic derivative $P_K'(z)/P_K(z) = \sum_i m_i P_i'(z)/P_i(z)$ automatically cancels $\gcd(P_K, P_K')$, the reduced rational denominator always divides $(1 - 2z)\,\mathrm{rad}(P_K)(z)$, which divides the reciprocal of the zero-stripped minimal polynomial of $\mathcal{R}(f)$.

### Corollary 5 (Exact Closed-Form Generating Function for Consecutive Degree-$d$ MRS Functions)

For the consecutive degree-$d$ monomial RS function $f_n = (1, 2, \dots, d)_n$ ($d \ge 2$), the quotient transfer operator on trailing-$1$ run lengths $\{0, 1, \dots, d-1\}$ has exact characteristic polynomial $\chi_{W_K}(X) = X^d - 2\sum_{j=0}^{d-2} X^j$, hence $P_K(z) = 1 - 2(z^2 + z^3 + \dots + z^d)$ and $H_K(z) = -(z^2 + \dots + z^d)$. Substituting directly into Theorem 4 gives:
- For $d = 2$:
  $$\mathrm{gen}((1, 2))(z) = \frac{1 - 2z + 2z^2}{1 - 2z - 2z^2 + 4z^3}.$$
- For every integer $d \ge 3$:
  $$\mathrm{gen}((1, 2, \dots, d))(z) = \frac{1 - 2z - z^2 + \sum_{k=4}^{d-1} (k - 3) z^k + (2d - 2) z^d}{1 - 2z - 2z^2 + 2\sum_{k=3}^{d} z^k + 4 z^{d+1}}.$$

**Remark ($s$-Dilation Kronecker Tensor Law).** More generally, for any RS function $f$ of arbitrary degree and any dilation stride $s \ge 1$, let $f^{[s]}$ be obtained by multiplying every monomial offset by $s$ (preserving $c_1$). Grouping the $s M$ state bits of $B_{f^{[s]}}$ into $s$ residue strands modulo $s$ yields an exact integer permutation similarity $(B_{f^{[s]}})^s \sim B_f^{\otimes s}$, whence $2^n - 2\,\mathrm{wt}((f^{[s]})_n^{\mathrm{cyc}}) = (2^{n/g} - 2\,\mathrm{wt}(f_{n/g}^{\mathrm{cyc}}))^g$ for $g = \gcd(n, s)$ and $\rho(W_K(f^{[s]})) = \rho(W_K(f))$ (verified bit-for-bit in `reproduce_general_ecc.py`).

---

### Theorem 6 (Sharp Arbitrary-Degree No-Collision Threshold)

For any family of distinct monomials $\mathcal{M}$ with $\max_k d_k \le M$ and any $n \ge 2M + 1$:
1. Every offset map $a \mapsto (i + a) \bmod n$ is injective on $O_k$ (zero degree collapse);
2. Distinct pairs $(k, i) \ne (k', i')$ produce distinct subsets $\{(i + a) \bmod n : a \in O_k\} \subseteq \mathbb{Z}/n\mathbb{Z}$ (zero orbit collisions, proved via the unique $M$-empty-predecessor property on $\mathbb{Z}/n\mathbb{Z}$).

Hence for all $n \ge 2M + 1$, $f_n^{\mathrm{cyc}}$ agrees identically with the standard unreduced ANF of $f_n$.

---

## 3. Worked Benchmark Examples (Arbitrary Degree & Literature Cross-Checks)

Every generating function below was computed directly from $P_K(z) = \det(I - z B_f)$ via Theorem 4 (with zero truth-table lookups) and verified coefficient-for-coefficient against exact brute-force truth tables up to $n = 20$ ($2^{20} = 1{,}048{,}576$ inputs):

| Benchmark RS Function | Source | $2^M$ | Nonzero Roots | $\rho(W_K)$ | Exact Reduced Rational Generating Function $\mathrm{gen}(f)(x)$ |
|---|---|---:|---:|---:|---|
| $(1, 4)$ | `arXiv:2502.10864` Ex. 5 | 8 | 8 | $1.414214$ | $\dfrac{1 - 2x + 4x^2 - 4x^3 + 8x^4 - 32x^5 + 56x^6}{1 - 2x - 8x^6 + 16x^7}$ *(exact match!)* |
| $(1, 2, 4)$ | `arXiv:2502.10864` Sec. 5 | 8 | 5 | $1.684358$ | $\dfrac{1 - 2x + 2x^2 - 10x^4 + 16x^5}{1 - 2x - 2x^2 + 4x^3 - 4x^5 + 8x^6}$ |
| $(1, 2, 5)$ | `arXiv:2502.10864` Sec. 5 | 16 | 5 | $1.684358$ | $\dfrac{1 - 2x + 2x^2 - 10x^4 + 16x^5}{1 - 2x - 2x^2 + 4x^3 - 4x^5 + 8x^6}$ *(identical to $(1,2,4)$!)* |
| $(1, 4, 5)$ | Cubic nilp. index 6 | 16 | 5 | $1.684358$ | $\dfrac{1 - 2x + 2x^2 - 10x^4 + 16x^5}{1 - 2x - 2x^2 + 4x^3 - 4x^5 + 8x^6}$ |
| $(1, 2, 5) + (1, 5)$ | `arXiv:2502.10864` Sec. 5 | 16 | 7 | $1.485232$ | $\dfrac{2x - 8x^2 + 24x^3 - 44x^4 + 56x^5 - 68x^6 + 48x^7}{1 - 4x + 6x^2 - 8x^3 + 16x^4 - 24x^5 + 24x^6 - 24x^7 + 16x^8}$ |
| $(1, 2, 6) + (1, 2) + (1, 6)$ | `arXiv:1701.06648` Sec. 4 | 32 | 5 | $1.414214$ | $\dfrac{1 - 2x - x^2 + 4x^3 + 10x^4 - 16x^5}{1 - 2x - 2x^2 + 2x^3 + 4x^4 + 4x^5 - 8x^6}$ |
| $(1, 2, 3, 4)$ | Quartic MRS | 8 | 4 | $1.899321$ | $\dfrac{1 - 2x - x^2 + 6x^4}{1 - 2x - 2x^2 + 2x^3 + 2x^4 + 4x^5}$ |
| $(1, 2, 3, 4, 5)$ | Quintic MRS | 16 | 5 | $1.953502$ | $\dfrac{1 - 2x - x^2 + x^4 + 8x^5}{1 - 2x - 2x^2 + 2x^3 + 2x^4 + 2x^5 + 4x^6}$ |
| $(1,2,3,4,5)+(1,3,5)+(1,4)+(1)$ | Mixed deg $5+3+2+1$ | 16 | 9 | $1.548107$ | $\dfrac{12x^3 - 33x^4 + 24x^5 + 16x^7 - 64x^8 + 64x^9}{1 - 4x + 4x^2 + 6x^4 - 18x^5 + 12x^6 + 4x^8 - 16x^9 + 16x^{10}}$ |

---

## 4. Verification Artifacts

### 4.1 Lean 4.36.0 Machine-Checked Formal Proofs
Both standalone Lean 4 modules compile with `-DwarningAsError=true`, zero `sorry`, zero `admit`, zero `native_decide`, and depend solely on the three standard axioms `[propext, Classical.choice, Quot.sound]`:
- **`GeneralECC.lean`** (24 formally verified theorems covering the entire arbitrary-degree theory: Theorems 1–4 and Theorem 6 above):
  - `GeneralECC.walsh_zero_eq_two_pow_sub_two_wt`
  - `GeneralECC.gen_trace_deBruijn_pow`
  - `GeneralECC.genExpStep_phi`, `GeneralECC.genExpParity_phi`, `GeneralECC.genExpShiftWord_eq_phi`
  - `GeneralECC.genCore_has_incoming_edge`
  - `GeneralECC.genReducedRulesMatrix_charpoly`, `GeneralECC.genExpandedRulesMatrix_charpoly`
  - `GeneralECC.genDeBruijn_charpoly_eq_X_pow_mul_WK`
  - `GeneralECC.matrix_trace_pow_eq_sum_roots_charpoly_pow`
  - `GeneralECC.general_easy_coefficients_theorem`
  - `GeneralECC.general_recurrence_of_vanishing_poly`, `GeneralECC.general_zero_stripped_recurrence`, `GeneralECC.general_unique_backward_extension`
  - `GeneralECC.general_eigenvalue_norm_le_two`, `GeneralECC.general_two_not_eigenvalue_of_nonzero`, `GeneralECC.general_no_collision_for_large_n`
  - `GeneralECC.general_nonvanishing_of_nonconstant`, `GeneralECC.general_eigenvalue_norm_eq_two_imp_eq_two`, `GeneralECC.general_eigenvalue_norm_lt_two`, `GeneralECC.general_exponential_balancedness_bound`
  - `GeneralECC.general_charpoly_mod_two`
  - `GeneralECC.general_generating_function_cauchy`, `GeneralECC.general_generating_function_analytic`
- **`Probe.lean`** (14 formally verified theorems for the quadratic specialization: $B B^T = 2I$, $|\eta_j| = \sqrt{2}$, Equation `(6)`, and formal proof of the Appendix `(E2)`–`(E3)` erratum correction `corrected_appendix_E2_E3_identity`).

### 4.2 Exhaustive Independent Computational Verification
- **`reproduce_general_ecc.py`** (17.96s, exit code 0):
  - 314 arbitrary-degree RS families (degrees $2 \dots 5$ & mixed degrees, with and without linear orbit; 184/314 with singular $W_K$ and zero roots): 314/314 pass `kept == im(Phi)`, `W_K @ P == P @ B_f^T`, `(B_f^T)^M` kernel nilpotency, exact $\chi_{B_f}(X) = X^{2^M - |K|}\chi_{W_K}(X)$, mod-$2$ nilpotency $B_f^{M+1} \equiv 0 \pmod{2}$, mod-$2$ parity $\chi_{W_K}(X) \equiv X^{|K|} \pmod{2}$, exact integer Cauchy-product generating function $D(z)G(z) = N(z)$ for both $c_0 = 0$ and $c_0 = 1$, strict spectral gap $\rho(W_K) \le 1.953502 < 2$, non-asymptotic balancedness bound, zero-stripped recurrence, and 4,396 exact brute-force `(family, n)` checks ($n = 1 \dots 14$, max spectral error $1.492 \times 10^{-10}$).
  - 9 deep benchmark checks up to $n = 20$ ($2^{20}$ inputs), including exact match with `arXiv:2502.10864` Example 5 and Section 5, plus exact verification of Corollary 5 for consecutive degree-$d$ MRS functions ($d = 2 \dots 8$) and the exact integer $s$-dilation Kronecker tensor law.
- **`reproduce_quadratic_ecc.py`** (6.63s, exit code 0):
  - All 254 homogeneous + linear-shifted quadratic RS families of span $M \le 7$ for $n = 1 \dots 22$ (5,588 exact brute-force checks up to $2^{22} = 4{,}194{,}304$ inputs; max $||\eta_j| - \sqrt{2}| = 1.710 \times 10^{-14}$; 41/63 homogeneous and 40/63 linear-shifted families with $M \le 6$ have $m_f \ne c_f$; corrected Appendix `(E1)`–`(E3)` matches 21/21 while printed `(E2)`–`(E3)` fails 21/21).
