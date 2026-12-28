# Agent-written, 2026-12-26. Which directions can be built by counting, from (1,1). Own code, no libraries, a few seconds.
# This reruns, in my own code, the table in 3-studies/otherness/axiom-return-1220/Result.md section 4 (their verify.py was
# read, not run). A history is X (swap), Z (sign of the second input) or R (the first input put in both); a stage takes the
# same pair through up to k histories and adds the net counts. Directions are counted up to a nonzero factor.
from math import gcd
from itertools import product
X=lambda p:(p[1],p[0]); Z=lambda p:(p[0],-p[1]); R=lambda p:(p[0],p[0])
def words(menu,n):
    out={(lambda p:p)}; ws=[(lambda p:p)]
    for _ in range(n):
        ws=[ (lambda f,g:(lambda p:g(f(p))))(w,m) for w in ws for m in menu]; out|=set(ws)
    return ws
def norm(p):
    a,b=p
    if a==0 and b==0: return None
    g=gcd(a,b); a,b=a//g,b//g
    if a<0 or (a==0 and b<0): a,b=-a,-b
    return (a,b)
def reach(menu,k,stages,bound):
    hist=[]
    for n in range(0,4):
        for w in product(menu,repeat=n):
            def f(p,w=w):
                for m in w: p=m(p)
                return p
            hist.append(f)
    seen={norm((1,1))}; frontier={(1,1)}
    for _ in range(stages):
        new=set()
        for p in frontier:
            outs=[h(p) for h in hist]
            for r in range(1,k+1):
                for combo in product(range(len(outs)),repeat=r):
                    s=(sum(outs[i][0] for i in combo),sum(outs[i][1] for i in combo)); d=norm(s)
                    if d and max(abs(d[0]),abs(d[1]))<=bound and d not in seen: seen.add(d); new.add(d)
        frontier=new
    return seen
B=6
want={norm((a,b)) for a in range(-B,B+1) for b in range(-B,B+1) if (a,b)!=(0,0)}
for name,menu,k in (('X, Z, at most 2 a stage',(X,Z),2),('X, Z, at most 3 a stage',(X,Z),3),('X, Z, R, at most 2 a stage',(X,Z,R),2)):
    got=reach(menu,k,8,B)
    print(f'{name}: {len(got & want)} of the {len(want)} directions with coordinates up to {B}' + ('' if got>=want else f'. Only: {sorted(got & want)}'))
ports={(1,0),(0,1),(1,1),(1,-1),(2,1)}
print('the five ports given to 10-When: (1,0) (0,1) (1,1) (1,-1) (2,1). Built with X, Z, R, at most 2 a stage:',ports<=reach((X,Z,R),2,8,B))
print('(2,1) in one stage from (1,0): R puts the first count in both places, (1,1), and the pair itself is added: R(1,0) + (1,0) =',tuple(a+b for a,b in zip(R((1,0)),(1,0))))
