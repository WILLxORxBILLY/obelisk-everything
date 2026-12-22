import sys
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV
mm, mv, rank = EV.mm, EV.mv, EV.rank
def fine_pooled(h):
    Q = [[F(0)]*len(h.sites) for _ in range(h.n)]
    for a, s in enumerate(h.sites): Q[h.y[s]][a] += F(1, 2); Q[h.x[s]][a] += F(1, 2)
    return Q
for n in (4, 8):
    for mk in (H.FlatMeridian, H.MonotoneNull, H.Cone3D):
        h = mk(n); Q = fine_pooled(h)
        L0 = EV.generator(h, F(0), transport=bool(h.links)); L1 = [[a-b for a, b in zip(r1, r0)] for r1, r0 in zip(EV.generator(h, F(1), transport=bool(h.links)), L0)]
        d = [a-b for a, b in zip(EV.prepare(h, EV.PREP_I), EV.prepare(h, EV.PREP_II))]
        print(n, h.name, "| fine Q d == 0:", not any(mv(Q, d)), "| Q L1 == 0:", not any(any(r) for r in mm(Q, L1)),
              "| fine reading closed under L0 (rank[Q;QL0]==rank Q):", rank(Q + mm(Q, L0)) == rank(Q))
# what the gate actually tests: four values of g. A degree-k polynomial in g cannot be pinned by four points:
h = H.FlatMeridian(4); print("FlatMeridian n=4 sites:", len(h.sites), "-> Q L(g)^k d is tested up to k =", len(h.sites)-1, "at 4 values of g")
