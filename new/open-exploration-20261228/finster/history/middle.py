"""Recompute the three pre-ELEVEN coefficient certificates (python-flint).
No code from the target tree is imported. Run from a checkout with the pin."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import isqrt, lcm
from pathlib import Path
from subprocess import check_output
from hashlib import sha256
from flint import fmpz_mat
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'kernel'))
from check import PIN, Radical, ZERO, W, contact, maps


def raw(where):
    return check_output(['git', 'show', PIN+':finster-20261230/'+where])


def pd(g, side, lev):
    g = {k: v for k, v in g.items() if v != ZERO}
    assert all(g[j, i] == v for (i, j), v in g.items())
    rows = sorted(set(i for i, j in g))
    n = len(rows)
    if side and lev in (0, 20):
        v = {r: W**r[-1] for r in rows if not r[1] and not r[2]}
        assert all(sum((g.get((r, j), ZERO)*x for j, x in v.items()), ZERO) == ZERO for r in rows)
        rows.remove(next(iter(v)))
    den = lcm(*(v.a.denominator for v in g.values()), *(v.b.denominator for v in g.values()))
    e = 1 << 96 if side else 1
    lo = isqrt(2*e*e)
    for z in ([lo, lo+1] if side else [lo]):
        b = {k: int(v.a*den)*e + int(v.b*den)*z for k,v in g.items()}
        neg = fmpz_mat([[-b.get((i,j),0) for j in rows] for i in rows])
        assert min(neg.charpoly().coeffs()) > 0
    print(f'  level {lev:3d}  dimension {n:2d}  rank {len(rows):2d}')


def verify(name, family, val):
    data = raw(name)
    print(name, sha256(data).hexdigest())
    c = json.loads(data)
    side = family == 'side by side'
    assert c['kappa'] == '1/8' and c['family'] == family and Q(c['V']) == val
    assert sorted(c['K']) == list('ABCDEFGR')
    tables = {}
    for key, (rows, mat) in c['K'].items():
        assert all(len(r) == (2 if side else 3) and all(type(x)==int and x>=0 for x in r) for r in rows)
        ix = [(a,0,i) for a,i in rows] if side else list(map(tuple, rows))
        t = {}
        if side:
            for p,q,a,b in mat:
                assert 0 <= p <= q < len(ix) and (ix[p],ix[q]) not in t
                t[ix[p],ix[q]] = t[ix[q],ix[p]] = Radical(Q(a),Q(b))
        else:
            assert len(mat) == len(ix) and all(len(r)==len(ix) for r in mat)
            for i,j in product(range(len(ix)), repeat=2):
                assert mat[i][j] == mat[j][i]
                t[ix[i],ix[j]] = Radical(Q(mat[i][j], c['den']))
        assert len(t) == len(ix)**2
        tables[key] = t

    if side:
        # 2 xi = H(1-w^2), d = 0 on this family.
        for axis in (0, 1):
            contact(tables, axis)
        print('  same/opposite/other exact values and w, xi slopes')
    else:
        assert all(a+b <= 1 and i <= 1 for (a,b,i),j in tables['R'])
        corners = [(x,y,w) for x,y in ((0,0),(1,0),(0,1)) for w in (0,1)]
        def f(i,p):
            return p[0]**i[0] * p[1]**i[1] * p[2]**i[2]
        m = min(sum(v.a*f(i,p)*f(j,q) for (i,j),v in tables['R'].items())
                for p,q in product(corners, repeat=2))
        assert m >= 0
        print('  R minimum', m)

    def act(fs,r):
        for label,a,p in fs:
            if label != 'T' or family == 'all':
                yield (label, r[0], r[1], r[2]+p), a
    out = defaultdict(lambda: defaultdict(Radical))
    for key,lev,scale,f,h in maps():
        for (i,j),v in tables[key].items():
            for u,x in act(f,i):
                for w,y in act(h,j):
                    out[lev][u,w] += v*(scale*x*y)
    anchor = ('I',0,0,2)
    out[0][anchor,anchor] -= val/16
    for lev, g in sorted(out.items()):
        pd(g, side, lev)
    if side:
        # Every coefficient polynomial on the larger circle is bounded
        # by this absolute coefficient norm (each feature there <=1).
        e = 1 << 128
        b = isqrt(2*e*e)
        def size(v):
            return max(abs(v.a+v.b*Q(x,e)) for x in (b,b+1))
        M = max(sum(size(v) for v in t.values()) for t in tables.values())
        assert M < 10**6
        print('  side matrix absolute sums < 10^6')
        tail(tables, size)
        p2_bound(tables,size)


def p2_bound(tables, size):
    # Compact rectangle containing w, H*(1-w^2).
    from math import comb
    grid = list(product(range(3),range(5)))
    def bern(i,r):
        a,_,p=i
        j,k=r
        return (Q(3,20)**a * Q(comb(j,a),comb(2,a)) *
                sum(comb(p,t)*Q(627,1000)**(p-t)*Q(161,1000)**t*Q(comb(k,t),comb(4,t))
                    for t in range(p+1)))
    # In this test use a common denominator for speed.
    def form(keys):
        g=defaultdict(Radical)
        for key,num in keys:
            for ij,v in tables[key].items():
                g[ij]+=v*num
        ix=sorted(set(i for i,j in g))
        b={(i,u):bern(i,u) for i in ix for u in grid}
        left={(u,j):sum((g[i,j]*b[i,u] for i in ix),ZERO) for u in grid for j in ix}
        return {(u,v):sum((left[u,j]*b[j,v] for j in ix),ZERO) for u,v in product(grid,repeat=2)}
    m=form([('A',2),('B',-1)])
    f=form([('D',1),('E',-1)])
    b = max(size(f[ij]+m[ij]*x) for ij in m for x in (Q(139,100),Q(163,100)))
    print('  P2 loss <',int(b*10**6)+1,'/10^6')
    assert b<Q(13,10)


def tail(tables, size):
    # Positive majorants as polynomials in rho. All operations are exact.
    from flint import fmpq_poly as P, fmpq as F
    K = 96
    r = F(2,25)
    x = P([0,1])
    h = 3*x
    w = F(708,1000)+x
    u = P([F(1,2),F(1416,1000),1])
    def f(i):
        a,_,p = i
        return w**p * (u*h)**a
    A,B,C,D,E,U,G,R = [sum((F(str(size(v)))*f(i)*f(j) for (i,j),v in tables[k].items()),P())
                       for k in 'ABCDEFGR']
    def root(z, a):
        # Sum of absolute binomial coefficients, truncated through degree K.
        c = F(1)
        p = P([1])
        out = p
        for j in range(1,K+1):
            p = (p*z).truncate(K+1)
            c *= (a-j+1)/j
            out += abs(c)*p
        assert z(2*r)<1
        return out
    v = P([0,F(1416,1000),1])
    al = F(708,1000)*root(2*v,F(1,2))
    be = root(h*h,F(1,4))
    ga = F(1225,1000)*root(F(2,3)*v,F(1,2))
    s = ((al*be)**2).truncate(K+1)
    S = (ga**2).truncate(K+1)
    pp = u*u/4
    b = U*w*w+G+R*pp*h*h
    lo = s**2/8+s**3*(5*A+5*B+C)/16+s**2*(5*D+3*E)/8+U*s+b
    T = pp*(1+h*h)/2
    e2 = S**2/4+T
    e3 = T*S/2
    hi = (7*S**2/8+A*(S**3+2*S*e2+e3)+B*(S*e2+e3)+C*e3
          +D*(S**2+e2)+E*e2+U*S+b+2*e2+(A+B+C)**2*(pp*h)**2*F(5,14))
    p2 = (2*A+B)*S+D+E
    for label,series,scale in [('other and opposite',lo,2),('same',hi,2),('P2',p2,0)]:
        end = F(10**16,2**(K+1))
        bound = (sum(series[i]*r**i for i in range(18,K+1))+end)/r**scale
        cap = int(bound*10**12)+1
        print(f'  {label} degrees >= 18, scaled tail < {cap}/10^12')
        assert cap < 10**9


if __name__ == '__main__':
    for f in ['forcedcheck.py','prep4.py','forced.c','kernel_H.json','kernel_93.json']:
        assert raw('nine/'+f)==raw('ten/'+f)
    print('Five identical files across NINE and TEN')
    verify('nine/kernel_H.json','H',Q(34,5))
    verify('nine/kernel_93.json','all',Q(1581,250))
    verify('ten/kernel_side.json','side by side',Q(34,5))
