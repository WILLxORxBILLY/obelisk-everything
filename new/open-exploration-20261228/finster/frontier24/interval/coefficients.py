"""Second tensor expansion via exact congruence of monomial matrices."""
from flint import fmpq_mat
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import runpy,sys,sympy as sy
assert __debug__
g=runpy.run_path('../../contact22/kernel/check.py')
t=F(sys.argv[3])
assert t in [F(1,2),1]
mats=[g['read'](Path(sys.argv[1]),p) for p in ('23/200','1/8')]
stream=iter(Path(sys.argv[2]).read_text().split())
n=1<<250;s=isqrt(2*n*n)
w,m,d=sy.symbols('w m d')
def basis(a,b,i):
    return sy.Poly((1-(w-d)**2-d*d-4*m)**a*d**b*w**i,w,m,d).as_dict()
for l in 'ABCDEFGR':
    N=int(next(stream));J=[tuple(int(next(stream)) for _ in range(3)) for i in range(N)]
    assert len(set(J))==N<=112 and max(map(sum,J))<=9
    assert all(all(not u[i] or tuple(x-int(i==j) for j,x in enumerate(u)) in J for i in range(3)) for u in J)
    M=[fmpq_mat(N,N) for _ in range(2)]
    for A,q in zip(mats,(t,1-t)):
        if not q:continue
        rows=sorted(set(u for u,v in A[l]))
        p=[basis(*u) for u in rows]
        assert set().union(*p)<=set(J)
        X=fmpq_mat([[int(poly.get(v,0)) for v in J] for poly in p])
        for i,k in enumerate(('a','b')):
            Z=fmpq_mat([[str(q*getattr(A[l][u,v],k)) for v in rows] for u in rows])
            M[i]+=X.transpose()*Z*X
    for i in range(N):
        for j in range(N):
            a,b=[F(str(v[i,j])) for v in M]
            lo,hi=-F(float.fromhex(next(stream))),F(float.fromhex(next(stream)))
            assert all(lo<=a+b*F(c,n)<=hi for c in (s,s+1))
    print(l,N,N*N)
assert next(stream,None)==None
