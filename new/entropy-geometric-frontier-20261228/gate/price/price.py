"""The same captured gate grades, three declared exposure cuts. Integer and rational controls only."""
import sys
from pathlib import Path
from collections import Counter
from itertools import combinations,combinations_with_replacement,permutations,product
from functools import reduce
from operator import xor
from fractions import Fraction as F
from math import isqrt
import json
assert __debug__
def write(f,x):
    data=json.dumps(x,separators=(',',':'))+'\n'
    if '--build' in sys.argv: Path(f).write_text(data)
    else: assert Path(f).read_text()==data, f
if len(sys.argv)>1:
    alpha=json.loads(Path(sys.argv[1]).read_text())
    C=[]
    for r in alpha['all']['results']:
        row=r['negative']
        for k in ['order','target','initial','prep']:
            assert row[k]==r['positive'][k]
        C.append([r['tag'],r['seed'],row['initial'],row['prep'] or 0,row['order']])
    write('charts.json',C)
charts=json.loads(Path('charts.json').read_text())
assert len(charts)==len({(e,f) for e,f,*_ in charts})==270
rows=[22,41,73,134,97,146,148,104]
def bit(x,y): return (x&y).bit_count()%2
def B(x,y):return sum(bit(rows[i],y) for i in range(8) if x>>i&1)%2
# Coefficients in the all-hit basis [A,C,B,D], E = A+C+B+D.
H=[36,96,67,99,100]
G=(1,2,4,8,3,12,5,6,9,10)
X=(5,6,9,10)
def hit(i,j):return (i.bit_count()*j.bit_count()-(i&j).bit_count())%2
def axes(order):return [order[i] for i in (0,2,1,3)]
def prod(ee,x):return reduce(xor,(v for j,v in enumerate(ee) if x>>j&1),0)
def label(w):return ''.join('ACBD'[i.bit_length()-1] for i in w)
def walk(seq):
    u=3
    v=[]
    for a in seq:
        if not hit(u,a):return
        u^=a
        v.append(u)
    assert u==3 and u in G and not hit(v[3],15)
    return v
def sign(seq):return (-1)**sum(a>b for i,a in enumerate(seq) for b in seq[i+1:])
family={label(w):(w,walk(w),sign(w)) for w in set(permutations([1,2,4,8]*2)) if walk(w)}
assert len(family)==44
distinct={l:v for l,v in family.items() if len(set(l[:4]))==4}
assert len(distinct)==16
by_pair={(v[1],v[5]):(l,v,s) for l,(_,v,s) in distinct.items()}
assert len(by_pair)==16
def r(i):return 1 if i&1 else -1
def c(i):return 1 if i&4 else -1
def check():
    for frame,seed,x,prep,order in charts:
        assert sorted(order)==sorted(H)
        if prep:assert B(x,prep)
        x^=prep
        A=axes(order)
        assert prod(A,15)==order[-1]
        z=x^prod(A,3)
        assert all(not B(z,i) for i in A)
        assert all(B(prod(A,i)^z,prod(A,j)^z)==hit(i,j) for i in G for j in G)
        for name,(w,v,s) in family.items():
            y=x
            for k,(a,i) in enumerate(zip(w,v)):
                if k==4:assert not B(y,order[-1])
                assert B(y,prod(A,a))
                y^=prod(A,a)
                assert y==z^prod(A,i)
            assert y==x and s==(-1)**len(set(v[::2]))
            if name in distinct:
                assert s==r(v[1])*c(v[1])*r(v[5])*c(v[5])
                # Row and column via ordinary live comparisons.
                for j in [1,5]:
                    assert B(z^prod(A,v[j]),A[0])==(r(v[j])>0)
                    assert B(z^prod(A,v[j]),A[2])==(c(v[j])>0)
    print('Fixed target comparison checked on',len(charts),'layouts and',len(charts)*44,'trajectories')
check()
beta=F(7,50)
def vec(v,N):
    n=Counter(v)
    n[v[3]]+=N-8
    return tuple(n[i] for i in G)
def obs(v):
    S=sum(x*x for x in v)
    Q=sum(a*b for i,a in zip(G,v) for j,b in zip(G,v) if hit(i,j))
    return S,Q
def L(v):
    S,Q=obs(v)
    n=sum(v)**2
    return (beta+(4*S+(5-2*beta)*(n-S-Q))/n,
            3-2*beta-((1-2*beta)*S+(2-2*beta)*Q)/n)
def new(v):
    m=dict(zip(G,v))
    n=Counter()
    for i,j in combinations(G,2):
        if hit(i,j):n[i^j]+=m[i]*m[j]
    assert sum(n.values())*2==obs(v)[1]
    return tuple(n[i] for i in G)
def cert(n,t):
    assert min(t)>0
    return [2*sum(n)*a-sum((2*a+b)*u for j,u,b in zip(G,n,t) if hit(i,j)) for i,a in zip(G,t)]
def add(x,y):return tuple(i+j for i,j in zip(x,y))
def certfamily(N):
    base=[3,3,3,3,2,2,4,5,5,1] if N==8 else [3,2,4,3,2,2,5,6,6,1]
    T={}
    for i in X:
        a=int(r(i)<0);b=int(c(i)<0)
        t=tuple(base[j] for j in [a,a^1,b+2,(b^1)+2,4,5]+[6+(j^(2*b+a)) for j in range(4)])
        T[i]=vec(by_pair[i,i][1],N),t
    for i,j in combinations_with_replacement(X,2):
        assert min(add(cert(T[i][0],T[j][1]),cert(T[j][0],T[i][1])))>=0
    print('Positive radial certificate for N',N,'on 10 mixed coefficients in each of 10 rows')
for N in (8,9):certfamily(N)
D={}
for N in (8,9):
    census=Counter()
    for l,(w,v,s) in sorted(family.items()):
        n=vec(v,N)
        f=new(n)
        n2=sum(k*k for k in n[:4])
        assert (n2==6)==(s==-1)
        assert (obs(n)[0]==(10 if N==8 else 13))==(s==-1)
        L2,L0=L(n);J2,J0=L(f)
        census[obs(n),s]+=1
        D[l,N]=[s,*obs(n),str(L2),str(L0),str(J2-L2),str(J0-L0)]
    print('Counts at N',N,sorted(census.items()))
write('prices.json',{k:[D[k,8],D[k,9]] for k in sorted(family)})
for key,N,t in [('ABCDBADC',8,[1]*10),('ABCDDCBA',8,[2,3,3,2,3,3,2,2,1,2]),
                ('ABCDBCDA',9,[2,3,2,2,2,3,2,2,2,2]),('ABCDDABC',9,[1]*10)]:
    assert min(cert(new(vec(family[key][1],N)),t))>=0
    print('Witness',key,N,D[key,N])
def audit_m(q):
    # Frequencies of middle labels in X order. Equal left and right middle weights.
    h,k,u=[sum(z*f(i) for i,z in zip(X,q)) for f in [r,c,lambda i:r(i)*c(i)]]
    A=h*h+k*k
    assert A<=1+u*u
    for N in (8,9):
        v=tuple(sum(z*val for z,val in zip(q,vs)) for vs in zip(*(vec(by_pair[i,i][1],N) for i in X)))
        S,Q=obs(v)
        assert S==6+(N-7)**2+3*A+u*u
        assert Q==22+8*(N-6)+2*A-2*u*u
        assert 2*S-3*Q==2*(6+(N-7)**2)-3*(22+8*(N-6))+8*u*u
    return u
def audit_tuple(ts):
    # Counts by middle grade and signed excess by middle grade.
    cnt=Counter();signed=Counter();neg=0
    for t in ts:
        lab,v,s=by_pair[t]
        neg+=s==-1
        for i in t:cnt[i]+=1;signed[i]+=s
    total=2*len(ts)
    u=sum(F(cnt[i],total)*r(i)*c(i) for i in X)
    assert abs(u)<=1-F(neg,len(ts))
    assert sum(r(i)*c(i)*(cnt[i]-signed[i]) for i in X)==0
    if len(set(cnt[i] for i in X))==1:
        M=[F(signed[i],cnt[i]) for i in X]
        w,a,b=[sum(z*f(i)/4 for i,z in zip(X,M)) for f in [lambda i:1,r,c]]
        assert abs(w)+abs(a)+abs(b)<=1
        assert all(m==w+a*r(i)+b*c(i) for i,m in zip(X,M))
        assert sum(m*m for m in M)/4==w*w+a*a+b*b
        return w,a,b
for m in combinations_with_replacement(X,16):
    q=[F(m.count(i),16) for i in X]
    audit_m(q)
for ts in combinations_with_replacement(by_pair.keys(),4):audit_tuple(ts)
print('Controls on 969 middle histograms at denominator 16 and 3876 four-block multisets passed')
# Four-block pure positive or mixed-sign runs preserving each label once per half.
def run(flip):
    return [(i,i^12 if flip==r(i) else i) for i in X]
assert audit_tuple(run(-1))==(0,1,0)
assert audit_tuple(run(1))==(0,-1,0)
for i in X:
    for j in X:
        assert add(vec(by_pair[i,j][1],8),vec(by_pair[j,i][1],8))==add(vec(by_pair[i,i][1],8),vec(by_pair[j,j][1],8))
for t in range(1,5001):
    y=(t+isqrt(t*t//2))//2
    assert 2*(2*y-t)**2<t*t or 2*y<t
    assert 2*(2*y-t+2)**2>t*t
print('Exact equilibrium floor witness through 5000 superperiods verified')
for N in (8,9):
    avg=tuple(F(sum(x),4) for x in zip(*(vec(by_pair[i,i][1],N) for i in X)))
    print('Uniform middle, N',N,'normalized prices',*L(avg))

# Bracket the unique balanced checkerboard stationary point without logarithms.
def psi(x):
    q=F(1)
    s=F(0)
    for j in range(180):
        s+=q/(2*j+1)
        q*=x
    return s,s+q/(361*(1-x))
def derivative(y):
    al,ah=psi((1-2*y)/(1-y))
    bl,bh=psi(4*y)
    cl,ch=psi(y)
    return al-(1-y)**2*(2*bh-cl),ah-(1-y)**2*(2*bl-ch)
assert derivative(F(21288310,10**8))[0]>0>derivative(F(21288311,10**8))[1]
print('Balanced checkerboard maximizer bracket 21288310/10^8 < u^2 < 21288311/10^8')
