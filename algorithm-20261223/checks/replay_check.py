"""Own replays of counts the Drive syntheses report. Agent-written 2026-12-23.
Reimplements from the stated rules; runs no file from the collection. python3 -I replay_check.py"""
import itertools
OK=[]
def check(name,c): OK.append(c); print(f"{len(OK):2d} {'PASS' if c else 'FAIL'} {name}")

# 1. All-length memory theorem (EXECUTION-SETTLEMENT §III): guarded adjacent crossing on n ordered slots.
def classes(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    def B(t,i,j): return 0 if i==j else t[pairs.index((min(i,j),max(i,j)))]
    def step(t,i):
        b=B(t,i,i+1)
        if not b: return b,t
        # slot i gets x+y, slot i+1 gets x (x old slot i, y old slot i+1)
        new={}
        for (a,c) in pairs:
            def comb(s):  # profile of new slot s as set of old slots
                return {i,i+1} if s==i else ({i} if s==i+1 else {s})
            v=0
            for p in comb(a):
                for q in comb(c): v^=B(t,p,q)
            new[(a,c)]=v
        return b,tuple(new[p] for p in pairs)
    states=list(itertools.product([0,1],repeat=len(pairs)))
    acts=range(n-1)
    tr={s:[step(s,i) for i in acts] for s in states}
    cls={s:0 for s in states}
    while True:
        sig={s:tuple((o,cls[t]) for o,t in tr[s]) for s in states}
        ids={}; new={s:ids.setdefault(sig[s],len(ids)) for s in states}
        if len(ids)==len(set(cls.values())): return len(ids)
        cls=new
got=[classes(n) for n in range(1,7)]
check(f"guarded adjacent crossing, future classes n=1..6 = {got} (source: 1,2,7,50,788,26282)", got==[1,2,7,50,788,26282])

# 1b. The block formula of the same theorem: 2^(n(n-1)/2) = sum over compositions a of n of prod f[a_i] * 2^D(a),
# D = sum_{j>i+1} a_i a_j; then N(n) = sum over compositions of prod f[a_i].
def comps(n):
    if n==0: yield (); return
    for k in range(1,n+1):
        for c in comps(n-k): yield (k,)+c
f={}
for m in range(1,11):
    tot=2**(m*(m-1)//2); rest=0
    for a in comps(m):
        if a==(m,): continue
        D=sum(a[i]*a[j] for i in range(len(a)) for j in range(i+2,len(a)))
        pr=1
        for x in a: pr*=f[x]
        rest+=pr*2**D
    f[m]=tot-rest
N=[]
for n in range(1,11):
    t=0
    for a in comps(n):
        pr=1
        for x in a: pr*=f[x]
        t+=pr
    N.append(t)
check(f"block formula N(n), n=1..10 = {N}; matches brute force for n<=6, and the recurrence values 1771437, 237243586, 62930459236, 33085864561012 for n=7..10", N[:6]==got and N[6:]==[1771437,237243586,62930459236,33085864561012])
check(f"fixed-width memory for n=6: ceil(log2 {got[5]}) = {(got[5]-1).bit_length()} bits (source: 15)", (got[5]-1).bit_length()==15)

# 2. Task 85 (3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md): answer 2, leave both ready 3, restore 6.
from collections import deque
n5=5; P5=[(i,j) for i in range(n5) for j in range(i+1,n5)]   # lexicographic, least significant bit first
def bits(w): return tuple((w>>k)&1 for k in range(len(P5)))
def B5(t,i,j): return 0 if i==j else t[P5.index((min(i,j),max(i,j)))]
def req(t,j):
    b=B5(t,j,j+1)
    if not b: return 0,t
    comb=lambda s:{j,j+1} if s==j else ({j} if s==j+1 else {s})
    return 1,tuple(sum(B5(t,p,q) for p in comb(a) for q in comb(c))%2 for (a,c) in P5)
W=[726,1018,760,924,946,1016,916,734]; T0=tuple(bits(w) for w in W)
q=[B5(t,0,3) for t in T0]
def run(tup,j): return [req(t,j) for t in tup]
def shortest(tup,orig,goal,cap=12):  # common-reply path from a branch tuple to its goal
    seen={tup}; dq=deque([(tup,0)])
    while dq:
        u,d=dq.popleft()
        if goal(u,orig): return d
        if d==cap: continue
        for j in range(n5-1):
            r=run(u,j)
            if len({b for b,_ in r})!=1: continue
            v=tuple(x for _,x in r)
            if v not in seen: seen.add(v); dq.append((v,d+1))
    return None
goals={'answer':lambda u,o:True,
       'both ready':lambda u,o:all(B5(t,1,2) and B5(t,2,3) for t in u),
       'restore':lambda u,o:u==o}
res={}
for name,g in goals.items():
    best=None; seen={T0}; dq=deque([(T0,0)])
    while dq:
        u,d=dq.popleft()
        if best is not None and d>=best: continue
        for j in range(n5-1):
            r=run(u,j); rep=[b for b,_ in r]; v=tuple(x for _,x in r)
            if len(set(rep))==1:
                if v not in seen: seen.add(v); dq.append((v,d+1))
            elif all(rep[i]==q[i] for i in range(8)) or all(rep[i]!=q[i] for i in range(8)):
                ds=[]
                for side in (0,1):
                    idx=[i for i in range(8) if q[i]==side]
                    ds.append(shortest(tuple(v[i] for i in idx),tuple(T0[i] for i in idx),g))
                if None not in ds:
                    tot=d+1+max(ds); best=tot if best is None else min(best,tot)
    res[name]=best
check(f"Task 85 worst-case depths from scratch: {res} (source: 2, 3, 6)", res=={'answer':2,'both ready':3,'restore':6})

enc=lambda t:sum(b<<k for k,b in enumerate(t))
t=bits(726); a=req(req(t,1)[1],2)[1]; b=req(req(t,2)[1],1)[1]
check(f"world 726: orders 12 and 21 leave tables {enc(a)} and {enc(b)}; request 0 replies {req(a,0)[0]} and {req(b,0)[0]} (source: 885 and 404, request 0 distinguishes them)", (enc(a),enc(b))==(885,404) and req(a,0)[0]!=req(b,0)[0])

# Not replayed: GAMMA's 16-term-function claim (needs its substitution language).
print(f"\n{sum(OK)} of {len(OK)} replays pass")
