"""Integer budgets, principal minors, and the shared projection."""
import sys, io, csv
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import sympy as S
assert __debug__
buf=io.StringIO()
w=csv.writer(buf,lineterminator='\n')
w.writerow('power,h,regular,multiple,isolated,rank,probes,priced,pair_bound,excess,row_squared,previous'.split(','))
J=comb(21,5)-comb(19,3)
assert J==19380 and J<140**2
for p in range(4,65):
    h=2**p
    B=1818*10**120*h**54
    M=9000*h**70
    U=180*10**60*h**70
    r=B+M+J*U
    n=8*r+2
    b=Q(423000,h**12)
    E=9*b/(4*r)
    R=4*b
    old=Q(6000*J,(n-r)*h**12)
    assert old>17*E and (1+Q(2*r+2,2*r+1))*R/(4*r)<=E
    w.writerow([p,h,B,M,U,r,2*r,n,R,E,R*E,old])
path=Path('scale.csv')
if '--write' in sys.argv:path.write_text(buf.getvalue())
assert path.read_bytes()==buf.getvalue().encode()
print('61 scales. Exact excess, pair, row and old estimates. Ratio > 17.')
n=0
for m in (2,4,8,16):
    H=S.Matrix(m,m,lambda i,j:(-1)**(int(i&j).bit_count()))
    assert H*H.T==m*S.eye(m)
    for r in range(1,m):
        P=H[:,:r]*H[:,:r].T/m
        assert P*P==P
        for T in (2,23,10**6):
            G=(T-1)*P+S.eye(m)
            g=G.det(method='domain-ge')
            assert g==T**r
            for j in range(m):
                x=g/G.minor(j,j,method='domain-ge')
                assert x==S.Rational(m*T,(m-r)*T+r)<Q(m,m-r)
                n+=1
print(n,'omitted-vector ratios by determinants')
# The formula for a singular panel also holds without a choice of basis.
V=S.Matrix([[2,0,1],[4,0,2],[1,1,0],[-2,-1,1],[1,0,3]])
G=V*V.T
F=G-G[:,:2]*G[:2,:2].pinv()*G[:2,:]
assert F==V*(S.eye(3)-V[0,:].T*V[0,:]/5)*V.T
assert F.is_positive_semidefinite and F[:2,:].is_zero_matrix
print('Dependent panel residual agrees with orthogonal projection')
