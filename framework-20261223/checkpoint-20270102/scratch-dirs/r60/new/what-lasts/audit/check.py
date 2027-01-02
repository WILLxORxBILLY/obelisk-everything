# Independent checker for the "lasts" claims. Does not import lasts.py.
# Tables are lists of row bitmasks: row[i] has bit j set when i and j are other.
import itertools, random, sys

def rank_gf2(rows, ncols):
    # column-by-column elimination on bitmask rows
    rows = list(rows); r = 0
    for c in range(ncols):
        piv = next((k for k in range(r, len(rows)) if (rows[k] >> c) & 1), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for k in range(len(rows)):
            if k != r and (rows[k] >> c) & 1: rows[k] ^= rows[r]
        r += 1
    return r

def nullity(rows): return len(rows) - rank_gf2(rows, len(rows))

def from_edges(n, edges):
    rows = [0] * n
    for a, b in edges:
        rows[a] ^= 1 << b; rows[b] ^= 1 << a
    return rows

def Av(rows, v):  # A v as a bitmask
    return sum(((bin(rows[i] & v).count("1") & 1) << i) for i in range(len(rows)))

def parity(x): return bin(x).count("1") & 1

# ---- claim 2 numbers ----
def complete(n): return from_edges(n, list(itertools.combinations(range(n), 2)))
def path(k): return from_edges(k, [(i, i + 1) for i in range(k - 1)])
def cycle(k): return from_edges(k, [(i, (i + 1) % k) for i in range(k)])
def torus_places(L):
    e = set()
    for r in range(L):
        for c in range(L):
            a = r * L + c
            for b in (r * L + (c + 1) % L, ((r + 1) % L) * L + c):
                e.add((min(a, b), max(a, b)))
    return from_edges(L * L, sorted(e))
def links_table(links):  # two links are other when they share exactly one end
    n = len(links); rows = [0] * n
    for i in range(n):
        for j in range(n):
            if i != j and len(set(links[i]) & set(links[j])) == 1: rows[i] |= 1 << j
    return rows
def torus_link_list(L):
    p = lambda r, c: (r % L) * L + (c % L)
    return [(p(r, c), p(r, c + 1)) for r in range(L) for c in range(L)] + [(p(r, c), p(r + 1, c)) for r in range(L) for c in range(L)]

def claim2():
    out = []
    out.append(("K5", nullity(complete(5)), 1))
    out.append(("E6", nullity(from_edges(6, [(0, 2), (2, 3), (3, 4), (4, 5), (1, 3)])), 0))
    for k in range(1, 30): out.append((f"row {k}", nullity(path(k)), k % 2))
    for k in range(3, 30): out.append((f"ring {k}", nullity(cycle(k)), 2 if k % 2 == 0 else 1))
    want = dict(zip(range(3, 11), [5, 8, 9, 12, 13, 16, 17, 20]))
    for L in range(3, 11): out.append((f"places torus {L}", nullity(torus_places(L)), want[L]))
    want = dict(zip(range(3, 11), [10, 18, 26, 38, 50, 66, 82, 102]))
    for L in range(3, 11): out.append((f"links torus {L}", nullity(links_table(torus_link_list(L))), want[L]))
    cube = [(a, b) for a, b in itertools.combinations(range(8), 2) if bin(a ^ b).count("1") == 1]
    out.append(("cube links", nullity(links_table(cube)), 6))
    bad = [o for o in out if o[1] != o[2]]
    print(f"claim 2: {len(out) - len(bad)} of {len(out)} numbers match"); [print("  MISMATCH", b) for b in bad]

def places_trend(Lmax):
    s = []
    for L in range(3, Lmax + 1):
        k = nullity(torus_places(L)); s.append(f"{L}:{k}" + ("" if k == (2 * L if L % 2 == 0 else 2 * L - 1) else "(!)"))
    print("square net of places, lasting by side L (! = not 2L even / 2L-1 odd):", " ".join(s))

# ---- claim 3 formula ----
def components(V, links):
    par = list(range(V))
    def f(x):
        while par[x] != x: par[x] = par[par[x]]; x = par[x]
        return x
    for a, b in links: par[f(a)] = f(b)
    comp = {}
    for v in range(V): comp.setdefault(f(v), []).append(v)
    return list(comp.values())

def claim3(trials, seed=1):
    rnd = random.Random(seed); bad = 0; done = 0; evenV = oddV = multi = 0
    for t in range(trials):
        V = rnd.randint(2, 11)
        # random spanning tree, then extra links, some repeated (multi-links)
        links = [(rnd.randrange(i), i) for i in range(1, V)]
        for _ in range(rnd.randint(0, 12)):
            a, b = rnd.sample(range(V), 2); links.append((a, b))
        if rnd.random() < 0.3:
            links.append(rnd.choice(links))
        rnd.shuffle(links)
        E = len(links); got = nullity(links_table(links)); want = (E - V + 1) + (1 if V % 2 == 0 else 0)
        done += 1; evenV += V % 2 == 0; oddV += V % 2 == 1; multi += len(set(map(lambda l: tuple(sorted(l)), links))) < E
        if got != want: bad += 1; print("  MISMATCH", V, links, got, want)
    print(f"claim 3 (connected): {done - bad} of {done} random graphs fit E-V+1+[V even] (even V: {evenV}, odd V: {oddV}, with a multi-link: {multi})")
    # disconnected: general form is E - V + c + (number of components with an even number of points)
    bad = 0; bad_conn_formula = 0
    for t in range(trials // 2):
        V = rnd.randint(2, 12); links = []
        for _ in range(rnd.randint(1, 14)):
            a, b = rnd.sample(range(V), 2); links.append((a, b))
        comps = [c for c in components(V, links)]
        E = len(links); got = nullity(links_table(links))
        gen = E - V + len(comps) + sum(1 for c in comps if len(c) % 2 == 0)
        if got != gen: bad += 1
        if len(comps) > 1 and got != E - V + 1 + (V % 2 == 0): bad_conn_formula += 1
    print(f"claim 3 (not connected): general form E-V+c+#even-components fails {bad} times; the connected formula fails {bad_conn_formula} times")
    # loops: a link whose two ends are the same point
    links = [(0, 0), (0, 1), (1, 2)]
    print("claim 3 (loop example, V=3 links (0,0),(0,1),(1,2)): lasting =", nullity(links_table(links)), " formula E-V+1+[V even] =", 3 - 3 + 1 + 0)

# ---- claim 1: brute force, made things, and the made/kernel overlap ----
def made_closure(rows):
    n = len(rows); have = {1 << i for i in range(n)}
    Avs = {}
    def av(v):
        if v not in Avs: Avs[v] = Av(rows, v)
        return Avs[v]
    frontier = list(have)
    while frontier:
        new = []
        cur = list(have)
        for a in frontier:
            for b in cur:
                if parity(a & av(b)) and (a ^ b) not in have:
                    have.add(a ^ b); new.append(a ^ b); cur.append(a ^ b)
        frontier = new
    return have, av

def claim1(nmax):
    total = bad = made_in_kernel_bad = 0
    for n in range(1, nmax + 1):
        pairs = list(itertools.combinations(range(n), 2))
        for bits in range(1 << len(pairs)):
            rows = from_edges(n, [p for i, p in enumerate(pairs) if (bits >> i) & 1])
            have, av = made_closure(rows)
            kernel = {v for v in range(1 << n) if av(v) == 0}
            lasting = {v for v in range(1 << n) if all(parity(v & av(m)) == 0 for m in have)}
            total += 1
            if lasting != kernel or len(kernel) != 2 ** nullity(rows): bad += 1
            isolated = {1 << i for i in range(n) if rows[i] == 0}
            if (have & kernel) != isolated: made_in_kernel_bad += 1
    print(f"claim 1: {total - bad} of {total} tables (n=1..{nmax}): silent-to-every-made-thing = kernel, size 2^(n-rank)")
    print(f"claim 1 side fact: in {total - made_in_kernel_bad} of {total} tables the only made-or-start things in the kernel are start things silent to everything")

def later_disclosure():
    # K5 plus a sixth thing, disclosed later, other to thing 0 only
    rows = from_edges(6, list(itertools.combinations(range(5), 2)) + [(0, 5)])
    J = 0b11111
    print("later disclosure: J lasts in K5; with a 6th thing other to thing 1 only, J·A·e6 =", parity(J & Av(rows, 1 << 5)), "; lasting in the 6-thing start:", nullity(rows))

def native_reads():
    # recompute the read vectors in the two .obl files
    def reads(rows):
        n = len(rows); s = [[parity(rows[i] & v) for v in range(1 << n)] for i in range(n)]
        last = [1 if Av(rows, v) == 0 else 0 for v in range(1 << n)]
        return s, last
    return reads(complete(5)), reads(cycle(4))

if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else "all"
    if what in ("all", "2"): claim2(); places_trend(int(sys.argv[2]) if len(sys.argv) > 2 else 40)
    if what in ("all", "3"): claim3(3000)
    if what in ("all", "1"): claim1(int(sys.argv[2]) if len(sys.argv) > 2 and what == "1" else 6); later_disclosure()
    if what == "reads":
        (s5, l5), (s4, l4) = native_reads()
        for i, s in enumerate(s5): print(f"K5 s{i+1} =", s)
        print("K5 lasting =", l5)
        for i, s in enumerate(s4): print(f"Ring4 s{i+1} =", s)
        print("Ring4 lasting =", l4)
