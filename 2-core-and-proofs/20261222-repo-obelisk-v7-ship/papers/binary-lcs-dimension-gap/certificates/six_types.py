# Independent enumeration of the six-vertex edge graphs that can carry an odd
# graph system (equivalently, by Arkhipov/planarity, nonplanar simple graphs on
# six labelled vertices, isolated vertices allowed), up to isomorphism.
# Planarity is decided twice: (1) Kuratowski subdivisions that fit on 6
# vertices, (2) an exhaustive rotation-system (combinatorial embedding) search.
from itertools import combinations, permutations, product
V = range(6); E = list(combinations(V, 2)); N = 1 << 15
def edges(g): return [e for k, e in enumerate(E) if g >> k & 1]
def mask(es): return sum(1 << E.index(tuple(sorted(e))) for e in es)
P = [[E.index(tuple(sorted((p[a], p[b])))) for a, b in E] for p in permutations(V)]
def canon(g): return min(sum(1 << t[k] for k in range(15) if g >> k & 1) for t in P)

# (1) Kuratowski on six vertices: K5, K5 with one subdivided edge, K3,3
K5s = [mask(combinations(S, 2)) for S in combinations(V, 5)]
K33 = [mask((a, b) for a in S for b in V if b not in S) for S in combinations(V, 3)]
K5sub = []
for S in combinations(V, 5):
    w = [v for v in V if v not in S][0]
    for a, b in combinations(S, 2):
        K5sub.append(mask(combinations(S, 2)) & ~mask([(a, b)]) | mask([(a, w), (w, b)]))
def nonplanar_kur(g): return any(g & h == h for h in K5s + K33 + K5sub)

# (2) rotation systems: planar iff some component-wise rotation gives genus 0
def planar_rot(g):
    es = edges(g)
    if len(es) > 3 * 6 - 6: return False      # Euler: E <= 3V - 6 for planar
    adj = {v: [u for u in V if (min(u, v), max(u, v)) in es] for v in V}
    # components
    comp = {}; c = 0
    for v in V:
        if v in comp: continue
        st = [v]; comp[v] = c
        while st:
            u = st.pop()
            for w in adj[u]:
                if w not in comp: comp[w] = c; st.append(w)
        c += 1
    for cc in range(c):
        vs = [v for v in V if comp[v] == cc]
        ne = sum(1 for a, b in es if comp[a] == cc)
        if ne == 0: continue
        ok = False
        choices = [[(adj[v][0],) + q for q in permutations(adj[v][1:])] for v in vs]
        for R in product(*choices):
            rot = dict(zip(vs, R)); seen = set(); f = 0
            for v in vs:
                for u in rot[v]:
                    if (v, u) in seen: continue
                    a, b = v, u
                    while (a, b) not in seen:
                        seen.add((a, b)); r = rot[b]; a, b = b, r[(r.index(a) + 1) % len(r)]
                    f += 1
            if len(vs) - ne + f == 2: ok = True; break
        if not ok: return False
    return True

classes = {}
seen = set()
for g in range(N):
    if g in seen: continue
    orb = {sum(1 << t[k] for k in range(15) if g >> k & 1) for t in P}
    seen |= orb
    classes[min(orb)] = sorted(orb)
print("isomorphism classes of graphs on 6 vertices:", len(classes))
nonpl = sorted(c for c in classes if nonplanar_kur(c))
print("nonplanar classes (Kuratowski):", len(nonpl))
agree = all(nonplanar_kur(c) == (not planar_rot(c)) for c in classes)
print("rotation-system planarity agrees on all classes:", agree)
release = [4060, 4061, 4063, 4095, 8157, 8159, 8191, 15871, 16383, 32767, 5887, 6143, 6142]
rel = {canon(g): g for g in release}
print('labelled graphs covered:', sum(len(v) for v in classes.values()))
assert len(rel) == 13 and all(c in nonpl for c in rel)
for c in nonpl:
    es = edges(c); deg = sorted(sum(v in e for e in es) for v in V)
    k33 = any(c & h == h for h in K33)
    print("%6d  edges=%2d  degrees=%s  K33=%s  release=%s" % (c, len(es), deg, k33, rel.get(c)))
missing = [c for c in nonpl if c not in rel]
print("missing from release list:", [(c, ' '.join(''.join(map(str, e)) for e in edges(c))) for c in missing])
