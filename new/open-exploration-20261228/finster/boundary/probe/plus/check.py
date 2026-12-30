"""Exact dual test using integer matrices, normalized polars and Bareiss elimination."""
from itertools import product,combinations,combinations_with_replacement
from math import prod,gcd
from fractions import Fraction as F
from pathlib import Path
import json,sys
if not __debug__:raise SystemExit('assertions required')
D=10**8
edges=list(combinations(range(5),2))
def dot(v,w):return sum(x*y for x,y in zip(v,w,strict=True))
def lin(a,v,b,w):return tuple(a*x+b*y for x,y in zip(v,w,strict=True))
def inc(e,p):
 i,j=p
 return tuple(e[j] if k==i else -e[i] if k==j else 0 for k in range(5))
def pf(e,p,q):
 v=p+q
 if len(set(v))<4:return 0
 h=10-sum(v)
 return e[h]*(-1)**(h+sum(i>j for i,j in combinations(v,2)))
def positivetest(M):
 # successive leading minors
 pivot=1
 while M:
    h=M[0][0]
    assert h>0,h
    M=[[(h*w-u*v)//pivot for w,v in zip(row[1:],M[0][1:])] for row in M[1:] for u in [row[0]]]
    pivot=h
 return True
def gen(mode,mixed=False):
 d=mode=='D'
 E=([e for e in product((1,-1),repeat=5) if prod(e)==1] if d else
    [tuple(2*v*int(k==i) for k in range(5)) for i in range(5) for v in (1,-1)])
 n=len(E);Den=300*D*n;Z=200000
 assert 2*70711**2>100000**2
 def entry(e,p,q):
    return (dot(e,e)*(p==q)-dot(inc(e,p),inc(e,q)))*100000,141422*pf(e,p,q)
 matrices=[[[entry(e,p,q) for q in edges] for p in edges] for e in E]
 ref=(2,1,1,1,1,1) if d else (1,1,0,0,0,0)
 col=[(0,0,63,0),(42,0,0,0),(300,-387,0,300),(192,-144,-81,192),(128,0,-129,0)] if d else [(0,0,42,0),(42,0,0,0),(300,-258,0,300),(192,-96,-54,192),(128,0,-86,0)]
 def init(k):
    R=[tuple(int(j==0) for j in range(6))]+[tuple(int(1<=j<=i)*(-1 if j==5 and k==2 else 1) for j in range(6)) for i in range(1,6)]
    if k<2:R[(5 if d else 1)*k]=ref
    return R
 table=[]
 def visit(k,path,R,v):
    if len(v)==5:
        i,j,r,m,n=v
        assert 0<=i<j<6 and type(r)==int and abs(r)<=100
        l=lin(2**max(r,0),R[i],2**max(-r,0),R[j]);g=gcd(*l)
        x=tuple(t//g for t in l)
        for c,h,b0 in [('0',i,m),('1',j,n)]:
            S=R.copy();S[h]=x;visit(k,path+c,S,b0)
        return
    t,W=v
    assert len(W)==len(E)
    assert all(len(w)==5 and all(type(r)==int and r>=0 for r in w) and sum(w)==D for w in W)
    alpha,aa,gg,b=zip(*[[dot(row,q) for q in zip(*col)] for row in W])
    # For 0<=g<=A multiply A by any coefficient below both endpoint coefficients.
    theta=min(sum(aa),sum(aa)+sum(gg))
    drop=Den//200
    if mixed:
        t,drop=t
        assert type(drop)==int and drop>=0
    if t!=None:
        assert type(t)==int
        theta=min(theta,t)
    def price(X,Y):
        a,c=X[0],Y[0];w,l=X[1:],Y[1:]
        H=sum(p*(a+dot(w,e))*(c+dot(l,e)) for p,e in zip(alpha,E))
        U=lin(2,w,-a,E[0]);V=lin(2,l,-c,E[0])
        if mixed:
            return H+theta*(2*dot(w,l)-a*c)+(F(399,400)*(2*(sum(aa)-theta)+drop)-(102 if d else 115)*(Den//100))*a*c
        return H+theta*(2*dot(w,l)-a*c)-47*(Den//50)*a*c-(Den//400)*dot(U,V)
    pol=[];zeros=0
    for X,Y in combinations_with_replacement(R,2):
        u=price(X,Y)
        if not mixed and X==Y==ref:assert u==0;zeros+=1
        else:
            assert u>0,(k,path,X,Y,u)
            pol.append(F(u,Den*max(map(abs,X))*max(map(abs,Y))))
    M0=[[sum(l*mat[i][j][0] for l,mat in zip(b,matrices))+(theta-drop)*Z*int(i==j) for j in range(10)] for i in range(10)]
    M1=[[sum(l*mat[i][j][1] for l,mat in zip(b,matrices)) for j in range(10)] for i in range(10)]
    for p in range(1,8):
        margin=10**p
        if all(positivetest2([[margin*(M0[i][j]+s*M1[i][j])-Den*Z*int(i==j) for j in range(10)] for i in range(10)]) for s in [-1,1]):break
    else:raise ValueError(k,path)
    table.append((len(table)+1,k,path,min(pol),F(1,margin),zeros))
 def positivetest2(mat):
    try:return positivetest(mat)
    except AssertionError:return False
 data=json.load(open(mode.lower()+'mix.json' if mixed else ('cones.json' if d else 'word.json')))
 assert len(data)==(3 if d else 2)
 for k,node in enumerate(data):visit(k,'',init(k),node)
 out='leaf,root,path,polar,matrix,zeros\n'+''.join(','.join(map(str,row))+'\n' for row in table)
 path=Path(mode.lower()+'mix.csv' if mixed else ('ledger.csv' if d else 'word.csv'))
 if sys.argv[1:]==['--write']:path.write_text(out)
 assert path.read_text()==out
 print('PASS',mode,'small-cap' if mixed else 'unrestricted',len(table),'cones',len(table)*21,'polars',sum(x[-1] for x in table),'contact zeros',len(table)*20,'positive leading minors')
 print('Minimum strict polar / matrix reserve',min(x[3] for x in table),min(x[4] for x in table))
gen('D',True);gen('W',True)

def radial(r):
    chord=F(47,50)+(r-1)*(-8*r*r+27*r+15)/(50*r) if r>=1 else F(47,50)+F(23,50)*(1-r*r)
    envelope=max(chord,F(7,50)*r*r)
    target=F(47,50)+F(4,25)*abs(r-1)
    assert envelope>=target and (envelope==target)==(r in [1,3])
    return r,1+r*r,envelope,target,envelope-target

rows=[radial(F(i,100)) for i in range(401)]
data='r,radius_squared,lower,linear,slack\n'+''.join(','.join(map(str,row))+'\n' for row in rows)
p=Path('radial.csv')
if sys.argv[1:]==['--write']:p.write_text(data)
assert p.read_text()==data
print('PASS 401 exact radial plot points, analytic envelope and linear bound')
