"""Which quotes are alike: the likeness of all reader records, their groups, and the landscape that shows them. Own code, Python 3 standard library.
Reads data/records.js and the two tables of the lanes. Writes data/islands.js.

Likeness of two quotes: the cosine of their word counts. A word counts 1 + log(how often it stands in the quote), times log(number of quotes / quotes that
hold the word). So rare words count more. Words that stand in one quote only, the most common English words, the targets of links, web addresses, commit
ids and TeX commands do not count. 1: the same words. 0: none shared.
Groups at a level: two quotes are in one group if a chain of quotes joins them in which each is at least that like the next one (single linkage).
The landscape: one hexagonal column for each quote, as high as its likeness to the quote that it is most like. Between two groups lies a moat one cell wide,
as high as the level at which they join. So at every level the land above it falls into the same groups as the quotes. tools/check.py tests that."""
import bisect, hashlib, heapq, math, os, re, sys
from collections import Counter, defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

LINK = re.compile(r"\]\([^)\s]*\)|https?://\S+|\\[A-Za-z]+|\b(?=[0-9a-f]*\d)(?=[0-9a-f]*[a-f])[0-9a-f]{7,64}\b")      # the target of a link, a web address, a TeX command, a commit id
WORD = re.compile(r"[a-zA-Zα-ωΑ-Ω][a-zA-Zα-ωΑ-Ω'’_-]*|\d+")
STOP = set('the a an of and or to in is are be it that this for with as by on at from not no one two its their they them which so if then than can has have was were will would only all any '
           'each every but when what there into same other more most some such does do did also may must our we us you i he she his her'.split())
ROLES = ['derived', 'supplied', 'countermodel', 'open', 'price', 'control']
NB = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]


OUTSIDE = {'Drive notes', 'collected files', 'other'}                         # where a quote comes from if not from a lane. They have no history in git, so they count as no lane
RUDE = re.compile(r'fuck|shit|damn|bitch')                                # not used as names of groups. The quotes keep them, and they count as words


def words(t):
    return [w for w in (x.lower().strip("'’-_") for x in WORD.findall(LINK.sub(' ', t))) if len(w) > 1 and w not in STOP]


def vectors(quotes):
    tok = [words(q) for q in quotes]
    df = Counter(w for t in tok for w in set(t))
    out = []
    for t in tok:
        v = {w: (1 + math.log(n)) * math.log(len(quotes) / df[w]) for w, n in Counter(t).items() if df[w] > 1}
        s = math.sqrt(sum(x * x for x in v.values())) or 1
        out.append({w: x / s for w, x in sorted(v.items())})
    return out


def tree(V):
    """the edges of the maximum spanning forest: for each level, they join the same groups as all pairs that are at least that like"""
    N, inv = len(V), defaultdict(list)
    for i, v in enumerate(V):
        for w, x in v.items():
            inv[w].append((i, x))
    best, done, E = [0.] * N, [False] * N, []
    for s in range(N):
        heap = [] if done[s] else [(0., s, -1)]
        while heap:
            c, i, p = heapq.heappop(heap)
            if done[i]:
                continue
            done[i] = True
            if p >= 0:
                E.append((round(min(1., -c), 4), p, i))
            like = defaultdict(float)
            for w, x in V[i].items():
                for j, y in inv[w]:
                    like[j] += x * y
            for j, c in like.items():
                if not done[j] and c > best[j] + 1e-12:
                    best[j] = c
                    heapq.heappush(heap, (-c, j, i))
    return sorted(E, key=lambda e: (-e[0], min(e[1:]), max(e[1:])))


class Find:
    def __init__(self, n): self.up = list(range(n))
    def __call__(self, x):
        while self.up[x] != x:
            self.up[x] = self.up[self.up[x]]
            x = self.up[x]
        return x


def landscape(E, N):
    """cells {(q, r): (height, quote or -1)} on a grid of hexagons, built from the highest level down"""
    reach = range(-95, 96)
    ring = sorted(((q, r) for q in reach for r in reach), key=lambda c: (c[0] ** 2 + c[0] * c[1] + c[1] ** 2, math.atan2(c[1] * 3 ** .5 / 2, c[0] + c[1] / 2)))
    far = [q * q + q * r + r * r for q, r in ring]
    f, land = Find(N), [None] * N

    def add(c, i, h):
        for p in ring[bisect.bisect_left(far, len(c) * .2757 * .5):]:
            if p not in c and any((p[0] + a, p[1] + b) in c for a, b in NB):
                c[p] = (h, i)
                return c

    def join(a, b, h):
        q0, r0 = round(sum(q for q, _ in b) / len(b)), round(sum(r for _, r in b) / len(b))
        inner = {(q - q0, r - r0): v for (q, r), v in b.items()}
        moat = {(q + x, r + y) for q, r in inner for x, y in NB} - set(inner)
        rim = sorted({(q + x, r + y) for q, r in moat for x, y in NB} - set(inner) - moat)
        moat = sorted(moat)
        for p in ring[bisect.bisect_left(far, max(0., (len(a) * .2757) ** .5 - 1.5) ** 2 * .5):]:
            if p in a or any((p[0] + q, p[1] + r) in a for q, r in moat) or not any((p[0] + q, p[1] + r) in a for q, r in rim) or any((p[0] + q, p[1] + r) in a for q, r in inner):
                continue
            a.update({(p[0] + q, p[1] + r): v for (q, r), v in inner.items()})
            a.update({(p[0] + q, p[1] + r): (h, -1) for q, r in moat})
            return a

    for c, a, b in E:
        a, b = f(a), f(b)
        x, y = land[a], land[b]
        if x is None and y is None:
            g = {(0, 0): (c, a), (1, 0): (c, b)}
        elif x is None or y is None:
            g = add(x or y, b if y is None else a, c)
        else:
            g = join(x, y, c) if len(x) >= len(y) else join(y, x, c)
        f.up[a], land[b] = b, g
    rest = [i for i in range(N) if land[f(i)] is None]
    cells = max((g for g in land if g), key=len)
    out = [cells] + [g for k, g in enumerate(land) if g and f(k) == k and g is not cells]
    assert len(out) == 1, 'more than one tree with two quotes or more'
    for i in rest:                                                        # a quote that shares no word with another: height 0, apart from all
        p = next(p for p in ring if p not in cells and not any((p[0] + a, p[1] + b) in cells for a, b in NB))
        cells[p] = (0., i)
    return cells


def groups(E, N, t):
    f = Find(N)
    for c, a, b in E:
        if c >= t:
            f.up[f(a)] = f(b)
    g = defaultdict(list)
    for i in range(N):
        g[f(i)].append(i)
    return [v for v in g.values() if len(v) > 1]


def lands(cells, t):
    """the pieces of land at a level, each as the list of its quotes"""
    on, seen, out = {p for p, v in cells.items() if v[0] >= t}, set(), []
    for s in on:
        if s in seen:
            continue
        seen.add(s)
        st, o = [s], []
        while st:
            p = st.pop()
            if cells[p][1] >= 0:
                o.append(cells[p][1])
            for x, y in NB:
                q = (p[0] + x, p[1] + y)
                if q in on and q not in seen:
                    seen.add(q)
                    st.append(q)
        out.append(sorted(o))
    return out


def pasts(R):
    """for the source commits of the quotes: which had which in its past, through git or because it read it. 2: had it. 1: both have an earlier commit in common. 0: nothing in common"""
    table = lambda n: [l.rstrip('\n').split('\t') for l in read(os.path.join(ATLAS, 'data', n)).split('\n') if l and not l.startswith('#')]
    C = [t[0] for t in table('lanes-commits.tsv')]
    ix, before = {c: i for i, c in enumerate(C)}, defaultdict(set)
    for t in table('lanes-commits.tsv'):
        before[ix[t[0]]].update(ix[p] for p in (t[2].split() if len(t) > 2 else []) if p in ix)
    for t in table('lanes-reading.tsv'):
        if t[0] in ix and t[1] in ix:
            before[ix[t[0]]].add(ix[t[1]])
    where = [((r['src'] or {}).get('commit') or '')[:12] for r in R]
    own = sorted({w for w in where if w in ix}, key=ix.get)

    def past(c):
        seen, st = set(), [ix[c]]
        while st:
            for y in before[st.pop()]:
                if y not in seen:
                    seen.add(y)
                    st.append(y)
        return seen
    P = {c: past(c) for c in own}
    return own, [own.index(w) if w in P else -1 for w in where], [''.join('2' if ix[b] in P[a] else '1' if P[a] & P[b] or ix[a] in P[b] else '0' for b in own) for a in own], [len(P[c]) for c in own]


def main():
    R = read_js('records.js')
    N, V = len(R), vectors([r['claim'] for r in R])
    E = tree(V)
    cells = landscape(E, N)
    assert sorted(i for _, i in cells.values() if i >= 0) == list(range(N))
    own, where, rel, before = pasts(R)
    role = []
    for r in R:
        k = [i for i, w in enumerate(ROLES) if re.search(r'\b%s\b' % w, (r['role'] or '').lower())]
        role.append(k[0] if len(k) == 1 else -1 if not k else -2)
    top = [sorted(((w, x) for w, x in v.items() if not w.isdigit() and not RUDE.search(w)), key=lambda x: (-x[1], x[0]))[:5] for v in V]        # the names of groups use no bare numbers
    W = sorted({w for t in top for w, _ in t})
    wi = {w: i for i, w in enumerate(W)}
    cx, cy = (sum(f(q, r) for q, r in cells) / len(cells) for f in (lambda q, r: q + r / 2, lambda q, r: r))
    q0, r0 = round(cx - cy / 2), round(cy)
    curve = []
    for k in range(12, 101):
        g = groups(E, N, k / 100)
        curve.append([k, len(g), sum(map(len, g)), sum(len({R[i]['lane'] for i in v} - OUTSIDE) > 1 for v in g), max(map(len, g), default=0)])
    lanes = sorted({r['lane'] for r in R})
    like = lambda a, b: sum(x * V[b].get(w, 0) for w, x in V[a].items())
    typical, G = [], groups(E, N, .35)                                     # for the plate: the largest groups at 0.35, at most 24, each with the quote that is most like the others, of those with up to 200 letters
    least = next(s for s in range(2, N) if sum(len(g) >= s for g in G) <= 24)
    for g in sorted(G, key=lambda g: (-len(g), g[0])):
        if len(g) >= least:
            fit = [a for a in g if len(R[a]['claim']) <= 200 and not RUDE.search(R[a]['claim'].lower())] or [min(g, key=lambda a: (len(R[a]['claim']), a))]
            i = max(fit, key=lambda a: (round(sum(like(a, b) for b in g if b != a), 9), -a))
            typical.append([g, i, R[i]['claim']])
    file = [(r['src'] or {}).get('path') or r['source'] if c < 0 else '' for r, c in zip(R, where)]                     # a quote without a commit: the file that holds it
    files = sorted(set(file) - {''})
    data = dict(file=[files.index(f) if f else -1 for f in file], sum=hashlib.sha256('\n'.join(r['id'] + '\t' + r['claim'] for r in R).encode('utf8')).hexdigest(), lanes=lanes, lane=[lanes.index(r['lane']) for r in R], ids=[r['id'] for r in R], typical=typical, roles=ROLES, role=role, words=W, top=[[y for w, x in t for y in (wi[w], round(100 * x))] for t in top], edges=[[round(c * 1e4), a, b] for c, a, b in E],
                cells=[y for (q, r), (h, i) in sorted(cells.items()) for y in (q - q0, r - r0, round(h * 1e4), i)], commits=own, commit=where, before=before, past=rel, curve=curve)
    # the claims of the graph that a quote backs, each with its own role: a quote and its claim can have different ones
    back = {}
    for n in read_js('claims.js')['nodes']:
        for c in n['cites']:
            back.setdefault(c, []).append([n['id'], n['short'], n['status']])
    data['claims'] = {i: back[i] for i in data['ids'] if i in back}
    write_js('islands.js', 'islands', data, 'The likeness of all quotes, their tree, and the landscape. tools/islands.py says how each number is made.')
    print('islands: %d quotes, %d cells, %d of them ground without a quote; %d source commits; at 0.35: %d groups with %d quotes, %d from more than one lane' % (N, len(cells), len(cells) - N, len(own), *curve[35 - 12][1:4]))


if __name__ == '__main__':
    main()
