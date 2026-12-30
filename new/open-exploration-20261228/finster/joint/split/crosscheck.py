"""Independent Pauli polynomial and direct-quadratic checks. Does not import replay or discovery."""
import json
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations,product
import sympy as S

if not __debug__: raise RuntimeError('exact checks require assertions')
one=S.eye(2)
I=S.eye(4)
a=S.Matrix([[0,1],[1,0]])
b=S.Matrix([[0,-S.I],[S.I,0]])
c=S.diag(1,-1)
k=S.kronecker_product
G=[k(a,one),k(b,one),k(c,a),k(c,b),k(c,c)]
pairs=list(combinations(range(5),2))
H=[S.I*G[i]*G[j] for i,j in pairs]
basis=[I]+G+H
tau=lambda M:S.expand(M.trace()/4)
assert S.Matrix(16,16,lambda i,j:tau(basis[i]*basis[j]))==S.eye(16)
u=S.symbols('u:5',real=True)
z=S.symbols('z:10',real=True)
Z=sum((p*m for p,m in zip(z,H)),S.zeros(4))
s=sum(p*p for p in z)
Y=I+Z+sum((p*m for p,m in zip(u,G)),S.zeros(4))
A=sum(p*p for p in u)+s-1
d=[tau(M*Z**2) for M in G]
assert (Z**2-s*I-sum((p*m for p,m in zip(d,G)),S.zeros(4))).expand()==S.zeros(4)
T=0
for i,M in enumerate(G):
    J=sum((p*m for ind,p,m in zip(pairs,z,H) if i not in ind),S.zeros(4))
    w=tau(J**2)
    assert tau(M*J**2)==d[i]
    T+=w
    for t in [S.sqrt(2),-S.sqrt(2)]:
        X=I+t*M
        assert S.simplify(X.det())==1
        h=1+t*u[i]
        assert tau(X*Y)==h
        assert S.expand(tau(X*Y*X*Y)-2*h*h+A-4*w-2*t*d[i])==0
assert S.expand(T-3*s)==0
print('Pauli basis, Z squared, all d and w identities and ten signed trace polynomials checked.')
assert Q(283,200)**2>2 and Q(56,125)**2>Q(1,5)
aa,bb,cc,dd=S.symbols('a b c d',real=True)
r=[aa,bb,cc,dd]
assert S.expand((aa*bb+cc*dd)/2 - 2*(sum(r)/4)**2 + sum(x*x for x in r)/4
    -(aa+bb-cc-dd)**2/8)==0
print('Pair averaging identity checked.')
data=json.loads(Path(__file__).with_name('joint.json').read_text())
allboxes=[]
def visit(node):
    if len(node)==4:
        visit(node[2]);visit(node[3]);return
    x,y,u,v=map(Q,node[:4])
    assert Q(7,5)<=x<y<=18 and 0<=u<v<=1
    assert not x<Q(121,18)<y
    allboxes.append((x,y,u,v,node[-1]))
visit(data)
assert sum((b-a)*(v-u) for a,b,u,v,_ in allboxes)==18-Q(7,5)
for (a,b,u,v,_),(A,B,U,V,_) in combinations(allboxes,2):
    assert a>=B or A>=b or u>=V or U>=v
print('Area and pairwise disjoint interiors certify closed rectangle coverage.')
import sys
growth="--growth" in sys.argv
least=Q(1);overall=Q(1)
for l,h,f,g,(den,coef,cap,mix) in allboxes:
    p,q,r,j,k=[Q(c,den) for c in coef]
    assert r<=0
    dx=Q(cap,len(mix)*10000)
    for A,t in [(l,j),(h,k)]:
        top=(A-1)*Q(23,40) if 18*A<=121 else Q(49,20)+A/8
        if growth: top+=(A+3)/80000
        current=Q(1)
        for ratio in [f,g]:
            s=ratio*top
            assert (len(mix)*dx)**2>=2*(A+1-s)
            margin=t+p*2*(A+1-s)/5+q*3*s/5+r*56*s/125-Q(47,50)
            assert margin>0
            current=min(current,margin)
        for i,row in enumerate(mix):
            P,Qm,R,O=[Q(c,den*100) for c in row]
            assert 100*(P+Qm+R+O)==1 and min(row)>=0
            # Direct polynomial coefficient extraction. Minimize each of the
            # affine w,d terms over the triangle before minimizing over x.
            a=14*P+36*Qm+57*R+100*O-p
            b=28*P+72*Qm+86*R
            w=72*Qm+100*R+200*O-q
            d=-Q(283,200)*(36*Qm+50*R)-r
            c=a+p-t-A*(22*Qm+43*R+86*O)+g*top*min(0,w,w+d)
            # b>=0, so interior minima of a*x^2+b*x+c cannot be strict for x>0.
            assert b>=0
            m=min((a*z+b)*z+c for z in [i*dx,(i+1)*dx])
            least=min(least,m)
            if growth: overall=min(overall,m+current-(A+3)/100000)
assert least>0
print('Minimum endpoint slack by direct quadratic minimization:',least)
if growth:
    assert overall>0
    print("Minimum residual margin above (A+3)/100000:",overall)
