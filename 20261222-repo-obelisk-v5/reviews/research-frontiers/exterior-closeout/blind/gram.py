from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
from math import sqrt

PAIRS = list(combinations(range(4), 2))
DEPTHS = [Q(n,16) for n in (6,7,8,9)]

def clip(poly, f):
    out = []
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp,fq = f(*p),f(*q)
        if fp >= 0:
            out.append(p)
        if (fp < 0 < fq) or (fq < 0 < fp):
            t = fp/(fp-fq)
            out.append(tuple(a+t*(b-a) for a,b in zip(p,q)))
    return out

def pieces(pair):
    s,t = (DEPTHS[i] for i in pair)
    # Each clipped piece has a linear formula for one lobe.
    for p in (s,t):
        for x,y in product((-1,1),repeat=2):
            yield (lambda r,D,p=p,x=x,y=y,d=t-s: 1-(x*(r-p)+y*(D-p))/d,
                   lambda r,D,p=p,x=x: x*(r-p),
                   lambda r,D,p=p,y=y: y*(D-p))

def simplex_integral(p,q,r,f,g):
    # Exact degree-three rule for a triangle, applied to radial Jacobian * f * g.
    double_area = abs((q[0]-p[0])*(r[1]-p[1])-(r[0]-p[0])*(q[1]-p[1]))
    def value(a,b,c):
        radius,depth = (a*x+b*y+c*z for x,y,z in zip(p,q,r))
        return radius*f(radius,depth)*g(radius,depth)
    mid = value(Q(1,3),Q(1,3),Q(1,3))
    side = sum(value(*[Q(3,5) if i==j else Q(1,5) for j in range(3)]) for i in range(3))
    return double_area/2*(-Q(9,16)*mid+Q(25,48)*side)

@lru_cache(None)
def overlap(a,b):
    total = Q(0)
    for fs,gs in product(pieces(a),pieces(b)):
        poly = [(Q(0),Q(0)),(Q(1),Q(1)),(Q(0),Q(1))]
        for f in fs+gs:
            poly = clip(poly,f)
        if len(poly)>2:
            total += sum(simplex_integral(poly[0],poly[i],poly[i+1],fs[0],gs[0])
                         for i in range(1,len(poly)-1))
    return total

if __name__ == '__main__':
    base_mass = [overlap(i,i) for i in PAIRS]
    assert all(m==(DEPTHS[j]-DEPTHS[i])**2*((DEPTHS[i]+DEPTHS[j])/6-(DEPTHS[j]-DEPTHS[i])/20)
               for m,(i,j) in zip(base_mass,PAIRS))
    gram=[[float(overlap(i,j))/sqrt(float(a*b)) for j,b in zip(PAIRS,base_mass)]
          for i,a in zip(PAIRS,base_mass)]
    d=[0,-1,1,1,-1,0]
    gd=[sum(a*b for a,b in zip(row,d)) for row in gram]
    d2 = sum(a*b for a,b in zip(d,gd))
    print('order', PAIRS)
    for row in gram: print([round(a,8) for a in row])
    print('D^2',d2,'G delta',gd)
    print('reflected 14 coefficients', [(1 if i==2 else 0)-2*dot/d2 for i,dot in enumerate(gd)])
