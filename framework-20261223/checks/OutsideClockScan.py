"""Step 150, second road. The process of step 132, by numbers of things of each meaning. k is how many comparisons are ready. Shown: the sum of 1/k over the acts, that is, the mean time that all
acts so far take on an outside clock, counted in mean waits of one comparison. Three ways to pick: even odds; always the most common kind that can be made; always what leaves the fewest ready.
Fixed seed. Python standard library only. Agent-written, Dec 30, 2026."""
import random
random.seed(150)
def form(n,edges):
    A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    R=[0]*(1<<n)
    for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
    return lambda u,v:bin(R[u]&v).count('1')&1
def run(n,edges,acts,pick):
    B=form(n,edges); K={1<<i for i in range(n)}
    while True:
        N=K|{u^v for u in K for v in K if B(u,v)}
        if N==K: break
        K=N
    K=sorted(K); ix={m:i for i,m in enumerate(K)}; O=[[ix[r] for r in K if B(m,r)] for m in K]; L=[[(ix[r],ix[r^m]) for r in K if B(m,r)] for m in K]
    x=[1 if bin(m).count('1')==1 else 0 for m in K]; s=x[:]; T=0.; at={}
    for t in range(1,acts+1):
        r=[sum(x[a]*x[b] for a,b in l)-x[i]+s[i] for i,l in enumerate(L)]; k=sum(r); T+=1/k
        can=[i for i in range(len(K)) if r[i]>0]
        if pick=='even odds': i=random.choices(can,[r[j] for j in can])[0]
        elif pick=='the most common kind': i=max(can,key=lambda j:x[j])
        else: i=min(can,key=lambda j:sum(x[a] for a in O[j]))
        x[i]+=1
        if t in(10,100,1000,acts): at[t]=(round(T,4),k)
    return at
for nm,n,e in (('one pair, x y',2,[(0,1)]),('row of 4',4,[(0,1),(1,2),(2,3)]),('star, 4 round one',5,[(0,i) for i in range(1,5)]),('row of 5',5,[(i,i+1) for i in range(4)])):
    for p in ('even odds','the most common kind','what leaves the fewest ready'):
        a=run(n,e,4000,p); assert a[4000][0]-a[1000][0]<.02 and a[4000][1]>4000**1.5/4
        print('%-18s| %-29s| after acts: (sum of 1/k, k ready):'%(nm,p),a,flush=True)
