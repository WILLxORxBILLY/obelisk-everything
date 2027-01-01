"""Finite-prefix extrema. Compare integer entropy products, with no logs."""
from math import prod
from fractions import Fraction as Q
from pathlib import Path
import json
assert __debug__
def score(a,b,c,d):
    # return M*U and 2^(M*C)
    return (sum(Q(4*x*y,x+y)for x,y in [(a,b),(c,d)]if x+y),
            Q((a+b)**(a+b)*(c+d)**(c+d),a**a*b**b*c**c*d**d))
def witness(k,m):
    r=min(m,k-2)
    return r,0,(m-r+1)//2,(m-r)//2
# Every realizing graph must have at least as many vertices as distinct
# prefix heights, including the last. The heights themselves suffice.
def scan(a,b,c,d,heights,depth):
    L=a+b+c+d
    heights=heights|{(a-b,c-d)}
    if L:small[a,b,c,d]=min(small.get((a,b,c,d),L+1),len(heights))
    if L==depth:return
    for i in range(4):
        p=[a,b,c,d];p[i]+=1
        scan(*p,heights,depth)
small={}
scan(0,0,0,0,set(),10)
for m in range(1,11):
    for k in range(2,12):
        v=[score(*x) for x,h in small.items() if sum(x)==m and h<=k]
        assert score(*witness(k,m))==tuple(map(min,zip(*v)))
print('All',sum(4**m for m in range(1,11)),'two-label words through length 10. Both sharp optima in all 100 tests.')
out=[]
for k in range(2,33):
    row=[]
    for m in range(1,65):
        r,_,x,y=witness(k,m)
        u,t=score(r,0,x,y)
        assert u==0 if m<=k-1 else u==m-k+2-Q((m-k+2)%2,m-k+2)
        row.append([r,x,y,str(u/m),str(t)])
    out.append(row)
Path('horizon.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
print('31 state budgets, 64 horizons. Each row gives chain length, up, down, U and 2^(M C).')
