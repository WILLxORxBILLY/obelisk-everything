import csv
import sympy as s
from pathlib import Path
assert __debug__
A=s.zeros(10,16)
for r in csv.DictReader(Path('../graph/incidence.csv').open()):
    A[int(r['w_slot']),int(r['d_column'])]=int(r['available'])
c=s.Rational(47,50)
W=8*s.eye(10)+s.ones(10)*(s.Rational(14,100)-c)
D=10*s.eye(16)+s.ones(16)*(s.Rational(315,1000)-c)
R=A*s.Rational(5,2)+s.ones(10,16)*(s.Rational(21,100)-c)
K=W.row_join(R).col_join(R.T.row_join(D))
U=s.zeros(26,2)
U[:10,0]=s.ones(10,1)/10
U[10:,1]=s.ones(16,1)/16
T=U.T*K*U
assert T==s.Matrix([[0,13],[13,0]])/25
P=s.eye(26)-U*(U.T*U).inv()*U.T
assert P*K*U==s.zeros(26,2)
q=s.symbols('q')
assert (P*K*P).charpoly(q).as_expr().expand()==(q**2*(q-8)**4*(q-10)**10*((q-9)**2-51)**5).expand()
assert (s.eye(25).col_join(-s.ones(1,25)).T*K*s.eye(25).col_join(-s.ones(1,25))).det()<0
print('Actual 26x26 centered spectrum exact. Negative index one on allowed changes.')
rows=list(csv.DictReader(Path('slices.csv').open()))
assert len(rows)==129
for i,row in enumerate(rows):
    n,t,w,d,m,lin,loss,mix=map(s.Rational,row.values())
    assert n==i==128*t
    p=s.Matrix([t,1-t])
    assert (p.T*T*p)[0]==mix
    assert w==2*T[0,1]*(1-t)**2 and d==2*T[0,1]*t**2
    assert lin==T[0,1]*min(t,1-t) and m==min(w,d)==lin-loss
print('All outer slice values and loss rows exact by compression.')
