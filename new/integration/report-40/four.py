"""Eight-end register, exact composition and sparse equation elimination."""
import numpy as np
from itertools import permutations,combinations,product
from functools import lru_cache
from fractions import Fraction as F
from math import gcd,lcm
def match(t):
    if not t:
        yield ()
        return
    for i in range(1,len(t)):
        for q in match(t[1:i]+t[i+1:]):
            yield ((t[0],t[i]),)+q
def mp(p):return tuple(sorted(tuple(sorted(j)) for j in p))
def perm(s):return tuple((i,4+j)for i,j in enumerate(s))
def rel(p,a):return mp((a[i],a[j])for i,j in p)
def flip(p,w):return rel(p,[(i+4)%8 if i%4<w else i for i in range(8)])
def con(p,i,j):
    if (i,j) in p:return 1,p
    d=dict(p);d.update({b:a for a,b in p})
    return 0,mp([(x,y)for x,y in p if i not in(x,y)and j not in(x,y)]+[(i,j),(d[i],d[j])])
S=list(permutations(range(4)))
O=list(match(tuple(range(8))))
U=list(map(perm,S))
I=U[0]
OI={p:i for i,p in enumerate(O)}
UI={p:i for i,p in enumerate(U)}
def action(f):
    return np.array([OI[rel(p,f)] for p in O]),np.array([UI[rel(p,f)]for p in U])
@lru_cache(None)
def setup():
    a,b,e=np.indices([105,105,24],dtype=np.int32)
    codes=np.full_like(a,10**8)
    for g in S:
        h=tuple(4+j for j in g)
        for f in (g+h,h+g):
            t,u=action(f)
            x=t[a];y=t[b]
            codes=np.minimum(codes,(np.minimum(x,y)*105+np.maximum(x,y))*24+u[e])
    keys,base=np.unique(codes,return_inverse=True)
    base=base.reshape(codes.shape)
    z=np.empty((105,105,24,24),np.int32)
    for j,p in enumerate(S):
        t,u=action(p+(4,5,6,7))
        z[:,:,:,j]=base[np.ix_(t,t,u)]
    reps=[(O[k//2520],O[(k//24)%105],U[k%24])for k in keys]
    return z,reps
labels,reps=setup()
N=len(reps)
def ix(a,b,e,q=I):return int(labels[OI[a],OI[b],UI[e],UI[q]])
unit=ix(I,I,I)
def equations(m=0,r=0,square=False,twin=False):
    # Nonzero r,m optionally impose flat retained and sent spectra.
    rows=set()
    def add(*args):
        row={}
        for k,v in args:row[k]=row.get(k,0)+v
        t=sorted((k,v)for k,v in row.items() if v)
        if t:
            g=gcd(*(v for k,v in t))*(1 if t[0][1]>0 else -1)
            rows.add(tuple((k,v//g)for k,v in t))
    for h,(a,b,e)in enumerate(reps):
        if twin:add((h,1),(ix(a,b,I,e),-1))
        for i in range(4):
            j=i+4;f=list(range(8));f[i],f[j]=j,i
            la,aa=con(a,i,j);lb,bb=con(b,i,j)
            c=16**(2-la-lb)
            if (i,j)in e:add((h,c),(ix(aa,bb,e),-1))
            else:
                add(*[(ix(x,y,e),c) for x in (a,rel(a,f)) for y in (b,rel(b,f))],(ix(aa,bb,e),-4))
            if r and la and lb:
                le,ee=con(e,i,j)
                add((h,r**(1-le)),(ix(a,b,ee),-1))
        if m or square:
            for i,j in a:
                if i>=4 or j<4 or (i,j)not in b:continue
                le,ee=con(e,i,j);lq,qq=con(I,i,j)
                if m and le:add((h,m**(1-lq)),(ix(a,b,e,qq),-1))
                if square:add((h,r**(1-le)*m**(1-lq)),(ix(a,b,ee,qq),-1))
    return sorted(rows,key=lambda x:(len(x),x))
def eliminate(rows):
    # rank over Q. Each pivot is smaller than all other node indices in its row.
    piv={}
    for row in rows:
        v=dict(row)
        while v:
            a=min(v)
            if a not in piv:
                piv[a]=v;break
            w=piv[a];f,g=v[a],w[a]
            v={b:k*g for b,k in v.items()}
            for b,k in w.items():
                z=v.get(b,0)-k*f
                if z:v[b]=z
                elif b in v:del v[b]
            d=gcd(*v.values())
            if d>1:v={b:k//d for b,k in v.items()}
    free=[i for i in range(N) if i not in piv]
    B={i:{i:F(1)}for i in free}
    for i in sorted(piv,reverse=True):
        v=piv[i];b={}
        for j,t in v.items():
            if i==j:continue
            for k,h in B[j].items():
                b[k]=b.get(k,0)-h*F(t,v[i])
        B[i]={k:v for k,v in b.items()if v}
    return B,free
def basis(rows):
    T,L=eliminate(rows)
    den={j:lcm(*(v[j].denominator for v in T.values() if j in v)) for j in L}
    Z=np.zeros((N,len(L)),dtype=np.int64)
    jx={j:i for i,j in enumerate(L)}
    for i,v in T.items():
        for j,h in v.items():Z[i,jx[j]]=int(den[j]*h)
    return Z
if __name__=='__main__':
    import time
    print(N,unit)
    for args in [(),(32,8,True),(32,12),(32,32,False,True),(20,13)]:
        t=time.time();rows=equations(*args);B=basis(rows)
        print(args,len(rows),B.shape,np.count_nonzero(B),np.max(abs(B)),np.count_nonzero(B[unit]),time.time()-t,flush=True)
