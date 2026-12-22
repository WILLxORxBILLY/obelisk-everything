# All-$m$ Shifted-Odd & Full 256-Dimensional $\mathrm{Cl}_9^{\mathrm{odd}}$ $O_4$ Closure

This self-contained sandboxed package proves and formally certifies:

1. **Theorem A (All-$m$ Universal Degree-$(1+3)$ $O_4$ Closure)**:
   For every $m \ge 7$ (and $m \in \{1,\dots,6\}$ by our prior closures), combining the all-$m$ pure-cubic bound $\tau(B_3^4) \le \left(9 - \frac{60}{10m-49}\right)\|B_3\|_2^4$ with the Williamson quadratic–cubic coupling theorem $2 J(A_2, B_0) \le 18 v^2 u^2$ yields
   $$v(B_1 + B_3)^2 - \tau((B_1 + B_3)^4) \ge 4 a^2 u^2 + \frac{60}{10m - 49}(v^2 + u^2)^2 \ge 0,$$
   with equality if and only if $B_3 = 0$.

2. **Theorem B (All-$m$ Upper-Half Hodge-Dual $O_4$ Closure)**:
   For every $m \ge 1$ and odd $k > m/2$, Hodge duality preserves fourth moments while the shifted-odd weight $3^{k-1}$ strictly dominates $3^{m-k-1}$ by factor $9^{k - m/2}$.

3. **Theorem C1 (Octonionic Hopf Fibration Fourth-Moment Theorem on 126D $\mathrm{Cl}_9^{(5)}$)**:
   In the exact $16 \times 16$ Cayley–Dickson octonionic realization $\mathrm{Cl}_9^{\mathrm{odd}} \cong \mathcal{H}_{16}(\mathbb{C})$, the Hopf fibration $S^7 \hookrightarrow S^{15} \to S^8$ satisfies $\sum_{i=1}^9 \langle v, \gamma_i v \rangle^2 \equiv \|v\|^4$, forcing the sharp operator-norm bound $\|B_5\|_\infty \le \sqrt{14}\|B_5\|_2$, the sharp extremizer $(+14, -2^7, 0^8)$ in the 70D block-diagonal subspace $Y$ with $\tau_{16}(B_5^4) = \frac{86}{7}\|B_5\|_2^4$, and a 5-line elementary proof of $\tau_{16}(B_5^4) \le \frac{25}{2}\|B_5\|_2^4$ across all 126 dimensions of $\mathrm{Cl}_9^{(5)}$.

4. **Theorem C2 (Skew-Multiplicity Coupling, Darboux Wedge-Norm, & Polarized Williamson–Anticommutator Law)**:
   - **Skew-Multiplicity Spectral Coupling Law**: Every real skew-symmetric $16 \times 16$ matrix $A$ has paired singular values, so $\|A^\top A\|_\infty \le 8\|A\|_2^2$ and hence
     $$4\tau_{16}(B_5^2 A^\top A) - 2\tau_{16}(B_5 A B_5 A) \le 48\|B_5\|_2^2 \|A\|_2^2 = 48 r_5^2 (r_3^2 + q^2),$$
     strictly below $54 r_5^2 r_3^2 + 486 r_5^2 q^2$ in $v(B)^2$ with zero $r_5^2 r_3 q$ cross-term.
   - **Darboux Chiral Wedge-Norm Inequality**: For all $X, Z \in \mathrm{Cl}_8^{(2)}$, $\|(XZ + ZX)_4\|_2^2 \le 6\|X\|_2^2\|Z\|_2^2$, proved by an explicit 12-square identity.
   - **Polarized Williamson–Anticommutator Block Theorem**: On $\mathrm{Cl}_8^{(2)} \times \mathrm{Cl}_8^{(3)}$, the $56 \times 56$ operator $F(Z, K) = 2\tau(Z^\top Z K^\top K) + \tau(Z K Z K)$ decomposes into $8$ Type-I ($3 \times 3$) blocks bounded by $7 - 6\mu_4^2 \le 7$ and $8$ Type-II ($4 \times 4$) blocks bounded by $3 \le 7$, yielding $4|\tau((WK^2 + K^2 W + KWK)Q_d)| \le 12\sqrt{7}\,v u^2 q_d < \frac{159}{5} v u^2 q_d$.

5. **Theorem C3 (Unconditional Full 256-Dimensional $\mathrm{Cl}_9^{\mathrm{odd}}$ Master Rational SOS & Strict Equality)**:
   Decomposing $B = S + i A \in \mathrm{Cl}_9^{\mathrm{odd}}$ ($256 = 9 + 84 + 126 + 36 + 1$) after $\mathrm{SO}(9)$ alignment $B_1 = a\gamma_9$, the exact rational polynomial identity
   $$v(B)^2 - \mathrm{UB}_{\mathrm{Cl}_9}(B) = \mathrm{Outer}_{20} + \mathrm{Core}_{13}^{\mathrm{LDL}^\top} + \mathrm{Residual}_{32}^{\text{even}}$$
   holds identically (`diff == 0` in exact $\mathbb{Q}$ arithmetic, zero odd-power orthant terms), with strict positive fourth-power diagonal floors
   $$\frac{1}{130} v^4 + \frac{859}{45500} u^4 + \frac{3}{2000} s^4 + \frac{29203}{2000} p^4 + \frac{11257}{80} q_d^4 + \frac{10919}{16} q_o^4 + 6560 c^4,$$
   establishing $\tau_{16}(B^4) \le v(B)^2$ across all 256 dimensions of $\mathrm{Cl}_9^{\mathrm{odd}}$ with equality **if and only if** $B = B_1$.

## Reproduction & Verification

```bash
python3 replay_all_m_cl9_o4.py > /tmp/run1.json
python3 replay_all_m_cl9_o4.py > /tmp/run2.json
diff -u /tmp/run1.json /tmp/run2.json
shasum -a 256 -c SHA256SUMS
./compile.sh
```
