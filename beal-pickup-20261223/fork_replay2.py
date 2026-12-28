"""Fork session: replays of results whose exact settings are in the Fork supplements."""
from itertools import product, combinations
from fractions import Fraction as Fr
from math import sqrt, log2, comb
import sys

H2 = lambda p: 0.0 if p in (0, 1) else -p * log2(p) - (1 - p) * log2(1 - p)

print("== Network theorem (S13 G01204): one binary question, fixed contact graph, each node forced 0, forced 1 or free;")
print("   a forced node gives its answer to an adjacent free node; unique terminal profile iff no connected region of")
print("   initially free nodes touches both a forced 0 and a forced 1.")
def terminals(n, edges, start):
    adj = {i: set() for i in range(n)}
    for i, j in edges: adj[i].add(j); adj[j].add(i)
    seen = set(); stack = [start]; ends = set()
    while stack:
        s = stack.pop()
        if s in seen: continue
        seen.add(s); moves = False
        for v in range(n):
            if s[v] == 2:
                for u in adj[v]:
                    if s[u] != 2:
                        t = list(s); t[v] = s[u]; stack.append(tuple(t)); moves = True
        if not moves: ends.add(s)
    return ends
def condition(n, edges, start):
    adj = {i: set() for i in range(n)}
    for i, j in edges: adj[i].add(j); adj[j].add(i)
    seen = set()
    for v in range(n):
        if start[v] != 2 or v in seen: continue
        comp = set(); stack = [v]
        while stack:
            u = stack.pop()
            if u in comp: continue
            comp.add(u); stack += [w for w in adj[u] if start[w] == 2]
        seen |= comp
        touch = {start[w] for u in comp for w in adj[u] if start[w] != 2}
        if touch == {0, 1}: return False
    return True
record = {1: (3, 3), 2: (18, 18), 3: (216, 204), 4: (5184, 4224), 5: (248832, 158832)}
tc = tu = 0; agree = True
for n in range(1, 6):
    pairs = list(combinations(range(n), 2)); cnt = uni = 0
    for mask in range(1 << len(pairs)):
        edges = [p for k, p in enumerate(pairs) if (mask >> k) & 1]
        for start in product((0, 1, 2), repeat=n):
            cnt += 1
            u = len(terminals(n, edges, start)) == 1
            agree &= u == condition(n, edges, start); uni += u
    tc += cnt; tu += uni
    print(f" n={n}: configurations {cnt} (record {record[n][0]}), unique terminal {uni} (record {record[n][1]})")
print(f" total {tc} (record 254,253), unique {tu} (record 163,281); boundary condition agrees with exhaustive exploration: {agree}")

print("\n== Fusion theorem (S13, written): f(a,h), g(b,h), h essential to both; a nonconstant distinction phi(f, g) that does")
print("   not change with h is f + g + c.  Exhaustive: one private bit each, shared h of 1 or 2 bits, every f, g, phi.")
ok = True; tested = 0
for hb in (1, 2):
    H = list(product((0, 1), repeat=hb)); dom = [(a, h) for a in (0, 1) for h in H]
    funcs = list(product((0, 1), repeat=len(dom)))
    def ess_h(f):
        return any(f[dom.index((a, h))] != f[dom.index((a, h2))] for a in (0, 1) for h in H for h2 in H)
    fs = [f for f in funcs if ess_h(f)]
    for f in fs:
        for g in fs:
            for phi in product((0, 1), repeat=4):
                vals = {}
                indep = True
                for a in (0, 1):
                    for b in (0, 1):
                        outs = {phi[2 * f[dom.index((a, h))] + g[dom.index((b, h))]] for h in H}
                        if len(outs) > 1: indep = False
                        vals[(a, b)] = outs.pop() if len(outs) == 1 else None
                if not indep or len(set(vals.values())) < 2: continue
                tested += 1
                ok &= phi in ((0, 1, 1, 0), (1, 0, 0, 1))
print(f" {tested} (f, g, phi) with a nonconstant h-free result: every phi is XOR or its complement: {ok}")
f = lambda a, b, c, d: 1 ^ a ^ (b & c); g = lambda a, b, c, d: (b & c) ^ d
print(f" example f = 1+a+bc, g = bc+d: f+g+1 = a+d everywhere: {all((f(*x) ^ g(*x) ^ 1) == (x[0] ^ x[3]) for x in product((0,1), repeat=4))}; "
      f"with OR the fused value is constant in a, d? {len({(1 ^ x[0] ^ (x[1] | x[2])) ^ ((x[1] | x[2]) ^ x[3]) ^ (x[0] ^ x[3]) for x in product((0,1), repeat=4)}) == 1}")

print("\n== One crossing (6:48, EXC): r^2 - d^2 = (3/64) r^4, so 64 d^2 >= 61 r^2; max conditional entropy")
U = 3 / 64
print(f" H(Y|R) <= g(sqrt(1-U)) = H2((1 - sqrt(61)/8)/2) = {H2((1 - sqrt(61) / 8) / 2):.10f} (record 0.0928819774)")

print("\n== Symmetric frame (6:00): d^2 - X^2 - Z^2 = 3(ab+bc+ca), X = (2a-b-c)/2, Z = sqrt3 (c-b)/2, d = a+b+c")
ok = True
for a, b, c in product(range(-4, 5), repeat=3):
    d = a + b + c; X2 = Fr((2*a - b - c) ** 2, 4); Z2 = Fr(3 * (c - b) ** 2, 4)
    ok &= d * d - X2 - Z2 == 3 * (a*b + b*c + c*a)
print(f" 729 integer triples, exact: {ok}")

print("\n== Rational unit vectors (5:27): a reduced rational unit vector has an odd denominator and exactly one odd numerator,")
print("   so a zero sum of such vectors needs an even number of them")
pts = set(); ok = True
for N in range(1, 400, 2):
    for x in range(-N, N + 1):
        z2 = N * N - x * x; z = int(round(sqrt(z2)))
        if z * z == z2:
            for zz in {z, -z}:
                g = __import__('math').gcd(__import__('math').gcd(abs(x), abs(zz)), N)
                pts.add((x // g, zz // g, N // g))
for x, z, N in pts:
    ok &= N % 2 == 1 and (x % 2) + (z % 2) == 1
print(f" {len(pts)} reduced rational points with denominator below 400: {ok}")

print("\n== Antipodal pair (BND G00603): H(Y|X) = H2(h/2) at h = 0, .25, .5, .75, 1 (record 0, .5436, .8113, .9544, 1)")
print("  ", [round(H2(h / 2), 4) for h in (0, .25, .5, .75, 1)])

print("\n== Worked example (EXC): A, B fair, Y = A + B")
for name, R in (("retain A", lambda a, b: a), ("retain A + B", lambda a, b: a ^ b)):
    cases = list(product((0, 1), repeat=2)); fib = {}
    for a, b in cases: fib.setdefault(R(a, b), []).append(1 - 2 * (a ^ b))
    mean = Fr(sum(1 - 2 * (a ^ b) for a, b in cases), 4)
    Uv = sum(Fr(len(v), 4) * (1 - Fr(sum(v), len(v)) ** 2) for v in fib.values())
    V = sum(Fr(len(v), 4) * Fr(sum(v), len(v)) ** 2 for v in fib.values()) - mean ** 2
    Hc = sum(len(v) / 4 * H2((1 + sum(v) / len(v)) / 2) for v in fib.values())
    print(f" {name}: d = {abs(mean)}, U = {Uv}, V = {V}, H(Y|R) = {Hc}")

print("\n== Descent census (0130, 1:37): all 65,536 functions on GF(2)^4; record: no qualifying turn 28,520, unique 23,520, multiple 13,496")
m = 2; N = 16
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = [[x ^ (a if Bf(a, x) else 0) for x in range(N)] for a in range(N)]
from collections import Counter
variants = {
    "answer-preserving nontrivial turn (f o T_a = f, T_a not the identity on V/K_f)": None,
    "answer-preserving turn T_a, a not 0 and a not in K_f": None,
    "answer-preserving turn T_a, a not 0": None,
}
res = {k: Counter() for k in variants}
for fbits in range(1 << N):
    f = [(fbits >> x) & 1 for x in range(N)]
    K = [k for k in range(N) if all(f[x ^ k] == f[x] for x in range(N))]
    pres = [a for a in range(1, N) if all(f[T[a][x]] == f[x] for x in range(N))]
    Kset = set(K)
    nontriv = [a for a in pres if not all((T[a][x] ^ x) in Kset for x in range(N))]
    q1 = nontriv; q2 = [a for a in pres if a not in Kset]; q3 = pres
    for name, q in zip(variants, (q1, q2, q3)):
        res[name][min(len(q), 2)] += 1
for name, c in res.items():
    print(f" {name}: none {c[0]}, unique {c[1]}, multiple {c[2]}")

print("\n== Crossing for a positive pair (S13 G01206): c = a + x, T_a(x) = T_x(a) = c, T_a T_x != T_x T_a, T_a T_x = T_c T_a = T_x T_c")
ok = True; npos = 0
for mm in (1, 2, 3):
    NN = 1 << (2 * mm)
    def B_(x, y):
        s = 0
        for i in range(mm): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    Tm = lambda a: [x ^ (a if B_(a, x) else 0) for x in range(NN)]
    comp = lambda p, q: [p[q[x]] for x in range(NN)]
    for a in range(1, NN):
        for x in range(1, NN):
            if not B_(a, x): continue
            npos += 1; c = a ^ x; Ta, Tx, Tc = Tm(a), Tm(x), Tm(c)
            ok &= Ta[x] == c and Tx[a] == c and comp(Ta, Tx) != comp(Tx, Ta) and comp(Ta, Tx) == comp(Tc, Ta) == comp(Tx, Tc)
print(f" every positive pair in dimensions 2, 4, 6 ({npos} pairs): {ok}")
