import sys
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_readings_model import *

case = sys.argv[1]
n = 6
cfg = {
 'nopull': dict(theta=0.0, which='both', E0=50, tend=5, h=0.04),
 'both10': dict(theta=10.0, which='both', E0=50, tend=5, h=0.01),
 'acr1_5': dict(theta=1.0, which='across', E0=5, tend=20, h=0.04),
 'acr1_50': dict(theta=1.0, which='across', E0=50, tend=20, h=0.04),
 'acr10_50': dict(theta=10.0, which='across', E0=50, tend=1, h=0.01),
 'down10_50': dict(theta=10.0, which='down', E0=50, tend=1, h=0.01),
}[case]
L = Lat(n, 20); L.setM('even')
u = [cfg['E0'] * L.a[q] if L.core[q] else 0.0 for q in range(L.N)]
sig = [0.0] * n
U0 = sum(u); Uc0 = sum(u[q] for q in range(L.N) if L.core[q])
P = dict(join=3, gamma=4.0, mu=0.0, theta=cfg['theta'], which=cfg['which'])
times = [t for t in (0.05, 0.25, 1, 5, 20) if t <= cfg['tend']]
u, sig, out = run(L, u, sig, P, cfg['tend'] * 36, cfg['h'], report=[t * 36 for t in times])
for (m, me) in out:
    print(case, 't', m / 36, 'inside', round(me['Uc'] / Uc0, 4), 'Mc', round(me['Mc'], 4), 'U/U0', me['U'] / U0)
print(case, 'frac at (0,0)', u[L.idx[(0, 0)]] / U0, 'stores', [round(x, 3) for x in sig])
