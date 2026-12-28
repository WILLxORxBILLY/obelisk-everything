# Agent-written, 2026-12-28. G and K fix the wiring, for any number of expressions (README, "G and K fix the wiring, for any
# number"). Own code, no libraries. The construction of the written proof, run: it rebuilds every star (the expressions at a
# port) from G and K alone, using K only for pairs and triples; and again from readings after one turn alone. A wiring up to
# renaming of ports is its collection of stars. Checked against the true stars on every wiring of 1 to 5 expressions and on
# random wirings of up to 40 expressions, with the ports renamed at random.
import itertools, random
random.seed(2812)
def stars_true(edges):
    ports={}
    for i,(a,b) in enumerate(edges):
        for v in (a,b): ports.setdefault(v,set()).add(i)
    return sorted(tuple(sorted(s)) for s in ports.values())
def rebuild(n, O, triangle):
    # O[i][j]: shared ports, 0, 1 or 2. triangle(i, j, k): i, j share one port, k meets each once; True when the three cancel
    S1=set()
    for i in range(n):
        for j in range(i+1,n):
            if O[i][j]==1:
                s={i,j}
                for k in range(n):
                    if k in (i,j) or O[i][k]==0 or O[j][k]==0: continue
                    if O[i][k]==2 or O[j][k]==2 or not triangle(i,j,k): s.add(k)      # parallel_in_star, star_test
                S1.add(tuple(sorted(s)))
    out=list(S1); seen=set()
    for i in range(n):
        Q=tuple(sorted({i}|{j for j in range(n) if O[i][j]==2}))
        if Q in seen: continue
        seen.add(Q); c=sum(1 for s in S1 if Q[0] in s)
        out+= [Q]*(2-c)                                                            # ports with one neighbour only
    return sorted(out)
def masks(edges): return [(1<<a)|(1<<b) for a,b in edges]
def from_GK(edges):
    m=masks(edges); n=len(m)
    G=[[bin(m[i]&m[j]).count('1')&1 for j in range(n)] for i in range(n)]
    inK=lambda S: (lambda v: v==0)(eval_xor(m,S))
    O=[[2 if i!=j and inK((i,j)) else G[i][j] for j in range(n)] for i in range(n)]               # pair_in_K
    return rebuild(n,O,lambda i,j,k: inK((i,j,k)))
def eval_xor(m,S):
    v=0
    for i in S: v^=m[i]
    return v
def from_turns(edges):
    m=masks(edges); n=len(m)
    ov=lambda x,y: bin(x&y).count('1')
    O=[[ov(m[i],m[j]) if i!=j else 0 for j in range(n)] for i in range(n)]
    def triangle(i,j,k):                     # one turn T_i(j), then read j with k: 2 means a triangle, 0 a common port (turn_test)
        newj=m[j]^m[i]; return ov(newj,m[k])==2
    return rebuild(n,O,triangle)
def configs(n):
    out=set()
    def rec(edges,p):
        if len(edges)==n: out.add(tuple(edges)); return
        for a,b in itertools.combinations(range(p),2): rec(edges+[(a,b)],p)
        for a in range(p): rec(edges+[(a,p)],p+1)
        rec(edges+[(p,p+1)],p+2)
    rec([],0); return out
yn=lambda c:'yes' if c else 'no'
for n in range(1,6):
    cl=configs(n); okGK=all(from_GK(list(e))==stars_true(e) for e in cl); okT=all(from_turns(list(e))==stars_true(e) for e in cl)
    print(f'{n} expressions, every wiring ({len(cl)} named, before renaming): the stars rebuilt from G and K are the true ones: {yn(okGK)}; from one-turn readings: {yn(okT)}')
okGK=okT=True; tried=0; par=iso=0
for _ in range(2000):
    n=random.randint(1,40); P=random.randint(2,30)
    edges=[tuple(random.sample(range(P),2)) for _ in range(n)]
    ren=list(range(P)); random.shuffle(ren); edges=[(ren[a],ren[b]) for a,b in edges]
    okGK&= from_GK(edges)==stars_true(edges); okT&= from_turns(edges)==stars_true(edges); tried+=1
    par+= len({frozenset(e) for e in edges})<n
print(f'{tried} random wirings, 1 to 40 expressions on 2 to 30 ports, ports renamed at random ({par} with parallel expressions): rebuilt from G and K: {yn(okGK)}; from one-turn readings: {yn(okT)}')
