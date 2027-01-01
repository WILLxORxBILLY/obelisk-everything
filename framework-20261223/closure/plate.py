#!/usr/bin/env python3
"""Writes closure/PLATE-cross.svg from the exact data in cross_sign.py (no randomness). Plate: the 16 cross matrices."""
import itertools
exec(open('cross_sign.py').read().split("# ---------------------------------------------------------------- 1.")[0])
N = 8
def Bf(p, q): return sum(((p >> (2*i)) & 1) * ((q >> (2*i+1)) & 1) + ((p >> (2*i+1)) & 1) * ((q >> (2*i)) & 1) for i in range(N // 2)) % 2
rows = []
for Mbits in range(16):
    M = [[Mbits >> 0 & 1, Mbits >> 1 & 1], [Mbits >> 2 & 1, Mbits >> 3 & 1]]
    C = [[0] * 4 for _ in range(4)]; C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for i in range(2):
        for j in range(2): C[i][2 + j] = C[2 + j][i] = M[i][j]
    U = add(gen(0), gen(1)); V = add(gen(2), gen(3))
    UV, VU = mul(U, V, C, 4), mul(V, U, C, 4)
    lam = 1 if UV == VU else (-1 if UV == scale(VU, -1) else 0)
    # signless register turns: do x+y and z+w commute on the parents? (register form = C over F2)
    def B(p, q): return sum(C[i][j] for i in range(4) for j in range(4) if p >> i & 1 and q >> j & 1) % 2
    def t(p, q): return q ^ p if B(p, q) else q
    reg = all(t(3, t(12, 1 << i)) == t(12, t(3, 1 << i)) for i in range(4))
    rows.append((Mbits, M, lam, reg))
W, H = 760, 470
s = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" font-family="Helvetica,Arial,sans-serif" font-size="12">',
     '<rect width="100%" height="100%" fill="white"/>',
     '<text x="20" y="28" font-size="16" font-weight="bold">Two contacts U = a x + b y and V = c z + d w: the 16 cross matrices</text>',
     '<text x="20" y="48">M = [[x·z, x·w], [y·z, y·w]], 1 = "other". Exact charge-word products (closure/cross_sign.py); all 16 sign choices a, b, c, d agree.</text>']
col = {1: '#2b8a3e', -1: '#1864ab', 0: '#c92a2a'}
for k, (Mbits, M, lam, reg) in enumerate(rows):
    cx, cy = 20 + (k % 8) * 92, 70 + (k // 8) * 150
    s.append(f'<rect x="{cx}" y="{cy}" width="84" height="138" rx="6" fill="{col[lam]}" fill-opacity="0.12" stroke="{col[lam]}"/>')
    for i in range(2):
        for j in range(2):
            s.append(f'<rect x="{cx+16+j*26}" y="{cy+10+i*26}" width="24" height="24" fill="{"#343a40" if M[i][j] else "white"}" stroke="#343a40"/>')
    lab = {1: 'UV = VU', -1: 'UV = −VU', 0: 'no scalar'}[lam]
    s.append(f'<text x="{cx+42}" y="{cy+82}" text-anchor="middle" font-weight="bold" fill="{col[lam]}">{lab}</text>')
    s.append(f'<text x="{cx+42}" y="{cy+100}" text-anchor="middle">M = {Mbits}</text>')
    s.append(f'<text x="{cx+42}" y="{cy+118}" text-anchor="middle" font-size="10">register turns</text>')
    s.append(f'<text x="{cx+42}" y="{cy+131}" text-anchor="middle" font-size="10">{"commute" if reg else "do not commute"}</text>')
y = 385
for t_ in ['Green: silent sides (M all 0), literal sign +1. Blue: common chart (M all 1), literal sign −1. Red: mixed, no scalar relation.',
           'The signless register turns by x + y and z + w act the same in the green and blue cells (ClosureSign.register_blind),',
           'so the sign is not in the turn record. It is in one comparison of retained parents, B(x, z), and in the order of the calls.',
           'Register turns also commute in the mixed cells 3, 5, 6, 9, 10, 12: the signless register is coarser than signed conjugation.']:
    s.append(f'<text x="20" y="{y}">{t_}</text>'); y += 18
s.append('</svg>')
open('PLATE-cross.svg', 'w').write('\n'.join(s) + '\n')
print('PLATE-cross.svg written')
