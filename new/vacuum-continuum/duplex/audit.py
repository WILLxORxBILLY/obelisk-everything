"""Independent finite checks in positive-frame coordinates. No signed word operations."""
import sys,json
from pathlib import Path
from collections import Counter
from itertools import combinations
assert __debug__
V=range(256)
def Q(x):return int(x.bit_count()%4 in (1,2))
def B(x,y):return (x.bit_count()*y.bit_count()+(x&y).bit_count())%2
S=[x for x in V if Q(x)]
sing=[x for x in V if not Q(x)]
def rank(xs):
    a={};g=0
    for x in xs:
        while x:
            i=x.bit_length()
            if i not in a:a[i]=x;g+=1;break
            x^=a[i]
    return g
def mask(xs):return sum(1<<x for x in xs)
def bits(m):
    while m:
        l=m&-m;yield l.bit_length()-1;m^=l
def read(file):return json.loads(Path('data/'+file+'.json').read_text())
roles=read('roles')
assert S==roles['S']
D=roles['D']
assert all(D[i][i]==1 and all(D[i][j]^D[j][i]==B(a,b) for j,b in enumerate(S)) for i,a in enumerate(S))
for t in range(1,256):
    z=[x for x in S if Q(x^t)]
    assert rank([x^z[0] for x in z])==7
    assert sum(B(t,x) for x in S)==64-8*Q(t)
print('affine intersection dimensions verified for all 255 nonzero shifts')
# Extend silent subspaces by a single vector. Sets of bit masks remove duplicates.
ann=[mask(y for y in V if B(x,y)==0) for x in V]
g={1}
for k in range(4):
    h=set()
    for m in g:
        vs=list(bits(m))
        ortho=(1<<256)-1
        for x in vs:ortho &= ann[x]
        for y in bits(ortho^m):
            if y==min(z^y for z in vs):h.add(m|mask(x^y for x in vs))
    g=h
    print('silent dimension',k+1,len(g))
assert len(g)==2295
missing={}
for m in g:
    U=list(bits(m))
    absent=mask(t for t in sing if all(not Q(t^x) for x in U))
    assert absent.bit_count()==16
    counts=Counter(min(x^s for x in U) for s in S)
    assert len(counts)==15 and set(counts.values())=={8}
    for t in bits(absent):
        assert all(not Q(x^(t*B(t,x))) for x in U)
    missing[m]=absent
freq=Counter()
for u in g:
    count=0
    for w in g:
        if (u&w)==1:
            v=missing[u]&missing[w]
            assert v.bit_count()==1
            freq[v.bit_length()-1]+=1
            count+=1
    assert count==1024
assert set(freq)==set(sing) and set(freq.values())=={17280}
print('ordered splittings',sum(freq.values()),'per correction',freq[0],'corrections',len(freq))
# Every bypass syndrome and every sub-menu.
A=[12,20,31,36,68,132]
synd=[sum(B(x,y)<<i for i,y in enumerate(A)) for x in sing]
left=[[x for x,z in zip(sing,synd) if not z&u] for u in range(64)]
assert left[-1]==[0] and all(len(r)>1 for r in left[:-1])
assert rank(A)==6 and all(Q(x) for x in A)
print('surviving errors at 0..6 tests',[len(left[(1<<i)-1]) for i in range(7)])
# Serial outputs via the unordered mirror pairs only.
def output(w):
    return len(w)%2 ^ (sum(abs(a-b)==1 for a,b in zip(w[:len(w)//2],w[::-1]))&1)
def words(m):
    p=[(85,())]
    for t in range(m):
        p=[(x^(3<<i),w+(i+1,)) for x,w in p for i in range(7) if x>>i&3 in (1,2)]
    return [w for x,w in p if x==85]
def signature(w):
    a=len(w)
    return [sum(output(w+(j,)*r)<<r for r in range(a)) for j in range(1,8)]
def code(i,u):
    return sum((abs(i-j)==1)<<j for j in range(1,8) if (u>>(j-1))&1)>>1
def sep(u):
    return len({min(code(i,u),u^code(i,u)) for i in range(1,8)})==7
def plain(u):return len({code(i,u) for i in range(1,8)})==7
assert [u for u in range(128) if plain(u) and u.bit_count()<=4]==[30,60]
assert sum(sep(u) for u in range(128) if u.bit_count()==5)==12
stops=read('stops')
W=list(map(tuple,stops['W']))
assert W==words(4)
for j,w in enumerate(W):
    assert stops['cols']['base'][j]==output(w)
    for i in range(1,8):
        for r in range(1,4):
            assert stops['cols'][f'a{i}r{r}'][j]==output(w+(i,)*r)
hist={}
for m in [2,4,6]:
    obs=list(map(signature,words(m)))
    counts=[]
    for u in range(128):
        n=len(set(tuple(row[i] for i in range(7) if u>>i&1) for row in obs))
        assert (n==len(obs))==(plain(u) if m==2 else sep(u))
        counts.append(n)
    hist[m]=counts
    print('all 128 menus',m,'hits',len(obs),'separating',[sum(n==len(obs) and u.bit_count()==t for u,n in enumerate(counts)) for t in range(8)])
for m in range(4,100,2):
    a,b=(3,3)+(2,)*(m-2),(4,4)+(2,)*(m-2)
    assert signature(a)[1:5]==signature(b)[1:5]
    x,y=(5,)*(m-2)+(1,1),(5,)*(m-2)+(3,3)
    assert max(i^j for i,j in zip(signature(x),signature(y)))==1<<(m-1)
print('complement and horizon witnesses checked through 98 hits')
# Reconstruct a normalized kernel projection P on frame grades from native transcripts alone.
proj=[]
for i in range(8):
    row=D[S.index(1<<i)]
    proj.append(next(x for x in V if [B(x,y) for y in S]==row))
print('projection columns',proj)
Path(sys.argv[1]).write_text(json.dumps(dict(proj=proj,errors=sing,probes=A,synd=synd,hist=hist,W=W,answers=list(map(signature,W))),separators=(',',':'))+'\n')
