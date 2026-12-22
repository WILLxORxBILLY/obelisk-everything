# Counterexample: KMS Symmetry Does Not Imply Strong $L_p$-Regularity for Primitive Quantum Markov Semigroups

**Status:** Solved (disproved by explicit $2 \times 2$ counterexample; strictly local draft — **do not publish**).  
**Source paper:** `arXiv:2609.20753` (`sources/HC_EC_AT.tex`, Section 3.1, lines 477–480), citing Kastoryano–Temme (2013) [Propositions 8 and 13, `arXiv:1207.3261`].

---

## 1. Problem Statement and Exact Definitions

In `arXiv:2609.20753` (`HC_EC_AT.tex`, lines 182–218 and 440–480), for a finite-dimensional Hilbert space $\mathcal{H}$ and a faithful state $\sigma > 0$ ($\operatorname{Tr}\sigma = 1$):

- **Weighted $L_p(\sigma)$ spaces and KMS inner product:**
  $$\|X\|_{p,\sigma} = \|\sigma^{1/(2p)} X \sigma^{1/(2p)}\|_p, \qquad \Gamma_\sigma^s(X) = \sigma^{s/2} X \sigma^{s/2}, \qquad \langle X, Y \rangle_\sigma = \operatorname{Tr}(X^* \sigma^{1/2} Y \sigma^{1/2}).$$
- **KMS symmetry:** For a $\sigma$-preserving quantum Markov semigroup $P_t = e^{-t\mathcal{L}}$ in the Heisenberg picture, $\mathcal{L}$ is KMS-symmetric if $\mathcal{L}^\# = \mathcal{L}$, i.e., $\langle X, \mathcal{L}(Y) \rangle_\sigma = \langle \mathcal{L}(X), Y \rangle_\sigma$ for all $X, Y$.
- **GNS symmetry (detailed balance):** $\mathcal{L}$ commutes with the modular operator $\Delta_\sigma(X) = \sigma X \sigma^{-1}$.
- **Strong $L_p$-regularity** (Kastoryano–Temme 2013, Propositions 8 and 13; `HC_EC_AT.tex` lines 477–480): For $p \in (1, \infty)$ with conjugate exponent $p' = p/(p-1)$ and $X > 0$, define
  $$X_p := \Gamma_\sigma^{-1/2}\!\left((\Gamma_\sigma^{1/p}(X))^{p/2}\right), \qquad I_{p,p'}(X) := \Gamma_\sigma^{-1/p'}\!\left((\Gamma_\sigma^{1/p}(X))^{p-1}\right),$$
  $$\mathcal{E}_2(Y) := \langle Y, \mathcal{L}(Y) \rangle_\sigma, \qquad \mathcal{E}_p(X) := \frac{p p'}{4} \langle I_{p,p'}(X), \mathcal{L}(X) \rangle_\sigma.$$
  Strong $L_p$-regularity requires $\mathcal{E}_2(X_p) \le \mathcal{E}_p(X)$ for all $p \in (1, \infty)$ and all $X > 0$. This holds for all GNS-symmetric QMS (KT13 Proposition 8), and `HC_EC_AT.tex` notes it is *"not known to follow from KMS symmetry."*

---

## 2. Explicit Primitive KMS-Symmetric Counterexample on $M_2(\mathbb{C})$

Fix $\mathcal{H} = \mathbb{C}^2$ and the faithful non-tracial state
$$\sigma = \frac{1}{6817} \begin{pmatrix} 6561 & 0 \\ 0 & 256 \end{pmatrix} = \frac{1}{3^8 + 2^8} \operatorname{diag}(3^8, 2^8) > 0, \qquad \operatorname{Tr}\sigma = 1.$$

Define the single-jump GKSL generator $\mathcal{L}: M_2(\mathbb{C}) \to M_2(\mathbb{C})$ (Heisenberg picture, $P_t = e^{-t\mathcal{L}}$):
$$\mathcal{L}(X) = i[H, X] + \frac{1}{2}\{L_0^* L_0, X\} - L_0^* X L_0,$$
with jump operator $L_0 = \sqrt{2}\, L_1$ and Hermitian Hamiltonian $H = \frac{1}{2i} K$:
$$L_1 = \begin{pmatrix} 1 & 9/4 \\ 4/9 & -1 \end{pmatrix}, \qquad K = \begin{pmatrix} 0 & -4225/1746 \\ 4225/1746 & 0 \end{pmatrix}.$$
(Equivalently, $\mathcal{L}(X) = \sigma^{-1/4}\bigl(\frac{1}{2}\{B, \sigma^{1/4} X \sigma^{1/4}\} - 2 V \sigma^{1/4} X \sigma^{1/4} V\bigr)\sigma^{-1/4}$ with $V = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$ and $B = \begin{pmatrix} 194/81 & 260/97 \\ 260/97 & 97/8 \end{pmatrix}$.)

### Verified Properties of $\mathcal{L}$

1. **Valid UCP semigroup generator:** Explicit single-jump GKSL form with $\mathcal{L}(I) = 0$ and $\operatorname{Tr}(\sigma \mathcal{L}(X)) = 0$ for all $X \in M_2(\mathbb{C})$.
2. **KMS-symmetric:** $\langle Y, \mathcal{L}(Z) \rangle_\sigma = \langle \mathcal{L}(Y), Z \rangle_\sigma$ for all $Y, Z \in M_2(\mathbb{C})$.
3. **Non-GNS-symmetric:** $[\Delta_\sigma, \mathcal{L}] \ne 0$, witnessed at $E_{01} = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}$:
   $$\mathcal{L}(\sigma E_{01} \sigma^{-1}) \ne \sigma \mathcal{L}(E_{01}) \sigma^{-1}.$$
4. **Primitive:** $\operatorname{rank}(\mathcal{L}) = 3$, so $\ker(\mathcal{L}) = \mathbb{C} I$. Since $\mathcal{L} \ge 0$ is self-adjoint on $L_2(\sigma)$, all nonzero eigenvalues are strictly positive, and $\lim_{t\to\infty} e^{-t\mathcal{L}}(X) = \operatorname{Tr}(\sigma X) I$.

### Violation of Strong $L_p$-Regularity at $p = 4$

Take the positive-definite integer observable
$$X_0 = \begin{pmatrix} 14 & 1 \\ 1 & 8 \end{pmatrix} > 0 \qquad (\operatorname{Tr} X_0 = 22 > 0, \quad \det X_0 = 111 > 0).$$
At $p = 4$ ($p' = 4/3$, $p p'/4 = 4/3$):
$$X_4 = \begin{pmatrix} 1768/9 & 79/3 \\ 79/3 & 265/4 \end{pmatrix}, \qquad I_{4, 4/3}(X_0) = \begin{pmatrix} 223400/81 & 5242/9 \\ 5242/9 & 4951/8 \end{pmatrix},$$
$$\mathcal{E}_2(X_4) = \frac{26714115476}{5951241} \approx 4488.831065, \qquad \mathcal{E}_4(X_0) = \frac{78744721712}{17853723} \approx 4410.549089,$$
$$\mathcal{E}_2(X_4) - \mathcal{E}_4(X_0) = \frac{1397624716}{17853723} > 0 \qquad \left(\frac{\mathcal{E}_2(X_4)}{\mathcal{E}_4(X_0)} \approx 1.017749 > 1\right).$$

Thus **KMS symmetry does not imply strong $L_p$-regularity**, even for primitive $2 \times 2$ quantum Markov semigroups.

---

## 3. Two-Way Independent Verification

1. **Exact rational Python (`reproduce_p13.py`):**  
   Run `PYTHONDONTWRITEBYTECODE=1 python3.12 -B reproduce_p13.py` inside `em-p13-kms-local/`. Verifies all algebraic identities, GKSL equivalence, KMS symmetry, non-GNS symmetry, primitivity ($\operatorname{rank}(\mathcal{L})=3$), and $\mathcal{E}_2(X_4) > \mathcal{E}_4(X_0)$ in exact `fractions.Fraction` arithmetic.
2. **Standalone Lean 4.36.0 (`P13_KMSRegularity.lean`):**  
   Compiled with `elan run leanprover/lean4:v4.36.0 lean -j1 -M 8192 -DwarningAsError=true P13_KMSRegularity.lean` (exit code 0, zero warnings, zero `sorry`/`admit`/`native_decide`, `#print axioms` strictly `⊆ {propext, Quot.sound}`).
