# Idealised mean-field: planner whose partner prediction = memory frequencies; memory = 6 iid partner draws.
import math, itertools
def pay(a,b,lam,g):
    m=1.0 if a==b else 0.0
    if a==1: m*=1+g
    return lam*m+(1-lam)*(1.0 if a==0 else 0.0)
def pol(f,lam,g,tau,eps):
    q=[sum(f[b]*pay(a,b,lam,g) for b in range(3)) for a in range(3)]
    mx=max(q); e=[math.exp((v-mx)/tau) for v in q]; z=sum(e)
    return [(1-eps)*v/z+eps/3 for v in e]
def multinom(H,p):
    for x in range(H+1):
        for y in range(H+1-x):
            z=H-x-y
            pr=math.factorial(H)/(math.factorial(x)*math.factorial(y)*math.factorial(z))*p[0]**x*p[1]**y*p[2]**z
            yield (x/H,y/H,z/H),pr
def fixed(m,lam,g,N=24,H=6,tau=0.1,eps=0.03,it=300):
    pi=[1.0,0,0]
    for _ in range(it):
        p=[(N-1-m)/(N-1)*pi[k]+(m/(N-1) if k==1 else 0) for k in range(3)]
        new=[0,0,0]
        for f,pr in multinom(H,p):
            po=pol(f,lam,g,tau,eps)
            for k in range(3): new[k]+=pr*po[k]
        s=sum(new); pi=[v/s for v in new]
    return pi
def tip(lam,g,**kw):
    lo,hi=0.0,23.0
    for _ in range(30):
        mid=(lo+hi)/2
        if fixed(mid,lam,g,**kw)[0]<0.5: hi=mid
        else: lo=mid
    return (lo+hi)/2
if __name__=='__main__':
    for lam in (1.0,0.8,0.65):
        for g in (0.0,0.5):
            l=fixed(3,lam,g)[1]-fixed(0,lam,g)[1]
            print(f"lam {lam} g {g}: mean-field leak@3 {l*1000:7.2f}/1000  tip {tip(lam,g):5.2f}   log-leak {math.log(l):.2f}")
