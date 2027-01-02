"""Exhaust linear spans after each paid turn, including arbitrary XOR DAGs."""
from itertools import product
from functools import lru_cache

def span(rows):
 out=[0]
 for r in rows:out += [r^x for x in out]
 return tuple(sorted(set(out)))
def compute(columns,goal,cost,P):
    first=span(columns)
    assert goal not in first
    @lru_cache(None)
    def canonical(x):return min(x^y for y in first)
    seen={first}
    counts=[1]
    for d in range(1,cost):
        new=set()
        for row in seen:
            assert goal not in row
            members=set(row)
            extra=next((canonical(t)for t in row if t not in first),None)
            for x in row:
                if not x:continue
                for y in row:
                    if (x^y)>=y:continue  # for each actor, y and x+y give the same displacement
                    v=P(x,y)
                    if v in members:continue
                    if goal^v in members:return counts,d
                    if d==2 and cost==3:
                        # A plane modulo the input span has three nonzero cosets.
                        t=canonical(v)
                        new.add(tuple(sorted((extra,t,t^extra))))
                    else:new.add(tuple(sorted(list(row)+[v^t for t in row])))
        seen=new;counts.append(len(seen))
    return counts,cost
def concrete(r,triples,control):
    def pair(x,y):return sum(((x>>i)&1)*((y>>(i^1))&1)for i in range(r))&1
    def pack(v):return sum(x<<(r*i)for i,x in enumerate(v))
    C=[pack(t)for t in zip(*triples)]
    X,Y,Z=C
    mask=(1<<r)-1
    def P(u,v):
        return pack(x*pair(x,y)for x,y in zip(parts(u),parts(v)))
    def parts(u):return [(u>>(i*r))&mask for i in range(len(triples))]
    if control:
        goal=pack(z*pair(x,y)for x,y,z in triples)
        U=P(X,Y); W=P(Y^Z,U)
        assert goal==P(Z^W,U)^W
        return compute(C,goal,3,P)
    goal=pack(y*pair(x,z)*pair(y,z)for x,y,z in triples)
    assert P(Y,P(Z,X))==goal
    return compute(C,goal,2,P)
def control():
    # Every rank-four constant is freely available. Parallel nibbles encode 16 inputs.
    L=0x1111111111111111
    x=0xfedcba9876543210
    def P(a,b):
        c=a&(((b&0xaaaaaaaaaaaaaaaa)>>1)^((b&0x5555555555555555)<<1))
        return a & (((c^(c>>1)^(c>>2)^(c>>3))&L)*15)
    goal=P(4*L,P(P(x,L),2*L))
    assert goal==0x4000400000000000
    return compute([L,2*L,4*L,8*L,x],goal,3,P)
if __name__=='__main__':
    u=concrete(2,list(product(range(4),repeat=3)),True)
    assert u==([1,21,1064],3)
    print("Three independent variables on the four-grade plane. Spans at 0, 1, 2 turns:",u[0],"minimum",u[1])
    m=control()
    assert m==([1,255,239990],3)
    print("Rank-four controlled change with all constants free. Spans through two turns:",m[0],"minimum",m[1])
