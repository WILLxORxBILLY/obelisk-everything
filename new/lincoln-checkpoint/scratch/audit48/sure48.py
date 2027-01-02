# sure48.py -- own check of sure/CLAIMS.md. Exact where not said otherwise.
from fractions import Fraction as Fr
from itertools import combinations
def frame(G):
    m=len(G); return [[sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1 for q in range(1<<m)] for p in range(1<<m)]
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]
def run(B,start,D,half):
    M=range(len(B)); st=[start.count(m) for m in M]; c=st[:]; out=[c]
    for _ in range(D): c=[st[r]+sum(c[p]*c[p^r] for p in M if B[p][p^r])//(2 if half else 1) for r in M]; out.append(c)
    return out
def lohi(c,live): n=sum(c); k=len(live); return round(float(Fr(min(c[m] for m in live)*k,n)),3),round(float(Fr(max(c[m] for m in live)*k,n)),3)
B4=frame(path(4))
print('1. four in a row, in step: what a thing of depth d is sure of, lowest and highest share, times even')
print('   it knows the whole start, both orders, d = 9..12:',[lohi(c,[m for m in range(16) if run(B4,[1,2,4,8],6,0)[-1][m]]) for c in run(B4,[1,2,4,8],11,0)[8:12]])
for S,name in (([1,2],'x1 and x2 went into it'),([1,2,4],'x1, x2, x3 went into it')):
    o=run(B4,S,14,0); live=[m for m in range(16) if o[6][m]]
    print('   it does not know the start,',name,'| kinds:',len(live),'| d = 9..14:',[lohi(c,live) for c in o[8:14]])
# things made with both orders, one pair; rings of three in one past with one twin on each link
print('2. one x and one y, rounds 1 to 3, both orders: things whose own past has a ring of three places with one twin on each link')
def mean(t,M={}):
    if t not in M: M[t]=t if isinstance(t,int) else mean(t[0])^mean(t[1])
    return M[t]
B2=frame([[0,1],[1,0]])
L=[[1,2]]
def dep(t,M={}):
    if t not in M: M[t]=0 if isinstance(t,int) else 1+max(dep(t[0]),dep(t[1]))
    return M[t]
for d in (1,2,3):
    old=[a for l in L for a in l]; L.append([(a,b) for a in old for b in old if B2[mean(a)][mean(b)] and max(dep(a),dep(b))==d-1])
def past(t):
    S=set(); todo=[t]
    while todo:
        a=todo.pop()
        if not isinstance(a,int) and a not in S: S.add(a); todo+=a
    return S
def signed(S):
    one={frozenset(t) for t in S if (t[1],t[0]) not in S}; P={x for e in one for x in e}
    return sum(1 for a,b,c in combinations(P,3) if {frozenset((a,b)),frozenset((b,c)),frozenset((c,a))}<=one)
for d in (2,3): r=[signed(past(t)) for t in L[d]]; print('   depth',d,':',sum(1 for x in r if x),'of',len(r),'things')
# under "once", no thing with one link turned is there: count, for the links of depth 2, the things of depth 3 with each twin
print('3. each two once (the older first), one x and one y: of each link how many things of the next rounds hold the one twin, and the other')
P=[1,2]; S=set(P); 
for _ in range(4):
    new=[(a,b) for i,a in enumerate(P) for b in P[i+1:] if B2[mean(a)][mean(b)]]
    for t in new:
        if t not in S: S.add(t); P.append(t)
top=[t for t in P if dep(t)==4]; links=[t for t in P if dep(t) in (1,2)]
print('   ',{str(l):(sum(l in past(t) for t in top),sum((l[1],l[0]) in past(t) for t in top)) for l in links},'of',len(top))
