from fractions import Fraction as Fr
law = lambda j, m: {j - 1: 1 - Fr(1, 2**j), j: (Fr(1, 2**j) + Fr(1, 2**m)) / 2, j + 1: (Fr(1, 2**j) - Fr(1, 2**m)) / 2}
def matrix(m):
    P = [[Fr(0)] * (m + 1) for _ in range(m + 1)]
    for j in range(m + 1):
        for k, p in law(j, m).items():
            if 0 <= k <= m: P[j][k] += p
    return P
def Fcoef(m):
    c = [Fr(1)]
    for r in range(1, m + 1):
        c = [(c[i] if i < len(c) else 0) * 2**r + (c[i - 1] if i else 0) for i in range(len(c) + 1)]
    tot = sum(c); return [x / tot for x in c]
def dist_after(m, t, start):
    P = matrix(m); d = [Fr(0)] * (m + 1); d[start] = Fr(1); out = {}
    for s in range(t + 1):
        out[s] = d
        d = [sum(d[j] * P[j][k] for j in range(m + 1)) for k in range(m + 1)]
    return out
tv = lambda a, b: sum(abs(x - y) for x, y in zip(a, b)) / 2
for m in range(1, 13):
    pi = Fcoef(m)
    D = dist_after(m, 2 * m + 1, m)
    vals = {t: float(tv(D[t], pi)) for t in range(max(2 * m - 3, 0), 2 * m + 2)}
    mix = [Fr(1, 6) * x + Fr(1, 2) * y + Fr(1, 3) * z for x, y, z in zip(D[max(2 * m - 2, 0)], D[2 * m - 1], D[2 * m])]
    print(m, {t: f"{v:.3e}" for t, v in vals.items()}, "mix", f"{float(tv(mix, pi)):.3e}", "2^-m", f"{2.0**-m:.1e}", "4^-m", f"{4.0**-m:.1e}")
print("--- start J0 = 0 and worst start")
for m in range(1, 13):
    pi = Fcoef(m)
    res = {}
    for start in range(m + 1):
        D = dist_after(m, 2 * m, start)
        a, b = tv(D[2 * m - 1], pi), tv(D[2 * m], pi)
        mix = [Fr(1, 6) * x + Fr(1, 2) * y + Fr(1, 3) * z for x, y, z in zip(D[max(2 * m - 2, 0)], D[2 * m - 1], D[2 * m])]
        res[start] = (a, b, tv(mix, pi))
    w = [max(r[i] for r in res.values()) for i in range(3)]
    z = res[0]
    print(m, "J0=0:", f"{float(z[0]):.3e} {float(z[1]):.3e} mix {float(z[2]):.3e}", "| worst:", " ".join(f"{float(x):.3e}" for x in w), "| m4^-m", f"{m*4.0**-m:.1e}")
