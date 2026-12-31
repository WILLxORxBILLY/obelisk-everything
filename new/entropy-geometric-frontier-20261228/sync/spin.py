"""Integer Pauli/Choi controls, calibrated angular returns and actual label fibres."""
from pathlib import Path
from itertools import product
from collections import Counter
from fractions import Fraction as Q
from math import comb,log2,sqrt
import sys,json,os
if not __debug__: raise RuntimeError('enable assertions')
os.chdir(Path(__file__).resolve().parent)
def save(name,data):
    txt=json.dumps(data,default=str,separators=(',',':'))+'\n';p=Path(name+'.json')
    if '--build' in sys.argv:p.write_text(txt)
    assert p.read_text()==txt
def mat(n,fn):return [[fn(i,j) for j in range(n)]for i in range(n)]
def I(n):return mat(n,lambda i,j:int(i==j))
def scale(x,A):return [[x*v for v in r]for r in A]
def plus(A,B):return [[u+v for u,v in zip(r,s)]for r,s in zip(A,B)]
def mul(A,B):
    b=list(zip(*B))
    return [[sum(x*y for x,y in zip(r,s))for s in b]for r in A]
def kron(A,B):
    return [[u*v for u in r for v in s]for r in A for s in B]
def tensor(*args):
    x=[[1]]
    for y in args:x=kron(x,y)
    return x
def tr(A):return sum(row[i]for i,row in enumerate(A))
def diag(A,B):
    m=len(A)
    return mat(2*m,lambda i,j:A[i][j] if i<m and j<m else B[i-m][j-m] if i>=m and j>=m else 0)
def neg(x):return scale(-1,x)
X=[[0,1],[1,0]];Z=[[1,0],[0,-1]];E=[[0,-1],[1,0]];Y=scale(1j,E);U=I(2)
# Exact Gaussian integers of magnitude well below 2^53 for Y tests.
five=[tensor(X,U,U),tensor(Z,U,U),tensor(E,U,E),tensor(E,E,X),tensor(E,E,Z)]
opposite=[diag(x,neg(x) if x==Y else x)for x in [X,Y,Z]]
def spectrum(axes):
    n=len(axes[0]);S=scale(0,I(n*n));A=I(n)
    for i,x in enumerate(axes):
        assert mul(x,x)==I(n)and tr(x)==0
        for y in axes[:i]:assert mul(x,y)==neg(mul(y,x))
        A=mul(A,x);S=plus(S,kron(list(map(list,zip(*x))),x))
    k=len(axes);support=[]
    # Explicit simultaneous eigenspaces as unnormalized products
    for eps in product([-1,1],repeat=k):
        # trace of product of parity projections by subsets
        size=0
        for idx in range(1<<k):
            H=I(n);s=1
            for j,x in enumerate(axes):
                if idx>>j&1:H=mul(H,x);s*=eps[j]
            size+=s*int((tr(H)*tr(H).conjugate()).real)
        assert size>=0 and size%2**k==0
        support.extend([sum(eps)]*(size>>k))
    assert len(support)==n*n and tr(mul(S,S))==sum(i*i for i in support)
    return sorted(Counter(support).items())
spec=[spectrum(q) for q in [[X,Z],[X,Y,Z],opposite,five]]
assert [q[0][0]for q in spec]==[-2,-1,-3,-3]
assert tensor(Z,U,U)==five[1]
H=I(8)
for x in five:H=mul(H,x)
assert H in [I(8),neg(I(8))]
assert plus(mul(plus(scale(3,five[0]),scale(4,five[1])),plus(scale(3,five[0]),scale(4,five[1]))),scale(-25,I(8)))==scale(0,I(8))
print('Choi slopes and multiplicities',spec)
# The two sectors disagree first on the triple product.
A,B,C=opposite;centre=scale(1j,mul(mul(A,B),C))
M=diag(scale(3,U),U)
assert tr(M)==8 and tr(centre)==0 and abs(tr(mul(M,centre)))==4
for i,T in enumerate(opposite):
    for s in [1,-1]:
        W=mul(M,plus(scale(5,I(4)),scale(3*s,T)))
        assert tr(W)==40
        assert [tr(mul(W,T0)) for T0 in opposite]==[24*s*int(i==j)for j in range(3)]
print('Same six radius 3/5 means, sector probabilities 3/4 vs 1/2')
# Post-measurement vectors then oriented plane rotation: compare squared norms.
for i in range(65):
    for j in range(65):
        b=Q(i,65);v=(1-b*b)*Q(j,64)
        z2=v/(1-b*b)
        assert b*b*(1-z2)+z2==b*b+v
beta=Q(6,7);assert Q(4,147)/(1-beta**2)==Q(4,39)
def g(x):
    return -sum(t*log2(t)for t in ((1-x)/2,(1+x)/2)if t)
def cost(v):return 1-g(sqrt(float(v)))
def powers(r,n):
    p,x=2,2*r
    for j in range(1,n):p,x=x,2*r*x-p
    return x
q=Q(55,64)
assert powers(q,512)!=2 and powers(Q(0),512)==powers(Q(1),512)==2
assert powers(Q(1,2),512)==-1
access=sum(comb(10,j)*cost(Q((10-2*j)**2,100))for j in range(11))/1024
exact=g(float(beta))-g(sqrt(16/21))
print('Five-axis gain %.12f / accessible %.12f / ten-axis accessible %.12f'%(exact,cost(Q(4,147)),access))
rig=json.loads(Path('../capture/rig.json').read_text())
six=json.loads(Path('pair/data.json').read_text())
bits=rig['series'][18]['bits'];sign=rig['sign']
patterns=[sum(bits[(i+j)%512]<<j for j in range(10))for i in range(512)]
assert patterns==six['packet']['patterns']
records=[]
for mask in range(1024):
    cells=Counter((x&mask,h)for x,h in zip(patterns,sign))
    table=[(cells[j,0],cells[j,1])for j in sorted({k for k,h in cells})]
    U=sum(Q(4*p*q,p+q)for p,q in table)*Q(4,147*512)
    C=sum((p+q)*g((p-q)/(p+q))for p,q in table)*4/(147*512)
    aux=sum(max(p,q)for p,q in table)
    S=g(sqrt(float(beta**2+U)))
    records.append([len(table),U,C,S+C,aux,max(p+q for p,q in table)])
assert [i for i,r in enumerate(records)if i&1 and r[1]==Q(51,7168)]==[1]
assert records[-1][0]==245 and records[-1][4]==494
for j,row in enumerate(six['packet']['prefix']):
    r=records[(1<<j)-1]
    assert Q(row['U'])==r[1] and abs(row['total']-r[3])<1e-14
# Distinct label pairs, separation for adversarial absolute errors, delete
# each coordinate. A witness at separation d_i is forced at any Hamming edge.
gaps=[Q(s,81*4**t)for s,(t,k) in zip(six['cube']['scaled'],six['plans'][0]['queries'])]
witnesses=[]
for j in range(10):
    s,t=next((i,k)for i,n in enumerate(patterns)for k,o in enumerate(patterns)if n^o==1<<j)
    witnesses.append([s,t])
print('First sign disclosure equality only at mask 1 among masks containing it')
print('Full history robust error must be below',min(gaps)/2,'one-bit witnesses',witnesses)
save('spin',dict(spec=spec,access=access,transverse=exact,sign=sign,rows=records,gaps=gaps,witness=witnesses))
print('PASS')
