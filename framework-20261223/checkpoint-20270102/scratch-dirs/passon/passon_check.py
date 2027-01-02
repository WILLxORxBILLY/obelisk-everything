# My own check of Finster's pass-on count (run 103), from its description alone.
# (a) N cells, each holds one fact (its group). Each step: a random ordered pair (c, d), d reads c.
#     With chance s, d leaves its group and joins c's group. Else c and d both leave their groups and form a new group of two.
#     Measure: the mean over cells of the size of its group, after a burn-in. Finster's formula: 1 + 1/(2 (1 - s)).
# (b) Fresh readers: a group of size k gains one with chance s and loses one with chance 1 - s; survival from 2 copies
#     should be 1 - ((1 - s)/s)^2 for s > 1/2 (gambler's ruin).
import random
def part_a(N, s, steps, seed):
    rnd = random.Random(seed)
    grp = list(range(N)); members = {i: {i} for i in range(N)}; nxt = N
    def leave(x):
        g = grp[x]; members[g].discard(x)
        if not members[g]: del members[g]
    tot = 0.0; cnt = 0
    for t in range(steps):
        c, d = rnd.sample(range(N), 2)
        if rnd.random() < s:
            if grp[d] != grp[c]:
                leave(d); grp[d] = grp[c]; members[grp[c]].add(d)
        else:
            leave(c); leave(d); grp[c] = grp[d] = nxt; members[nxt] = {c, d}; nxt += 1
        if t > steps // 2 and t % N == 0:
            tot += sum(len(members[grp[i]]) for i in range(N)) / N; cnt += 1
    return tot / cnt
def part_b(s, trials, seed, cap=200):
    rnd = random.Random(seed); live = 0
    for _ in range(trials):
        k = 2
        while 0 < k < cap: k += 1 if rnd.random() < s else -1
        live += (k >= cap)
    return live / trials
for s in (1/3, 0.5, 0.8, 0.9, 0.95):
    a = part_a(3000, s, 3000*400, 17)
    print("(a) s = %.3f: mean group size %.2f, formula %.2f" % (s, a, 1 + 1/(2*(1-s))))
for s in (0.55, 0.6, 0.75, 0.9):
    print("(b) s = %.2f: two copies live on %.3f, formula %.3f" % (s, part_b(s, 20000, 5), 1 - ((1-s)/s)**2))
