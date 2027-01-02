"""Independent rational audit by diagonal and midpoint evaluation."""
import csv
from fractions import Fraction as Q
from itertools import product,combinations_with_replacement
from collections import defaultdict
if not __debug__:raise SystemExit('assertions required')
def table(f):return list(csv.reader(open(f+'.csv')))[1:]
Z=Q(0)
levels=[tuple(map(Q,r)) for r in table('supports')]
assert levels[0][0]==0 and levels[-1][0]==3
for a,b in zip(levels,levels[1:]):assert a[0]<b[0]
for g,x,y,p in levels:
    assert 0<x<=1 and Q(1,50)<=y<=Q(1,10) and Q(3,40)<=p<=Q(46,125)
rhs=Q(19,50)+Q(2,3)+Q(1,32)+Q(1,10)
assert Q(3,40)*61-1-Q(5,8)>rhs
assert 2*1024*Q(1,50)/4-Q(6,5)*64/16-1-Q(5,8)-Q(138,125)>rhs
assert Q(7,50)*9>rhs
print('PASS three tails by exact scalar bounds')
def mid(x,y):
    return tuple((r+s)/2 for r,s in zip(x,y))
def invert(p,i,j):
    return 2*p-(i+j)/2
def verify(box,globals,dual):
    q,b,d,v,R=dual
    assert min(q,b,d)>0 and min(v,R)>=0 and 20*d*R*R<=1-v*v
    pts=[]
    for g,t,u in product(*box):
        A=1+g+2*t+u
        maxfactor=(u+2*t)**2/8 if u>2*t else t*u
        H=20+12*A+8*t-2*((u+2*g)/q+q*maxfactor)
        E=4*(A+5)**2+64+64*A+2*g*g-8*H
        U=24*(A+1)+Q(29,4)*(E/b+b)
        r=R-R*(U-d)/(2*d)
        assert r>=0
        pts.append((A,g,t,H,r))
    def price(k,z):
        A,g,t,H,r=z
        G,X,Y,P=k
        return (Q(7,50)*G*G-X*X-Q(125,2)*Y*Y+P*(g-G)
              +2*Y*v*(A+5)-G*Q(2,5)*g*v*v+2*X*H*r
              -Q(118,125))
    L,T=globals
    data=[(L,[]),(mid(L,T),[]),(T,[])]
    for k,dst in data:
        endpoints=[price(k,z) for z in pts]
        for i,j in combinations_with_replacement(range(8),2):
            a,b=pts[i],pts[j]
            m=mid(a,b)
            gr=invert(m[1]*m[4],a[1]*a[4],b[1]*b[4])
            dst.append(invert(price(k,m),endpoints[i],endpoints[j])-400*k[0]*gr**2)
    a,b,c=[v for k,v in data]
    return min(min(a),min(c),min(map(invert,b,a,c)))
cuts=defaultdict(set);leaves=set()
rows=table('ledger')
for n,path,*rest in rows:
    n=int(n)
    assert 0<=n<len(levels)-1 and (n,path) not in leaves
    leaves.add((n,path))
    for i,ch in enumerate(path):cuts[n,path[:i]].add(int(ch))
for a in cuts.values():assert sorted(a) in [[2*i,2*i+1] for i in range(4)]
assert not set(cuts)&leaves and all((n,'') in cuts or (n,'') in leaves for n in range(len(levels)-1))
print('PASS complete prefix trees with consistent split dimensions')
counts=defaultdict(int);worst={}
for n,path,*terms in rows:
    n=int(n)
    ranges=[[Z,Q(m)] for m in [64,1,1024,1]]
    from math import isqrt
    for ch in path+'!':
        G,T,U=(ranges[k][1] for k in range(3))
        def root(v):
            z=Q(1+isqrt(10**12*v.numerator//v.denominator),10**6)
            assert z*z>v and (z-Q(1,10**6))**2<=v
            return z
        edge=max(Z,1-root((G+U+root(U**2+2*G*U))/399))
        ranges[1][0]=max(ranges[1][0],edge*edge)
        assert ranges[1][0]<=T
        if ch=='!':break
        i,side=divmod(int(ch),2)
        ranges[i][1-side]=sum(ranges[i])/2
    def globalpoint(t):return tuple((1-t)*l+t*r for l,r in zip(levels[n],levels[n+1]))
    value=verify(ranges[:3],list(map(globalpoint,ranges[3])),list(map(Q,terms[:-1])))
    assert value==Q(terms[-1])>Q(1,10**6)
    counts[n]+=1
    worst[n]=min(value,worst.get(n,value))
print('PASS',len(leaves),'leaf minima and',108*len(leaves),'polar signs from quadratic interpolation')
print('minimum >',str(Q(int(min(worst.values())*10**12),10**12)))
out='slab,left,right,closed,open,lower\n'
for k in range(len(levels)-1):
    out+=','.join(map(str,(k,levels[k][0],levels[k+1][0],counts[k],0,Q(int(worst[k]*10**12),10**12))))+'\n'
from pathlib import Path
import sys
if sys.argv[1:]==['--write']:Path('coverage.csv').write_text(out)
assert Path('coverage.csv').read_text()==out
