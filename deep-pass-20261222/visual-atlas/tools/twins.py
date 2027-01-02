"""The twin worlds: for each obligation two models that keep the same listed rules, show the same face and differ in one fact.
Own code, Python 3 standard library, exact integers. Writes data/twins.js.

The face of a world is computed from the world by one function, and the two faces must come out equal. The fact is computed by another
function, and it must come out different. So each pair shows that the fact is not a function of the face, which is what a countermodel says.

  O1  one record of six acts. After it, one world goes on and the other stops          (framework step 274, Happen.lean)
  O2  three calls give every slot its reading back. In one world the two bearers have changed places, in the other they have not
                                                                                       (source-continuity, Proof.md section 2)
  O3  contacts 12 and 34 in either order move every mark alike. The two literal acts are opposite      (coherent contact cover)
  O4  two schedules of single acts. Each act is allowed, each pair acts once, and for the meaning that is asked for the pair that has waited
      longest acts. In one the shares even out, in the other they go to half for one meaning      (entropy Report 37, Height.md B.3)
      The face of O4 is counted by breaks(), which replays the acts and does not use the scheduler.

Geometry: a box is 124 wide, 96 high and 120 deep, with its face at z = 0. Everything behind the face stands for something the face does not show."""
import itertools, math, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
from algebra import Spec, chart, contact, action, neg, ONE, MAT
import palette

W, H, D = 124, 96, 120


# ------------------------------------------------------------------------------------------------ O1: the stopped world
def progress():
    """things made of two start things. An act joins two things that are there and are other, each ordered pair once, nothing deeper while
    something less deep is left"""
    kind, depth, name, made = {0: 1, 1: 2}, {0: 0, 1: 0}, {0: 'x', 1: 'y'}, {}
    other = lambda u, v: kind[u] != kind[v]                                  # two of the three nonzero meanings are other exactly when they differ

    def ready(acts):
        left = [(u, v) for u in kind for v in kind if other(u, v) and (u, v) not in acts]
        least = min((max(depth[u], depth[v]) for u, v in left), default=0)
        return [(u, v) for u, v in left if max(depth[u], depth[v]) == least]
    acts, N, n = [], 10, 6
    order = [(0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1), (0, 3), (3, 0), (1, 3), (3, 1)]
    was_ready = []
    for u, v in order:
        r = ready(acts)
        assert (u, v) in r
        was_ready.append(len(r))
        k = len(kind)
        kind[k], depth[k], name[k], made[k] = kind[u] ^ kind[v], max(depth[u], depth[v]) + 1, '[%s %s]' % (name[u], name[v]), (u, v)
        acts.append((u, v))
    left = was_ready[n]                                                      # what stands ready when the record ends
    worlds = [acts, acts[:n]]                                                # it goes on, or it stops

    def face(world):
        rec = world[:n]
        return dict(title='The record so far', rows=[['%d' % (i + 1), '%s meets %s' % (name[u], name[v]), 'allowed'] for i, (u, v) in enumerate(rec)], foot='Ready to act next: %d pairs' % left)

    fact = lambda world: len(world) > n
    words = []
    at = lambda t: ({1: -34, 2: 34, 3: 0}[kind[t]], -31 + 29 * depth[t], -12 - 9 * (t - 1 if t > 1 else 0))
    out = []
    for w in worlds:
        S = Spec('O1', '')
        for t in (0, 1):
            S.ball('grey', 'start thing', at(t), 4.4, name[t])
        for i, (u, v) in enumerate(w):
            t = i + 2
            S.ball('grey', 'thing made by an act of the record' if i < n else 'thing made by an act after the record', at(t), 3.4, name[t])
            for m in (u, v):
                S.rod('grey', 'made from', at(m), at(t), .7, [m, t])
        z = at(n + 1)[2] - 4.5                                               # the end of the record: a thin frame across the box
        q = [(-54, -40, z), (54, -40, z), (54, 40, z), (-54, 40, z)]
        for a, b in zip(q, q[1:] + q[:1]):
            S.rod('hair', 'the record ends here', a, b, .45)
        if fact(w):
            for k in range(3):
                S.ball('grey', 'and so on', (0, 4, at(N + 1)[2] - 6 - 3.6 * k), 1, None)
        out.append(S)
        words.append([['the record ends here', 0, 47, z, 'center'], ['a next act comes' if fact(w) else 'no next act', 0, 4 - 9, at(N + 1)[2] - 10 if fact(w) else z - 24, 'center']])
    return dict(worlds=worlds, face=face, fact=fact, spec=out, words=words, numbers=dict(record=n, after=N - n, ready=left))


# ------------------------------------------------------------------------------------------------ O2: the exchanged bearers
def source():
    """two roles in rank two. The requested call takes the grades (p, q) to (p + q, p). R turns the right one by the left one and exchanges the two
    bearers. W turns the left one by the right one, then the right one by the new left one"""
    B = lambda p, q: int(bool(p) and bool(q) and p != q)                     # the alternating form on the plane
    turn = lambda by, x: x ^ (by if B(by, x) else 0)

    def call_R(s):
        (p, A_), (q, B_) = s
        assert B(p, q)
        return ((turn(p, q), B_), (p, A_))

    def call_W(s):
        (p, A_), (q, B_) = s
        l = turn(q, p)
        assert B(p, q) and B(l, q)
        return ((l, A_), (turn(l, q), B_))
    grade = {1: 'a', 2: 'b', 3: 'c'}
    runs = []
    for call in (call_W, call_R):
        s = ((1, 'A'), (2, 'B'))
        run = [s]
        for _ in range(3):
            s = call(s)
            run.append(s)
        runs.append(run)
    face = lambda run: dict(title='What each slot reads', rows=[['start' if i == 0 else 'call %d' % i, grade[l[0]], grade[r[0]], '' if i == 3 else 'hit' if B(l[0], r[0]) else 'silent'] for i, (l, r) in enumerate(run)], foot='After three calls every reading is back')
    fact = lambda run: run[3][0][1] == run[0][0][1]
    Y, X, Zc = [33, 11, -11, -33], 24, -60
    out = []
    for run in runs:
        S = Spec('O2', '')
        for i in range(4):
            for slot, (g, who) in enumerate(run[i]):
                p = ((-X, X)[slot], Y[i], Zc)
                if who == 'A':
                    S.ball('grey', 'bearer A', p, 5.4, grade[g])
                else:
                    S.arc('grey', 'bearer B', p, (1, 0, 0), (0, 1, 0), 4.6, 1.5, 0, 2 * math.pi, grade[g])
        for who in 'AB':
            for i in range(3):
                a, b = ([(-X, X)[[s[1] for s in run[j]].index(who)] for j in (i, i + 1)])
                n = 1 if a == b else 14
                P = []
                for k in range(n + 1):
                    t = k / n
                    P.append((a, Y[i] + (Y[i + 1] - Y[i]) * t, Zc) if n == 1 else (a * math.cos(math.pi * t), Y[i] + (Y[i + 1] - Y[i]) * t, Zc + X * math.sin(math.pi * t) * (1 if a < 0 else -1)))
                for u, v in zip(P, P[1:]):
                    S.rod('grey', 'the way of bearer ' + who, u, v, 2.1 if who == 'A' else 1.1, who)
                for u in P[1:-1]:
                    S.ball('grey', 'the way of bearer ' + who, u, 2.1 if who == 'A' else 1.1, who)
        out.append(S)
    words = [[[run[i][slot][1], (-X, X)[slot], Y[i] + (11 if i == 0 else -11), Zc, 'center'] for i in (0, 3) for slot in (0, 1)] for run in runs]
    changed = [sum(run[i][0][1] != run[i + 1][0][1] for i in range(3)) for run in runs]
    return dict(worlds=runs, face=face, fact=fact, spec=out, words=words, numbers=dict(calls=3, exchanges=changed, grades=[[grade[x[0]] for x in s] for s in runs[0]], bearers=[[''.join(x[1] for x in s) for s in run] for run in runs]))


# ------------------------------------------------------------------------------------------------ O3: the hidden sign
def sign():
    """contacts 12 and 34 on four marks that all anticommute"""
    K = chart(4)
    u, v = contact(0, 1), contact(2, 3)
    words = [K.mul(u, v), K.mul(v, u)]                                       # 12 then 34, and 34 then 12 (written from the left)
    assert words[1] == neg(words[0]) and K.mul(u, u) == ONE and K.mul(v, v) == ONE
    inverse = [K.mul(v, u), K.mul(u, v)]
    seen = lambda k: action(K, words[k], inverse[k])                         # where each mark goes, and with which sign: all that conjugation shows
    face = lambda k: dict(title='Where each mark goes', rows=[[str(i + 1), str(j + 1), 'same side' if e > 0 else 'turned over'] for i, (j, e) in enumerate(seen(k))], foot='12 and 34, each once')
    fact = lambda k: words[k] == words[0]
    half = lambda k: [int(add_(K, words[0], words[k], s)) for s in (1, -1)]   # the two outputs of a common control: half the sum, half the difference
    near, far = -34, -86
    P = {'0': (-31, -25), '12': (31, -25), '34': (-31, 25), '12 34': (31, 25)}
    pt = lambda c, s: (*P[c], near if s > 0 else far)
    out = []
    for k in (0, 1):
        S = Spec('O3', '')
        for c in P:
            S.rod('grey', 'one signed act', pt(c, 1), pt(c, -1), 1.15, c)
            S.ball('white', 'literal act, +1', pt(c, 1), 4.3, c)
            S.ball('black', 'literal act, -1', pt(c, -1), 4.3, c)
        tracks = [('0', '12', 1), ('0', '34', 1), ('12', '12 34', 1), ('34', '12 34', -1)]      # the last one changes the sheet: once round is -1
        for a, b, s in tracks:
            for e in (1, -1):
                S.rod('grey', 'one contact', pt(a, e), pt(b, e * s), .55)
        walk = [('0', 1), ('12', 1), ('12 34', 1)] if k == 0 else [('0', 1), ('34', 1), ('12 34', -1)]
        for a, b in zip(walk, walk[1:]):
            S.rod('grey', 'the acts done', pt(*a), pt(*b), 2.3)
        x, y, z = pt(*walk[-1])
        S.arc('grey', 'where it ends', (x, y, z), (1, 0, 0), (0, 1, 0), 7.4, .9, 0, 2 * math.pi)
        S.coin('black', 'once round the four contacts: -1', (0, 0, (near + far) / 2), (0, 0, 1), 9, 2.4)
        out.append(S)
    tell = [[['start', P['0'][0], P['0'][1] - 11, near, 'center'], ['this act: +1' if fact(k) else 'this act: \u22121', P['12 34'][0], P['12 34'][1] + (25 if fact(k) else 14), near if fact(k) else far, 'center']] for k in (0, 1)]
    return dict(worlds=[0, 1], face=face, fact=fact, spec=out, words=tell, numbers=dict(action=seen(0), sum=[half(0)[0], half(1)[0]], difference=[half(0)[1], half(1)[1]]))


def add_(K, x, y, s):
    """is half of x + s y the act x itself (1) or nothing (0)? These are the only two cases when y is x or minus x"""
    o = {}
    for a, c in x[1]:
        o[a] = o.get(a, 0) + c
    assert x[0] == y[0]
    for a, c in y[1]:
        o[a] = o.get(a, 0) + s * c
    o = {a: c for a, c in o.items() if c}
    assert not o or o == {a: 2 * c for a, c in x[1]}
    return bool(o)


# ------------------------------------------------------------------------------------------------ O4: two schedules
def measure(blocks=60, favourite=5):
    """Height.md B.3. Ten meanings: the edges of five points, other when they share one point, and then their sum is the third edge. Complete levels
    first. Then in block k: k births for each meaning and k squared births by the target law. Each request is served by the oldest unused ready pair
    with that output: first by the later birth of the two, then by the earlier"""
    from fractions import Fraction
    from itertools import combinations
    E = list(combinations(range(5), 2))
    M = len(E)
    plus = {}
    for i, a in enumerate(E):
        for j, b in enumerate(E):
            if len(set(a) & set(b)) == 1:
                plus[i, j] = E.index(tuple(sorted(set(a) ^ set(b))))
    targets = ([Fraction(1, M)] * M, [Fraction(1, 2) if m == favourite else Fraction(1, 2 * (M - 1)) for m in range(M)])

    def run(target, least=0):
        """all blocks, and then so many requests of the next block that there are at least 'least' things"""
        kinds = [E.index(e) for e in ((0, 1), (1, 2), (2, 3), (3, 4))]        # four edges in a row generate all ten
        used = 0                                                              # complete levels: every ready pair of what is there, until a full level would be too much
        done = 0
        levels = []
        while len(kinds) < 150:
            new = [plus[kinds[i], kinds[j]] for j in range(len(kinds)) for i in range(j) if j >= done and (kinds[i], kinds[j]) in plus]
            done = len(kinds)
            kinds += new
            used += len(new)
            levels.append(len(kinds))
        warm = len(kinds)
        lists = [[i for i, m in enumerate(kinds) if m == k] for k in range(M)]
        head = [(done, 0)] * M                                                # for each output, the next pair to look at: every pair of the first 'done' things is used
        wait = [Fraction(0)] * M

        log = []

        def serve(w):
            j, p = head[w]
            while True:
                v = kinds[j]
                u = plus.get((v, w))
                if u is not None and p < len(lists[u]) and lists[u][p] < j:
                    head[w] = (j, p + 1)
                    i = lists[u][p]
                    assert plus[kinds[i], v] == w
                    lists[w].append(len(kinds))
                    kinds.append(w)
                    log.append((i, j))
                    return
                j, p = j + 1, 0
        path = []
        for k in range(1, blocks + 2):
            want = [k] * M
            for m in range(M):                                                # whole numbers that follow the target law, with the rest carried on
                wait[m] += target[m] * k * k
                want[m] += int(wait[m])
                wait[m] -= int(wait[m])
            for m in range(M):
                for _ in range(want[m]):
                    if k > blocks and len(kinds) >= least:
                        break
                    serve(m)
            if k <= blocks:
                path.append([len(l) for l in lists])
        return dict(n=len(kinds), warm=warm, counts=[len(l) for l in lists], served=min(h[0] for h in head), target=[float(t) for t in target], path=path, levels=levels, log=log, kinds=kinds, full=done)
    most = max(run(t)['n'] for t in targets)                                  # both worlds are cut at the same number of acts, or the number itself would tell them apart
    runs = [run(t, most) for t in targets]
    assert len({r['n'] for r in runs}) == 1
    first = min(r['served'] for r in runs) // 100 * 100
    acts = lambda r: r['n'] - 4

    def face(r):
        b = breaks(r, plus, first)
        return dict(title='Acts that break each rule', rows=[['both are there, and other', str(b['allowed'])], ['no pair acts twice', str(b['twice'])], ['oldest pair for the meaning asked', str(b['oldest'])],
                    ['first %s things: pairs that wait' % format(first, ','), str(b['waiting'])]], foot='After %s acts. No share is shown' % format(acts(r), ','))
    share = lambda r: [c / r['n'] for c in r['counts']]
    fact = lambda r: max(share(r)) - min(share(r)) < .01
    out = []
    for r in runs:
        S = Spec('O4', '')
        for m in range(M):
            s, t, z = share(r)[m], r['target'][m], -15 - 10 * m
            hgt = 160 * s
            S.add('slab', 'grey', 'the share of one meaning', [0, -44 + hgt / 2, z, 30, hgt, 6.4], .6, '-'.join(str(x + 1) for x in E[m]))
            y = -44 + 160 * t
            q = [(-17.5, y, z - 4.4), (17.5, y, z - 4.4), (17.5, y, z + 4.4), (-17.5, y, z + 4.4)]
            for a, b in zip(q, q[1:] + q[:1]):
                S.rod('hair', 'the share that it goes to', a, b, .4)
        S.rod('hair', 'floor', (0, -44, -8), (0, -44, -112), .4)
        S.rod('hair', 'the scale of the shares', (24, -44, -112), (24, -44 + 160 * .5, -112), .4)
        for t in (0, .25, .5):
            S.rod('hair', 'the scale of the shares', (24, -44 + 160 * t, -112), (28, -44 + 160 * t, -112), .4)
        out.append(S)
    pct = lambda v: '%d%%' % round(100 * v)
    words = []
    for r in runs:
        top = max(range(M), key=lambda m: r['counts'][m])
        words.append([[pct(t), 28, -44 + 160 * t, -112, 'scale'] for t in (0, .25, .5)] + ([['now %s, in the limit %s' % (pct(share(r)[top]), pct(r['target'][top])), 0, -44 + 160 * r['target'][top] + 9, -15 - 10 * top, 'center']] if not fact(r) else [['each goes to %s' % pct(r['target'][0]), 0, -44 + 160 * .1 + 13, -60, 'center']]))
    return dict(worlds=runs, face=face, fact=fact, spec=out, words=words, numbers=dict(acts=[acts(r) for r in runs], meanings=M, warm=runs[0]['warm'], served=[r['served'] for r in runs], shallow=[breaks(r, plus, first)['shallow'] for r in runs], scheduled=[len(r['log']) for r in runs], share=[[round(x, 5) for x in share(r)] for r in runs], target=[r['target'] for r in runs], names=['-'.join(str(x + 1) for x in e) for e in E], blocks=blocks))


def breaks(r, plus, first):
    """replay a schedule and count the acts that break each rule. A world is the list of its things by meaning, and the two makers of each scheduled
    one. 'shallow' counts the acts that break another rule, which is not on the face: a thing meets its less deep partners first"""
    K, log, full = r['kinds'], r['log'], r['full']
    start = len(K) - len(log)
    top = max(max(i, j) for i, j in log)
    line = {w: [] for w in set(plus.values())}                                # for each meaning its pairs, oldest first: by the later maker, then by the earlier
    for j in range(full, top + 1):
        for i in range(j):
            w = plus.get((K[i], K[j]))
            if w is not None:
                line[w].append((i, j))
    at, used, out = dict.fromkeys(line, 0), set(), dict(allowed=0, twice=0, oldest=0, shallow=0)
    for t, (i, j) in enumerate(log):
        now = start + t
        w = plus.get((K[i], K[j])) if 0 <= min(i, j) and max(i, j) < now else None
        out['allowed'] += w is None or w != K[now]
        out['twice'] += (i, j) in used or (j, i) in used
        q = line.get(w, [])
        while w is not None and at[w] < len(q) and q[at[w]] in used:
            at[w] += 1
        out['oldest'] += w is None or at[w] >= len(q) or q[at[w]] != (i, j)
        used.add((i, j))
    out['waiting'] = sum(1 for j in range(full, first) for i in range(j) if plus.get((K[i], K[j])) is not None and (i, j) not in used)
    # depth: a level of the warm-up is one step deeper than the last, a scheduled thing is one deeper than its deeper maker
    depth, lo = [], 0
    for d, hi in enumerate([4] + r['levels']):
        depth += [d] * (hi - lo)
        lo = hi
    for i, j in log:
        depth.append(max(depth[i], depth[j]) + 1)
    left = {}                                                                 # for a thing: how many partners of each lesser depth it has not met yet

    def partners(x):
        if x not in left:
            left[x] = {}
            for y in range(start):                                            # no scheduled thing is less deep than a thing that acts here
                if depth[y] < depth[x] and plus.get((K[y], K[x])) is not None and max(x, y) >= full:
                    left[x][depth[y]] = left[x].get(depth[y], 0) + 1
        return left[x]
    for i, j in log:
        assert max(i, j) < start
        for a, b in ((i, j), (j, i)):                                         # before a meets b, a has met every partner that is less deep than b
            if any(n and d < depth[b] for d, n in partners(a).items()):
                out['shallow'] += 1
                break
        for a, b in ((i, j), (j, i)):
            if depth[b] < depth[a]:
                partners(a)[depth[b]] -= 1
    return out


def sharp():
    """what the audit says about how sharp each countermodel is, word for word, with its line"""
    out = {}
    p = os.path.join(AUDIT, 'AUDIT.md')
    for i, l in enumerate(read(p).splitlines(), 1):
        m = re.match(r'- \*\*(O\d)(?: and (O\d))? meets? ', l) or re.match(r'- \*\*(O\d)(?: and (O\d))? meet its ', l)
        if m:
            for o in m.groups():
                if o:
                    out[o] = dict(text=l[2:], at='%s:%d' % (rel(p), i))
    return out


# the columns of the faces and their heads, as in assets/twins2d.js. tools/check.py compares them
COLS = {'O1': [(-54, 'left'), (-44, 'left'), (54, 'right')], 'O2': [(-54, 'left'), (-8, 'center'), (18, 'center'), (54, 'right')], 'O3': [(-54, 'left'), (-34, 'left'), (54, 'right')], 'O4': [(-54, 'left'), (54, 'right')]}
HEADS = {'O2': ['', 'left', 'right', 'compared'], 'O3': ['mark', 'goes to', 'and comes']}


def solid(T, o):
    """both boxes of one question as a list of exact solids for the CAD files, in millimetres. From the front the two boxes are the same, word for word. Inside is the world, and on the back stands
    in which fact the two differ. T is the content of data/twins.js"""
    P, (w, h, d), G, ALIGN = T['pairs'][o], T['box'], [], {'left': 0, 'center': .5, 'right': 1}
    for k, world in enumerate(P['worlds']):
        dx, side = (2 * k - 1) * (w / 2 + 13), ('left', 'right')[k]
        add = lambda kind, mat, name, r, data, tags: G.append(dict(kind=kind, mat=mat, name='%s box: %s' % (side, name), r=r, data=[[round(float(v), 4) + 0. for v in x] for x in data], tags=tags))
        for g in world['groups']:
            add(g['kind'], g['mat'], g['name'], g['r'], [[x[0] + dx, x[1], x[2] + d / 2] + ([x[3] + dx, x[4], x[5] + d / 2] if g['kind'] == 'rod' else list(x[3:])) for x in g['data']], g['tags'])
        c = [(a, b, e) for a in (-1, 1) for b in (-1, 1) for e in (-1, 1)]
        edges = [(p, q) for p, q in itertools.combinations(c, 2) if sum(a != b for a, b in zip(p, q)) == 1]
        at = lambda p: [dx + p[0] * w / 2, p[1] * h / 2, p[2] * d / 2]
        add('rod', 'countermodel', 'the frame of a world that is a countermodel', 1.1, [at(p) + at(q) for p, q in edges], [None] * 12)
        add('ball', 'countermodel', 'a corner of the frame', 1.1, [at(p) for p in c], [None] * 8)
        add('slab', 'plate', 'the face: what can be read there', .5, [[dx, 0, d / 2, w, h, 2]], [None])
        words, put = [], lambda t, x, y, size, align: words.append(([dx + x, y, d / 2 + 1, size, .6, ALIGN[align], 0], t))
        top = 14.5 if o in HEADS else 23.5
        step = min(11, (top + 32) / (len(P['face']['rows']) - 1 or 1))
        put(P['face']['title'], -54, 38, 7.4, 'left')
        for (x, a), t in zip(COLS[o], HEADS.get(o, ())):
            if t:
                put(t, x, 25, 5, a)
        for i, r in enumerate(P['face']['rows']):
            for (x, a), t in zip(COLS[o], r):
                if t:
                    put(t, x, top - i * step, 5.9, a)
        put(P['face']['foot'], -54, -41.5, 5, 'left')
        add('text', 'black', 'words on the face', 0, [x for x, _ in words], [t for _, t in words])
        add('slab', 'plate', 'the back: what is so in this world', .5, [[dx, -h / 2 + 9, -d / 2, w, 18, 2]], [None])
        add('text', 'black', 'words on the back', 0, [[dx, -h / 2 + 9, -d / 2 - 1, 8, .6, .5, 1]], [T['notes'][o]['worlds'][k][0]])
    return dict(id='twin-' + o.lower(), title='%s: two boxes with the same face and different worlds behind it' % T['notes'][o]['title'], source='deep-pass-20261222/visual-atlas/tools/twins.py', groups=G)


def main():
    notes = jload(os.path.join(HERE, 'twins_notes.json'))
    say = sharp()
    out = {}
    for o, f in (('O1', progress), ('O2', source), ('O3', sign), ('O4', measure)):
        t = f()
        a, b = (t['face'](w) for w in t['worlds'])
        assert a == b, 'the two faces of %s differ' % o
        assert [t['fact'](w) for w in t['worlds']] == [True, False], 'the fact of %s is not different' % o
        out[o] = dict(face=a, worlds=[dict(holds=t['fact'](w), groups=s.d['groups'], words=q) for w, s, q in zip(t['worlds'], t['spec'], t['words'])], numbers=t['numbers'], sharp=say[o])
    write_js('twins.js', 'twins', dict(pairs=out, notes={k: v for k, v in notes.items() if not k.startswith('_')}, box=[W, H, D],
             materials={**MAT, 'countermodel': (tuple(round(c, 4) for c in palette.lin(palette.colours('light')['countermodel'])), 0, .5)}), 'The twin worlds, computed exactly.')
    for o, t in out.items():
        print('  %s  face of %d rows, equal in both worlds; parts %s; %s' % (o, len(t['face']['rows']), [sum(len(g['data']) for g in w['groups']) for w in t['worlds']], {k: v for k, v in t['numbers'].items() if k in ('exchanges', 'acts', 'served', 'sum', 'difference', 'ready')}))


if __name__ == '__main__':
    main()
