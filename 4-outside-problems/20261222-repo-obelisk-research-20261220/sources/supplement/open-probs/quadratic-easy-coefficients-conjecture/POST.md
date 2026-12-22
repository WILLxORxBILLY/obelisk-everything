# Proof, Affine Generalization, Appendix Erratum Correction, and Lean 4 Formalization of the Quadratic Easy Coefficients Conjecture

## Main Result

The **Quadratic Easy Coefficients Conjecture** (Conjecture 1 of T. W. Cusick, *Recursions for quadratic rotation symmetric functions weights*, `arXiv:2502.10864`, *Discrete Applied Mathematics* 378 (2026), 93–101) is **true in full generality**, including all cases where the characteristic polynomial $c_f(x)$ has repeated roots ($m_f(x) \ne c_f(x)$), and extends directly to arbitrary **affine/inhomogeneous** quadratic rotation symmetric (RS) Boolean functions (with linear orbit $c_1 \sum_{i=0}^{n-1} x_i$ and constant term $c_0 \in \mathbb{F}_2$).

**Literature note:** While this open-problem record currently lists only `arXiv:2502.10864` (February 2025), Thomas W. Cusick independently posted a proof of Conjecture 1 for homogeneous quadratic RS functions in `arXiv:2609.01399` (September 1, 2026) via finite-type shifts, Fourier block decomposition, and Artin–Mazur dynamical zeta functions. The present finding:
1. Gives an **independent, elementary, direct transfer-trace proof** that completely bypasses symbolic dynamics, skew-product shifts, and dynamical zeta functions;
2. **Extends the theorem to arbitrary affine/inhomogeneous quadratic RS functions** (covering the linear RS term $c_1 \in \mathbb{F}_2$ handled by Cusick's 2017 rules-matrix algorithm `arXiv:1701.06648` and constant shifts $c_0 \in \mathbb{F}_2$) for all $n \ge 1$;
3. Provides a **complete machine-checked formal proof in Lean 4.36.0** (`Probe.lean`, zero `sorry`/`admit`/`native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only);
4. **Identifies and proves an erratum** in Equations `(E2)`–`(E3)` of the Appendix of `arXiv:2502.10864` (repeated verbatim in Section 8 of `arXiv:2609.01399`), giving the exact corrected index formula matching the 2017 algorithm;
5. Supplies **exhaustive two-way computational verification** across all 254 homogeneous and linear-shifted quadratic RS families of span $M \le 7$ and all $n = 1, \dots, 22$ (5,588 exact truth-table vs. trace vs. spectral-sum checks).

---

## Theorem Statement

Let $S = \{s_1, \dots, s_m\} \subseteq \mathbb{Z}_{>0}$ be any finite nonempty set of positive shifts (where $s_k = t_k - 1 \ge 1$ corresponds to the quadratic monomial rotation symmetric function $(1, t_k)_n$), let $M = \max S \ge 1$, and let $c_1, c_0 \in \mathbb{F}_2$. For every integer $n \ge 1$, define the cyclic quadratic RS Boolean function $f_n^{\mathrm{cyc}} : \mathbb{F}_2^n \to \mathbb{F}_2$ by
$$f_n^{\mathrm{cyc}}(x_0, \dots, x_{n-1}) = c_0 \oplus c_1 \bigoplus_{i=0}^{n-1} x_i \oplus \bigoplus_{s \in S} \bigoplus_{i=0}^{n-1} x_i x_{(i+s) \bmod n}.$$
Let $B = B_{S, c_1}$ be the $2^M \times 2^M$ integer **signed binary de Bruijn transfer matrix** indexed by states $a = (a_0, \dots, a_{M-1}) \in \mathbb{F}_2^M$, with entries
$$B_{a, b} = \begin{cases} (-1)^{\varepsilon \left(c_1 + \sum_{s \in S} a_{M - s}\right)} & \text{if } b = \sigma_\varepsilon(a) := (a_1, \dots, a_{M-1}, \varepsilon),\; \varepsilon \in \mathbb{F}_2, \\ 0 & \text{otherwise.} \end{cases}$$

**Theorem (Affine Quadratic Easy Coefficients Theorem).**
1. **Orthogonality and spectrum:** $B B^T = 2 I_{2^M}$, so $(\det B)^2 = 2^{2^M} \ne 0$, $B/\sqrt{2}$ is real orthogonal (hence diagonalizable over $\mathbb{C}$), and every root $\eta_j \in \mathbb{C}$ ($1 \le j \le 2^M$) of $\chi_B(x) = \det(xI - B)$ satisfies $|\eta_j| = \sqrt{2}$ (in particular $\eta_j \ne 0$ and $\eta_j \ne 2$).
2. **Exact rules-matrix reduction:** Cusick's expanded rules matrix $E(f)$ (of size $(2^{\sum_{k=1}^m s_k} + 1)$) decomposes into the synchronized recurrent core $\mathcal{C} \cong \mathbb{F}_2^M$ (where the transition block equals $B^T$, strictly entry-for-entry when $s_1 = M$ and up to permutation similarity for any ordering of $S$) and a transient complement whose transition block $N$ satisfies $N^M = 0$. Iterated deletion of zero rows and matching columns removes precisely the transient complement, yielding the $(2^M + 1) \times (2^M + 1)$ reduced rules matrix
   $$\mathcal{R}(f) = \begin{pmatrix} B^T & 0 \\ c & 2 \end{pmatrix}$$
   with characteristic polynomials
   $$\chi_{\mathcal{R}(f)}(x) = (x - 2)\,\chi_B(x), \qquad \chi_{E(f)}(x) = x^{|\mathcal{S}| - 2^M}(x - 2)\,\chi_B(x).$$
   Thus the eigenvalues of $\mathcal{R}(f)$ counted with full algebraic multiplicity are $\{2\} \cup \{\eta_1, \dots, \eta_{2^M}\}$, with $2$ simple.
3. **Easy Coefficients Formula for all $n \ge 1$:** For every integer $n \ge 1$,
   $$\mathrm{Tr}(B^n) = \sum_{x \in \mathbb{F}_2^n} (-1)^{c_1 \sum_{i=0}^{n-1} x_i + \sum_{s \in S} \sum_{i=0}^{n-1} x_i x_{(i+s)\bmod n}},$$
   and hence
   $$\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{(-1)^{c_0}}{2}\,\mathrm{Tr}(B^n) = 2^{n-1} - \frac{(-1)^{c_0}}{2} \sum_{j=1}^{2^M} \eta_j^n.$$
   In particular, for $c_0 = 0$ (arbitrary $c_1 \in \mathbb{F}_2$, including the homogeneous case $c_1 = 0$ of Conjecture 1 in `arXiv:2502.10864`), Equation `(6)` holds identically for all $n \ge 1$:
   $$\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{1}{2} \sum_{j=1}^{2^M} \eta_j^n.$$
4. **No-collision threshold and unique backward extension:** For all $n \ge 2M + 1$, no term collapses to $x_i^2 = x_i$ and no two distinct pairs $(s, i) \ne (s', i')$ produce the same unordered quadratic monomial $\{i, (i+s)\bmod n\}$, so $f_n^{\mathrm{cyc}}$ agrees identically with the standard unreduced ANF of $c_0 \oplus c_1 (1)_n \oplus \sum_{k=1}^m (1, t_k)_n$. Moreover, $w_n = \mathrm{wt}(f_n^{\mathrm{cyc}})$ satisfies the linear recurrence of $\chi_{\mathcal{R}(f)}(x)$ for all $n \ge 1$, and because $\det \mathcal{R}(f) = 2 \det B \ne 0$ (so the constant term of $\chi_{\mathcal{R}(f)}$ is nonzero), $w_n$ is the **unique** backward extension of the weight recurrence from $n \ge 2M + 1$ down to $n = 1$.

*Remark on small-$n$ / "short" convention:* At $n = 2s$ ($s \in S$), the full $n$-term cyclic sum $\bigoplus_{i=0}^{n-1} x_i x_{(i+s)\bmod n}$ includes every pair $\{i, i+s\}$ twice and therefore cancels modulo $2$ (matching Example 1 of `arXiv:2502.10864`, where $(1,2)_2$ has weight $0$). The alternative "reduced-orbit" convention taking only $s$ distinct monomials (yielding a bent function of weight $2^{2s-1} - 2^{s-1}$) does not satisfy the recurrence or Equation `(6)` at $n = 2s$, whereas the full cyclic sum $f_n^{\mathrm{cyc}}$ satisfies Equation `(6)` for **every** $n \ge 1$, including $n = 2s$, $n = s_a + s_b$, and $n \mid s_a$.

---

## Proof Overview (Direct Transfer-Trace Method)

1. **Walsh identity:** For any $f : \mathbb{F}_2^n \to \mathbb{F}_2$, $\sum_{x \in \mathbb{F}_2^n} (-1)^{f(x)} = 2^n - 2\,\mathrm{wt}(f)$.
2. **Orthogonality ($B B^T = 2I$):** Each row $a$ of $B$ has exactly two nonzero entries ($\pm 1$) at columns $\sigma_0(a), \sigma_1(a)$. Rows with distinct suffixes $(a_1, \dots, a_{M-1})$ have disjoint supports. Two distinct rows $a, a'$ sharing a suffix differ only in $a_0 \ne a'_0$; since $M \in S$, the bit $a_{M - M} = a_0$ appears in the exponent of the $\varepsilon = 1$ transition, flipping its sign while the $\varepsilon = 0$ transition stays $+1$, giving inner product $1 \cdot 1 + (-1) = 0$. Over $\mathbb{C}$, $B B^H = 2I$ implies $B^H B = 2I$, so any eigenvector $B v = \eta v$ ($v \ne 0$) satisfies $|\eta|^2 \|v\|_2^2 = \|B v\|_2^2 = 2 \|v\|_2^2$, hence $|\eta|^2 = 2$.
3. **Closed-walk trace identity ($\mathrm{Tr}(B^n) = \sum_{x \in \mathbb{F}_2^n} (-1)^{f_n^{\mathrm{cyc}}(x)}$):** By induction on $k \ge 0$,
   $$(B^k)_{a, b} = \sum_{w \in \mathbb{F}_2^k} \mathbf{1}[\sigma_w(a) = b] \prod_{r=0}^{k-1} (-1)^{w_r \left(c_1 + \sum_{s \in S} (\sigma_{w|_r}(a))_{M-s}\right)}.$$
   Setting $k = n \ge 1$ and summing over $a = b$: for every cyclic word $w \in \mathbb{F}_2^n$, the fixed-point equation $\sigma_w(a) = a$ has a **unique** solution $a = a(w) \in \mathbb{F}_2^M$ given by $a(w)_j = w_{(-(M - j)) \bmod n}$ (valid even when $n < M$, proved by downward induction on $M - j$). At step $r$, $(\sigma_{w|_r}(a(w)))_{M-s} = w_{(r - s) \bmod n}$, so the product around the cycle is $(-1)^{c_1 \sum_r w_r + \sum_{s \in S} \sum_r w_r w_{(r-s)\bmod n}}$. Reindexing $i = (r - s) \bmod n$ on $\mathbb{Z}/n\mathbb{Z}$ gives $(-1)^{f_n^{\mathrm{cyc}}(w)}$ (up to $(-1)^{c_0}$).
4. **Expanded-to-reduced rules matrix reduction:** On $\mathcal{S} = \prod_{k=1}^m \mathbb{F}_2^{s_k}$, embed $\iota : \mathbb{F}_2^M \hookrightarrow \mathcal{S}$ via $\iota(a)^{(k)} = (a_{M - s_k}, \dots, a_{M-1})$. Because $\max_k s_k = M$, $\iota$ is injective, $\Sigma_\varepsilon(\iota(a)) = \iota(\sigma_\varepsilon(a))$, and the restricted transition block on $\mathcal{C} = \mathrm{im}(\iota)$ is $B^T$. Every $M$-step walk from any $u \in \mathcal{S}$ overwrites every register and lands in $\mathcal{C}$, so the transient block $N$ on $\mathcal{S} \setminus \mathcal{C}$ satisfies $N^M = 0$ (hence $\chi_N(x) = x^{|\mathcal{S}| - 2^M}$ over $\mathbb{Z}$), while every core state has nonzero incoming edges from $\mathcal{C}$. Block-triangular determinant factorization yields $\chi_{\mathcal{R}(f)}(x) = (x - 2)\chi_B(x)$ and $\chi_{E(f)}(x) = x^{|\mathcal{S}| - 2^M}(x - 2)\chi_B(x)$.
5. **Spectral power-trace identity & unique backward extension:** Over any algebraically closed field $K$ (in particular $\mathbb{C}$), induction on $\dim V$ via invariant 1D eigenspaces gives $\mathrm{Tr}(A^n) = \sum_{\lambda \in \mathrm{roots}(\chi_A)} \lambda^n$ with full algebraic multiplicities. Applying this to $B$ gives Equation `(6)`. Cayley–Hamilton applied to $\chi_{\mathcal{R}(f)}(2) = 0$ and $\chi_{\mathcal{R}(f)}(B) = 0$ shows $w_n$ satisfies the characteristic recurrence for all $n \ge 1$, and $\chi_{\mathcal{R}(f)}(0) = \pm \det \mathcal{R}(f) \ne 0$ guarantees uniqueness of backward extension.

---

## Appendix Erratum in `arXiv:2502.10864` (and `arXiv:2609.01399`)

In the Appendix of `arXiv:2502.10864` (Equations `(E2)`–`(E3)`, repeated in Section 8 of `arXiv:2609.01399`), the expanded rules-matrix entries for rows $i$ with $g_i(y_0) = \dots = g_i(y_{m-1}) = 1$ are printed with column index
$$j = \left\lfloor \frac{i}{2} \right\rfloor - F(u) \qquad (\text{printed, erroneous}),$$
where $y_0 = 0$, $y_k = \sum_{r=1}^k (t_{m-r+1} - 1)$, $X = \{2^{y_k - 1} : 1 \le k \le m\}$, and $F(u) = \sum_{x \in u} x$ for $u \subseteq X$.

This printed formula fails immediately even for $m = 1$ (Example 4, $Q_1 = \{(1,4)\}$: for $i = 1$ and $u = \{4\}$, $\lfloor 1/2 \rfloor - 4 = -4 < 0$ is out of bounds, and across all 21 tested homogeneous families with $\sum s_k \le 9$, the printed formula yields out-of-bounds indices and wrong/singular matrices on 21/21 cases).

**Corrected exact formula:** Since under $\Sigma_1$ each block $u_k \in [0, 2^{d_k}-1]$ with MSB $b_k \in \{0,1\}$ maps to $2 u_k + 1 - b_k 2^{d_k}$, summing with weights $2^{y_{k-1}}$ gives
$$i + 2 F(u) = 2 j + 1 + 2 \sum_{k=1}^{m-1} 2^{y_k - 1},$$
so the exact column index matching Cusick's 2017 Mathematica algorithm (`arXiv:1701.06648`) entry-for-entry is
$$j = \left\lfloor \frac{i}{2} \right\rfloor - \sum_{k=1}^{m-1} 2^{y_k - 1} + F(u) = \frac{i - \sum_{k=0}^{m-1} 2^{y_k}}{2} + F(u),$$
with sign $+1$ if $|u|$ is even and $-1$ if $|u|$ is odd (and last-row entry $1$ when $|u|$ is odd). This arithmetic identity is proved formally in `Probe.lean` (`corrected_appendix_E2_E3_identity`) and verified bit-for-bit against the 2017 algorithm on all 21 homogeneous families with $\sum s_k \le 9$.

*(Minor precision notes on `arXiv:2502.10864`: in Lemma 3, deleting zero rows/columns removes factors of $x$, so $\chi_{E(f)}(x) = x^{|\mathcal{S}|-2^M}\chi_{\mathcal{R}(f)}(x)$ rather than strict equality before stripping powers of $x$; in Theorem 2, the root count $2^t$ and minimal-polynomial degree $2t$ reflect the 0-indexed $(0, t)_n$ notation of Chirvasitu–Cusick 2022 rather than $2^{t-1}$ and $2t-2$ for $(1, t)_n$.)*

---

## Two-Way Verification Evidence

### 1. Exhaustive Independent Python Verification (`reproduce_quadratic_ecc.py`)
Running `python3 reproduce_quadratic_ecc.py` completes in 6.63s with zero assertion failures:
- **Evaluator cross-check:** Vectorized bitwise truth-table histogram agrees identically with an independent naive bit-by-bit Python loop across $n = 1, \dots, 10$ on test families with and without linear terms.
- **Expanded rules matrix & Appendix erratum check:** Across all 42 quadratic RS families (21 homogeneous + 21 linear-shifted) with $\sum_{s \in S} s \le 9$, Cusick's 2017 expanded-matrix + zero-row-deletion algorithm matches $\begin{pmatrix} B^T & 0 \\ c & 2 \end{pmatrix}$ **bit-for-bit** (42/42). The corrected Appendix formula matches the 2017 algorithm bit-for-bit on both expanded and reduced matrices (21/21), while the printed `(E2)`–`(E3)` formula fails on 21/21 families. Non-descending shift orderings produce permutation-similar matrices with identical spectra.
- **Exhaustive brute-force vs. trace vs. spectral Equation `(6)`:** Across **all 127 homogeneous + all 127 linear-shifted quadratic RS shift families of span $M \le 7$ (254 families)** and **all $n = 1, \dots, 22$** (5,588 exact `(family, n)` instances, enumerating all $2^{22} = 4{,}194{,}304$ truth-table inputs at $n = 22$):
  - $B B^T = 2 I_{2^M}$ verified exactly for all 254 families;
  - $\max ||\eta_j| - \sqrt{2}| = 1.710 \times 10^{-14}$;
  - Exact integer equality $\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{1}{2}\mathrm{Tr}(B^n)$ holds for all **5,588 / 5,588** instances;
  - Complex spectral sum $\max |2^{n-1} - \frac{1}{2}\sum_j \eta_j^n - \mathrm{wt}(f_n^{\mathrm{cyc}})| = 2.794 \times 10^{-9}$;
  - Exact characteristic polynomial $\chi_{\mathcal{R}(f)}(x)$ and exact minimal polynomial degree via $\mathbb{Q}[x]$-GCD for all $M \le 6$ confirm that **41 / 63 homogeneous families** and **40 / 63 linear-shifted families** have repeated characteristic roots ($m_f(x) \ne c_f(x)$ — the regime left open by Theorem 4 of `arXiv:2502.10864`), and every one satisfies the characteristic recurrence and Equation `(6)` for all $n = 1, \dots, 22$.

### 2. Machine-Checked Lean 4.36.0 Formal Proof (`Probe.lean`)
Compiled with `lean -j1 -DwarningAsError=true Probe.lean` (exit code 0, zero warnings, zero `sorry`, zero `admit`, zero `native_decide`), proving 14 theorems all depending solely on `[propext, Classical.choice, Quot.sound]`:
- `QuadraticECC.walsh_zero_eq_two_pow_sub_two_wt`
- `QuadraticECC.deBruijn_mul_transpose`
- `QuadraticECC.deBruijn_eigenvalue_normSq`
- `QuadraticECC.trace_deBruijn_pow`
- `QuadraticECC.reducedRulesMatrix_charpoly`
- `QuadraticECC.expandedRulesMatrix_charpoly`
- `QuadraticECC.core_has_incoming_core_edge`
- `QuadraticECC.matrix_trace_pow_eq_sum_roots_charpoly_pow`
- `QuadraticECC.quadratic_easy_coefficients_theorem`
- `QuadraticECC.quadratic_ecc_equation_6`
- `QuadraticECC.weight_satisfies_charpoly_recurrence`
- `QuadraticECC.unique_backward_extension`
- `QuadraticECC.corrected_appendix_E2_E3_identity`
- `QuadraticECC.no_collision_for_large_n`

---

## Extension to Arbitrary Degree ($d \ge 1$)

The **General (Arbitrary-Degree $d \ge 1$) Easy Coefficients Conjecture** (Conjecture 6.1 of Chirvasitu–Cusick 2022; Conjecture 1 of Cusick 2024; Section 5 of `arXiv:2502.10864`) is also completely proved in the companion report `GENERAL_ECC_PROOF.md`, formalized in Lean 4.36.0 (`GeneralECC.lean`, 24 theorems, standard axioms only), and verified across 314 arbitrary-degree RS families (degrees $2 \dots 5$ and mixed degrees, $\pm$ linear, 4,396 brute-force checks + deep benchmarks up to $n = 20$ and octic Corollary 5 checks up to $d = 8$) in `reproduce_general_ecc.py`:
- **Pending-monomial semiconjugacy $\Phi$ and $\mathbb{Z}$-unimodular kernel-nilpotency factorization:** Proves $\chi_{B_f}(X) = X^{2^M - |K|}\chi_{W_K}(X)$ and $\chi_{E(f)}(X) = X^{|Y|-|K|}(X-2)\chi_{W_K}(X)$ over $\mathbb{Z}[X]$, yielding $\mathrm{wt}(f_n^{\mathrm{cyc}}) = 2^{n-1} - \frac{(-1)^{c_0}}{2}\sum_{\eta \in \mathrm{roots}(\chi_{W_K}),\, \eta \ne 0} \eta^n$ for all $n \ge 1$ even for singular or non-diagonalizable $W_K$.
- **Unconditional strict spectral gap & non-asymptotic exponential balancedness:** Every eigenvalue $\eta$ of $W_K$ for any non-constant distinct RS function satisfies $|\eta| < 2$ strictly, giving $|\mathrm{wt}(f_n^{\mathrm{cyc}}) - 2^{n-1}| \le \frac{r}{2}\rho(W_K)^n$ for all $n \ge 1$ with zero Jordan polynomial prefactor.
- **Mod-$2$ nilpotency & universal arbitrary-degree rational generating function:** Proves $B_f^{M+1} \equiv 0 \pmod{2}$, $P_K(z) := \det(I - z W_K) = 1 + 2 H_K(z) \in 1 + 2z\mathbb{Z}[z]$, and the exact closed-form rational generating function $\mathrm{gen}(f)(z) = \frac{1}{1-2z} + \frac{(-1)^{c_0}}{2}\frac{P_K'(z)}{P_K(z)} = \frac{P_K(z) + (-1)^{c_0}(1-2z)H_K'(z)}{(1-2z)P_K(z)}$ for every degree $d \ge 1$ (resolving the open generating-function question in Section 5 of `arXiv:2502.10864`).
