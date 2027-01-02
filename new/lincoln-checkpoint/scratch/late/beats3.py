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
def run(rule,rng,stop=10**60,beats=100000,frm=0):
    sh=[]
    s=START; n=list(s); keep=1.0; t=0
    while sum(n)<stop and t<beats:
        x,y,z=n; N=x+y+z; r=[2*y*z+s[0]-x,2*x*z+s[1]-y,2*x*y+s[2]-z]; k=sum(r)
        t+=1; T[0]=t; m=max(1,min(k,int(rule(N,k))))
        sh.append(m/k)
        g=hyper(rng,r,m) if N<10**7 else [m*a//k for a in r]
        n=[a+b for a,b in zip(n,g)]
    return sh,t,N
rng=random.Random(4)

from math import isqrt
def power(N,a,b):  # N^(a/b) for large N, by logs on the leading digits
    d=max(0,N.bit_length()-900); v=(N>>d); L=(math.log2(v)+d)*a/b; f=int(L)-60
    return int(2**(L-int(L))*2**60)<<f if f>0 else int(2**L)

def fmt(sh,a): 
    p=1.0
    for v in sh[a:]: p*=1-v
    return p
for a0 in (5,100):
  for P in (16,19):
    def rule(N,k): return power(N,P,10)-N
    def go(stop,a0=a0):
        s=(a0,a0,0); src=run
        return run(rule,rng,stop=stop)
    globals()['START']=(a0,a0,0)
    r=go(10**20000)
    print('N becomes N^%.1f, from %d and %d: shares'%(P/10,a0,a0),' '.join('%.3f'%v for v in r[0]),'| ready after beat 4, never picked: %.3f; after beat 8: %.3f'%(fmt(r[0],4),fmt(r[0],8)))
