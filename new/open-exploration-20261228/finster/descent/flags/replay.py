"""Independent flag tests using pencil roots over the rationals."""
from sympy import Matrix,eye,diag,Rational as R,Symbol,prod,simplify
from itertools import product,combinations
import csv
if not __debug__:raise SystemExit('assertions required')
for row in csv.DictReader(open('gaps.csv')):
    v=list(map(int,row['eigenvalues'].split()))
    dp=[abs(x) for x in v if x>0]+[0,0]
    dn=[abs(x) for x in v if x<0]+[0,0]
    a,b=sorted(dp)[-2],max(dn)
    assert R(row['d'])==(max(0,R(a-b,a+b)) if a+b else 0)
    delta=min([R(1)]+[R(abs(abs(x)-abs(y)),max(abs(x),abs(y))) for x,y in product(dp,dn) if x*y])
    assert R(row['delta'])==delta
    if delta:assert R(row['flag_limit'])*prod((delta/192)**(2*i) for i in (1,2,3))==600
    else:assert row['flag_limit']==''
z=Symbol('z')
U=eye(4)
for i,j in combinations(range(4),2):
    V=eye(4);t=R(i+j+1,100000)
    V[i,i]=V[j,j]=(1-t**2)/(1+t**2)
    V[j,i]=2*t/(1+t**2);V[i,j]=-V[j,i]
    U=U*V
assert U.T*U==eye(4) and sum(t*t for t in U-eye(4))<R(1,1000)**2
for vertices in combinations(range(4),2):
    sig=[1 if i in vertices else -1 for i in range(4)]
    X,Y=[diag(*[s*v for s,v in zip(sig,shape)]) for shape in [[27,9,3,1],[125,25,5,1]]]
    K=(X*U*Y*U.T).charpoly(z).as_poly()
    assert K.count_roots(0,4000)==4
print('PASS all recorded volume factors and six exact noncommuting quartic root counts')
