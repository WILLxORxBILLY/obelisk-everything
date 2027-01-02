"""Integerized frames. No floating Gram or tolerance tests."""
from itertools import product
from fractions import Fraction as Q
from math import isqrt
from functools import lru_cache
import numpy as np
from collections import defaultdict
import json

@lru_cache(None)
def four(n):
    for a in range(isqrt(n),-1,-1):
        l=n-a*a
        for b in range(isqrt(l),-1,-1):
            m=l-b*b
            for c in range(isqrt(m),-1,-1):
                d=isqrt(m-c*c)
                if a*a+b*b+c*c+d*d==n:return a,b,c,d
    raise AssertionError
def rational(n,den):
    a,b,c,d=four(n*den)
    M=np.array([[a,-b,-c,-d],[b,a,-d,c],[c,d,a,-b],[d,-c,b,a]],dtype=np.int64)
    assert np.array_equal(M.T@M,n*den*np.eye(4,dtype=np.int64))
    return M
def build(s,N=256):
    p,q=s.numerator,s.denominator
    assert 2*q<=p<=3*q and q<=64
    D=N*q; den=2*q; J=den*np.eye(4,dtype=np.int64); I=J//den
    cols=[];rem=p
    for i in range(D):
        while rem>=q:
            cols.append([(i,J)]);rem-=q
        if rem:
            assert i+1<D
            U,V=rational(rem,den),rational(den-rem,den)
            cols.extend([[(i,U),(i+1,V)],[(i,U),(i+1,-V)]])
            rem=p-den+rem
        else:rem=p
    assert len(cols)==p*N
    rows=[[] for i in range(D)]
    for j,col in enumerate(cols):
        assert np.array_equal(sum(v.T@v for i,v in col),I*den**2)
        for i,v in col:rows[i].append((j,v))
    cross=defaultdict(int);diags=defaultdict(int)
    # Accumulate P_x restricted to rows, integer scale den^2. Also compute pair trace sums by sparse products below.
    edges={}
    for i,row in enumerate(rows):
        assert len(row)==len({j%N for j,v in row})<=7
        assert np.array_equal(sum(v@v.T for j,v in row),I*den**2*p//q)
        for j,v in row:
            if len(cols[j])==2 and cols[j][0][0]==i:
                cross[i]=cross[i]+v@cols[j][1][1].T
        for a,A in row:
            for b,B in row:
                if a%N==b%N:continue
                edges[a,b]=edges.get((a,b),0)+A.T@B
    assert all(not x.any()for x in cross.values())
    # Compute mean trace(P_x P_z) and trace(P_x P_z P_x P_z) independently.
    # Each column of each colour meets at most one block of any other colour (locality & N=256).
    assert len({(a,b%N) for a,b in edges})==len(edges)
    u=v=0
    for Z in edges.values():
        t=Z.T@Z;u+=int(t.trace());v+=int((t@t).trace())
    m=N*(N-1)*4*p
    c=Q(u,m*den**4);assert c==(s-1)/(N-1)
    d1=1-2*c+Q(v,m*den**8);d2=(s*(1-c)-d1)/(N-2)
    assert d1-d2>Q(97,100)
    base=(Q(127,255)-c)/(1-c);amp=s*Q(1,27)/(d1-d2)
    assert 0<base-amp<base+amp<1
    for f in [Q(7,15),Q(8,15)]:
        h=f-Q(127,255)
        assert abs(h)<Q(1,27)
        assert c+base*(1-c)+(d1*h-d2*h)/(d1-d2)==f
    return dict(s=str(s),D=4*D,r=4*p,denominator=den,blocks=len(cols),max_row=max(map(len,rows)),
        c=str(c),d1=str(d1),d2=str(d2),gap=str(d1-d2),low=str(base-amp),high=str(base+amp),
        preview=[[int((v.T@v)[0,0]) for j,v in row] for row in rows[:9]])
if __name__=='__main__':
    grid=[2,Q(32,15),Q(7,3),Q(5,2),Q(8,3),Q(11,4),3]
    print(json.dumps([build(Q(g))for g in grid],indent=1))
