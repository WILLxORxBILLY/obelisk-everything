"""Change the assumptions one at a time. Own code, built on indep.py (also mine)."""
import sys; sys.path.insert(0, "/tmp/claude-0/s/717049487620/scratchpad/audit2")
from indep import *
from math import factorial, atan, sqrt, pi, degrees
W1 = {n: [reg(m) for m in rule(n, 1)] for n in ('real', 'quat')}      # order: nothing, is, isn't, both
def co(nm, M):                                                          # coordinates in is, isn't, both
    return tuple(int(round((np.trace(np.linalg.inv(MAT[w])@M)/2).real)) for w in W1[nm][1:])
neg = lambda k: reg(-MAT[k])
print('A. ONCE or AGAIN. The own start {is, isn\'t}, part = what descends from is. New by round:')
for nm in ('quat', 'real'):
    st = [(W1[nm][1], 0), (W1[nm][2], 1)]
    R = count_run(st, 6); T = [total((w, k) for (w, a), k in x.items() if a == 0) for x in R]
    print('  ', nm, 'each pair once ever          :', [co(nm, T[i+1]-T[i]) for i in range(6)])
    cur = Counter(st); T = []; S = []
    for _ in range(6):                                                  # same law, no memory of what was already performed
        T.append(total((w, k) for (w, a), k in cur.items() if a == 0)); S.append(co(nm, total((w, k) for (w, a), k in cur.items())))
        new = Counter(cur)
        for (p, a), k in cur.items():
            for (q, b), l in cur.items():
                if other(p, q): new[mul(p, q), b] += k*l
        cur = new
    D = [T[i+1]-T[i] for i in range(5)]; an = [degrees(np.arccos(np.clip((np.trace(D[i].conj().T@D[i+1])).real/np.linalg.norm(D[i])/np.linalg.norm(D[i+1]), -1, 1))) for i in range(4)]
    print('  ', nm, 'every pair performed each round:', [co(nm, d) for d in D], '| total kept', len(set(S)) == 1, '| turn per round (deg)', [round(a, 2) for a in an], '| arctan(sqrt 2) =', round(degrees(atan(sqrt(2))), 2))
print('B. ONE PAIR AT A TIME (both orders together, each pair once). Quaternion own start plus both:')
st = [(W1['quat'][i], i-1) for i in (1, 2, 3)]; world = [dict(w=w, n=n) for w, n in st]; done = set(); seq = []; Sset = set()
for step in range(9):
    c = [(i, j) for i in range(len(world)) for j in range(i) if (i, j) not in done and other(world[i]['w'], world[j]['w'])]
    i, j = rnd.choice(c); done.add((i, j)); a, b = world[i], world[j]
    world += [dict(w=mul(a['w'], b['w']), n=b['n']), dict(w=mul(b['w'], a['w']), n=a['n'])]
    seq.append(co('quat', total((x['w'], 1) for x in world if x['n'] == 0))); Sset.add(co('quat', total((x['w'], 1) for x in world)))
print('   total after every single step:', Sset, '| part "is" step by step:', seq)
print('   one order at a time: after the first single act the total of {is, isn\'t} is', co('quat', MAT[W1['quat'][1]]+MAT[W1['quat'][2]]+MAT[mul(W1['quat'][1], W1['quat'][2])]), 'not (1, 1, 0)')
print('C. WHO KEEPS THE TRACE. Explicit trees, three rounds, random starts. Part = descends from start item 0')
def rules(world):
    out = {}
    for name, inpart in (('target', lambda x: x['last'] == 0), ('actor', lambda x: x['first'] == 0), ('both', lambda x: 0 in x['anc'])):
        T = [total((x['w'], 1) for x in world if x['depth'] <= d and inpart(x)) for d in range(4)]; out[name] = [T[i+1]-T[i] for i in range(3)]
    return out
res = Counter()
for tr in range(40):
    nm = rnd.choice(('real', 'quat')); W = [s for w in W1[nm][1:] for s in (w, neg(w))]; st = [rnd.choice(W) for _ in range(rnd.randint(2, 3))]
    world, _ = tree_world(st, 3); S = total((w, 1) for w in st); o = rules(world)
    if np.any(half(S, MAT[st[0]])):
        res['moving starts'] += 1; res['target keeps: +'] += eq(o['target'][0], half(S, MAT[st[0]])) and eq(o['target'][1], half(S, o['target'][0]))
        res['actor keeps: other way'] += eq(o['actor'][0], -half(S, MAT[st[0]])) and eq(o['actor'][1], -half(S, o['actor'][0]))
        res['one trace shared by both parents: nothing moves'] += not any(np.any(d) for d in o['both'])
print('  ', dict(res))
print('E. NO SIGNS. Own start, counts of (is, isn\'t, both):')
c = (1, 1, 0); L = [c]
for _ in range(4): c = (1+2*c[1]*c[2], 1+2*c[0]*c[2], 2*c[0]*c[1]); L.append(c)
print('  ', L)
print('F. HOW BIG IS THE MOTION? Own start, quaternion: items in the part, and the size of what is new in it')
R = count_run([(W1['quat'][1], 0), (W1['quat'][2], 1)], 7)
for n in range(7):
    T = [total((w, k) for (w, a), k in x.items() if a == 0) for x in R[n:n+2]]; items = sum(k for (w, a), k in R[n+1].items() if a == 0)
    d = np.abs(np.array(co('quat', T[1]-T[0]))).sum(); print(f'   round {n+1}: items {items:.3e}, new net {d}, share {d/items:.1e}')
print('G. A START WITH NO PREFERRED AXIS EITHER (as many of each word as of its opposite):')
Q = [s for w in W1['quat'][1:] for s in (w, neg(w))]; R = count_run([(w, n) for n, w in enumerate(Q)], 4)
print('   start {+-is, +-isn\'t, +-both}: total', co('quat', total((w, k) for (w, a), k in R[-1].items())), '| new in any part over 4 rounds:', any(np.any(total((w, k) for (w, a), k in R[i+1].items() if a == p)-total((w, k) for (w, a), k in R[i].items() if a == p)) for p in range(6) for i in range(4)), '| items', [sum(x.values()) for x in R])
