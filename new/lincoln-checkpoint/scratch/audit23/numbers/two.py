# is k about N^2, and not N^(3/2), along runs with lots of any size? One pair and larger frames. Lots: m of the k ready ones, all alike.
import random, math, sys
def frame(n,edges):
    E=[0]*n
    for i,j in edges: E[i]|=1<<j; E[j]|=1<<i
    B=lambda a,b: sum((a>>i&1)*bin(E[i]&b).count('1') for i in range(n))&1
    ks=[1<<i for i in range(n)]; ch=True
    while ch:
        ch=False
        for a in ks[:]:
            for b in ks[:]:
                if B(a,b) and a^b not in ks: ks.append(a^b); ch=True
    ix={k:i for i,k in enumerate(ks)}
    return ks,[(i,j,ix[a^b]) for i,a in enumerate(ks) for j,b in enumerate(ks) if B(a,b)]
def hyper1(rng,r,k,m):      # how many of a class of r among m picked of k
    if r==0 or m==0: return 0
    if m<=40:
        x=0
        for i in range(m):
            if rng.randrange(k-i)<r-x: x+=1
        return x
    mu=(m*r)/k
    if mu<30 and m<10**6*1.0 and k>50*m:      # thin: nearly Poisson
        L=math.exp(-mu); p=1.0; x=0
        while True:
            p*=rng.random()
            if p<=L: return min(x,r,m)
            x+=1
    var=mu*((k-r)/k)*((k-m)/max(k-1,1))
    return max(0,m-(k-r),min(r,m,round(rng.gauss(mu,math.sqrt(max(var,0))))))
def lot(rng,R,m):
    k=sum(R); out=[]
    for r in R:
        x=hyper1(rng,r,k,m) if k>r else m
        out.append(x); k-=r; m-=x
    return out
def run(ks,prs,start,rule,rng,stop,tmax=4000):
    n=start[:]; S=0.0; t=0; keep=1.0; low=9e9; worst=0; big=0
    while sum(n)<stop and t<tmax:
        R=[s-x for s,x in zip(start,n)]
        for i,j,m in prs: R[m]+=n[i]*n[j]
        N=sum(n); k=sum(R); m=max(1,min(k,rule(N,k,t))); S+=m/k; keep*=1-m/k; t+=1
        if N>50:
            low=min(low,k/N**2)
            if min(n)>0: worst=max(n)/min(n)
        n=[a+b for a,b in zip(n,lot(rng,R,m))]
    return S,keep,t,low,worst
rng=random.Random(11)
P=frame(2,[(0,1)]); P4=frame(4,[(0,1),(1,2),(2,3)]); K5=frame(5,[(i,i+1) for i in range(4)])
ip=lambda p: (lambda N,k,t: int(float(N)**p)-N)
for name,(ks,prs),n in (('one pair',P,2),('path of four',P4,4),('path of five',K5,5)):
    for rn,rule in (('N -> N^1.6',ip(1.6)),('N -> N^1.8',ip(1.8)),('N -> N^1.9',ip(1.9)),('doubling',lambda N,k,t:N),('mixed: 1 act, or N^1.8',lambda N,k,t: 1 if t%3 else int(float(N)**1.8)-N)):
        st=[1]*n+[0]*(len(ks)-n); Rr=[run(ks,prs,st,rule,rng,10**70) for _ in range(20)]
        print(f'{name:13s} {rn:22s} sum of m/k: {min(r[0] for r in Rr):.2f} to {max(r[0] for r in Rr):.2f}; least k/N^2 seen (N>50): {min(r[3] for r in Rr):.4f}; most uneven at the end: {max(r[4] for r in Rr):.1f}; beats {Rr[0][2]}')
