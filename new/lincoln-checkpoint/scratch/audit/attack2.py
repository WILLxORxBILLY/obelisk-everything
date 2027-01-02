import itertools, random, numpy as np
from collections import Counter
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit/attack1.py').read().split("print('--- C4")[0])
rnd=random.Random(7)
def tot(L,n=1): return sum((i.M for i in L),np.zeros((2**n,2**n),int))
def left(L,K,w,n=1): return sum((w(i,j)*(i.M@j.M) for i in L for j in K),np.zeros((2**n,2**n),int))
print('=== C2: total kept for every collection. Unknown w on every ordered pair of items, exact linear solve')
for n,ms in ((1,[IS,ISNT,BOTH,NOT]),(2,[(a,b) for a in range(4) for b in range(4)][:9])):
    it=[Item(m,s,0,n) for m in ms for s in (1,-1)]; N=len(it); R=[]
    for i in range(N):
        for j in range(i,N):
            D=it[i].M@it[j].M; E=it[j].M@it[i].M
            for c in range(4**n):
                r=np.zeros(N*N,int); r[i*N+j]+=D.flat[c]
                if j!=i: r[j*N+i]+=E.flat[c]
                if r.any(): R.append(r)
    z=forced_zero(R,N*N); sil={i*N+j for i in range(N) for j in range(N) if not B(it[i].m,it[j].m)}
    keep=[p for p in range(N*N) if p not in z]; A=[r[keep] for r in R if r[keep].any()]; npos=(N*N-len(sil))//2
    print(f'  {n} pair(s): silent = exactly the forced zeros: {z==sil}; free weights {null(A,len(keep))} = unordered positive pairs {npos}')
    print('   if a weight could be negative, free weights would be',null(R,N*N),'(so "never negative" is needed)')
print('  without a sign (counting items, or XOR of meanings):')
allw=lambda i,j:1; pos=lambda i,j:B(i.m,j.m); sil=lambda i,j:1-B(i.m,j.m)
def xorleft(L,w):
    t=(0,0)
    for i in L:
        for j in L:
            if w(i,j)%2: t=add(t,add(i.m,j.m))
    return t
pool=[Item(m,s,0,1) for m in (IS,ISNT,BOTH) for s in (1,-1)]
for nm,w in (('every positive',pos),('every silent',sil),('everything',allw)):
    print(f'   law "{nm}": XOR total moved in',sum(xorleft(rnd.choices(pool,k=rnd.randint(1,5)),w)!=(0,0) for _ in range(300)),'of 300; item count grew whenever it performed anything')
print('  a law that also reads what else is present:')
L=[Item(IS,1,0,1),Item(IS,1,1,1),Item(IS,-1,2,1)]
w=lambda i,j:int(i is L[0] and j is not i)
print('   collection {+is,+is,-is}, first acts on the other two (all silent): traces left',2,'| total changed:',left(L,L,w).any())
print('=== C3')
def onto(P,Q,w,n): return left(P,Q,w,n)
for n in (1,2,3):
    bad=badh=cnt=0
    ms=[(a,b) for a in range(2**n) for b in range(2**n) if a or b]
    rw={(a,b):rnd.randrange(3) for a in ms for b in ms}      # an arbitrary law that reads meanings only
    for _ in range(150):
        g=lambda:Item(rnd.choice(ms),rnd.choice((1,-1)),rnd.randrange(2),n)
        P=[g() for _ in range(3)]; Q=[g() for _ in range(3)]
        def hide(S):
            a=g(); return S+[a,Item(a.m,-a.s,1-a.h,n)]
        P2,Q2=hide(P),hide(Q)
        any_=lambda i,j:rw[(i.m,j.m)]; hist=lambda i,j:B(i.m,j.m)*(1-i.h)
        bad+= (onto(P,Q,any_,n)!=onto(P2,Q2,any_,n)).any(); badh+=(onto(P,Q,hist,n)!=onto(P2,Q2,hist,n)).any()
        cnt+= sum(pos(i,j) for i in P for j in Q)!=sum(pos(i,j) for i in P2 for j in Q2)
    print(f'  {n} pair(s): same totals, different insides. Signed trace total differed: random meaning-only law {bad}/150, history-reading law {badh}/150. NUMBER of traces differed ("every positive"): {cnt}/150')
print('=== C5: 512 yes/no laws, my matrices')
M3=[IS,ISNT,BOTH]; prs=list(itertools.product(M3,M3)); it=[Item(m,s,0,1) for m in M3 for s in (1,-1)]
RR=lift_rows(it); N=6
def full(t):
    d=dict(zip(prs,t)); return np.array([d[(i.m,j.m)] for i in it for j in it])
RA=np.array(RR); lift=[]; quiet=[]; quiet0=[]
S=[(i,) for i in it]+list(itertools.combinations(it,2))+list(itertools.combinations(it,3))
for t in itertools.product((0,1),repeat=9):
    v=full(t); lift.append(not (RA@v).any()); d=dict(zip(prs,t)); w=lambda i,j:d[(i.m,j.m)]
    T=[left(P,P,w) for P in S]; quiet.append(not any(x.any() for x in T))
    quiet0.append(not any((x-np.trace(x)//2*I2).any() for x in T))
laws=list(itertools.product((0,1),repeat=9)); off=[i for i,(a,b) in enumerate(prs) if a!=b]
both=[l for l,a,b in zip(laws,lift,quiet) if a and b]
print('  lift',sum(lift),'| whole silent to itself',sum(quiet),'| both',len(both),both)
print('  lift alone + a positive step: all six positive pairs performed in every one:',all(all(l[i] for i in off) for l,a in zip(laws,lift) if a and any(l[i] for i in off)))
print('  if the total of "nothing" is not counted: whole silent',sum(quiet0),'| both',sum(a and b for a,b in zip(lift,quiet0)))
