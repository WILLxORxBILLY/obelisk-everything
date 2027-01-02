import itertools
def B(u, v): return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(2)) & 1
# literal relation of lifts (g_a + g_b)(g_c + g_d) vs reverse: depends only on commutation of the four parents
def rel(a, b, c, d):
    cr = [B(a, c), B(a, d), B(b, c), B(b, d)]
    return "commute" if cr == [0]*4 else ("anticommute" if cr == [1]*4 else "none")
def rank(vs):
    bs = []
    for v in vs:
        for x in bs: v = min(v, v ^ x)
        if v: bs.append(v)
    return len(bs)
world = range(1, 16)
stats = {}
for a, b in itertools.combinations(world, 2):
    if not B(a, b): continue
    for c, d in itertools.combinations(world, 2):
        if not B(c, d) or len({a, b, c, d}) < 4 or rank([a, b, c, d]) < 4: continue
        me, mf = a ^ b, c ^ d
        # pasts that join the two makings with one more act on each side: A = [me, t], B = [mf, u]; or directly [me, mf]
        reads = set()
        if B(me, mf): reads.add("opposite (direct)")
        for t in world:
            if not B(me, t): continue
            for u in world:
                if not B(mf, u): continue
                reads.add("opposite" if B(me ^ t, mf ^ u) else "none")
        r = rel(a, b, c, d); stats.setdefault(r, {}); key = tuple(sorted(reads)); stats[r][key] = stats[r].get(key, 0) + 1
for r, v in stats.items(): print(r, v)
# the specific pasts
print("chart pair e=(1,2), f=(7,11):", rel(1,2,7,11), "A=[m_e,1]:", 3^1, "B=[m_f,7]:", 12^7, "other:", B(2, 11), "| alt B=[m_f,4]:", 12^4, "other:", B(2, 8))
print("commuting pair e=(1,2), f=(4,8):", rel(1,2,4,8), "A=[m_e,5]:", 3^5, "B=[m_f,4]:", 12^4, "other:", B(6, 8), "| valid:", B(3,5), B(12,4))
