"""Exact circumscription using integer halfspaces. No Qhull or floating hull decisions."""
import itertools as it
from math import gcd,comb,factorial,prod
import numpy as np
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from coefficients import rootfloor
def plane(p):
    n=len(p); f=factorial(n)
    # exp(B_j)^f, with forced inclusion j, uniform suffix order
    def q(j):
        a=prod(sum(p[l] for l in perm[perm.index(j):]) for perm in it.permutations(range(n)))
        return rootfloor(10**(9*f)*a,sum(p)**f,f)
    return tuple(q(j) for j in range(n))+(-10**9,)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def unit(n,i):return tuple(int(i==j) for j in range(n))
class Poly:
    def __init__(self,n):
        self.n=n
        self.v={x+(1,):frozenset(i+n*t for i,t in enumerate(x)) for x in it.product(range(2),repeat=n)}
        self.h={plane(unit(n,i)) for i in range(n)}
        self.m=2*n
    def cut(self,p):
        eq=plane(p)
        if eq in self.h:return
        self.h.add(eq)
        z=[(u,h,dot(u,eq)) for u,h in self.v.items()]
        self.v={u:(h if d else h|{self.m}) for u,h,d in z if d<=0}
        for u,h,d in z:
            if d>=0:continue
            for v,k,e in z:
                if e<=0 or len(h&k)<self.n-1:continue
                # Any adjacent vertices share at least n-1 independent tight planes.
                y=tuple(e*a-d*b for a,b in zip(u,v))
                g=gcd(*y)
                self.v[tuple(x//g for x in y)]=(h&k)|{self.m}
        self.m+=1
    def box(self,q):
        return np.array(sorted({tuple((x*q+u[-1]-1)//u[-1] for x in u[:-1]) for u in self.v}),dtype=np.int64)
def perm4(x,y,U,V):
    M=np.zeros((4,4),dtype=U.dtype)
    for a,b,c,d in it.permutations(range(4)):M[c,d]+=x[a]*y[b]
    return U@M@V.T
def tri(A,x,exact=False):
    # symmetries between x's first two columns and between ordinary rows
    I=np.flatnonzero(A[:,0]>=A[:,1])
    Q=np.array([[0,x[2],x[1]],[x[2],0,x[0]],[x[1],x[0],0]],dtype=A.dtype)
    if len(x)==3:
        M=A[I]@Q@A.T
        i,j=np.unravel_index(np.argmax(M),M.shape)
        return M[i,j],A[[I[i],j]]
    best=-1
    for i in I:
        M=perm4(x,A[i],A,A)
        j,k=np.unravel_index(M.argmax(),M.shape)
        if M[j,k]>best:best=M[j,k];v=A[[i,j,k]]
    return best,v

if __name__=='__main__' and sys.argv[1]=='find':
    import attack
    n=int(sys.argv[2]); P=Poly(n)
    x=[3,3,1]+[0]*(n-3);q=100000
    data=[]
    for step in range(150):
        A=P.box(q).astype(float)/q
        t,w=tri(A,x)
        print(step,len(A),t,flush=True)
        if t<4.4207:break
        p=w/w.sum(1,keepdims=True)
        for i in range(90):
            p*=w/np.maximum(attack.unit(p),1e-100)
            p/=p.sum(1,keepdims=True)
        points=set()
        for b in p:
            r=tuple(map(int,np.rint(b*500000)))
            points.add(r);points.add((r[1],r[0])+r[2:])
        for r in sorted(points):
            data.append(r)
            P.cut(r)
        Path('planes%d.json'%n).write_text(json.dumps(data))

def check(n):
    q=100000;P=Poly(n)
    x=[3,3,1]+[0]*(n-3)
    for p in json.loads(Path('planes%d.json'%n).read_text()):
        assert len(p)==n and min(p)>=0 and sum(p)>0
        P.cut(tuple(p))
    A=P.box(q)
    assert (A>=0).all() and (A<=q).all()
    assert set(map(tuple,A))==set(map(tuple,A[:,[1,0]+list(range(2,n))]))
    # With k >= 1 marked factors and q=100000, even 24*3^k*q^(4-k) fits int64.
    t,v=tri(A,x,True)
    assert int(t)*10**4<44207*q**(n-1)
    print(n,len(P.h),len(P.v),len(A),'one',int(t),q**(n-1))
    marks=sorted(set(it.permutations(x)))
    if n==3:
        # two rows with distinct positions of the 1
        d=0
        for y in marks:
            if list(y)==x:continue
            c=[0]*3
            for i,j,k in it.permutations(range(n)):c[k]+=x[i]*y[j]
            d=max(d,int((A@c).max()))
        print('distinct',d,q)
        assert d<19*q
    else:
        marks=[y for y in marks if y[-1]!=0]
        d=max(int(perm4(x,y,A,A).max()) for y in marks)
        print('two',d,q*q)
        assert d*100<1954*q*q
        e=max(int(perm4(x,y,np.array([z]),A).max()) for y in marks for z in marks if z.index(0)!=y.index(0))
        print('three',e,q)
        assert e*10<863*q
if __name__=='__main__' and sys.argv[1]=='check':
    check(3);check(4)
