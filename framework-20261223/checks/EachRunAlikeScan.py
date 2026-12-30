"""Step 152, second road. The process of step 132, by numbers of things of each meaning, looked at in two ways: each act alike (every ready comparison as likely as any other), and each run alike
(of all runs of n acts, each counted once). Shown: the share of all things that lie on the heaviest copy of "one pair with its copies", in the mean.
1. Exactly, for all runs of 8 acts from a row of four, and of up to 200 acts on one pair. 2. For long runs, with a crowd of 300 drawn runs; for "each run alike" the crowd is redrawn after every act, a run in proportion to how many comparisons are
ready in it, which keeps each run counted once. 3. The sum of x log(P/x) for even mixes and for drawn mixes is never above log(2/3). Fixed seed. Python standard library only.
Agent-written, Dec 30, 2026."""
import random
from math import log
from bisect import bisect_left
from itertools import accumulate
random.seed(152)
def setup(n,edges):
    A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    R=[0]*(1<<n)
    for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
    B=lambda u,v:bin(R[u]&v).count('1')&1
    K={1<<i for i in range(n)}
    while True:
        N=K|{u^v for u in K for v in K if B(u,v)}
        if N==K: break
        K=N
    K=sorted(K); S=set(K); ix={m:i for i,m in enumerate(K)}
    L=[[(ix[r],ix[r^m]) for r in K if B(m,r)] for m in K]
    # copies of one pair: a line, and the same line moved by one w that is silent to it
    C=set()
    for a in K:
        for b in K:
            if B(a,b):
                l=(a,b,a^b); W=[w for w in range(1,1<<n) if not B(w,a) and not B(w,b) and all(m^w in S for m in l)]
                C|={frozenset(ix[m^t] for m in l for t in (0,w)) for w in W} or {frozenset(ix[m] for m in l)}
    M=max(map(len,C)); return K,L,[sorted(c) for c in C if len(c)==M]
def ready(x,s,L): return [sum(x[a]*x[b] for a,b in l)-x[i]+s[i] for i,l in enumerate(L)]
def heavy(x,C): return max(sum(x[i] for i in c) for c in C)/sum(x)
def exact(K,L,C,n):
    s=tuple(1 if bin(m).count('1')==1 else 0 for m in K); run={s:1}; act={s:1.}
    for _ in range(n):
        r2={}; a2={}
        for x,c in run.items():
            r=ready(x,s,L); k=sum(r)
            for i,v in enumerate(r):
                if v: y=x[:i]+(x[i]+1,)+x[i+1:]; r2[y]=r2.get(y,0)+c*v; a2[y]=a2.get(y,0.)+act[x]*v/k
        run,act=r2,a2
    T=sum(run.values()); return sum(heavy(x,C)*c for x,c in run.items())/T,sum(heavy(x,C)*c for x,c in act.items()),T
def crowd(K,L,C,acts,P,runs,marks):
    s=[1 if bin(m).count('1')==1 else 0 for m in K]; X=[s[:] for _ in range(P)]; out={}
    for t in range(1,acts+1):
        rs=[ready(x,s,L) for x in X]
        if runs:
            c=list(accumulate(sum(r) for r in rs)); u=random.random(); pick=[min(bisect_left(c,(u+j)/P*c[-1]),P-1) for j in range(P)]; X=[X[i][:] for i in pick]; rs=[rs[i] for i in pick]
        for x,r in zip(X,rs): c=list(accumulate(r)); x[min(bisect_left(c,random.random()*c[-1]+1e-9),len(r)-1)]+=1
        if t in marks: out[t]=round(sum(heavy(x,C) for x in X)/P,3)
    return out
def rate(x,L):
    P=[sum(x[a]*x[b] for a,b in l) for l in L]; return sum(v*log(p/v) for v,p in zip(x,P))
row=lambda n:[(i,i+1) for i in range(n-1)]
K,L,C=setup(2,row(2)); out=[]
for n in (20,80,200):   # one pair, exactly: the mean of the largest of the three shares; numbers of runs are kept in proportion
    x0=tuple(1 if bin(m).count('1')==1 else 0 for m in K); run={x0:1.}; act={x0:1.}
    for _ in range(n):
        r2={}; a2={}
        for x,c in run.items():
            r=ready(x,x0,L); k=sum(r)
            for i,v in enumerate(r):
                if v: y=x[:i]+(x[i]+1,)+x[i+1:]; r2[y]=r2.get(y,0.)+c*v; a2[y]=a2.get(y,0.)+act[x]*v/k
        T=sum(r2.values()); run={y:c/T for y,c in r2.items()}; act=a2
    out.append((n,round(sum(max(x)/sum(x)*c for x,c in run.items()),4),round(sum(max(x)/sum(x)*c for x,c in act.items()),4)))
print('one pair, all runs of n acts, exactly: (n, largest share in the mean with each run alike, and with each act alike):',out,'| even would be 0.3333',flush=True)
assert out[2][1]<out[1][1]<out[0][1] and out[2][2]<out[1][2]<out[0][2] and max(out[2][1:])<.37
K,L,C=setup(4,row(4)); e=exact(K,L,C,8); print('row of 4, all',e[2],'runs of 8 acts, exactly: heaviest share, each run alike %.4f, each act alike %.4f'%e[:2],flush=True)
q=crowd(K,L,C,8,20000,True,(8,)); assert abs(q[8]-e[0])<.01; print('  the crowd method gives',q[8],'for each run alike')
for nm,n,ed,acts in (('row of 4',4,row(4),1000),('row of 5',5,row(5),700)):
    K,L,C=setup(n,ed)
    for runs in (False,True):
        o=crowd(K,L,C,acts,120,runs,(30,100,300,acts)); assert (o[acts]>.95)==runs
        print('%-9s| %d kinds, %d copies of one pair with %d kinds each | each %s alike | share on the heaviest:'%(nm,len(K),len(C),len(C[0]),'run' if runs else 'act'),o,'| even would be %.2f'%(len(C[0])/len(K)),flush=True)
top=log(2/3); worst=-9
for nm,n,ed in (('one pair',2,row(2)),('row of 3',3,row(3)),('row of 4',4,row(4)),('row of 5',5,row(5)),('row of 6',6,row(6)),('fork of 5',5,[(0,1),(1,2),(2,3),(2,4)]),('ring of 5',5,row(5)+[(4,0)])):
    K,L,C=setup(n,ed); N=len(K); ev=rate([1/N]*N,L); hi=-9
    for _ in range(1500):
        w=[random.random()**random.choice((1,4,12))+1e-9 for _ in K]; T=sum(w); hi=max(hi,rate([v/T for v in w],L))
    assert ev<=top+1e-12 and hi<=top+1e-12; print('%-9s: even mix %.4f, largest of 1,500 drawn mixes %.4f, log(2/3) = %.4f'%(nm,ev,hi,top),flush=True)
