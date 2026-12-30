"""Exact bicubic lower certificate over all twenty ray choices."""
from fractions import Fraction as R
from itertools import product
from pathlib import Path
import sys
from math import comb
if not __debug__:raise SystemExit('enable assertions')
def critical(x,y,s):
    def f(u,v):
        return sum(q*(u-1)**k for k,q in enumerate(v))/10000
    def F(v):return f(x,v)*f(y,v)
    z=int(abs(s)==3)
    t=F([0,4340,-53,893])
    h=F([10000,6566,-3318,-2645])
    m=F([10000,-315,-13716,-2637])
    n=F([10000,20298,5344,-6018])
    k=t+(6*z-R(3,5))*h+(2*z-1)*s*m+s*n
    a=R(7,50)*(3-x*x)*(3-y*y)-R(97,100)*x*x*y*y-k
    return a,a+3*(x*x+y*y)+2*s*x*y-9+s*s
def lift(p):
    a,b,c,d=p
    return a,(-5*a+18*b-9*c+2*d)/6,(2*a-9*b+18*c-5*d)/6,d
def trans(p):return tuple(zip(*p))
def start(s):
    V=[R(i*17321,30000) for i in range(4)]
    for branch in [0,1]:
        p=[[critical(x,y,s)[branch] for y in V] for x in V]
        for j in range(2):p=trans([lift(r) for r in p])
        yield p
def half(p,bit):
    out=[]
    for r in p:
        a,b,c,d=r[::1-2*bit]
        out.append([a,(a+b)/2,(a+2*b+c)/4,(a+3*b+3*c+d)/8][::1-2*bit])
    return trans(out)
ledger=[]
def visit(s,u,A,B):
    m,n=min(map(min,A)),min(map(min,B))
    if max(m,n)>0:
        ledger.append([s,u,int(n>m),max(m,n)])
        return
    assert len(u)<28,(s,u,m,n)
    for i in range(2):visit(s,u+str(i),half(A,i),half(B,i))
for s in [-3,-1,1,3]:visit(s,'',*start(s))
payload='cosine3,path,branch,margin\n'+''.join(','.join(map(str,r))+'\n' for r in ledger)
f=Path('rays.csv')
if sys.argv[1:]==['--write']:f.write_text(payload)
assert f.read_text()==payload
print('PASS',len(ledger),'closed cells,',16*len(ledger),'strict Bernstein signs. Minimum',min(r[3] for r in ledger))
