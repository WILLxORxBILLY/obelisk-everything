import itertools, random
from fractions import Fraction as F
from math import log2
refs={'e1':(1,0,0),'e2':(0,1,0),'e3':(0,0,1),'n':(F(1,3),F(2,3),F(2,3)),'s':(F(2,3),F(1,3),F(-2,3))}
det=lambda a,b,c:a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
dets=[det(*(refs[k] for k in t)) for t in itertools.combinations(refs,3)]
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
h2=lambda p:0 if p in (0,1) else -p*log2(p)-(1-p)*log2(1-p)
R=lambda v,w:h2((1-float(dot(v,w))/3)/2)
v=(F(2,3),F(-1,3),F(2,3)); w=(F(2,3),F(-1,3),F(-2,3))
first4=[abs(dot(v,refs[k]))==abs(dot(w,refs[k])) for k in ('e1','e2','e3','n')]
fifth=(dot(v,refs['s']),dot(w,refs['s']))
# exhaustive-ish: random rational v,w in the ball with identical five readings must be w = ±v (check via the spanning argument on random pairs constructed to agree on many)
random.seed(1); bad=0
for _ in range(20000):
    v=tuple(F(random.randint(-6,6),12) for _ in range(3)); 
    if dot(v,v)>1: continue
    # candidates w: reflect signs of projections; solve w from any 3 references with chosen signs
    keys=list(refs)
    for signs in itertools.product((1,-1),repeat=3):
        t=keys[:3]; # w_j = ± v_j on axes
        w=tuple(sg*x for sg,x in zip(signs,v))
        if all(abs(dot(v,refs[k]))==abs(dot(w,refs[k])) for k in keys) and w!=v and w!=tuple(-x for x in v): bad+=1
# minimality: for any four references, two pairs -> a perpendicular to first pair, b to second; eps(a+b), eps(a-b) agree on all four, not equal or opposite
cross=lambda a,b:(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
min_ok=True
for four in itertools.combinations(refs,4):
    p,q=[refs[k] for k in four[:2]],[refs[k] for k in four[2:]]
    a,b=cross(*p),cross(*q)
    x=tuple(ai+bi for ai,bi in zip(a,b)); y=tuple(ai-bi for ai,bi in zip(a,b))
    same=all(abs(dot(x,refs[k]))==abs(dot(y,refs[k])) for k in four)
    distinct=x!=y and x!=tuple(-c for c in y)
    min_ok&= same and distinct
print("all 10 triples of the five references span (nonzero determinants):",all(d!=0 for d in dets))
print("example (2,-1,±2)/3 agrees on the first four:",all(first4),"fifth projections:",fifth,"(source: -1/9 and 7/9)")
print("sign-flip candidates agreeing on all five but not ±v:",bad,"| every 4-reference subset has a two-pair counterexample:",min_ok)
