"""Exact bosons and fermions of a world up to a high level, and what the hot average keeps."""
import numpy as np, sys
from math import pi
from mpmath import mp,mpf,exp
from menu2 import allowed
from energy import NAMES
mp.dps=60; K=640                                      # half steps of mass^2, so up to mass^2 = 320 in these units
def conv(a,b):                                        # exact product of whole-number series, through big integers
    B=2600; pack=lambda v:sum(int(x)<<(B*i) for i,x in enumerate(v)); sgn=lambda v:([max(int(x),0) for x in v],[max(-int(x),0) for x in v])
    ap,an=sgn(a);bp,bn=sgn(b); P=pack(ap)*pack(bp)+pack(an)*pack(bn); Q=pack(ap)*pack(bn)+pack(an)*pack(bp); m=(1<<B)-1
    return [((P>>(B*i))&m)-((Q>>(B*i))&m) for i in range(K)]
def pw(a,k):
    r=None
    while k:
        if k&1: r=a if r is None else conv(r,a)
        k>>=1
        if k: a=conv(a,a)
    return r
def theta():
    t3=[0]*K;t4=[0]*K;t2=[0]*K
    for n in range(-40,41):
        if n*n<K: t3[n*n]+=1;t4[n*n]+=(-1)**n
        k=n*n+n
        if 0<=k<K: t2[k]+=1
    return t2,t3,t4
def inveta():                                         # prod 1/(1-q^n) , q = two half steps : partitions
    p=[0]*K; p[0]=1
    for n in range(2,K,2):
        for i in range(n,K): p[i]+=p[i-n]
    return p
sh=lambda a,k:[0]*k+a[:K-k]
def blocks():
    t2,t3,t4=theta(); a={k:pw(v,4) for k,v in ((2,t2),(3,t3),(4,t4))}; b={k:conv(v,v) for k,v in a.items()}; a[2]=sh(a[2],1); b[2]=sh(b[2],2); e12=pw(inveta(),12); e24=conv(e12,e12)
    h=lambda x,y,s:[(p+s*q)//2 for p,q in zip(x,y)]; R={'O':conv(h(a[3],a[4],1),e12),'V':conv(h(a[3],a[4],-1),e12),'S':conv([x//2 for x in a[2]],e12)}; l={'O':h(b[3],b[4],1),'V':h(b[3],b[4],-1),'S':[x//2 for x in b[2]]}
    return R,{(x,y):conv(conv(l[x],l[y]),e24) for x in l for y in l if x<=y}
if __name__=='__main__':
    R,L=blocks()
    for mt,(co,g) in allowed().items():
        B=[0]*K;F=[0]*K
        for (x,y,z),m in dict(mt).items():
            l=L[min(y,z),max(y,z)]; r=R[x]
            for i in range(1,K):
                v=abs(m)*l[i]*r[i-1]
                if x=='S': F[i]+=v
                else: B[i]+=v
        print('%-20s'%NAMES[co],'bosons',B[1:5],' fermions',F[1:5])
        E=[mpf(i-2)/2 for i in range(K)]              # exponent: exp(-4 pi t E) , E = left weight = right weight
        d=lambda b,f:'%.6f'%float(1-(mpf(b-f)/(b+f))**2) if b+f else '-'
        print('    fairness of the bit at whole levels 1,5,50,300: ',d(B[4],F[4]),d(B[12],F[12]),d(B[102],F[102]),d(B[602],F[602]),' at half levels:',d(B[5],F[5]),d(B[101],F[101]),d(B[601],F[601]))
        o=[]
        for t in ('1','0.5','0.3','0.2','0.15','0.12','0.1'):
            t=mpf(t); w=[exp(-4*mp.pi*t*x) for x in E]; b=sum(x*y for x,y in zip(B,w)); f=sum(x*y for x,y in zip(F,w)); last=(B[-1]+F[-1]+B[-2]+F[-2])*w[-1]/(b+f); o.append('t=%s: delta %.8f, left over t^-4(B-F) %.6g'%(mp.nstr(t,3),float(1-((b-f)/(b+f))**2),float((b-f)/t**4))+(' (cut off)' if last>1e-12 else ''))
        print('    hot: '+'\n         '.join(o))
