"""The bare process's reach is a population closed under positive thirds; Zoom/Classification.md
(3-studies/otherness/Otherness-Actuality/Zoom/) lists the connected ones: full nonzero, edges on d+1 or d+2 marks,
and the two quadratic value-one sets. For each family at ranks 4 and 6, check: closed (connectedness is printed,
not required: the six-point set at rank 4 is not connected); one item per member stays uniform for three rounds; and
the single-reading share a member sees. The coincidences between families are taken from the classification. Own code, Python 3, exact."""
from fractions import Fraction as Fr
from itertools import combinations
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
def Bpair(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return B
def q_plus(k):
    return lambda x: sum(((x >> 2 * i) & 1) & ((x >> 2 * i + 1) & 1) for i in range(k)) & 1
def q_minus(k):
    qp = q_plus(k)
    return lambda x: (qp(x) + (x & 1) + ((x >> 1) & 1)) & 1
def edges(M):   # pairs of M marks; comparison = parity of the intersection
    S = [(1 << i) | (1 << j) for i, j in combinations(range(M), 2)]
    return S, (lambda u, v: bin(u & v).count('1') & 1)
def family_list():
    out = []
    for k in (2, 3):
        d = 2 * k; B = Bpair(k); V = range(1, 2 ** d)
        out.append(('rank %d, full nonzero' % d, [x for x in V], B))
        out.append(('rank %d, quadratic plus value-one' % d, [x for x in V if q_plus(k)(x)], B))
        out.append(('rank %d, quadratic minus value-one' % d, [x for x in V if q_minus(k)(x)], B))
        S, Be = edges(d + 1); out.append(('rank %d, edges on %d marks' % (d, d + 1), S, Be))
        S, Be = edges(d + 2); out.append(('rank %d, edges on %d marks' % (d, d + 2), S, Be))
    return out
def connected(S, B):
    seen = {S[0]}; st = [S[0]]
    while st:
        u = st.pop()
        for v in S:
            if v not in seen and B(u, v): seen.add(v); st.append(v)
    return len(seen) == len(S)
for name, S, B in family_list():
    Sset = set(S)
    closed = all((u ^ v) in Sset for u in S for v in S if B(u, v))
    conn = connected(S, B)
    shares = {Fr(sum(B(p, w) for w in S), len(S)) for p in S}
    # bare process from one item per member, three rounds: counts stay equal across members
    prev = {w: 0 for w in S}; cur = {w: 1 for w in S}; uni = True
    for r in range(3):
        nxt = dict(cur)
        for u in S:
            for v in S:
                if B(u, v): nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt; uni &= len(set(cur.values())) == 1
    status = 'closed' if closed else 'NOT closed'
    status += ', connected' if conn else ', not connected'
    check(' %-36s %3d members, %s; uniform under the process: %s; a member reads 1 on %s of them'
          % (name, len(S), status, uni, '/'.join(str(s) for s in sorted(shares))), closed and uni and len(shares) == 1)
print('ALL PASS' if ok else 'SOME FAIL')
