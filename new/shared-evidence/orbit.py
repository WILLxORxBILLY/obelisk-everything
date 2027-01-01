"""Replay the signed mark as a bit. Writer multiplicities are integer paths."""
import csv,itertools,json
from pathlib import Path
from collections import Counter
from contacts import M,V,bits,dot,total
from upstream.writer.pairfold import trace
R=Path('upstream/orbit')
info=json.loads((R/'words.json').read_bytes())
w,=[v for v in info['words'] if v['mode']=='alternating']
assert w['d']==266 and len(w['actors'])==527 and len(w['initial'])==8
def bit(x):return x.bit_count()&1
def pair(x):
    z=x>>532;mask=2**266-1
    return ((x&mask)<<266)^((x>>266)&mask)^((z&1)*4095)^((bit(x&4095)|((z&2)<<1)|((z&4)>>1))<<532)
W=[(v,pair(v)) for v in (int(h,16) for h in w['actors'])]
assert all(not dot(x,y) for x,y in W)
def act(x,L):
    for a,b in L:
        if dot(x,b):x^=a
    return x
leaves=set()
for j,h0 in enumerate(w['initial']):
    start=x=int(h0,16);t=[]
    for _ in range(512):
        y=act(x,W)
        assert act(y,reversed(W))==x
        v=x&4095
        assert ((v^(v>>3)^(v>>6))&7)==j
        leaves.add(v);t.append(bit(v));x=y
    assert x==start and ''.join(map(str,t))==info['trace']
assert len(leaves)==4096
def read(i,P):return sum(t[(i+j)%512]<<k for k,j in enumerate(P))
assert sorted(read(i,range(9)) for i in range(512))==list(range(512))
phases=[]
for i in range(512):
    y=read(i,[0,4,2,8,6,10,1,3]);x=y&63
    tag=sum(dot(x,m)<<j for j,m in enumerate([3,4,8,48]))
    h=dot(x,51)
    for n,a in [(6,x),(8,y)]:
        assert h==dot(a,total(M[n][k] for k in bits(V[n])))
    phases.append([i,x,y,tag,h,t[i],int(not tag)])
assert phases==[list(map(int,row)) for row in list(csv.reader((R/'phases.csv').open()))[1:]]
assert phases[0][1]==phases[8][1]==36 and [phases[i+1][1] for i in (0,8)]==[50,12]
assert sum(p[4] for p in phases)==256
print('reversible full words 8 x 512 x 527 in each direction; h=1 at 256 phases')
D=[[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],
   [(a,b,s) for s,L in [(1,[0,2,0,1]),(-1,[1,0,2,0])] for a,b in enumerate(L,1)]]
def writer(u,v):
    A=Counter((5-i,5-j) for d,b in zip(D,[u,v]) for i,j,s in d if s==2*b-1)
    raw=trace([[A[i,j] for j in range(6)] for i in range(6)],3)
    counts=[]
    for t in range(4):
        assert sum(A.values())==6*4**t
        row=[sum(z for (i,j),z in A.items() if j<=k) for k in range(5)]
        assert row==[x*4**t for x in raw[t]]
        counts.append(row)
        S=Counter()
        for (i,j),z in A.items():
            for a,b in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
                S[tuple(sorted((a,b))) if 0<=a<6 and 0<=b<6 else (i,j)]+=z
        A=S
    return counts
table=[]
for u,v in itertools.product(range(2),repeat=2):
    C=writer(u,v)
    assert C[2][2]==3+u and C[3][2]==21-3*v
    table.append(dict(bits=[u,v],counts=C))
print('six-bin PairFold, integer cut counts',[(a['counts'][2][2],a['counts'][3][2]) for a in table])
Path('data/phase.json').write_text(json.dumps(dict(phases=phases,writer=table),separators=(',',':'))+'\n')
