"""Independent exact replay of the two ledgers in Report 41, Python standard library.

The rooted expression is evaluated numerically over Q before clearing its
common denominator.  The tensor is reconstructed by interpolation, with no
symbolic polynomial implementation, subdivision engine or reference to check.py.
"""
import csv
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from math import comb, factorial, isqrt, lcm, prod
from pathlib import Path

if not __debug__:
    raise SystemExit("assertions required")

root = Path(__file__).resolve().parent
lo, hi = F(-2, 25), F(1, 4)
cuts = (-8, -1, 0, 1, 19, 20, 21, 25)
degree = 8
nodes = range(degree + 1)
indices = tuple(product(nodes, repeat=3))


def read(name, header):
    with (root / name).open(newline="") as file:
        reader = csv.reader(file)
        assert next(reader) == header.split(",")
        rows = list(reader)
        assert rows and all(len(row) == len(header.split(",")) for row in rows)
        return rows


def coverage(paths):
    p = sorted(paths)
    assert p and all(set(s) <= set("01") for s in p)
    assert all(not b.startswith(a) for a, b in zip(p, p[1:]))
    assert sum(F(1, 2**len(s)) for s in p) == 1


def interval(a, b, bits):
    unit = 2**len(bits)
    k = int(bits or "0", 2)
    return a + (b-a)*F(k, unit), a + (b-a)*F(k+1, unit)


def price(m):
    return (1 - 5*m*m)/(10 + 30*m)


def weight(x):
    return (8*x*x - 13*x + 3)/2


def rooted(x, y, z):
    # Evaluate the rational (uncleared) formula for a single ordering.
    l, u, w = (x+y)/2, (x+z)/2, (y+z)/2
    xy, xz, yz = (x-y)**2, (x-z)**2, (y-z)**2
    P, Q, R = map(price, (l, u, w))
    S, T = P+l, Q+u
    left = F(1, 5)-P-F(9, 2000)*xy
    right = F(1, 5)-Q-F(9, 2000)*xz
    high = F(1, 5)-P+l*S+F(13, 500)*xy
    outside = R+F(9, 2000)*yz
    correction = (left*right - w*S*T - high*outside
                  - F(21, 10000)*(xy+xz) - F(63, 20000)*yz)
    target = ((1+x*y)/5 - F(27, 100)*(x+y)
              + F(101, 5000)*xy + (x*(5*x-1))**2/50)
    return (2-F(67, 500)*xy)*P - target + weight(x)*correction


def symmetrized(xyz):
    # The common denominator is the product of the three affine factors.
    # Each cleared edge contribution in a product of two edges has degree
    # at most three per variable, including the distance-square corrections.
    # The third denominator has degree one and the external weight degree two.
    # A single variable belongs to only two edges.  Thus the maximum degree
    # per variable is max(3+3+2, 4+1+1) = 8, before or after symmetrization.
    x, y, z = map(F, xyz)
    common = prod(10+15*(a+b) for a,b in ((x,y),(y,z),(z,x)))
    return common * sum(rooted(*u) for u in permutations((x,y,z))) / 6


def linear_product(factors):
    p = [1]
    for a, b in factors:
        p = [a*z + b*w for z,w in zip(p+[0], [0]+p)]
    return p


def lagrange_matrix():
    # Row i gives the x^i coefficients in 8! times the Lagrange basis.
    cols = []
    for j in nodes:
        p = linear_product((-k,1) for k in nodes if k != j)
        cols.append([(-1)**(degree-j)*comb(degree,j)*v for v in p])
    return list(zip(*cols))


def transform(values, matrices):
    # Contract the first index with consecutive rows, rotating it to the end.
    v = values
    for matrix in matrices:
        v = {(j,k,i):sum(c*v[r,j,k] for r,c in enumerate(matrix[i]) if c)
             for i,j,k in indices}
    return v


def interpolate():
    samples = {ind:symmetrized(ind) for ind in indices}
    raw_scale = lcm(*(v.denominator for v in samples.values()))
    data = {i:int(x*raw_scale) for i,x in samples.items()}
    power = transform(data, [lagrange_matrix()]*3)
    actual = {i:F(v, raw_scale*factorial(degree)**3) for i,v in power.items() if v}
    scale = lcm(*(x.denominator for x in actual.values()))
    assert scale == 192000 and len(actual) == 213
    assert all(any(i[axis] == degree for i in actual) for axis in range(3))
    for point in ((lo, F(1,6), hi), (hi, lo, F(19,100)), (9,11,10), (0,0,0),
                  (F(1,5),)*3, (F(-1,40), F(-1,50), F(3,80))):
        value = sum(c * prod(x**p for x,p in zip(point,key)) for key,c in actual.items())
        assert value == symmetrized(point)
    print("Rational interpolation:", len(samples), "nodes and six orderings per node;",
          len(actual), "nonzero monomials; clearing scale", scale)
    return {key:int(scale*actual.get(key,0)) for key in indices},scale


@lru_cache(None)
def polar(block, bits):
    # Clear the box denominators directly. The coefficient of t^i in
    # (a+b t)^r (D+D t)^(8-r), times i!(8-i)!, uses the ledger units.
    a,b = interval(cuts[block], cuts[block+1], bits)
    den = 2**len(bits)
    assert (a*den).denominator == (b*den).denominator == 1
    aa,bb = int(a*den),int(b*den)
    D = 100*den
    rows = [linear_product([(aa,bb)]*r + [(D,D)]*(degree-r)) for r in nodes]
    return [[rows[r][i]*factorial(i)*factorial(degree-i) for r in nodes]
            for i in nodes]


def corrected(power, scale, block):
    # The two contact blocks subtract a sum of squared affine forms.
    ans = power.copy()
    for first, target, strength in ((1,F(0),13),(4,F(1,5),38)):
        if set(block) != {first,first+1}:
            continue
        for u,v in ((0,1),(1,2),(0,2)):
            if block[u] == block[v]:
                continue
            terms = [((0,0,0),-2*target)]
            terms.extend((tuple(int(a==k) for a in range(3)),1) for k in (u,v))
            for (i,s),(j,t) in product(terms,repeat=2):
                charge = scale*strength*s*t
                assert int(charge) == charge
                ans[tuple(a+b for a,b in zip(i,j))] -= int(charge)
    return ans


def radial():
    rows = read("radius.csv","block,path,min_positive_scaled,zeros")
    blocks = {"".join(map(str,key)):key
              for key in combinations_with_replacement(range(7),3)}
    assert {r[0] for r in rows} == set(blocks)
    for name in blocks:
        coverage([r[1] for r in rows if r[0]==name])
    coeff,scale = interpolate()
    count = 0
    tight = None
    for name,path,minval,zeros in rows:
        key = blocks[name]
        matrix = [polar(h,path[k::3]) for k,h in enumerate(key)]
        values = transform(corrected(coeff,scale,key), matrix)
        assert min(values.values()) >= 0, (name,path)
        positive = min(v for v in values.values() if v>0)
        assert positive == int(minval)
        zero = [i for i,v in values.items() if not v]
        assert len(zero) == int(zeros)
        count += len(zero)
        if tight is None or positive < tight[0]:
            tight = (positive,name,path)
        if zero:
            contact = 1 if set(key) <= {1,2} else 4
            assert set(key) <= {contact, contact+1} and not path
            vertex = tuple(degree if b==contact else 0 for b in key)
            assert all(sum(abs(a-b) for a,b in zip(ind,vertex)) <= 1 for ind in zero)
            assert vertex in zero
    print("Radial cover:",len(blocks),"blocks,",len(rows),"leaves,",
          len(rows)*len(indices),"controls,",count,"zeros at contact vertices or their first neighbors")
    print("Smallest positive scaled control:",tight[0],"on block",tight[1],"path",repr(tight[2]))


def bernstein_1d(f, a, b, n):
    # Solve for the Bernstein controls directly from n+1 samples of f.
    def row(t):
        return [comb(n,k)*t**k*(1-t)**(n-k) for k in range(n+1)]
    system = [row(F(i,n)) + [f(a+(b-a)*F(i,n))] for i in range(n+1)]
    for i in range(n+1):
        pivot = system[i][i]
        assert pivot
        system[i] = [x/pivot for x in system[i]]
        for k in range(n+1):
            if k != i:
                system[k] = [x-system[k][i]*y for x,y in zip(system[k],system[i])]
    control = [r[-1] for r in system]
    for t in (F(1,11),F(6,13),F(25,26)):
        assert sum(x*y for x,y in zip(row(t),control)) == f(a+(b-a)*t)
    assert min(control) >= 0 and control[0] > 0 and control[-1] > 0
    return min(control)


def univariate():
    # On [-.08,.25], 1+5x and 2+6x are positive.  Work with explicit
    # cleared numerators; do not use symbolic simplification or cancellation.
    assert 1+5*lo>0 and 2+6*lo>0
    for factor in [F(397,200), F(2)]:
        def angular(x,which):
            d, h, r = 1+5*x, 2+6*x, 1+2*x+5*x*x
            if which==0:
                return (4*factor*r*r*(2*factor*d*d + F(7,20)*h*h)
                        - (F(8,3)*factor*d*r + (17+35*x)*h*h/100)**2)
            if which==1:
                return F(17,50)*h*h - factor*d*(2+x-5*x*x)/3
            return 2*h*h/3 - factor*d*r
        for k,a,b,n,label in ((0,lo,F(1,4),6,"discriminant"),
                              (1,lo,F(0),3,"left angle"),
                              (1,F(0),hi,3,"right angle"),
                              (2,lo,hi,3,"radius")):
            minimum = bernstein_1d(lambda u:angular(u,k),a,b,n)
            print(label,"b =",factor-1,"degree",n,"min cleared Bernstein",minimum)
    def exterior(t,beta):
        return (50*(1+beta)*(1-5*t*t)
                + (10+30*t)*(27*beta*t-10*(beta*beta+t*t)))
    print("Far minimum",bernstein_1d(lambda x:exterior(x,F(3,5)),F(0),F(9,20),3))
    for base in (lo,hi):
        values = [bernstein_1d(lambda x:exterior(x,1-(x-base)**2/2),
                               F(j,20), F(j+1,20), 5) for j in range(4)]
        print("Exterior minima at",base,*(str(q) for q in values))


def shifted(a,b):
    # Hull of all products of the arithmetic mean with [1,127/125].
    means = [(u+v)/2 for u,v in product(a,b)]
    radii = [t*m for t,m in product((1,F(127,125)),means)]
    return max(lo,min(radii)),min(hi,max(radii))


def enclosed_sqrt(q):
    # Least *strict* millionth upper bound, including perfect squares.
    h = isqrt(q.numerator * 10**12 // q.denominator)
    assert F(h*h,10**12) <= q < F((h+1)**2,10**12)
    return F(h+1,10**6)


def bounds(*intervals):
    values = [prod(endpoints) for endpoints in product(*intervals)]
    return min(values),max(values)


def charge(x,y,z):
    # Recompute the two ordered bounds through interval products. P,L
    # decrease, and t+P(t) increases, on this compact interval.
    xy,xz,yz = shifted(x,y),shifted(x,z),shifted(y,z)
    far = max((a-b)**2 for a,b in product(x,y))
    divisor = 2-F(67,500)*far
    assert divisor>0
    def ordered(first,c,e):
        firstL = tuple(map(weight,first))
        assert 0 < min(firstL) <= max(firstL)
        pe = tuple(map(price,e))
        a = bounds(firstL,tuple(F(2,5)-2*price(i)-price(j)
                                 for i,j in product(c,e)))
        assert a[0]>0
        probe = (c[0]+price(c[0]),
                 price(c[1])+(3*c[1]+enclosed_sqrt(F(1,5)+c[1]**2))/2)
        assert 0 < probe[0] <= probe[1]
        # First two terms are signed. Retain negative lower parts only.
        terms = [bounds(firstL,xy,pe),bounds(firstL,e,probe)]
        top = max(map(weight,z))*(F(1,5)+max(t*t for t in c))
        b_hi = top + sum(t[1] for t in terms)
        b_lo = sum(min(0,t[0]) for t in terms)
        assert a[1]+b_hi>0
        return (*a,(a[1]+b_hi)/divisor,max(F(0),-a[0]-b_lo)/divisor)
    A_lo,A_hi,pos,neg = [sum(p) for p in zip(ordered(x,xz,yz),ordered(y,yz,xz))]
    t = xy[0]
    # (1+t+2v)/(1+v)^2 with v=(1+t)/(1+5t).
    curvature = (1+t)*(3+5*t)*(1+5*t)/(2+6*t)**2
    clip = 2-pos
    linear = clip*(divisor*curvature-1)+A_lo-pos
    wedge = F(17,100)*(clip-2*neg)-A_hi/3
    return clip,linear,wedge


def angular_charges():
    # Check interval assumptions on the complete radial domain by clearing
    # positive factors. Here H=10+30t, D=2+6t and w is the curvature below.
    signs = [
        ("P", lambda t:1-5*t*t,2),
        ("-P' times H^2",lambda t:10*(3+10*t+15*t*t),2),
        ("(t+P)' times H^2",lambda t:(10+30*t)**2-10*(3+10*t+15*t*t),2),
        ("t+P times H",lambda t:1+10*t+25*t*t,2),
        ("L",weight,2),
        ("-L'",lambda t:(13-16*t)/2,1),
        ("w' times D^3",lambda t:10+42*t+150*t*t+150*t**3,3)]
    assert 10+30*lo>0 and 2+6*lo>0
    for label,func,n in signs:
        assert bernstein_1d(func,lo,hi,n)>0,label
    print("Seven interval positivity and monotonicity checks passed")
    rows = read("charges.csv","path,clip,linear,wedge")
    coverage([row[0] for row in rows])
    weakest = [None]*3
    for addr,*ref in rows:
        cells = [interval(lo,hi,addr[i::3]) for i in range(3)]
        result = charge(*cells)
        for k,v in enumerate(result):
            assert v>0 and v*10**9//1 == int(ref[k]),(addr,k,v,ref[k])
            if weakest[k] is None or v < weakest[k][0]:
                weakest[k] = (v,addr)
    print("Charge cover:",len(rows),"dyadic cells")
    for name,(v,path) in zip(("clip","linear","wedge"),weakest):
        print(name,"weakest",v,"at",path,"floor in billionths",v*10**9//1)


if __name__=="__main__":
    radial()
    univariate()
    angular_charges()
