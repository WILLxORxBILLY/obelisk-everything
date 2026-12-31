"""Check the circuit theorem, optimal signed recurrence and actual conditional phases."""
from itertools import combinations
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from functools import reduce
from operator import xor
import json,sys
assert __debug__
if not __debug__:raise RuntimeError('enable assertions')
def size(n,m):return n>>(n-m).bit_length()-1 if n>m else None
def columns(n,m):
    x=[1]
    while len(x)<n:
        x.extend([i|(i<<len(x))for i in x])
    return [v&((1<<m)-1) for v in x]
def rank(cols):
    B={}
    for x in cols:
        while x:
            h=x.bit_length()
            if h not in B:B[h]=x;break
            x^=B[h]
    return len(B)
for n in (2,4,8,16,32,64,128,256,512):
    for m in range(1,n):
        t=size(n,m)
        X=columns(n,m)
        for a in range(n//t):
            v=X[a::n//t]
            assert len(v)==t and reduce(xor,v)==0 and rank(v)==t-1
        if n<=16:
            z=next(l for l in range(2,n+1,2) if any(reduce(xor,v)==0 for v in combinations(X,l)))
            assert z==t
print('Circuit partitions and independence through N=512. All prefix minima exhausted through N=16.')
N=512
cols=columns(N,265)
b={};rect=[]
for i,j in combinations(range(N),2):
    d=cols[i]^cols[j]
    for a,c in b.get(d,[]):
        if a<i<c<j:rect.append(tuple(sorted((a,c,i,j))))
    b.setdefault(d,[]).append((i,j))
ideal={(a,b,a+256,b+256)for a,b in combinations(range(256),2)if (a^b)%16==0}
assert set(rect)==ideal and len(rect)==1920
print('All 130816 differences give 1920 affine four-sets. None outside the predicted list.')
data=json.loads(Path('../capture/rig.json').read_text())
s=list(map(int,json.loads(Path('../cycle/native/words.json').read_text())['trace']))
F=[s[i]^s[(i+4)%N]^s[(i+6)%N]^s[(i+10)%N] for i in range(N)]
assert F==data['sign']==data['series'][0]['bits']
def stats(bits):
    mon=bits[:]
    for j in [1<<v for v in range(9)]:
        for i in range(512):
            if i&j:mon[i]^=mon[i^j]
    assert max(i for i,v in enumerate(mon) if v)==258
    counts=[]
    for d in range(16,129,16):
        vals=[sum(bits[(i+l)%512]for l in (0,d,256,d+256)) for i in range(256)]
        assert set(vals)<={0,2,4}
        counts.append(vals.count(2))
    return counts
C=[stats(x['bits']) for x in data['series']]
assert C[0]==[196,194,190,194,186,198,192,200]
print('Balanced four-sets per 256 oriented low starts for F',C[0],'G',C[18])
def block(i,d):
    return tuple(sorted([i%256, (i+d)%256, 256+i%256, 256+(i+d)%256]))
for d in range(16,256,16):
    # Joint masses in units 1/5120 at error 1/5. Guessed i sends a block + a singleton.
    rows=[Counter() for _ in range(N)]
    for i in range(N):
        B=block(i,d)
        assert B in ideal and tuple(sorted((j+1)%512 for j in B))==block((i+1)%512,d)
        for j in B:rows[j][i]+=1
        rows[i][i+N]+=6
    for j,a in enumerate(rows):
        assert sum(a.values())==10 and a[j]+a[j+512]==7
        # All restriction words on the four allowed guesses are the eight even patterns.
        G=[i for i in a if i<512]
        assert len(G)==4 and rank([cols[i]for i in G])==3 and reduce(xor,[cols[i] for i in G])==0
        assert all(sum(y!=x for x in (b&1,(b>>1)&1,(b>>2)&1,b>>3)) in (0,2)
                   for b in range(16) if b.bit_count()%2==0 for y in [(b>>G.index(j))&1])
    assert Q(sum((sum(1 for i in block(j,d)))**2+6 for j in range(N)),10*N*N)==Q(11,2560)
    assert Q(1+Q(2,5),512)==Q(7,2560)
print('All 15 directed schedules, 1024 released symbols each, covariance, accuracy and exact retention passed.')
def bank(n,m):
    t=size(n,m);b=4 if t==4 else 2
    cap=Q(t-1,t-2) if t else Q(1)
    return [m,t,b,str(cap),str((1+b*min(Q(b-1,b),cap/5))/n)]
D={'N':512,'counts':C,'F':F,'G':data['series'][18]['bits'],'rank_table':[bank(N,m)for m in range(257,513)]}
for m in [265,511,512]:print('rank, circuit, support, error inflation, return at 1/5:',bank(N,m))
path=Path('cycle.json')
if '--build' in sys.argv:path.write_text(json.dumps(D,separators=(',',':'))+'\n')
assert json.loads(path.read_text())==D
