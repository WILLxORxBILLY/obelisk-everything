"""Independent graph reader via Clifford matrices, sign orbits and superset counts."""
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as Q
import csv
import sympy as s
from sympy import eye,I,Matrix,kronecker_product as kron,trace
if not __debug__:raise SystemExit('assertions required')
def rows(name):return csv.DictReader(open(name+'.csv'))
X=Matrix([[0,1],[1,0]])
Y=Matrix([[0,-I],[I,0]])
Z=Matrix.diag(1,-1)
G=[kron(X,eye(2)),kron(Z,eye(2)),kron(Y,X),kron(Y,Z),kron(Y,Y)]
V=range(6);E=list(combinations(V,2))
H=[G[b-1] if a==0 else -I*G[a-1]*G[b-1] for a,b in E]
W=[eye(4)]+H
powers=[I**i for i in range(4)]
basis={tuple(c*x):(k,i) for k,x in enumerate(W) for i,c in enumerate(powers)}
assert len(basis)==64
tab=[[basis[tuple(x*y)] for y in H] for x in W]
def ip(A,B):return (A*B).trace()/4
for i,j,k in product(range(15),repeat=3):
    u=E[i]+E[j]+E[k]
    sgn=0 if len(set(u))<6 else (-1)**sum(u[a]>u[b] for a,b in E)
    assert s.re(trace(H[i]*H[j]*H[k])/4)==sgn
print('PASS all 3375 ordered coefficient triples for the exterior volume identity')
full=1<<15
# Negating coordinate 0 implements an orientation reversal.
odd=[]; count=[0]*full
for m in range(full):
    k=p=0
    for j in range(15):
        if m>>j&1:
            k,i=tab[k][j];p=(p+i)%4
    if not k:
        count[m]=1
        if (m&31).bit_count()%2:odd.append(m)
assert len(odd)==1024
for i in range(15):
    for m in range(full):
        if m>>i&1:count[m]+=count[m^(1<<i)]
candidates=sorted((w.bit_count(),w) for w in odd if w.bit_count()<=5)
assert len(candidates)<300
cuts={sum((x[i]^x[j])<<k for k,(i,j) in enumerate(E)) for x in product(range(2),repeat=6)}
proper={sum((x[i]^x[j])<<k for k,(i,j) in enumerate(E)) for x in product(range(2),repeat=6) if sum(x)%2==0}
summary=Counter()
for m,row in enumerate(rows('graphs')):
    assert int(row['mask'])==m
    n=m.bit_count()
    d,w=next(((d,w) for d,w in candidates if w&m==w),(0,0))
    assert (d,w)==(int(row['degree']),int(row['witness']))
    b=int(row['gauge_bits']);c=int(row['components'])
    assert n==int(row['edges'])
    assert len({v&m for v in cuts})==1<<(6-c)
    assert len({v&m for v in proper})*count[m]==1<<n
    assert count[m]==1<<b
    summary[n,d]+=1
assert m+1==full
assert [list(map(int,row.values())) for row in rows('summary')]==[[n]+[summary[n,d] for d in [0,3,4,5]] for n in range(16)]
print('PASS all 32768 graph masks by ordered Clifford words, proper vertex flips and character counts')
def h(i,j):return H[E.index((i,j))]
def bracket(x,y):return (x*y-y*x)/(2*I)
a,b=h(0,1),h(0,2)
c=bracket(a,b)
assert c==h(1,2)
U=eye(4)-I*a
y=b
phases=list(rows('phase'));assert len(phases)==4
for i,r in enumerate(phases):
    assert y==int(r['sign'])*h(*map(int,r['port']))
    assert int(r['tick'])==i and int(r['bits'])==1
    assert ip(y,b+c)==int(r['read']) and ip(y,b-c)==int(r['next_read'])
    y=U*y*U.H/2
assert y==b
f,g=s.symbols('f g',real=True)
q=g*h(3,4)-f*h(1,3)
w=s.expand(trace(bracket(a,b)*bracket(q,h(3,5))*bracket(a,q))/4)
assert w==f*g or w==-f*g
tilts=list(rows('tilt'));assert len(tilts)==101
for i,r in enumerate(tilts):
    t,sn,cs,v=[Q(x) for x in r.values()]
    assert t==Q(i,100) and sn*sn+cs*cs==1 and sn==t*(1+cs) and sn>=0 and cs>=0
    assert abs(w.subs({f:sn,g:cs}))==v
print('PASS four conjugation phases and exact sixth-degree Clifford observable',w)
# Independently recover H by dynamic programming on endpoint parities.
from math import comb
from collections import defaultdict
K=Matrix.zeros(15)
for i,a in enumerate(E):
    for u,v in E+[(-1,-1)]:
        b=tuple(sorted(v if j==u else u if j==v else j for j in a))
        K[i,E.index(b)]+=1
A=Matrix.ones(15)/15
D=(K/16-A-(eye(15)-A)*Q(3,8))*4
R=eye(15)-A-D
assert A**2==A and D**2==D and R**2==R and A*D==A*R==D*R==s.zeros(15)
assert K/16==A+D*Q(5,8)+R*Q(3,8)
state={(0,0,0):Q(1)}
for j in range(5):
    nxt=defaultdict(Q)
    for (m,a,b),p in state.items():
        for r,(u,v) in enumerate(E):
            new=m^(1<<u)^(1<<v)
            nxt[new,a,b]+=p*Q(A[j,r])
            nxt[new,a+1,b]+=p*Q(D[j,r])
            nxt[new,a,b+1]+=p*Q(R[j,r])
    state=nxt
H={(a,b):z for (m,a,b),z in state.items() if m==63 and z}
assert H=={(int(v['z_power']),int(v['x_power'])):Q(v['coefficient']) for v in rows('terms')}
x,y,z=Q(3,8),Q(-1,8),Q(5,8)
u,v=Q(3,28),Q(1,28)
def cost(a,b):return sum(c*a**i*b**j for (i,j),c in H.items())
for k in range(6):
    assert sum(comb(i,k)*Q(1,7)**(i-k)*u**j*c for (i,j),c in H.items() if i>=k)>0
supp=list(rows('support'))
assert [Q(supp[0][t]) for t in ('lower','upper')]==[cost(Q(1,7),u),cost(Q(4,13),u)]
cuts=list(rows('slack'));assert len(cuts)==65
for row in rows('duals'):
    lo=row['side']=='low'
    coeff=[Q(row[s]) for s in ('a','b','c')]
    mass=[Q(row[s]) for s in ('p0','p1','p2')]
    assert min(mass)>0 and sum(mass)==1
    ns=[0,2,43] if lo else [0,1,None]
    for node,goal in [(x,u),(y,v)]:assert sum(p*node**n for p,n in zip(mass,ns) if n is not None)==goal
    value=sum(p*cost(z**n,x**n) if n is not None else p*cost(0,0) for n,p in zip(ns,mass))
    assert value==Q(row['score'])==Q(supp[1]['lower' if lo else 'upper'])
    sign=1 if lo else -1
    terms=defaultdict(Q)
    for (i,j),c in H.items():terms[z**i*x**j]+=sign*c
    for k,c in zip([1,x,y],coeff):terms[k]-=sign*c
    for n,b in enumerate(cuts):
        m=sum(c*k**n for k,c in terms.items())
        assert m==Q(b['dual_slack' if lo else 'upper_slack'])>=0 and (m==0)==(n in ns)
        assert int(b['n'])==n and cost(z**n,x**n)==Q(b['h'])
    dom=max(k for k,c in terms.items() if c)
    tail=sum(abs(c)*(abs(k)/dom)**65 for k,c in terms.items() if k!=dom and (k<0 or c<0))
    assert terms[dom]>tail
print('PASS direct actor spectral projectors, parity recurrence, both primal witnesses and grouped-base dual tails')
