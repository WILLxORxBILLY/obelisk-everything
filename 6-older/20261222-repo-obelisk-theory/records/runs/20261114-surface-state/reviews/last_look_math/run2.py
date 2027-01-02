"""tracker #226. Item 1(i): S15's named rates vanish for every closing medium with removal (n=5);
item 3: count A (row and column sums of each side, surface with the outside), direction of crossing (n=5)."""
from fractions import Fraction as Fr
from board import *
n = 5
# a pace constant on a proper subset of a component also breaks closure
comps, K, C = components(n, 'E')
tau = {x: Fr(1) for x in C}
for x in C:
    if x[0] > x[1] and x[1] == 0: tau[x] = Fr(2)
print('E, n=5, paces 2 on outside cells with j=0, 1 elsewhere: closed =', closes_no_trade(K, C, tau))
def alive(V, B): return {V[t] for t in range(len(V)) if any(b[t] != 0 for b in B)}
for name in 'DEF':
    V, B = closing_media_with_removal(n, name)
    al = {(v[1], v[2]) for v in alive(V, B) if v[0] == 'r'}
    if name in 'DE': named = {l for l in links(n) if side(l[1]) == 'S'}
    else: named = {l for l in links(n) if {side(l[0]), side(l[1])} == {'S', 'I'}}
    print(f'{name}: closing space with removal dim {len(B)}; named rates {len(named)}; named rates alive: {sorted(named & al)}')
V, B = closing_media_with_removal(n, 'A')
al = {(v[1], v[2]) for v in alive(V, B) if v[0] == 'r'}
print('A: dim', len(B))
print('  alive rates surface->inside:', sorted(l for l in al if side(l[0]) == 'S' and side(l[1]) == 'I'))
print('  alive rates inside->surface:', sorted(l for l in al if side(l[0]) == 'I' and side(l[1]) == 'S'))
print('  alive rates outside->surface:', sorted(l for l in al if side(l[0]) == 'O' and side(l[1]) == 'S'))
def reach(src):
    seen = set(src); st = list(src)
    while st:
        x = st.pop()
        for (a, b) in al:
            if a == x and b not in seen: seen.add(b); st.append(b)
    return seen
O = [x for x in cells(n) if side(x) == 'O']; I = [x for x in cells(n) if side(x) == 'I']
print('  from strict outside, some inside cell reachable by alive rates:', any(side(y) == 'I' for y in reach(O)))
print('  from inside, some strict-outside cell reachable:', any(side(y) == 'O' for y in reach(I)))
