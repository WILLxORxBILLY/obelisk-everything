"""Report 167. Exact branch and endpoint checks. The csv is for illustration only."""
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
import csv
import sympy as s

t = s.symbols("t")
L = [1,-1,0,3,1]
N = [3,3,4,4,12]
m = [1,1,1,3,3]
def b(l,n):
    return ((1+6*t**2)*n - 4*t*l)/(1-6*t**2)
x = [b(l,n)**2 for l,n in zip(L,m)]
M = sum(i*j for i,j in zip(N,x))
K = sum(i/(1+j) for i,j in zip(N,x))
q0 = -K.diff(t)/M.diff(t)
r = s.sqrt(q0)
a = [(1/(1+j)-r)/(K-26*r) for j in x]
A = sum(i*j*k for i,j,k in zip(N,x,a))
P = sum(i*(1+j)*k*k for i,j,k in zip(N,x,a))
lam = 4*r/(26-K-r*M)
T = (A**2+4*P)/16
cols = ["M","K","r","a+","a-","a0","a3","a1","p","A","P","lambda","B","kappa"]
values = [M,K,r,*a,4*a[3]+12*a[4],A,P,lam,T,lam/(4*(1-lam))]
base = "154 33/5 1/10 1/10 1/10 1/10 0 0 0 1 1/5 1/10 9/80 1/36".split()
slope = "-576 144/25 -13/150 241/750 -509/750 -67/375 121/600 49/600 134/75 1072/75 -268/375 -5149/3000 201/125 -5149/9720".split()
for name,y,u,v in zip(cols,values,base,slope):
    assert y.subs(t,0)==s.Rational(u)
    assert y.diff(t).subs(t,0)==s.Rational(v)
    print(name,u,v)

def signs(p):
    p = s.Poly(p,t)
    n = p.degree()
    # coefficient of v^j after t=v/(40(1+v)) and multiplying by (1+v)^n
    digs = [s.sign(sum(s.binomial(n-i,j-i)*p.nth(i)/40**i for i in range(j+1))) for j in range(n+1)]
    return ''.join({1:'+',0:'0',-1:'-'}[i] for i in digs)
q = s.cancel(q0)
g = s.cancel(q-1/(1+b(-1,3)**2)**2)
for msg,z,expected in [
    ('q',q,('+'*45,'+'*45)),
    ("q'",q.diff(t),('-'*67,'+'*69)),
    ("M'",M.diff(t),('+'*5,'-'*7)),
    ('gap',g,('0'+'+'*46+'-'*5,'+'*53))]:
    ds = tuple(signs(p) for p in s.fraction(s.cancel(z)))
    print(msg,*ds)
    assert ds==expected
lo,hi = [F(n,10**13) for n in (226855046308,226855046309)]
assert g.subs(t,lo)>0>g.subs(t,hi)
print('root',lo,hi)
def bound(t0):
    y = F(q.subs(t,t0))
    d = 10**30
    u = F(isqrt(y.numerator*d*d//y.denominator),d)
    v = u+F(1,d)
    assert 0<u*u<=y<v*v
    k = F(K.subs(t,t0))
    out = []
    for sg,w,z in [(-1,v,u),(1,u,v)]:
        e = [F(j.subs(t,t0)) for j in x]
        y0 = [(1/(1+j)-w)/(k-26*z) for j in e]
        assert min(y0)>0
        a0 = sum(i*j*h for i,j,h in zip(N,e,y0))
        p0 = sum(i*(1+j)*h*h for i,j,h in zip(N,e,y0))
        out.append(((a0*a0+4*p0)/16,p0/16))
    return out
l,h = bound(lo),bound(hi)
assert F('.16411425764')<l[0][0]<h[1][0]<F('.16411425765')
assert F('.01138351696')<h[0][1]<l[1][1]<F('.01138351698')
print('root B in (.16411425764,.16411425765), S in (.01138351696,.01138351698)')

W = [s.eye(5)[:,i]*j for i in range(5) for j in (1,-1)]
D = [s.Matrix(x) for x in product((1,-1),repeat=5) if sum(x[:3])>0]
Dmat = s.Matrix.hstack(*D)
assert Dmat*Dmat.T==16*s.eye(5)
rows = []
for i,j in combinations(range(10),2):
    if W[i].dot(W[j])!=0: continue
    row = s.zeros(1,50)
    row[:,5*i:5*i+5] = (W[j]-W[i]).T
    row[:,5*j:5*j+5] = (W[i]-W[j]).T
    rows.append(row)
assert len(rows)==40 and s.Matrix.vstack(*rows).rank()==35
for z in D:
    cross = s.Matrix.hstack(*[3*w-z for w in W if w.dot(z)==1])
    assert cross.shape==(5,5) and abs(cross.det())==162
print('word rank 35/40, all 16 cross determinants ±162, selected signs tight')
# Decimal plot data from rational t and high-precision evaluations.
fs = [s.lambdify(t,y,'mpmath',cse=True) for y in [*values,T*0+P/16,r*(1+b(-1,3)**2)-1]]
import mpmath as mp
mp.mp.dps=50
with open('branch.csv','w',newline='') as h:
    writer = csv.writer(h,lineterminator='\n')
    writer.writerow(['t',*cols,'S','gap'])
    for j in range(101):
        v = mp.mpf(j)/4000
        writer.writerow([mp.nstr(i,17) for i in [v,*[f(v) for f in fs]]])
