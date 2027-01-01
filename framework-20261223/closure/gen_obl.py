#!/usr/bin/env python3
"""Writes the three .obl files of the closure audit (text only; obelisk-lang decides every judgment).
Parents x, y (one contact) and z, w (the other), x other to y, z other to w. Cross matrix M chosen per file."""
names = ['x', 'y', 'z', 'w']
def write(fname, title, M):
    C = [[0, 1, M[0][0], M[0][1]], [1, 0, M[1][0], M[1][1]], [M[0][0], M[1][0], 0, 1], [M[0][1], M[1][1], 1, 0]]
    vec = {n: 1 << i for i, n in enumerate(names)}          # profiles as sums of the four parents
    def B(p, q): return sum(C[i][j] for i in range(4) for j in range(4) if p >> i & 1 and q >> j & 1) % 2
    def turn(p, q): return q ^ p if B(p, q) else q
    def row(v): return [B(v, vec[n]) for n in names]
    e, f = vec['x'] ^ vec['y'], vec['z'] ^ vec['w']
    E, F = 'turn(x, y)', 'turn(z, w)'          # turn(x, y) = y + x, since x is other to y
    L = [f'# {title}', '# Actors: e = turn(x, y) = x + y and f = turn(z, w) = z + w. Each judgment says a read equals its stated row.',
         'model Cross {', '  port [x, y, z, w]', '  compare = [' + ', '.join('[' + ','.join(map(str, r)) + ']' for r in C) + ']', '}',
         'case all = [x, y, z, w]', 'case cross = [z, w]', 'read none = [0, 0, 0, 0]', 'read none2 = [0, 0]']
    if M[0][0] == M[0][1] == M[1][0] == M[1][1]:
        # constant M: each turn result is a named parent; the judgments name it, so X1 and X2 differ only in M
        items = [('turn(%s, x)' % E, 'y'), ('turn(%s, y)' % E, 'x'), ('turn(%s, z)' % E, 'z'), ('turn(%s, w)' % E, 'w'),
                 ('turn(%s, z)' % F, 'w'), ('turn(%s, x)' % F, 'x'),
                 ('turn(%s, turn(%s, x))' % (E, F), 'y'), ('turn(%s, turn(%s, x))' % (F, E), 'y')]
        for i, (expr, p) in enumerate(items, 1):
            L.append(f'read d{i} = other(compare({expr}, all), compare({p}, all))')
            L.append(f'prove force(none, 0, d{i}, 0)')
    else:
        items = [('turn(%s, z)' % E, turn(e, vec['z'])), ('turn(%s, turn(%s, x))' % (E, F), turn(e, turn(f, vec['x']))),
                 ('turn(%s, turn(%s, x))' % (F, E), turn(f, turn(e, vec['x'])))]
        for i, (expr, v) in enumerate(items, 1):
            L.append(f'read r{i} = [' + ', '.join(map(str, row(v))) + ']')
            L.append(f'read d{i} = other(compare({expr}, all), r{i})')
            L.append(f'prove force(none, 0, d{i}, 0)')
        L.append('read order = other(compare(turn(%s, turn(%s, x)), all), compare(turn(%s, turn(%s, x)), all))' % (E, F, F, E))
        L.append('refute force(none, 0, order, 0)')
    L.append('read c = [' + ', '.join(map(str, [B(vec['x'], vec['z']), B(vec['x'], vec['w'])])) + ']')
    L.append('read dc = other(compare(x, cross), c)')
    L.append('prove force(none2, 0, dc, 0)')
    open(fname, 'w').write('\n'.join(L) + '\n')
write('obl/X1_common.obl', 'X1. Common chart: every cross pair other (M all one). The literal sign of the two contacts is -1.', [[1, 1], [1, 1]])
write('obl/X2_silent.obl', 'X2. Silent sides: no cross pair other (M all zero). The literal sign is +1. Every turn judgment is word for word as in X1; only the matrix and the cross comparison differ.', [[0, 0], [0, 0]])
write('obl/X3_mixed.obl', 'X3. Mixed: only x is other to z. Here the turn by x + y moves z, and the two orders of the turns differ on x (the last judgment is refuted).', [[1, 0], [0, 0]])
