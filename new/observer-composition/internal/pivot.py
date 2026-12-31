"""Straight-line symbolic control. A pivot case fixes only the positions of partner hits."""
from itertools import product,combinations
from functools import reduce
from operator import xor
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent/'code'))
from compile import Builder,Wire,spell
from pair import bits,num
def add(*v):return [reduce(xor,s) for s in zip(*v)]
def scale(a,v):return [a&x for x in v]
def cat(n):
    out=[]
    for i in range(0,n-3,4):
        out.extend((x<<i,y<<i) for x,y in ((2,3),(6,7),(9,11),(11,12)))
        for x,y in ((2,3),(3,2),(6,7),(9,11)):
            out.extend((x<<i,(y<<i)^(1<<j)) for j in range(i+4,n))
    return out
def pattern(n,P,r):
    frame=[];req=[];conditions=[];early={};duals=[]
    V={i:bits(1<<i,n) for i in range(n)}
    def ask(a,b,eligible=0):
        req.append(a+b+[eligible])
        return r[len(req)-1]
    for k,p in enumerate(P+(1,)):
        i,*tail=V
        j=tail[p-1]
        a,c=V[i],V[j]
        alpha=[0]*n;beta=[0]*n
        alpha[j]=1;beta[i]=1
        for l in tail[:-1]:
            w=V[l]
            x=add(a,frame[-1],frame[-2]) if k%2 else a
            conditions.append((len(req),int(j==l)))
            z=ask(x,w,1)
            if j==l:
                early[tuple(u<<(4*(k//2)) for u in ((11,12) if k%2 else (2,3)))]=z
                break
        follow={}
        for h,l in enumerate(tail,1):
            if l==j:continue
            w=V[l]
            alpha[l]=0 if h<p else ask(a,w)
            beta[l]=ask(c,w)
            follow[l]=add(w,scale(alpha[l],c),scale(beta[l],a))
        frame.extend([add(a,c),a])
        V=follow
        duals.append((alpha,beta))
    assert not V
    H=[reduce(xor,[(a[i]&b[j])^(a[j]&b[i]) for a,b in duals]) for i,j in combinations(range(n),2)]
    def image(x):return add(*(w for i,w in enumerate(frame) if x>>i&1))
    receipts=[]
    for x,y in cat(n):
        u,v=image(x),image(y)
        hit=early.pop((x,y)) if (x,y) in early else ask(u,v,1)
        receipts+=u+v+[hit]
    assert len(req)==n*(n-2) and not early
    return conditions,req,H,receipts
def build(n):
    q=n*(n-2)
    b=Builder(q)
    r=[Wire(b,j) for j in range(q)]
    cases=[pattern(n,P,r) for P in product(*(range(1,k) for k in range(n,2,-2)))]
    def identify(x):
        if isinstance(x,Wire):return x.i
        return -1-x
    def merge(L):
        if all(not c for c,_ in L):
            z=L[0][1]
            assert all(list(map(identify,v))==list(map(identify,z)) for c,v in L)
            return z
        j=L[0][0][0][0]
        assert all(c[0][0]==j for c,_ in L)
        l,h=(merge([(c[1:],v) for c,v in L if c[0][1]==bit]) for bit in (0,1))
        return add(l,scale(r[j],add(l,h)))
    R=[merge([([(j,h) for j,h in c if j<i],rows[i]) for c,rows,_,_ in cases]) for i in range(q)]
    H=merge([(c,h) for c,_,h,_ in cases])
    E=merge([(c,e) for c,_,_,e in cases])
    return b,r,R,H,E
if __name__=='__main__':
    for n in [4,6]:
        b,r,R,H,E=build(n)
        print(n,len(b.ops),len(R),len(H),len(E))
