"""Measure the finite footprint of the compactness theorem independently."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base25 import *
import anchor
from itertools import product
from sympy import Matrix,eye,diag,Rational,kronecker_product as kron
os.chdir(here)
A=Matrix([[0,1],[1,0]])
B0=diag(1,-1)
P=[eye(2),A,B0,A*B0]
ij=list(product(range(4),repeat=2))
F0=Matrix([[int((P[i]*P[a]*P[j]*P[b]).trace()/2) for a,b in ij]for i,j in ij])
assert F0*F0.T==4*eye(16)
assert Matrix(4,4,list(F0[15,:]))==diag(-1,1,1,1)
cost=[i.bit_count()+j.bit_count()+2 for i,j in ij]
assert cost[-1]==6 and max(cost[:-1])==5
print('pair tests by length',sorted(collections.Counter(cost[:-1]).items()))
# With one additional row dropped a rank-deficient matrix can be invisible.
for k in range(15):
 for s in (1,-1):
    Y=(F0[15,:]+s*F0[k,:]).T
    if Matrix(4,4,list(Y)).rank()<=3:break
 else:continue
 assert all((F0*Y)[i]==0 for i in range(15)if i!=k)
 print('dropped row, sign, invisible rank',k,s,Matrix(4,4,list(Y)).rank())
 break
else:raise AssertionError
# A noncompact gauge hides bounded actions. An unbounded two-letter trace
# persists in the absence of bounded pair insertions.
Z=kron(eye(2),B0)
for h in (1,2,20,100):
 G=diag(2**h,1,1,1)
 anchor0=[kron(a,eye(2))for a in P[1:3]]
 assert (G*anchor0[0]*G.inv())[0,2]==2**h
 y=Rational(2**h);c=(y+1/y)/2;v=(y-1/y)/2
 V=kron(eye(2),Matrix([[c,v],[-v,-c]]))
 assert V*V==eye(4) and (Z*V).trace()==4*c
 assert all((kron(a,eye(2))*V).trace()==0 for a in P)
assert (Z*V).inv().trace()==(Z*V).trace()
print('diagonal gauge and two-reflection control',h, (Z*V).trace())
S=list(anchor.anchors())
assert len(S)==130
for t,m,n,(a,b0,c0) in S:
    assert all((triangles[i],t)in X for i in (a,b0,c0))
    assert all(triangles[i] in R0 for i in (a,b0))
    assert all(triangles[i]in g[triangles[j]]for i,j in C((a,b0,c0),2))
m=max(u[1]for u in S)
print('stations, maximum letters, scalar trace bound',len(S),m,4*m+15*m*(m+1)//2)
plans=json.load(open('../24/fold.json'))
assert len(plans)==53 and all(set(p['ts'])<={t for t,*_ in S}for p in plans)
assert all(p['initial']+len(p['forest'])+sum(p['waves'])==2513 for p in plans)
print('example',next(p for p in plans if p['ts']==[6,26,65,194])['waves'])
