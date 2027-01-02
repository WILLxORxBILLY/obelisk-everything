# Rings of THREE things only, and not the rings round a link of Ellis's net. Things made when each two are compared once, in step: what does ONE deep thing have behind it? Two linked pairs (four in a row). Exact for depth <= 4, by lot for 5 to 9.
import random
B=None
def frame(G):
    m=len(G); T=[[sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1 for q in range(1<<m)] for p in range(1<<m)]; return T
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]
B=frame(path(4)); random.seed(7)
class Th:
    __slots__=('a','b','m','d','n'); N=0
    def __init__(s,a,b,m,d): s.a,s.b,s.m,s.d=a,b,m,d; s.n=Th.N; Th.N+=1
start=[Th(None,None,1<<i,0) for i in range(4)]; table={}
def join(a,b):                                   # each two once: who goes first is settled by lot, once for all, when they first meet
    k=(a.n,b.n) if a.n<b.n else (b.n,a.n)
    if k not in table:
        u,v=(a,b) if random.random()<.5 else (b,a); table[k]=Th(u,v,a.m^b.m,1+max(a.d,b.d))
    return table[k]
L=[start]
for d in range(1,4):
    old=[t for l in L for t in l]; new=[]
    for i,a in enumerate(old):
        for b in old[i+1:]:
            if B[a.m][b.m] and max(a.d,b.d)==d-1: new.append(join(a,b))
    L.append(new)
print('each two once, in step | things of depth 0 to 3:',[len(l) for l in L])
def count(D):                                    # numbers by meaning, all up to depth D
    c=[0]*16
    for i in range(4): c[1<<i]=1
    st=c[:]; out=[c]
    for _ in range(D): c=[st[r]+sum(c[p]*c[p^r] for p in range(16) if B[p][p^r])//2 for r in range(16)]; out.append(c)
    return out
C=count(12)
def lot(d):                                      # one thing of depth just d, each with the same chance: both makers from the things up to d-1, one of them just d-1 deep. For depth >= 4 the pool is drawn, not listed
    if d<=3: return random.choice(L[d])
    while True:
        m1=pickm(d-1,True); m2=pickm(d-1,False)
        if B[m1][m2]: return join(make(d-1,m1,True),make(d-1,m2,False))
def pickm(d,just):
    w=[C[d][r]-(C[d-1][r] if just and d else 0) for r in range(16)]; return random.choices(range(16),w)[0]
def make(d,m,just):                              # a thing of meaning m, depth just d, or up to d
    while True:
        e=d
        if not just:
            w=[(C[i][m]-(C[i-1][m] if i else 0)) for i in range(d+1)]; e=random.choices(range(d+1),w)[0]
        if e<=3:
            Z=[t for t in L[e] if t.m==m]
            return random.choice(Z)
        for _ in range(1000):
            m1=pickm(e-1,True); m2=m1^m
            if B[m1][m2] and C[e-1][m2] and random.random()<C[e-1][m2]/max(C[e-1]): return join(make(e-1,m1,True),make(e-1,m2,False))
def past(z):
    S={}; todo=[z]
    while todo:
        t=todo.pop()
        if t.n not in S: S[t.n]=t; todo+=[x for x in (t.a,t.b) if x]
    return S
def triangles(S):                                # rings of three: three things, each two of them joined by a thing that is held
    nb={}
    for t in S.values():
        if t.a: nb.setdefault(t.a.n,set()).add(t.b.n); nb.setdefault(t.b.n,set()).add(t.a.n)
    return sum(len(nb[t.a.n]&nb[t.b.n]) for t in S.values() if t.a)//3
for d,k in ((2,0),(3,0),(4,200),(5,200),(6,100),(7,60),(8,40),(9,20)):
    Z=L[d] if not k else [lot(d) for _ in range(k)]; P=[past(z) for z in Z]
    for p in P: L2={(t.a.n,t.b.n) for t in p.values() if t.a}; assert not any((b,c) in L2 for c,b in L2)      # no twins
    made=[sum(1 for t in p.values() if t.a) for p in P]; tr=[triangles(p) for p in P]
    print(f'depth {d} | {len(Z)} things{" by lot" if k else ", all"} | made things behind one: {sum(made)/len(Z):8.1f} | rings of three behind one: {sum(tr)/len(Z):8.2f} | with at least one: {sum(1 for t in tr if t)}')
