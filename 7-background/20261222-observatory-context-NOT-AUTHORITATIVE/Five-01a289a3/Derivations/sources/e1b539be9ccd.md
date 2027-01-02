# `c76fusion`: Exact 2-Categorical Invariants of $\mathcal{Z}(2\mathrm{Vec}_{Q_8 \times C_2}^\omega)$ vs $\mathcal{Z}(2\mathrm{Vec}_{Q_8 \times C_2})$

## Summary of Verified Results

For $G = Q_8 \times C_2$ (elements $0\dots 15$ encoded as $8a + 4s + u$ with $t=8$, $z=4$, $\{1,i,j,k\} \leftrightarrow \{0,1,2,3\}$) and normalized 4-cocycle $\omega(g,h,k,l) = \frac{1}{2} x(g)x(h)y(k)a(l) \pmod 1$:

### 1. Kong–Tian–Zhou Groupoid Coherence Identities (Lean 4 proved + exhaustive $16^5$ Python check)
In `CenterInvariants.lean` (`../../bin/lean1`, zero `sorry`, zero `native_decide`, standard axioms only) and `test_center_monoidal_braided.py` / `check_full_invariants.py`:
- `tau_groupoid_cocycle`: $d_{\mathrm{grp}}\tau_h \in \mathbb{Z}$ for all $h, g_1, g_2, g_3, g_4 \in G$.
- `beta_ez_identity`: $d_{\mathrm{right}}\beta(a,b) = \tau_{ab} - \tau_a - \tau_b \pmod{\mathbb{Z}}$ for all $a,b,g_1,g_2,g_3 \in G$.
- `braiding_equivariance_identity`: $d_{\mathrm{right}}\tau_a(b) \equiv \beta(b, a^b) - \beta(a,b) \pmod{\mathbb{Z}}$.
- `associator_equivariance_identity`: $d_{\mathrm{right}}\gamma(a,b,c) \equiv \beta(ab,c) + \beta(a,b) - \beta(a,bc) - \beta(b,c) \pmod{\mathbb{Z}}$.
- `pentagonator_equivariance_identity`: $d_{\mathrm{assoc}}\gamma(a,b,c,d; g) \equiv \omega^g(a,b,c,d) - \omega(a,b,c,d) \pmod{\mathbb{Z}}$.

### 2. Object Census & Single-Slant Elimination in $[t]$ and $[zt]$
- For $h \notin \{t, zt\}$, $[\tau_h(\omega)] = 0 \in H^3(C_G(h), \mathbb{Q}/\mathbb{Z})$, so those 8 sectors are 2-categorically equivalent to the untwisted center (`check_center_structure.py`).
- For $h \in \{t=8, zt=12\}$, $C_G(h) = G$ and $\tau_h(\omega) \equiv -\frac{1}{2} c_3 \pmod{\mathbb{Z}}$ (`tau_central_t`). On all four quaternion graphs $H_\phi \cong Q_8$ (and hence on $G$), $\tau_h(\omega)$ pairs to $+3/2 \notin \mathbb{Z}$ on the lifted 11-term 3-cycle `cycGraph φ`, proving it is not a coboundary (`tau_t_nontrivial_on_all_graphs`).
- Consequently, the 4 $G$-supported objects and 4 $H_\phi$-supported objects vanish in $[t]$ and $[zt]$, reducing simple object counts from $26 \to 18$ in $[t]$ and $[zt]$ ($164 \to 148$ total simples) and invertible objects from $16 \to 8$ (`check_center_structure.out`, `check_aligned_object_fusion_and_1mor.out`).

### 3. 1-Morphism / Loop-Excitation Fusion & $\mathrm{End}(X)$ Invariants
- **Twist-blind in $[t]$:** Across all $324$ common ordered pairs $(X,Y)$ in $[t]$, $\mathrm{Hom}(X,Y)$ has identical simple 1-morphism dimension lists (`0` diffs) and identical projective 2-cocycle multiplier keys (`check_1mor_hom_and_tensor.out`, `check_full_invariants.out`). $\mathrm{Hom}(M_i, Z(G)_0) \circ \mathrm{Hom}(Z(G)_0, M_i) \to \mathrm{End}(M_i)$ yields 8 distinct composites in both (`check_deep_gauge_and_hom.out`).
- **`End(X)` separation in $[t]$:** On $A = A(t, M_i, 0)$ (where $M_i \cong C_4 \times C_2$ and $|C_G(t)/M_i| = 2$), the fusion category $\mathrm{End}(A)$ is pointed of order 16 with $D_8 \times C_2$ fusion in $\mathcal{Z}(2\mathrm{Vec}_G)$ (12 elements with $x^2 = 1$) vs $Q_8 \times C_2$ fusion in $\mathcal{Z}(2\mathrm{Vec}_G^\omega)$ (4 elements with $x^2 = 1$), reflected by the squaring character at $i$ flipping from $(1,0)$ to $(1,2)$ (`check_1mor_hom_and_tensor.out`, `end_D8C2_not_iso_Q8C2`). Order-16 $\mathrm{End}(X)$ counts on the 18 common simples in $[t]$ are $(2\text{ of }C_2^4,\; 12\text{ of }D_8\times C_2,\; 4\text{ of }Q_8\times C_2,\; 0\text{ of }M_{16})$ untwisted and $(2,\; 0,\; 16,\; 0)$ in C76: 12 objects change $D_8\times C_2 \to Q_8\times C_2$ and 6 stay (`check_aligned_object_fusion_and_1mor.out` lines 2–19, matching the `sq=1` counts in `check_center_structure.out` lines 31–51 vs 58–75). `identify_order16` never returns `M16`.
- **`[k]` and `[kt]` $Z(G)$-shift & End-labeled fusion:** Although $\tau_k(\omega)|_{M_k} = \delta(b_{M_k})$ (`tau_k_mk_coboundary`), for any 2-cocycle $\varphi \in Z^2(M_k, \mathbb{Q}/\mathbb{Z})$, $(b_{M_k} + \varphi)|_{Z(G)}$ is never a coboundary on $Z(G)$ (`bmk_ZG_obstruction`, swapping the two $M_k$ torsors relative to untwisted). Since $\beta(i,j)|_{Z(G)} = 0$ (`beta_ij_zero_on_ZG`), the unique $\mathrm{qdim}=4$, $\mathrm{End} \cong C_2^3$ simple objects $X_i, X_j, X_k$ satisfy:
  - Untwisted: $X_i \boxtimes X_j = 4 X_k$ ($\mathrm{End} = C_2^3$), $\quad X_i \boxtimes X_j \boxtimes X_k = 8 X_0 + 8 X_4$ ($\mathrm{End} = C_2^4$).
  - C76: $X_i \boxtimes X_j = 4 Y_k$ ($\mathrm{End} = C_4 \times C_2$), $\quad X_i \boxtimes X_j \boxtimes X_k = 8 Y_0 + 8 Y_4$ ($\mathrm{End} = Q_8 \times C_2$).
  Exhaustively verified across all 6 simples with $\mathrm{qdim}=4, \mathrm{End} = C_2^3$ (`check_ijk_triple_fusion.out`, `check_full_invariants.out`).

### 4. Minimal Gauge-Invariant Braiding, Monodromy & Cohomological Cycle Separators
- **Pure-flux braid word:** $(R_1 \circ R_2^{-1})^3$ on pure fluxes $(i,j,k)$, $(t,i,j)$, $(i,j,t)$ is fixed-point-free in both centers (`fixed_pts=0` out of `total_pts=4096`, empty phase counters; `check_braiding_and_3loop_full.out` lines 16–18, 28–30, and 32–34). Powers 1 and 3 fix none. The square and the fourth power are the identity permutation with phase $0$: each fixes $4096/4096$ with $\phi(t)=0$ in both centers (`check_deep_gauge_and_hom.out` lines 4–9, which prints a power only when the untwisted fixed-point set is nonempty).
- **Borromean 3-loop braiding $(R_1 \circ R_2^{-1})^3$:**
  - On all 8 triples $(i, M_i, z_1) \times (j, M_j, z_2) \times (k, M_k, z_3)$, evaluates to $\phi(t=8) = 0$ (phase $+1$) in $\mathcal{Z}(2\mathrm{Vec}_G)$ vs $\phi(t=8) = 2048/4096$ (phase $-1$) in $\mathcal{Z}(2\mathrm{Vec}_G^\omega)$, verified invariant under random 1-cochain rephasings (`check_full_invariants.out`, `check_deep_gauge_and_hom.out`, `check_3loop_and_tensor1mor.out`).
  - On $(X_i, X_j, X_k)$ (`qdim=4`, $\mathrm{End} = C_2^3$): $\phi(t=8) = 0$ ($+1$) untwisted vs $2048/4096$ ($-1$) in C76, inverted on all $Y$-variants (`check_xijk_borromean.out`).
- **Double-braiding monodromy $M_{A,B} = R_{B,A} \circ R_{A,B}$:** After $M_k$ gauge alignment, 128 gauge-invariant central-$g$ monodromy differences exist across 12,100 pairs (`check_3loop_and_tensor1mor.out`).
- **Cohomological cycle invariants (`cycle_invariants` in `CenterInvariants.lean` & `check_full_invariants.out`):**
  - Pentagonator on 44-term $C_4$: $\langle \Pi_\omega, C_4\rangle = -3/2 \notin \mathbb{Z}$ (phase $-1$ vs $+1$).
  - Associator $t$-equivariance on 11-term `cycG`: $\langle \gamma_\omega(-,-,-; t), c_{Q_8}\rangle = -3/2 \notin \mathbb{Z}$ (phase $-1$ vs $+1$).
  - $\mathrm{End}(A_t)$ associator on `cycG`: $\langle \tau_t(\omega), c_{Q_8}\rangle = +3/2 \notin \mathbb{Z}$ (phase $-1$ vs $+1$).
  - The three rational pairings are not equal, and none equals $-1$: $\tau$ is $+3/2$, while $\Pi$ and $\gamma$ are $-3/2$. The common U(1) phase is $-1$ because $\pm 3/2 \equiv 1/2 \pmod{1}$, printed as $2048/4096$ (`check_full_invariants.out` lines 28–29; `check_1mor_hom_and_tensor.out` lines 13–14 for $\tau$ at $h=8$ and $h=c$).

## Files and Verification
- Lean 4: `CenterInvariants.lean` + `CenterInvariants.lean.out` (`../../bin/lean1 CenterInvariants.lean`, exit 0, zero `sorry`, standard axioms only).
- Python scripts and matched outputs: `check_center_structure.py/.out`, `test_center_monoidal_braided.py/.out`, `check_k_fusion_and_end.py/.out`, `check_aligned_object_fusion_and_1mor.py/.out`, `inspect_464_diffs.py/.out`, `check_ijk_triple_fusion.py/.out`, `check_1mor_hom_and_tensor.py/.out`, `check_braiding_and_invariants.py/.out`, `check_braiding_and_3loop_full.py/.out`, `check_full_invariants.py/.out`, `check_deep_gauge_and_hom.py/.out`, `check_3loop_and_tensor1mor.py/.out`, `check_xijk_borromean.py/.out`.
