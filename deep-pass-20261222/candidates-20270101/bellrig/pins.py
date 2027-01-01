#!/usr/bin/env python3
"""pins.py -- replay every source pin cited in DOSSIER.md: read the line at the pinned commit with
`git show <commit>:<path>` (read-only) and check that it contains the expected text.
Run: python3 pins.py [REPO]   (default REPO=/home/user/obelisk-everything; writes pins.log)
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("REPO", "/home/user/obelisk-everything")
C0 = "d92abba426b55635cc47e15e88d22c280556e9bf"
REG = "2a6cc7027"
ALG = "4e55549d9fce8b6c72efdcfde647feca1faec91a"   # origin/claude/obelisk-algorithm-walkthrough at check time
P = "4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-07-quadratic-bell-rigidity"
TEX, LEAN, PY = P + "/main.tex", P + "/lean/P9_QuadraticBellRigidity.lean", P + "/scripts/verify_p9_two_way.py"
PORT = "4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md"
RIG = "4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Rigidity.md"
AJEB = "3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p9-quadratic-bell/sources/arxiv_src/main.tex"
REGF = "new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md"
ALGF = "algorithm-20261223/ALGORITHM.md"

PINS = [
    (C0, TEX, 16, "December 19, 2026"),
    (C0, TEX, 22, r"General mixed states $\rho$ remain an open follow-up"),
    (C0, TEX, 26, r"|\langle \Phi_q | \psi \otimes \psi^* \rangle|^2"),
    (C0, TEX, 32, "reduces, via a Clifford/affine-symplectic transformation"),
    (C0, TEX, 37, r"Every $T \in \mathcal{T}$ satisfies $T^2 = T$"),
    (C0, TEX, 42, r"\frac{1}{\sqrt{18}}(1,2,2,3i)"),
    (C0, TEX, 42, r"ranks $6/6$, $55/55$, $666/666$"),
    (C0, TEX, 47, "Lean~4.36.0"),
    (C0, TEX, 53, r"are proved analytically and verified in \texttt{scripts/verify\_p9\_two\_way.py}"),
    (C0, LEAN, 3, "zero sorry/admit/native_decide/custom axioms"),
    (C0, LEAN, 272, "theorem frobenius_pigeonhole_rigidity"),
    (C0, LEAN, 275, "(hmul : ∀ u, x u = U.mul (x (F.add u (T u))) (x (T u)))"),
    (C0, LEAN, 276, "(h_nostab : ∀ w, w ≠ F.zero → U.lt (x w) U.one)"),
    (C0, LEAN, 277, "∀ u, U.lt U.zero (x u) → T (F.add u (T u)) = F.zero"),
    (C0, LEAN, 367, "theorem pure_state_forces_idempotent"),
    (C0, LEAN, 371, "(hspan : ∀ (P : V → Prop),"),
    (C0, LEAN, 402, "theorem idempotent_symplectic_orthogonal"),
    (C0, LEAN, 418, "theorem idempotent_subspace_commutes"),
    (C0, LEAN, 423, "(h12 :"),
    (C0, LEAN, 518, "theorem n2_polar_form_partition"),
    (C0, LEAN, 530, "hence satisfies `(M = [15,14,4,8], c = 1)`"),
    (C0, LEAN, 534, "theorem n2_rational_clifford_product_witness"),
    (C0, LEAN, 538, "(1*1 + 2*2 + 2*2 - 3*3 : Int) = 0"),
    (C0, LEAN, 540, "square = 36? Check exact signs"),
    (C0, LEAN, 546, "(12*12 : Int) < 18*18"),
    (C0, PY, 15, "Exact multiplicative Pauli expectation law & Frobenius-pigeonhole rigidity"),
    (C0, PY, 18, "Higuchi-Sudbery M4"),
    (C0, PY, 20, "all 2048"),
    (C0, PY, 25, "on Clifford-dressed multipartite product states"),
    (C0, PY, 113, "def pauli_matrix_exact(q: int, n: int):"),
    (C0, PY, 305, "(M = [15,14,4,8], c = 1)"),
    (C0, PY, 340, "b_II_r = sum(psi[j] ** 2 - psi_i[j] ** 2 for j in range(4))"),
    (C0, PY, 341, "b_II_i = sum(2 * psi[j] * psi_i[j] for j in range(4))"),
    (C0, PY, 402, "sym_qs = [q for q in range(1 << dim) if omega_plus_val(q, n) == 0]"),
    (C0, PY, 430, "zr += v * (ar * br - ai * bi)"),
    (C0, PY, 445, "(2, True, 40), (3, False, 0)]"),
    (C0, P + "/refs.bib", 4, "2609.27565"),
    (C0, PORT, 341, "Complete priority collision. Tobias Haug's September 22 preprint"),
    (C0, PORT, 341, "uses the wrong two-copy distribution in its definition"),
    (C0, RIG, 5, "Superseded in its principal claim."),
    (C0, RIG, 7, "Aguilar, Jerbi, Eisert and Bittel, 23 September 2026 v1"),
    (C0, RIG, 19, "Plain linear combinations of the affine equations omit valid constraints such as"),
    (C0, RIG, 32, "The literal conjugated-copy law is distinct."),
    (C0, RIG, 33, "Mixed identical-copy classification is a corollary."),
    (C0, RIG, 34, "An origin overlap of zero alone does not certify the equation."),
    (C0, RIG, 35, "No Lean build or package replay was performed."),
    (C0, AJEB, 433, "We conjecture that all quadratic Bell constraints necessarily reduce to stabilizer and subsystem purities (up to affine transformations)."),
    (C0, AJEB, 478, r"\mathsf b_\psi(P)=\frac{1}{d}|\langle\psi|P|\psi^*\rangle|^2."),
    (C0, AJEB, 537, r"q=(x_1,z_1,\dots,x_n,z_n)"),
    (C0, AJEB, 722, "for real stabilizers, and affine ($c=1$) for imaginary stabilizers"),
    (REG, REGF, 58, "C017. Every quadratic Bell constraint for pure n-qubit state reduces"),
    (REG, REGF, 59, "arXiv:2609.27565v1 line320 explicitly conjectures this reduction"),
    (REG, REGF, 60, "C018. Characteristic-two Frobenius pigeonhole forces T²=T"),
    (ALG, ALGF, 334, "`other` is free and `change` is paid."),
    (ALG, ALGF, 562, "`other` as XOR"),
    (ALG, ALGF, 1283, "## 4.1 The protocol"),
    (ALG, ALGF, 1287, "**Step 1. Formulate (F12).**"),
    (ALG, ALGF, 1297, "**Step 2. Strip.**"),
    (ALG, ALGF, 1306, "`Determined`: no two cases with one record and two answers."),
    (ALG, ALGF, 1307, "`Collision(i₀, j₀)`"),
    (ALG, ALGF, 1309, "**Step 4. Force (`force`).**"),
    (ALG, ALGF, 1313, "**Step 6. Repair.**"),
    (ALG, ALGF, 1323, "PROVE REDUCE OR UNIFY"),
]


def main():
    cache = {}
    ok = 0
    lines = []
    for commit, path, ln, expect in PINS:
        key = (commit, path)
        if key not in cache:
            cache[key] = subprocess.run(["git", "-C", REPO, "show", f"{commit}:{path}"], capture_output=True,
                                        text=True, check=True).stdout.split("\n")
        got = cache[key][ln - 1]
        good = expect in got
        ok += good
        full = subprocess.run(["git", "-C", REPO, "rev-parse", commit], capture_output=True, text=True,
                              check=True).stdout.strip()
        lines.append(f"{'OK  ' if good else 'FAIL'} {full}:{path}:{ln}  expects: {expect[:70]}")
    lines.append(f"{ok}/{len(PINS)} pins verified")
    print("\n".join(lines))
    with open(os.path.join(HERE, "pins.log"), "w") as fh:
        fh.write("\n".join(lines) + "\n")
    sys.exit(0 if ok == len(PINS) else 1)


if __name__ == "__main__":
    main()
