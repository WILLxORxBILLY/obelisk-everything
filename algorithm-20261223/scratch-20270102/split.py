import itertools
# ports A,B,C,D = bits 0..3; positive comparisons A-B and C-D
PAIRS = [(0, 1), (2, 3)]
def Bf(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in PAIRS) % 2
def T(a, x): return x ^ a if Bf(a, x) else x
A, Bp, C, D = 1, 2, 4, 8
names = {0: "Zero", A: "A", Bp: "B", C: "C", D: "D", A|Bp: "A+B", C|D: "C+D", A|C: "A+C", A|D: "A+D", Bp|C: "B+C", Bp|D: "B+D",
         A|Bp|C: "A+B+C", A|Bp|D: "A+B+D", A|C|D: "A+C+D", Bp|C|D: "B+C+D", 15: "A+B+C+D"}
def states(actors, obs):
    # refine profiles by observation, then by successor classes under every actor (Moore minimization)
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[T(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
obsmap = {"reading a": lambda x: Bf(A, x), "readings a,b": lambda x: (Bf(A, x), Bf(Bp, x)), "reading a+d": lambda x: Bf(A, x) ^ Bf(D, x),
          "profile bit A": lambda x: x & 1}
want = {0: 4, A: 4, Bp: 4, C: 4, D: 4, A|Bp: 4, C|D: 4}
for oname, ob in obsmap.items():
    res = {M: states([A, Bp, C, D, M], ob) for M in names}
    ok = all(res[M] == (want[M] if M in want else 16) for M in names)
    print(f"{oname:14s}", ok, [res[M] for M in names])
