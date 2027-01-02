"""Direct integer minors, four-root products, symbolic facets and D collision losses."""
from itertools import combinations,product
import sympy as s
from pathlib import Path
from fractions import Fraction as Q
assert __debug__
R=s.Rational
q=s.symbols('q')
B=lambda t:(53+100*t+7*t*t)/50
def gap(P,C):return C-94-25*B(q)*(P-3-2*q)/(1+q)**2
for p,c,b in [
 ((100-154*q*q)/32,100-172*q*q,(86+1880*q+1955*q*q-3084*q**3-4965*q**4)/(32*(1+q)**2)),
 (2-q*q,64-50*q*q,(1-q)*(93*q-7)/2),
 (1,14,(q-1)*(7*q+27)/(q+1)),
 (q*q,14*q*q,(q-1)*(21*q*q-30*q+29)/(2*(q+1)))]:
    assert s.cancel(gap(p,c)-b)==0
t=s.Integer(1000)
z=(t*t-1)/(R(8,5)*(1+t)**2)
loss=R(14,100)-R(94,100)-(5*z/12-R(1,4))*B(t)
assert loss<0 and 0<z<1
print('Four scalar charts, relaxed 8/5 false saving at q=1000 P=1 z=',z,'gap',loss)
E=[s.eye(6)[:,i] for i in range(6)]
idx=list(combinations(range(6),2))
def skew(x,y):return x*y.T-y*x.T
U=[skew(E[i],E[(i+1)%5]+E[(i+2)%5]+E[5]) for i in range(5)]
V=[-A*A for A in U]
rows=[]
for W in U,V:
    for i,j in combinations(range(5),2):
        assert (W[i]*W[j]).trace() in ([0] if W==U else [4,7])
        D=W[i]*W[j]-W[j]*W[i]
        rows.append([D[k,l]*((i==r)-(j==r)) for r in range(5) for k,l in idx])
M=s.Matrix(rows)
cols=(0,1,2,3,5,6,7,8,15,16,20,21,22,24,31,32,35,36,45,47)
assert M[:,cols].det()==396
print('20 by 20 tangent minor',M[:,cols].det())
# Direct infinitesimal variations in each chosen column.
for h in cols:
    i,j=idx[h%15]
    A=skew(E[i],E[j])
    for offset,W in [(0,U),(10,V)]:
        for k,(i,j) in enumerate(combinations(range(5),2)):
            def vary(i):return (A*W[i]-W[i]*A)*int(h//15==i)
            assert (vary(i)*W[j]+W[i]*vary(j)).trace()==-2*M[offset+k,h]
I=s.I
X,Y,Z=s.Matrix([[0,1],[1,0]]),s.Matrix([[0,-I],[I,0]]),s.diag(1,-1)
K=s.kronecker_product
G=[None,K(X,s.eye(2)),K(Y,s.eye(2)),K(Z,X),K(Z,Y),K(Z,Z)]
H={(i,j):G[j] if i==0 else -I*G[i]*G[j] for i,j in idx}
U0=s.eye(4)
tr=lambda x:s.expand(x.trace()/4)
for r in [R(0),R(1,5),R(1,2),R(1)]:
    d=2*r/(1+r*r)
    A=[H[0,1],(1-r*r)/(1+r*r)*H[0,2]-d*H[2,3],H[1,4],H[1,5],H[4,5]]
    assert all(a*a==U0 and a==a.H and not tr(a) for a in A)
    for i,j in combinations(range(5),2):
        e=d if (i,j)==(0,1) else int(i==1 or (i,j)==(0,4))
        x,y=[U0+s.sqrt(2)*A[k] for k in (i,j)]
        p=x*y
        assert tr(p)==1 and tr(p*p)==1+8*e*e
        assert tr(x*x*y*y)-tr((p-y*x).H*(p-y*x))/2==tr(p*p)
        T=s.Symbol('T')
        assert s.expand(p.charpoly(T).as_expr()-(T*T-2*(1-2*e)*T+1)*(T*T-2*(1+2*e)*T+1))==0
print('40 exact matrix pairs incl. singular angle and repeated roots')
# D, exact deficits and optimal repeated-label loss.
a=Q(5,2)
def deficit(m):
    H=1+a*m
    P=2*H**2-(a-1)**2
    J=Q(86,100)*P-Q(72,100)*(a+m)**2
    C=Q(14,100)*(a-1)**2+max(0,H*H-(a-1)**2)
    return C-J
g=deficit(Q(1,5))
assert deficit(1)==0 and g==Q('3.6288') and deficit(Q(-3,5))==Q('4.4192')
assert g/128==Q('0.02835') and 2*7**2*g>20
print('D mixed-label losses',g,deficit(Q(-3,5)),g/128)
# Exact optimal collision for every k via near-equal cardinalities, and actual partitions for k >= 8.
from collections import Counter
D=[b for b in product((1,-1),repeat=5) if s.prod(b)==1]
for k in range(8,17):
    e=16-k
    groups=[D[::2][j:j+1]+D[1::2][j:j+1] for j in range(e)]+[[v] for v in D[2*e:]]
    assert len(groups)==k
    assert sum(deficit(Q(sum(x*y for x,y in zip(i,j)),5)) for b in groups for i in b for j in b)==2*e*g
print('All optimal high-resolution partitions k = 8..16')
