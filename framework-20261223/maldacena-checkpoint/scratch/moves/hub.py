import os,sys; os.environ.setdefault("OPENBLAS_NUM_THREADS","1"); sys.path[:0]=['../pool','../joint']
import numpy as np,itertools,math
from glue import *
N=(1,4,2,8); S02=[0,1,4,5]; S13=[2,3,6,7]
def wact(x,z,v):
    """Hermitian word i^{x.z}X^xZ^z on 8 cells (bit c = cell c)"""
    d=len(v); i=np.arange(d); par=np.array([bin(k&z).count("1")&1 for k in range(d)]); out=np.zeros(d,complex)
    out[i^x]=(1j)**(bin(x&z).count("1")%4)*(1-2*par)*v; return out
def words(wh):
    o=[]
    if wh=="a":
        for j,c in enumerate(S02):
            z=1<<(c^4)
            for k in range(4):
                if N[j]>>k&1:z|=1<<S13[k]
            o.append((1<<c,z))
    else:
        for k,c in enumerate(S13):
            z=1<<(c^4)
            for j in range(4):
                if N[j]>>k&1:z|=1<<S02[j]
            o.append((1<<c,z))
    return o
def T(p,q,ta=4,tb=4):
    v=np.zeros(256,complex); v[0]=1
    if p:
        for w in words("a")[:ta]: v=(v+1j*wact(*w,v))/2**.5
    if q:
        for w in words("b")[:tb]: v=(v+1j*wact(*w,v))/2**.5
    return v
even=[r for r in itertools.product((0,1),repeat=4) if sum(r)%2==0]
cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]
def terms(cfg,hub=None,Dr=1,line=None):
    out=[]
    for k,r in enumerate(cfg):
        p,q=r[3]^r[0],r[0]^r[1]; v=(hub or T)(p,q)
        for h in np.nonzero(abs(v)>1e-12)[0]:
            leg=[(int(h)>>(2*i))&3 for i in range(4)]
            for t in itertools.product(*[range(Dr) if r[i] else (0,) for i in range(4)]):
                own=[(r[i-1],r[i],(p,q)[i%2],t[i-1],t[i],leg[i]) for i in range(4)]
                out.append((k,own,v[h]*Dr**(-sum(r)/2)))
    return out
def tens(tm,k,A):
    ia={};ib={};e=[]
    for c,own,amp in tm:
        a=tuple(own[i] for i in range(4) if i in A); b=tuple(own[i] for i in range(4) if i not in A)
        e.append((ia.setdefault(a,len(ia)),ib.setdefault(b,len(ib)),c,amp))
    M=np.zeros((len(ia),len(ib),k),complex)
    for a,b,c,x in e: M[a,b,c]+=x
    return M
def least(r,A):
    s=[r[i-1]^r[i] for i in range(4)]; a=sum(s[i] for i in A); ring=sum(r[i] for i in range(4) if (i in A)!=((i+1)%4 in A)); return ring,min(a,sum(s)-a)
