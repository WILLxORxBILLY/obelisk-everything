PATH = [(0, 1), (1, 2), (2, 3)]       # A-B-C-D, positive comparisons on the path
def Bp(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in PATH) % 2
def Tp(a, x): return x ^ a if Bp(a, x) else x
def fst(actors, obs):
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[Tp(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
A, B, C, D = 1, 2, 4, 8
obsA = lambda x: Bp(A, x)
print([fst(acts, obsA) for acts in ([], [B], [B, C], [B, C, D])])
print([fst(acts, lambda x: x >> 1 & 1) for acts in ([], [B], [B, C], [B, C, D])])
