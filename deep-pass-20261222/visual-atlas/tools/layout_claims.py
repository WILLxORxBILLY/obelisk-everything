"""Places the claim graph and routes its relations like wires on a schematic. Own code, Python 3 standard library. Deterministic: no clock,
no search over places. Writes data/claims-layout.js.

Every coordinate is a fact (tools/encodings.json, view 'claims'):
  across   the obligation: one block of columns each, O1 to O4. A claim about all four is a bar across all four
  up       the storey first: below the verdict beam, is it forced; above it, do the supplies join (a claim whose only drawn relations go to
           Q-join, or a claim about all four). Then the support level: 0 for a supplied premise, otherwise one more than the highest claim
           that it rests on. So a claim always stands above what it rests on
  in a box reading order, left to right and down: by role (along the axes u and v of the logic plane), then round, then short name
  depth    (the third axis) the reading round: collection metadata, not time in the theory
Only the wires are routed by search, because a route carries no fact: the ends and the kind of line do. The same polylines draw the plate and
the 3D view, so the front view of the 3D scene is the plate."""
import heapq, itertools, json, math, os, random, sys
from collections import defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

OBS = ['O1', 'O2', 'O3', 'O4']
BEAMS = ('Q', 'Q-join')
PLANE = {r: x['at'] for r, x in jload(os.path.join(HERE, 'encodings.json'))['colour']['roles'].items()}
ROUNDS = [r['id'] for r in read_js('meta.js')['rounds']]         # in the order of PINNED-COMMITS.tsv


def levels(nodes, edges):
    """support level of every claim: 0 if supplied, otherwise one more than the highest claim it rests on"""
    st = {n['id']: n['status'] for n in nodes}
    under = defaultdict(list)
    for e in edges:
        if e['kind'] == 'rests':
            under[e['target']].append(e['source'])
    lev = {}

    def f(i, path=()):
        assert i not in path, 'the supports run in a circle at ' + i
        if i not in lev:
            lev[i] = 0 if st[i] == 'supplied' else 1 + max([f(j, path + (i,)) for j in under[i]] or [0])
        return lev[i]
    for i in st:
        f(i)
    return lev


def storeys(nodes, edges):
    """'sup' for the ground floor, 'res' for claims under the verdict, 'join' for claims that bear on the join, 'bar' for claims about all four"""
    out = defaultdict(set)
    for e in edges:
        out[e['source']].add(e['target'])
    return {n['id']: 'bar' if n['obligation'] == 'all' else 'sup' if n['status'] == 'supplied' else 'join' if out[n['id']] == {'Q-join'} else 'res' for n in nodes if n['id'] not in BEAMS}


def order_key(n, rounds):
    u, v = PLANE[n['status']]
    return (-u, -v, rounds.index(n['round']), n['short'].lower(), n['id'])


def boxes_of(nodes, edges):
    """the boxes of the sheet, each with its claims in reading order; and the bars"""
    lev, st = levels(nodes, edges), storeys(nodes, edges)
    rounds = ROUNDS + sorted({n['round'] for n in nodes} - set(ROUNDS))
    boxes = defaultdict(list)                  # (storey, level, obligation) -> claims
    for n in sorted((n for n in nodes if st.get(n['id'], 'bar') != 'bar'), key=lambda n: order_key(n, rounds)):
        boxes[st[n['id']], lev[n['id']], n['obligation']].append(n['id'])
    bars = [n['id'] for n in sorted((n for n in nodes if st.get(n['id']) == 'bar'), key=lambda n: order_key(n, rounds))]
    kinds = sorted({(s, l) for s, l, _ in boxes}, key=lambda t: (('join', 'res', 'sup').index(t[0]), -t[1]))
    return lev, st, boxes, bars, kinds


def lines_of(boxes, kinds, c):
    return {k: max(math.ceil(len(boxes[(*k, o)]) / c[o]) for o in OBS) for k in kinds}


def place(nodes, edges, cols):
    """every claim on the grid, for a given number of columns per obligation"""
    lev, st, boxes, bars, kinds = boxes_of(nodes, edges)
    lines = lines_of(boxes, kinds, cols)
    colof, c = {}, 0
    for o in OBS:
        colof[o] = list(range(c, c + cols[o]))
        c += cols[o]
    R = [('beam', 'Q-join')] + [('bar', b) for b in bars]
    pos = {}
    for k in kinds:
        if k[0] == 'res' and ('beam', 'Q') not in R:
            R.append(('beam', 'Q'))
        for o in OBS:
            for i, n in enumerate(boxes[(*k, o)]):
                pos[n] = (len(R) + i // cols[o], colof[o][i % cols[o]])
        R += [('cards', k[0], k[1])] * lines[k]
    return dict(pos=pos, C=c, R=R, colof=colof, cols=cols, beamrow={r[1]: i for i, r in enumerate(R) if r[0] != 'cards'}, band=st, level=lev)


def grids(nodes, edges, ratio, firm, keep=12):
    """how many columns each obligation gets is not a fact, so it may be chosen for short and uncrossed wires: the best few sheets by empty space and shape. 'firm' is how much the shape of the sheet counts"""
    _, _, boxes, bars, kinds = boxes_of(nodes, edges)
    out = []
    for cols in itertools.product(range(1, 4), range(1, 4), range(2, 7), range(1, 5)):
        c = dict(zip(OBS, cols))
        n = sum(lines_of(boxes, kinds, c).values())
        w, h = sum(cols) * 232 + 460, n * 88 + 240 + 50 * len(bars)          # close to the sizes that geometry() gives
        empty = n * sum(cols) - sum(map(len, boxes.values()))
        out.append((empty * .6 + firm * abs(math.log(w / h / ratio)), cols))
    return [dict(zip(OBS, c)) for _, c in sorted(out)[:keep]]


# ------------------------------------------------------------------------------------------------ routing
# Lattice: channel nodes ('c', h, x) at channel h (between row h-1 and row h, h = 0..len(R)) and x position 0..2C (even = gutter, odd = card centre);
# gutter-middle nodes ('m', r, x) beside row r, x even. Ports: top and bottom of a card (channel, card centre), left and right (gutter middle).
def route(L, edges, seed=3):
    C, R = L['C'], L['R']
    cell = {tuple(p): i for i, p in L['pos'].items()}
    pitch_x, pitch_y = 125.0, 46.0
    use, turn = defaultdict(int), defaultdict(int)
    nb = {}

    def neighbours(u):
        if u in nb:
            return nb[u]
        out = []
        if u[0] == 'c':
            _, h, x = u
            if x > 0:
                out.append((('c', h, x - 1), pitch_x, 'h'))
            if x < 2 * C:
                out.append((('c', h, x + 1), pitch_x, 'h'))
            for r, h2 in ((h - 1, h - 1), (h, h + 1)):
                if 0 <= r < len(R):
                    if R[r][0] != 'cards':
                        if x % 2 == 0:
                            out.append((('c', h2, x), 2 * pitch_y + 30, 'v'))
                    elif x % 2 == 0:
                        out.append((('m', r, x), pitch_y, 'v'))
                    elif (r, (x - 1) // 2) not in cell:
                        out.append((('c', h2, x), 2 * pitch_y + 6, 'v'))
        else:
            _, r, x = u
            out.append((('c', r, x), pitch_y, 'v'))
            out.append((('c', r + 1, x), pitch_y, 'v'))
        nb[u] = out
        return out

    def ports(i, side_ok, up):
        """(node, cost, port) pairs; up = the edge leaves upward / arrives from below"""
        r, x = L['pos'][i]
        cx = 2 * x + 1
        p = [(('c', r, cx), 0 if up else 60, 'top'), (('c', r + 1, cx), 60 if up else 0, 'bottom')]
        if side_ok:
            p += [(('m', r, cx - 1), 24, 'left'), (('m', r, cx + 1), 24, 'right')]
        return p

    def solve(e):
        a, d, k = e['source'], e['target'], e['kind']
        rests = k == 'rests'
        if a in L['beamrow']:
            r = L['beamrow'][a]
            starts = [(('c', r, x), 0 + 3 * abs(x - C), 'beam') for x in range(0, 2 * C + 1)]
        else:
            starts = ports(a, True, True)
        if d in L['beamrow']:
            r = L['beamrow'][d]
            goals = {('c', r + 1, x): (0, 'beam') for x in range(1, 2 * C)}
        else:
            gp = ports(d, not rests, False)
            gp = [(n, {'bottom': 0, 'top': 70, 'left': 16, 'right': 16}[s], s) for n, c, s in gp]
            goals = {}
            for n, c, s in gp:
                if n not in goals or c < goals[n][0]:
                    goals[n] = (c, s)
        dist, prev, heap = {}, {}, []
        for n, c, s in starts:
            dirn = 'v' if s in ('top', 'bottom', 'beam') else 'h'
            st = (n, dirn)
            if c < dist.get(st, 1e18):
                dist[st] = c
                prev[st] = (None, s)
                heapq.heappush(heap, (c, n, dirn))
        bestg = None
        while heap:
            c, n, dirn = heapq.heappop(heap)
            if c > dist[(n, dirn)]:
                continue
            if bestg and c >= bestg[0]:
                break
            if n in goals:
                gc, s = goals[n]
                need = 'v' if s in ('top', 'bottom', 'beam') else 'h'
                tot = c + gc + (0 if need == dirn else 30)
                if bestg is None or tot < bestg[0]:
                    bestg = (tot, (n, dirn), s)
            for m, w, d2 in neighbours(n):
                seg = (min(n, m), max(n, m))
                nc = c + w + 15 * use[seg] + (34 if d2 != dirn else 0) + 13 * turn[(m, 'v' if d2 == 'h' else 'h')]
                st = (m, d2)
                if nc < dist.get(st, 1e18):
                    dist[st] = nc
                    prev[st] = ((n, dirn), None)
                    heapq.heappush(heap, (nc, m, d2))
        path, st = [], bestg[1]
        sp = None
        while st is not None:
            path.append(st[0])
            p, s = prev[st]
            if p is None:
                sp = s
            st = p
        return path[::-1], sp, bestg[2], bestg[0]

    def charge(path, sgn):
        for n, m in zip(path, path[1:]):
            use[(min(n, m), max(n, m))] += sgn
            d = 'h' if n[0] == m[0] == 'c' and n[1] == m[1] else 'v'
            turn[(n, d)] += sgn
            turn[(m, d)] += sgn

    order = sorted(range(len(edges)), key=lambda i: (edges[i]['kind'] != 'rests', i))
    sol = {}
    for i in order:
        sol[i] = solve(edges[i])
        charge(sol[i][0], 1)
    for _ in range(6):                      # rip up and route again, so late edges do not pay for early ones
        for i in order:
            charge(sol[i][0], -1)
            sol[i] = solve(edges[i])
            charge(sol[i][0], 1)
    return sol


_ADV = {}


def width(text, size):
    """how wide a text is, by the letter widths of the atlas font. Three parts in a hundred more than the semibold letters need, so that no line is longer than this"""
    if not _ADV:
        t = read(os.path.join(ATLAS, 'assets', 'font-msdf.js'))
        m = json.loads(t[t.index('ATLAS.msdf=') + 11:].rstrip().rstrip(';'))
        _ADV.update({int(k): v[6] / m['size'] for k, v in m['chars'].items()})
    return 1.03 * size * sum(_ADV.get(ord(c), .62) for c in text)


def lines_needed(text, size, room):
    n, line = 1, ''
    for w in text.split():
        t = (line + ' ' + w).strip()
        if line and width(t, size) > room:
            n, line = n + 1, w
        else:
            line = t
    return n


def needs(nodes, cw):
    """the height of each printed card, so that its short label and the full claim of dag.json both stand on it, uncut, with a line below for the record and its round. The same sizes as in assets/claims2d.js"""
    return {n['id']: 20 + 15.5 * lines_needed(n['short'], 13, cw - 58 - (12 if n['changes'] else 0)) + 2 + 12.2 * lines_needed(n['label'], 10.4, cw - 58) + 16 for n in nodes}


def geometry(L, edges, sol, card=(214, 64), need=None, beam=58, bar=34, margin=124, gutter=26, channel=24, step=7.5, seed=5, patience=400):
    """tracks inside channels and gutters, then real coordinates. Returns node boxes and edge polylines (y down). With 'need', a row of cards is as high as
    the longest text in it. That height carries no fact"""
    C, R = L['C'], L['R']
    # split every path into straight runs: ('h', channel, x0, x1) and ('v', xpos, h0, h1) in lattice units
    runs = {}
    for i, (path, sp, gp, _) in sol.items():
        rr = []
        cur = None
        for n, m in zip(path, path[1:]):
            d = 'h' if n[0] == 'c' and m[0] == 'c' and n[1] == m[1] else 'v'
            if cur and cur[0] == d:
                cur[2] = m
            else:
                cur = [d, n, m]
                rr.append(cur)
        runs[i] = rr
    lev = lambda n: 2 * n[1] if n[0] == 'c' else 2 * n[1] + 1
    lanes = defaultdict(list)               # lane key -> [(edge, run index, lo, hi)]
    for i, rr in runs.items():
        for k, (d, n, m) in enumerate(rr):
            if d == 'h':
                lanes['h', n[1]].append((i, k, min(n[2], m[2]), max(n[2], m[2])))
            else:
                lanes['v', n[2]].append((i, k, min(lev(n), lev(m)), max(lev(n), lev(m))))
    # a port that leaves a card straight through its channel still needs a track of its own in the vertical lane of the card centre
    for i, (path, sp, gp, _) in sol.items():
        if not runs[i]:
            n = path[0]
            lanes['v', n[2]].append((i, 0, lev(n), lev(n)))
            runs[i] = [['v', n, n]]
    track = {}
    for key, items in lanes.items():
        items.sort(key=lambda t: (t[2], t[3], t[0]))
        ends = []
        for i, k, lo, hi in items:
            for t, e in enumerate(ends):
                if e < lo:
                    ends[t] = hi
                    track[i, k] = t
                    break
            else:
                track[i, k] = len(ends)
                ends.append(hi)
    ntr = {key: max(track[i, k] for i, k, _, _ in items) + 1 for key, items in lanes.items()}
    cw, chh = card
    x = float(margin)                       # the left margin holds the names of the levels
    xs = {}
    for g in range(C + 1):
        w = gutter + step * max(0, ntr.get(('v', 2 * g), 0) - 1)
        xs[2 * g] = x + w / 2
        x += w
        if g < C:
            xs[2 * g + 1] = x + cw / 2
            x += cw
    W = x
    ys, rowy = {}, {}
    y = 0.0
    for h in range(len(R) + 1):
        w = channel + step * max(0, ntr.get(('h', h), 0) - 1)
        if h == 0 or h == len(R):
            w = max(8, step * ntr.get(('h', h), 0) + (8 if ntr.get(('h', h)) else 0))
        ys[h] = y + w / 2
        y += w
        if h < len(R):
            hh = {'beam': beam, 'bar': bar}.get(R[h][0]) or max([chh] + [need[i] for i, (r, _) in L['pos'].items() if need and r == h])
            rowy[h] = (y, y + hh)
            y += hh
    H = y

    def build(track):
        off = lambda i, k: (track[i, k] - (ntr[lane_of_run[i, k]] - 1) / 2) * step
        out = {}
        for i, rr in runs.items():
            e = edges[i]
            path, sp, gp, _ = sol[i]
            pts = []
            xr = lambda k: xs[rr[k][1][2]] + off(i, k)
            yr = lambda k: ys[rr[k][1][1]] + off(i, k)
            # start
            first, last = rr[0], rr[-1]
            if sp == 'beam':
                r = L['beamrow'][e['source']]
                x0 = xr(0) if first[0] == 'v' else xs[path[0][2]]
                pts.append((x0, rowy[r][0]))
            else:
                r, c = L['pos'][e['source']]
                if sp in ('top', 'bottom'):
                    x0 = xr(0) if first[0] == 'v' else xs[2 * c + 1] + port_off.get((i, 0), 0)
                    pts.append((x0, rowy[r][0 if sp == 'top' else 1]))
                else:
                    y0 = (rowy[r][0] + rowy[r][1]) / 2 + port_off.get((i, 0), 0)
                    pts.append((xs[2 * c + 1] + (-cw / 2 if sp == 'left' else cw / 2), y0))
            if e['target'] in L['beamrow']:
                r2 = L['beamrow'][e['target']]
                x1 = xr(len(rr) - 1) if last[0] == 'v' else xs[path[-1][2]] + port_off.get((i, 1), 0)
                end = (x1, rowy[r2][1])
            else:
                r2, c2 = L['pos'][e['target']]
                if gp in ('top', 'bottom'):
                    x1 = xr(len(rr) - 1) if last[0] == 'v' else xs[2 * c2 + 1] + port_off.get((i, 1), 0)
                    end = (x1, rowy[r2][0 if gp == 'top' else 1])
                else:
                    end = (xs[2 * c2 + 1] + (-cw / 2 if gp == 'left' else cw / 2), (rowy[r2][0] + rowy[r2][1]) / 2 + port_off.get((i, 1), 0))
            px, py = pts[0]
            vert = sp in ('top', 'bottom', 'beam')
            for k in range(len(rr)):
                if rr[k][0] == 'h':
                    yy = yr(k)
                    if abs(py - yy) > 1e-6:
                        pts.append((px, yy))
                    py = yy
                else:
                    xx = xr(k)
                    if abs(px - xx) > 1e-6:
                        pts.append((xx, py))
                    px = xx
            ex, ey = end
            if gp in ('top', 'bottom', 'beam'):
                if abs(px - ex) > 1e-6:
                    pts.append((ex, py))
            else:
                if abs(py - ey) > 1e-6:
                    pts.append((px, ey))
            pts.append(end)
            q = [pts[0]]
            for p in pts[1:]:
                if abs(p[0] - q[-1][0]) + abs(p[1] - q[-1][1]) > 1e-6:
                    q.append(p)
            s = [q[0]]
            for a, b_, c_ in zip(q, q[1:], q[2:]):
                if not ((abs(a[0] - b_[0]) < 1e-6 and abs(b_[0] - c_[0]) < 1e-6) or (abs(a[1] - b_[1]) < 1e-6 and abs(b_[1] - c_[1]) < 1e-6)):
                    s.append(b_)
            s.append(q[-1])
            out[i] = s
        return out

    lane_of_run = {(i, k): key for key, items in lanes.items() for i, k, _, _ in items}
    # spread the ports that share a card side
    port_off = {}
    side = defaultdict(list)
    for i, (path, sp, gp, _) in sol.items():
        e = edges[i]
        if sp != 'beam' and not (sp in ('top', 'bottom') and runs[i][0][0] == 'v'):
            side[e['source'], sp].append((i, 0))
        if gp != 'beam' and not (gp in ('top', 'bottom') and runs[i][-1][0] == 'v'):
            side[e['target'], gp].append((i, 1))
        elif gp == 'beam' and runs[i][-1][0] != 'v':
            side['beam', path[-1]].append((i, 1))

    def crossings(P):
        segs = []
        for i, p in P.items():
            for a, b_ in zip(p, p[1:]):
                segs.append((i, a, b_))
        hs = [(i, a[1], min(a[0], b_[0]), max(a[0], b_[0])) for i, a, b_ in segs if abs(a[1] - b_[1]) < 1e-6]
        vs = [(i, a[0], min(a[1], b_[1]), max(a[1], b_[1])) for i, a, b_ in segs if abs(a[0] - b_[0]) < 1e-6]
        n = 0
        for i, y_, x0, x1 in hs:
            for j, x_, y0, y1 in vs:
                if i != j and x0 + 0.1 < x_ < x1 - 0.1 and y0 + 0.1 < y_ < y1 - 0.1:
                    n += 1
        for S in (hs, vs):                 # overlapping collinear runs are never acceptable
            for (i, c1, a0, a1), (j, c2, b0, b1) in itertools.combinations(S, 2):
                if i != j and abs(c1 - c2) < 2.5 and min(a1, b1) - max(a0, b0) > 2:
                    n += 6
        return n

    def spread():
        port_off.clear()
        P0 = build(track)
        for key, its in side.items():
            n = len(its)
            if n < 2:
                continue
            horizontal = key[0] == 'beam' or key[1] in ('top', 'bottom')
            def toward(t):
                i, end = t
                p = P0[i] if end == 0 else P0[i][::-1]
                far = p[min(2, len(p) - 1)]
                return far[0] if horizontal else far[1]
            its = sorted(its, key=lambda t: (toward(t), t))
            w = 26 if horizontal else 13
            for k, t in enumerate(its):
                port_off[t] = (k - (n - 1) / 2) * min(w, 120 / n if horizontal else 44 / n)
    spread()
    best = crossings(build(track))
    rnd = random.Random(seed)
    keys = [k for k in lanes if ntr[k] > 1]
    stale = 0
    while stale < patience and keys:
        key = keys[rnd.randrange(len(keys))]
        its = [(i, k) for i, k, _, _ in lanes[key]]
        old = {t: track[t] for t in its}
        a, b_ = rnd.randrange(ntr[key]), rnd.randrange(ntr[key])
        mode = rnd.random()
        if mode < 0.55:                    # swap two whole tracks
            for t in its:
                track[t] = b_ if old[t] == a else a if old[t] == b_ else old[t]
        else:                              # move one run to a free track
            t = its[rnd.randrange(len(its))]
            track[t] = b_
            span = {(i, k): (lo, hi) for i, k, lo, hi in lanes[key]}
            clash = [u for u in its if u != t and track[u] == b_ and not (span[u][1] < span[t][0] or span[t][1] < span[u][0])]
            for u in clash:
                track[u] = old[t]
            bad = any(u != v and track[u] == track[v] and not (span[u][1] < span[v][0] or span[v][1] < span[u][0]) for u in its for v in its)
            if bad:
                track.update(old)
                stale += 1
                continue
        spread()
        n = crossings(build(track))
        if n < best:
            best = n
            stale = 0
        else:
            stale += 1
            if n > best:
                track.update(old)
    spread()
    P = build(track)
    boxes = {}
    for i, (r, c) in L['pos'].items():
        boxes[i] = [round(xs[2 * c + 1] - cw / 2, 2), round(rowy[r][0], 2), cw, round(rowy[r][1] - rowy[r][0], 2)]
    gx = gutter / 2
    for b_, r in L['beamrow'].items():
        boxes[b_] = [round(margin + gx, 2), round(rowy[r][0], 2), round(W - margin - 2 * gx, 2), round(rowy[r][1] - rowy[r][0], 2)]
    bays = {}
    for o, cs in L['colof'].items():
        bays[o] = [round(xs[2 * cs[0]], 2), round(xs[2 * cs[-1] + 2], 2)]
    rows = [[round(a, 2), round(b_, 2)] for a, b_ in (rowy[r] for r in range(len(R)))]
    return dict(w=round(W, 2), h=round(H, 2), margin=margin, boxes=boxes, paths=[[[round(x_, 2), round(y_, 2)] for x_, y_ in P[i]] for i in range(len(edges))], bays=bays, rows=rows, rowkind=[list(r) for r in R], crossings=best)


def final(job):
    L, edges, sol, seed, kw = job
    g = geometry(L, edges, sol, seed=seed, **kw)
    bends = sum(len(p) - 2 for p in g['paths'])
    return (g['crossings'], bends, seed), g


def trial(job):
    nodes, edges, cols, ratio, firm, kw = job
    L = place(nodes, edges, cols)
    sol = route(L, edges)
    g = geometry(L, edges, sol, seed=1, patience=30, **kw)
    length = sum(abs(a[0] - b[0]) + abs(a[1] - b[1]) for p in g['paths'] for a, b in zip(p, p[1:]))
    empty = sum(1 for r in L['R'] if r[0] == 'cards') * L['C'] - len(L['pos'])
    return g['crossings'] + .25 * sum(len(p) - 2 for p in g['paths']) + length / 900 + .5 * empty + firm * abs(math.log(g['w'] / g['h'] / ratio)), tuple(cols.values()), g['crossings'], (g['w'], g['h']), L, sol


def main():
    from multiprocessing import Pool
    import hashlib
    cl = read_js('claims.js')
    nodes, edges = cl['nodes'], cl['edges']
    key = hashlib.sha256(json.dumps([[(n['id'], n['obligation'], n['status'], n['round'], n['short'], n['label'], bool(n['changes'])) for n in nodes], [(e['source'], e['target'], e['kind']) for e in edges], PLANE, read(os.path.abspath(__file__))]).encode()).hexdigest()
    try:
        if read_js('claims-layout.js').get('key') == key and '--force' not in sys.argv:
            print('layout: the graph and this script are unchanged, so the layout is kept')
            return
    except (OSError, ValueError):
        pass
    big = dict(card=(250, 104), need=needs(nodes, 250), beam=74, bar=50, margin=150, gutter=28, channel=28, step=8)
    sheets = {'screen': (1.2, 120, {}), 'print': (1.6, 30, big)}     # half a window, where the shape decides how large the words are; and a wide page
    with Pool(min(4, os.cpu_count() or 1)) as pool:
        jobs = [(k, (nodes, edges, c, r, f, dict(card=kw['card'], need=kw['need']) if kw else {})) for k, (r, f, kw) in sheets.items() for c in grids(nodes, edges, r, f)]
        res = pool.map(trial, [j for _, j in jobs], chunksize=1)
        pick = {k: min((t for (q, _), t in zip(jobs, res) if q == k), key=lambda t: t[:2]) for k in sheets}
        fin = [(k, (pick[k][4], edges, pick[k][5], s, dict(patience=260, **kw))) for k, (_, _, kw) in sheets.items() for s in range(1, 9)]
        res = pool.map(final, [j for _, j in fin], chunksize=1)
        out = {k: min((t for (q, _), t in zip(fin, res) if q == k), key=lambda t: t[0])[1] for k in sheets}
    L = pick['screen'][4]
    write_js('claims-layout.js', 'claimsLayout', dict(key=key, band=L['band'], level=L['level'], **out), 'Places of the claims, computed from the facts, and the routes of the relations.')
    for k in sheets:
        print('layout %s: columns %s, %.0f x %.0f, %d crossings' % (k, pick[k][1], out[k]['w'], out[k]['h'], out[k]['crossings']))


if __name__ == '__main__':
    main()
