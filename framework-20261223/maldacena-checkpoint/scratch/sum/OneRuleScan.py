"""What is a made thing [u, v] to w? All 16 tables, tried out. Step 184. Agent-written, Dec 30, 2026 (Maldacena session).
A table gives the answer from (is u other to w, is v other to w). For every linked start of 2 to 4 items, make all things up to 3 deep on two items, 2 deep on more
([u, v] only for u and v that are other), work out every comparison, and see whether
 F2 holds: what a is to b, b is to a; nothing is other to itself;
 the first thing made of two items, x and y, is really new as x and y see it: not nothing, not x, not y."""
import itertools
names = {(0,0,0,0): "never", (0,0,0,1): "when both are", (0,1,1,1): "when either is", (0,1,1,0): "when just one is", (1,0,0,1): "when both or neither are", (1,1,1,1): "always", (1,1,1,0): "unless both are",
         (1,0,0,0): "when neither is", (0,0,1,1): "as the first", (0,1,0,1): "as the second", (1,1,0,0): "not as the first", (1,0,1,0): "not as the second", (0,0,1,0): "first and not second",
         (0,1,0,0): "second and not first", (1,0,1,1): "first or not second", (1,1,0,1): "second or not first"}
def starts():
    for n in (2, 3, 4):
        prs = list(itertools.combinations(range(n), 2))
        for m in range(1 << len(prs)):
            b = {(i, j): 0 for i in range(n) for j in range(n)}
            for k, (i, j) in enumerate(prs): b[i, j] = b[j, i] = m >> k & 1
            s = {0}; t = [0]
            while t:
                a = t.pop()
                for c in range(n):
                    if b[a, c] and c not in s: s.add(c); t.append(c)
            if len(s) == n: yield n, b
def works(t, n, b):
    memo = {}
    def D(c, d):
        if (c, d) in memo: return memo[c, d]
        if isinstance(c, tuple): r = t[2 * D(c[0], d) + D(c[1], d)]
        elif isinstance(d, tuple): r = t[2 * D(d[0], c) + D(d[1], c)]      # by the symmetry that is asked, opened from the other side
        else: r = b[c, d]
        memo[c, d] = r; return r
    all_ = list(range(n))
    for _ in range(3 if n == 2 else 2):
        new = [(u, v) for u in all_ for v in all_ if D(u, v) and (u, v) not in all_]
        all_ = list(dict.fromkeys(all_ + new))
        if len(all_) > 220: all_ = all_[:220]
    f2 = all(D(c, c) == 0 for c in all_) and all(D(c, d) == D(d, c) for c in all_ for d in all_)
    x, y = next((i, j) for i in range(n) for j in range(n) if b[i, j]); z = (x, y); zz = (D(z, x), D(z, y))
    return f2, zz not in ((0, 0), (b[x, x], b[x, y]), (b[y, x], b[y, y]))
S = list(starts()); left = []
print(len(S), "linked starts of 2 to 4 items")
for t in itertools.product((0, 1), repeat=4):
    r = [works(t, n, b) for n, b in S]; f2 = sum(a for a, _ in r); new = all(c for _, c in r)
    print(f"  other {names[t]:26s} F2 holds on {f2:2d} starts; the first made thing is new: {'yes' if new else 'no'}")
    if f2 == len(S) and new: left.append(names[t])
print("left:", left); print("as proved" if left == ["when just one is"] else "NOT as proved")
