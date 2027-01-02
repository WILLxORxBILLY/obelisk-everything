# Framework session, Jan 2, 2027. Second road for closure/weight: the weight on readers.
# Meanings are vectors over GF(2) of start items; other = B(u, v) = u^T A v mod 2; charge q(e_i) = 1,
# q(u + v) = q(u) + q(v) + B(u, v). A turn by a start item a sends u to u + a when B(u, a) = 1 (step 110).
# Readers: the meanings of all things, start items and made things (the closure under making).
import itertools, sys
def bits(v, n): return [(v >> i) & 1 for i in range(n)]
class Start:
    def __init__(self, n, edges, name=""):
        self.n, self.name = n, name
        self.m = [0] * n
        for a, b in edges: self.m[a] |= 1 << b; self.m[b] |= 1 << a
        self.edges = sorted(tuple(sorted(e)) for e in edges)
    def B(self, u, v):
        s = 0
        for i in range(self.n):
            if (u >> i) & 1: s ^= bin(self.m[i] & v).count("1") & 1
        return s
    def q(self, v):
        r, u = 0, 0
        for i in range(self.n):
            if (v >> i) & 1:
                r ^= 1 ^ self.B(u, 1 << i); u |= 1 << i
        return r
    def made(self):  # closure of the start items under making [u, v] when u, v other: meaning u + v
        S = {1 << i for i in range(self.n)}; frontier = list(S)
        while frontier:
            new = []
            for u in frontier:
                for v in list(S):
                    if self.B(u, v):
                        w = u ^ v
                        if w not in S: S.add(w); new.append(w)
            frontier = new
        return S
    def turn_orbit(self, x):  # orbit of meaning x under turns by start items
        seen = {x}; st = [x]
        while st:
            u = st.pop()
            for i in range(self.n):
                w = u ^ (1 << i) if self.B(u, 1 << i) else u
                if w not in seen: seen.add(w); st.append(w)
        return seen
    def automorphisms(self):
        E = set(self.edges); out = []
        for p in itertools.permutations(range(self.n)):
            if all(tuple(sorted((p[a], p[b]))) in E for a, b in self.edges): out.append(p)
        return out
def act(p, v, n):
    w = 0
    for i in range(n):
        if (v >> i) & 1: w |= 1 << p[i]
    return w
def orbits_under(perms, S, n):
    left, count = set(S), 0
    while left:
        v = left.pop(); count += 1
        for p in perms: left.discard(act(p, v, n))
    return count
def orbits_kept(S, K):
    # orbits of readers under the turns that leave every member of K alone: turns by readers silent to all of K
    R = S.made(); actors = [a for a in R if all(S.B(a, k) == 0 for k in K)]
    left = set(R); count = 0
    while left:
        v = left.pop(); count += 1; st = [v]; seen = {v}
        while st:
            u = st.pop()
            for a in actors:
                w = u ^ a if S.B(u, a) else u
                if w not in seen: seen.add(w); st.append(w); left.discard(w)
    return count
def orbits_kept_by_comparing(S, K):
    # the same, with readers told apart only by comparing (the Ellis session's count): one reader for each profile of answers
    # to the start items; a turn carries profiles to profiles, since it is linear and keeps comparing
    R = S.made(); actors = [a for a in R if all(S.B(a, k) == 0 for k in K)]
    prof = lambda v: tuple(S.B(v, 1 << i) for i in range(S.n))
    rep = {}
    for v in R: rep.setdefault(prof(v), v)
    left = set(rep); count = 0
    while left:
        pv = left.pop(); count += 1; st = [rep[pv]]; seen = {pv}
        while st:
            u = st.pop()
            for a in actors:
                w = u ^ a if S.B(u, a) else u
                if prof(w) not in seen: seen.add(prof(w)); st.append(w); left.discard(prof(w))
    return count
def full_silent_set(S):
    R = sorted(S.made()); K = []
    for v in R:
        if all(S.B(v, k) == 0 for k in K): K.append(v)
    return K
def connected(n, edges):
    adj = {i: set() for i in range(n)}
    for a, b in edges: adj[a].add(b); adj[b].add(a)
    seen, st = {0}, [0]
    while st:
        u = st.pop()
        for w in adj[u]:
            if w not in seen: seen.add(w); st.append(w)
    return len(seen) == n
def canon(n, edges):
    deg = [0] * n
    for a, b in edges: deg[a] += 1; deg[b] += 1
    classes = sorted(set(deg)); groups = [[i for i in range(n) if deg[i] == d] for d in classes]
    best = None
    for combo in itertools.product(*[itertools.permutations(g) for g in groups]):
        order = [v for g in combo for v in g]; pos = {v: k for k, v in enumerate(order)}
        key = tuple(sorted(tuple(sorted((pos[a], pos[b]))) for a, b in edges))
        if best is None or key < best: best = key
    return (tuple(sorted(deg)), best)
def linked_starts(nmax):
    out = []
    for n in range(2, nmax + 1):
        pairs = list(itertools.combinations(range(n), 2)); seen = set()
        for mask in range(1 << len(pairs)):
            edges = [pairs[k] for k in range(len(pairs)) if (mask >> k) & 1]
            if len(edges) < n - 1 or not connected(n, edges): continue
            c = canon(n, edges)
            if c in seen: continue
            seen.add(c); out.append(Start(n, edges))
    return out
def stats(S):
    R = S.made(); orb = S.turn_orbit(1)
    aut = S.automorphisms()
    k_aut = orbits_under(aut, R, S.n)
    charged = sum(1 for v in R if S.q(v) == 1)
    pairs_other = sum(S.B(u, v) for u in R for v in R)
    return dict(readers=len(R), one_orbit=(orb == R), charged=charged, aut=len(aut), aut_orbits=k_aut,
                other=pairs_other, pairs=len(R) ** 2)
if __name__ == "__main__":
    print("Part 1. Every linked start with 2 to 6 items: readers (all things, by meaning) under turns, and under the start's own symmetries.")
    starts = linked_starts(6)
    by_n = {}
    for S in starts:
        s = stats(S); by_n.setdefault(S.n, []).append(s)
    total_free = 0
    for n in sorted(by_n):
        L = by_n[n]
        one = sum(s["one_orbit"] for s in L); allch = sum(s["charged"] == s["readers"] for s in L)
        free = [s["aut_orbits"] - 1 for s in L]; total_free += sum(free)
        print(f"  {n} items: {len(L):3d} starts; readers in one orbit of turns: {one} of {len(L)}; all readers charged: {allch} of {len(L)};"
              f" free weights left by the start's symmetries alone: least {min(free)}, most {max(free)}, in all {sum(free)}")
    print(f"  linked starts counted: {len(starts)}; free weights left by turns: 0 in every one; by the start's symmetries alone: {total_free} in all")
    print("Part 2. Named starts (trees).")
    named = {"bare pair": Start(2, [(0, 1)]), "row of 3": Start(3, [(0, 1), (1, 2)]),
             "A6 (row of 6)": Start(6, [(i, i + 1) for i in range(5)]),
             "D6": Start(6, [(0, 1), (1, 2), (2, 3), (3, 4), (3, 5)]),
             "E6": Start(6, [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)]),
             "E7": Start(7, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (2, 6)]),
             "E8": Start(8, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (2, 7)])}
    for name, S in named.items():
        s = stats(S)
        print(f"  {name:14s} readers {s['readers']:4d}, one orbit of turns {s['one_orbit']}, charged {s['charged']:4d},"
              f" symmetries of the start {s['aut']:3d}, their orbits on readers {s['aut_orbits']:4d} (free weights {s['aut_orbits']-1:3d}),"
              f" two readers other: {s['other']}/{s['pairs']}")
    print("Part 3. Readers and charged meanings: in E6 every charged meaning is a reader; in a row of 6 not.")
    for name in ["A6 (row of 6)", "D6", "E6"]:
        S = named[name]; R = S.made()
        ch = [v for v in range(1, 1 << S.n) if S.q(v) == 1]
        rad = [v for v in range(1, 1 << S.n) if all(S.B(v, 1 << i) == 0 for i in range(S.n))]
        print(f"  {name:14s} charged meanings {len(ch):3d}, readers {len(R):3d}, charged meanings that are no reader {len([v for v in ch if v not in R]):3d}, silent meanings {len(rad)}")
    print("Part 4. All of it, each thing once (both orders), counted by meaning exactly: the share of each reader's meaning.")
    for name in ["bare pair", "row of 3", "E6"]:
        S = named[name]; R = sorted(S.made()); idx = {v: k for k, v in enumerate(R)}
        T_prev = {v: 0 for v in R}; T = {v: (1 if v in [1 << i for i in range(S.n)] else 0) for v in R}
        other = [(a, b) for a in R for b in R if S.B(a, b)]
        line = []
        for d in range(1, 9):
            new = {v: 0 for v in R}
            for a, b in other:
                new[a ^ b] += T[a] * T[b] - T_prev[a] * T_prev[b]
            T_prev = dict(T); T = {v: T[v] + new[v] for v in R}
            tot = sum(T.values()); lo, hi = min(T.values()), max(T.values())
            line.append(f"d{d}: {hi/lo:.6f}" if lo else f"d{d}: (some meaning not yet made)")
        print(f"  {name:10s} most over least share, all things up to depth d: " + ", ".join(line))
    print("Part 5. With a record (the Ellis session's attack): only the turns that leave the kept things alone still fire (step 64).")
    for name, S in named.items():
        f0 = orbits_kept(S, []) - 1; f1 = orbits_kept(S, [1]) - 1; K = full_silent_set(S); fk = orbits_kept(S, K) - 1
        print(f"  {name:14s} free weights: nothing kept {f0}; one start item kept {f1}; a full silent set of {len(K)} kept {fk}")
    tot = sum(orbits_kept(S, [1]) - 1 for S in starts); none = sum(orbits_kept(S, [1]) == 1 for S in starts)
    print(f"  142 linked starts, one start item kept: free weights {tot} in all; starts with none left: {none}")
    totc = sum(orbits_kept_by_comparing(S, [1]) - 1 for S in starts); nonec = sum(orbits_kept_by_comparing(S, [1]) == 1 for S in starts)
    print(f"  the same, readers told apart only by comparing (the Ellis session's count): free weights {totc} in all; starts with none left: {nonec}")

