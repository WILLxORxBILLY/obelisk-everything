"""Alternate reader. Direct vectors, sampled exact interpolation, independent interval subdivision."""
import csv,sys,json
from fractions import Fraction as Q
from itertools import product,combinations
from math import prod,comb,lcm
from collections import Counter
import numpy as np
import sympy as sp
assert __debug__
A=[np.array(m,dtype=object)for m in json.load(open('blocks.json'))]
for m in A:
 assert np.array_equal(m,m.T)
 n=m.copy()
 while len(n):
    assert n[0,0]>0
    n=n[1:,1:]-np.outer(n[1:,0],n[0,1:])*Q(1,n[0,0])
dirs=[x for x in product((-1,0,1),repeat=5) if sum(map(abs,x))%2]
records={}
for x,y in product(dirs,repeat=2):
 i,j=sum(map(abs,x)),sum(map(abs,y))
 if j<i:continue
 seq=[a*b for a,b in zip(x,y) if a*b]
 n=len(seq)
 records[(i,j,n,seq.count(-1))]=seq
assert len(records)==27 and len(dirs)==122
def prepare(key):
 i,j,n,m=key
 f={1:1,3:Q(3,5),5:Q(1,2)}
 a,b=2*i*f[i]**2,2*j*f[j]**2
 o=2*sum(records[key])*f[i]*f[j]
 E=[n-Q(i*j,5)]+[sum(prod(v)for v in combinations(records[key],r))for r in range(1,5)]
 def pad(v,k,r):
    if r==8:return np.array([p if s==k else 0 for s in (1,3,5) for p in v[int(s!=3):]],dtype=object)
    return np.array([p if s==k else 0 for s in (1,3,5) if (s<5 if r==0 else s>=r)for p in v],dtype=object)
 ct=(i==j==1 or (i==j==5 and not m%2))
 def val(x,y):
    V=[(x-1)**h for h in range(4)];W=[(y-1)**h for h in range(4)]
    d=Q(1,10**9)
    P=sum(E[r]*(pad(V,i,r)@A[r]@pad(W,j,r))for r in range(5))+pad(V,i,8)@A[8]@pad(W,j,8)
    if i==j==3:P+=sum(c*(V@A[r+5]@W)for r,c in enumerate([E[1]*(n-2),E[2]*(n-Q(7,3)),E[1]*((n==3)-Q(1,6)-Q(n-2,2))]))
    g=(a-x*x)*(b-y*y)
    return d*P+Q(47,50)*(x*y)**2-Q(7,50)*g+Q(1,100000)*(((x-1)**2+(y-1)**2)if ct else 1),(x*y+o)**2-g
 def tab(transform,mode,X,Y):
    M=[]
    for x in X:
        row=[]
        for y in Y:
            K,H=val(x,y)
            row.append((H if mode=='H' else 0 if mode=='zero' else lam(x,y)*H)-K)
        M.append(row)
    return transform@M@transform.T
 delta=Q(1,262144)
 modes=['H','zero']
 if ct:
    nodes=[Q(1)+k for k in range(4)]
    R=np.array(sp.Matrix([[i**j for j in range(4)]for i in range(4)]).inv().tolist(),dtype=object)
    R=np.vectorize(Q,otypes=[object])(R)
    if o in (0,Q(1,2)):
        q=Q(17,40) if i==1 else Q(67,150)
        c=(-tab(R,'zero',nodes,nodes)[1,1]-2*q*o)/(4*(a+o))
        def lam(x,y):return q+c*(x+y-2)
        assert 0<=q-2*abs(c)*delta and q+2*abs(c)*delta<=1
        modes.append('slope')
    P=tab(R,'zero' if o==Q(-3,2) else modes[-1] if len(modes)>2 else 'H',nodes,nodes)
    assert not (P[0,0] or P[0,1] or P[1,0])
    assert min(P[0,2],P[2,0])>abs(P[1,1])/2+sum(abs(P[u,v])*delta**(u+v-2) for u,v in product(range(4),repeat=2) if u+v>2)
 ext={1:Q(141422,100000),3:Q(146970,100000),5:Q(158114,100000)}
 X,Y=ext[i],ext[j]
 assert a<=X**2 and b<=Y**2
 R=np.array([[6,0,0,0],[-5,18,-9,2],[2,-9,18,-5],[0,0,0,6]],dtype=object)
 T={}
 for mode in modes:
    B=tab(R,mode,[k*X/3 for k in range(4)],[k*Y/3 for k in range(4)])
    T[mode]=B*lcm(*(c.denominator for c in B.flat))
    T[mode]=np.vectorize(int,otypes=[object])(T[mode])
 return ct,T,X,Y,(lam if "slope" in modes else None)
R=np.array([[8,0,0,0],[4,4,0,0],[2,4,2,0],[1,3,3,1]],dtype=object)
sub=[R,R[::-1,::-1]]
def replay(key,bank):
 ct,T,X,Y,lam=prepare(key)
 def rec(s,h,i,j,T):
    if s in bank:
        m=bank.pop(s)
        if m=='local':
            assert ct and max(abs(x-h)for x in [i*X,j*Y,(i+1)*X,(j+1)*Y])<=Q(h,262144)
        elif m=='outside':
            assert any(b==3 and h<p*w and (p+1)*w<Q(113*h,100)for b,p,w in [(key[0],i,X),(key[1],j,Y)])
        else:
            assert m in T and min(T[m].flat)>=0
            if m=='slope':
                assert all(0<=lam((i+u)*X/h,(j+v)*Y/h)<=1 for u,v in product([0,1],repeat=2))
        return
    assert len(s)<23
    for k in range(4):
        U,V=sub[k%2],sub[k//2]
        rec(s+str(k),2*h,2*i+k%2,2*j+k//2,{m:U@v@V.T for m,v in T.items()})
 rec('',1,0,0,T)
 assert not bank
bank={k:{}for k in records}
tot=Counter()
for row in list(csv.reader(open(sys.argv[1]if len(sys.argv)>1 else 'ledger.csv')))[1:]:
 k=tuple(map(int,row[:4]));s,m=row[4:]
 assert s not in bank[k]
 bank[k][s]=m;tot[m]+=1
for key,g in bank.items():replay(key,g)
print('All 27 relations and 122 local directions verified',sorted(tot.items()))
