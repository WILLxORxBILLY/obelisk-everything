"""
Test the explicit closed-form construction (J_under, nu_under, eta_under) on
all pointed G-crossed braided categories for small groups G (including non-abelian S_3, D_8),
and compare against J_over / nu_over / nu_naive / strict J=0.
"""

from fractions import Fraction
from exact_solver import (
    FiniteGroup, cyclic_group, direct_product, symmetric_S3, dihedral_D8,
    enumerate_H2_cocycles, build_central_extension, symmetric_braiding_Bz,
    solve_all_gcrossed_structures, unpack_structure, verify_all_7_axioms,
    frac_mod1, extract_nu_candidates, is_valid_zesting_nu, test_zesting_equivalence,
)


def compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, mode="under"):
    """
    Explicit closed-form construction of (J, nu, eta) for Phi(g, phi) = Z_g * phi.
    mode="under": uses (c^P_{Z_h, phi})^{-1} (i.e. +cP[Zh][phi] in J)
    mode="over":  uses c^P_{phi, Z_h}        (i.e. -cP[phi][Zh] in J)
    """
    nE, nG = E.n, G.n
    enc = lambda g, a: g * A.n + a

    J = [[Fraction(0)] * nE for _ in range(nE)]
    for x in range(1, nE):
        g, a = pi[x], phi_part[x]
        Zg = enc(g, 0)
        fa = enc(0, a)
        for y in range(1, nE):
            h, b = pi[y], phi_part[y]
            Zh = enc(h, 0)
            fb = enc(0, b)
            gh = G.mul[g][h]
            Zgh = enc(gh, 0)
            ab = A.mul[a][b]
            fab = enc(0, ab)
            agh = alpha[g][h]
            fagh = enc(0, agh)
            if mode == "under":
                cross = cP[Zh][fa]
            elif mode == "over":
                cross = -cP[fa][Zh]
            else:
                raise ValueError(mode)
            J[x][y] = frac_mod1(
                -wP[Zg][fa][y]
                + wP[fa][Zh][fb]
                + cross
                - wP[Zh][fa][fb]
                + wP[Zg][Zh][fab]
                - wP[Zgh][fagh][fab]
                - c_Bz[agh][ab]
            )

    # Extract nu from wP(Z_g, Z_h, Z_k) - delta(J)(Z_g, Z_h, Z_k)
    nu = [[[Fraction(0)] * nG for _ in range(nG)] for _ in range(nG)]
    for g in range(1, nG):
        for h in range(1, nG):
            for k in range(1, nG):
                Zg, Zh, Zk = enc(g, 0), enc(h, 0), enc(k, 0)
                Zgh_a = E.mul[Zg][Zh]
                Zhk_a = E.mul[Zh][Zk]
                dJ = J[Zh][Zk] - J[Zgh_a][Zk] + J[Zg][Zhk_a] - J[Zg][Zh]
                nu[g][h][k] = frac_mod1(wP[Zg][Zh][Zk] - dJ)

    # Extract eta_h(x) using y = Z_h:
    # eta_h(x) = J(Z_h, x^h) - J(x, Z_h) - cP(x, Z_h) + cD(x, Z_h) (note cD(x, Z_h) = c_Bz(phi(x), 0) = 0!)
    eta = [[Fraction(0)] * nE for _ in range(nG)]
    for h in range(1, nG):
        Zh = enc(h, 0)
        for x in range(1, nE):
            eta[h][x] = frac_mod1(J[Zh][act[x][h]] - J[x][Zh] - cP[x][Zh])

    return J, nu, eta


def check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, J, nu, eta):
    """Return dict of error counts for all 5 conditions: zest, M, B, mu, gamma."""
    nE, nG = E.n, G.n
    enc = lambda g, a: g * A.n + a
    errs = {"zest": 0, "M": 0, "B": 0, "B_rel": 0, "mu": 0, "gamma": 0}

    # Zest
    for g1 in range(nG):
        for g2 in range(nG):
            for g3 in range(nG):
                for g4 in range(nG):
                    lhs = frac_mod1(
                        nu[g2][g3][g4] - nu[G.mul[g1][g2]][g3][g4]
                        + nu[g1][G.mul[g2][g3]][g4] - nu[g1][g2][G.mul[g3][g4]]
                        + nu[g1][g2][g3]
                    )
                    if lhs != c_Bz[alpha[g1][g2]][alpha[g3][g4]]:
                        errs["zest"] += 1

    wD = [[[frac_mod1(c_Bz[alpha[pi[x]][pi[y]]][phi_part[z]] + nu[pi[x]][pi[y]][pi[z]])
            for z in range(nE)] for y in range(nE)] for x in range(nE)]
    cD = [[c_Bz[phi_part[x]][phi_part[y]] for y in range(nE)] for x in range(nE)]
    muD = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nG)]
    gammaD = [[[Fraction(0)] * nE for _ in range(nG)] for _ in range(nG)]
    for k in range(1, nG):
        z = enc(k, 0)
        for x in range(1, nE):
            for y in range(1, nE):
                muD[k][x][y] = frac_mod1(
                    wD[z][act[x][k]][act[y][k]] - wD[x][z][act[y][k]] + wD[x][y][z]
                    + cD[x][z] + cD[y][z] - cD[E.mul[x][y]][z]
                )
    for g in range(1, nG):
        y = enc(g, 0)
        for h in range(1, nG):
            z = enc(h, 0)
            for x in range(1, nE):
                gammaD[g][h][x] = frac_mod1(
                    wD[y][act[x][g]][z] - wD[y][z][act[x][G.mul[g][h]]] - wD[x][y][z]
                    + cD[act[x][g]][z] + cD[x][y] - cD[x][E.mul[y][z]]
                )

    for x in range(nE):
        for y in range(nE):
            for z in range(nE):
                dJ = J[y][z] - J[E.mul[x][y]][z] + J[x][E.mul[y][z]] - J[x][y]
                if frac_mod1(wP[x][y][z] - wD[x][y][z] - dJ) != 0:
                    errs["M"] += 1
    for x in range(nE):
        for y in range(nE):
            h = pi[y]
            if frac_mod1(cP[x][y] - cD[x][y] - (J[y][act[x][h]] - J[x][y] - eta[h][x])) != 0:
                errs["B"] += 1
                if h == 0:
                    errs["B_rel"] += 1
    for k in range(nG):
        for x in range(nE):
            for y in range(nE):
                if frac_mod1(muP[k][x][y] - muD[k][x][y] - (J[act[x][k]][act[y][k]] - J[x][y] + eta[k][E.mul[x][y]] - eta[k][x] - eta[k][y])) != 0:
                    errs["mu"] += 1
    for g in range(nG):
        for h in range(nG):
            for x in range(nE):
                if frac_mod1(gammaP[g][h][x] - gammaD[g][h][x] - (eta[G.mul[g][h]][x] - eta[h][act[x][g]] - eta[g][x])) != 0:
                    errs["gamma"] += 1
    return errs


def run_explicit_tests():
    Z2 = cyclic_group(2)
    Z3 = cyclic_group(3)
    Z4 = cyclic_group(4)
    V4 = direct_product(Z2, Z2)
    S3 = symmetric_S3()

    cases = [
        (Z2, Z2, "Rep(Z/2)", lambda a: 0),
        (Z2, Z2, "sVec", lambda a: a),
        (Z3, Z2, "Rep(Z/2)", lambda a: 0),
        (Z3, Z2, "sVec", lambda a: a),
        (Z4, Z2, "Rep(Z/2)", lambda a: 0),
        (Z4, Z2, "sVec", lambda a: a),
        (V4, Z2, "Rep(Z/2)", lambda a: 0),
        (V4, Z2, "sVec", lambda a: a),
        (Z2, Z4, "Rep(Z/4)", lambda a: 0),
        (Z2, Z4, "sVec(Z/4)", lambda a: a % 2),
        (S3, Z2, "Rep(Z/2)", lambda a: 0),
        (S3, Z2, "sVec", lambda a: a),
    ]

    for G, A, label, z_hom in cases:
        c_Bz = symmetric_braiding_Bz(A, z_hom)
        alphas = enumerate_H2_cocycles(G, A)
        print(f"\n=== Explicit formula check: G={G.name}, A={A.name}, {label}, |H^2|={len(alphas)} ===")
        for ai, alpha in enumerate(alphas):
            E, enc, pi, phi_part, act, var_map, ok, part, tgens, fgens = solve_all_gcrossed_structures(
                G, A, alpha, c_Bz, use_full_vars=False
            )
            t_orders = [d for d, _ in tgens]
            if not ok:
                print(f"  alpha[{ai}]: NO G-crossed structure (PW != 0!)")
                continue
            # Test particular + every torsion generator + one nonzero free gauge shift!
            vecs = [part]
            for d, v in tgens:
                vecs.append([frac_mod1(part[j] + v[j]) for j in range(len(part))])
            if fgens:
                # Add a random-like rational gauge shift 1/7 * fgens[0] + 1/5 * fgens[-1]
                v_shift = [frac_mod1(part[j] + Fraction(1, 7) * fgens[0][j] + Fraction(1, 5) * fgens[-1][j]) for j in range(len(part))]
                vecs.append(v_shift)

            under_bad = 0
            over_bad = 0
            over_M_bad = 0
            for vec in vecs:
                wP, cP, muP, gammaP = unpack_structure(E, G, A, pi, phi_part, act, c_Bz, var_map, vec)
                Ju, nuu, etau = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, mode="under")
                eu = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, Ju, nuu, etau)
                if any(eu.values()):
                    under_bad += 1
                    print(f"    UNDER FAILED: {eu}")
                Jo, nuo, etao = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, mode="over")
                eo = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, Jo, nuo, etao)
                if any(eo.values()):
                    over_bad += 1
                if eo["M"] > 0 or eo["zest"] > 0:
                    over_M_bad += 1
            print(f"  alpha[{ai}]: torsion={t_orders}, free={len(fgens)}, tested={len(vecs)} | UNDER_FAIL={under_bad} | OVER_FAIL={over_bad} (OVER_M/zest_FAIL={over_M_bad})")


if __name__ == "__main__":
    run_explicit_tests()
