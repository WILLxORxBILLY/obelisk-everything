# Scratch (premise review, tracker #226): which pure-removal media keep Two points a state?
import sys
from fractions import Fraction as F
from lattice import places, variables, closing_space, two_points
from exact import nullspace
for w in (F(1,2), F(1,3)):
    for n in range(2, 8):
        V, basis = closing_space(n, two_points(n, w), True)
        ridx = [t for t, v in enumerate(V) if v[0] == 'r']
        kidx = [t for t, v in enumerate(V) if v[0] == 'k']
        # combinations of basis with all rate coordinates zero
        A = [[b[t] for b in basis] for t in ridx]
        cs = nullspace(A, len(basis)) if A else [[F(int(i == j)) for i in range(len(basis))] for j in range(len(basis))]
        pats = []
        for c in cs:
            kap = {V[t][1]: sum(c[m] * basis[m][t] for m in range(len(basis))) for t in kidx}
            pats.append(kap)
        print(f"w={w} n={n}: pure-removal closing media, dimension {len(cs)}")
        for kap in pats:
            print("   ", {x: str(v) for x, v in kap.items() if v != 0})
