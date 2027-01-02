"""Direct checker. Use raw keys and entire cosets, no polynomial solve."""
import json,struct
from pathlib import Path
raw=struct.unpack('<8192Q',Path('../discovery-uniform/deploy/raw.bin').read_bytes())
A=[i for i in range(1024) if any(v!=i<<48 for v in raw[8*i:8*i+8])]
def add(S,y):return S|{x^y for x in S}
def span(V):
 S={0}
 for v in V:S=add(S,v)
 return S
def total(V):
 v=0
 for t in V:v^=t
 return v
W=[list(map(int,l.split())) for l in Path('spaces.txt').read_text().splitlines()[:-1]]
R=json.load(open('inverses/obstructions.json'))
assert len(W)==len(R)==2432
for w,(i,h,pairs) in zip(W,R):
    V=span(w)
    assert len(V)==16
    cols=[k for k in range(10) if 1<<k not in [v&-v for v in w]]
    pins=[v&-v for v in w]
    groups=[[] for j in range(64)]
    for x in A:
        u=min((v^x for v in V if not any((v^x)&b for b in pins)))
        groups[sum((u>>b&1)<<j for j,b in enumerate(cols))].append(x)
    mask=sum(v for j,v in enumerate(pins) if h>>j&1)
    cube={i}|{z for z,m in pairs}
    assert len(cube)==8 and all(m==h for z,m in pairs)
    assert span(j^i for j in cube)=={j^i for j in cube}
    def obs(j):return [(x&mask).bit_count()%2 for x in groups[j]]
    # identify the affine parity of a full four-word completion in this scalar
    full=[(j,total(obs(j))) for j,c in enumerate(groups) if len(c)==4]
    L=[m for m in range(128) if all((m&(j|64)).bit_count()%2==y for j,y in full)]
    assert len(L)==1
    for j in cube:
        assert len(groups[j])>=3
        assert (L[0]&(j|64)).bit_count()%2==0
        assert (len(set(obs(j)))==2)==(j==i)
print(len(R),'verified eight-cell contradictions')
