"""Direct F18 evaluation on enlarged alternating tables, with no response recurrence."""
from itertools import combinations
import sys
if not __debug__:
    raise RuntimeError('Enable assertions')
print('Python',sys.version.split()[0])

def dot(x,y):
    return (x&y).bit_count()%2
def graph(n,edges):
    D=[0]*n
    for a,b in edges:
        D[a]|=1<<b
        D[b]|=1<<a
    return D
def extend(D,columns):
    size=len(D)+len(columns)
    return [r+sum((p>>i&1)<<(len(D)+j) for j,p in enumerate(columns))
            for i,r in enumerate(D)]+list(columns)
def profile(D,x):
    return sum(dot(x,r)<<i for i,r in enumerate(D))
def turn(D,a,x):
    return x^(a*dot(x,profile(D,a)))
def run(D,w,x):
    for a in reversed(w):
        x=turn(D,a,x)
    return x
def closure(D):
    S={1<<i for i in range(len(D))}
    q=list(S)
    while q:
        a=q.pop()
        for i in range(len(D)):
            b=turn(D,1<<i,a)
            if b not in S:
                S.add(b)
                q.append(b)
    return S

D=graph(4,[(i,3) for i in range(3)])
w=(1,2,4,7)
assert set(w)<=closure(D)
for p in range(16):
    F=extend(D,[p])
    for x in range(32):assert profile(F,run(F,w,x)^x)==0
    for q in range(16):
        F=extend(D,[p,q])
        for x in range(64):
            value=dot(p,5)*dot(q,6)^dot(p,6)*dot(q,5)
            assert profile(F,run(F,w,x)^x)==value*(((x>>4)&1)*32+((x>>5)&1)*16)
print('Four-name star, all 16 single columns and 256 ordered silent pairs, every target')

# Pair space on eight sites, first edge duplicated. The linear relation h
# between copies translates every actor, the full matching alone does not.
edges=[{i,i+1} for i in range(7)]+[{0,1}]
D=graph(8,[(i,j) for i,j in combinations(range(8),2) if len(edges[i]&edges[j])==1])
S=closure(D)
h=(1<<7)+1
r=1+4+16+64
assert len(S)==56 and {u^h for u in S}==S and (1^r) not in S
assert {u for u in range(256) if profile(D,u)==0}=={0,r,h,r^h}
word=[z for a in (1,4,16,64) for z in (a,a^h)]
assert set(word)<=S
V=extend(D,[1<<i for i in range(8)])
for i in range(16):
    y=1<<i
    assert run(V,word,y)^y==r*dot(h,y>>8)^h*dot(r,y>>8)
print('Duplicated path on eight sites, full-set wedge, 8 available actors verified')

# Six-dimensional profile quotient with an odd silent relation.
D=graph(7,[(0,1),(1,2),(2,3),(3,4),(4,5),(2,6)])
S=closure(D)
r=104
assert len(S)==63 and len({profile(D,u) for u in S})==63 and profile(D,r)==0
A=(1,4,16)
w=[u for u in S if profile(D,u) in
   {profile(D,x) for x in [1,4,16,5,17,20,21]}]
assert len(w)==7
V=extend(D,[1<<i for i in range(7)])
for i in range(14):
    y=1<<i
    assert run(V,w,y)^y==r*dot(r,y>>7)
print('Seven-name fork, 63 attained rows, odd relation',sorted(w),
      'invisible on old table but visible with one probe')
