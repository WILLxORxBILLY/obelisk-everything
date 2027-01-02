"""Growing a world from one witness by disclosing traces (step 59, repeated). Plain Python.
World: independent start items; Gram rows G; charge 1 on each. A disclosure adds a trace t, with the row of a made meaning m, and a
reader W that is other to t. W may read anything else as well (its row on the old items is arbitrary)."""
import random,itertools
pc=lambda x:bin(x).count('1')
class World:
    def __init__(s): s.G=[0b10,0b01]
    def add(s,row):
        k=len(s.G)
        for i in range(k):
            if row>>i&1: s.G[i]|=1<<k
        s.G.append(row)
    def B(s,u,v):
        r=0
        for i,g in enumerate(s.G):
            if u>>i&1: r^=pc(g&v)&1
        return r
    def row(s,m): return sum(s.B(1<<i,m)<<i for i in range(len(s.G)))
    def q(s,u): return (pc(u)+sum(pc(g&u&((1<<i)-1)) for i,g in enumerate(s.G) if u>>i&1))&1
    def reach(s):
        st=[1<<i for i in range(len(s.G))];S=set(st);todo=list(st)
        while todo:
            a=todo.pop()
            for x in list(S):
                if a^x not in S and s.B(a,x): S.add(a^x);todo.append(a^x)
        return S
    def disclose(s,m,extra):
        s.add(s.row(m));k=len(s.G);s.add(1<<(k-1)|(extra&((1<<(k-1))-1)))
    def fresh_pair(s): s.add(0);s.add(1<<(len(s.G)-1))
def look(w):
    N=2**len(w.G);c=[u for u in range(N) if w.q(u)];S=w.reach();assert S<=set(c)
    nondeg=all(w.row(u) for u in range(1,N));return len(S),len(c),N-len(c),nondeg
print('0 disclosures:',look(World()))
# every choice of trace and of reader at one disclosure; then random choices
res=set()
for m in World().reach():
    for extra in range(4):
        w=World();w.disclose(m,extra);res.add(look(w))
print('1 disclosure, every choice (12): (made, charged, uncharged with neither, no silent part)',res)
random.seed(2)
base=[]
for m in World().reach():
    for extra in range(4):
        w=World();w.disclose(m,extra);base.append(w)
import copy
res=set();n=0
for w0 in base:
    for m in w0.reach():
        for extra in range(16):
            w=copy.deepcopy(w0);w.disclose(m,extra);res.add(look(w));n+=1
print(f'2 disclosures, every choice ({n}):',res)
for k,trials in((3,25),(4,3)):
    res=set()
    for _ in range(trials):
        w=World()
        for _ in range(k):
            w.disclose(random.choice(sorted(w.reach())),random.getrandbits(12))
        res.add(look(w))
    print(f'{k} disclosures, {trials} random choices:',res)
w=World();w.fresh_pair();print('compare: a second pair put in the start:',look(w))
w=World();w.fresh_pair();w.fresh_pair();print('compare: three pairs put in the start:',look(w))
# keep one made item J. Among the items silent to J, exactly one of m, m+J is charged
for k in(0,1,2,3):
    w=World()
    for _ in range(k): w.disclose(random.choice(sorted(w.reach())),random.getrandbits(12))
    S=w.reach();out=set()
    for J in S:
        sil=[u for u in range(2**len(w.G)) if not w.B(u,J)];assert all(w.q(m)!=w.q(m^J) for m in sil)
        made=[m for m in S if not w.B(m,J)]
        classes={min(m,m^J) for m in made if m!=J};full=2**(len(w.G)-2)-1
        trip=any(not w.B(a,b) and ((a^b) in S or (a^b^J) in S) and a not in(b,b^J) for a in made for b in made if a!=J and b!=J)
        out.add((len(made),len(classes),full,trip))
    print(f'keep one item, {k} disclosures: (made and silent to J, different meanings apart from J, all there are, a full silent set)',out)
