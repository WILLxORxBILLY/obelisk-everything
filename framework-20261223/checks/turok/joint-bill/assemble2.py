"""Assemble an XOR-AND circuit for a 7-input f from a cut of cuts_all.py (hyperplane l, direction a with l(a) = 1, basis of
{l = 0}) and circuits for f0 and D in the 6 basis coordinates z.  Every x is y + t a with t = l(x) and y in {l = 0}; so
f(x) = f0(z(y)) XOR t * D(z(y)), where y = x + l(x) a and z are linear in x.  Checked on all 128 inputs.
Usage: assemble2.py TT CUTS.json INDEX F0CIRC.json DCIRC.json OUT.json"""
import sys, json
from mclib import evaluate
N = 7; par = lambda v: bin(v).count('1') & 1
tt = int(sys.argv[1]); cut = json.load(open(sys.argv[2]))[int(sys.argv[3])]
f0c, dc = json.load(open(sys.argv[4])), json.load(open(sys.argv[5]))
l, a, basis = cut['l'], cut['a'], cut['basis']
def z_of(x):
    y = x ^ (a if par(l & x) else 0)
    for zz in range(64):
        w = 0
        for j in range(6):
            if zz >> j & 1: w ^= basis[j]
        if w == y: return zz
    raise ValueError
zform = [sum(((z_of(1 << i) >> j) & 1) << i for i in range(N)) for j in range(6)]
assert all(z_of(x) == sum((par(zform[j] & x)) << j for j in range(6)) for x in range(1 << N))
def conv(L, off):
    c, zs, gs = L; acc = 0
    for j in zs: acc ^= zform[j]
    return [c, [i for i in range(N) if acc >> i & 1], [g + off for g in gs]]
circ = [(conv(A, 0), conv(B, 0)) for A, B in f0c['circuit']]; o = len(circ)
circ += [(conv(A, o), conv(B, o)) for A, B in dc['circuit']]
circ.append(([0, [i for i in range(N) if l >> i & 1], []], conv(dc['outs'][0], o)))
f0o = conv(f0c['outs'][0], 0); out = [f0o[0], f0o[1], f0o[2] + [len(circ) - 1]]
ok = all(evaluate(N, circ, [out], r) == [(tt >> r) & 1] for r in range(1 << N))
print('gates:', len(circ), '; checked on all 128 inputs:', ok)
json.dump({'tt': str(tt), 'gates': len(circ), 'circuit': circ, 'out': out, 'cut': cut}, open(sys.argv[6], 'w'))
