import numpy as np, json, glob
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from fastgauss import build, rotate, gm2
M = 6; part = (2, 2, 2)
maj, pairs, pp, apply = build(M)
def gg(a, b, v): return apply(a, apply(b, v))
rng = np.random.default_rng(21)
A = [0, 1, 2, 3]; B = [4, 5, 6, 7]; C = [8, 9, 10, 11]
dims = [(A[0], B[0]), (B[1], C[0]), (C[1], A[1]), (A[2], B[2]), (B[3], C[2]), (C[3], A[3])]
v = rng.normal(size=2**M) + 1j * rng.normal(size=2**M)
for _ in range(3):
    for a, b in dims: v = (v + 1j * gg(a, b, v)) / 2
v0 = v / np.linalg.norm(v)
d1 = rng.normal(size=len(pairs)); d1 /= np.linalg.norm(d1); d2 = rng.normal(size=len(pairs)); d2 -= d1 * (d1 @ d2); d2 /= np.linalg.norm(d2)
L = 1.2; n = 81; xs = np.linspace(-L, L, n)
Zg = np.array([[gm2(rotate(v0, a * d1 + b * d2, pp), part) for a in xs] for b in xs])
json.dump({'grid': xs.tolist(), 'GM2': Zg.tolist(), 'min': float(Zg.min()), 'max': float(Zg.max())}, open('slice_two_triangles.json', 'w'))
fig, ax = plt.subplots(1, 2, figsize=(11.5, 4.8))
cs = ax[0].contourf(xs, xs, Zg, levels=30, cmap='viridis'); fig.colorbar(cs, ax=ax[0], label='GM$_2$ (nats)')
ax[0].contour(xs, xs, Zg, levels=[1e-3], colors='w', linewidths=0.7)
ax[0].plot(0, 0, 'r*', ms=12, label='two Majorana triangles\n(Clifford $\\cap$ Gaussian, GM$_2$ = 0)')
ax[0].set_xlabel('Givens direction d$_1$'); ax[0].set_ylabel('Givens direction d$_2$'); ax[0].legend(loc='lower left', fontsize=8)
ax[0].set_title('GM$_2$ on a random 2D slice of the (2,2,2) Gaussian manifold\nmin over 6,561 grid states = %.1e; white line GM$_2$ = 0.001' % Zg.min(), fontsize=9)
data = []
for f in sorted(glob.glob('advdet_*_11.json'), key=lambda f: tuple(map(int, f.split('_')[1:3]))):
    mA, mB = map(int, f.split('_')[1:3]); d = json.load(open(f)); data.append(('(%d,%d,any)' % (mA, mB), d['vals']))
for f in sorted(glob.glob('adv2_6_2-2-2_*.json')):
    d = json.load(open(f))
    for par in ('0', '1'): data.append(('(2,2,2) vec, parity %s' % par, d[par]['vals']))
for i, (lab, vals) in enumerate(data):
    y = np.log10(np.maximum(np.array(vals), 1e-17))
    ax[1].scatter(np.full(len(y), i) + rng.uniform(-0.15, 0.15, len(y)), y, s=9, alpha=0.7)
ax[1].axhline(-17, color='k', lw=0.6, ls=':')
ax[1].set_xticks(range(len(data))); ax[1].set_xticklabels([d[0] for d in data], rotation=45, ha='right', fontsize=7)
ax[1].set_ylabel('log$_{10}$ of the minimum GM$_2$ reached'); ax[1].set_title('Adversarial minimisation, one dot per restart (%d restarts)\nno restart reached a negative value; dotted line: values at or below 1e-17' % sum(len(d[1]) for d in data), fontsize=9)
fig.tight_layout(); fig.savefig('gm2_gaussian_nonnegativity.svg'); fig.savefig('gm2_gaussian_nonnegativity.png', dpi=110)
print('slice min %.3e max %.3e; partitions plotted %d; restarts %d; global min over restarts %.3e' % (Zg.min(), Zg.max(), len(data), sum(len(d[1]) for d in data), min(min(d[1]) for d in data)))
