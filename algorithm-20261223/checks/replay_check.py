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

# Not replayed: GAMMA's 16-term-function claim (needs its substitution language) and Task 85 (needs the eight world tables).
print(f"\n{sum(OK)} of {len(OK)} replays pass")
