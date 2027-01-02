# Methodology: The Obelisk Algorithm & Vigilant Disposition Protocol

Every breakthrough in this session was governed by a strict operational and mathematical discipline combining **exact quotient/recovery reductions**, **dual algebraic/numerical certification**, **cryptographic replay**, and **read-only workspace hygiene**.

---

## 1. The Five-Stage Obelisk Algorithm Loop

1. **Quotient / Symmetry Reduction First (Never Brute-Force Ambient Space)**:
   - Align degree-1 vectors via $\mathrm{SO}(m)$ ($\mathrm{SO}(7) \to \mathrm{SU}(4)$ blocks in $\mathrm{Cl}_7^{\mathrm{odd}}$; $\mathrm{SO}(8) \to \mathrm{Spin}(7)$ 7-sector split in $\mathrm{Cl}_8^{\mathrm{odd}}$; $\mathrm{SO}(9) \to \mathrm{Spin}(8)$ + Cayley–Dickson octonionic blocks in $\mathrm{Cl}_9^{\mathrm{odd}}$).
   - Apply algebraic anti-involutions (Reversal Parity $\alpha$, Hodge duality $*$, commutant pinching) to annihilate cross-terms *before* introducing inequalities.
2. **Adversarial Falsification of Naive Relaxations**:
   - Before writing a final SOS or SDP, actively search for counterexamples to ambient relaxations (e.g., $\mathfrak{so}(8)$ vs. $\mathfrak{spin}(7)$ rank-2 skew witnesses; non-majorized Odd-PTE partitions at $n=6$). If an ambient relaxation fails, extract the exact rational witness and identify the exact Lie-algebraic or geometric invariant that separates the true Clifford cone from the ambient space.
3. **Exact Rational / Integer Certification (Zero Floating-Point Caveats)**:
   - Every final inequality is certified in **exact integer or `Fraction` arithmetic** (`diff == 0` polynomial identity for SOS decompositions; exact integer ceilings like `-911` for nine-mode SDPs; exact rational witnesses for falsifications).
   - Every algebraic identity is independently stress-tested against explicit matrix realizations ($16\times 16$ Cayley–Dickson / Majorana–Weyl matrices, $8\times 8$ Hermitian $\mathcal{H}_8(\mathbb{C})$ blocks, $64\times 64$ / $256\times 256$ even Clifford exponentials).
4. **Formal Lean 4.36.0 Encoding & Axiom Purity**:
   - Public theorems are encoded sorry-free in standalone `.lean` modules with explicit `#print axioms` checks on every public theorem (confirming only standard `propext`, `Classical.choice`, `Quot.sound` and zero `sorryAx`).
   - Standalone local `./compile.sh` scripts are bundled so cold verification never requires modifying parent `.lake` builds.
5. **Cryptographic Receipts & Information-Theoretic Probes**:
   - **`obelisk-core`**: Live two-pass checked SHA-256 receipts binding the canonical JSON payload and binary hash (`two_pass_match: true`).
   - **`obelisk-local`**: Live information-theoretic probe menus certifying exact bit-complexity / sector minimality (e.g., `minimum = 2` bits on $\mathrm{Cl}_7^{\mathrm{odd}}$, `minimum = 3` bits Shannon-tight $\lceil \log_2 7 \rceil = 3$ on $\mathrm{Cl}_8^{\mathrm{odd}}$, `minimum = 4, indispensable_count = 4` on the Odd-PTE ladder, `PASS` on 256D $\mathrm{Cl}_9^{\mathrm{odd}}$).
   - **Deterministic Double Replay**: Every package is replayed twice (`diff -u` empty, zero stderr) and sealed with `SHA256SUMS` (`shasum -a 256 -c SHA256SUMS`).

## 2. Hard Sandbox & Vigilant Disposition Rules

- **Strict Sibling Isolation**: Every new breakthrough lives in a fresh sibling directory under `/Users/will/Developer/obelisk-v6-wt/fourth-moment-all-n/`. All prior sibling folders and source repos (`obelisk-core`, `obelisk-local`, `obelisk-v7`) remain **100% read-only**.
- **Zero Sloppy Conventions**: No hidden normalization mismatches, no unverified asymptotic claims, no floating-point-only proofs, and explicit tracking of every corrected intermediate bound.
