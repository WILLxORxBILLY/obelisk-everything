# Complete Resolution, Phase Diagram, Exact Repair, Strong Duality, and Tensorization Dichotomy for the Probabilistic Variational Representation of Sibson's $\alpha$-Mutual Information

## 1. Executive Summary and Main Theorems

We completely resolve the open problem from Esposito, Gastpar, and Issa ([arXiv:2405.08352](https://arxiv.org/abs/2405.08352), Section 7.2, Theorem `thm:markovChainRepresentation`, Eq. `(eq:varRepresProb)`) for finite $\alpha \in (1, \infty)$—and establish the full structural theory surrounding it:

1. the **complete $(r, \alpha)$ phase diagram** for arbitrary outer norms $L^r(P_U)$ ($r \in [1, \infty]$), proving that **no finite $r \in [1, \infty)$** can recover $I_\alpha(X, Y)$ on any dependent distribution;
2. the **exact repaired variational representation at $r = \infty$** with explicit finite-cardinality attainment and an **exact minimum auxiliary alphabet cardinality theorem** $|U|_{\min} = 1 + \lceil ((1 - p)/p)^{(\alpha - 1)/\alpha} \rceil$ on $\mathrm{Bern}(p), Y = X$;
3. **exact strong duality for both norm interpretations**—Maurey–Pietsch change-of-measure duality for the conditional-PMF ratio and Maurey–Pietsch–Lagrange duality (with a zero-mean Bayes-coupling potential $\eta : \mathcal{X} \to \mathbb{R}$) for the Radon–Nikodym ratio;
4. a **sharp tensorization dichotomy**: the conditional-PMF supremum **tensorizes with exact equality** across arbitrary product channels $P_1 \otimes P_2$, whereas the Radon–Nikodym supremum **strictly breaks single-letter tensorization** (certified explicitly by a rational degree-6 sum-of-squares dual bound and an explicit $n$-letter kernel) and **regularizes asymptotically** to the conditional-PMF supremum under an explicit spectral/mass condition $\Lambda < 1$;
5. the **complete second-order block-independence characterization** for sharpness of the order-shifted Sibson bound, the **critical hyperbola** $r^2 - \alpha r + \alpha = 0$ for Radon–Nikodym attainment, and the **exact Bonami–Beckner hypercontractive phase transition** on doubly symmetric binary sources.

Let $(X, Y) \sim P_{XY}$ be a joint distribution with $I_\alpha(X, Y) < \infty$ (in particular, any distribution on finite alphabets $\mathcal{X}, \mathcal{Y}$), let $\alpha \in (1, \infty)$ with Hölder conjugate $\beta = \frac{\alpha}{\alpha - 1}$, and let $r \in [1, \infty]$. For any Markov chain $U - X - Y$, consider the generalized variational ratio
$$R_r(U) := \frac{\mathbb{E}_{P_Y}\!\left[\|f_Y(\cdot, Y)\|_{L^r(P_U)}\right]}{\left\|\,\|f(U, \cdot)\|_{L^\beta(P_X)}\,\right\|_{L^r(P_U)}}, \qquad f_Y(u, y) := \mathbb{E}_{P_{X|Y=y}}[f(u, X)],$$
under **both** norm interpretations appearing in [arXiv:2405.08352]:
- **Radon–Nikodym interpretation ($R_{r,\mathrm{RN}}$):** $f(u, x) = \frac{dP_{U|X}}{dP_U}(u, x)$ and $f_Y(u, y) = \frac{dP_{U|Y}}{dP_U}(u, y)$ (used in the `v3` counterexample on $\mathrm{Bern}(1/2), Y = X$),
- **Conditional-PMF interpretation ($R_{r,\mathrm{PMF}}$):** $f(u, x) = P_{U|X}(u \mid x)$ and $f_Y(u, y) = P_{U|Y}(u \mid y)$ (used in Remark `(eq:trivialAlphaTo1)` and matching the $\alpha \to \infty$ Maximal Leakage ratio).

The original paper studies the diagonal $r = \alpha$, denoted $R(U) := R_\alpha(U)$.

---

### Theorem 1 (Complete $(r, \alpha)$ Phase Diagram and Resolution of Equality for Every Finite $r, \alpha$)

For every finite joint distribution $P_{XY}$, every finite $\alpha \in (1, \infty)$ ($\beta = \frac{\alpha}{\alpha - 1}$), and every $r \in [1, \infty]$,
$$\sup_{U : U - X - Y} R_{r,\mathrm{RN}}(U) \;\le\; \sup_{U : U - X - Y} R_{r,\mathrm{PMF}}(U) \;\le\; \begin{cases}
1, & 1 \le r \le \beta, \\[6pt]
\exp\!\left(\left(\dfrac{\alpha - 1}{\alpha} - \dfrac{1}{r}\right) I_{\alpha(1 - 1/r)}(X, Y)\right), & \beta < r < \infty, \\[8pt]
\exp\!\left(\dfrac{\alpha - 1}{\alpha}\, I_\alpha(X, Y)\right), & r = \infty.
\end{cases}$$
In particular:
1. **Complete resolution of Eq. `(eq:varRepresProb)` (diagonal $r = \alpha$):**
   - For all $1 < \alpha \le 2$, $\sup_U R_{\mathrm{RN}}(U) = \sup_U R_{\mathrm{PMF}}(U) = 1$ on **every** $P_{XY}$, attained by constant $U$.
   - For all $2 < \alpha < \infty$, $\sup_U R_{\mathrm{RN}}(U) \le \sup_U R_{\mathrm{PMF}}(U) \le \exp\!\left(\frac{\alpha - 2}{\alpha} I_{\alpha - 1}(X, Y)\right) \le \exp\!\left(\frac{\alpha - 2}{\alpha} I_\alpha(X, Y)\right)$.
2. **No finite outer norm $L^r(P_U)$ ($1 \le r < \infty$) can recover $I_\alpha(X, Y)$ on any dependent source:** For every finite $\alpha > 1$ and every finite $r \ge 1$ (with $I_\alpha(X, Y) < \infty$),
   $$\exp\!\left(\frac{\alpha - 1}{\alpha} I_\alpha(X, Y)\right) = \sup_{U : U - X - Y} R_r(U) \iff I_\alpha(X, Y) = 0 \iff X \perp Y,$$
   both in supremum and in attainment, under both interpretations, with explicit multiplicative separation
   $$\frac{\sup_{U : U - X - Y} R_r(U)}{\exp\!\left(\frac{\alpha - 1}{\alpha} I_\alpha(X, Y)\right)} \;\le\; \exp\!\left(-\min\!\left\{\frac{\alpha - 1}{\alpha},\, \frac{1}{r}\right\} I_\alpha(X, Y)\right) < 1 \qquad (X \not\perp Y).$$

---

### Theorem 2 (Exact Repair at $r = \infty$ and Exact Minimum Auxiliary Cardinality)

Replacing the outer $L^\alpha(P_U)$ norm with $L^\infty(P_U)$ ($\max_u$) **completely repairs** the variational representation for every finite $\alpha \in (1, \infty)$—with **exact finite-cardinality attainment** and a direct operational guessing interpretation:
$$\exp\!\left(\frac{\alpha - 1}{\alpha}\, I_\alpha(X, Y)\right) \;=\; \max_{U : U - X - Y} \frac{\sup_{P_{\hat{U}|Y}} \Pr(U = \hat{U})}{\max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}} \;=\; \max_{U : U - X - Y} \frac{\mathbb{E}_{P_Y}\!\left[\max_u P_{U|Y}(u \mid Y)\right]}{\max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}}.$$
1. **Explicit finite-cardinality optimizer (Mode PMF):** For every finite $P_{XY}$ and every $\alpha > 1$, let $h_y(x) = \frac{P_{XY}(x, y)}{P_X(x) P_Y(y)}$ and $g_y^\star(x) := h_y(x)^{\alpha - 1} / \|h_y\|_{L^\alpha(P_X)}^{\alpha - 1}$ (zero if $P_Y(y) = 0$). Taking any integer $K > \max_x \sum_y g_y^\star(x)$ and $U = \mathcal{Y} \sqcup \{1, \dots, K\}$ with
   $$P_{U|X}(\mathrm{inl}\, y \mid x) = \frac{g_y^\star(x)}{K}, \qquad P_{U|X}(\mathrm{inr}\, k \mid x) = \frac{1 - \frac{1}{K} \sum_{y'} g_{y'}^\star(x)}{K}$$
   attains **exact equality** $R_{\infty, \mathrm{PMF}}(U) = \exp\!\left(\frac{\alpha - 1}{\alpha} I_\alpha(X, Y)\right)$. As $\alpha \to \infty$ ($\beta \to 1^+$), this reduces verbatim to Issa–Wagner–Kamath's Maximal Leakage representation $\max_U \frac{\Pr(U = \hat{U}(Y))}{\max_u P_U(u)}$.
2. **Exact minimum auxiliary alphabet cardinality and unbounded explosion as $p \to 0^+$:** On $X \sim \mathrm{Bern}(p), Y = X$ ($0 < p \le 1/2$, $\alpha > 1$), a finite auxiliary alphabet $U$ attains $R_{\infty, \mathrm{PMF}}(U) = \exp(\frac{\alpha - 1}{\alpha} I_\alpha(X, X))$ **if and only if**
   $$|U| \;\ge\; 1 + \left\lceil \left(\frac{1 - p}{p}\right)^{\!(\alpha - 1)/\alpha} \right\rceil.$$
   Exact attainment at $|U| = 1 + k$ ($k \ge ((1 - p)/p)^{(\alpha - 1)/\alpha}$) is achieved by placing mass $1$ on $u = 0$ for $x = 1$, placing $a = (p / (1 - p))^{1/\beta}$ on $u = 1$ for $x = 0$, and splitting the remaining $1 - a$ equally across the $k - 1$ symbols $u = 2, \dots, k$. This formula gives the exact finite-$\alpha$ interpolation of the Maximal Leakage splitting threshold $1 + \lceil (1 - p)/p \rceil$ ($\alpha \to \infty$) and proves that **no universal Carathéodory cardinality bound depending only on $(|\mathcal{X}|, |\mathcal{Y}|)$ can exist** for exact attainment at $r = \infty$.
3. **Mode RN at $r = \infty$:** Under the Radon–Nikodym reading $R_{\infty, \mathrm{RN}}(U) = \frac{\mathbb{E}_{P_Y}[\max_u \mathbb{E}_{P_X}[h_Y q_u]]}{\max_u \|q_u\|_{L^\beta(P_X)}}$ ($q_u = \frac{dP_{X|U=u}}{dP_X}$, $\mathbb{E}_{P_X}[q_u] = 1$), exact equality holds **if and only if** $\|q_y^\star\|_{L^\beta(P_X)} = \|h_y\|_{L^\alpha(P_X)}^{\alpha - 1} / \mathbb{E}_{P_X}[h_y^{\alpha - 1}]$ is constant across all $y \in \operatorname{supp}(P_Y)$ (satisfied by every $\mathrm{DSBS}(\varepsilon)$ via a 2-symbol symmetric kernel, but violated on non-uniform $\mathrm{Bern}(1/5), Y = X$ at $\alpha = 3$, where we prove a strict rational separation certificate below $\exp(\frac{2}{3} I_3)$).

---

### Theorem 3 (Exact Maurey–Pietsch–Sibson Strong Duality for Mode PMF, $1 < r < \infty$)

For **every** finite joint distribution $P_{XY}$, every $\alpha > 1$ ($\beta = \frac{\alpha}{\alpha - 1}$), and every $r > 1$, let $(T_{X|Y} g)(y) := \mathbb{E}_{P_{X|Y=y}}[g(X)]$. Then three canonical formulations coincide identically:
$$\sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(U) \;=\; \max_{\substack{\mu \in \Delta_m \\ g_j \ge 0,\; \|g_j\|_{L^\beta(P_X)} = 1}} \mathbb{E}_{P_Y}\!\left[\left(\sum_{j = 1}^m \mu_j (T_{X|Y} g_j)(Y)^r\right)^{1/r}\right] \;=\; \min_{Q_Y \in \Delta_+(\operatorname{supp}(P_Y))} \left\|\frac{dP_Y}{dQ_Y}\, T_{X|Y}\right\|_{L^\beta(P_X) \to L^r(Q_Y)}^+,$$
where the right-hand side equals $\min_{Q_Y} \max_{g \ge 0,\, \|g\|_{L^\beta(P_X)} = 1} \left(\sum_{y : P_Y(y) > 0} \frac{P_Y(y)^r}{Q_Y(y)^{r - 1}} (T_{X|Y} g)(y)^r\right)^{1/r}$. This unifies two complementary closed-form upper bounds:
- **Bound A ($Q_Y = Q_Y^{(\gamma),\star} \propto P_Y(y) \|h_y\|_{L^\gamma(P_X)}$, $\gamma = \alpha(1 - 1/r)$):** Recovers our universal order-shifted Sibson bound $\exp\!\left(\left(\frac{\alpha - 1}{\alpha} - \frac{1}{r}\right) I_{\alpha(1 - 1/r)}(X, Y)\right)$ for $r > \beta$.
- **Bound B ($Q_Y = P_Y$, unweighted hypercontractive operator norm):** Yields $\sup_U R_{r,\mathrm{RN}}(U) \le \sup_U R_{r,\mathrm{PMF}}(U) \le \|T_{X|Y}\|_{L^\beta(P_X) \to L^r(P_Y)}^+$. Whenever $T_{X|Y}$ is hypercontractive from $L^\beta(P_X)$ to $L^r(P_Y)$ (norm $= 1$), the variational supremum collapses identically to $1$ **strictly beyond $r = \beta$**.
- **Strict interpolation & adjoint symmetry:** On $\mathrm{Mix}(\text{atom} + \mathrm{DSBS})$ at $(\alpha, r) = (3, 3)$, the optimal $Q_Y^\star$ strictly beats both closed-form bounds: $\sup R_{\mathrm{PMF}} = 1.276343 < \text{Bound B (HC)} = 1.292661 < \text{Bound A} = 1.328784$. For self-adjoint channels (such as $\mathrm{DSBS}(\varepsilon)$ where $Q_Y^\star = P_Y$ by symmetry), $\|T\|_{L^{\alpha/(\alpha-1)} \to L^r} = \|T^*\|_{L^{r/(r-1)} \to L^\alpha}$ implies exact $(r, \alpha) \leftrightarrow (\alpha, r)$ symmetry: $\sup_U R_{r, \alpha}(U) = \sup_U R_{\alpha, r}(U)$.

---

### Theorem 4 (Exact Maurey–Pietsch–Lagrange Strong Duality for Mode RN, $1 < r < \infty$)

For **every** finite joint distribution $P_{XY}$, every $\alpha > 1$ ($\beta = \frac{\alpha}{\alpha - 1}$), and every $r > 1$, the Radon–Nikodym variational supremum obeys an **exact finite-dimensional minimax strong duality** coupling the output reweighting $Q_Y \in \Delta_+(\operatorname{supp}(P_Y))$ with a zero-mean Bayes-coupling Lagrange potential $\eta : \mathcal{X} \to \mathbb{R}$:
$$\sup_{U : U - X - Y} R_{r, \mathrm{RN}}(U) \;=\; \min_{\substack{Q_Y \in \Delta_+(\operatorname{supp}(P_Y)) \\ \eta : \mathcal{X} \to \mathbb{R}}} \max_{\substack{g \ge 0 \\ \|g\|_{L^\beta(P_X)} = 1}} \left(\sum_{y : P_Y(y) > 0} \frac{P_Y(y)^r}{Q_Y(y)^{r - 1}} (T_{X|Y} g)(y)^r + (\mathbb{E}_{P_X}[g])^{r - 1} \sum_{x \in \mathcal{X}} P_X(x)\,\eta(x)\big(g(x) - \mathbb{E}_{P_X}[g]\big)\right)^{\!1/r}.$$
Equivalently, $\sup_U R_{r, \mathrm{RN}}(U)$ equals the constrained Carathéodory convex-hull maximum over tuples $(\mu_j, g_j)$ satisfying the Bayes-coupling slice condition $\sum_j \mu_j (\mathbb{E}_{P_X}[g_j])^{r - 1}(g_j(x) - \mathbb{E}_{P_X}[g_j]) = 0$ on $\operatorname{supp}(P_X)$.
- **Exact relation between modes:** Mode PMF (Theorem 3) is the exact $\eta \equiv 0$ relaxation of Mode RN; the dual variable $\eta$ prices the exact Bayes marginal constraint $\sum_u P_U(u) q_u(x) = 1$.
- **Exact rational degree-6 sum-of-squares certificate on $\mathrm{Bern}(1/5), Y = X$ at $(\alpha, r) = (3, 3)$:** Substituting $Q = (3/8, 5/8)$ and $\eta = (2, 0)$ into Theorem 4 proves rigorously that **every** finite Markov chain satisfies
  $$\sup_{U : U - X - Y} R_{3, \mathrm{RN}}(U) \;\le\; \left(\frac{44}{25}\right)^{\!1/3} \approx 1.207362 \;<\; \left(\frac{9}{5}\right)^{\!1/3} \approx 1.216440 \;=\; \sup_{U : U - X - Y} R_{3, \mathrm{PMF}}(U),$$
  via the exact homogeneous degree-6 polynomial identity ($u = \sqrt{g(1)}, v = \sqrt{g(0)}$, $u^3 + 4 v^3 = 5$):
  $$\frac{28125}{4}\!\left(\frac{44}{25} - \Phi(u, v)\right) = 5 u^3\!\left(u - \frac{13}{2} v\right)^2\!(u + 13 v) + \frac{15}{4} u^4 v^2 + \frac{55}{4} u^3 v^3 + 240\!\left(u - \frac{2}{5} v\right)^2\!(5 u + v) v^3 + \frac{528}{5} v^6 \ge 0.$$

---

### Theorem 5 (Exact Tensorization Dichotomy and $n$-Letter Mode RN Regularization)

Let $P_1 \otimes P_2$ denote the independent product of finite joint distributions $P_1, P_2$, and $P^{\otimes n}$ the $n$-fold i.i.d. product.
1. **Exact two-sided tensorization of Mode PMF:** For **all** finite $P_1, P_2$, all $\alpha > 1$, and all $r \ge 1$,
   $$\sup_{U : U - (X_1, X_2) - (Y_1, Y_2)} R_{r, \mathrm{PMF}}(P_1 \otimes P_2; U) \;=\; \left(\sup_{U_1} R_{r, \mathrm{PMF}}(P_1; U_1)\right)\!\left(\sup_{U_2} R_{r, \mathrm{PMF}}(P_2; U_2)\right).$$
   The `≥` direction holds identically for product kernels $K_1 \otimes K_2$; the `≤` direction follows from Theorem 3 with $Q_{12} = Q_1 \otimes Q_2$ and Beckner–Minkowski tensorization of positive $L^\beta \to L^r$ operators (using $r/\beta \ge 1$ for $r > \beta$, and collapse to $1$ for $1 \le r \le \beta$).
2. **Strict failure of single-letter tensorization in Mode RN:** On $P = \mathrm{Bern}(1/5), Y = X$ at $\alpha = r = 3$, **every** single-letter Mode RN kernel satisfies $R_{3, \mathrm{RN}}(P; U) \le (44/25)^{1/3}$ (Theorem 4), **yet** on $P^{\otimes 15}$ there exists an explicit finite Mode RN kernel achieving
   $$R_{3, \mathrm{RN}}(P^{\otimes 15}; U) \;>\; \left(\left(\frac{44}{25}\right)^{\!1/3}\right)^{\!15}.$$
   Numerically, strict super-multiplicativity already occurs at $n = 2$: $s_1^2 = 1.446172 < s_2 = 1.456673$ on $\mathrm{Bern}(0.2)$, and $s_1^2 = 1.317013 < s_2 = 1.332694$ on $\mathrm{Bern}(0.1)$.
3. **Exact $n$-letter Mode RN regularization theorem (one-cleanup-symbol product kernel):** For **any** finite $P_{XY}$, any $\alpha > 1$, $r > 1$, and any single-letter Mode PMF witness $(\mu_j, g_j)_{j=1}^m$ achieving value $V := \mathbb{E}_{P_Y}[(\sum_j \mu_j (T_{X|Y} g_j)(Y)^r)^{1/r}]$ with mean $a_j := \mathbb{E}_{P_X}[g_j]$ and mass parameter
   $$\Lambda \;:=\; \max_{x \in \mathcal{X}} \sum_{j = 1}^m \mu_j a_j^{r - 1} g_j(x) \;>\; 0,$$
   the explicit product kernel on $(\mathrm{Fin}\, n \to \mathrm{Fin}\, m) \sqcup \{*\}$ with active column weights $\varepsilon \prod_{i=1}^n \mu_{j_i} a_{j_i}^{r-1} g_{j_i}(x_i)$ ($\varepsilon = \frac{1}{2} \Lambda^{-n}$) and a single cleanup symbol $*$ absorbing the remainder $\ge 1/2$ achieves
   $$R_{r, \mathrm{RN}}(P^{\otimes n}; U) \;\ge\; \left(1 + 2^{r + 1} \Lambda^n\right)^{-1/r} V^n \qquad (\forall n \in \mathbb{N}).$$
   Consequently, whenever $\Lambda < 1$ (which holds identically on the diagonal $r = \alpha > 2$ for every non-trivial block-independent source since $\sum_j \mu_j a_j^{\alpha-1} g_j(x) = \mu_{\mathrm{block}(x)} < 1$, and across all tested asymmetric noisy channels), Mode RN **asymptotically recovers Mode PMF**:
   $$\lim_{n \to \infty} \left(\sup_{U : U - X^n - Y^n} R_{r, \mathrm{RN}}(P^{\otimes n}; U)\right)^{\!1/n} \;=\; \sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(P; U).$$

---

### Theorem 6 (Exact Second-Order Block-Independence Characterization for Bound A, $\beta < r < \infty$)

For every finite joint distribution $P_{XY}$, every $\alpha > 1$, and every $r \in (\beta, \infty)$:
$$\sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(U) = \exp\!\left(\left(\frac{\alpha - 1}{\alpha} - \frac{1}{r}\right) I_{\alpha(1 - 1/r)}(X, Y)\right) \iff P_{XY} \text{ is block-independent } (X \perp Y \mid K_{\mathrm{GK}}),$$
i.e., the bipartite support $\{(x, y) : P_{XY}(x, y) > 0\}$ is a disjoint union of complete bipartite rectangles on which $h(x, y) = P_{XY}(x, y) / (P_X(x) P_Y(y))$ is constant per block (covering all independent sources, all deterministic channels $Y = \phi(X)$, and all reverse deterministic channels $X = \psi(Y)$).

---

### Theorem 7 (Critical Hyperbola $r^2 - \alpha r + \alpha = 0$ and Exact DSBS Phase Transition)

1. **Critical hyperbola for Mode RN ($\alpha \ge 4$):** On **any** non-uniform binary identity distribution $X \sim \mathrm{Bern}(p), Y = X$ ($p \in (0, 1)$), the per-symbol regularization weight scales as $\mu_x a_x^{r-1} g_x(x) \propto p_x^{(r^2 - \alpha r + \alpha)/(\alpha(r - 1))}$, which becomes **identically constant across $x$** along the hyperbola $r^2 - \alpha r + \alpha = 0$ (e.g., $(\alpha, r) = (4, 2)$ or $(5, \frac{5 \pm \sqrt{5}}{2})$). Along this curve, the identity channel $U = X$ attains **exact single-letter equality** in Mode RN with Bound A:
   $$R_{r, \mathrm{RN}}(X) = \exp\!\left(\left(\frac{\alpha - 1}{\alpha} - \frac{1}{r}\right) I_{\alpha(1 - 1/r)}(X, X)\right) = \left(p^{1/\gamma} + (1 - p)^{1/\gamma}\right)^{1 - 1/r},$$
   without shattering or multi-letter regularization.
2. **Exact 1D reduction, interior optimum, and Bonami–Beckner phase transition on $\mathrm{DSBS}(\varepsilon)$:** For $\varepsilon \in (0, 1/2)$ and $\rho = 1 - 2\varepsilon$,
   $$\sup_{U : U - X - Y} R_{r, \mathrm{RN}}(U) = \sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(U) = \max_{t \in [0, 1]} \frac{\left(\frac{1}{2}\left[(1 + \rho t)^r + (1 - \rho t)^r\right]\right)^{1/r}}{\left(\frac{1}{2}\left[(1 + t)^\beta + (1 - t)^\beta\right]\right)^{1/\beta}}.$$
   - At $\alpha = r = 3$, complete collapse $\sup_U R_3(U) = 1$ holds **if and only if** $\varepsilon \in [1/4, 1/2]$ (the exact Bonami–Beckner hypercontractive threshold $(1 - 2\varepsilon)(\alpha - 1) \le 1$). At the critical point $\varepsilon = 1/4$, both $\exp(\frac{2}{3} I_3) = (7/4)^{1/3} > 1$ and Bound A $= (5/4)^{1/3} > 1$, yet $\sup_U R_3(U) = 1$.
   - At $\alpha = r = 3$ and $\varepsilon = 11/50$ ($\rho = 14/25$), $t = 3/5$ yields an exact rational interior-optimum certificate:
     $$R(X)^3 = \frac{1213}{1250} < 1 = R(\mathrm{const})^3 < \frac{20917}{20250} = R(U_{3/5})^3 < \frac{821}{625} = B_{I_2}^3 < \frac{1213}{625} = M_{I_3}^3,$$
     proving that neither $U = \mathrm{const}$ nor $U = X$ is optimal in general.

### Source Clarifications Across `arXiv:2405.08352` Versions

- `v1` (May 2024) and `v2` (July 2025) misprinted `≤` in Eq. `(eq:varRepresProb)` despite proving `≥`; `v3` (August 2026) corrected the sign to `≥` and added a single counterexample ($\mathrm{Bern}(1/2), Y = X$) under the Radon–Nikodym reading.
- Our work settles **all** $P_{XY}$, **all** finite $\alpha > 1$, **all** outer exponents $r \in [1, \infty]$, and **both** norm interpretations (`RN` and `PMF`), while establishing the exact $r = \infty$ repair, exact minimum auxiliary cardinality, exact strong duality for both modes, and the exact tensorization dichotomy.
- *Infinite-$I_\alpha$ edge case:* When $I_\alpha(X, Y) = +\infty$, strict separation $1 < +\infty$ still holds for $1 \le r \le \beta$, whereas for $r > \beta$ both sides can diverge to $+\infty$ (e.g. $X \sim \mathrm{Unif}[0, 1], Y = X$ via $K$-bin quantization).

---

## 2. Proof Sketches of the Core Theorems

### 2.1 Phase Diagram Upper Bounds (Theorem 1)

Set $w(u) := \|f(u, \cdot)\|_{L^\beta(P_X)}$, $N_r := \mathbb{E}_{P_Y}[\|f_Y(\cdot, Y)\|_{L^r(P_U)}]$, and $D_r := \|w\|_{L^r(P_U)}$.
- **Regime I ($1 \le r \le \beta$):** Apply Minkowski's inequality in $L^r(P_U)$, total expectation, Jensen ($L^1(P_X) \le L^r(P_X)$), Tonelli, and $L^p(P_X)$ monotonicity ($r \le \beta$):
  $$N_r \le \mathbb{E}_{P_Y}\mathbb{E}_{P_{X|Y}}[\|f(\cdot, X)\|_{L^r(P_U)}] = \mathbb{E}_{P_X}[\|f(\cdot, X)\|_{L^r(P_U)}] \le \left(\mathbb{E}_{P_U}[\|f(U, \cdot)\|_{L^r(P_X)}^r]\right)^{1/r} \le D_r.$$
- **Regime II ($\beta < r < \infty$):** Let $\gamma := \alpha(1 - 1/r) \in (1, \alpha)$, $s_1 := \frac{1}{\alpha} + \frac{1}{r}$, and $s_2 := \frac{1}{\beta} - \frac{1}{r} > 0$, so $s_1 + s_2 = 1$. Factor $h_y(x) f(u, x) = h_y(x)^{1 - 1/r} \cdot (h_y(x)^{1/r} f(u, x)^{\beta/r}) \cdot f(u, x)^{1 - \beta/r}$. Applying two 2-term weighted Hölder inequalities under $P_X$ with conjugate pairs $(1/s_1, 1/s_2)$ and $(\alpha s_1, r s_1)$ and raising to power $r$ gives the **exact pointwise Bound-A inequality**:
  $$f_Y(u, y)^r \;\le\; \|h_y\|_{L^\gamma(P_X)}^{r - 1} \cdot w(u)^{r - \beta} \, \mathbb{E}_{P_X}[h_y f(u, \cdot)^\beta].$$
  Taking $\mathbb{E}_{P_U}[\cdot]^{1/r}$, integrating over $P_Y$, and applying Hölder under $P_Y$ with conjugate exponents $(\frac{r}{r - 1}, r)$ cancels $\mathbb{E}_{P_Y}[h_Y(x)] = 1$ via Tonelli, yielding $N_r \le (\mathbb{E}_{P_Y}[\|h_Y\|_{L^\gamma(P_X)}])^{1 - 1/r} D_r$. By order monotonicity $I_\gamma \le I_\alpha$ and strict Bernoulli $t^\alpha - 1 - \alpha(t - 1) \ge 0$, this is strictly below $\exp(\frac{\alpha - 1}{\alpha} I_\alpha)$ whenever $X \not\perp Y$.

### 2.2 Exact Repair and Minimum Cardinality at $r = \infty$ (Theorem 2)

- **Converse and universal finite-$|U|$ attainment:** For every $u, y$, Hölder under $P_X$ gives $f_Y(u, y) \le \|h_y\|_{L^\alpha(P_X)} \|f(u, \cdot)\|_{L^\beta(P_X)}$, giving $R_\infty(U) \le \mathbb{E}_{P_Y}[\|h_Y\|_{L^\alpha(P_X)}]$. Conversely, on $\mathcal{Y} \sqcup \{1, \dots, K\}$ with $K > \max_x \sum_y g_y^\star(x)$, every active symbol $\mathrm{inl}\, y$ ($P_Y(y) > 0$) has $L^\beta$-norm $1/K$ and $f_Y(\mathrm{inl}\, y, y) = \|h_y\|_{L^\alpha(P_X)} / K$, while every cleanup symbol $\mathrm{inr}\, k$ is pointwise $\le 1/K$, hence has $L^\beta$-norm $\le 1/K$.
- **Exact minimum cardinality on $\mathrm{Bern}(p), Y = X$ ($0 < p \le 1/2$):** Let $c := \max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}$ and let $u_0$ attain $\max_u P_{U|X}(u \mid 1)$. Equality in $p\, P_{U|X}(u_0 \mid 1) + (1 - p) \max_u P_{U|X}(u \mid 0) = (p^{1/\alpha} + (1 - p)^{1/\alpha}) c$ forces both terms to saturate their pointwise $L^\beta$ bounds: $P_{U|X}(u_0 \mid 1) = c\, p^{-1/\beta}$ and $P_{U|X}(u_0 \mid 0) = 0$. Since $P_{U|X}(u_0 \mid 1) \le 1$, we get $c \le p^{1/\beta}$. Every remaining symbol $u \in U \setminus \{u_0\}$ obeys $P_{U|X}(u \mid 0) \le c\, (1 - p)^{-1/\beta}$, and summing over the $|U| - 1$ symbols gives $1 = \sum_{u \ne u_0} P_{U|X}(u \mid 0) \le (|U| - 1) (p / (1 - p))^{1/\beta}$, i.e., $|U| \ge 1 + ((1 - p)/p)^{(\alpha - 1)/\alpha}$. Conversely, for every integer $k \ge ((1 - p)/p)^{(\alpha - 1)/\alpha}$, the explicit kernel on $\mathrm{Fin}(1 + k)$ satisfies $\max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)} = p^{1/\beta}$ and attains exact equality.

### 2.3 Strong Duality for Mode PMF and Mode RN via Two-Step Hahn–Banach (Theorems 3 & 4)

- **Mode PMF (Theorem 3):** Weak duality follows from Hölder under $Q_Y$ with exponents $(\frac{r}{r - 1}, r)$. For strong duality, a shattering construction on $\mathrm{Fin}\, m \sqcup \mathrm{Fin}\, K$ ($K \to \infty$, cleanup contribution $O(K^{-r}) \to 0$) shows that $\sup_U R_{r, \mathrm{PMF}}(U) \le M$ implies disjointness of the open convex superlevel set $s = \{z \in \mathbb{R}^{\mathcal{Y}} : (\forall y \in \operatorname{supp}(P_Y), z_y > 0) \wedge \sum_y P_Y(y) z_y^{1/r} > M\}$ and $t = \operatorname{conv}\{y \mapsto (T_{X|Y} g)(y)^r : g \ge 0, \|g\|_\beta = 1\}$. Applying `geometric_hahn_banach_open` yields $\lambda_y > 0$ on $\operatorname{supp}(P_Y)$ and $c > 0$; setting $Q_Y(y) \propto \lambda_y^{-1/(r-1)} P_Y(y)^{r/(r-1)}$ gives $S^{r-1} c \le M^r$ and reweighted norm $\le M$.
- **Mode RN (Theorem 4):** Define the zero-mean Bayes-coupling defect $\Psi(g)(x) := (\mathbb{E}_{P_X}[g])^{r - 1}(g(x) - \mathbb{E}_{P_X}[g])$ on $\operatorname{supp}(P_X)$ (zero off $\operatorname{supp}(P_X)$), and let $t_{\mathrm{RN}} := \operatorname{conv}\{(\,(T_{X|Y} g)^r,\, \Psi(g)\,) : g \ge 0, \|g\|_\beta = 1\} \subset \mathbb{R}^{\mathcal{Y}} \times E$, where $E := \{w \in \mathbb{R}^{\mathcal{X}} : \operatorname{supp}(w) \subseteq \operatorname{supp}(P_X) \wedge \sum_x P_X(x) w(x) = 0\}$.
  1. Every point $(z, 0) \in t_{\mathrm{RN}}$ on the zero-defect slice $t_{\mathrm{slice}}$ is realized **exactly** (without shattering) by a finite Mode RN Markov kernel $K(j \mid x) \propto \mu_j a_j^{r - 1} g_j(x)$ on $\mathrm{Fin}\, m$, hence $s$ and $t_{\mathrm{slice}}$ are disjoint.
  2. **First Hahn–Banach separation** in $\mathbb{R}^{\mathcal{Y}}$ separates $s$ and $t_{\mathrm{slice}}$, giving $\lambda_y > 0$, $c > 0$, and $Q_Y(y) \propto \lambda_y^{-1/(r-1)} P_Y(y)^{r/(r-1)}$ with $S^{r-1} c \le M^r$.
  3. **Second Hahn–Banach separation** in $\mathbb{R} \times E$ separates the open convex cone $C_{\mathrm{big}} := \{(u, w) : \exists p \in t_{\mathrm{RN}},\, t > 0,\; u < t(\langle \lambda, p_1 \rangle - c) \wedge w = t\, p_2\}$ from $\{(0, 0)\}$. Openness of $C_{\mathrm{big}}$ follows constructively without calculus via the Slater perturbation $g_v := (1 + v) / \|1 + v\|_\beta$ for small $v \in E$, which satisfies $\Psi(g_v) = \|1 + v\|_\beta^{-r} v$ identically! Since $(-1, 0) \in C_{\mathrm{big}}$ (via $g \equiv 1$), the separating functional $F$ satisfies $\alpha_0 := F(1, 0) > 0$, yielding the explicit Lagrange potential $\eta(x) := S^{r - 1} F(0, \mathrm{proj}_E(e_x)) / (\alpha_0 P_X(x))$ and closing the dual bound for all $g \ge 0$, $\|g\|_\beta = 1$.

### 2.4 Tensorization Dichotomy and One-Cleanup-Symbol Regularization (Theorem 5)

- **Mode PMF tensorization (`≤`):** Given dual distributions $Q_1, Q_2$ achieving $M_1, M_2$ for $P_1, P_2$ ($r > \beta$), form $Q_{12} = Q_1 \otimes Q_2$ and $h_1(y_1, x_2) := \sum_{x_1} P_1(x_1 \mid y_1) g(x_1, x_2)$. Applying $P_2$'s dual bound for fixed $y_1$, weighted Minkowski's inequality with exponent $r / \beta \ge 1$ on $Y_1 \times X_2$, and $P_1$'s dual bound for fixed $x_2$ proves $\|(d(P_1 \otimes P_2)_Y / dQ_{12}) (T_1 \otimes T_2)\|_{L^\beta \to L^r}^+ \le M_1 M_2$.
- **Mode RN one-cleanup-symbol product kernel:** Given $(\mu_j, g_j)_{j=1}^m$ with $\Lambda := \max_x \sum_j \mu_j a_j^{r-1} g_j(x) > 0$, set $\varepsilon := \frac{1}{2} \Lambda^{-n}$ and put $K(\mathrm{inl}\, \mathbf{j} \mid \mathbf{x}) := \varepsilon \prod_{i=1}^n \mu_{j_i} a_{j_i}^{r-1} g_{j_i}(x_i)$, with a single cleanup symbol $\mathrm{inr}\, ()$ carrying the remainder $\mathrm{rem}(\mathbf{x}) \in [1/2, 1]$. Then $P_U(\mathrm{inr}\, ()) \ge 1/2$, so the cleanup Radon–Nikodym derivative is bounded pointwise by $2$ and contributes at most $2^r$ to $D_r^r$, while active symbols contribute exactly $\varepsilon$ to $D_r^r$ and $\ge \varepsilon^{1/r} V^n$ to $N_r$. Dividing yields $R_{r, \mathrm{RN}}(P^{\otimes n}; K) \ge \varepsilon^{1/r} (\varepsilon + 2^r)^{-1/r} V^n = (1 + 2^{r+1} \Lambda^n)^{-1/r} V^n$.
- **Strict failure of Mode RN tensorization on $\mathrm{Bern}(1/5), Y = X, \alpha = r = 3$:** Taking $\mu = (1/3, 2/3)$ and $g_0 = (5^{2/3}, 0)$, $g_1 = (0, (5/4)^{2/3})$ gives $V = (9/5)^{1/3}$ and $\Lambda = 2/3 < 1$. At $n = 15$, $(44/25)^{15}(1 + 16 (2/3)^{15}) < (9/5)^{15}$ strictly beats the single-letter dual certificate $((44/25)^{1/3})^{15}$.

### 2.5 Block-Independence Characterization & Rational Certificates (Theorems 6 & 7)

- **Block-independence iff (Theorem 6):** On any non-block-independent $P_{XY}$, partition $\operatorname{supp}(P_Y) = G \sqcup B$ into pure block-independent fibers $G$ and non-block-independent fibers $B \ne \emptyset$ (having disjoint $X$-supports $X_G, X_B$). By exact equality characterization of the two weighted Hölder steps, the continuous deficit $\Delta_B(g) = \sum_{y \in B} P_Y(y)(\mathbb{E}_{P_X}[h_y g^\beta] - \|h_y\|_\gamma^{-(r-1)} (T_{X|Y} g)(y)^r)$ is strictly positive on the compact unit sphere $K_B = \{g \ge 0 : \operatorname{supp}(g) \subseteq X_B, \|g\|_\beta = 1\}$ (compact via Tychonoff), hence has minimum $\delta > 0$. Rescaling $Q_Y^\star$ by $\lambda_B = (1 - \delta/2)^{1/(r-1)} < 1$ on $B$ and $\lambda_G > 1$ on $G$ drops the dual reweighted norm strictly below Bound A.
- **DSBS($\varepsilon$) at $\alpha = 3$ ($\beta = 3/2$):** Exact identities $g_\rho(t) = 1 + 3\rho^2 t^2$ and $d(t) = \frac{1}{2} + \frac{3}{2} t^2 + \frac{1}{2}(1 - t^2)^{3/2}$ reduce Bonami–Beckner collapse at $\rho \le 1/2$ to $(1 - u)^3 - (1 - \frac{3}{2} u)^2 = u^2(\frac{3}{4} - u) \ge 0$ on $u = t^2 \in [0, 2/3]$, and strict violation for $\rho > 1/2$ to $(1 - \frac{3}{2} u + \frac{3}{4} u^2)^2 - (1 - u)^3 = u^2(\frac{3}{4} - \frac{5}{4} u + \frac{9}{16} u^2) \ge 0$ on $u \in (0, 1/2]$.
- **Mode RN strict separation at $r = \infty$ on $\mathrm{Bern}(1/5), Y = X, \alpha = 3$:** Splitting at $c = \max_u \|q_u\|_{3/2} = 7/6$ and using the rational ellipse point $(a, b) = (22/13, 19/26)$ on $a^2 + 4 b^2 = 5$ gives $R_{\infty, \mathrm{RN}} \le \max(5^{-1/3} + 6/7,\; 484/845 + (4/5)^{1/3}) \approx 1.501099 < 1.513121 \approx 5^{-1/3} + (4/5)^{1/3}$.

---

## 3. Independent Two-Way Verification Evidence

### Verification 1: Machine-Checked Lean 4.36.0 + Mathlib Proof (`Probe.lean`)

All **43 theorems** across 14 sections (~8,370 lines) are formally verified in Lean 4.36.0 (`lean -j1 -DwarningAsError=true`, exit code 0, zero warnings, zero `sorry`, zero `admit`, zero `native_decide`), with `#print axioms` confirming exclusively `[propext, Classical.choice, Quot.sound]`:

- **Original diagonal $r = \alpha$ (14 theorems):** `ratioRN_le_sibsonExp`, `ratioPMF_le_sibsonExp`, `ratioRN_le_one_of_le_two`, `ratioPMF_le_one_of_le_two`, `ratioRN_le_shifted_sibson`, `ratioPMF_le_shifted_sibson`, `JointDist.sibsonMI_mono`, `equality_in_sup_iff_indep_RN`, `equality_in_sup_iff_indep_PMF`, `unifId_ratioRN_idKernel`, `unifId_ratioPMF_idKernel`, `unifId_sharpUniversalBound_eq`, `dsbs_varNum_le_1d`, `dsbs_interior_optimum_alpha3`.
- **Full $(r, \alpha)$ phase diagram (4 theorems):** `ratioRNGen_le_sharpGenBound`, `ratioPMFGen_le_sharpGenBound`, `equality_in_sup_gen_iff_indep_RN`, `equality_in_sup_gen_iff_indep_PMF`.
- **Exact $r = \infty$ repair & minimum auxiliary cardinality (6 theorems):** `varNumInf_eq_max_guessing`, `ratioPMFInf_le_sibsonExp`, `exists_exact_attaining_kernel_inf`, `bernId_inf_card_lower_bound`, `bernId_inf_card_attains`, `bernId_inf_unbounded_card`.
- **Mode PMF strong duality & hypercontractive operator bound (3 theorems):** `ratioPMFGen_le_hc_norm`, `ratioRNGen_le_hc_norm`, `maurey_pietsch_sibson_duality`.
- **Mode RN strong duality & rational degree-6 SOS dual certificate (3 theorems):** `rn_varNumGen_le_dual`, `maurey_pietsch_sibson_duality_RN`, `bernId_oneFifth_RN_le_44_25`.
- **Tensorization dichotomy & $n$-letter Mode RN regularization (5 theorems):** `ratioPMFGen_prod`, `pmf_exact_tensorization`, `rn_product_regularization_of_lambda_lt_one`, `rn_product_regularization_asymptotic`, `bernId_oneFifth_RN_breaks_tensorization`.
- **Critical hyperbola, block-independence iff, DSBS phase transition, & Mode RN $r = \infty$ separation (8 theorems):** `bernId_critical_hyperbola_exact_RN`, `bernId_alpha4_r2_exact_RN`, `blockIndep_sup_pmf_eq_boundA`, `sup_pmf_eq_boundA_iff_blockIndep`, `dsbs_alpha3_collapse_iff`, `dsbs_quarter_alpha3_bounds`, `ratioRNInf_le_sibsonExp`, `bernId_oneFifth_inf_RN_strict_sep`.

### Verification 2: Exact Rational Arithmetic and Numerical Suite (`reproduce_sibson_variational.py`)

Running the standalone Python verification script (`exit 0`, zero warnings) independently confirms all 7 verification suites:
1. **Exact rational certificates (`fractions.Fraction`):** All five rational certificates (`DSBS(11/50)`, `DSBS(1/4)`, `Bern(1/5)` at $(3, 3)$ and $(4, 2)$, ellipse point $(22/13, 19/26)$ at $(3, \infty)$, exact degree-6 SOS polynomial identity in $\mathbb{Q}[t]$ for $Q = (3/8, 5/8), \eta = (2, 0)$, and exact $n = 15$ non-tensorization inequality $(44/25)^{15}(1 + 16(2/3)^{15}) = 4992.0102 < 6746.6406 = (9/5)^{15}$) verified with zero floating-point error.
2. **Full $(r, \alpha)$ phase-diagram stress test (`14,400` trials):** `0` violations across 120 random sparse/dense joint distributions, $r \in [1, \infty]$, $\alpha \in [1.25, 5.0]$, both modes (`max ratio = 1.0000000000000002`).
3. **Exact finite-$|U|$ attainment and minimum cardinality at $r = \infty$:**
   - Across all 64 benchmark + random $4 \times 5$ distributions ($\alpha \in \{1.5, 2.0, 3.0, 5.0\}$), Mode PMF attains $\exp(\frac{\alpha - 1}{\alpha} I_\alpha)$ with max error `8.88e-16`.
   - Minimum-cardinality threshold $|U|_{\min} = 1 + \lceil ((1 - p)/p)^{(\alpha - 1)/\alpha} \rceil$ on $\mathrm{Bern}(p), Y = X$:

| $(p, \alpha)$ | $1 + ((1 - p)/p)^{(\alpha - 1)/\alpha}$ | $|U|_{\min}$ | $R_{\infty, \mathrm{PMF}}(|U|_{\min})$ | $\exp(\frac{\alpha - 1}{\alpha} I_\alpha)$ | $\sup_{|U| = |U|_{\min} - 1} R_{\infty, \mathrm{PMF}}$ |
|---|---:|---:|---:|---:|---:|
| $(0.50, 2.0)$ | `2.0000` | `2` | `1.4142135624` | `1.4142135624` | — |
| $(0.20, 3.0)$ | `3.5198` | `4` | `1.5131213144` | `1.5131213144` | `1.455940` ($<$ Sibson) |
| $(0.10, 2.0)$ | `4.0000` | `4` | `1.2649110641` | `1.2649110641` | `1.176712` ($<$ Sibson) |
| $(0.05, 3.0)$ | `8.1204` | `9` | `1.3514507224` | `1.3514507224` | `1.154450` ($<$ Sibson) |

4. **Exact Maurey–Pietsch–Sibson Strong Duality (Mode PMF, max gap `7.18e-08` across 11 cases):**

| Distribution $P_{XY}$ | $(\alpha, r)$ | Primal (Carathéodory) | Dual (Minimax) | $\| \text{gap} \|$ | Bound A ($Q_Y^\star$) | Bound B (HC, $P_Y$) |
|---|---:|---:|---:|---:|---:|---:|
| $\mathrm{Bern}(0.2), Y = X$ | $(3, 3)$ | `1.2164404` | `1.2164404` | `1.46e-08` | `1.216440` | `1.709976` |
| $\mathrm{DSBS}(0.10)$ | $(3, 3)$ | `1.1351867` | `1.1351867` | `2.16e-09` | `1.179274` | `1.135187` |
| $\mathrm{DSBS}(0.22)$ | $(3, 3)$ | `1.0108927` | `1.0108927` | `1.80e-09` | `1.095186` | `1.010893` |
| $\mathrm{DSBS}(0.25)$ | $(3, 3)$ | `1.0000000` | `1.0000000` | `0.00e+00` | `1.077217` | `1.000000` |
| Z-channel$(0.3)$ | $(3, 3)$ | `1.0891628` | `1.0891628` | `3.57e-09` | `1.149987` | `1.127299` |
| Z-channel$(0.3)$ | $(4, 2)$ | `1.0455699` | `1.0455699` | `3.09e-10` | `1.110503` | `1.045570` |
| $\mathrm{BEC}(0.4)$ | $(3, 3)$ | `1.0827870` | `1.0827870` | `1.08e-08` | `1.159486` | `1.119840` |
| $\mathrm{Mix}(\text{atom} + \mathrm{DSBS})$ | $(3, 3)$ | `1.2763434` | `1.2763434` | `5.12e-08` | `1.328784` | `1.292661` |
| $\mathrm{DSBS}(0.15)$ | $(3, 5)$ | `1.1768627` | `1.1768627` | `2.67e-10` | `1.219694` | `1.176863` |
| $\mathrm{DSBS}(0.15)$ | $(5, 3)$ | `1.1768627` | `1.1768627` | `7.18e-08` | `1.240778` | `1.176863` |

5. **Exact Maurey–Pietsch–Lagrange Strong Duality (Mode RN, max gap `2.64e-07` across 8 asymmetric/noisy cases):**

| Distribution $P_{XY}$ | $(\alpha, r)$ | Primal (RN) | Dual (RN, $Q_Y, \eta$) | $\| \text{gap} \|$ | Mode PMF | Optimal $\eta_0$ |
|---|---:|---:|---:|---:|---:|---:|
| $\mathrm{Bern}(0.2), Y = X$ | $(3, 3)$ | `1.2025692` | `1.2025689` | `2.64e-07` | `1.2164404` | `+2.0942` |
| $\mathrm{Bern}(0.2), Y = X$ | $(4, 3)$ | `1.2898208` | `1.2898207` | `1.08e-07` | `1.2908457` | `+0.6003` |
| $\mathrm{Bern}(0.2), Y = X$ | $(3, 5)$ | `1.2864420` | `1.2864421` | `7.00e-08` | `1.3257768` | `+12.9942` |
| Z-channel$(0.3)$ | $(3, 3)$ | `1.0822537` | `1.0822537` | `8.72e-09` | `1.0891628` | `-0.7507` |
| Z-channel$(0.3)$ | $(4, 2)$ | `1.0407936` | `1.0407936` | `1.79e-10` | `1.0455699` | `-0.2628` |
| Skewed $2 \times 2$ | $(3, 3)$ | `1.0306390` | `1.0306390` | `9.92e-09` | `1.0322885` | `+0.3986` |
| $\mathrm{BEC}(0.4)$ asym | $(3, 3)$ | `1.0643712` | `1.0643712` | `1.55e-08` | `1.0786648` | `+1.1740` |
| $\mathrm{BEC}(0.4)$ asym | $(4, 3)$ | `1.1193254` | `1.1193255` | `6.01e-08` | `1.1263395` | `+0.8835` |

6. **Tensorization dichotomy verification:**
   - **Mode PMF exact tensorization** on asymmetric $\mathrm{Z\text{-}channel}(0.3) \otimes \mathrm{Bern}(0.2)$: at $(\alpha, r) = (3, 3)$, $d_1 d_2 = 1.3249016 = \mathrm{Dual}(Q_1 \otimes Q_2) = 1.3249016$, $\mathrm{Primal}(P_1 \otimes P_2) = 1.3248997$; at $(4, 2)$, $d_1 d_2 = 1.2110754 = \mathrm{Dual}(Q_1 \otimes Q_2) = 1.2110754$, $\mathrm{Primal}(P_1 \otimes P_2) = 1.2110691$.
   - **Mode RN strict non-tensorization at $n = 2$** at $(\alpha, r) = (3, 3)$: on $\mathrm{Bern}(0.2)$, $s_1^2 = 1.4461720 < s_2 = 1.4566727$ (`+0.0105006`); on $\mathrm{Bern}(0.1)$, $s_1^2 = 1.3170130 < s_2 = 1.3326942$ (`+0.0156812`).
7. **Diagonal multi-cardinality (`|U| ∈ {2, 3, 4, 8, 32}`), DSBS 1D cross-check, shattering sharpness, adjoint symmetry, and critical hyperbola:**
   - DSBS 1D exact reduction matches multi-cardinality optimization to `3.41e-09` (`DSBS(0.10)`), `3.81e-10` (`DSBS(0.22)`), and `0.00e+00` (`DSBS(0.25)`, `DSBS(0.30)`).
   - Adjoint symmetry on `DSBS(0.15)`: `sup(a=3, r=5) = 1.1768627446 == sup(a=5, r=3) = 1.1768627446` (`< 1e-12`).
   - Mode PMF shattering ($K = 4000$) hits Bound A to `5.80e-14` (`Bern(0.2), a=3`), `2.22e-16` (`Bern(0.2), a=5`), `5.39e-11` (`Cat(0.1,0.3,0.6), a=3`), and `4.44e-16` (`Cat(0.1,0.3,0.6), a=5`).
   - Critical hyperbola $r^2 - \alpha r + \alpha = 0$ on `Bern(0.2), Y = X`: Mode RN $U = X$ hits Bound A to `2.22e-16` at $(4, 2)$, `0.00e+00` at $(5, \frac{5 - \sqrt{5}}{2})$, and `4.44e-16` at $(5, \frac{5 + \sqrt{5}}{2})$.

---

## 4. Remaining Open Directions

1. **Universal regularization of Mode RN when $\Lambda \ge 1$:** Theorem 5 proves that Mode RN asymptotically regularizes to Mode PMF whenever $\Lambda = \max_x \sum_j \mu_j a_j^{r - 1} g_j(x) < 1$ (which holds for all diagonal $r = \alpha > 2$ block-independent sources and all tested benchmarks). Determining whether $\lim_{n \to \infty} (\sup_U R_{r, \mathrm{RN}}(P^{\otimes n}; U))^{1/n} = \sup_U R_{r, \mathrm{PMF}}(P; U)$ persists universally even inside the critical hyperbola $r^2 - \alpha r + \alpha < 0$ when $\Lambda \ge 1$ (e.g., $\mathrm{Bern}(p), Y = X$ with tiny $p$ at $\alpha = 5, r = 2$) remains an intriguing open question.
2. **Sharp minimum auxiliary cardinality at $r = \infty$ for general noisy channels:** Theorem 2 settles the exact threshold $|U|_{\min} = 1 + \lceil ((1 - p)/p)^{(\alpha - 1)/\alpha} \rceil$ for $\mathrm{Bern}(p), Y = X$; characterizing the exact minimum cardinality for general non-deterministic $P_{XY}$ (tightening the universal upper bound $|\mathcal{Y}| + \lfloor 1 + \max_x \sum_y g_y^\star(x) \rfloor$) is a natural refinement.
3. **Continuous-alphabet generalizations:** Extending the exact attainment construction at $r = \infty$ (Theorem 2) and both strong-duality theorems (Theorems 3 & 4) from finite alphabets to general Polish/Borel spaces under $I_\alpha(X, Y) < \infty$ (replacing $\max_u$ with $\operatorname{ess\,sup}_u$ and shattering with measurable partitions) is an appealing analytic direction.
