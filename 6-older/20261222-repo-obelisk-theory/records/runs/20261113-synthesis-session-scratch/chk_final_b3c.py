import sys
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_final_engine import Model
h = float(sys.argv[1]); gam = float(sys.argv[2])
m = Model(6, 9, 1, gamma=gam, mu=1/9)
u, s = m.top_start(gam); mm = 0.0
while True:
    for _ in range(int(20 / h)):
        u, s = m.step(u, s, h); mm += h
    du, ds = m.deriv(u, s)
    res = max(max(abs(v) for v in du) / max(u), max(abs(v) for v in ds))
    if res < 1e-10 or mm > 4000: break
print('h=%g gamma=%g m=%.0f res=%.1e Mcore=%.5f M=%.5f Lambda=%.6f s0=%.5f arr0=%.4g' % (h, gam, mm, res, m.Mcore(u), m.G(u)/m.U(u), m.Lam(u), s[0], m.aux(u,s)[1][0]))
