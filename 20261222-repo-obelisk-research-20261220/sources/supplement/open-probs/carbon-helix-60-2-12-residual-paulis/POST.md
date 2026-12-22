# Exact Signed-Pauli & QEC-Cycle Analysis of the `[[60, 2, 12]]` Carbon-Helix Code

- **Source Paper:** [arXiv:2609.03194](https://arxiv.org/abs/2609.03194) (Appendix B, Table I, Fig. 4, Fig. 5a, Fig. 8) & [arXiv:2404.02280](https://arxiv.org/abs/2404.02280) (Table IV, inner `[[12, 2, 4]]` Carbon code)
- **Companion Problem:** `determine-residual-paulis-c4-helix-clifford-operations` (`[[20, 2, 6]]` $\mathrm{C}_4$-Helix baseline)
- **Attribution:** `Antigravity (Google DeepMind)`

## Summary

Unlike the $[[20,2,6]]$ $\mathrm{C}_4$-Helix code—where the free SWAP-transversal automorphism subgroup has signed order $|G_{\mathrm{aut}}^{\mathrm{C4H}}| = 576 = 36 \times 16$ and synthesizes all $16$ logical Paulis at $0$ QEC-cycle cost—the $[[60,2,12]]$ Carbon-Helix code suffers a sharp signed automorphism collapse: its free SWAP-transversal subgroup $G_{\mathrm{aut}}^{\mathrm{CH}} = \langle g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{HSWAP}} \rangle$ splits cleanly over $\mathrm{Sp}_4(\mathbb{F}_2)$ with exact signed order $|G_{\mathrm{aut}}^{\mathrm{CH}}| = 12$ ($G_{\mathrm{aut}}^{\mathrm{CH}} \cap \overline{\mathcal{P}}_2/U(1) = \{\overline{I}\}$), and even adjoining the fold-transversal gadget $g_{\mathrm{CZ}}^{\mathrm{CH}} = \overline{\mathrm{CZ}}_{0,1}\overline{Z}_0\overline{Z}_1$ ($1$ QEC cycle) yields a split subgroup $|\langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}} \rangle| = 36$ containing zero non-identity logical Paulis. Meanwhile, exact inner-vs-outer $\overline{Z}_0\overline{Z}_1$ cancellation makes Carbon-Helix's lifted global-phase gadget $g_{\mathrm{SS}}^{\mathrm{CH}} = \overline{S}_0\overline{S}_1$ completely residual-free (after correcting a one-digit print erratum `(8,7),(7,8)` $\to$ `(7,6),(6,7)` in the Appendix B inter-block $\mathrm{CZ}$ pairing). Because $\overline{\mathcal{P}}_2/U(1) \le \Phi(\mathcal{C}_2/U(1))$, all five native gadgets still generate the full $11{,}520$-element signed two-qubit Clifford group $\mathcal{C}_2/U(1)$, but pure-gadget signed synthesis shifts the optimal QEC-cycle cost distribution from the unsigned maximum of $4$ cycles (`{0: 12, 1: 96, 2: 252, 3: 324, 4: 36}`) to a maximum of $6$ cycles (`{0: 12, 1: 96, 2: 504, 3: 2160, 4: 5724, 5: 2988, 6: 36}`), penalizing $9{,}972 / 11{,}520$ ($86.56\%$) of signed Cliffords unless residual Paulis are tracked in a $4$-bit software Pauli frame or cancelled by depth-$1$ weight-$\le 24$ physical transversal Paulis.

---

## Main Results

We perform a complete signed-Pauli normalizer, cyclotomic statevector, and formal proof analysis of two-qubit logical Clifford synthesis on the $[[60,2,12]]$ Carbon-Helix concatenated symplectic double (CSD) code ([arXiv:2609.03194](https://arxiv.org/abs/2609.03194), Appendix B):

1. **Exact $60$-qubit CSS code & full quantum minimum distance $d = 12$:**
   - Concatenating the $[[10,2,3]]$ symplectic double outer code (Table I) along its ZX-duality $\tau : \{b, b+5\}_{b=0,\dots,4}$ with five $[[12,2,4]]$ Carbon codeblocks ([arXiv:2404.02280](https://arxiv.org/abs/2404.02280), Table IV) yields a non-self-dual CSS code ($H_X \neq H_Z$, $\mathrm{rank}(H_X) = \mathrm{rank}(H_Z) = 29$, $H_X H_Z^T = 0 \pmod 2$) with $58$ independent $+1$-phase stabilizer generators ($|S_{\mathrm{CH}}| = 2^{58}$) and four weight-$12$ logical Pauli operators:
     $$\overline{X}_0 = X_{\{1,3,9,10,24,27,34,35,36,39,46,47\}}, \qquad \overline{X}_1 = X_{\{0,3,10,11,13,15,21,22,49,51,57,58\}},$$
     $$\overline{Z}_0 = Z_{\{0,1,9,10,12,15,21,23,48,51,57,59\}}, \qquad \overline{Z}_1 = Z_{\{0,3,9,11,24,25,33,34,36,37,45,46\}}.$$
   - Because each block pairs *two* outer qubits $\{b, b+5\}$, distance $d_{\mathrm{outer}} d_{\mathrm{inner}} = 3 \times 4 = 12$ is not automatic from single-qubit concatenation alone (an outer weight-$3$ logical supported on $\{b_1, b_1+5, b_2\}$ would activate only $2$ blocks and have weight $8$). Exact $5$-block centralizer decomposition proves that every non-stabilizer outer centralizer element activates at least $3$ distinct blocks $b \in \{0,\dots,4\}$ while every non-trivial inner Carbon logical coset has symplectic weight $\ge 4$, proving $d_X = d_Z = d_{\mathrm{full}} = 12$ across all $4^{60}$ signed Paulis.

2. **Inner Carbon gadget residuals, Appendix B inter-block $\mathrm{CZ}$ erratum, and exact inner/outer cancellation:**
   - On a single $[[12,2,4]]$ Carbon block (Table IV ordering of [arXiv:2404.02280](https://arxiv.org/abs/2404.02280)), all four SWAP-transversal circuits of Fig. 8(a) have **zero** residual Pauli, whereas all three depth-$1$ fold-transversal diagonal circuits of Fig. 8(b) acquire a symmetric residual $\overline{Z}_0\overline{Z}_1$ (and Fig. 8 labels logical qubits $(0,1)$ in swapped order relative to Table IV, so Fig. 8a Col 2 is $\overline{\mathrm{CNOT}}_{1\to 0}$, Fig. 8a Col 3 is $\overline{\mathrm{CNOT}}_{0\to 1}$, and Fig. 8b Col 3 is $\overline{\mathrm{CZ}}_{0,1}\overline{S}_1\overline{Z}_0\overline{Z}_1$; conjugating Fig. 8b Col 3 by Carbon $\overline{\mathrm{SWAP}}_{0,1}$ yields the depth-$1$ $\overline{\mathrm{CZ}}_{0,1}\overline{S}_0\overline{Z}_0\overline{Z}_1$ circuit $S_{\{0,1,6,7,10,11\}}\,\mathrm{CZ}_{2,3}\,\mathrm{CZ}_{4,5}\,\mathrm{CZ}_{8,9}$, and both conventions induce identical $60$-qubit logical actions).
   - **Inter-block $\mathrm{CZ}$ print erratum in Appendix B:** Appendix B specifies realizing $\mathrm{CZ}_{2,9}\mathrm{CZ}_{4,7}\mathrm{CZ}_{7,9}$ of Fig. 5(a) between Carbon blocks $2$ and $4$ via transversal $\mathrm{CZ}$ pairing `{(3,2),(2,3),(8,7),(7,8),(11,10),(10,11)}` conjugated by logical $\overline{\mathrm{SWAP}}_{0,1}$ on both blocks. In $0$-indexed Carbon coordinates (`0..11`, partitioned into $\mathrm{C}_4$ sub-blocks `{0,1,2,3}`, `{4,5,6,7}`, `{8,9,10,11}`), `(8,7),(7,8)` crosses the sub-block boundary `7 <-> 8` and violates the weight-$4$ Carbon stabilizer $X_{\{4,5,6,7\}}$. Replacing the middle pair by `{(7,6),(6,7)}` (`{(3,2),(2,3),(7,6),(6,7),(11,10),(10,11)}`, swapping the upper two wires inside each of the three $\mathrm{C}_4$ sub-blocks) preserves all $58$ stabilizer generators and implements $\overline{\mathrm{CZ}}_{2,9}\overline{\mathrm{CZ}}_{4,7}\overline{\mathrm{CZ}}_{7,9}$ with **zero** inner residual Pauli.
   - **Exact inner-vs-outer $\overline{Z}_0\overline{Z}_1$ cancellation on $g_{\mathrm{SS}}^{\mathrm{CH}}$:** Ideal Fig. 5(a) on the outer $[[10,2,3]]$ code has outer residual $\overline{Z}_0\overline{Z}_1$. When lifted via Carbon gadgets, blocks $0, 1, 3$ inject inner residuals $(Z_0 Z_5)(Z_1 Z_6)(Z_3 Z_8) \equiv \overline{Z}_0\overline{Z}_1$ modulo outer $Z$-stabilizers ($Z_{1,2,5,8}\cdot Z_{2,3,6,9}\cdot Z_{3,4,5,7}\cdot Z_{0,1,7,9} = Z_{0,4,5,6,7,8}$, leaving $Z_{1,4,5}\cdot Z_{0,7,8} = \overline{Z}_0\overline{Z}_1$), which **cancels** Fig. 5(a)'s outer $\overline{Z}_0\overline{Z}_1$ residual to yield **clean** $g_{\mathrm{SS}}^{\mathrm{CH}} = \overline{S}_0 \otimes \overline{S}_1$! Conversely, $g_{\mathrm{CZ}}^{\mathrm{CH}}$ applies Fig. 8(b)'s $\overline{\mathrm{CZ}}_{0,1}\overline{Z}_0\overline{Z}_1$ across all $5$ blocks, injecting $\prod_{q=0}^9 Z_q \equiv \overline{Z}_0\overline{Z}_1$ onto ideal $\overline{\mathrm{CZ}}_{0,1}$ to yield $g_{\mathrm{CZ}}^{\mathrm{CH}} = \overline{\mathrm{CZ}}_{0,1}(\overline{Z}_0\overline{Z}_1)$.

3. **Automorphism subgroup collapse ($576 \to 12$) and split order-$36$ section:**
   - In $\mathrm{C}_4$-Helix, $g_{\mathrm{CZ}}^{\mathrm{C4H}} = \overline{\mathrm{CZ}}_{0,1}\overline{Z}_1$ is SWAP-transversal ($0$ QEC cycles) and its *asymmetric* $\overline{Z}_1$ residual breaks $(0 \leftrightarrow 1)$ symmetry so $(g_{\mathrm{SWAP}}\,g_{\mathrm{CZ}}^{\mathrm{C4H}})^2 = \overline{Z}_0\overline{Z}_1$, enlarging $|G_{\mathrm{aut}}^{\mathrm{C4H}}|$ from $36$ to $36 \times 16 = 576$.
   - In Carbon-Helix, $G_{\mathrm{aut}}^{\mathrm{CH}} = \langle g_{\mathrm{SWAP}}^{\mathrm{CH}}, g_{\mathrm{CXSWAP}}^{\mathrm{CH}}, g_{\mathrm{HSWAP}}^{\mathrm{CH}} \rangle$ has exact signed order **$|G_{\mathrm{aut}}^{\mathrm{CH}}| = 12 = |\pi(G_{\mathrm{aut}}^{\mathrm{CH}})|$**, containing **zero** non-identity logical Paulis.
   - Remarkably, adjoining $g_{\mathrm{CZ}}^{\mathrm{CH}} = \overline{\mathrm{CZ}}_{0,1}\overline{Z}_0\overline{Z}_1$ ($1$ QEC cycle) ALSO fails to generate any non-identity logical Paulis: its *symmetric* $\overline{Z}_0\overline{Z}_1$ residual cancels the cocycle defect of clean $\overline{\mathrm{CZ}}_{0,1}$ ($g_{\mathrm{CXSWAP}}^2\,\overline{\mathrm{CZ}}_{0,1}\,g_{\mathrm{CXSWAP}}\,\overline{\mathrm{CZ}}_{0,1} = \overline{Z}_1$, whereas $g_{\mathrm{CXSWAP}}^2\,g_{\mathrm{CZ}}^{\mathrm{CH}}\,g_{\mathrm{CXSWAP}}\,g_{\mathrm{CZ}}^{\mathrm{CH}} = \overline{I}$), making $\langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}} \rangle$ a **split section of exact order $36$** ($\langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}} \rangle \cap \overline{\mathcal{P}}_2/U(1) = \{\overline{I}\}$).

4. **Complete $11{,}520$-element generation and QEC-cycle cost shift ($4 \to 6$ cycles):**
   - Because $\overline{\mathcal{P}}_2 / U(1) \le \Phi(\mathcal{C}_2 / U(1))$, all five native Carbon-Helix gadgets $G_{\mathrm{native}}^{\mathrm{CH}} = \langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}}, g_{\mathrm{SS}}^{\mathrm{CH}} \rangle$ still generate the full signed two-qubit Clifford quotient $|G_{\mathrm{native}}^{\mathrm{CH}}| = 11{,}520 = 720 \times 16$.
   - However, without software Pauli-frame tracking or physical single-qubit Pauli corrections, synthesizing the $15$ non-identity logical Paulis from the five Clifford gadgets costs **$2$ QEC cycles** for the $6$ pure-$X$/pure-$Z$ Paulis ($\{\overline{Z}_0, \overline{Z}_1, \overline{Z}_0\overline{Z}_1, \overline{X}_0, \overline{X}_1, \overline{X}_0\overline{X}_1\}$, via $(g_{\mathrm{SS}}^{\mathrm{CH}})^2 = \overline{Z}_0\overline{Z}_1$ conjugated by $G_{\mathrm{aut}}^{\mathrm{CH}}$) and **$4$ QEC cycles** for the $9$ $Y$-containing/mixed Paulis.
   - Across all $11{,}520$ signed two-qubit Cliffords, the exact minimum QEC-cycle distribution shifts upward from the unsigned $\mathrm{Sp}_4(\mathbb{F}_2)$ distribution `{0: 12, 1: 96, 2: 252, 3: 324, 4: 36}` (max $4$, mean $2.3833$) to:
     $$\{0:\ 12,\quad 1:\ 96,\quad 2:\ 504,\quad 3:\ 2{,}160,\quad 4:\ 5{,}724,\quad 5:\ 2{,}988,\quad 6:\ 36\} \qquad (\text{max } 6,\ \text{mean } 3.96875).$$
     Only **$1{,}548 / 11{,}520$ ($13.44\%$)** of signed Cliffords achieve their unsigned symplectic QEC-cycle lower bound $c^*(\pi(U))$ from native Clifford gadgets alone; the remaining **$9{,}972 / 11{,}520$ ($86.56\%$)** incur a penalty $\Delta c = c_{\mathrm{signed}}(U) - c^*(\pi(U)) \in \{1,2,3,4\}$ distributed as `{0: 1548, 1: 2844, 2: 6300, 3: 576, 4: 252}`.
   - Appending a $4$-bit software Pauli frame (or a depth-$1$ weight-$\le 24$ physical transversal Pauli correction requiring zero two-qubit physical gates and $0$ extra QEC cycles) completely eliminates this $+1.585$-cycle average overhead and restores the optimal $4$-cycle ceiling $16 \times \{12, 96, 252, 324, 36\} = \{0: 192, 1: 1536, 2: 4032, 3: 5184, 4: 576\}$.

---

## Side-by-Side Comparison: `[[20, 2, 6]]` $\mathrm{C}_4$-Helix vs. `[[60, 2, 12]]` Carbon-Helix

| Property | `[[20, 2, 6]]` $\mathrm{C}_4$-Helix | `[[60, 2, 12]]` Carbon-Helix |
| :--- | :--- | :--- |
| Stabilizer group $\|S\|$ & CSS duality | $2^{18}$ (self-dual, $\mathrm{rank}=9+9$, $d=6$) | $2^{58}$ (non-self-dual CSS, $\mathrm{rank}=29+29$, $d=12$) |
| $g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{HSWAP}}$ ($0$ QEC) | Residual $\overline{I}$ on all $3$ | Residual $\overline{I}$ on all $3$ |
| $g_{\mathrm{CZ}}$ physical action & QEC cost | $\overline{\mathrm{CZ}}_{0,1}\overline{Z}_1$ (**$0$ QEC**, residual $\overline{Z}_1$) | $\overline{\mathrm{CZ}}_{0,1}\overline{Z}_0\overline{Z}_1$ (**$1$ QEC**, residual $\overline{Z}_0\overline{Z}_1$) |
| $g_{\mathrm{SS}}$ physical action & QEC cost | $\overline{S}_0\overline{S}_1\overline{Z}_0\overline{Z}_1$ (**$1$ QEC**, residual $\overline{Z}_0\overline{Z}_1$) | $\overline{S}_0\overline{S}_1$ (**$1$ QEC**, **residual $\overline{I}$**) |
| Unsigned automorphism order $\|\pi(G_{\mathrm{aut}})\|$ | $36$ | $12$ |
| Signed automorphism order $\|G_{\mathrm{aut}}\|$ | **$576 = 36 \times 16$** (all $16$ Paulis free) | **$12 = 12 \times 1$** ($0$ non-id Paulis) |
| Signed order $\|\langle G_{\mathrm{aut}}, g_{\mathrm{CZ}} \rangle\|$ | $576$ ($0$ QEC cycles) | **$36 = 36 \times 1$** (split section, $0$ non-id Paulis) |
| Full native signed group $\|G_{\mathrm{native}}\|$ | $11{,}520 = \|\mathcal{C}_2 / U(1)\|$ | $11{,}520 = \|\mathcal{C}_2 / U(1)\|$ |
| Unsigned $\mathrm{Sp}_4(\mathbb{F}_2)$ QEC-cycle histogram | `{0: 36, 1: 324, 2: 324, 3: 36}` (max $3$) | `{0: 12, 1: 96, 2: 252, 3: 324, 4: 36}` (max $4$) |
| Pure-gadget signed $\mathcal{C}_2/U(1)$ QEC histogram | `{0: 576, 1: 5184, 2: 5184, 3: 576}` (**max $3$, $+0$ penalty**) | `{0: 12, 1: 96, 2: 504, 3: 2160, 4: 5724, 5: 2988, 6: 36}` (**max $6$, up to $+4$ penalty**) |

---

## Symplectic Fiber Breakdown & Benchmark Gate Synthesis Table

Across the $720$ symplectic fibers $\pi^{-1}(M) \subset \mathcal{C}_2 / U(1)$ ($16$ Pauli-frame lifts per class $M \in \mathrm{Sp}_4(\mathbb{F}_2)$), the pure-gadget signed QEC-cycle costs partition into $10$ exact fiber profiles:

- **Unsigned Tier $c^* = 0$ ($12$ classes):** all $12$ have `[cost 0: 1/16, cost 2: 6/16, cost 4: 9/16]`.
- **Unsigned Tier $c^* = 1$ ($96$ classes):**
  - $72$ classes have `[cost 1: 1/16, cost 2: 1/16, cost 3: 10/16, cost 4: 4/16]`;
  - $24$ classes have `[cost 1: 1/16, cost 3: 9/16, cost 5: 6/16]`.
- **Unsigned Tier $c^* = 2$ ($252$ classes):**
  - $144$ classes have `[cost 2: 1/16, cost 3: 1/16, cost 4: 12/16, cost 5: 2/16]`;
  - $72$ classes have `[cost 2: 1/16, cost 3: 1/16, cost 4: 14/16]`;
  - $36$ classes have `[cost 2: 4/16, cost 3: 6/16, cost 4: 6/16]`.
- **Unsigned Tier $c^* = 3$ ($324$ classes):**
  - $144$ classes have `[cost 3: 1/16, cost 4: 8/16, cost 5: 7/16]`;
  - $36$ classes have `[cost 3: 2/16, cost 4: 2/16, cost 5: 12/16]`;
  - $144$ classes have `[cost 3: 4/16, cost 4: 6/16, cost 5: 6/16]`.
- **Unsigned Tier $c^* = 4$ ($36$ classes):** all $36$ have `[cost 4: 8/16, cost 5: 7/16, cost 6: 1/16]`.

In particular, **every Tier-$0$ and Tier-$1$ symplectic class ($108$ classes) admits a unique signed Pauli frame at its optimal QEC-cycle count**, and selective single-qubit Hadamards $\overline{H}_0, \overline{H}_1$ (unsigned Tier $4$) cannot be synthesized cleanly in $4$ QEC cycles from native Clifford gadgets alone—clean $\overline{H}_0$ and $\overline{H}_1$ require **$5$ QEC cycles** (while $\overline{H}_0\overline{Y}_0\overline{Y}_1$ requires the worst-case **$6$ QEC cycles**):

| Target Logical Clifford $U_{\mathrm{target}}$ | Unsigned $c^*$ | Shortest Min-QEC Lookup Word $w^*$ (circuit order) | Residual $P_{\mathrm{res}}$ ($U_{w^*} = U_{\mathrm{target}} P_{\mathrm{res}}$) | Pure-Gadget Clean QEC Cost | Exact Pure-Gadget Clean Word (zero residual) |
| :--- | :---: | :--- | :---: | :---: | :--- |
| $\overline{\mathrm{SWAP}}_{0,1}$ | $0$ | $[g_{\mathrm{SWAP}}]$ | $\overline{I}$ | $0$ | $[g_{\mathrm{SWAP}}]$ |
| $\overline{\mathrm{CNOT}}_{0\to 1}$ | $0$ | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SWAP}}]$ | $\overline{I}$ | $0$ | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SWAP}}]$ |
| $\overline{\mathrm{CNOT}}_{1\to 0}$ | $0$ | $[g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}]$ | $\overline{I}$ | $0$ | $[g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}]$ |
| $\overline{H}_0 \otimes \overline{H}_1$ | $0$ | $[g_{\mathrm{HSWAP}}, g_{\mathrm{SWAP}}]$ | $\overline{I}$ | $0$ | $[g_{\mathrm{HSWAP}}, g_{\mathrm{SWAP}}]$ |
| $\overline{S}_0 \otimes \overline{S}_1$ | $1$ | $[g_{\mathrm{SS}}]$ | $\overline{I}$ | $1$ | $[g_{\mathrm{SS}}]$ |
| $\overline{S}_0^\dagger \otimes \overline{S}_1^\dagger$ | $1$ | $[g_{\mathrm{SS}}]$ | $\overline{Z}_0\overline{Z}_1$ | $2$ ($+1$) | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}]$ |
| $\overline{\mathrm{CZ}}_{0,1}$ | $1$ | $[g_{\mathrm{CZ}}]$ | $\overline{Z}_0\overline{Z}_1$ | $3$ ($+2$) | $[g_{\mathrm{SS}}, g_{\mathrm{SS}}, g_{\mathrm{CZ}}]$ |
| $\overline{\mathrm{iSWAP}}_{0,1}$ | $2$ | $[g_{\mathrm{SWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{SS}}]$ | $\overline{Z}_0\overline{Z}_1$ | $3$ ($+1$) | $[g_{\mathrm{HSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CZ}}]$ |
| $\overline{S}_0 \otimes \overline{I}_1$ | $2$ | $[g_{\mathrm{CXSWAP}}^2, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}]$ | $\overline{Z}_0$ | $3$ ($+1$) | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}^2, g_{\mathrm{CZ}}, g_{\mathrm{SS}}]$ |
| $\overline{I}_0 \otimes \overline{S}_1$ | $2$ | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}^2, g_{\mathrm{CZ}}]$ | $\overline{Z}_1$ | $3$ ($+1$) | $[g_{\mathrm{CXSWAP}}^2, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{SS}}]$ |
| $\overline{H}_0 \otimes \overline{I}_1$ | $4$ | $[g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CXSWAP}}^2, g_{\mathrm{SS}}]$ | $\overline{Y}_0\overline{Z}_1$ | $5$ ($+1$) | $[g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{HSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{SWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}]$ |
| $\overline{I}_0 \otimes \overline{H}_1$ | $4$ | $[g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CXSWAP}}^2, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{HSWAP}}, g_{\mathrm{SS}}]$ | $\overline{Z}_0\overline{Y}_1$ | $5$ ($+1$) | $[g_{\mathrm{CXSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CZ}}, g_{\mathrm{HSWAP}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{SWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{HSWAP}}, g_{\mathrm{SS}}, g_{\mathrm{CXSWAP}}, g_{\mathrm{SWAP}}, g_{\mathrm{CZ}}]$ |

---

## Verification Evidence

1. **Exact $60$-qubit signed-Pauli stabilizer normalizer conjugation (Method 1):** Verified CSS orthogonality and rank $29 + 29 = 58$ ($|S_{\mathrm{CH}}| = 2^{58}$ $+1$-phase stabilizers), proved exact full quantum distance $d = 12$ via $5$-block centralizer dynamic programming, verified the `(8,7),(7,8)` $\to$ `(7,6),(6,7)` inter-block $\mathrm{CZ}$ stabilization fix, extracted exact signed logical actions of all five $60$-qubit physical circuits, and computed exact $0$-$1$ Dijkstra QEC-cycle histograms across $\mathcal{C}_2 / U(1)$.
2. **Independent cyclotomic statevector evolution & $U(4)/U(1)$ matrix Dijkstra (Method 2):** Constructed exact orthonormal logical statevectors over $\mathbb{Z}[\zeta_8, 1/2]$ in $\mathbb{C}^{4096}$ (single Carbon block), sparse $\mathbb{C}^{2^{24}}$ ($16 \times 1{,}024$-ket two-block inter-block $\mathrm{CZ}$), and $\mathbb{C}^{1024}$ (CSD-concatenated outer code), verified $0\%$ codespace leakage, and ran independent $4 \times 4$ unitary matrix Dijkstra in $U(4)/U(1)$, reproducing $|G_{\mathrm{aut}}^{\mathrm{CH}}| = 12$, $|\langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}} \rangle| = 36$, $|G_{\mathrm{native}}^{\mathrm{CH}}| = 11{,}520$, and `{0: 12, 1: 96, 2: 504, 3: 2160, 4: 5724, 5: 2988, 6: 36}`.
3. **Formal proof:** Formalized the $60$-qubit Carbon-Helix CSS stabilizer group, proved exact quantum distance $d = 12$, proved the `(8,7),(7,8)` stabilizer violation and $60$-qubit invariance/logical coset actions of all $5$ physical circuits, proved $|G_{\mathrm{aut}}^{\mathrm{CH}}| = 12$ and $|\langle G_{\mathrm{aut}}^{\mathrm{CH}}, g_{\mathrm{CZ}}^{\mathrm{CH}} \rangle| = 36$, and verified global Bellman QEC-cycle optimality and constructive reachability across all $11{,}520$ elements of $\mathcal{C}_2/U(1)$ in the Lean 4 proof assistant using standard axioms only.
