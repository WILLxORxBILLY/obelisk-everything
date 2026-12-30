"""Minimal posterior records after t dispatches from the independent prior."""
from math import gcd,prod
from fractions import Fraction as F
from gates import write,move

def switched(t,p):
    if t==0 or p==0:return 1
    n=[len(range(j,t-1,3)) for j in range(3)]
    if p==1:
        d=sum(v>0 for v in n)
        return 4+8*d-4*(n[(t-1)%3]>0)+8*(d>=2)
    return 4*prod(2*v+1 for v in n)
def canonical(q):
    d=gcd(*q)
    return tuple(x//d for x in q) if d else None
def step(q,obs,o,a,p):
    r=[0]*8
    for x,v in enumerate(q):
        if obs(x)==o and v:
            k=x%2^(a*(x>>2))
            y=2*move(x>>1)
            r[y+k]+=v*(p.denominator+p.numerator)
            r[y+1-k]+=v*(p.denominator-p.numerator)
    return canonical(r)
def predictive(q,name,p):
    if name=='blind' or (p==0 and name=='switch'):return (1,)
    if name=='K':return canonical([sum(q[::2]),sum(q[1::2])])
    if name=='product':
        if p==1:return canonical([q[3],q[5],q[7],sum(q)])
        if p==0:return canonical([sum(q[:2]),q[2],q[3],sum(q[4:6]),q[6],q[7]])
        return canonical([sum(q[:2]),*q[2:]])
    return q
rows=[]
for p in [F(0),F(1,4),F(1,2),F(2,3),F(3,4),F(293,294),F(1)]:
    for name,obs in [('blind',lambda x:0),('K',lambda x:x%2),
                     ('product',lambda x:int(x%4==3)),('pair',lambda x:x%4),('switch',lambda x:x%2)]:
        cur={(1,)*8}
        for t in range(13):
            count=len({predictive(q,name,p) for q in cur})
            if name=='switch':assert count==switched(t,p),(p,t,count)
            if name=='pair':assert count==(1 if not t else (2 if t==1 else 4)*(1+(p>0)))
            if name=='product':
                if 0<p<1 and t>=9:assert count==15+(t%3==2)
                if not p and t>=3:assert count==7
                if p==1 and t>=2:assert count==4
            if name=='K':assert count==1+(p>0 and t>0)
            if name=='blind':assert count==1
            rows.append(dict(rho=p,t=t,menu=name,records=count,bits=(count-1).bit_length()))
            if t<12:
                cur={r for q in cur for o in set(map(obs,range(8))) for a in range(1+(name=='switch'))
                     if (r:=step(q,obs,o,a,p))}
write('memory',rows)
for name in ['product','switch']:
    for p in [F(0),F(3,4),F(1)]:
        print(name,p,*[r['records'] for r in rows if r['rho']==p and r['menu']==name])
