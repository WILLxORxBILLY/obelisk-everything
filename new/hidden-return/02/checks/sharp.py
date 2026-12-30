import csv
from fractions import Fraction as F
from itertools import combinations
from gates import G,weights,rows,dot,support

# Optimal over all menus, including schedules with more than two elapsed ticks.
def sharp(n,h,p):
    if n==7: return F(1)
    if n>=3:
        need=1 if n>=5 else 2
        return min(F(3,2),1/p**need) if p and h>=need else F(3,2)
    if not p or h<3-n: return None
    r=1/p
    if n==2: return max(r,1+r/2)
    return max(r*r,(1+r+r*r)/2)
best={}
for a in csv.DictReader(open('data/menus.csv')):
    p,h,n=F(a['rho']),int(a['H']),int(a['size'])
    key=n,h,p
    best.setdefault(key,[])
    x=tuple(map(F,a['witness'].split()))
    assert sum(x)==0 and any(x)
    w=weights(sum(1<<G.index(c) for c in a['menu']),h,p)
    cost=max(u*abs(dot(row,x)) for u,row in zip(w,rows))
    assert (not cost)==(a['maximum']=='inf')
    if cost:
        val=F(a['maximum'])
        assert support(x)==val*cost
        best[key].append(val)
for key,L in best.items(): assert min(L,default=None)==sharp(*key)
print(len(best),'sharp optima with matching witnesses')
def rectangular(cols):
    a=[(-u-v-w,-u+v+w,u-v+w,u+v-w) for u,v,w in cols]
    assert all(sum(c)==0 for c in zip(*a))
    errors=[sum(abs(dot(r,col)) for col in a) for r in rows]
    return [F(sum(sum(map(abs,c)) for c in a),2*d) if d else None for d in errors]
assert rectangular([(1,1,1),(-1,0,0),(0,-1,-1)])==[F(7,4)]*3+[F(7,6),F(7,4),F(7,2),F(7,2)]
assert rectangular([(1,1,1),(-1,0,0),(0,-1,0),(0,0,-1)])[:3]==[F(9,4)]*3
assert rectangular([(1,0,0),(-1,0,0),(0,1,0),(0,-1,0)])==[2,2,None,2,2,2,2]
print("exact rectangular lower witnesses for 4 by 3 and 4 by 4")
