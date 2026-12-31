"""Exact finite examples. The asymptotic proof and arbitrary k construction are in README."""
from pathlib import Path
from fractions import Fraction as Q
from itertools import combinations
from math import prod
import csv,sys,tempfile,io
if not __debug__:raise SystemExit(2)
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
def put(f,s):
    if '--write' in sys.argv:Path(f).write_text(s)
    assert Path(f).read_text()==s
v=[0,1,2,7,11,15]
E=list(combinations(range(6),2))
x={e:v[e[0]]^v[e[1]] for e in E}
def B(a,b):return sum((a>>i&1)*(b>>(i^1)&1) for i in range(4))%2
assert all(B(x[a],x[b])==int(len(set(a)&set(b))==1) for a in E for b in E)
tri=[t for t in combinations(E,3) if all(B(x[a],x[b]) for a,b in combinations(t,2))]
closed=[not set.intersection(*map(set,t)) for t in tri]
assert len(tri)==80 and sum(closed)==20
for t,c in zip(tri,closed):
    i,j,k=map(x.get,t)
    assert (i^j^k==0)==c
    for a in range(16):
        images=[n^a*B(n,a) for n in [i,j,k]]
        assert (images[0]^images[1]^images[2]==0)==c
hdr=Path('../../frames/Stars.obl').read_text().split('case y =')[0].split('\n',1)[1].replace('model Frames','model Triple')
expr=','.join(f'other(other(x{x[a]},x{x[b]}),x{x[c]})' for a,b,c in tri)
body=f'case sums = [{expr}]\nread zero = {[0]*80}\n'
for j in (1,2,4,8):
    values=[B(j,x[a]^x[b]^x[c]) for a,b,c in tri]
    body+=f'read probe{j} = compare(x{j},sums)\nread want{j} = {values}\nread err{j} = other(probe{j},want{j})\nprove force(zero,0,err{j},0)\n'
put('Triple.obl',hdr+body)
with tempfile.TemporaryDirectory() as tmp:
    result=check(Path('Triple.obl'),Path(tmp))
assert [not any(a) for a in zip(*(result[f'probe{j}'] for j in (1,2,4,8)))]==closed
print('80 pairwise comparing triples, 20 triangles, four comparisons on their sums. 1280 transported patterns.')
def balanced(n,k):
    a,b=divmod(n,k)
    return (a+1,)*b+(a,)*(k-b)
def h(t):return Q(3,10)-t+Q(3,2)*t*t
def D(ns,k):return Q(sum(a*a for a in ns),k*k)-Q(1,5)
def exact(k,lam):
    b=5*(1-lam)/6
    def enough(j):
        t=Q(j,k)
        return t*t>=b*h(t)
    a,r=0,k//3
    assert not enough(a) and enough(r)
    while a+1<r:
        mid=(a+r)//2
        if enough(mid):r=mid
        else:a=mid
    j=r+24
    t=Q(j,k)
    assert Q('.28')<t<Q('.35')
    u=[k//5-5,(k+4)//5]
    ts=balanced(k-j,2)+(j,)
    stars=[(m,)+balanced(k-m,4) for m in u]
    H=[Q(4*sum(i*i for i in p[1:])-(k-p[0])**2,3*k*k) for p in stars]
    def mass(X):
        M=Q(4,5)*b-X*t
        use=-Q(4,25)*b/k-X*t*(Q(4,5)-t)
        m=[Q(i,k)-Q(1,5) for i in u]
        z=(M*m[1]-use)/(m[1]-m[0])
        p=[z/(1-Q(u[0],k)),(M-z)/(1-Q(u[1],k))]
        assert min(p)>=0 and 1-X-sum(p)>Q(1,4)
        return p
    def Hres(X):return t*t*X+sum(a*y for a,y in zip(H,mass(X)))-Q(4,5)*b/k
    high=Q(4,5)*b/(k*t*t)
    assert Hres(0)<0<=Hres(high)
    X=-high*Hres(0)/(Hres(high)-Hres(0))
    assert Hres(X)==0
    L,R=mass(X)
    A=1-X-L-R
    Z=(Q(4,5)/k-X*D(ts,k)-L*D(stars[0],k)-R*D(stars[1],k)-A*D(balanced(k,5),k))/(Q(4,5)-D(balanced(k,5),k))
    assert 0<=Z<=A and X>0
    detect=Q(6*prod(ts),k*(k-1)*(k-2))*X
    assert detect>X/6
    return [k,lam,j,X,L,R,A-Z,Z,detect]
out=io.StringIO()
writer=csv.writer(out,lineterminator='\n')
writer.writerow('k lambda leaf_count triangle lower upper central point first_three'.split())
for a in [Q(1,7),Q(50,203),Q(41,140),Q(635,2156),Q(4,13)]:
    for k in [800,801,802,803,804,805,1000,10000,10**6,10**10,10**20]:
        writer.writerow(exact(k,a))
put('construction.csv',out.getvalue())
print('55 five-pattern constructions from k=800 to 10^20. Bias 1/7 is only a limiting parameter.')
print('PASS')
