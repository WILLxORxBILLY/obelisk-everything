"""Independent six-bin walk, finite matrices and sharp redundancy certificates."""
from fractions import Fraction as F
from itertools import combinations,product
from math import comb

def tab(n,f):
    return [[f(i,j) for j in range(n)] for i in range(n)]

def matrix_rank(M):
    m=[list(map(F,row)) for row in M]
    i=0;det=1
    for j in range(len(m[0])):
        p=next((k for k in range(i,len(m)) if m[k][j]),None)
        if p is None:continue
        if p!=i:
            m[i],m[p]=m[p],m[i];det=-det
        z=m[i][j];det*=z
        m[i]=[s/z for s in m[i]]
        for k in range(i+1,len(m)):
            if m[k][j]:m[k]=[s-t*m[k][j] for s,t in zip(m[k],m[i])]
        i+=1
    return i,det if i==len(m)==len(m[0]) else None

pairs=list(combinations(range(5),2))
def sheet(x):
    h=tab(5,lambda i,j:0)
    for (i,j),q in zip(pairs,x):h[i][j]=h[j][i]=q
    return h

def raised(h):
    # Six-bin mass deviation from its first five interior cumulative coordinates.
    def v(i,j):
        return h[i-1][j-1] if 1<=i<=5 and 1<=j<=5 else 0
    return tab(6,lambda i,j:v(i+1,j+1)-v(i+1,j)-v(i,j+1)+v(i,j))

def lower(y):
    return tab(5,lambda i,j:sum(y[a][b] for a in range(i+1) for b in range(j+1)))

def walk(y):
    # Four equally likely proposals. Reflect blocked directions by holding.
    def v(i,j):
        return y[min(5,max(i,0))][min(5,max(j,0))]
    return tab(6,lambda i,j:F(v(i-1,j)+v(i+1,j)+v(i,j-1)+v(i,j+1),4))

def tick(h):
    def v(i,j):return h[i][j] if 0<=i<5 and 0<=j<5 else 0
    return tab(5,lambda i,j:F(v(i-1,j)+v(i+1,j)+v(i,j-1)+v(i,j+1),4))

def fold(y):
    return tab(6,lambda i,j:y[i][j]+y[j][i] if i<j else y[i][i] if i==j else 0)

def margins(y):
    return list(map(sum,y)),list(map(sum,zip(*y)))

def sequence(x):
    h=sheet(x)
    y=raised(h)
    assert margins(fold(y))==([0]*6,[0]*6)
    o=[]
    for t in range(1,17):
        y=walk(y);h=tick(h)
        assert h==lower(y) and raised(h)==y
        a,b=margins(fold(y))
        for i in range(5):
            assert sum(b[:i+1])==h[i][i]==-sum(a[:i+1])
            q=h[i][i]*4**t/2
            assert q.denominator==1
            o.append(q.numerator)
    return o

def decode(z):
    a,b,c,d,e,f,g,i,j,k=z
    return (a,d,f-2*a-3*b,j-d-4*e,b-a,e-2*d,4*a+3*b-3*c-3*f+g,a-b+c,
            4*d-j+F(k,4),-3*a+2*f-g+F(i,3))

def eye(n):return tab(n,lambda i,j:int(i==j))
R=list(zip(*(sequence(x) for x in eye(10))))
primary=[0,1,2,5,6,10,11,12,15,16]
M=[R[i] for i in primary]
for z in eye(10):
    assert list(decode([sum(u*v for u,v in zip(z,r)) for r in M]))==z
assert matrix_rank(M)==(10,-12)
for nt,expected in [(1,4),(2,7),(3,9),(4,10)]:
    assert matrix_rank(R[:5*nt])[0]==expected
for ncut,deadline in [(1,11),(2,5),(3,4),(4,4),(5,4)]:
    start=next(t for t in range(1,17) if matrix_rank(
        [row for i,row in enumerate(R[:5*t]) if i%5<ncut])[0]==10)
    assert start==deadline
ds=[]
for a,b in product(combinations(range(3),2),repeat=2):
    ix=[0,1,2,*(5+j for j in a),10,11,12,*(15+j for j in b)]
    ds.append(matrix_rank([R[j] for j in ix])[1])
assert ds==[-12,-45,-108,-24,-90,-216,12,-18,-144]
print("10 launch directions through 16 reflecting ticks. Prefix deadlines 11,5,4,4,4.")
print("Nine 3232 determinants",*ds)

# Every set of <=s known missing symbols is recoverable iff all s-row deletions keep rank.
def tolerate(extra,s):
    rows=primary+[5*(t-1)+i-1 for t,i in extra]
    for kept in combinations(rows,len(rows)-s):
        assert matrix_rank([R[i] for i in kept])[0]==10
    print("Verified",comb(len(rows),s),"patterns of",s,"erasures using",extra)
tolerate([(2,3),(5,2)],1)
tolerate([(5,2),(6,1)],1)
tolerate([(6,1),(6,2),(7,1),(7,2)],2)
# For each erased position, its inverse column alone supplies a loss witness.
for j,z in enumerate(eye(10)):
    x=decode(z)
    assert [sum(u*v for u,v in zip(x,row)) for row in M]==z

W=[1,0,-1,0,0,0,-1,0,0,1]
V=[0,1,0,-1,0,-1,0,0,1,0]
def start(m):
    return [x*4**((m+1)//2) for x in (V if m%2 else W)]

# Physically valid lifted controls for times 0..12 with common scaling.
bound=12
eps=F(1,288*4**((bound+1)//2))
def install(x):return [[F(1,36)+eps*b for b in a] for a in raised(sheet(x))]
Y=install(W)
assert len(set(tuple(start(m)) for m in range(bound+1)))==bound+1
for m in range(bound+1):
    y=install(start(m))
    assert min(map(min,y))>0 and sum(map(sum,y))==1
    assert margins(fold(y))==margins(fold(Y))
    for _ in range(m):y=walk(y)
    assert y==Y
print("13 different positive launch tables with identical initial folded margins reach one common nonzero deviation.")
