# Complete Resolution, Phase Diagram, Exact Repair, Strong Duality, Tensorization Dichotomy, and Regularized Minimax Limit for the Probabilistic Variational Representation of Sibson's $\alpha$-Mutual Information

## 1. Executive Summary and Main Theorems

We completely resolve the open problem from Esposito, Gastpar, and Issa ([arXiv:2405.08352](https://arxiv.org/abs/2405.08352), Section 7.2, Theorem `thm:markovChainRepresentation`, Eq. `(eq:varRepresProb)`) for finite $\alpha \in (1, \infty)$—and establish the full structural theory surrounding it:

1. the **complete $(r, \alpha)$ phase diagram** for arbitrary outer norms $L^r(P_U)$ ($r \in [1, \infty]$), proving that **no finite $r \in [1, \infty)$** can recover $I_\alpha(X, Y)$ on any dependent distribution;
2. the **exact repaired variational representation at $r = \infty$** with tight universal finite-cardinality attainment ($|\operatorname{supp}(P_Y)| + \lceil \|S_{\max} - S\|_{L^\beta(P_X)} \rceil$ symbols for every finite noisy channel) and an **exact necessary and sufficient general-alphabet minimum auxiliary cardinality theorem** for every finite deterministic source $X \sim P_X, Y = X$;
3. **exact strong duality for both norm interpretations**—Maurey–Pietsch change-of-measure duality for the conditional-PMF ratio and Maurey–Pietsch–Lagrange duality (with a zero-mean Bayes-coupling potential $\eta : \mathcal{X} \to \mathbb{R}$) for the Radon–Nikodym ratio;
4. a **sharp tensorization dichotomy**: the conditional-PMF supremum **tensorizes with exact equality** across arbitrary product channels $P_1 \otimes P_2$, whereas the Radon–Nikodym supremum **strictly breaks single-letter tensorization** (certified explicitly by a rational degree-6 sum-of-squares dual bound and an explicit $n$-letter kernel);
5. a **universal $\theta$-interpolated Mode RN ceiling** ($\theta \in [0, 1]$) that tensorizes identically on $P^{\otimes n}$, unifies the order-shifted Sibson bound ($\theta = 1$, Bound A) and the direct Sibson ceiling $\exp(\frac{r - 1}{r} I_r(X, Y))$ ($\theta = 0$, Bound C), strictly improves **both** for interior $\theta \in (0, 1)$, and proves **permanent $n \to \infty$ exponential separation** between Mode RN and Mode PMF strictly inside the critical hyperbola $r^2 - \alpha r + \alpha < 0$ on **both deterministic sources** ($\mathrm{Bern}(2^{-20}), Y = X$) **and strictly noisy channels** ($\mathrm{BEC}(1/10)$ with input $\mathrm{Bern}(2^{-20})$);
6. the **exact $n$-letter regularized Mode RN minimax limit theorem** on every binary source $\mathrm{Bern}(p), Y = X$ across the entire $(r, \alpha)$ phase diagram (exhibiting a three-phase transition $\theta^\star = 1 \to \theta^\star \in (0, 1) \to \theta^\star = 0$ inside $r^2 - \alpha r + \alpha < 0$), proving that **$r^2 - \alpha r + \alpha = 0$ is the exact universal phase boundary** for asymptotic Mode RN regularization;
7. the **complete second-order block-independence characterization** for sharpness of Bound A, exact single-letter Mode RN attainment along the critical hyperbola $r^2 - \alpha r + \alpha = 0$, and the **exact Bonami–Beckner hypercontractive phase transition** on doubly symmetric binary sources.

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

### Theorem 2 (Exact Repair at $r = \infty$ and General-Alphabet Exact Minimum Auxiliary Cardinality)

Replacing the outer $L^\alpha(P_U)$ norm with $L^\infty(P_U)$ ($\max_u$) **completely repairs** the variational representation for every finite $\alpha \in (1, \infty)$—with **exact finite-cardinality attainment** and a direct operational guessing interpretation:
$$\exp\!\left(\frac{\alpha - 1}{\alpha}\, I_\alpha(X, Y)\right) \;=\; \max_{U : U - X - Y} \frac{\sup_{P_{\hat{U}|Y}} \Pr(U = \hat{U})}{\max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}} \;=\; \max_{U : U - X - Y} \frac{\mathbb{E}_{P_Y}\!\left[\max_u P_{U|Y}(u \mid Y)\right]}{\max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}}.$$
1. **Tight universal finite-cardinality optimizer for every noisy channel (Mode PMF):** For every finite $P_{XY}$ and every $\alpha > 1$, let $h_y(x) = \frac{P_{XY}(x, y)}{P_X(x) P_Y(y)}$, $g_y^\star(x) := h_y(x)^{\alpha - 1} / \|h_y\|_{L^\alpha(P_X)}^{\alpha - 1}$ (zero if $P_Y(y) = 0$), $S(x) := \sum_y g_y^\star(x)$, and $S_{\max} := \max_{x \in \operatorname{supp}(P_X)} S(x)$. For **every** integer $k \ge \left\|(S_{\max} - S)_+\right\|_{L^\beta(P_X)}$, the explicit kernel on $U = \operatorname{supp}(P_Y) \sqcup \mathrm{Fin}\, k$ with
   $$P_{U|X}(\mathrm{inl}\, y \mid x) = \frac{g_y^\star(x)}{S_{\max}}, \qquad P_{U|X}(\mathrm{inr}\, j \mid x) = \frac{1 - S(x)/S_{\max}}{k} \quad (x \in \operatorname{supp}(P_X))$$
   attains **exact equality** $R_{\infty, \mathrm{PMF}}(U) = \exp\!\left(\frac{\alpha - 1}{\alpha} I_\alpha(X, Y)\right)$ using $|\operatorname{supp}(P_Y)| + k$ symbols (e.g., $|U| = 2$ with $k = 0$ on every $\mathrm{DSBS}(\varepsilon)$). As $\alpha \to \infty$ ($\beta \to 1^+$), this recovers Issa–Wagner–Kamath's Maximal Leakage representation $\max_U \frac{\Pr(U = \hat{U}(Y))}{\max_u P_U(u)}$.
2. **Exact necessary and sufficient general-alphabet minimum cardinality for every finite deterministic source:** For **every** finite alphabet $\mathcal{X}$, every strictly positive distribution $P_X$, and every $\alpha > 1$ (with $p_{\min} := \min_{x \in \mathcal{X}} P_X(x)$), a finite auxiliary alphabet $U$ attains $R_{\infty, \mathrm{PMF}}(U) = \exp(\frac{\alpha - 1}{\alpha} I_\alpha(X, X))$ **if and only if**
   $$|U| \;\ge\; |U|_{\min}(P_X, \alpha) \;:=\; |\mathcal{X}| + \left\lceil \left(\sum_{x \in \mathcal{X}} \left(\left(\frac{P_X(x)}{p_{\min}}\right)^{\!(\alpha - 1)/\alpha} - 1\right)^{\!\alpha/(\alpha - 1)}\right)^{\!(\alpha - 1)/\alpha} \right\rceil.$$
   - For $|\mathcal{X}| = 2$, $X \sim \mathrm{Bern}(p)$ ($0 < p \le 1/2$), this simplifies identically to $|U|_{\min} = 1 + \left\lceil ((1 - p)/p)^{(\alpha - 1)/\alpha} \right\rceil$, which diverges as $p \to 0^+$ (proving that **no universal Carathéodory cardinality bound depending only on $(|\mathcal{X}|, |\mathcal{Y}|)$ can exist** for exact attainment at $r = \infty$).
   - As $\alpha \to \infty$, the sum becomes $\sum_x (P_X(x)/p_{\min} - 1) = 1/p_{\min} - |\mathcal{X}|$, recovering the classical Maximal Leakage cardinality threshold $\lceil 1/p_{\min} \rceil$, whereas for finite $\alpha$ it is strictly tighter (e.g., $\mathrm{Cat}(0.10, 0.45, 0.45)$ at $\alpha = 2$ requires exactly $|U|_{\min} = 5$ vs. $10$ for Maximal Leakage).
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
- **Exact relation between modes:** Mode PMF (Theorem 3) is the exact $\eta \equiv 0$ relaxation of Mode RN; the dual variable $\eta$ prices the exact Bayes marginal constraint $\sum_u P_U(u) q_u(x) = 1$.
- **Exact rational degree-6 sum-of-squares certificate on $\mathrm{Bern}(1/5), Y = X$ at $(\alpha, r) = (3, 3)$:** Substituting $Q = (3/8, 5/8)$ and $\eta = (2, 0)$ into Theorem 4 proves rigorously that **every** finite Markov chain satisfies
  $$\sup_{U : U - X - Y} R_{3, \mathrm{RN}}(U) \;\le\; \left(\frac{44}{25}\right)^{\!1/3} \approx 1.207362 \;<\; \left(\frac{9}{5}\right)^{\!1/3} \approx 1.216440 \;=\; \sup_{U : U - X - Y} R_{3, \mathrm{PMF}}(U),$$
  via the exact homogeneous degree-6 polynomial identity ($u = \sqrt{g(1)}, v = \sqrt{g(0)}$, $u^3 + 4 v^3 = 5$):
  $$\frac{28125}{4}\!\left(\frac{44}{25} - \Phi(u, v)\right) = 5 u^3\!\left(u - \frac{13}{2} v\right)^2\!(u + 13 v) + \frac{15}{4} u^4 v^2 + \frac{55}{4} u^3 v^3 + 240\!\left(u - \frac{2}{5} v\right)^2\!(5 u + v) v^3 + \frac{528}{5} v^6 \ge 0.$$

---

### Theorem 5 (Exact Tensorization Dichotomy and $\Lambda < 1$ Regularization)

Let $P_1 \otimes P_2$ denote the independent product of finite joint distributions $P_1, P_2$, and $P^{\otimes n}$ the $n$-fold i.i.d. product.
1. **Exact two-sided tensorization of Mode PMF:** For **all** finite $P_1, P_2$, all $\alpha > 1$, and all $r \ge 1$,
   $$\sup_{U : U - (X_1, X_2) - (Y_1, Y_2)} R_{r, \mathrm{PMF}}(P_1 \otimes P_2; U) \;=\; \left(\sup_{U_1} R_{r, \mathrm{PMF}}(P_1; U_1)\right)\!\left(\sup_{U_2} R_{r, \mathrm{PMF}}(P_2; U_2)\right).$$
2. **Strict failure of single-letter tensorization in Mode RN:** On $P = \mathrm{Bern}(1/5), Y = X$ at $\alpha = r = 3$, **every** single-letter Mode RN kernel satisfies $R_{3, \mathrm{RN}}(P; U) \le (44/25)^{1/3}$ (Theorem 4), **yet** on $P^{\otimes 15}$ there exists an explicit finite Mode RN kernel achieving $R_{3, \mathrm{RN}}(P^{\otimes 15}; U) > ((44/25)^{1/3})^{15}$. Numerically, strict super-multiplicativity already occurs at $n = 2$: $s_1^2 = 1.446172 < s_2 = 1.456673$ on $\mathrm{Bern}(0.2)$, and $s_1^2 = 1.317013 < s_2 = 1.332694$ on $\mathrm{Bern}(0.1)$.
3. **One-cleanup-symbol product regularization ($\Lambda < 1$):** For any finite $P_{XY}$, any $\alpha > 1, r > 1$, and any single-letter Mode PMF witness $(\mu_j, g_j)_{j=1}^m$ achieving $V$ with mass parameter $\Lambda := \max_x \sum_j \mu_j (\mathbb{E}_{P_X}[g_j])^{r-1} g_j(x) > 0$, the explicit product kernel on $(\mathrm{Fin}\, n \to \mathrm{Fin}\, m) \sqcup \{*\}$ achieves $R_{r, \mathrm{RN}}(P^{\otimes n}; U) \ge (1 + 2^{r+1} \Lambda^n)^{-1/r} V^n$. Hence whenever $\Lambda < 1$, Mode RN asymptotically recovers $\sup_U R_{r, \mathrm{PMF}}(P; U)$.

---

### Theorem 6 (Universal $\theta$-Interpolated Mode RN Bound, Bound C, and Permanent $n \to \infty$ Exponential Separation Inside the Critical Hyperbola)

A deeper structural obstruction separates Mode RN from Mode PMF **permanently at all block lengths $n \ge 1$**: in Mode RN, the Bayes marginal constraint $\sum_u P_U(u) q_u(x) = 1$ enforces $D_{r, \mathrm{RN}} \ge 1$ identically while the numerator is identically $\exp(\frac{r - 1}{r} I_r(U, Y)) \le \exp(\frac{r - 1}{r} I_r(X, Y))$ (Data Processing). Interpolating this direct Sibson ceiling (**Bound C**, $\theta = 0$) continuously with **Bound A** ($\theta = 1$) yields a universal tensorizing family of Mode RN bounds:

1. **Universal $\theta$-interpolated Mode RN bound ($\forall \theta \in [0, 1]$):** For **every** finite joint distribution $P_{XY}$, every $\alpha > 1$, every $r > \beta = \frac{\alpha}{\alpha - 1}$, every $\theta \in [0, 1]$, every block length $n \ge 1$, and every finite Markov kernel $K$ on $P^{\otimes n}$,
   $$R_{r, \mathrm{RN}}(P^{\otimes n}; K) \;\le\; \left[\exp\!\left(\left(1 - \frac{1}{r} - \frac{\theta}{\alpha}\right) I_{\gamma(\theta)}(X, Y)\right)\right]^n \;=\; \left[\left(\mathbb{E}_{P_Y}\!\left[\|h_Y\|_{L^{\gamma(\theta)}(P_X)}\right]\right)^{1 - \theta/r}\right]^n,$$
   where $\gamma(\theta) := \dfrac{1 - \theta/r}{\frac{1 - \theta}{r} + \frac{\theta}{\alpha}} \in (1, \infty)$ satisfies $\gamma(0) = r$ (**Bound C**: $\exp(\frac{r - 1}{r} I_r(X, Y))$) and $\gamma(1) = \alpha(1 - 1/r)$ (**Bound A**).
2. **Strict interior $\theta$-improvement over BOTH Bound A and Bound C:** Strictly inside the critical hyperbola $r^2 - \alpha r + \alpha < 0$ (where $\gamma(0) = r < \alpha(1 - 1/r) = \gamma(1)$), interior interpolation strictly beats both endpoints simultaneously: on $\mathrm{Bern}(1/1024), Y = X$ at $(\alpha, r) = (5, 2)$ and $\theta = 2/3$ ($\gamma(2/3) = 20/9$),
   $$U(2/3) = \left(2^{-9/2} + (1 - 2^{-10})^{9/20}\right)^{2/3} \approx 1.029266 \;<\; \min\big(\text{Bound A} \approx 1.030871,\; \text{Bound C} \approx 1.030762\big).$$
3. **Permanent $n \to \infty$ exponential separation between Mode RN and Mode PMF—on BOTH deterministic AND strictly noisy channels:** Inside $r^2 - \alpha r + \alpha < 0$ at $(\alpha, r) = (5, 2)$:
   - **Deterministic source** $P = \mathrm{Bern}(2^{-20}), Y = X$: for **every** $n \ge 1$ and **every** Mode RN kernel $K$, $R_{2, \mathrm{RN}}(P^{\otimes n}; K)^{1/n} \le \text{Bound C} = 2^{-10} + (1 - 2^{-20})^{1/2} < \frac{1025}{1024} < \text{Bound A} = \sup_U R_{2, \mathrm{PMF}}(P; U) \approx 1.001951$.
   - **Strictly noisy erasure channel** $P = \mathrm{BEC}(1/10)$ with input $\mathrm{Bern}(2^{-20})$: for **every** $n \ge 1$ and **every** Mode RN kernel $K$, $R_{2, \mathrm{RN}}(P^{\otimes n}; K)^{1/n} \le \text{Bound C} = \frac{9}{10}(2^{-10} + (1 - 2^{-20})^{1/2}) + \frac{1}{10} < \frac{10249}{10240} \approx 1.000879$, **yet** an explicit finite Mode PMF kernel on $\mathrm{Unit} \sqcup \mathrm{Fin}(2^{22})$ achieves $R_{2, \mathrm{PMF}}(P; K_{\mathrm{PMF}}) \approx 1.001562 > \frac{10249}{10240}$ (which tensorizes to $R_{2, \mathrm{PMF}}(P; K_{\mathrm{PMF}})^n$ on $P^{\otimes n}$ by Theorem 5). Thus Mode RN **never** catches up to Mode PMF even as $n \to \infty$!

---

### Theorem 7 (Exact Regularized Mode RN Minimax Limit Theorem and Universal Critical-Hyperbola Phase Boundary)

For **every** binary source $P = \mathrm{Bern}(p), Y = X$ ($p \in (0, 1)$), **every** $\alpha > 1$, and **every** $r > \beta = \frac{\alpha}{\alpha - 1}$ (both outside **and** inside the critical hyperbola $r^2 - \alpha r + \alpha < 0$), the $n$-letter regularized Mode RN limit exists and equals the **exact minimax value** of the $\theta$-interpolated Sibson family (attained by a single weight-$\lfloor n\nu \rfloor$ type-class kernel $T_n(\nu) \sqcup \{*\}$):
$$\lim_{n \to \infty} \left(\sup_{U : U - X^n - Y^n} R_{r, \mathrm{RN}}(P^{\otimes n}; U)\right)^{\!1/n}
\;=\; \max_{\nu \in (0, 1)} \exp\!\left[\left(1 - \frac{1}{r}\right) H(\nu) - \frac{1}{r} D(\nu \| p) - \frac{1}{r}\max\!\left\{0,\; E_{\mathrm{den}}(\nu)\right\}\right]
\;=\; \min_{\theta \in [0, 1]} \left(p^{1/\gamma(\theta)} + (1 - p)^{1/\gamma(\theta)}\right)^{1 - \theta/r},$$
where $E_{\mathrm{den}}(\nu) := \frac{r}{\alpha} H(\nu) + \left(\frac{r}{\alpha} - 1\right) D(\nu \| p)$. Specifically:
1. **Exact universal critical-hyperbola phase boundary ($r^2 - \alpha r + \alpha \ge 0$):** At the Bound-A tilted type $\nu_1 = \frac{p^{1/\gamma(1)}}{p^{1/\gamma(1)} + (1 - p)^{1/\gamma(1)}}$, the denominator exponent obeys the exact algebraic identity
   $$E_{\mathrm{den}}(\nu_1) \;=\; \frac{r^2 - \alpha r + \alpha}{r}\, H(\nu_1) \;+\; \gamma(1)\!\left(1 - \frac{r}{\alpha}\right) \log Z(1).$$
   Hence whenever **$r^2 - \alpha r + \alpha \ge 0$** (covering **all** $1 < \alpha \le 4$, **all** diagonal $r = \alpha > 2$, and the entire exterior for $\alpha > 4$), $E_{\mathrm{den}}(\nu_1) \ge 0$ holds identically for **every** $p \in (0, 1)$, so $\theta^\star = 1$ and Mode RN **regularizes asymptotically to Mode PMF (`Bound A`) with zero gap and zero $\Lambda < 1$ assumption!**
2. **Three-phase transition inside $r^2 - \alpha r + \alpha < 0$:** Strictly inside the hyperbola (e.g., $\alpha = 5, r = 2$), as $p \to 0^+$ the regularized Mode RN limit passes sharply through three phases:
   - **Phase I ($\theta^\star = 1$, $E_{\mathrm{den}}(\nu_1) \ge 0$):** exact asymptotic recovery of Mode PMF (`Bound A`);
   - **Phase II ($\theta^\star \in (0, 1)$, $E_{\mathrm{den}}(\nu_{\theta^\star}) = 0$):** strictly separated below **both** Bound A and Bound C;
   - **Phase III ($\theta^\star = 0$, $E_{\mathrm{den}}(\nu_0) \le 0$):** exact saturation of Bound C ($\exp(\frac{r - 1}{r} I_r(X, X))$), permanently exponentially below Mode PMF.

---

### Theorem 8 (Exact Second-Order Block-Independence Characterization for Bound A, $\beta < r < \infty$)

For every finite joint distribution $P_{XY}$, every $\alpha > 1$, and every $r \in (\beta, \infty)$:
$$\sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(U) = \exp\!\left(\left(\frac{\alpha - 1}{\alpha} - \frac{1}{r}\right) I_{\alpha(1 - 1/r)}(X, Y)\right) \iff P_{XY} \text{ is block-independent } (X \perp Y \mid K_{\mathrm{GK}}),$$
i.e., the bipartite support $\{(x, y) : P_{XY}(x, y) > 0\}$ is a disjoint union of complete bipartite rectangles on which $h(x, y) = P_{XY}(x, y) / (P_X(x) P_Y(y))$ is constant per block (covering all independent sources, all deterministic channels $Y = \phi(X)$, and all reverse deterministic channels $X = \psi(Y)$).

---

### Theorem 9 (Critical Hyperbola Single-Letter Attainment and Exact DSBS Phase Transition)

1. **Critical hyperbola for single-letter Mode RN ($\alpha \ge 4$):** On **any** non-uniform binary identity source $X \sim \mathrm{Bern}(p), Y = X$ ($p \in (0, 1)$), the per-symbol weight scales as $p_x^{(r^2 - \alpha r + \alpha)/(\alpha(r - 1))}$, which becomes identically constant across $x$ along $r^2 - \alpha r + \alpha = 0$ (e.g., $(\alpha, r) = (4, 2)$ or $(5, \frac{5 \pm \sqrt{5}}{2})$). Along this curve, the identity channel $U = X$ attains **exact single-letter equality** in Mode RN with Bound A: $R_{r, \mathrm{RN}}(X) = (p^{1/\gamma} + (1 - p)^{1/\gamma})^{1 - 1/r}$.
2. **Exact 1D reduction, interior optimum, and Bonami–Beckner phase transition on $\mathrm{DSBS}(\varepsilon)$:** For $\varepsilon \in (0, 1/2)$ and $\rho = 1 - 2\varepsilon$,
   $$\sup_{U : U - X - Y} R_{r, \mathrm{RN}}(U) = \sup_{U : U - X - Y} R_{r, \mathrm{PMF}}(U) = \max_{t \in [0, 1]} \frac{\left(\frac{1}{2}\left[(1 + \rho t)^r + (1 - \rho t)^r\right]\right)^{1/r}}{\left(\frac{1}{2}\left[(1 + t)^\beta + (1 - t)^\beta\right]\right)^{1/\beta}}.$$
   - At $\alpha = r = 3$, complete collapse $\sup_U R_3(U) = 1$ holds **if and only if** $\varepsilon \in [1/4, 1/2]$ (the exact Bonami–Beckner threshold $(1 - 2\varepsilon)(\alpha - 1) \le 1$). At $\varepsilon = 1/4$, both $\exp(\frac{2}{3} I_3) = (7/4)^{1/3} > 1$ and Bound A $= (5/4)^{1/3} > 1$, yet $\sup_U R_3(U) = 1$.
   - At $\alpha = r = 3$ and $\varepsilon = 11/50$ ($\rho = 14/25$), $t = 3/5$ yields the exact rational interior-optimum chain $R(X)^3 = \frac{1213}{1250} < 1 = R(\mathrm{const})^3 < \frac{20917}{20250} = R(U_{3/5})^3 < \frac{821}{625} = B_{I_2}^3 < \frac{1213}{625} = M_{I_3}^3$.

### Source Clarifications Across `arXiv:2405.08352` Versions

- `v1` (May 2024) and `v2` (July 2025) misprinted `≤` in Eq. `(eq:varRepresProb)` despite proving `≥`; `v3` (August 2026) corrected the sign to `≥` and added a single counterexample ($\mathrm{Bern}(1/2), Y = X$) under the Radon–Nikodym reading.
- Our work settles **all** $P_{XY}$, **all** finite $\alpha > 1$, **all** outer exponents $r \in [1, \infty]$, and **both** norm interpretations (`RN` and `PMF`), while establishing the exact $r = \infty$ repair, general-alphabet exact minimum auxiliary cardinality, exact strong duality for both modes, the exact tensorization dichotomy, the universal $\theta$-interpolated Mode RN ceiling, permanent $n \to \infty$ exponential separation on deterministic and noisy channels, and the exact regularized Mode RN minimax limit theorem.
- *Infinite-$I_\alpha$ edge case:* When $I_\alpha(X, Y) = +\infty$, strict separation $1 < +\infty$ still holds for $1 \le r \le \beta$, whereas for $r > \beta$ both sides can diverge to $+\infty$ (e.g. $X \sim \mathrm{Unif}[0, 1], Y = X$ via $K$-bin quantization).

---

## 2. Proof Sketches of the Core Theorems

### 2.1 Phase Diagram Upper Bounds (Theorem 1)

Set $w(u) := \|f(u, \cdot)\|_{L^\beta(P_X)}$, $N_r := \mathbb{E}_{P_Y}[\|f_Y(\cdot, Y)\|_{L^r(P_U)}]$, and $D_r := \|w\|_{L^r(P_U)}$.
- **Regime I ($1 \le r \le \beta$):** Apply Minkowski's inequality in $L^r(P_U)$, total expectation, Jensen ($L^1(P_X) \le L^r(P_X)$), Tonelli, and $L^p(P_X)$ monotonicity ($r \le \beta$) to get $N_r \le D_r$.
- **Regime II ($\beta < r < \infty$):** Let $\gamma := \alpha(1 - 1/r) \in (1, \alpha)$, $s_1 := \frac{1}{\alpha} + \frac{1}{r}$, $s_2 := \frac{1}{\beta} - \frac{1}{r} > 0$. Factor $h_y f = h_y^{1 - 1/r} \cdot (h_y^{1/r} f^{\beta/r}) \cdot f^{1 - \beta/r}$; two weighted Hölder steps under $P_X$ give $f_Y(u, y)^r \le \|h_y\|_\gamma^{r - 1} w(u)^{r - \beta} \mathbb{E}_{P_X}[h_y f(u, \cdot)^\beta]$, and Hölder $(\frac{r}{r - 1}, r)$ under $P_Y$ with $\mathbb{E}_{P_Y}[h_Y(x)] = 1$ yields $N_r \le (\mathbb{E}_{P_Y}[\|h_Y\|_\gamma])^{1 - 1/r} D_r$. Strict order monotonicity $I_\gamma \le I_\alpha$ and strict Bernoulli $t^\alpha - 1 - \alpha(t - 1) \ge 0$ separate this strictly below $\exp(\frac{\alpha - 1}{\alpha} I_\alpha)$ whenever $X \not\perp Y$.

### 2.2 Tight Repair & General-Alphabet Minimum Cardinality at $r = \infty$ (Theorem 2)

- **Tight universal attainment:** On $\operatorname{supp}(P_Y) \sqcup \mathrm{Fin}\, k$, every active symbol $\mathrm{inl}\, y$ has $L^\beta(P_X)$-norm $1 / S_{\max}$ and $f_Y(\mathrm{inl}\, y, y) = \|h_y\|_{L^\alpha(P_X)} / S_{\max}$. Every cleanup symbol $\mathrm{inr}\, j$ satisfies $\|P_{U|X}(\mathrm{inr}\, j \mid \cdot)\|_{L^\beta(P_X)} = \frac{1}{k S_{\max}} \|(S_{\max} - S)_+\|_{L^\beta(P_X)} \le 1 / S_{\max}$ whenever $k \ge \|(S_{\max} - S)_+\|_{L^\beta(P_X)}$.
- **Exact necessity for every finite deterministic source $X \sim P_X, Y = X$ ($P_X > 0$):** Let $c := \max_u \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}$ and let $u_x \in U$ attain $\max_u P_{U|X}(u \mid x)$ for each $x \in \mathcal{X}$. Exact attainment forces $\sum_x P_X(x) P_{U|X}(u_x \mid x) = \sum_x P_X(x)^{1/\alpha} c$, saturating every pointwise bound $P_{U|X}(u_x \mid x) = c P_X(x)^{-1/\beta} > 0$ and forcing $P_{U|X}(u_x \mid x') = 0$ for all $x' \ne x$. Thus $x \mapsto u_x$ is **injective**, yielding $S_{\mathrm{ded}} := \{u_x : x \in \mathcal{X}\}$ of size $|\mathcal{X}|$, $c \le p_{\min}^{1/\beta}$, and $S_{\mathrm{clean}} := U \setminus S_{\mathrm{ded}}$ of size $k_c = |U| - |\mathcal{X}|$ carrying $\sum_{u \in S_{\mathrm{clean}}} P_{U|X}(u \mid x) = 1 - c P_X(x)^{-1/\beta}$. Applying Jensen ($\beta > 1$) over $u \in S_{\mathrm{clean}}$ for each $x$, summing over $x \in \mathcal{X}$, swapping sums, and using $c \le p_{\min}^{1/\beta}$ yields
  $$\frac{c^\beta}{k_c^\beta} \sum_{x \in \mathcal{X}} \left(\left(\frac{P_X(x)}{p_{\min}}\right)^{1/\beta} - 1\right)^{\!\beta} \;\le\; \sum_{x \in \mathcal{X}} P_X(x) \left(\frac{1 - c P_X(x)^{-1/\beta}}{k_c}\right)^{\!\beta} \;\le\; \frac{1}{k_c} \sum_{u \in S_{\mathrm{clean}}} \|P_{U|X}(u \mid \cdot)\|_{L^\beta(P_X)}^\beta \;\le\; c^\beta,$$
  hence $k_c \ge \left(\sum_x ((P_X(x)/p_{\min})^{1/\beta} - 1)^\beta\right)^{1/\beta}$. Sufficiency is immediate via $P_{U|X}(\mathrm{inl}\, x \mid x) = (p_{\min} / P_X(x))^{1/\beta}$ and uniform cleanup splitting across $\mathrm{Fin}\, k$.

### 2.3 Strong Duality for Mode PMF & Mode RN via Two-Step Hahn–Banach (Theorems 3 & 4)

- **Mode PMF (Theorem 3):** Shattering on $\mathrm{Fin}\, m \sqcup \mathrm{Fin}\, K$ ($K \to \infty$, cleanup $O(K^{-r}) \to 0$) separates the open convex superlevel set $s = \{z : \sum_y P_Y(y) z_y^{1/r} > M\}$ from $t = \operatorname{conv}\{(T_{X|Y} g)^r : g \ge 0, \|g\|_\beta = 1\}$ via `geometric_hahn_banach_open`, yielding $Q_Y(y) \propto \lambda_y^{-1/(r-1)} P_Y(y)^{r/(r-1)}$.
- **Mode RN (Theorem 4):** Define the zero-mean Bayes-coupling defect $\Psi(g)(x) := (\mathbb{E}_{P_X}[g])^{r - 1}(g(x) - \mathbb{E}_{P_X}[g])$ in $E := \{w : \operatorname{supp}(w) \subseteq \operatorname{supp}(P_X),\; \sum_x P_X(x) w(x) = 0\}$. Every point $(z, 0)$ on the zero-defect slice $t_{\mathrm{slice}}$ is realized exactly (without shattering) by a finite Mode RN kernel $K(j \mid x) \propto \mu_j a_j^{r-1} g_j(x)$. First Hahn–Banach separates $s$ from $t_{\mathrm{slice}}$ to produce $(\lambda, Q_Y)$; second Hahn–Banach in $\mathbb{R} \times E$ separates the open convex cone $C_{\mathrm{big}}$ (openness proved constructively without calculus via the Slater perturbation $g_v = (1 + v) / \|1 + v\|_\beta$, which satisfies $\Psi(g_v) = \|1 + v\|_\beta^{-r} v$ identically!) from $\{(0, 0)\}$ to extract the Lagrange potential $\eta : \mathcal{X} \to \mathbb{R}$.

### 2.4 Universal $\theta$-Interpolated Mode RN Bound & Exact Regularized Minimax Limit (Theorems 6 & 7)

- **Universal $\theta$-interpolated bound (Theorem 6):** For $\theta = 0$ (Bound C), Jensen under $q_u dP_X$ ($\mathbb{E}_{P_X}[q_u] = 1$) plus Bayes coupling $\sum_u P_U(u) q_u(x) = 1$ gives $N_{r, \mathrm{RN}} \le \mathbb{E}_{P_Y}[\|h_Y\|_{L^r(P_X)}]$, while Jensen under $P_X$ ($\beta > 1$) gives $w_{\mathrm{RN}}(u) \ge \mathbb{E}_{P_X}[q_u] = 1$, hence $D_{r, \mathrm{RN}} \ge 1$. For interior $\theta \in (0, 1)$, let $\gamma = \gamma(\theta) = \frac{1 - \theta/r}{(1 - \theta)/r + \theta/\alpha}$ and factor $h_y q_u = \big(h_y^{\gamma(1 - \theta)/r} q_u^{1 - \theta}\big) \cdot \big(h_y^{\theta(1/r + \gamma/\alpha)} q_u^\theta\big)$. Applying weighted Hölder $(1/(1 - \theta), 1/\theta)$ under $P_X$, bounding the first factor via Hölder $(r, r/(r-1))$ and the second via two Hölders (as in Bound A), raising to power $r$, applying Hölder $(1/(1 - \theta), 1/\theta)$ under $P_U$ with Bayes coupling $\sum_u P_U(u) q_u = 1$, and finally applying Hölder $(r/(r - \theta), r/\theta)$ under $P_Y$ with $\mathbb{E}_{P_Y}[h_Y] = 1$ yields
  $$N_{r, \mathrm{RN}} \;\le\; \left(\mathbb{E}_{P_Y}\!\left[\|h_Y\|_{L^\gamma(P_X)}\right]\right)^{1 - \theta/r} D_{r, \mathrm{RN}}^\theta \;\le\; \left(\mathbb{E}_{P_Y}\!\left[\|h_Y\|_{L^\gamma(P_X)}\right]\right)^{1 - \theta/r} D_{r, \mathrm{RN}},$$
  where the final step uses $D_{r, \mathrm{RN}} \ge 1$ and $\theta \le 1$! Tensorization on $P^{\otimes n}$ follows directly from the exact identity $\mathrm{sibsonExp}_{P^{\otimes n}}(\gamma) = (\mathrm{sibsonExp}_P(\gamma))^n$.
- **Exact regularized minimax limit on $\mathrm{Bern}(p)$ (Theorem 7):**
  - *Single-type-class achievability:* On any constant-probability subset $S \subseteq \mathcal{X}^n$ ($P^{\otimes n}(x) = w$ on $S$, $|S| w < 1$), the explicit kernel on $S \sqcup \{*\}$ (identity on $S$, single cleanup symbol $*$ off $S$) achieves $R_{r, \mathrm{RN}}(P^{\otimes n}; K) \ge \frac{|S| w^{1/r}}{(|S| w^{1 - r/\alpha} + (1 - |S| w)^{1 - r/\alpha})^{1/r}}$. Taking $S = T_n(k)$ ($k = \lfloor n \nu \rfloor$) and proving the uniform binomial tail bound $1 - |T_n(k)| w \ge 1/3$ for all $2 \le k \le n - 2$ via double-counting adjacent type classes (`max(tP(k-1), tP(k+1)) ≥ (1/2) tP(k)`) yields the exact rate $\exp\big((1 - 1/r) H(\nu) - (1/r) D(\nu \| p) - (1/r)\max(0, E_{\mathrm{den}}(\nu))\big)$ for every $\nu \in (0, 1)$.
  - *Zero-gap minimax matching via IVT:* For every $\theta \in [0, 1]$, let $Z(\theta) := p^{1/\gamma(\theta)} + (1 - p)^{1/\gamma(\theta)}$ and $\nu_\theta := p^{1/\gamma(\theta)} / Z(\theta)$. Direct substitution gives the **exact primal-dual identity** for all $q \in (0, 1)$ and $\theta \in [0, 1]$:
    $$\left(1 - \frac{1}{r}\right) H(q) - \frac{1}{r} D(q \| p) - \frac{\theta}{r} E_{\mathrm{den}}(q) \;=\; \left(1 - \frac{\theta}{r}\right) \log Z(\theta) - \left(1 - \frac{\theta}{r}\right) D(q \| \nu_\theta).$$
    Analyzing the signs of the continuous function $\theta \mapsto E_{\mathrm{den}}(\nu_\theta)$ on $[0, 1]$: if $E_{\mathrm{den}}(\nu_1) \ge 0$, take $\theta^\star = 1$; if $E_{\mathrm{den}}(\nu_0) \le 0$, take $\theta^\star = 0$; otherwise $E_{\mathrm{den}}(\nu_1) < 0 < E_{\mathrm{den}}(\nu_0)$ and the Intermediate Value Theorem yields $\theta^\star \in (0, 1)$ with $E_{\mathrm{den}}(\nu_{\theta^\star}) = 0$. In all three cases complementary slackness $\max(0, E_{\mathrm{den}}(\nu_{\theta^\star})) = \theta^\star E_{\mathrm{den}}(\nu_{\theta^\star})$ holds, so the achieved rate at $\nu_{\theta^\star}$ equals $Z(\theta^\star)^{1 - \theta^\star/r}$ identically, while Gibbs' inequality $D(\nu_{\theta^\star} \| \nu_\theta) \ge 0$ proves $Z(\theta^\star)^{1 - \theta^\star/r} \le Z(\theta)^{1 - \theta/r}$ for every $\theta \in [0, 1]$!

### 2.5 Block-Independence Characterization & Rational Certificates (Theorems 5, 8 & 9)

- **Mode PMF tensorization (`≤`, Theorem 5):** Using Theorem 3 with $Q_{12} = Q_1 \otimes Q_2$ and weighted Minkowski's inequality with exponent $r / \beta \ge 1$ on $Y_1 \times X_2$ proves exact sub-multiplicativity.
- **Block-independence iff (Theorem 8):** On any non-block-independent $P_{XY}$, partitioning $\operatorname{supp}(P_Y) = G \sqcup B$ ($B \ne \emptyset$) and minimizing the strictly positive continuous Hölder deficit over the Tychonoff-compact unit sphere $K_B$ lets us perturb $Q_Y^\star$ strictly below Bound A.
- **Noisy $\mathrm{BEC}(1/10)$ permanent separation (Theorem 6):** On $P = \mathrm{BEC}(1/10)$ with input $\mathrm{Bern}(2^{-20})$ at $(\alpha, r) = (5, 2)$, the closed-form Sibson ceiling is $\mathrm{sibsonExp}_P(2) = \frac{9}{10}(2^{-10} + (1 - 2^{-20})^{1/2}) + \frac{1}{10} < \frac{10249}{10240}$. Taking the explicit finite kernel on $\mathrm{Unit} \sqcup \mathrm{Fin}(2^{22})$ (where $1/m = 2^{-22} = p^{11/10}$ cancels identically between numerator and denominator!) gives $R_{2, \mathrm{PMF}}(P; K) \ge \frac{\frac{9}{10}\cdot\frac{1}{256} + (1 - 2^{-20})^2}{\sqrt{257/256}} > \frac{10249}{10240}$ by exact rational arithmetic.

---

## 3. Independent Two-Way Verification Evidence

### Verification 1: Machine-Checked Lean 4.36.0 + Mathlib Proof (`Probe.lean`)

All **57 theorems** across 17 sections (~11,260 lines) are formally verified in Lean 4.36.0 (`lean -j1 -DwarningAsError=true`, exit code 0, zero warnings, zero `sorry`, zero `admit`, zero `native_decide`), with `#print axioms` confirming exclusively `[propext, Classical.choice, Quot.sound]`:

- **Original diagonal $r = \alpha$ (14 theorems):** `ratioRN_le_sibsonExp`, `ratioPMF_le_sibsonExp`, `ratioRN_le_one_of_le_two`, `ratioPMF_le_one_of_le_two`, `ratioRN_le_shifted_sibson`, `ratioPMF_le_shifted_sibson`, `JointDist.sibsonMI_mono`, `equality_in_sup_iff_indep_RN`, `equality_in_sup_iff_indep_PMF`, `unifId_ratioRN_idKernel`, `unifId_ratioPMF_idKernel`, `unifId_sharpUniversalBound_eq`, `dsbs_varNum_le_1d`, `dsbs_interior_optimum_alpha3`.
- **Full $(r, \alpha)$ phase diagram (4 theorems):** `ratioRNGen_le_sharpGenBound`, `ratioPMFGen_le_sharpGenBound`, `equality_in_sup_gen_iff_indep_RN`, `equality_in_sup_gen_iff_indep_PMF`.
- **Exact $r = \infty$ repair & general-alphabet minimum auxiliary cardinality (9 theorems):** `varNumInf_eq_max_guessing`, `ratioPMFInf_le_sibsonExp`, `exists_exact_attaining_kernel_inf`, `exists_tight_attaining_kernel_inf`, `bernId_inf_card_lower_bound`, `bernId_inf_card_attains`, `bernId_inf_unbounded_card`, `detId_inf_card_lower_bound`, `detId_inf_card_attains`.
- **Mode PMF & Mode RN strong duality + degree-6 SOS dual certificate (6 theorems):** `ratioPMFGen_le_hc_norm`, `ratioRNGen_le_hc_norm`, `maurey_pietsch_sibson_duality`, `rn_varNumGen_le_dual`, `maurey_pietsch_sibson_duality_RN`, `bernId_oneFifth_RN_le_44_25`.
- **Tensorization dichotomy & $\Lambda < 1$ regularization (5 theorems):** `ratioPMFGen_prod`, `pmf_exact_tensorization`, `rn_product_regularization_of_lambda_lt_one`, `rn_product_regularization_asymptotic`, `bernId_oneFifth_RN_breaks_tensorization`.
- **Universal $\theta$-interpolated Mode RN bound, Bound C, & permanent $n \to \infty$ separation (7 theorems):** `ratioRNGen_le_sibsonExp_r`, `ratioRNGen_le_theta_sibson`, `JointDist.sibsonExp_pow`, `ratioRNGen_pow_le_theta_sibson`, `bernId_RN_permanently_separated_from_PMF`, `bernId_theta_strictly_beats_A_and_C`, `bec_RN_permanently_separated_from_PMF`.
- **Exact single-type-class achievability, critical-hyperbola boundary, & exact minimax limit (4 theorems):** `detId_constProb_set_ratioRN_ge`, `bernId_regularized_RN_achievable`, `bernId_regularized_RN_eq_PMF_of_hyperbola_nonneg`, `bernId_regularized_RN_exact_minimax`.
- **Critical hyperbola single-letter attainment, block-independence iff, DSBS phase transition, & Mode RN $r = \infty$ separation (8 theorems):** `bernId_critical_hyperbola_exact_RN`, `bernId_alpha4_r2_exact_RN`, `blockIndep_sup_pmf_eq_boundA`, `sup_pmf_eq_boundA_iff_blockIndep`, `dsbs_alpha3_collapse_iff`, `dsbs_quarter_alpha3_bounds`, `ratioRNInf_le_sibsonExp`, `bernId_oneFifth_inf_RN_strict_sep`.

### Verification 2: Exact Rational Arithmetic and Numerical Suite (`reproduce_sibson_variational.py`)

Running the standalone Python verification script (`python3 -W error reproduce_sibson_variational.py`, exit code 0, zero warnings) independently confirms all 8 verification suites:

1. **Exact rational certificates (`fractions.Fraction`, zero floating-point error):**
   - `DSBS(11/50), α = 3` interior optimum, `DSBS(1/4), α = 3` Bonami–Beckner threshold, `Bern(1/5)` at `(3, 3)`, `(4, 2)`, and `(3, ∞)` ellipse point `(22/13, 19/26)`, exact degree-6 SOS polynomial identity in $\mathbb{Q}[t]$ (`Q = (3/8, 5/8), η = (2, 0)`), and exact $n = 15$ non-tensorization inequality $(44/25)^{15}(1 + 16(2/3)^{15}) = 4992.0102 < 6746.6406 = (9/5)^{15}$.
   - **Phase-4 exact rational certificates ($\alpha = 5, r = 2$):**
     - `Bern(2^-20)` permanent separation: $(1025/1024)^2 = 1.00195408 < 1 + 1/256 - 2^{-20} = 1.00390530$;
     - `Bern(1/1024)` interior $\theta = 2/3$ strictly beats both Bound A and Bound C: $(117/112)^{2/3} = 1.02954474 < \min(\text{Bound C}, \text{Bound A})$;
     - Strictly noisy `BEC(1/10, 2^-20)` permanent separation: $\text{Bound C} < 10249/10240 = 1.00087891 < R_{2, \mathrm{PMF}}(K_{2^{22}}) = 1.00156193$.
2. **Full $(r, \alpha)$ phase-diagram stress test (`14,400` trials):** `0` violations across 120 random sparse/dense joint distributions, $r \in [1, \infty]$, $\alpha \in [1.25, 5.0]$, both modes (`max ratio = 1.0000000000000002`).
3. **Universal $\theta$-interpolated Mode RN bound stress test (`2,000` trials):** `0` violations across 400 random sparse/noisy channels and $\theta \in \{0, 0.25, 0.5, 0.75, 1\}$ (`max(R_RN / Bound_theta) = 1.00000000`).
4. **Exact regularized Mode RN minimax equality across all three phases ($\mathrm{Bern}(p), \alpha = 5, r = 2$, max gap `2.22e-16`):**

| $p$ | Primal (Type-Class) | Dual ($\min_\theta U(\theta)$) | $|\text{diff}|$ | Bound A ($\theta = 1$) | Bound C ($\theta = 0$) | Exact Phase |
|---:|---:|---:|---:|---:|---:|---|
| `2.00e-01` | `1.19996486` | `1.19996486` | `2.22e-16` | `1.19996486` | `1.34164079` | $\theta^\star = 1$ (PMF) |
| `1.00e-02` | `1.07446603` | `1.07446603` | `0.00e+00` | `1.07446603` | `1.09498744` | $\theta^\star = 1$ (PMF) |
| `5.00e-03` | `1.05738256` | `1.05738256` | `2.22e-16` | `1.05740694` | `1.06820755` | interior $\theta^\star = 0.9696$ |
| `1.00e-03` | `1.02925409` | `1.02925409` | `2.22e-16` | `1.03087129` | `1.03112265` | interior $\theta^\star = 0.6282$ |
| `1.00e-04` | `1.00991766` | `1.00991766` | `2.22e-16` | `1.01246178` | `1.00995000` | interior $\theta^\star = 0.1576$ |
| `2^-20` | `1.00097609` | `1.00097609` | `0.00e+00` | `1.00195103` | `1.00097609` | $\theta^\star = 0$ (Bound C) |

   - Critical hyperbola exterior check ($r^2 - \alpha r + \alpha \ge 0$ at $p = 2^{-20}$, tested at $(3, 3), (4, 2), (5, 3.85), (5, 1.35)$): all 4 points attain exact $\theta^\star = 1 = \mathrm{Bound\ A}$.
   - Strictly noisy `BEC(0.1, 2^-20)` at $(\alpha, r) = (5, 2)$: `BoundC = 1.00087848 < R_PMF(K_{2^22}) = 1.00156193` (permanent per-letter gap `+0.000683`).
5. **Exact finite-$|U|$ attainment and general-alphabet minimum cardinality at $r = \infty$:**
   - Universal attainment across all 64 benchmark + random $4 \times 5$ distributions ($\alpha \in \{1.5, 2.0, 3.0, 5.0\}$): max error `8.88e-16`.
   - Tight universal attainment on noisy channels: `DSBS(0.22), α = 3` hits exact Sibson on **`|U| = 2`** (`|err| = 0.00e+00`), `Z-channel(0.3), α = 3` on **`|U| = 3`** (`|err| = 2.22e-16`), and `BEC(0.4) asym, α = 3` on **`|U| = 5`** (`|err| = 0.00e+00`).
   - Exact general-alphabet deterministic minimum cardinality $|U|_{\min}(P_X, \alpha)$:

| Source $P_X, Y = X$ | $\alpha$ | $|U|_{\min}$ | ML ($\lceil 1/p_{\min} \rceil$) | $R_{\infty, \mathrm{PMF}}(|U|_{\min})$ | $\exp(\frac{\alpha - 1}{\alpha} I_\alpha)$ | $\sup_{|U| = |U|_{\min} - 1} R_{\infty, \mathrm{PMF}}$ |
|---|---:|---:|---:|---:|---:|---:|
| $\mathrm{Bern}(0.20)$ | `3.0` | `4` | `5` | `1.51312131` | `1.51312131` | `1.455940` ($<$ Sibson) |
| $\mathrm{Bern}(0.05)$ | `3.0` | `9` | `20` | `1.35145072` | `1.35145072` | `1.154450` ($<$ Sibson) |
| $\mathrm{Cat}(0.10, 0.45, 0.45)$ | `2.0` | `5` | `10` | `1.65786855` | `1.65786855` | `1.522154` ($<$ Sibson) |
| $\mathrm{Cat}(0.05, 0.15, 0.80)$ | `3.0` | `9` | `20` | `1.82805020` | `1.82805020` | `1.606375` ($<$ Sibson) |
| $\mathrm{Cat}(0.1, 0.2, 0.3, 0.4)$ | `2.5` | `6` | `10` | `2.23435843` | `2.23435843` | `1.977623` ($<$ Sibson) |

6. **Exact Maurey–Pietsch–Sibson Strong Duality (Mode PMF, max gap `7.18e-08` across 11 cases):**

| Distribution $P_{XY}$ | $(\alpha, r)$ | Primal (Carathéodory) | Dual (Minimax) | $|\text{gap}|$ | Bound A ($Q_Y^\star$) | Bound B (HC, $P_Y$) |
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

7. **Exact Maurey–Pietsch–Lagrange Strong Duality (Mode RN, max gap `2.64e-07` across 8 asymmetric/noisy cases):**

| Distribution $P_{XY}$ | $(\alpha, r)$ | Primal (RN) | Dual (RN, $Q_Y, \eta$) | $|\text{gap}|$ | Mode PMF | Optimal $\eta_0$ |
|---|---:|---:|---:|---:|---:|---:|
| $\mathrm{Bern}(0.2), Y = X$ | $(3, 3)$ | `1.2025692` | `1.2025689` | `2.64e-07` | `1.2164404` | `+2.0942` |
| $\mathrm{Bern}(0.2), Y = X$ | $(4, 3)$ | `1.2898208` | `1.2898207` | `1.08e-07` | `1.2908457` | `+0.6003` |
| $\mathrm{Bern}(0.2), Y = X$ | $(3, 5)$ | `1.2864420` | `1.2864421` | `7.00e-08` | `1.3257768` | `+12.9942` |
| Z-channel$(0.3)$ | $(3, 3)$ | `1.0822537` | `1.0822537` | `8.72e-09` | `1.0891628` | `-0.7507` |
| Z-channel$(0.3)$ | $(4, 2)$ | `1.0407936` | `1.0407936` | `1.79e-10` | `1.0455699` | `-0.2628` |
| Skewed $2 \times 2$ | $(3, 3)$ | `1.0306390` | `1.0306390` | `9.92e-09` | `1.0322885` | `+0.3986` |
| $\mathrm{BEC}(0.4)$ asym | $(3, 3)$ | `1.0643712` | `1.0643712` | `1.55e-08` | `1.0786648` | `+1.1740` |
| $\mathrm{BEC}(0.4)$ asym | $(4, 3)$ | `1.1193254` | `1.1193255` | `6.01e-08` | `1.1263395` | `+0.8835` |

8. **Tensorization dichotomy, multi-cardinality diagonal (`|U| ∈ {2, 3, 4, 8, 32}`), DSBS 1D cross-check, shattering sharpness, adjoint symmetry, and critical hyperbola:**
   - **Mode PMF exact tensorization** on asymmetric $\mathrm{Z\text{-}channel}(0.3) \otimes \mathrm{Bern}(0.2)$: at $(3, 3)$, $d_1 d_2 = 1.3249016 = \mathrm{Dual}(Q_1 \otimes Q_2) = 1.3249016$, $\mathrm{Primal}(P_1 \otimes P_2) = 1.3248997$; at $(4, 2)$, $d_1 d_2 = 1.2110754 = \mathrm{Dual}(Q_1 \otimes Q_2) = 1.2110754$, $\mathrm{Primal}(P_1 \otimes P_2) = 1.2110691$.
   - **Mode RN strict non-tensorization at $n = 2$** at $(3, 3)$: on $\mathrm{Bern}(0.2)$, $s_1^2 = 1.4461720 < s_2 = 1.4566727$ (`+0.0105006`); on $\mathrm{Bern}(0.1)$, $s_1^2 = 1.3170130 < s_2 = 1.3326942$ (`+0.0156812`).
   - **DSBS 1D, adjoint symmetry, shattering ($K = 4000$), and critical hyperbola:** DSBS 1D matches multi-cardinality optimization to `3.41e-09`; adjoint symmetry on `DSBS(0.15)` matches to `< 1e-12`; Mode PMF shattering hits Bound A to `5.80e-14` (`Bern(0.2), α = 3`) and `4.44e-16` (`Cat(0.1,0.3,0.6), α = 5`); Mode RN $U = X$ on `Bern(0.2)` hits Bound A to `2.22e-16` at $(4, 2)$ and `0.00e+00` at $(5, \frac{5 - \sqrt{5}}{2})$.

---

## 4. Remaining Open Directions

1. **Exact single-letter regularized Mode RN formula for general noisy channels inside $r^2 - \alpha r + \alpha < 0$:** Theorem 7 gives the exact single-letter regularized limit $\min_{\theta \in [0, 1]} (p^{1/\gamma(\theta)} + (1 - p)^{1/\gamma(\theta)})^{1 - \theta/r}$ for every binary identity source $\mathrm{Bern}(p), Y = X$, and Theorem 6 establishes the universal tensorizing upper bound $\min_{\theta \in [0, 1]} (\mathbb{E}_{P_Y}[\|h_Y\|_{\gamma(\theta)}])^{1 - \theta/r}$ plus permanent exponential separation on strictly noisy channels (`BEC(0.1, 2^-20)`). Characterizing the exact single-letter regularized limit $\lim_{n \to \infty} (\sup_U R_{r, \mathrm{RN}}(P^{\otimes n}; U))^{1/n}$ for arbitrary finite **noisy** channels $P_{XY}$ inside $r^2 - \alpha r + \alpha < 0$ (combining Maurey–Pietsch reweighting $Q_Y$ with the $\theta$-interpolation parameter) is a natural next frontier.
2. **Exact matching lower bound for $|U|_{\min}$ on non-deterministic noisy channels at $r = \infty$:** Theorem 2 establishes the exact iff threshold $|U|_{\min}(P_X, \alpha) = |\mathcal{X}| + \lceil (\sum_x ((P_X(x)/p_{\min})^{1/\beta} - 1)^\beta)^{1/\beta} \rceil$ for every finite deterministic source and the tight universal upper bound $|\operatorname{supp}(P_Y)| + \lceil \|(S_{\max} - S)_+\|_{L^\beta(P_X)} \rceil$ for every finite noisy channel; determining when strictly fewer than $|\operatorname{supp}(P_Y)|$ symbols suffice when multiple $y$-fibers share proportional likelihood ratios $h_y$ (non-minimal output alphabets) is a clean refinement.
3. **Continuous-alphabet generalizations:** Extending the tight exact attainment construction at $r = \infty$ (Theorem 2), both strong-duality theorems (Theorems 3 & 4), and the $\theta$-interpolated Mode RN bound (Theorem 6) from finite alphabets to general Polish/Borel spaces under $I_\alpha(X, Y) < \infty$ (replacing $\max_u$ with $\operatorname{ess\,sup}_u$ and shattering with measurable partitions) is an appealing analytic direction.
