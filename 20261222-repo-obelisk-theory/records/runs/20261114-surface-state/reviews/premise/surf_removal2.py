# Scratch (premise review, tracker #226): in the n<=5 extra solutions of S1b, does a surface place
# lose more than the places off the surface? Print one extra member's removal pattern and rates sign.
from fractions import Fraction as F
from lattice import places, variables, closing_space, two_points
from exact import rank
for n in range(2, 7):
    w = F(1, 2)
    V, basis = closing_space(n, two_points(n, w), True)
    kidx = [t for t, v in enumerate(V) if v[0] == 'k']
    # rank of the removal coordinates over the closing space, and of the differences surface - offsurface
    K = [[b[t] for t in kidx] for b in basis]
    surf = [m for m, t in enumerate(kidx) if V[t][1][0] == V[t][1][1]]
    print(f"n={n}: closing dim {len(basis)}; removal patterns span rank {rank(K, len(kidx))}")
    for b in basis:
        kap = {V[t][1]: b[t] for t in kidx}
        if len(set(kap.values())) > 1:
            print("   nonuniform removal member:", {str(x): str(v) for x, v in kap.items() if v != 0})
            break
