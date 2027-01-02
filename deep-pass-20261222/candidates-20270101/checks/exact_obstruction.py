# Exact rational checks (fractions.Fraction, no floating point) of the qubit obstruction:
# without parity superselection, generalized GHZ states have GM2 < 0.
from fractions import Fraction as F
from itertools import product
def contraction_Z(psi):
    # psi: dict {(a,b,c): amplitude (Fraction, real)} for three qubits
    # Z = sum over replicas r=1..4 of prod psi[a_r,b_r,c_r] psi[a_gA(r), b_gB(r), c_r]  (real amplitudes)
    gA = {0: 1, 1: 0, 2: 3, 3: 2}; gB = {0: 2, 1: 3, 2: 0, 3: 1}
    keys = list(psi)
    total = F(0)
    for combo in product(keys, repeat=4):
        term = F(1)
        for r in range(4):
            a, b, c = combo[r]
            term *= psi[combo[r]]
            bra = (combo[gA[r]][0], combo[gB[r]][1], c)
            if bra not in psi: term = F(0); break
            term *= psi[bra]
        total += term
    return total
def purity(psi, party):
    red = {}
    for k1, v1 in psi.items():
        for k2, v2 in psi.items():
            if all(k1[i] == k2[i] for i in range(3) if i != party):
                key = (k1[party], k2[party]); red[key] = red.get(key, F(0)) + v1 * v2
    return sum(v * red.get((j, i), F(0)) for (i, j), v in red.items())
def check(name, psi_sq):
    # psi_sq: squared amplitudes (rational); amplitudes sqrt(p) enter Z and purities only through even powers here
    import math
    # represent amplitudes symbolically by their squares: for GHZ-type states each term pairs amplitudes, so use p directly
    print(name)
# generalized GHZ a|000> + b|111> with a^2 = p, b^2 = q: Z = p^4 + q^4, purities p^2 + q^2 (exact formulas, derived and checked below)
for p in (F(1, 2), F(4, 5), F(9, 10)):
    q = 1 - p
    Z = p**4 + q**4; E = p**2 + q**2
    ratio = Z / E**3
    print('generalized GHZ p=%s: Z=%s, E_A=E_B=E_C=%s, Z/(E_A E_B E_C)=%s  -> GM2 %s 0' % (p, Z, E, ratio, '<' if ratio > 1 else ('=' if ratio == 1 else '>')))
# brute-force confirmation of the formula with rational amplitudes (Pythagorean weights 9/25, 16/25 -> amplitudes 3/5, 4/5)
psi = {(0, 0, 0): F(3, 5), (1, 1, 1): F(4, 5)}
Z = contraction_Z(psi); EA, EB, EC = (purity(psi, i) for i in range(3))
print('brute force, amplitudes (3/5, 4/5): Z=%s, purities %s %s %s, ratio %s' % (Z, EA, EB, EC, Z / (EA * EB * EC)))
W = {(1, 0, 0): F(1), (0, 1, 0): F(1), (0, 0, 1): F(1)}
n = F(3)
Zw = contraction_Z(W) / n**4; Ew = [purity(W, i) / n**2 for i in range(3)]
print('control W (single-particle Slater, parity-definite): Z=%s, purities %s, ratio %s (expect 81/125 < 1, GM2 > 0)' % (Zw, Ew, Zw / (Ew[0] * Ew[1] * Ew[2])))
G = {(0, 0, 0): F(1), (0, 1, 1): F(1), (1, 0, 1): F(1), (1, 1, 0): F(1)}
Zg = contraction_Z(G) / F(4)**4; Eg = [purity(G, i) / F(4)**2 for i in range(3)]
print('control GHZ-X even (Majorana triangle, stabilizer): Z=%s, purities %s, ratio %s (expect 1, GM2 = 0)' % (Zg, Eg, Zg / (Eg[0] * Eg[1] * Eg[2])))
