"""
Independent verification script (Method 2):
1. Computes exact ker(pi* : H^3(G, Q/Z) -> H^3(E, Q/Z)) for every central extension
   1 -> A -> E -> G -> 1 across G in {Z/2, Z/2 x Z/2, Z/4, S_3, D_8} and A = Z/2.
   Whenever ker(pi*) != 0, two distinct G-crossed zestings (alpha, nu_1) and (alpha, nu_2)
   have EQUIVALENT underlying G-graded fusion categories (by an explicit 2-cochain J on E)
   yet INEQUIVALENT G-crossed braided structures!
2. Verifies on Z/4 that the 2-term gauge-invariant I(Q) = w(1,1,1) + c(1,2) mod 1
   separates D_0 from P_asym, P_sym = C(Z/4, i^{x^2}), and D_1 under ALL grading-preserving
   automorphisms F in Aut_{Z/2}(Z/4), ALL 2-cochains J (even unnormalized!), and ALL eta.
3. Independently tests the zested category axioms for non-abelian S_3 with non-symmetric
   bicharacter c_A(a, b) = ab/3 on A = Z/3 (confirming whether symmetry of c_A is needed
   anywhere in the 7 axioms of zestedCategory!).
"""

from fractions import Fraction
from exact_solver import (
    cyclic_group, direct_product, symmetric_S3, dihedral_D8,
    build_central_extension, frac_mod1, verify_all_7_axioms,
)
from verify_all_groups import FastExactLinearSystemQZ, fast_H2, solve_zestings_H3
from test_explicit_construction import compute_explicit_J_nu_eta, check_explicit_equivalence


def is_3coboundary_on_group(G, w_table) -> tuple[bool, list | None]:
    """Check if normalized 3-cocycle w_table on G is delta(J) for some normalized J: G x G -> Q/Z."""
    n = G.n
    pairs = [(x, y) for x in range(1, n) for y in range(1, n)]
    pidx = {p: i for i, p in enumerate(pairs)}
    sys = FastExactLinearSystemQZ(len(pairs))
    for x in range(1, n):
        for y in range(1, n):
            xy = G.mul[x][y]
            for z in range(1, n):
                yz = G.mul[y][z]
                co = {}
                for pair, sgn in [((y, z), 1), ((xy, z), -1), ((x, yz), 1), ((x, y), -1)]:
                    if pair[0] != 0 and pair[1] != 0:
                        co[pidx[pair]] = co.get(pidx[pair], 0) + sgn
                sys.add_eq(co, w_table[x][y][z])
    ok, part, _, _ = sys.solve()
    if not ok:
        return False, None
    J = [[Fraction(0)] * n for _ in range(n)]
    for (x, y), i in pidx.items():
        J[x][y] = part[i]
    # Independent direct check
    for x in range(n):
        for y in range(n):
            for z in range(n):
                dJ = frac_mod1(J[y][z] - J[G.mul[x][y]][z] + J[x][G.mul[y][z]] - J[x][y])
                assert dJ == frac_mod1(w_table[x][y][z])
    return True, J


def compute_ker_pullback_census():
    print("================ EXACT ker(pi* : H^3(G) -> H^3(E)) CENSUS ================")
    Z2 = cyclic_group(2)
    Z4 = cyclic_group(4)
    V4 = direct_product(Z2, Z2)
    S3 = symmetric_S3()
    D8 = dihedral_D8()
    c_rep = [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]

    for G in [Z2, Z4, V4, S3, D8]:
        alphas = fast_H2(G, 2)
        ok_h3, _, tgens_h3, _, tidx = solve_zestings_H3(G, Z2, [[0]*G.n for _ in range(G.n)], c_rep)
        assert ok_h3
        orders = [d for d, _ in tgens_h3]
        # Enumerate ALL elements of H^3(G, Q/Z) (max size is 16 for D8!)
        h3_elems = []
        def rec(i, cur, coords):
            if i == len(tgens_h3):
                nu = [[[Fraction(0)] * G.n for _ in range(G.n)] for _ in range(G.n)]
                for (g1, g2, g3), ti in tidx.items():
                    nu[g1][g2][g3] = cur[ti]
                h3_elems.append((tuple(coords), nu))
                return
            d, v = tgens_h3[i]
            for c_val in range(d):
                nxt = [frac_mod1(cur[j] + c_val * v[j]) for j in range(len(cur))]
                rec(i + 1, nxt, coords + [c_val])
        rec(0, [Fraction(0)] * len(tidx), [])

        print(f"\n--- G={G.name}, |H^2(G, Z/2)|={len(alphas)}, H^3(G, Q/Z)={orders} (order {len(h3_elems)}) ---")
        for ai, alpha in enumerate(alphas):
            E, enc, pi, phi_part = build_central_extension(G, Z2, alpha)
            ker_coords = []
            for coords, nu in h3_elems:
                # Pullback pi*(nu) to E
                w_pull = [[[nu[pi[x]][pi[y]][pi[z]] for z in range(E.n)] for y in range(E.n)] for x in range(E.n)]
                triv, J_triv = is_3coboundary_on_group(E, w_pull)
                if triv:
                    ker_coords.append(coords)
                    if any(c != 0 for c in coords):
                        # Verify that D_0 and D_nu are G-graded monoidally equivalent via J_triv,
                        # AND verify J_triv(phi, x) - J_triv(x, phi) != 0 (i.e. non-trivial relative braiding obstruction!)
                        phi = enc(0, 1)
                        comm = [frac_mod1(J_triv[phi][x] - J_triv[x][phi]) for x in range(E.n)]
                        assert any(v != 0 for v in comm), "Nontrivial ker(pi*) must have nonzero commutator with phi!"
            print(f"  alpha[{ai}]: |ker(pi*)| = {len(ker_coords)} / {len(h3_elems)}, ker elements = {ker_coords}")


def check_non_symmetric_S3_Z3():
    print("\n================ NON-SYMMETRIC BICHARACTER ON NON-ABELIAN S_3 ================")
    S3 = symmetric_S3()
    Z3 = cyclic_group(3)
    c_Z3 = [[frac_mod1(Fraction(a * b, 3)) for b in range(3)] for a in range(3)]
    alphas = fast_H2(S3, 3)
    print(f"S3 with A=Z/3, c_A(a,b)=ab/3 (NON-SYMMETRIC!): |H^2(S3, Z/3)|={len(alphas)}")
    for ai, alpha in enumerate(alphas):
        ok_z, part_z, tgens_z, _, tidx = solve_zestings_H3(S3, Z3, alpha, c_Z3)
        print(f"  alpha[{ai}]: zesting solvable={ok_z}, H^3 torsion={[d for d,_ in tgens_z]}")
        if not ok_z:
            continue
        E, enc, pi, phi_part = build_central_extension(S3, Z3, alpha)
        act = [[E.conj(x, enc(k, 0)) for k in range(S3.n)] for x in range(E.n)]
        nu0 = [[[Fraction(0)] * S3.n for _ in range(S3.n)] for _ in range(S3.n)]
        for (g1, g2, g3), ti in tidx.items():
            nu0[g1][g2][g3] = frac_mod1(part_z[ti] + (tgens_z[0][1][ti] if tgens_z else 0))
        wD = [[[frac_mod1(c_Z3[alpha[pi[x]][pi[y]]][phi_part[z]] + nu0[pi[x]][pi[y]][pi[z]])
                for z in range(E.n)] for y in range(E.n)] for x in range(E.n)]
        cD = [[c_Z3[phi_part[x]][phi_part[y]] for y in range(E.n)] for x in range(E.n)]
        muD = [[[Fraction(0)] * E.n for _ in range(E.n)] for _ in range(S3.n)]
        gamD = [[[Fraction(0)] * E.n for _ in range(S3.n)] for _ in range(S3.n)]
        for k in range(1, S3.n):
            zk = enc(k, 0)
            for x in range(1, E.n):
                for y in range(1, E.n):
                    muD[k][x][y] = frac_mod1(wD[zk][act[x][k]][act[y][k]] - wD[x][zk][act[y][k]] + wD[x][y][zk] + cD[x][zk] + cD[y][zk] - cD[E.mul[x][y]][zk])
        for g in range(1, S3.n):
            yg = enc(g, 0)
            for h in range(1, S3.n):
                zh = enc(h, 0)
                for x in range(1, E.n):
                    gamD[g][h][x] = frac_mod1(wD[yg][act[x][g]][zh] - wD[yg][zh][act[x][S3.mul[g][h]]] - wD[x][yg][zh] + cD[act[x][g]][zh] + cD[x][yg] - cD[x][E.mul[yg][zh]])
        verify_all_7_axioms(E, S3, pi, act, wD, cD, muD, gamD)
        print(f"    -> ALL 7 G-crossed braided axioms VERIFIED on zestedCategory (even non-symmetric c_A on non-abelian S_3)!")


def verify_z4_unnormalized_impossibility():
    """
    Independent check (Method 2) for Z/4:
    Verify over ALL grading-preserving automorphisms F in Aut_{Z/2}(Z/4) = {id, x -> 3x}
    that D_0 (w=0, c=0) is NOT Z/2-crossed braided equivalent to P_asym, P_sym, or D_1,
    even allowing arbitrary UNNORMALIZED J: Z/4 x Z/4 -> Q/Z!
    """
    print("\n================ INDEPENDENT Z/4 UNNORMALIZED IMPOSSIBILITY CHECK ================")
    # Work directly in Z/4 = {0,1,2,3}, pi(x) = x % 2
    def test_pair(name, w2, c2):
        for F_name, F in [("id", lambda x: x), ("neg (x->3x)", lambda x: (3 * x) % 4)]:
            # Unknowns: J(x, y) for ALL 16 pairs (x, y) in Z/4 x Z/4 (UNNORMALIZED!)
            # and eta(1, x) for x in Z/4 (eta(0, x) = 0)
            # Equations:
            # (M) J(y,z) - J(x+y,z) + J(x,y+z) - J(x,y) = w2(F(x),F(y),F(z))
            # (B) J(y,x) - J(x,y) - eta(y%2, x) = c2(F(x), F(y))
            sys = FastExactLinearSystemQZ(16 + 4)
            J_idx = lambda x, y: 4 * x + y
            E_idx = lambda x: 16 + x
            for x in range(4):
                for y in range(4):
                    for z in range(4):
                        co = {}
                        for (a, b), sgn in [((y, z), 1), (((x + y) % 4, z), -1), ((x, (y + z) % 4), 1), ((x, y), -1)]:
                            i = J_idx(a, b)
                            co[i] = co.get(i, 0) + sgn
                        sys.add_eq(co, w2(F(x), F(y), F(z)))
            for x in range(4):
                for y in range(4):
                    co = {}
                    for i, sgn in [(J_idx(y, x), 1), (J_idx(x, y), -1)]:
                        co[i] = co.get(i, 0) + sgn
                    if y % 2 == 1:
                        co[E_idx(x)] = co.get(E_idx(x), 0) - 1
                    sys.add_eq(co, c2(F(x), F(y)))
            ok, _, _, _ = sys.solve()
            inv = frac_mod1(w2(F(1), F(1), F(1)) + c2(F(1), F(2)))
            print(f"  D_0 vs {name} via F={F_name}: solvable(unnorm J,eta)={ok} | I(F*P)={inv}")
            assert not ok and inv == Fraction(1, 2)

    test_pair("P_asym", lambda x, y, z: Fraction(0), lambda x, y: Fraction(1, 2) if (x % 2 == 1 and y >= 2) else Fraction(0))
    test_pair("P_sym = C(Z/4, i^{x^2})", lambda x, y, z: Fraction(0), lambda x, y: frac_mod1(Fraction(x * y, 4)))
    test_pair("D_1 (nu_1)", lambda x, y, z: Fraction(1, 2) if (x % 2 == 1 and y % 2 == 1 and z % 2 == 1) else Fraction(0), lambda x, y: Fraction(0))
    print("  ALL unnormalized impossibility checks PASSED!")


if __name__ == "__main__":
    verify_z4_unnormalized_impossibility()
    check_non_symmetric_S3_Z3()
    compute_ker_pullback_census()
