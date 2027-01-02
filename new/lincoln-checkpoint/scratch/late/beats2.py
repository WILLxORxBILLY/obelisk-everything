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
T=[0]
def run(rule,rng,stop=10**60,beats=100000):
    s=(100,100,0); n=list(s); keep=1.0; t=0
    while sum(n)<stop and t<beats:
        x,y,z=n; N=x+y+z; r=[2*y*z+s[0]-x,2*x*z+s[1]-y,2*x*y+s[2]-z]; k=sum(r)
        t+=1; T[0]=t; m=max(1,min(k,int(rule(N,k))))
        keep*=1-m/k
        if keep==0: break
        g=hyper(rng,r,m) if N<10**7 else [m*a//k for a in r]
        n=[a+b for a,b in zip(n,g)]
    return keep,t,N
rng=random.Random(4)

from math import isqrt
def power(N,a,b):  # N^(a/b) for large N, by logs on the leading digits
    d=max(0,N.bit_length()-900); v=(N>>d); L=(math.log2(v)+d)*a/b; f=int(L)-60
    return int(2**(L-int(L))*2**60)<<f if f>0 else int(2**L)
for name,rule in (('N becomes N^1.9',lambda N,k:power(N,19,10)-N),('a share 1/t^2 at beat t (from t=2)',lambda N,k:k//(T[0]+1)**2),('a share 1/t at beat t (from t=2)',lambda N,k:k//(T[0]+1)),('a tenth at each beat',lambda N,k:k//10)):
    for stop in (10**100,10**10000):
        r=run(rule,rng,stop=stop); print('%-38s never picked so far %.4f, beats %d, things about 10^%d'%(name,r[0],r[1],int((r[2].bit_length()-1)*0.30103)))
