import random
random.seed(150)
def B2(edges,n):
    A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    R=[0]*(1<<n)
    for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
    return lambda u,v:bin(R[u]&v).count('1')&1
def total(n,edges,acts,pick):
    B=B2(edges,n); k={}; 
    for i in range(n): k[1<<i]=1
    s=dict(k); T=0; marks={}
    for t in range(acts):
        # ready ones that make m: ordered pairs of others that make m, less those done
        r={}
        for a in k:
            for b in k:
                if B(a,b): r[a^b]=r.get(a^b,0)+k[a]*k[b]
        for m in r: r[m]-=k.get(m,0)-s.get(m,0)
        K=sum(r.values()); T+=1/K
        m=pick(r,k); k[m]=k.get(m,0)+1
        if t+1 in (10,100,1000,acts): marks[t+1]=(round(T,4),K)
    return marks
def even(r,k):
    x=random.randrange(sum(r.values()))
    for m,v in r.items():
        x-=v
        if x<0: return m
def pile(r,k):   # always make more of the most common kind, if it can be made: the slowest growth of what is ready
    return max((m for m in r if r[m]>0),key=lambda m:k.get(m,0))
for nm,n,e in (('one pair',2,[(0,1)]),('row of 4',4,[(0,1),(1,2),(2,3)]),('star of 5',5,[(0,i) for i in range(1,5)])):
    for pn,p in (('even odds',even),('piling up one kind',pile)): print(nm,'|',pn,'| sum of 1/k after acts, and k:',total(n,e,5000,p),flush=True)
# a shared beat: at each beat each ready one goes with chance c (large numbers, means)
def beat(c,beats):
    x=[3.,1.,1.]; done=[0.,0.,0.]; out=[]
    for _ in range(beats):
        P=[2*x[1]*x[2],2*x[2]*x[0],2*x[0]*x[1]]; r=[p-d for p,d in zip(P,done)]
        x=[a+c*q for a,q in zip(x,r)]; done=[d+c*q for d,q in zip(done,r)]; out.append(round(max(x)/min(x),3))
        S=sum(x)
        if S>1e100: break
    return out
for c in (.01,.1,.5): o=beat(c,4000); print('shared beat, chance',c,'per beat: ratio at the end',o[-6:],len(o),'beats')
