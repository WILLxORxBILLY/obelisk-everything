"""Places the claim graph on a grid and routes its edges like wires on a schematic. Own code, Python 3 with numpy.
Deterministic: fixed seeds, no clock. Writes data/claims-layout.js.

Reading rules, all computed from dag.json and the layout itself:
  - one block of columns per obligation (O1 to O4), in that order; nodes of obligation "all" go in the band between the two beams;
  - three bands from the floor up: what is supplied; results below the verdict; what bears on the join;
  - a claim sits higher than every claim it rests on ("rests" edges go up);
  - the verdict Q and the open join Q-join are beams across all columns, because many claims of every column touch them;
  - depth (the third axis) is the reading round: collection metadata, not time in the theory.
The same routed polylines draw the 2D plate and the 3D view, so the front view of the 3D scene is the plate."""
import heapq, itertools, json, math, os, random, sys
from collections import defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

OBS = ['O1', 'O2', 'O3', 'O4']
BEAMS = ('Q', 'Q-join')


def bands(nodes, edges):
    """band of each node: 'sup', 'res' or 'join' (a claim whose only outgoing edges go to Q-join, or an 'all' claim)"""
    out = defaultdict(list)
    for e in edges:
        out[e['source']].append(e['target'])
    b = {}
    for n in nodes:
        if n['id'] in BEAMS:
            continue
        if n['status'] == 'supplied':
            b[n['id']] = 'sup'
        elif n['obligation'] == 'all' or (out[n['id']] and set(out[n['id']]) <= {'Q-join'}):
            b[n['id']] = 'join'
        else:
            b[n['id']] = 'res'
    return b


def grid(nodes, b):
    """how many columns each obligation gets, and how many rows each band gets"""
    cnt = {(o, k): sum(1 for n in nodes if n['id'] in b and n['obligation'] == o and b[n['id']] == k) for o in OBS + ['all'] for k in ('sup', 'res', 'join')}
    best = None
    for cols in itertools.product(range(1, 4), range(1, 4), range(2, 8), range(1, 4)):
        c = dict(zip(OBS, cols))
        rows = {k: max(math.ceil(cnt[o, k] / c[o]) for o in OBS) for k in ('sup', 'res', 'join')}
        tot = sum(cols)
        while rows['join'] * tot < sum(cnt[o, 'join'] for o in OBS + ['all']):
            rows['join'] += 1
        w, h = tot * 250, (sum(rows.values()) + 2) * 92
        waste = tot * sum(rows.values()) - len(b)
        score = 0.6 * waste + 16 * abs(math.log((w / h) / 1.85))
        if best is None or score < best[0]:
            best = (score, c, rows)
    return best[1], best[2]


def place(nodes, edges, seed=7, iters=160000):
    """simulated annealing over the grid cells of each band"""
    rnd = random.Random(seed)
    b = bands(nodes, edges)
    cols, rows = grid(nodes, b)
    colof = {}
    c = 0
    for o in OBS:
        colof[o] = list(range(c, c + cols[o]))
        c += cols[o]
    C = c
    # rows from the top: join beam, join rows, verdict beam, result rows, supplied rows
    R = [('beam', 'Q-join')] + [('cards', 'join')] * rows['join'] + [('beam', 'Q')] + [('cards', 'res')] * rows['res'] + [('cards', 'sup')] * rows['sup']
    bandrows = {k: [i for i, r in enumerate(R) if r == ('cards', k)] for k in ('join', 'res', 'sup')}
    beamrow = {r[1]: i for i, r in enumerate(R) if r[0] == 'beam'}
    byid = {n['id']: n for n in nodes}
    cells = {}
    for i, k in b.items():
        o = byid[i]['obligation']
        cells[i] = [(r, x) for r in bandrows[k] for x in (colof[o] if o != 'all' else range(C))]
    pos, used = {}, {}
    for i in sorted(b, key=lambda i: (byid[i]['obligation'] == 'all', len(cells[i]), i)):
        free = [q for q in cells[i] if q not in used]
        q = free[rnd.randrange(len(free))]
        pos[i] = q
        used[q] = i
    E = [(e['source'], e['target'], e['kind']) for e in edges]

    def xy(i, other=None):
        if i in beamrow:
            return (beamrow[i], pos[other][1] if other in pos else (C - 1) / 2)
        return pos[i]

    EI = defaultdict(list)
    for k, (a_, d_, _) in enumerate(E):
        EI[a_].append(k)
        EI[d_].append(k)
    plain = [a_ not in beamrow and d_ not in beamrow for a_, d_, _ in E]

    def ecost(k):
        a_, d_, kind = E[k]
        (r1, x1), (r2, x2) = xy(a_, d_), xy(d_, a_)
        t = (1.0 if kind == 'rests' else 0.8) * (1.6 * abs(x1 - x2) + abs(r1 - r2))
        if d_ in beamrow:
            t += 0.7 * abs(r1 - r2)
        if kind == 'rests' and r2 >= r1:
            t += 9 + 4 * (r2 - r1)
        if r1 == r2 and abs(x1 - x2) > 1:
            t += 1.5
        if x1 == x2 and abs(r1 - r2) > 1 and plain[k]:
            t += 0.8 * sum(1 for r in range(min(r1, r2) + 1, max(r1, r2)) if (r, x1) in used)
        return t

    def cross(k, l):
        if not (plain[k] and plain[l]):
            return 0.0
        (ay, ax), (by_, bx), (cy, cx), (dy, dx) = pos[E[k][0]], pos[E[k][1]], pos[E[l][0]], pos[E[l][1]]
        if E[k][0] in E[l][:2] or E[k][1] in E[l][:2]:
            return 0.0
        d1 = (bx - ax) * (cy - ay) - (by_ - ay) * (cx - ax)
        d2 = (bx - ax) * (dy - ay) - (by_ - ay) * (dx - ax)
        if d1 * d2 >= 0:
            return 0.0
        d3 = (dx - cx) * (ay - cy) - (dy - cy) * (ax - cx)
        d4 = (dx - cx) * (by_ - cy) - (dy - cy) * (bx - cx)
        return 2.2 if d3 * d4 < 0 else 0.0

    def part(ids_):
        """the share of the total cost that depends on where these claims are"""
        K = sorted({k for i in ids_ for k in EI[i]})
        t = sum(ecost(k) for k in K) + sum(0.15 * abs(pos[i][1] - (C - 1) / 2) for i in ids_ if byid[i]['obligation'] == 'all')
        S = set(K)
        for n_, k in enumerate(K):
            for l in range(len(E)):
                if l not in S:
                    t += cross(k, l)
            for l in K[n_ + 1:]:
                t += cross(k, l)
        return t

    def cost():
        return sum(ecost(k) for k in range(len(E))) + sum(cross(k, l) for k in range(len(E)) for l in range(k + 1, len(E))) + sum(0.15 * abs(pos[i][1] - (C - 1) / 2) for i in pos if byid[i]['obligation'] == 'all')

    cur = cost()
    best = (cur, dict(pos))
    T = 4.0
    cool = (0.03 / T) ** (1.0 / (0.8 * iters))
    ids = sorted(b)
    for it in range(iters):
        i = ids[rnd.randrange(len(ids))]
        q = cells[i][rnd.randrange(len(cells[i]))]
        p = pos[i]
        if q == p:
            continue
        j = used.get(q)
        if j is not None and p not in cells[j]:
            continue
        mv = [i] if j is None else [i, j]
        was = part(mv)
        pos[i] = q
        used[q] = i
        if j is not None:
            pos[j] = p
            used[p] = j
        else:
            del used[p]
        new = cur + part(mv) - was
        if new <= cur or rnd.random() < math.exp((cur - new) / T):
            cur = new
            if cur < best[0] - 1e-9:
                best = (cur, dict(pos))
        else:
            pos[i] = p
            used[p] = i
            if j is not None:
                pos[j] = q
                used[q] = j
            else:
                del used[q]
        T = max(0.03, T * cool)
    pos.clear()
    pos.update(best[1])
    used.clear()
    used.update({tuple(v): k for k, v in pos.items()})
    best = (cost(), dict(pos))
    return dict(pos=best[1], cost=best[0], C=C, R=R, colof=colof, beamrow=beamrow, band=b)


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
                    if R[r][0] == 'beam':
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


def geometry(L, edges, sol, card=(214, 64), beam=58, gutter=26, channel=24, step=7.5, seed=5, patience=400):
    """tracks inside channels and gutters, then real coordinates. Returns node boxes and edge polylines (y down)."""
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
    xg = []
    x = 0.0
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
            hh = beam if R[h][0] == 'beam' else chh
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
        boxes[i] = [round(xs[2 * c + 1] - cw / 2, 2), round(rowy[r][0], 2), cw, chh]
    gx = gutter / 2
    for b_, r in L['beamrow'].items():
        boxes[b_] = [round(gx, 2), round(rowy[r][0], 2), round(W - 2 * gx, 2), beam]
    bays = {}
    for o, cs in L['colof'].items():
        bays[o] = [round(xs[2 * cs[0]], 2), round(xs[2 * cs[-1] + 2], 2)]
    rows = [[round(a, 2), round(b_, 2)] for a, b_ in (rowy[r] for r in range(len(R)))]
    return dict(w=round(W, 2), h=round(H, 2), boxes=boxes, paths=[[[round(x_, 2), round(y_, 2)] for x_, y_ in P[i]] for i in range(len(edges))], bays=bays, rows=rows, rowkind=[list(r) for r in R], crossings=best)


def trial(job):
    nodes, edges, seed, iters = job
    L = place(nodes, edges, seed=seed, iters=iters)
    sol = route(L, edges)
    g = geometry(L, edges, sol, seed=seed, patience=150)
    bends = sum(len(p) - 2 for p in g['paths'])
    length = sum(abs(a[0] - b[0]) + abs(a[1] - b[1]) for p in g['paths'] for a, b in zip(p, p[1:]))
    return (30 * g['crossings'] + 6 * bends + length / 60, seed, L, sol, g, bends, length)


def final(job):
    L, edges, sol, seed, kw = job
    return geometry(L, edges, sol, seed=seed, patience=420, **kw)


def main():
    from multiprocessing import Pool
    import hashlib
    cl = read_js('claims.js')
    nodes, edges = cl['nodes'], cl['edges']
    key = hashlib.sha256(json.dumps([[(n['id'], n['obligation'], n['status'], n['round']) for n in nodes], [(e['source'], e['target'], e['kind']) for e in edges], read(os.path.abspath(__file__))]).encode()).hexdigest()
    try:
        if read_js('claims-layout.js').get('key') == key and '--force' not in sys.argv:
            print('layout: the graph and this script are unchanged, so the layout is kept')
            return
    except (OSError, ValueError):
        pass
    with Pool(min(4, os.cpu_count() or 1)) as pool:
        cand = []
        for t in pool.imap_unordered(trial, [(nodes, edges, s, 30000) for s in range(1, 13)]):
            cand.append(t)
            print('  seed %d: cost %.1f, crossings %d, bends %d, wire %.0f, score %.0f' % (t[1], t[2]['cost'], t[4]['crossings'], t[5], t[6], t[0]), flush=True)
        cand.sort(key=lambda t: (t[0], t[1]))
        _, seed, L, sol = cand[0][:4]
        g, pr = pool.map(final, [(L, edges, sol, seed, {}), (L, edges, sol, seed, dict(card=(250, 104), beam=74, gutter=28, channel=28, step=8))])
    write_js('claims-layout.js', 'claimsLayout', dict(key=key, seed=seed, band=L['band'], screen=g, print=pr), 'Grid places and wire routes for the claim graph.')
    print('layout: seed %d, %d x %d, %d crossings on screen, %d on the plate' % (seed, g['w'], g['h'], g['crossings'], pr['crossings']))


if __name__ == '__main__':
    main()
