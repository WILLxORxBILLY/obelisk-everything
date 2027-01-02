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
