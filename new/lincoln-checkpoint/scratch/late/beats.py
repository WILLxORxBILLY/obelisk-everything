# one pair, 100 x and 100 y. At each beat m of the k comparisons that are ready are picked, all alike (without looking at anything else). Kinds are drawn, the numbers of things exactly followed.
# chance that a given comparison, ready at the start, is never picked = product of (1 - m/k)
import random, math
def hyper(rng,parts,m):   # how many of each kind among m picked: exact for small m, normal rounding for large
    out=[]; tot=sum(parts); left=m
    for i,p in enumerate(parts):
        if i==len(parts)-1: out.append(left); break
        mu=left*p/tot; var=mu*(1-p/tot)*(tot-left)/max(tot-1,1)
        g=min(p,left,max(0,left-(tot-p),round(rng.gauss(mu,math.sqrt(max(var,0)))))); out.append(g); tot-=p; left-=g
    return out
def run(rule,rng,stop=10**60,beats=100000):
    s=(100,100,0); n=list(s); keep=1.0; t=0
    while sum(n)<stop and t<beats:
        x,y,z=n; N=x+y+z; r=[2*y*z+s[0]-x,2*x*z+s[1]-y,2*x*y+s[2]-z]; k=sum(r)
        m=max(1,min(k,int(rule(N,k)))); t+=1
        keep*=1-m/k
        if keep==0: break
        g=hyper(rng,r,m) if N<10**7 else [m*a//k for a in r]
        n=[a+b for a,b in zip(n,g)]
    return keep,t,N
rng=random.Random(4)
for name,rule,stop in (('one at a beat',lambda N,k:1,4*10**4),('a hundred at a beat',lambda N,k:100,10**7),('things double at each beat',lambda N,k:N,10**60),('things grow tenfold at each beat',lambda N,k:9*N,10**60),
                  ('N becomes N^1.4 at each beat',lambda N,k:int(N**1.4)-N if N<10**200 else k,10**60),('one in ten of all that is ready',lambda N,k:k//10,10**60),('one in ten of all that is ready',lambda N,k:k//10,10**3000)):
    R=[run(rule,rng,stop=stop,beats=10**6) for _ in range(1 if stop<=10**7 else 10)]
    print('%-34s never picked so far: %.4f   (beats %d, things about 10^%d)'%(name,sum(a for a,_,_ in R)/len(R),R[0][1],len(str(R[0][2]))-1))
