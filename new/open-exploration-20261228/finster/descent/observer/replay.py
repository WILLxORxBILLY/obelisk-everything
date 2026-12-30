"""Independent Clifford and polynomial replay without the generating modules."""
import csv,json
from itertools import combinations,permutations,product
from collections import Counter
import sympy as s
from sympy import Matrix,eye,I,trace,zeros,kronecker_product as kron,Rational as Q
if not __debug__:raise SystemExit("enable assertions")
data=json.load(open('designs.json'))
X=Matrix([[0,1],[1,0]])
Y=Matrix([[0,-I],[I,0]])
Z=Matrix.diag(1,-1)
G=[kron(X,eye(2)),kron(Z,eye(2)),kron(Y,X),kron(Y,Z),kron(Y,Y)]
Id=eye(4)
assert s.prod(G)==-Id
def prodg(vec):return sum((g*x for x,g in zip(vec,G)),zeros(4))
vs=[Matrix([int(i==j)-Q(1,5) for j in range(5)]+[0])+Matrix([1]*5+[-5])/s.sqrt(150) for i in range(5)]
u=Matrix([1]*6)/s.sqrt(6)
B=Matrix.hstack(*vs,u)
assert (B.T*B).applyfunc(s.simplify)==eye(6) and s.simplify(B.det())==1
def simp(M):return M.applyfunc(lambda z:s.expand(z))
for i,j in permutations(range(1,5),2):
    R=(G[0]-G[i])*(G[0]-G[j])/2
    assert simp(R*R.H)==Id
    for k in range(5):
        assert simp(R*G[k]*R.H)==G[{0:j,j:i,i:0}.get(k,k)]
print('PASS determinant-one basis, Clifford volume and all 60 conjugacies')
E=list(combinations(range(5),2))
atoms=[tuple(1 if i==5 or i in e else -1 for i in range(6)) for e in E]
U=[simp(prodg(B.T*Matrix(v)/s.sqrt(6))) for v in atoms]
assert all(V.H==V and simp(V**2)==Id and trace(V)==0 for V in U)
D=Matrix(10,10,lambda i,j:s.expand(trace(U[i]*U[j])/4))
assert D*D==2*D
swap=Matrix(16,16,lambda i,j:int((i%4)*4+i//4==j))
for L in [U,G]:
    assert simp((sum((kron(V,V) for V in L),zeros(16))/len(L)-eye(16)/5)*(eye(16)+swap))==zeros(16)
# Characteristic polynomial via traces of powers in Q[zeta_24]
from flint import fmpq_poly as poly
z=poly([0,1]);one=z**0;phi=z**8-z**4+1
r2=(z**3+z**21)%phi
r6=(r2*(z**2+z**22))%phi
assert r2**2%phi==2 and r6**2%phi==6 and z**12%phi==-1
def embed(expr):
    a,b=s.expand(expr).as_real_imag()
    def real(q):
        u=q.coeff(s.sqrt(6))
        v=s.expand(q-u*s.sqrt(6))
        assert u.is_Rational and v.is_Rational
        return (int(u.p)*r6/int(u.q)+int(v.p)*one/int(v.q))%phi
    return (real(a)+z**6*real(b))%phi
def mul(M,N):
    return [[sum(x*y for x,y in zip(row,col))%phi for col in zip(*N)] for row in M]
def rep(M):
    return [[embed(M[i,j]) for j in range(4)] for i in range(4)]
def char(M):
    A=repId; cs=[one]
    for k in range(1,5):
        A=mul(M,A)
        v=-sum(A[i][i] for i in range(4))/k
        cs.append(v)
        for i in range(4):A[i][i]+=v
    return cs
repId=rep(Id)
eU=list(map(rep,U))
def shift(M,eps):
    return [[(eps*r2*M[i][j]+int(i==j))%phi for j in range(4)] for i in range(4)]
for i,j in product(range(10),repeat=2):
    for eps in (-1,1):
        h=mul(shift(eU[i],1),shift(eU[j],eps))
        a=embed(2*(1+2*eps*D[i,j]))
        assert char(h)==[one,-2*a,a*a+2,-2*a,one]
print('PASS 200 product quartics, both symmetric-square identities checked as matrices')
cycles=set()
for p in permutations(range(1,5)):
    v=(0,*p,0)
    C={tuple(sorted(pair)) for pair in zip(v,v[1:])}
    cycles.add(tuple(1 if e in C else -1 for e in E))
assert sorted(cycles)==sorted(map(tuple,data['bias']))
for k,b in enumerate(data['bias']):
    assert Matrix(data['gram3'][k])==3*Matrix.diag(*b)*D*Matrix.diag(*b)
    assert data['signs'][k]==[[t*v for v in z] for t,z in zip(b,atoms)]
for row in csv.DictReader(open('prices.csv')):
    i,j=int(row['D1']),int(row['D2'])
    b,c=data['bias'][i],data['bias'][j]
    h=sum(max(1,(1+2*b[a]*c[f]*D[a,f])**2) for a,f in product(range(10),repeat=2))/100
    assert Q(row['S'])==(h-1)/64 and Q(row['T'])==h/16
V=[rep(a*b) for a,b in zip(U,data['bias'][0])]
tr={}
for p in combinations(range(10),5):
    a=repId
    for i in p:a=mul(a,V[i])
    t=sum(a[i][i] for i in range(4))/4
    assert t.degree()<=0
    tr[p]=Q(str(t[0]))
assert set(tr.values())=={0,Q(4,9),-Q(4,9)}
C=Counter()
for p in permutations(range(10),5):
    g=tuple(data['gram3'][0][p[i]][p[j]] for i,j in E)
    signed=tr[tuple(sorted(p))]*(-1)**sum(p[i]>p[j] for i,j in E)
    C[g,signed]+=1
tv=sum(max(0,v-C[g,-k]) for (g,k),v in C.items())
assert tv==15840
print('PASS all 12 cycle laws, prices, 252 exact Clifford products, 15840/100000 separating tuples')
x,y=s.symbols('x y')
def feature(v):
    def f(t):return sum(c*(t-1)**i for i,c in enumerate(v))/10000
    return s.expand(f(x)*f(y))
T=feature([0,4340,-53,893]);F=feature([10000,6566,-3318,-2645])
M=feature([10000,-315,-13716,-2637]);N=feature([10000,20298,5344,-6018])
polys={}
for c in [-1,-Q(1,3),Q(1,3),1]:
    M0=int(abs(c)==1)
    K=T+6*(M0-Q(1,10))*F+3*c*N+3*c*(2*M0-1)*M
    for j in (0,1):
        P=Q(7,50)*(3-x*x)*(3-y*y)-Q(97,100)*x*x*y*y-K+j*((x*y+3*c)**2-(3-x*x)*(3-y*y))
        polys[int(3*c),j]=s.Poly(P,x,y)
def mat(a,b):
    return Matrix([[sum(s.binomial(j,k)*s.binomial(3-j,i-k)*b**k*a**(j-k) for k in range(j+1))/s.binomial(3,i)
                   for j in range(4)] for i in range(4)])
tot=Counter();seen=set()
for row in csv.DictReader(open('rays.csv')):
    a,b=0,0;c,d=Q(17321,10000),Q(17321,10000)
    key=int(row['cosine3']);w=row['path']
    assert set(w)<=set('01') and (key,w) not in seen
    seen.add((key,w))
    for i,k in enumerate(w):
        if i%2==0:
            if k=='0':d=(b+d)/2
            else:b=(b+d)/2
        else:
            if k=='0':c=(a+c)/2
            else:a=(a+c)/2
    tot[key]+=Q(1,2)**len(w)
    f=polys[key,int(row['branch'])]
    z=mat(a,c)*Matrix(4,4,lambda i,j:f.nth(int(i),int(j)))*mat(b,d).T
    assert min(z)==Q(row['margin'])>Q(1,500)
assert all((s,w[:k]) not in seen for s,w in seen for k in range(len(w)))
assert tot==dict.fromkeys([-3,-1,1,3],1)
print('PASS all four unit areas, every cell margin > 1/500 by projective substitution')
z=data['signs']
left,right=[Counter(t for w in b for t in product(map(tuple,w),repeat=3)) for b in (z[:6],z[6:])]
assert Q(sum((left-right).values()),sum(left.values()))==Q(6,25)
print('PASS labeled three-table TV by ordered response counts, 1440/6000 = 6/25')
