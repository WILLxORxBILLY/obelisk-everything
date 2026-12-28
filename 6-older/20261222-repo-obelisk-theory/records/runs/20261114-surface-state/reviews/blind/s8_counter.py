"""S8 (iii) Two points at w != 1/2: one explicit complete counterexample (tracker #226)."""
from fractions import Fraction as F
from lib import places
from s7 import lattice_K
from s8 import invariant_in_kernel_dim, class_formula, twopoints_graph_formula
n = 4; P = places(n)
X1 = {(1, 0), (2, 1), (3, 2), (3, 0)}
cls = [0 if x in X1 else 1 for x in P]
tau = [F(1) if c == 0 else F(2) for c in cls]
for w in [F(1, 2), F(1, 3), F(3, 4)]:
    Kc = lattice_K(n, 'T', w)
    print('n=4, paces 1 on %s and 2 elsewhere, w=%s: true dim %d, sum(|X_g|-rank) %d, stated graph formula %d'
          % (sorted(X1), w, invariant_in_kernel_dim(Kc, tau), class_formula(Kc, cls), twopoints_graph_formula(n, P, cls)))
