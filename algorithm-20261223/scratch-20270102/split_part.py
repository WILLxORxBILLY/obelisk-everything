# Fork 3:46 AM, model Split (06-sprint30b/Native-rate-Fork-geometry-and-pivot.md, lines 160 to 200;
# 06-sprint30b/Fork-0130-to-0527-reconstruction.md, lines 44 to 66): ports A, B, C, D, positive pairs A-B and C-D
SP = [(0, 1), (2, 3)]
def Bs(x, y): return sum(((x >> i & 1) & (y >> j & 1)) ^ ((x >> j & 1) & (y >> i & 1)) for i, j in SP) % 2
def Ts(a, x): return x ^ a if Bs(a, x) else x
pA, pB, pC, pD = 1, 2, 4, 8
def fstates(actors, obs):
    cls = {x: obs(x) for x in range(16)}
    while True:
        new = {x: (cls[x],) + tuple(cls[Ts(a, x)] for a in actors) for x in range(16)}
        ids = {v: i for i, v in enumerate(sorted(set(new.values()), key=str))}
        new = {x: ids[new[x]] for x in range(16)}
        if len(set(new.values())) == len(set(cls.values())): return len(set(new.values()))
        cls = new
inside = {0, pA, pB, pC, pD, pA | pB, pC | pD}
res = {M: fstates([pA, pB, pC, pD, M], lambda x: Bs(pA, x)) for M in range(16)}
report("Fork 3:46 AM: with turns by the four ports plus one added actor and an observation inside the A-B region, the observable-future states number 4 for 0, A, B, C, D, A+B, C+D and 16 for each of the nine mixed actors, as in the record's table (the observation is my reading)",
       all(res[M] == (4 if M in inside else 16) for M in range(16)))
rd = lambda x: tuple(Bs(p, x) for p in (pA, pB, pC, pD))
M = pB | pC
upd = all((lambda r, s: s == ((r[0] + r[1] + r[2]) % 2, r[1], r[2], (r[3] + r[1] + r[2]) % 2))(rd(x), rd(Ts(M, x))) for x in range(16))
report("Fork 3:46 AM: B+C compares [1,0,0,1] with A, B, C, D, and its turn updates the readings as a' = a+b+c, b' = b, c' = c, d' = d+b+c (so a'+d' = a+d)",
       list(rd(M)) == [1, 0, 0, 1] and upd)
