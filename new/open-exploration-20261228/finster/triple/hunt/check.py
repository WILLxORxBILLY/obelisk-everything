"""Produce or verify the exact dyadic ledger for the averaged angular minorant."""
from itertools import product
from math import comb,lcm,prod
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
import sys

if not __debug__:raise SystemExit("run without -O")
root=Path(__file__).resolve().parent
ledger=root/'boxes.csv'
degree=(3,3,4,2)
cycle=(0,1,2,0,1,2,3)
indices=list(product(*(range(d+1) for d in degree)))
place={k:i for i,k in enumerate(indices)}
def blossom(n,i,j):
    return Q(comb(i,j),comb(n,j))

def initial(sign,k):
    i,j,l,h=k
    X,Y,M,T=[tuple(blossom(n,t,r) for r in range(n+1)) for n,t in zip(degree,k)]
    def moment(d):
        return sum(Q(comb(d,2*r)*sign**(d-2*r),2*r+1)*T[r]*sum((-1)**s*comb(2*r,s)*M[d-2*r+s] for s in range(2*r+1)) for r in range(d//2+1))
    _,m,a,b,c=map(moment,range(5))
    angular=(1,m,(4*a-1)/3,2*b-m,(16*c-12*a+1)/5)
    rows=[(1657,1,(0,0,1)),(378,1,(0,0,-2,1)),(169,1,(Q(-1,4),1)),
          (3590,2,(0,0,Q(-3,2),1)),(3964,2,(0,0,-1,1)),
          (14446,3,(0,0,-1,1)),(1230,3,(0,Q(-19,20),1)),
          (121,4,(Q(-3,4),0,0,1))]
    ev=lambda f,U:sum(u*v for u,v in zip(f,U))
    K=sum(r*ev(f,X)*ev(f,Y)*angular[d] for r,d,f in rows)/1000
    A=Q(7,50)*(1-X[2])*(1-Y[2])-Q(24,25)*X[2]*Y[2]-Q(1,2000)-K
    H=X[2]+Y[2]-1+2*X[1]*Y[1]*m+M[2]+Q(9,10)*T[1]*(1-2*M[1]+M[2])
    return A,H

def matrices(axis):
    n=degree[axis]
    left,right=[],[]
    for key in indices:
        i=key[axis]
        def loc(t): return place[key[:axis]+(t,)+key[axis+1:]]
        left.append([(loc(t),comb(i,t)*2**(n-i)) for t in range(i+1)])
        right.append([(loc(t+i),comb(n-i,t)*2**i) for t in range(n-i+1)])
    return left,right
mat=list(map(matrices,range(4)))

def find(A,H):
    u,v,w,z=0,1,1,1
    for a,h in zip(A,H,strict=True):
        if h>0 and -a*v>h*u:u,v=-a,h
        if h<0 and a*z<-h*w:w,z=a,-h
        if (not h and a<0) or u*z>w*v:return None
    if u==0:return Q(0)
    if w==z:return Q(1)
    return Q(u+w,v+z)

def main():
    generate=sys.argv[1:]==['--generate']
    if not generate:assert not sys.argv[1:]
    rows=[]
    proof={} if generate else {p:Q(s) for p,s in (row.split(',') for row in ledger.read_text().splitlines())}
    def walk(path,A,H):
        t=find(A,H) if generate else proof.pop(path,None)
        if t is not None:
            assert 0<=t<=1 and all(t.denominator*a+t.numerator*h>=0 for a,h in zip(A,H,strict=True))
            rows.append(f'{path},{t}\n')
            return
        assert len(path)<45,path
        for bit,M in enumerate(mat[cycle[(len(path)-1)%len(cycle)]]):
            def split(V): return [sum(V[i]*k for i,k in row) for row in M]
            walk(path+str(bit),split(A),split(H))
    for side in (0,1):
        A,H=zip(*(initial(2*side-1,k) for k in indices))
        scale=lcm(*(v.denominator for v in A+H))
        walk(str(side),[int(a*scale) for a in A],[int(h*scale) for h in H])
    assert not proof
    if generate:ledger.write_text(''.join(rows))
    else:assert ledger.read_text()==''.join(rows)
    print('boxes',len(rows),'exact controls',len(indices)*len(rows))
    print('depth counts',sorted(Counter(len(s.split(',')[0]) for s in rows).items()))
if __name__=='__main__':main()
