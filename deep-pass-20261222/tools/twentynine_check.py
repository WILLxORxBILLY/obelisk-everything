"""Rebuild the 29-class study (3-studies/otherness/gamma-necessity-01a2913b/Report.md) from its own tables and
check its counts. Own code; runs nothing from the collection. Model, as the report states it: 8 bits B C E F G H
I J; legal(i,s) iff bit i of s is set and exactly one bit of s & L_i is set; next(i,s) = s XOR M_i.
Continuation: keep only states that admit an endless path (greatest fixed point).
Identity: a record is a partition such that each class has one send, legal at every member, whose successors all
fall in one class (the record makes the same named send and fixes its own next record)."""
WIR = {0: ([76, 84, 59, 181, 110, 156, 147, 104], [0, 0, 35, 161, 98, 128, 131, 0]),
       1: ([206, 213, 35, 161, 98, 156, 147, 107], [76, 84, 0, 0, 0, 28, 16, 104])}
pc = lambda x: bin(x).count('1')
def run(w):
    M, L = WIR[w]
    legal = lambda i, s: (s >> i) & 1 and pc(s & L[i]) == 1
    alive = set(range(256))
    while True:
        keep = {s for s in alive if any(legal(i, s) and (s ^ M[i]) in alive for i in range(8))}
        if keep == alive: break
        alive = keep
    E = {s: [(i, s ^ M[i]) for i in range(8) if legal(i, s) and (s ^ M[i]) in alive] for s in alive}
    nedges = sum(len(v) for v in E.values())
    deg = sorted(len(v) for v in E.values())
    outdeg = {d: deg.count(d) for d in set(deg)}
    S = sorted(alive)
    K = {(x, y) for x in S for y in S}
    counts = [len(K)]
    while True:
        snd = {s: {i: t for i, t in E[s]} for s in S}
        K2 = {(x, y) for (x, y) in K if any(i in snd[y] and (snd[x][i], snd[y][i]) in K for i in snd[x])}
        K2 = {(x, y) for x in S for y in S if any(i in snd[y] and (snd[x][i], snd[y][i]) in K for i in snd[x])}
        counts.append(len(K2))
        if K2 == K: break
        K = K2
    rows = {x: frozenset(y for y in S if (x, y) in K) for x in S}
    classes = set(rows.values())
    # rows agree whenever they overlap -> an equivalence relation
    equiv = all(rows[x] == rows[y] for x in S for y in rows[x])
    cls_of = {x: rows[x] for x in S}
    single = 0; fibre_ok = True
    for c in classes:
        common = [i for i in range(8) if all(i in {j for j, _ in E[x]} for x in c)]
        good = [i for i in common if len({cls_of[dict(E[x])[i]] for x in c}) == 1]
        fibre_ok &= bool(good)
        single += (len(good) == 1)
    # recurrence: states on a cycle of the continuing graph, grouped by strong components
    reach = {s: set() for s in S}
    for s in S:
        st = [t for _, t in E[s]]
        while st:
            u = st.pop()
            if u not in reach[s]:
                reach[s].add(u); st += [t for _, t in E[u]]
    rec = [s for s in S if s in reach[s]]
    comps = {frozenset(t for t in rec if t in reach[s] and s in reach[t]) for s in rec}
    shapes = sorted((len(c), sum(len([1 for _, t in E[s] if t in c]) for s in c)) for c in comps)
    return dict(alive=len(alive), edges=nedges, outdeg=outdeg, counts=counts, classes=len(classes), equiv=equiv,
                fibre_ok=fibre_ok, single=single, recurrent=len(rec), comps=shapes)
ok = True
for w in (0, 1):
    r = run(w)
    print('wiring', w, r)
    ok &= r['alive'] == 97 and r['edges'] == 119 and r['outdeg'] == {1: 79, 2: 14, 3: 4}
    ok &= r['counts'] == [9409, 2815, 981, 777, 765, 761, 761] and r['classes'] == 29 and r['equiv'] and r['fibre_ok']
print(('PASS' if ok else 'FAIL') + ' report counts reproduced: 97 states, 119 edges, 79/14/4 sends, pairs 9409->...->761, 29 classes, whole-fibre test')

# On each recurring four-cycle: which senders, and what does a single state bit show along it?
names = 'BCEFGHIJ'
ok2 = True
for w in (0, 1):
    M, L = WIR[w]
    legal = lambda i, s: (s >> i) & 1 and pc(s & L[i]) == 1
    alive = set(range(256))
    while True:
        keep = {s for s in alive if any(legal(i, s) and (s ^ M[i]) in alive for i in range(8))}
        if keep == alive: break
        alive = keep
    E = {s: [(i, s ^ M[i]) for i in range(8) if legal(i, s) and (s ^ M[i]) in alive] for s in alive}
    seen = set(); report = []
    for s0 in sorted(alive):
        # follow the cycle if s0 lies on one (recurrent states have exactly one continuing edge inside their cycle)
        path = [s0]; senders = []
        cur = s0
        for _ in range(4):
            nxt = [(i, t) for i, t in E[cur]]
            if len(nxt) != 1: break
            i, t = nxt[0]; senders.append(names[i]); cur = t; path.append(t)
        if len(path) == 5 and path[4] == s0 and len(set(path[:4])) == 4 and frozenset(path[:4]) not in seen:
            seen.add(frozenset(path[:4]))
            # bits flipped by exactly one of the two senders read a rotation of 0011 (runs of exactly two);
            # bits flipped by both read 0101 (they alternate every step); a pair of one-sender bits, one per
            # sender, goes round all four values: the quarter turn of round 1.
            a, b = names.index(senders[0]), names.index(senders[1])
            only = [bit for bit in range(8) if ((M[a] >> bit) & 1) != ((M[b] >> bit) & 1)]
            both = [bit for bit in range(8) if (M[a] >> bit) & 1 and (M[b] >> bit) & 1]
            rot = {'0011', '0110', '1100', '1001'}
            w1 = {''.join(str((p >> bit) & 1) for p in path[:4]) for bit in only}
            w2 = {''.join(str((p >> bit) & 1) for p in path[:4]) for bit in both}
            ok2 &= w1 <= rot and w2 <= {'0101', '1010'} and senders[0] == senders[2] and senders[1] == senders[3] and senders[0] != senders[1]
            ha = [bit for bit in only if (M[a] >> bit) & 1]; hb = [bit for bit in only if (M[b] >> bit) & 1]
            if ha and hb:
                pairs = {((p >> ha[0]) & 1, (p >> hb[0]) & 1) for p in path[:4]}
                ok2 &= len(pairs) == 4
            else:
                ok2 = False
            words = (sorted(w1), sorted(w2))
            report.append((''.join(senders), words))
    print('wiring', w, 'recurring cycles found:', len(report), report[:8])
    ok2 &= len(report) == 8
print(('PASS' if ok2 else 'FAIL') + ' every recurring cycle alternates two senders; bits that one sender flips read 0011 (runs of exactly two), bits both flip read 0101, and a pair of one-sender bits goes round all four values (H and I are commuting XOR flips; the cycles are already in the study, lines 70, 110, 124)')
