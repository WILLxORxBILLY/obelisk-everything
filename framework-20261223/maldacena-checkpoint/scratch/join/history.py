from collections import deque
import math
def grow(adj, start, R):
    d = {start: 0}; q = deque([start])
    while q:
        u = q.popleft()
        if d[u] >= R: continue
        for w in adj(u):
            if w not in d: d[w] = d[u] + 1; q.append(w)
    return [sum(1 for x in d.values() if x <= r) for r in range(R + 1)]
def dim(ball):  # growth exponent between r = R/2 and R
    R = len(ball) - 1; return math.log(ball[R] / ball[R // 2]) / math.log(2)
# (a) three charges at fixed places, light from charge i at time t meets charge i+1 at time t + 2 (and comes in from i-1)
def adj_a(e):
    i, t = e; return [(i, t - 1), (i, t + 1), ((i + 1) % 3, t + 2), ((i - 1) % 3, t - 2)]
# (b) charges filling a line: light from (x, t) meets x+1 at t+1 (and comes in from x-1)
def adj_b(e):
    x, t = e; return [(x, t - 1), (x, t + 1), (x + 1, t + 1), (x - 1, t - 1)]
# (c) charges filling a plane: light from (x, y, t) alternates by the time's parity, to x+1 or to y+1, at t+1 (one light tie out per step)
def adj_c(e):
    x, y, t = e; out = [(x, y, t - 1), (x, y, t + 1)]
    out.append((x + 1, y, t + 1) if t % 2 == 0 else (x, y + 1, t + 1))
    # the light that comes in
    out.append((x - 1, y, t - 1) if (t - 1) % 2 == 0 else (x, y - 1, t - 1))
    return out
for name, adj, s in (("three charges", adj_a, (0, 0)), ("a line of charges", adj_b, (0, 0)), ("a plane of charges", adj_c, (0, 0, 0))):
    b = grow(adj, s, 40); print(name, "ball at 10, 20, 40:", b[10], b[20], b[40], "growth exponent %.2f" % dim(b))
