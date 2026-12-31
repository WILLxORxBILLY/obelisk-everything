import json, re, random, sys, math
from fractions import Fraction as Fr
D = '/home/user/obelisk-everything/beal-pickup-20261223/'
def check(A, B): return all(7 * sum(b**j for b in B) == len(B) * sum(a**j for a in A) for j in range(1, 7))
pairs = [(d['A'], d['B']) for d in json.load(open(D + 'b16_highs_found.json'))]
for f in ['lean/B16SevenFinal.lean', 'lean/Collision37.lean']:
    s = open(D + f).read(); defs = dict(re.findall(r'def (\w+) : List Int := (\[[^\]]*\])', s))
    for k, v in defs.items():
        if k.startswith('A') and 'B' + k[1:] in defs: pairs.append((json.loads(v), json.loads(defs['B' + k[1:]])))
pairs = [(A, B) for A, B in pairs if len(A) == 7 and check(A, B) and 6 < 47 - len(B) <= 16]
def newton_poly(p):
    e = [Fr(1)]
    for k in range(1, 7): e.append(sum((-1)**(i - 1) * e[k - i] * p[i] for i in range(1, k + 1)) / k)
    return [(-1)**k * e[k] for k in range(7)]
def vp_int(n, p):
    if n == 0: return 10**9
    v = 0
    while n % p == 0: n //= p; v += 1
    return v
def int_poly(c, p):
    """scale x = y/p^s so all coefficients are p-integral, then clear the remaining denominators (units at p)."""
    s = 0
    while True:
        cs = [ci * Fr(p)**(s * (6 - i)) for i, ci in enumerate(c)]
        if all(x.denominator % p for x in cs): break
        s += 1
    L = 1
    for x in cs: L = L * x.denominator // math.gcd(L, x.denominator)
    return [int(x * L) for x in cs], s
def ev(F, x): 
    r = 0
    for a in F: r = r * x + a
    return r
def dF(F): return [a * (6 - i) for i, a in enumerate(F[:-1])]
def roots(F, p, maxk=40):
    """certified distinct roots of F in Z_p: (residue r, k) with v(F(r)) > 2 v(F'(r)), v(F'(r)) < k"""
    G = dF(F); found = []
    stack = [(r, 1) for r in range(p) if ev(F, r) % p == 0]
    while stack:
        r, k = stack.pop()
        vf, vg = vp_int(ev(F, r), p), vp_int(ev(G, r), p)
        if vg < k and vf > 2 * vg:
            found.append((r, vg)); continue
        if k >= maxk: return None
        for t in range(p):
            r2 = r + t * p**k
            if vp_int(ev(F, r2), p) >= k + 1: stack.append((r2, k + 1))
    return found
random.seed(1)
results = {}
for A, B1 in pairs:
    m1 = len(B1); m2 = 47 - m1; nfree = m2 - 6
    target = [None] + [Fr(m2, 7) * sum(a**j for a in A) for j in range(1, 7)]
    for p in (2, 3, 5):
        if (str(A), p) in results: continue
        for trial in range(20000):
            free = [random.randint(-60, 100) for _ in range(nfree)]
            pw = [None] + [target[j] - sum(x**j for x in free) for j in range(1, 7)]
            F, s = int_poly(newton_poly(pw), p)
            rt = roots(F, p)
            if rt is not None and len(rt) == 6:
                results[(str(A), p)] = (m1, free, s, rt)
                print(f"A={A} m1={m1} p={p}: trial {trial}: free {free}; 6 distinct certified roots of the scaled polynomial (x = y/{p}^{s}): {rt}", flush=True)
                break
        else:
            print(f"A={A} m1={m1} p={p}: none in 20000 trials", flush=True)
