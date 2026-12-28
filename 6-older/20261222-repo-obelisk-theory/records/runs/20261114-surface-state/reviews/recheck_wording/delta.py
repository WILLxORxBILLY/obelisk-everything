"""Own exact check of the explicit pair of Proposition 8 (d = 2). tracker #226 recheck. Polynomials in (r, D) as dicts."""
from fractions import Fraction as Fr
d = {}
def add(a, b, c): d[(a, b)] = d.get((a, b), 0) + Fr(c)
for b, c in ((3, 8), (4, 60), (5, -162), (6, 91)): add(0, b, c)
for b, c in ((1, 24), (2, -216), (3, 396), (4, -195)): add(2, b, c)
for b, c in ((0, 60), (1, -138), (2, 69)): add(4, b, c)
add(6, 0, 3)
def dr(p): return {(a - 1, b): c * a for (a, b), c in p.items() if a}
def dD(p): return {(a, b - 1): c * b for (a, b), c in p.items() if b}
def clean(p): return {k: v for k, v in p.items() if v != 0}
def plus(*ps):
    o = {}
    for s, p in ps:
        for k, v in p.items(): o[k] = o.get(k, 0) + s * v
    return clean(o)
def at_D(p, val):  # D = val (number) -> poly in r
    o = {}
    for (a, b), c in p.items(): o[a] = o.get(a, 0) + c * Fr(val) ** b
    return clean(o)
def at_D_r(p):
    o = {}
    for (a, b), c in p.items(): o[a + b] = o.get(a + b, 0) + c
    return clean(o)
def col_int(p):  # int_{D=r}^{1} p dD -> poly in r
    o = {}
    for (a, b), c in p.items():
        o[a] = o.get(a, 0) + c / (b + 1)
        o[a + b + 1] = o.get(a + b + 1, 0) - c / (b + 1)
    return clean(o)
print("column sums zero:", col_int(d) == {})
print("dD at D=1 zero:", at_D(dD(d), 1) == {})
print("slanted normal (dr - dD at D=r) zero:", at_D_r(plus((1, dr(d)), (-1, dD(d)))) == {})
c = at_D_r(d); print("surface value:", {k: str(v) for k, v in sorted(c.items())}, "(32r^3(1-r)^3 = 32r^3 -96r^4 +96r^5 -32r^6)")
# rate change = 1/2 * int (Laplacian delta), Laplacian in d=2 radial: d_rr + (1/r) d_r + d_DD ; compute r*Lap to stay polynomial
rlap = plus((1, {(a + 1, b): v for (a, b), v in dr(dr(d)).items()}), (1, dr(d)), (1, {(a + 1, b): v for (a, b), v in dD(dD(d)).items()}))
half_r_rate = col_int(rlap)  # = r * (2 * rate difference)
want = {3: Fr(128), 4: Fr(-480), 5: Fr(576), 6: Fr(-224)}  # r * 2 * 16 r^2 (1-r)^2 (4-7r)
print("rate difference = 16 r^2 (1-r)^2 (4-7r):", half_r_rate == want, {k: str(v) for k, v in sorted(half_r_rate.items())})
