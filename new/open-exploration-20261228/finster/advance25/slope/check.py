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
def gen():
 E=[tuple(2*v*int(k==i) for k in range(5)) for i in range(5) for v in (1,-1)]
 n=len(E);Den=1000*D*n;Z=200000
 assert 2*70711**2>100000**2
 def entry(e,p,q):
    return (dot(e,e)*(p==q)-dot(inc(e,p),inc(e,q)))*100000,141422*pf(e,p,q)
 matrices=[[[entry(e,p,q) for q in edges] for p in edges] for e in E]
 ref=(1,1,0,0,0,0)
 col=[(0,0,100,0),(100,0,0,0),(1000,-900,0,1000),(600,-300,-200,600),(400,0,-300,0)]
 def init(k):
    R=[tuple(int(j==0) for j in range(6))]+[tuple(int(1<=j<=i) for j in range(6)) for i in range(1,6)]
    R[k]=ref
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
    dp,t,W=v
    assert type(dp)==int and dp>=0
    assert len(W)==len(E)
    assert all(len(w)==5 and all(type(r)==int and r>=0 for r in w) and sum(w)==D for w in W)
    alpha,aa,gg,b=zip(*[[dot(row,q) for q in zip(*col)] for row in W])
    # For 0<=g<=A multiply A by any coefficient below both endpoint coefficients.
    theta=min(sum(aa),sum(aa)+sum(gg))
    if t!=None:
        assert type(t)==int
        theta=min(theta,100*t)
    pnum=min(dp*10000,sum(aa)-theta)
    if min(x[0] for x in R)==0:assert dp==0
    def price(X,Y):
        a,c=X[0],Y[0];w,l=X[1:],Y[1:]
        H=sum(p*(a+dot(w,e))*(c+dot(l,e)) for p,e in zip(alpha,E))
        return H+theta*(2*dot(w,l)-a*c)-900*D*10*a*c
    pol=[];zeros=0
    for X,Y in combinations_with_replacement(R,2):
        u=price(X,Y)
        if X==Y and X in (ref,(1,1,1,1,1,1)):assert u==0,(u,k,path);zeros+=1
        else:
            assert u>0,(k,path,X,Y,u)
            pol.append(F(u,Den*max(map(abs,X))*max(map(abs,Y))))
    M0=[[sum(l*mat[i][j][0] for l,mat in zip(b,matrices))+theta*Z*int(i==j) for j in range(10)] for i in range(10)]
    M1=[[sum(l*mat[i][j][1] for l,mat in zip(b,matrices)) for j in range(10)] for i in range(10)]
    def charged(r):
        d,*w=r
        return [[(d*5*M1[i][j]-2*pnum*sum(w[k]*matrices[2*k][i][j][1] for k in range(5))) for j in range(10)] for i in range(10)]
    rr=R if pnum else [(1,0,0,0,0,0)]
    Ms=[(r[0]*5,charged(r)) for r in rr]
    for p in range(1,10):
        margin=10**p
        if all(positivetest2([[margin*(d*M0[i][j]+s*C[i][j])-d*Den*Z*int(i==j) for j in range(10)] for i in range(10)]) for d,C in Ms for s in [-1,1]):break
    else:raise ValueError(k,path)
    table.append((len(table)+1,k,path,min(pol),F(1,margin),zeros,pnum,len(Ms)))
 def positivetest2(mat):
    try:return positivetest(mat)
    except AssertionError:return False
 data=json.load(open('insertion.json'))
 assert len(data)==2
 for k,node in enumerate(data):visit(k,'',init(k),node)
 out='leaf,root,path,polar,matrix,zeros,charge,vertices\n'+''.join(','.join(map(str,row))+'\n' for row in table)
 path=Path('ledger.csv')
 if sys.argv[1:]==['--write']:path.write_text(out)
 assert path.read_text()==out
 print('PASS',len(table),'cones',len(table)*21,'polars',sum(x[5] for x in table),'contact zeros',sum(x[-1] for x in table)*20,'positive leading minors')
 print('Minimum strict polar / matrix reserve',min(x[3] for x in table),min(x[4] for x in table))
gen()
