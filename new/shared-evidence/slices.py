"""Reusable restriction of a calibrated cubic. All calls return single bits."""
import os,sys,json,itertools
from math import comb
from pathlib import Path
from functools import cache
from collections import Counter
LIB=Path(os.environ['LIB']).resolve()
sys.path.insert(0,str(LIB))
from finite import cube,axes,dot
from hierarchy import Decoder,acquire
from source.codes import bits,pack,total
def det(q,I):
    x,y,z=q
    i,j,k=(1<<n for n in I)
    def pair(a,b):
        return int(bool(y&a) and bool(z&b)) ^ int(bool(y&b) and bool(z&a))
    return int(bool(x&i))*pair(j,k)^int(bool(x&j))*pair(i,k)^int(bool(x&k))*pair(i,j)
def weight(q,m):
    mask=(1<<m)-1
    return min((x&mask).bit_count() for x in q)
class Slice:
    def __init__(self,r,m,w,T,raw,small=False):
        self.r,self.m,self.w,self.T,self.raw=r,m,w,T,raw
        self.calls=[];self.used=[];self.H=(1<<m)-1
        I=axes(m)
        if small:
            assert m==4 and T in (0,1,2)
            # Four independent alternating coefficients, measured by genuine triples.
            rows,plan=code4(T)
            ans=[]
            for a in rows:
                x,y,z=plan[a]
                ans.append(self.ask(x,y,z)^dot(x&y,z))
            self.v,=[v for v in range(16) if sum(dot(a,v)^b for a,b in zip(rows,ans))<=T]
        else:
            d=Decoder(r,T,self.ask)
            self.v=0
            for start in range(0,m,w):
                data=d.box([I[start:start+w],I,I],T+1,'slice')
                for j,(a,b,c) in enumerate(itertools.combinations(range(m),3)):
                    if start<=a<start+w:
                        self.v|=data[((a-start)*m+b)*m+c]<<j
        self.setup=len(self.calls)
    def ask(self,x,y,z):
        assert weight((x,y,z),self.m)<=self.w
        self.calls.append([x,y,z])
        return self.raw(x,y,z)
    def project(self,x,y,z):
        v=dot(x&y,z)
        for j,I in enumerate(itertools.combinations(range(self.m),3)):
            if self.v>>j&1:v^=det((x,y,z),I)
        return v
    def logical(self,x,y,z):
        a,b,c=[v&self.H for v in (x,y,z)]
        p=self.project(a,b,c);start=len(self.calls)
        for q in ((x^a,y,z),(y^b,a,z),(z^c,a,b)):
            # Diagonal calibration also makes rank-deficient requests free.
            if all(q):
                if q[0] in (q[1],q[2],q[1]^q[2]) or q[1]==q[2]:
                    p^=dot(q[0]&q[1],q[2])
                else:p^=self.ask(*q)
        self.used.append(dict(q=[x,y,z],span=[start,len(self.calls)],value=p))
        return p
@cache
def code4(T):
    plan={}
    for x in axes(4):
        for y,z in itertools.product(range(1,16),repeat=2):
            q=(x,y,z);m=pack(det(q,I) for I in itertools.combinations(range(4),3))
            if m:plan.setdefault(m,q)
    assert set(plan)==set(range(1,15))
    if T==2:rows=list(range(4,15))
    elif T==1:
        rows=next(S for S in itertools.combinations(plan,7)
                   if all(sum(dot(a,i) for a in S)>=3 for i in range(1,16)))
    else:rows=axes(4)
    assert min(sum(dot(a,v) for a in rows) for v in range(1,16))>=2*T+1
    return list(rows),plan
def extend_form(m,mask):
    # construct the rows of an orthogonal matrix with the desired leading restriction
    from split import extend,orth,coord,embed
    pairs=list(itertools.combinations(range(m-1),2))
    cols=axes(m)
    for i,j in pairs:
        k=total(1<<c for h,(a,b,c) in enumerate(itertools.combinations(range(m),3))
                if a==i and b==j and mask>>h&1)
        cols.extend([(1<<i if v&1 else 0)^(1<<j if v&2 else 0)^(k if v&4 else 0) for v in range(1,8)])
    cols.append(0)
    R=[pack(v>>i&1 for v in cols) for i in range(m)]
    S=R+orth(extend(x^embed(R,coord(R,x)) for x in axes(len(cols))))
    return [pack(x>>i&1 for x in S) for i in range(len(S))]
def test():
    for t in range(3):
        rows,_=code4(t)
        for m in range(16):
            for k in range(t+1):
                for pos in itertools.combinations(range(len(rows)),k):
                    v=iter(dot(j,m)^(i in pos) for i,j in enumerate(rows))
                    z=Slice(6,4,1,t,lambda x,y,w:next(v)^dot(x&y,w),True)
                    assert z.v==m
    for m in (3,4,5):
        for v in range(1<<comb(m,3)):
            F=extend_form(m,v)
            assert len(F)==m+7*comb(m-1,2)+1
            assert all(dot(a,b)==int(i==j) for i,a in enumerate(F) for j,b in enumerate(F[:i+1]))
            assert v==pack(cube(F,*q) for q in itertools.combinations(axes(m),3))
    for r,m,w,t in [(6,4,1,1),(8,5,2,2),(8,6,2,0),(10,5,1,3)]:
        F=[14,13,11,7]+axes(r)[4:]
        pos=iter(range(10**7))
        def raw(*q):return cube(F,*q)^(next(pos)<t)
        z=Slice(r,m,w,t,raw)
        assert acquire(r,t,z.logical)==sorted(F)
        print('slice r,m,w,t,setup,total',r,m,w,t,z.setup,len(z.calls))
    print('all restrictions m=3,4,5 realized; optimum short linear code lengths', [len(code4(t)[0]) for t in range(3)])
if __name__=='__main__':test()
