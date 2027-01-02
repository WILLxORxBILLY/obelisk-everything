"""Assemble an XOR-AND circuit for a 7-input f from a hyperplane cut f(M y) = f0(y') XOR y7 * D(y') and circuits for f0 and
D on the 6 inputs y' = (y0..y5).  y = M^-1 x is linear in x, so each y_j is a parity of x's.  The gates of f0's circuit, then
D's, then one gate y6 AND D are written over x and checked on all 128 inputs.  Usage: assemble.py TT CUTJSON INDEX F0CIRC DCIRC OUT"""
import sys, json
from mclib import synth, evaluate
N = 7
def mv(M, y): return sum(((bin(M[i] & y).count('1') & 1) << i) for i in range(N))
tt = int(sys.argv[1]); cut = json.load(open(sys.argv[2]))[int(sys.argv[3])]; M = cut['M']
f0c = json.load(open(sys.argv[4])); dc = json.load(open(sys.argv[5]))
# M^-1 as rows: y_j = parity(Minv[j] & x)
cols = {}
for x in range(1 << N):
    y = next(y for y in range(1 << N) if mv(M, y) == x) if False else None
inv = {mv(M, y): y for y in range(1 << N)}
Minv = [sum(((inv[1 << i] >> j) & 1) << i for i in range(N)) for j in range(N)]
assert all(mv(Minv, mv(M, y)) == y for y in range(1 << N))
yform = lambda j: [i for i in range(N) if Minv[j] >> i & 1]
def conv(L, off):
    c, xs, gs = L; acc = set()
    for j in xs: acc ^= set(yform(j))
    return [c, sorted(acc), [g + off for g in gs]]
circ = []
for A, B in f0c['circuit']: circ.append((conv(A, 0), conv(B, 0)))
o0 = len(circ)
for A, B in dc['circuit']: circ.append((conv(A, o0), conv(B, o0)))
Dout = conv(dc['outs'][0], o0)
y6 = [0, yform(6), []]
circ.append((y6, Dout))
last = len(circ) - 1
f0out = conv(f0c['outs'][0], 0)
out = [f0out[0], f0out[1], f0out[2] + [last]]
ok = all(evaluate(N, circ, [out], r) == [(tt >> r) & 1] for r in range(1 << N))
print('gates:', len(circ), '; checked on all 128 inputs:', ok)
json.dump({'tt': str(tt), 'gates': len(circ), 'circuit': circ, 'out': out, 'cut': cut}, open(sys.argv[6], 'w'))
