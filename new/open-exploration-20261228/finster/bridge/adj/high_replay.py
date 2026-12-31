"""Interpolate physical values, then cover every leaf via restrict-and-rescale matrices."""
from flint import fmpq as R, fmpq_mat, fmpz_mat
from math import comb,lcm
from functools import lru_cache
from itertools import product
from csv import reader
import numpy as np
if not __debug__:raise SystemExit('assertions required')
norm=R(39,200)**2*4+R(5,33)+R(9,50)**2*20
def physical(test,r,u,v):
 z=1+9*r
 a=(1+z)*(1+u);b=(1+z)*(1-u);c=(z-1)*(1+v);d=(z-1)*(1-v)
 m=a*a+b*b+c*c+d*d
 h=(64+12*m+2*(a**3+b**3-c**3-d**3))/6
 p=a*c
 if test<3:return [R(23,2)-m,m-400,R(9,5)-p][test]
 if not p:
    c=R(39,25)*R(9,5)*R(419,50000)**2
    return -c if test in (3,4) else -c*c
 k=R(3,160)*p-R(419,50000)
 D=k/p**2
 t=a*b*c*d
 w=[0,5,0,R(1,2),R(4,5),2,5,15,50][test-3]
 hstar=t if w==0 else R(113,500)*(w+t/w)-R(113,500)**2
 L=R(199649,1000000)-R(1653,2000)*D-R(9,5)*D**2
 gain=R(39,25)*L+(8+m/2)/50-norm-R(909,50000)-R(9403,10000)-hstar/20
 return gain*p**4 if test in (3,4) else (R(9,25)**2*h*h*D-gain*gain)*p**8
@lru_cache(None)
def interpolation(n):
 vals=fmpq_mat([[R(comb(n,i)*j**i*(n-j)**(n-i),n**n) for i in range(n+1)] for j in range(n+1)]).inv()
 scale=lcm(*(int(k.denominator) for k in vals.entries()))
 return fmpz_mat(n+1,n+1,[int(x*scale) for x in vals.entries()])
@lru_cache(None)
def half(n,right):
 return fmpz_mat([[comb(n-i,j-i)*2**i if right and j>=i else (comb(i,j)*2**(n-i) if not right and j<=i else 0) for j in range(n+1)] for i in range(n+1)])
def mul(tensor,k,op):
 t=np.moveaxis(tensor,k,0)
 A=fmpz_mat(t.shape[0],t.size//t.shape[0],list(t.flat))
 B=op*A
 return np.moveaxis(np.array(B.entries(),dtype=object).reshape(t.shape),0,k)
def build(test):
 dims=(2,2,2) if test<2 else ((2,1,1) if test==2 else ((12,6,6) if test<5 else (24,12,12)))
 f=[physical(test,*xyz) for xyz in product(*[[R(j,n) for j in range(n+1)] for n in dims])]
 scale=lcm(*(int(k.denominator) for k in f))
 p=np.array([int(x*scale) for x in f],dtype=object).reshape(tuple(n+1 for n in dims))
 for k,n in enumerate(dims):p=mul(p,k,interpolation(n))
 # Recheck interpolation off the grid.
 J=(R(2,7),R(3,7),R(4,7))
 m=R(1)
 for a,n in zip(J,dims):
    m*=sum(interpolation(n).entries()[:n+1])
    P=[R(comb(n,j))*a**j*(1-a)**(n-j) for j in range(n+1)]
    p=np.tensordot(P,p,axes=([0],[0]))
 assert p.item()==m*scale*physical(test,*J)
 p=np.array([int(x*scale) for x in f],dtype=object).reshape(tuple(n+1 for n in dims))
 for k,n in enumerate(dims):p=mul(p,k,interpolation(n))
 return p
def visit(paths,p,h=0):
 if paths==['']:
    assert min(p.flat)>0
    return
 k=(0,0,1,2)[h%4]
 for b in ('L','R'):
    S=[v[1:] for v in paths if v.startswith(b)]
    if S:visit(S,mul(p,k,half(p.shape[k]-1,b=='R')),h+1)
cells=list(reader(open('high.csv')))[1:]
leaves={a:int(k) for a,k in cells}
assert len(leaves)==len(cells)==438
assert all(set(a)<=set('LR') and 0<=k<12 for a,k in leaves.items())
assert all(a[:i] not in leaves for a in leaves for i in range(len(a)))
assert sum(R(1,2**len(a)) for a in leaves)==1
for k in sorted(set(leaves.values())):
 paths=[a for a,j in leaves.items() if j==k]
 visit(paths,build(k))
 print('Interpolated case',k,'accepted',len(paths),'complete rectangles')
print('Every high spectral leaf passed.')
