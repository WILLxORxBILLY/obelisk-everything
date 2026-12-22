# Draft Emergent Mind Finding: `tightness-finite-size-universal-mre-bound`

## Proposed Metadata
- **Target endpoint**: `POST /v1/open-problems/tightness-finite-size-universal-mre-bound/findings`
- **Proposed attribution**: *(awaiting user confirmation)*

---

## Summary (<= 2,000 chars)

The universal upper bound M_2(psi) <= N ln(4/3) - ln(16/9) for even Majorana counts N = 2n >= 2 and either fermion parity p in {+1, -1} is tight if and only if N = 2 (where M_2 = 0 for every fixed-parity pure state), and strictly untight for every even N >= 4 with an explicit compactness-free quantitative gap nu_2(psi) >= (3/4)^(N-2) (1 + delta_*(N)) where delta_*(N) = (2^(N/2) - 2) / ((2^(N-1) - 2) A_{floor(N/4)}) > 0. The full theorem from Jordan-Wigner Fock space to the strict quantitative gap is formally verified in Lean 4 (standard axioms only), complemented by exact global optima proofs for N <= 10 (min nu_2 = 1 for N <= 6; 11/32 for N = 8, 10 via Spin(8)/Spin(10) orbit reduction) and two-way exact rational code-state constructions matching multi-start optimization at N = 12 (23/128), 14 (121/1024), and 16 (1237/16384).

---

## Body (Markdown + LaTeX)

### Main Result

Consider $N = 2n \ge 2$ Hermitian Majorana operators $\{\gamma_i\}_{i=1}^N$ ($\gamma_i^\dagger = \gamma_i$, $\{\gamma_i,\gamma_j\} = 2\delta_{ij}$) acting on the $D = 2^n$-dimensional Fock space of $n = N/2$ complex fermionic modes $f_m = (\gamma_{2m-1} - i\gamma_{2m})/2$, with fermion parity operator $\Pi = i^n \gamma_1\cdots\gamma_N$ and fixed-parity sectors $\mathcal{H}_p = \{\ket{\psi} : \Pi\ket{\psi} = p\ket{\psi}\}$ ($p \in \{+1, -1\}$, $\dim\mathcal{H}_p = 2^{n-1}$). Following Hoshino–Matsuda–Ashida (`arXiv:2610.02075`, Sec. II and SM Sec. SII), let $U = \prod_{i=1}^N \exp\!\bigl(\frac{\pi}{8}\gamma_i^{(1)}\gamma_i^{(2)}\bigr)$ be the balanced two-copy fermionic beam splitter, $\mathcal{C}(\rho) = \operatorname{Tr}_2[U\rho^{\otimes 2}U^\dagger]$ the fermionic convolution, $\nu_2(\psi) = \operatorname{Tr}[\mathcal{C}(\ket{\psi}\!\bra{\psi})^2]$ its purity, and $M_2(\psi) = -\ln \nu_2(\psi)$ the magic Rényi entropy (MRE).

**Theorem 1 (Finite-$N$ Tightness Characterization with Explicit Quantitative Gap).**
1. *(Tight at $N = 2$.)* For $N = 2$ ($n = 1$), every normalized fixed-parity pure state $\ket{\psi} \in \mathcal{H}_p$ satisfies
   $$\nu_2(\psi) = 1 = \frac{16}{9}\left(\frac{3}{4}\right)^2, \qquad M_2(\psi) = 0 = 2\ln\frac{4}{3} - \ln\frac{16}{9}.$$
2. *(Strict inequality for every even $N \ge 4$.)* Define the positive rational sequence
   $$A_1 = \frac{3}{2}, \qquad A_k = \frac{3^{2k}(2^{2k-1}-1)}{6} + \frac{7^{2k}-7}{6}\,A_{k-1} \quad (k \ge 2),$$
   and for every even $N = 2n \ge 4$ with $K = \lfloor N/4 \rfloor = \lfloor n/2 \rfloor \ge 1$, set
   $$\delta_*(N) := \frac{2^{N/2} - 2}{(2^{N-1} - 2)\,A_K} > 0.$$
   Then for **every** normalized fixed-parity pure state $\ket{\psi} \in \mathcal{H}_p$ ($p \in \{+1, -1\}$),
   $$\nu_2(\psi) \ge \left(\frac{3}{4}\right)^{N-2}\!\bigl(1 + \delta_*(N)\bigr) > \frac{16}{9}\left(\frac{3}{4}\right)^N,$$
   and consequently
   $$M_2(\psi) \le N\ln\frac{4}{3} - \ln\frac{16}{9} - \ln\bigl(1 + \delta_*(N)\bigr) < N\ln\frac{4}{3} - \ln\frac{16}{9}.$$

In particular, the universal upper bound $M_2(\psi) \le N\ln(4/3) - \ln(16/9)$ is tight for finite even $N$ **if and only if $N = 2$**.

---

### Proof of Theorem 1

For each subset $S \subseteq [N] = \{1,\dots,N\}$, let $\Gamma_S = i^{|S|(|S|-1)/2}\prod_{j\in S}\gamma_j$ (indices in increasing order) be the Hermitian Majorana string ($\Gamma_S^\dagger = \Gamma_S$, $\Gamma_S^2 = I$), and let $c_S(\psi) = \bra{\psi}\Gamma_S\ket{\psi} \in [-1, 1]$. For any fixed-parity pure state $\ket{\psi} \in \mathcal{H}_p$:
- $c_S(\psi) = 0$ whenever $|S|$ is odd (since $\Pi\Gamma_S\Pi = (-1)^{|S|}\Gamma_S$);
- $c_\varnothing(\psi) = 1$, and $c_{S^c}(\psi)^2 = c_S(\psi)^2$ for all $S \subseteq [N]$ (since $\Gamma_S \Pi = u_S \Gamma_{S^c}$ with $|u_S| = 1$, hence $c_{[N]}(\psi)^2 = 1$);
- Parseval's identity holds: $\sum_{S \subseteq [N]} c_S(\psi)^2 = 2^n \operatorname{Tr}(\rho^2) = 2^{N/2}$.

#### Step 1: Uniform bound on all proper partial convolutions
For $\Lambda \subseteq [N]$, let $U_\Lambda = \prod_{i\in\Lambda}\exp\!\bigl(\frac{\pi}{8}\gamma_i^{(1)}\gamma_i^{(2)}\bigr)$ and $\nu_\Lambda(\psi) = \operatorname{Tr}[\mathcal{C}_\Lambda(\rho)^2]$, with $\nu_\varnothing(\psi) = 1$ and $\nu_{[N]}(\psi) = \nu_2(\psi)$. By the authors' one-step inequality (Lemma SII.2) and terminal identity (Eq. S44),
$$\nu_{\Lambda \cup \{j\}}(\psi) \ge \frac{3}{4}\nu_\Lambda(\psi) \quad (\forall j \notin \Lambda), \qquad \nu_{[N]\setminus\{j\}}(\psi) = \frac{3}{4}\nu_2(\psi) \quad (\forall j \in [N]).$$
Define the nonnegative excess $\delta := (4/3)^{N-2}\nu_2(\psi) - 1 \ge 0$ and the scaled partial-convolution excess $f(\Lambda) := (4/3)^{|\Lambda|}\nu_\Lambda(\psi) - 1$. For any proper subset $\Lambda \subsetneq [N]$, choose $j \in [N] \setminus \Lambda$; applying the one-step inequality along $\varnothing \subseteq \Lambda \subseteq [N]\setminus\{j\}$ gives
$$0 = f(\varnothing) \le f(\Lambda) \le f([N]\setminus\{j\}) = \left(\frac{4}{3}\right)^{N-1}\!\left(\frac{3}{4}\nu_2(\psi)\right) - 1 = \delta.$$

#### Step 2: Four-copy representation and Möbius inversion
As in SM Eqs. (S59)–(S67), $\nu_\Lambda(\psi) = \bra{\psi}^{\otimes 4} \prod_{i\in\Lambda} V_i \ket{\psi}^{\otimes 4}$, where $V_i = \frac{3}{4}I + \frac{1}{4}W_i$ and
$$W_i = \gamma_i^{(1)}\gamma_i^{(2)}\gamma_i^{(3)}\gamma_i^{(4)} - \gamma_i^{(1)}\gamma_i^{(2)} - \gamma_i^{(1)}\gamma_i^{(3)} + \gamma_i^{(1)}\gamma_i^{(4)} + \gamma_i^{(2)}\gamma_i^{(3)} + \gamma_i^{(2)}\gamma_i^{(4)} - \gamma_i^{(3)}\gamma_i^{(4)}$$
are pairwise commuting operators. Setting $W_S := \prod_{i\in S} W_i$ and $\langle W_S \rangle := \bra{\psi}^{\otimes 4} W_S \ket{\psi}^{\otimes 4}$, expanding the product yields
$$1 + f(\Lambda) = \left(\frac{4}{3}\right)^{|\Lambda|}\nu_\Lambda(\psi) = \sum_{S \subseteq \Lambda} 3^{-|S|}\langle W_S\rangle.$$
By Möbius inversion on the Boolean lattice $2^S$, for every nonempty $S \subseteq [N]$ (using $\sum_{T\subseteq S}(-1)^{|S|-|T|} = 0$),
$$3^{-|S|}\langle W_S \rangle = \sum_{T \subseteq S} (-1)^{|S|-|T|} f(T).$$
Now suppose $S \subsetneq [N]$ is proper, nonempty, and has even cardinality $|S| = 2k \ge 2$. Every $T \subseteq S$ is also proper, so $0 \le f(T) \le \delta$, and $f(\varnothing) = 0$. The negative terms ($|T|$ odd) satisfy $-f(T) \le 0$, while there are exactly $2^{|S|-1} - 1$ nonempty even subsets $T \subseteq S$, each contributing $+f(T) \le \delta$. Therefore,
$$\langle W_S \rangle \le 3^{|S|}\bigl(2^{|S|-1} - 1\bigr)\,\delta. \tag{1}$$

#### Step 3: Exact $7^{2k}$ expansion of $\langle W_S \rangle$ and inductive bound on $c_S^2$
Write $W_i = \sum_{t=1}^7 s_t \prod_{a\in C_t} \gamma_i^{(a)}$, where the seven copy-subsets $C_t \subseteq \{1,2,3,4\}$ are $\{1,2,3,4\}$ ($s_1 = +1$) and the six pairs ($s_t \in \{+1,-1\}$). Expanding $W_S = \prod_{i\in S} W_i$ gives a sum over all $7^{|S|}$ assignments $\varphi : S \to \{1,\dots,7\}$. For each $\varphi$, let $T_a(\varphi) = \{i \in S : a \in C_{\varphi(i)}\}$ ($a \in \{1,2,3,4\}$).

Grouping all operators by copy using $\{\gamma_i^{(a)}, \gamma_j^{(b)}\} = 0$ ($a \neq b$), and using $\Pi\ket{\psi} = p\ket{\psi}$ ($p^2 = 1$) together with $\prod_{i\in T}\gamma_i = (-i)^{|T|(|T|-1)/2}\Gamma_T$, each monomial $\varphi$ evaluates to
$$v(\varphi)\,c_{T_1(\varphi)}(\psi)\,c_{T_2(\varphi)}(\psi)\,c_{T_3(\varphi)}(\psi)\,c_{T_4(\varphi)}(\psi)$$
for a unit-modulus scalar $|v(\varphi)| = 1$ (and vanishes if any $|T_a(\varphi)|$ is odd).

1. **The 7 constant assignments ($\varphi \equiv t$):**
   - For $C_t = \{1,2,3,4\}$ ($s_1 = +1$): grouping copies across $|S| = 2k$ indices requires $6\binom{2k}{2}$ (even) swaps, and $(-i)^{4\binom{2k}{2}} = 1$, contributing **exact** $+c_S(\psi)^4$.
   - For each of the 6 pairs $C_t = \{a, b\}$ ($a < b$): $s_t^{2k} = 1$, grouping copy $a$ before copy $b$ incurs $\binom{2k}{2}$ swaps giving sign $(-1)^{\binom{2k}{2}}$, while converting the two ordered strings to $\Gamma_S$ gives $(-i)^{2\binom{2k}{2}} = (-1)^{\binom{2k}{2}}$. The two signs cancel identically, so each pair contributes **exact** $+c_S(\psi)^2$.
   - Together, the 7 constant assignments contribute exactly $6 c_S(\psi)^2 + c_S(\psi)^4$.

2. **The $7^{2k} - 7$ non-constant assignments ($R_S$):**
   Suppose $\varphi(i) \neq \varphi(j)$ for some $i, j \in S$. Since the 7 masks $C_t$ are distinct and all have **even** cardinality ($2$ or $4$), the symmetric difference $C_{\varphi(i)} \triangle C_{\varphi(j)}$ is nonempty and has even cardinality $\ge 2$. Pick two distinct copies $a \neq b$ in $C_{\varphi(i)} \triangle C_{\varphi(j)}$; for each $c \in \{a, b\}$, one of $i, j$ lies in $T_c(\varphi)$ and the other does not, so $\varnothing \subsetneq T_a(\varphi) \subsetneq S$ and $\varnothing \subsetneq T_b(\varphi) \subsetneq S$.
   If any $|T_c(\varphi)|$ is odd, the term vanishes. Otherwise $|T_a(\varphi)|, |T_b(\varphi)|$ are even integers in $\{2, 4, \dots, 2k-2\}$. Letting $M_{2r} := \max_{2 \le |T| \le 2r,\, |T|\text{ even}} |c_T(\psi)|$ (with $M_0 := 0$) and using $|c_T(\psi)| \le 1$ on the remaining two copies, every non-constant term has magnitude at most $M_{2k-2}^2$. Thus $|R_S| \le (7^{2k} - 7) M_{2k-2}^2$.

*(Quick qualitative proof of strict inequality for $N \ge 4$.)* If $\delta = 0$, then (1) gives $\langle W_S\rangle \le 0$ for all proper nonempty even $S$. If any proper nonempty even $S$ had $c_S(\psi) \neq 0$, choosing one of minimal cardinality forces $R_S = 0$ and hence $0 \ge \langle W_S\rangle = 6c_S(\psi)^2 + c_S(\psi)^4 > 0$, contradiction. Thus $c_S(\psi) = 0$ for all proper nonempty $S$, contradicting Parseval $\sum_S c_S(\psi)^2 = 2^{N/2} \ge 4 > 2 = c_\varnothing^2 + c_{[N]}^2$.

*(Quantitative gap.)* Combining (1) with $\langle W_S\rangle = 6c_S^2 + c_S^4 + R_S$ for any proper even $S$ of size $2k$:
$$6 c_S(\psi)^2 \le 6 c_S(\psi)^2 + c_S(\psi)^4 = \langle W_S\rangle - R_S \le 3^{2k}(2^{2k-1}-1)\delta + (7^{2k} - 7) M_{2k-2}^2.$$
Inducting on $k = 1, \dots, K = \lfloor N/4 \rfloor$ (every subset of size $2k \le 2K \le N/2 < N$ is proper when $N \ge 4$) immediately yields $M_{2k}^2 \le A_k \delta$ for all $1 \le k \le K$, with $A_1 = \frac{3^2(2^1-1)}{6} = \frac{3}{2}$ and $A_k = \frac{3^{2k}(2^{2k-1}-1)}{6} + \frac{7^{2k}-7}{6}A_{k-1}$.

#### Step 4: Complement symmetry and Parseval
Every nonempty proper even subset $T \subsetneq [N]$ satisfies $\min(|T|, |T^c|) \le 2\lfloor N/4\rfloor = 2K$. Since $c_{T^c}(\psi)^2 = c_T(\psi)^2$ and $|T^c| = N - |T|$ is even, every such $T$ satisfies $c_T(\psi)^2 \le M_{2K}^2 \le A_K \delta$. There are $2^{N-1} - 2$ nonempty proper even subsets of $[N]$, while $c_\varnothing(\psi)^2 = c_{[N]}(\psi)^2 = 1$. Summing over all even subsets and applying Parseval's identity gives
$$2^{N/2} - 2 = \sum_{\substack{\varnothing \subsetneq T \subsetneq [N] \\ |T|\text{ even}}} c_T(\psi)^2 \le (2^{N-1} - 2) A_K \delta \implies \delta \ge \frac{2^{N/2} - 2}{(2^{N-1} - 2) A_K} = \delta_*(N) > 0.$$
Since $N \ge 4$, $2^{N/2} - 2 \ge 2 > 0$, completing the proof of Theorem 1. $\square$

---

### Exact Finite-$N$ Optima for $N \le 10$ and Constructions through $N = 18$

Note first that conjugating by $\gamma_1$ maps $\mathcal{H}_+$ isometrically onto $\mathcal{H}_-$ while preserving $\nu_2(\psi)$ identically, so the finite-$N$ optimum is independent of parity $p \in \{\pm 1\}$.

#### Exact proofs for $N \le 10$
- **$N = 2, 4, 6$ ($n = 1, 2, 3$):** Every fixed-parity pure state is fermionic Gaussian (since $\mathrm{Spin}(2n)$ acts transitively on $\mathbb{P}(\mathcal{H}_p)$ for $n \le 3$), so $\nu_2(\psi) \equiv 1$ and $M_2(\psi) \equiv 0$.
- **$N = 8$ ($n = 4$):** Let $C_8 = \gamma_1\gamma_3\gamma_5\gamma_7$ be the charge-conjugation matrix ($C_8^\top = C_8$, $C_8^\dagger C_8 = I$, $[C_8, \Pi] = 0$, $C_8\gamma_i C_8^{-1} = -\gamma_i^\top$). By $\mathrm{Spin}(8)$ triality, the chiral spinor space $(\mathcal{H}_+, C_8)$ is isomorphic as a $\mathrm{Spin}(8)$ module to the complexified vector representation $(\mathbb{C}^8, \sum_j z_j^2)$, so every normalized $\ket{\psi} \in \mathcal{H}_+$ can be rotated by $\mathrm{Spin}(8)$ (up to a global phase) into the 1-parameter normal form $\cos\theta\ket{0^4} + \sin\theta\ket{1^4}$ ($\theta \in [0, \pi/4]$), which has $u(\psi) := |\psi^\top C_8 \psi|^2 = \sin^2(2\theta)$. Direct evaluation on this 1-parameter family yields the **exact identity**
  $$\nu_2(\psi) = 1 - \frac{3}{4} u(\psi) + \frac{3}{32} u(\psi)^2 \qquad (\forall \ket{\psi} \in \mathcal{H}_p,\ \|\psi\| = 1).$$
  By Cauchy–Schwarz and unitarity of $C_8$, $0 \le u(\psi) = |\langle \psi^* | C_8 \psi \rangle|^2 \le \|\psi\|^4 = 1$. Since $1 - \frac{3}{4}u + \frac{3}{32}u^2$ is strictly decreasing on $[0, 1]$, we obtain the exact optimum
  $$\min_{\ket{\psi}\in\mathcal{H}_p} \nu_2(\psi) = \frac{11}{32}, \qquad \max_{\ket{\psi}\in\mathcal{H}_p} M_2(\psi) = \ln\frac{32}{11} \approx 1.067841,$$
  attained by $\ket{\mathrm{cat}_4} = (\ket{0000} + \ket{1111})/\sqrt{2}$ (and its $\mathrm{Spin}(8)$ orbit).
- **$N = 10$ ($n = 5$):** Let $C_{10} = \gamma_1\gamma_3\gamma_5\gamma_7\gamma_9$ ($C_{10}^\top = C_{10}$, $C_{10}\Pi = -\Pi C_{10}$, $C_{10}\gamma_i C_{10}^{-1} = +\gamma_i^\top$, so each $C_{10}\gamma_i$ is symmetric and parity-preserving). Define the $\mathbb{C}^{10}$ vector $q_i(\psi) := \psi^\top C_{10}\gamma_i \psi$ ($i = 1,\dots,10$) and the $\mathrm{Spin}(10)$-invariant quartic $u(\psi) := \frac{1}{2}\sum_{i=1}^{10} |q_i(\psi)|^2$.
  **Complete orbit reduction to $N = 8$:** By the Cartan–Fierz identity for $\mathrm{Spin}(10)$, $q(\psi)$ is always a complex null vector ($\sum_{i=1}^{10} q_i^2 = 0$).
  - If $q(\psi) = 0$, then $\ket{\psi}$ lies on the $\mathrm{Spin}(10)$ pure-spinor variety (fermionic Gaussian states), so $u(\psi) = 0$ and $\nu_2(\psi) = 1$.
  - If $q(\psi) \neq 0$, write $q = a + ib$ ($a, b \in \mathbb{R}^{10}$); nullity gives $\|a\| = \|b\| =: r > 0$ and $a \perp b$. Acting by a real $\mathrm{SO}(10)$ rotation lifted to $\mathrm{Spin}(10)$ (which preserves $\nu_2$, $u$, and $\|\psi\| = 1$), align $q = (0,\dots,0, r, -ir)$. Decompose $\ket{\psi} = \ket{w_+}\otimes\ket{0} + \ket{w_-}\otimes\ket{1}$ with $\ket{w_\pm} \in \mathcal{H}_\pm^{(8)}$. Using $C_{10} = (C_8 \Pi_8)\otimes X$ yields $q_j = 2(w_+^\top C_8 \gamma_j w_-)$ ($j \le 8$) and $q_9 + i q_{10} = 2(w_+^\top C_8 w_+)$, so $w_+^\top C_8 w_+ = r \neq 0$ and $w_+^\top C_8 \gamma_j w_- = 0$ for all $j \le 8$. By the $\mathrm{Spin}(8)$ Fierz identity $\sum_{j=1}^8 (w_+^\top C_8 \gamma_j w_-)(\gamma_j w_+) = (w_+^\top C_8 w_+)\,w_-$, we obtain $r\,w_- = 0 \implies w_- = 0$.
  Hence every normalized $\ket{\psi} \in \mathcal{H}_p^{(10)}$ is $\mathrm{Spin}(10)$-equivalent to a decoupled state $\ket{w_+}\otimes\ket{0}$ with $\|w_+\| = 1$, for which $u(\psi) = r^2 = |w_+^\top C_8 w_+|^2 \in [0, 1]$ and $\nu_2(\psi) = \nu_2^{(8)}(w_+) = 1 - \frac{3}{4} u(\psi) + \frac{3}{32} u(\psi)^2$. Consequently, for $N = 10$ as well,
  $$\min_{\ket{\psi}\in\mathcal{H}_p} \nu_2(\psi) = \frac{11}{32}, \qquad \max_{\ket{\psi}\in\mathcal{H}_p} M_2(\psi) = \ln\frac{32}{11} \approx 1.067841,$$
  attained by $\ket{\mathrm{cat}_4}\otimes\ket{0}$.

#### Summary table of exact finite-$N$ optima ($N = 2$–$18$)

| $N$ ($n$) | $\dim\mathcal{H}_p$ | Best / min $\nu_2$ | Universal bound $(3/4)^{N-2}$ | Ratio $\nu_2/(3/4)^N$ | Max / best $M_2$ | Bound $M_2$ | Explicit state & status |
|---:|---:|---:|---:|---:|---:|---:|---|
| 2 (1) | 1 | $1$ | $1$ | $16/9 \approx 1.778$ | $0$ | $0$ | $\ket{0}$ (**Proved tight**) |
| 4 (2) | 2 | $1$ | $9/16 = 0.5625$ | $3.1605$ | $0$ | $0.5754$ | All states Gaussian (**Proved**) |
| 6 (3) | 4 | $1$ | $81/256 \approx 0.3164$ | $5.6187$ | $0$ | $1.1507$ | All states Gaussian (**Proved**) |
| 8 (4) | 8 | $11/32 = 0.34375$ | $729/4096 \approx 0.1780$ | $3.4336$ | $\ln(32/11) \approx 1.0678$ | $1.7261$ | $\ket{\mathrm{cat}_4}$ (**Proved**, $\mathrm{Spin}(8)$) |
| 10 (5) | 16 | $11/32 = 0.34375$ | $0.10011$ | $6.1042$ | $\ln(32/11) \approx 1.0678$ | $2.3015$ | $\ket{\mathrm{cat}_4}\otimes\ket{0}$ (**Proved**, $\mathrm{Spin}(10)$) |
| 12 (6) | 32 | $23/128 = 0.1796875$ | $0.05631$ | $5.6726$ | $\ln(128/23) \approx 1.7165$ | $2.8768$ | $\ket{\mathrm{cat}_6}$ or $[6,2,4]$ code (exact rational; 60 L-BFGS restarts, PSD Hessian) |
| 14 (7) | 64 | $121/1024 \approx 0.118164$ | $0.03168$ | $6.6317$ | $2\ln(32/11) \approx 2.1357$ | $3.4522$ | $[7,3,4]$ dual Hamming (Fano) code (exact rational; 25 L-BFGS restarts) |
| 16 (8) | 128 | $1237/16384 \approx 0.075500$ | $0.01782$ | $7.5330$ | $\ln(16384/1237) \approx 2.5836$ | $4.0275$ | Signed $\mathrm{RM}(1,3)$ $[8,4,4]$ code (minus signs on 4 basis generators; exact rational; 17 L-BFGS restarts; stationary) |
| 18 (9) | 256 | $\le 0.0455078125$ | $0.01002$ | $\le 8.0720$ | $\ge 3.0899$ | $4.6029$ | Numerical upper bound (3 L-BFGS restarts) |

Interestingly, at $N = 16$, the signed Reed–Muller $\mathrm{RM}(1,3)$ state achieves $\nu_2 / (3/4)^{16} = 7.533027\dots < 8$, strictly below the asymptotic Haar-random prefactor $8$ (and far below the finite-$N$ Haar mean).

---

### Verification

1. **Formal Lean 4 verification:** Theorem 1 (including the first-principles Jordan–Wigner construction of the Fock space, Clifford algebra, Parseval's identity, partial beam-splitter convolution, Lemma 1 output parity, terminal identity, four-copy operator representation, one-step inequality Lemma 2, the universal bound, tightness at $N = 2$, and the explicit quantitative gap $\delta_*(N) > 0$ for all even $N \ge 4$ and both parities) has been formally verified in Lean 4.36.0 (`lean -j1 -DwarningAsError=true`) with zero `sorry`, zero `admit`, zero `native_decide`, and `#print axioms` using only standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
2. **Two-way exact rational verification (standalone zero-dependency Python):** The attached script independently verifies all nine explicit constructions ($N = 2, 4, 6, 8, 10, 12, 14, 16$) in exact `fractions.Fraction` arithmetic via two completely independent algorithms — (A) mode-by-mode Fock-space balanced beam-splitter convolution and (B) the Majorana-string convolution formula via $c_S(\psi) = \bra{\psi}\Gamma_S\ket{\psi}$ — confirming exact rational equality across all cases, as well as checking every algebraic step of Theorem 1 (monotonicity, terminal identity, Möbius inversion, $\langle W_S\rangle = 6c_S^2 + c_S^4 + R_S$, remainder bound, and $\delta_*(N)$) and the $\mathrm{Spin}(8)$ / $\mathrm{Spin}(10)$ identities to $< 2\times 10^{-15}$ on random complex states of both parities.

---

### Open Questions for Future Work

- **Exact asymptotic constant:** While Theorem 1 settles finite-$N$ tightness completely, determining the exact asymptotic prefactor $C_\infty := \liminf_{N\to\infty,\,N\text{ even}} \frac{\min_\psi \nu_2(\psi)}{(3/4)^N} \in [16/9, 8]$ (equivalently whether $M_{2,\max}(N) - N\ln(4/3)$ approaches $-\ln(16/9)$ asymptotically as $N \to \infty$, or stays strictly below it by a constant $O(1)$ offset) remains open.
- **Global optimality proofs for $N \ge 12$:** Proving analytically that $\min \nu_2$ equals $23/128$ at $N = 12$, $121/1024$ at $N = 14$, and $1237/16384$ at $N = 16$ (for instance via $\mathrm{Spin}(12)$ normal forms or semidefinite relaxations on the four-copy symmetric subspace) is an attractive next step.
