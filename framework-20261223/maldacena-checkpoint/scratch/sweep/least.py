import sys
def form(m): return lambda u, v: sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(m)) & 1
def beta(m):
    def b(u, v):
        s = 0
        for i in range(2*m):
            if u >> i & 1:
                for j in range(2*m):
                    if v >> j & 1 and (i == j or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    return b
def build(m, start, D):
    B, bt = form(m), beta(m); things = [(s, 0, 0, 0) for s in start]; n_last = len(things)
    for d in range(1, D + 1):
        lo = len(things) - n_last; new = []
        for i, a in enumerate(things):
            for j, b in enumerate(things):
                if (i >= lo or j >= lo) and B(a[0], b[0]): new.append((a[0] ^ b[0], a[1] ^ b[1] ^ bt(a[0], b[0]), a[2] + b[2] + 1, d))
        things += new; n_last = len(new)
    return things
for name, m, start, D in (("one pair", 1, [1, 2], 4), ("linked", 2, [1, 2, 4, 8, 5], 3), ("pairs alone", 2, [1, 2, 4, 8], 3)):
    th = build(m, start, D); cls = {}
    for t in th: cls.setdefault((t[0], t[1], t[3]), set()).add(t[2])
    law = {}; viol = 0
    for (mean, sg, d), acts in cls.items():
        par = {a % 2 for a in acts}; lo = min(acts)
        assert len(par) == 1
        pred = d if (d % 2) == par.pop() else d + 1
        if lo != pred: viol += 1
        law.setdefault((lo - d), 0); law[lo - d] += 1
    print(name, f"depth <= {D}: {len(cls)} records; least acts - depth: {law}; records where least != (depth, or depth + 1 to fix the parity): {viol}")
