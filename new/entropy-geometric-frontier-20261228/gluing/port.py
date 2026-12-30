"""Binary port-loss formula, full-packet collision and exact observer decoder."""
import json
import os
import sys
from collections import Counter, defaultdict
from itertools import product, combinations
from math import isqrt
from fractions import Fraction as Q
from pathlib import Path

if not __debug__:raise RuntimeError("Enable assertions")
os.chdir(Path(__file__).resolve().parent)

def dim(s):
    n=len(set(s))
    assert n and not n&(n-1)
    return n.bit_length()-1

def dot(a,b):
    return (a&b).bit_count()&1

def xor(seq):
    z=0
    for x in seq:z^=x
    return z

def local(n,r):
    edges=list(combinations(range(n),2))
    for t in range(1<<len(edges)):
        A=[0]*n
        for k,(i,j) in enumerate(edges):
            if t>>k&1:
                A[i]^=1<<j
                A[j]^=1<<i
        for cols in product(range(1<<r),repeat=n):
            p=[xor(cols[j] for j in range(n) if x>>j&1) for x in range(1<<n)]
            a=[xor(A[j] for j in range(n) if x>>j&1) for x in range(1<<n)]
            b=[sum(dot(c,u)<<j for j,c in enumerate(cols)) for u in range(1<<r)]
            K=[v^b[u] for v,u in zip(a,p)]
            H=set(u for u,k in zip(p,K) if k==0)
            assert all(dot(u,u)==0 for u in H)
            fibres=[set(u for u,k in zip(p,K) if k==k0) for k0 in b]
            assert all(bool(fibres[u])==all(not dot(u,h) for h in H) for u in range(1<<r))
            yield (p,K,H,b,fibres,dim(zip(a,p)))

def law(n,r,m):
    counts=Counter()
    for sides in product(local(n,r),repeat=m):
        H=[s[2] for s in sides]
        L={xor(xs) for xs in product(*H)}
        e=sum(dim(h) for h in H)-dim(L)
        fixed=[]
        for u in range(1<<r):
            if any(dot(u,h) for h in L):continue
            if u ^ xor(min(s[4][u]) for s in sides) in L:fixed.append(u)
        w=dim(fixed)
        rows=set()
        marked=set()
        for xs in product(range(1<<n),repeat=m):
            u=xor(s[0][x] for s,x in zip(sides,xs))
            joined=tuple(s[1][x]^s[3][u] for s,x in zip(sides,xs))
            rows.add(joined)
            marked.add((joined,u))
        d=sum(s[-1] for s in sides)
        assert (dim(rows),dim(marked))==(d-e-w,d-e)
        if r==1:
            assert e==0 and w==sum(int(1 in s[4][1]) for s in sides)%2
        assert e <= (m-1)*(r-1) and e+w <= (m-1)*(r-1)+1
        counts[(e,w)]+=1
    print('Local dimension, port dimension, sides',n,r,m,'histogram',sorted(counts.items()))
    return dict(n=n,r=r,m=m,hist=[[a,b,k] for (a,b),k in sorted(counts.items())])

# Sharp examples for the two losses and the positive subfamily.
for r in range(1,9):
    G=range(1<<r)
    u=(1<<r)-1
    E=[x for x in G if not dot(u,x)]
    O=[x for x in G if dot(u,x)]
    assert dim(E)==r-1 and len(O)==len(E)
    assert all(dot(x,x)==1 for x in O)
    for m in range(2,9):
        k=m-((m-r)%2)
        assert (k-r)%2==0
        assert set((k%2)*O[0]^e for e in E)==set(x for x in G if dot(x,u)==dot(u,u))
        assert u in {(k%2)*O[0]^e for e in E}
        assert m*dim(E)-dim(E)==(m-1)*(r-1)
print('Sharp parity examples through eight sides and eight ends')
loss=[law(2,1,3),law(2,2,2),law(1,3,3),law(2,2,3)]
F=json.loads(Path('../descent/atlas/levels.json').read_text())
peers=json.loads(Path('../descent/peers.json').read_text())
X=peers['cycles']
assert len(X)==12 and all(len(row)==10 for row in X)
m0,m1=[[Q(x) for x in law['m']] for law in F['pair']]

def response(m):
    w=sum(x*x*(1-x*x) for x in m)/294
    return dict(W=w,four=1-8*w,d=(252+sum(m))/294,U=sum(1-x*x for x in m)/294)
seen=Counter()
for x in range(4096):
    i=sum(((x>>j ^ x>>(j+3) ^ x>>(j+6))&1)<<j for j in range(3))
    parity=dot(x,4095)
    p=1^(3*parity)
    assert dot(p,p)==1
    left=(4095|(parity<<12))^(4095*dot(3,p)|(dot(1,p)<<12))
    assert left==1<<12
    seen[i,1-2*parity]+=1
assert set(seen.values())=={256} and len(seen)==16
D=[]
for m in (m0,m1):
    assert all(abs(x)<1 for x in m)
    masses={(i,s):(1+s*m[i])/150528 for i,s in seen}
    assert sum(v*seen[k] for k,v in masses.items())+Q(286,294)==1
    assert all(sum(seen[i,s]*masses[i,s] for s in (1,-1))==Q(1,294) for i in range(8))
    t=response(m)
    assert 64*t['U']==3*(t['d']**2+t['U'])**2
    D.append(t)
assert D[0]['d']==D[1]['d'] and D[0]['U']==D[1]['U']
gap=abs(D[0]['W']-D[1]['W'])
assert gap==Q(8*48,294)*Q(F['quartet'])
print('4382 positive words per law, fused record identical, W separation',gap)

A=peers['orbit_A']
pair=[i if i in A else X.index([1-x for x in r]) for i,r in enumerate(X)]
groups=defaultdict(list)
ambiguous=[]
partitions={}
for I in product(range(10),repeat=3):
    cells=defaultdict(list)
    for i,row in enumerate(X):
        cells[tuple(row[j] for j in I)].append(i)
    partitions[I]=cells
    single=[i for w in cells.values() if len(w)==1 for i in w]
    if not single:
        ambiguous.append([I])
    else:
        key=tuple(sorted(set(pair[i] for i in single)))
        assert sorted(map(len,cells.values()))==[1]*6+[3]*2
        assert len(key)==3 and {i for i in range(12) if pair[i] in key}==set(single)
        groups[key].append(I)
assert Counter(tuple(sorted(map(len,row.values()))) for row in partitions.values())=={
    (6,6):10,(2,2,4,4):270,(2,2,2,2,2,2):360,(1,1,1,1,1,1,3,3):360}
assert len(ambiguous)==640 and len(groups)==20 and {len(v) for v in groups.values()}=={18}
private=[]
for key,block in sorted(groups.items()):
    other=tuple(sorted(set(A)-set(key)))
    if key<other:
        for i,j in zip(block,groups[other],strict=True):
            ambiguous.append([i,j])
            private.append([i,j])
assert (len(ambiguous),len(private))==(820,180)
per_design=[[0]*1000 for _ in X]
all_transcripts=set()
for s,unit in enumerate(ambiguous+private):
    for I in unit:
        for bits,designs in partitions[I].items():
            if (len(designs)==1)!=(s>=820):continue
            assert (I,bits) not in all_transcripts
            all_transcripts.add((I,bits))
            for j in designs:per_design[j][s]+=1
assert len(all_transcripts)==6140==sum(map(len,partitions.values()))
assert all(set(w)=={1} for w in per_design)
flats=Counter(s//3 for s in range(858))
assert len(flats)==286 and set(flats.values())=={3}
print('Depth 3',len(all_transcripts),'distinct transcripts. 820 ambiguous units and 180 revealing units. 142 retained per design.')

N=5*259087
M=5*10519
assert isqrt(N)**2!=N and Q(-5775,M)==Q(F['u']) and Q(N,M*M)==Q(F['v'])/5
def floors(B,L,K):
    # floor of 10^K (B + L sqrt(N)) / (M * 150528)
    b=10**K
    j=isqrt(N*(L*b)**2)
    z=(B*b+(j if L>0 else -j-1))//(M*150528)
    def ge(t):
        d=t*M*150528-B*b
        return (d<=0 or d*d<=N*(L*b)**2) if L>0 else (d<0 and d*d>=N*(L*b)**2)
    assert L and ge(z) and not ge(z+1)
    return z

tails=[]
for i,Z in enumerate(F['design']['z']):
    L=[sum((-1)**dot(r,s)*t for s,t in zip(F['design']['masks'],Z)) for r in range(8)]
    assert 0 not in L
    residual=[]
    prev=[0]*17
    bound=Q(0)
    for k in range(22):
        q=[10**k//294]+[floors(M-5775*s,l*s,k) for l in L for s in (1,-1)]
        assert all(0<=a-10*b<10 for a,b in zip(q,prev))
        prev=q
        n=10**k-286*q[0]-256*sum(q[1:])
        assert 0<n<4382 and (k!=3 or n==142)
        if k>=6:assert min(q)>0
        residual.append(n)
        bound+=Q(n,10**k)
    tails.append(dict(design=i,L=L,n=residual,lo=bound,hi=bound+Q(4381,9*10**21)))
assert {tuple(r['n'][:6]) for r in tails}=={(1,10,100,142,276,2760)}
assert {r['n'][6] for r in tails}=={1458,2226}
assert all(Q('3.19890459')<r['lo']<r['hi']<Q('3.19964168') for r in tails)
print('All 12 rowwise optimal tail prefixes through 21 tables, exact irrational floors and mean brackets')
for i,r in enumerate(tails):
    print(i,r['n'][3:10],r['lo'],r['hi'])
target=Path('port.json')
data=json.dumps(dict(loss=loss,collision=D,gap=gap,pairs=private,tail=tails),default=str,indent=1)+'\n'
if '--build' in sys.argv:target.write_text(data)
assert target.read_text()==data
print('PASS')
