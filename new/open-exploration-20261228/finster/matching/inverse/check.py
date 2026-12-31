"""Rational controls for the inverse coupling and harmonic bound."""
from fractions import Fraction as F
import csv, io, sys
from pathlib import Path
import sympy as S

assert __debug__
out=io.StringIO()
w=csv.writer(out,lineterminator="\n")
w.writerow("n,neighbors,naive,inverse,matched,ratio".split(','))
for n in range(4,65,2):
    r=n//2
    u=F(1,n*n)
    t=F(1,n*(r-1+r/u))
    P=S.diag(*([S.Matrix([[1,-1],[-1,1]])/2]*r))
    I=S.eye(n)
    J=S.ones(n)
    H=I-J/n-(1-u)*P
    K=H-t*J
    Q=J/n**2-t*(I-J/n+(1/u-1)*P)
    assert K*Q==-t*I and min(Q)>=0 and sum(Q.diagonal())==0
    d=min(K[0,0]+K[i,i]-2*K[0,i] for i in range(1,n))
    assert d==2*u
    matched=d/(2*n*r)
    naive=K[0,0]/(n*(n-2))
    assert t<matched<naive
    w.writerow([n,d,naive,t,matched,naive/t])
table=Path('spectra.csv')
if '--write' in sys.argv: table.write_text(out.getvalue())
assert table.read_text()==out.getvalue()
print('31 paired abstract controls. KQ, nonnegativity, exact diagonal and three bounds.')

# Actual direction controls, deliberate threshold shifts from 91.
with open('../../population/correspondence/facets.csv') as f:
    for row in csv.DictReader(f):
        n=int(row['atoms'])
        d=8 if n==10 else 10
        e=F(row['shift'])
        l=F(row['compact_scale'])
        K=(d*S.eye(n)-(F(d,n)+e)*S.ones(n))/l
        s=e/l
        Q=-s*K.inv()
        assert sum(Q)==1 and min(Q)>=0 and Q[0,0]==-s*F(row['inverse_diagonal'])
        assert ((Q[0,0]==0)==(s==d/l/(n*(n-1))))
        assert sum((Q*T).trace() for T in [K])==-n*s
print('Four shifted W/D prices. Inverse diagonal vanishes exactly at harmonic saturation.')

# A symmetric fractional matching on two triangles fails a three-label cut.
A=S.diag(*([S.ones(3)-S.eye(3)]*2))/2
f=S.Matrix([1,1,1,-1,-1,-1])
assert A*S.ones(6,1)==S.ones(6,1) and A*f==f
assert sum(A[:3,3:])==0 and ((f.T*A*f)[0]>0)
# Rational masses, each originally has count two. Q obtained from pentagon simplexes.
n=5
N=2*n
Q=(S.ones(n)-S.eye(n))/(n*(n-1))
M=S.Matrix(N,N,lambda i,j:N*Q[i//2,j//2]/4)
assert M*S.ones(N,1)==S.ones(N,1)
cuts=0
for mask in range(1,1<<N):
    if mask.bit_count()%2==0:continue
    c=S.Matrix([(mask>>i)&1 for i in range(N)])
    assert (c.T*M*(S.ones(N,1)-c))[0]>=1
    cuts+=1
print('Two triangle control separated. All',cuts,'odd cuts passed after cloning.')
