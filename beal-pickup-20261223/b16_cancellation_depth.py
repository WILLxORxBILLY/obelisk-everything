"""Cancellation order against forced 3-adic depth (section 46).  A in one class mod 3 (translate: A in 3Z), |A| = n,
3 not dividing n; B's entries outside A's class all in one other class (x = 1 mod 3), N of them.  Equal means up to
order J give n S_j(B) = m S_j(A), and S_j(A) = 0 mod 3^j, so S_j(B) = 0 mod 3^j (entries of B in 3Z contribute 0 mod 3^j
too).  Question: the largest g such that {x_1..x_N = 1 mod 3, sum x^j = 0 mod 3^j for j = 1..J} forces 3^g | N.
Exact: the achievable (N, S_1..S_J) form the lattice spanned by (1, x, .., x^J), x = 1 mod 3, plus the moduli; g is the
3-adic valuation of the gcd of N over lattice points with every S_j = 0 mod 3^j (Hermite normal form, N last).
Compared with the phase readout at a cube root of 1: v(D(w)) = 1 + 2 v3(N) >= J + 1 gives only v3(N) >= ceil(J/2)."""
import sys, math, json
def hnf_last_gcd(gens, mods, K):
    # lattice in Z^(J+1) (coords S_1..S_J, N) spanned by gens and the diagonal moduli; return gcd of N over vectors with S = 0
    dim = len(mods); rows = [list(g) for g in gens] + [[mods[i] if k == i else 0 for k in range(dim)] for i in range(dim)]
    # integer row reduction column by column on the S coordinates; the rows left with S = 0 give the N-gcd
    for col in range(dim - 1):
        piv = [r for r in rows if r[col] != 0]
        rest = [r for r in rows if r[col] == 0]
        while len(piv) > 1:
            piv.sort(key=lambda r: abs(r[col])); p = piv[0]; new = [p]
            for r in piv[1:]:
                q = r[col] // p[col]; r2 = [a - q * b for a, b in zip(r, p)]
                (new if r2[col] != 0 else rest).append(r2)
            piv = new
        rows = rest                       # drop the single pivot row: it has S_col != 0 (cannot be cancelled further)
        rows = [[a % (3 ** 40) if i == dim - 1 else a for i, a in enumerate(r)] for r in rows]
    g = 0
    for r in rows: g = math.gcd(g, r[-1])
    return g
def depth(J, K=None):
    K = K or J + 3
    q = 3 ** K
    xs = [x for x in range(3 ** (J + 1)) if x % 3 == 1]
    gens = [[pow(x, j, 3 ** j) for j in range(1, J + 1)] + [1] for x in xs]
    mods = [3 ** j for j in range(1, J + 1)] + [q]
    g = hnf_last_gcd(gens, mods, K); v = 0
    while g % 3 == 0 and v < K: g //= 3; v += 1
    return v
if __name__ == "__main__":
    out = {}
    for J in range(1, int(sys.argv[1]) + 1 if len(sys.argv) > 1 else 9):
        v = depth(J); out[J] = {"forced v3(N)": v, "phase readout alone": math.ceil(J / 2)}
        print(f"cancellation order J = {J}: moments force 3^{v} | N; the cube-root phase readout alone forces 3^{math.ceil(J / 2)}", flush=True)
    json.dump(out, open("b16_cancellation_depth.json", "w"), indent=1)
